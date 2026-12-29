# Woke Crusader Mod Pack for Farming Simulator 25: download only the mods that are missing or changed.
# Finds your mods folder the way FS25 does: Documents\My Games\FarmingSimulator2025\mods, or the custom
# mods folder if one is switched on in the game settings (gameSettings.xml, modsDirectoryOverride).
# How to run it: right-click this file, choose "Run with PowerShell", then type the number of a list.
# It only downloads mod zips from the Woke Crusader releases on GitHub, checks each one's checksum, and moves old copies of
# our own mods to a folder called mods_retired_wc. It changes nothing else. Keep the file and run it again for every update.
param([string]$Pack, [string]$ModsRoot, [string]$Base = 'https://raw.githubusercontent.com/WokeCrusader/woke-crusader-mods/main/fs25/data')   # -ModsRoot and -Base are for testing only
$ErrorActionPreference = 'Stop'

function Get-Mods {
$ProgressPreference = 'SilentlyContinue'
[Net.ServicePointManager]::SecurityProtocol = [Net.ServicePointManager]::SecurityProtocol -bor [Net.SecurityProtocolType]::Tls12
if (-not $ModsRoot -and (Get-Process FarmingSimulator2025* -EA 0)) { Write-Host 'Close Farming Simulator 25 first, then run this again.' -ForegroundColor Yellow; return }
$root = if ($ModsRoot) { $ModsRoot } else { Join-Path ([Environment]::GetFolderPath('MyDocuments')) 'My Games\FarmingSimulator2025' }
if (-not (Test-Path -LiteralPath $root -PathType Container)) { Write-Host "FS25 settings folder not found at $root. Start Farming Simulator 25 once, close it, then run this again." -ForegroundColor Yellow; return }
$mods = Join-Path $root 'mods'
$gs = Join-Path $root 'gameSettings.xml'
if (Test-Path -LiteralPath $gs) {
  $o = $null
  try { [xml]$x = Get-Content -LiteralPath $gs -Raw; $o = $x.SelectSingleNode('//modsDirectoryOverride') } catch { Write-Host "Couldn't read gameSettings.xml, using the default mods folder." -ForegroundColor Yellow }
  if ($o -and $o.GetAttribute('active') -eq 'true' -and $o.GetAttribute('directory').Trim()) {
    $mods = $o.GetAttribute('directory').Trim()
    if (-not (Test-Path -LiteralPath $mods -PathType Container)) { Write-Host "Your FS25 custom mods folder $mods doesn't exist. Fix it in the game settings or create it, then run again." -ForegroundColor Yellow; return }
  }
}
if (-not (Test-Path -LiteralPath $mods)) { New-Item -ItemType Directory $mods | Out-Null }
Write-Host "Using mods folder: $mods"

try {
  $all = (Invoke-RestMethod "$Base/mods.json").mods
  $packs = @((Invoke-RestMethod "$Base/packs.json").packs)
} catch { Write-Host "Couldn't reach the mod list. Check your internet connection and try again." -ForegroundColor Red; return }
if (-not $Pack) {
  for ($i = 0; $i -lt $packs.Count; $i++) { Write-Host "  $($i + 1). $($packs[$i].title) ($(@($packs[$i].mods).Count) mods)" }
  $n = 0
  if (-not [int]::TryParse((Read-Host 'Which one? Type its number'), [ref]$n) -or $n -lt 1 -or $n -gt $packs.Count) { Write-Host 'That is not on the list.' -ForegroundColor Yellow; return }
  $p = $packs[$n - 1]
} else { $p = $packs | Where-Object { $_.id -eq $Pack }; if (-not $p) { Write-Host "No pack called $Pack." -ForegroundColor Yellow; return } }

$byName = @{}; foreach ($m in $all) { $byName[$m.name] = $m }
Write-Host 'Checking the mods you already have. This can take a few minutes...'
$get = @()
foreach ($n in $p.mods) {
  $m = $byName[$n]
  if (-not $m -or $m.file -notmatch '^WC_[A-Za-z0-9_]+\.zip$' -or $m.sha256 -notmatch '^[0-9a-f]{64}$') { Write-Host "  skipping odd entry: $n" -ForegroundColor Red; continue }  # never write outside the mods folder
  $f = Join-Path $mods $m.file
  if ((Test-Path -LiteralPath $f) -and (Get-FileHash -LiteralPath $f -Algorithm SHA256).Hash -eq $m.sha256) { continue }
  $get += $m
}
$total = ($get | Measure-Object size -Sum).Sum
$have = @($p.mods).Count - $get.Count
Write-Host "$($p.title): $have of $(@($p.mods).Count) mods are up to date, $($get.Count) to download ($([math]::Round($total / 1MB)) MB)."
$done = 0; $bad = @()
foreach ($m in $get) {
  $f = Join-Path $mods $m.file
  Write-Host "Downloading $($m.title) ($([math]::Round($m.size / 1MB, 1)) MB)..."
  try {
    Invoke-WebRequest $m.url -OutFile "$f.part" -UseBasicParsing
    if ((Get-FileHash -LiteralPath "$f.part" -Algorithm SHA256).Hash -ne $m.sha256) { throw 'the file is damaged' }
    Move-Item -LiteralPath "$f.part" $f -Force; $done++
  } catch { $bad += $m.title; Write-Host "  failed: $($_.Exception.Message)" -ForegroundColor Red; Remove-Item -LiteralPath "$f.part" -EA 0 }
}
# An old mod must not load beside the new ones that replace it: move it aside, but only once all of them are in place.
$aside = Join-Path (Split-Path $mods) 'mods_retired_wc'
$new = @{}
foreach ($n in $p.mods) { foreach ($w in $byName[$n].was) { if (-not $new.ContainsKey($w)) { $new[$w] = @() }; $new[$w] += $n } }
foreach ($w in $new.Keys) {
  if ($w -notmatch '^(WC_)?FS25_[A-Za-z0-9_]+$' -or $byName.ContainsKey($w)) { continue }
  if (@($new[$w] | Where-Object { -not $byName[$_] -or -not (Test-Path -LiteralPath (Join-Path $mods $byName[$_].file)) }).Count) { continue }
  $old = Join-Path $mods "$w.zip"
  if (Test-Path -LiteralPath $old) {
    if (-not (Test-Path -LiteralPath $aside)) { New-Item -ItemType Directory $aside | Out-Null }
    Move-Item -LiteralPath $old (Join-Path $aside "$w.zip") -Force
    Write-Host "Moved the old copy $w.zip to $aside"
  }
}
if ($bad) { Write-Host "$done downloaded, $($bad.Count) failed: $($bad -join ', '). Run this again to retry." -ForegroundColor Yellow; return }
Write-Host "Done. $done downloaded. You have everything in: $($p.title)." -ForegroundColor Green
}

try { Get-Mods } catch { Write-Host "Something went wrong: $($_.Exception.Message)" -ForegroundColor Red }
if (-not $Pack) { Read-Host 'Press Enter to close this window' | Out-Null }
