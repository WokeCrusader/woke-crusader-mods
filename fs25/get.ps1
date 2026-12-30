# Woke Crusader Mod Pack for Farming Simulator 25: download only the mods that are missing or changed.
# Finds your mods folder the way FS25 does: Documents\My Games\FarmingSimulator2025\mods, or the custom
# mods folder if one is switched on in the game settings (gameSettings.xml, modsDirectoryOverride).
# How to run it: right-click this file, choose "Run with PowerShell", then type the number of a list.
# It only downloads mod zips from the Woke Crusader releases on GitHub and checks each one's checksum. It only replaces files
# that we published. If you changed or built one yourself, a newer version stays where it is, and any other copy is moved to a
# folder called mods_retired_wc, like old mods that new ones replace. Keep this file and run it again for every update.
param([string]$Pack, [string]$ModsRoot, [string]$Base = 'https://raw.githubusercontent.com/WokeCrusader/woke-crusader-mods/main/fs25/data')   # -ModsRoot and -Base are for testing only
$ErrorActionPreference = 'Stop'

# The version of a mod zip as a list of four numbers, or nothing if it can't be read.
function Get-ModVersion([string]$text) {
  if ($text -match '^\s*(\d{1,9})(\.\d{1,9}){0,3}\s*$') { $v = @($text.Trim().Split('.')) + 0, 0, 0; return [version]($v[0..3] -join '.') }
}
function Read-ZipVersion([string]$path) {
  $zip = $null
  try {
    $zip = [IO.Compression.ZipFile]::OpenRead($path)
    $reader = New-Object IO.StreamReader ($zip.GetEntry('modDesc.xml').Open())
    $desc = New-Object Xml.XmlDocument; $desc.XmlResolver = $null; $desc.LoadXml($reader.ReadToEnd())
    return Get-ModVersion $desc.SelectSingleNode('/modDesc/version').InnerText
  } catch { } finally { if ($zip) { $zip.Dispose() } }
}
# Move a file out of the mods folder without ever overwriting an older copy there.
function Move-Aside([string]$path, [string]$folder) {
  if (-not (Test-Path -LiteralPath $folder)) { New-Item -ItemType Directory $folder | Out-Null }
  $to = Join-Path $folder (Split-Path $path -Leaf)
  if (Test-Path -LiteralPath $to) { $to = Join-Path $folder ('{0} {1:yyyy-MM-dd HHmmss-fff}.zip' -f [IO.Path]::GetFileNameWithoutExtension($path), (Get-Date)) }
  Move-Item -LiteralPath $path -Destination $to
  return $to
}
function Get-Stamp($file) { "$($file.Length) $($file.LastWriteTimeUtc.Ticks)" }

function Get-Mods {
Add-Type -AssemblyName System.IO.Compression.FileSystem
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
$mods = (Resolve-Path -LiteralPath $mods).ProviderPath
Write-Host "Using mods folder: $mods"
$atOnce = 4   # downloads at the same time

try {
  $all = (Invoke-RestMethod "$Base/mods.json").mods
  $packs = @((Invoke-RestMethod "$Base/packs.json").packs)
  $published = @{}; foreach ($h in ((Invoke-RestMethod "$Base/published.txt") -split '\s+')) { if ($h) { $published[$h] = $true } }   # checksums of every zip we ever published
  if (-not $published.Count) { throw 'empty list' }
} catch { Write-Host "Couldn't reach the mod list. Check your internet connection and try again." -ForegroundColor Red; return }
if (-not $Pack) {
  for ($i = 0; $i -lt $packs.Count; $i++) { Write-Host "  $($i + 1). $($packs[$i].title) ($(@($packs[$i].mods).Count) mods)" }
  $n = 0
  if (-not [int]::TryParse((Read-Host 'Which one? Type its number'), [ref]$n) -or $n -lt 1 -or $n -gt $packs.Count) { Write-Host 'That is not on the list.' -ForegroundColor Yellow; return }
  $p = $packs[$n - 1]
} else { $p = $packs | Where-Object { $_.id -eq $Pack }; if (-not $p) { Write-Host "No pack called $Pack." -ForegroundColor Yellow; return } }

$byName = @{}; foreach ($m in $all) { $byName[$m.name] = $m }
Write-Host 'Checking the mods you already have. This can take a few minutes...'
$get = @(); $newer = @(); $moved = @(); $ours = @{}; $replaced = 0
foreach ($n in $p.mods) {
  $m = $byName[$n]
  if (-not $m -or $m.file -notmatch '^WC_[A-Za-z0-9_]+\.zip$' -or $m.sha256 -notmatch '^[0-9a-f]{64}$' -or $m.url -notlike 'https://github.com/WokeCrusader/woke-crusader-mods/releases/download/*') { Write-Host "  skipping odd entry: $n" -ForegroundColor Red; continue }  # only our own releases, and never write outside the mods folder
  $f = Join-Path $mods $m.file
  if (Test-Path -LiteralPath $f) {
    $file = Get-Item -LiteralPath $f; $stamp = Get-Stamp $file
    $hash = (Get-FileHash -LiteralPath $f -Algorithm SHA256).Hash
    if ($hash -eq $m.sha256) { continue }
    if ($published.ContainsKey($hash)) { $ours[$m.name] = $stamp; $replaced += $file.Length }   # an older one of ours: may be replaced
    else {
      $v = Read-ZipVersion $f
      if ($v -and $v -gt (Get-ModVersion $m.version)) { $newer += "$($m.file) (yours $v, public $($m.version))"; continue }
    }
  }
  $get += $m
}
$total = ($get | Measure-Object size -Sum).Sum
$have = @($p.mods).Count - $get.Count - $newer.Count
Write-Host "$($p.title): $have of $(@($p.mods).Count) mods are up to date, $($get.Count) to download ($([math]::Round($total / 1MB)) MB)."
# Room: the new files, minus our old versions they replace, plus the few that lie beside their old version while they load.
# Files that are moved aside free no room, so they don't count as replaced.
$largest = ($get | Sort-Object size -Descending | Select-Object -First $atOnce | Measure-Object size -Sum).Sum
$need = $total - $replaced + $largest + 1GB   # 1 GB stays free for Windows and your savegames
$aside = Join-Path (Split-Path $mods) 'mods_retired_wc'
$free = $null
try { $free = (New-Object IO.DriveInfo ([IO.Path]::GetPathRoot($mods))).AvailableFreeSpace } catch { Write-Host "Couldn't read the free space of this drive, going on without that check." -ForegroundColor Yellow }
if ($get -and $null -ne $free -and $free -lt $need) {
  Write-Host ("Not enough room on {0} You need {1:N1} GB free and have {2:N1} GB. Free up {3:N1} GB, then run this again. Nothing was downloaded." -f [IO.Path]::GetPathRoot($mods), ($need / 1GB), ($free / 1GB), (($need - $free) / 1GB)) -ForegroundColor Yellow
  if (Test-Path -LiteralPath $aside) { Write-Host ("Old mod copies in {0} take {1:N1} GB. You can move them to another drive." -f $aside, ((Get-ChildItem -LiteralPath $aside -File | Measure-Object Length -Sum).Sum / 1GB)) }
  return
}

# Download a few files at the same time, check each one's checksum, and only then put it in the mods folder.
Add-Type -AssemblyName System.Net.Http
[Net.ServicePointManager]::DefaultConnectionLimit = 2 * $atOnce
$web = New-Object Net.Http.HttpClient
$web.Timeout = [TimeSpan]::FromSeconds(60)
$web.DefaultRequestHeaders.Add('User-Agent', 'WokeCrusader-get')
$queue = New-Object Collections.Queue
foreach ($m in $get) { $queue.Enqueue(@{ mod = $m; try = 1 }) }
$active = @(); $bad = @(); $done = 0; $bytes = 0; $clock = [Diagnostics.Stopwatch]::StartNew()
try {
  while ($queue.Count -or $active.Count) {
    while ($queue.Count -and $active.Count -lt $atOnce) {
      $d = $queue.Dequeue()
      $d.part = Join-Path $mods "$($d.mod.file).part"; $d.out = $null; $d.answer = $null; $d.seen = 0
      $d.start = $web.GetAsync($d.mod.url, [Net.Http.HttpCompletionOption]::ResponseHeadersRead)
      $active += $d
    }
    Start-Sleep -Milliseconds 50
    foreach ($d in @($active)) {
      $m = $d.mod
      try {
        if (-not $d.out) {
          if (-not $d.start.IsCompleted) { continue }
          $d.answer = $d.start.GetAwaiter().GetResult()
          [void]$d.answer.EnsureSuccessStatusCode()
          $d.out = [IO.File]::Create($d.part)
          $d.copy = $d.answer.Content.CopyToAsync($d.out)
          $d.moved = $clock.Elapsed.TotalSeconds
          continue
        }
        if (-not $d.copy.IsCompleted) {
          if ($d.out.Position -ne $d.seen) { $d.seen = $d.out.Position; $d.moved = $clock.Elapsed.TotalSeconds }
          elseif ($clock.Elapsed.TotalSeconds - $d.moved -gt 60) { throw 'the download stopped' }
          continue
        }
        [void]$d.copy.GetAwaiter().GetResult()
        $d.out.Dispose(); $d.answer.Dispose()
        if ((Get-FileHash -LiteralPath $d.part -Algorithm SHA256).Hash -ne $m.sha256) { throw 'the file is damaged' }
        $f = Join-Path $mods $m.file
        # Replace only a file that we published and that nobody has changed since the check above. Anything else is moved aside.
        if ((Test-Path -LiteralPath $f) -and $ours[$m.name] -ne (Get-Stamp (Get-Item -LiteralPath $f))) { $moved += Move-Aside $f $aside }
        Move-Item -LiteralPath $d.part -Destination $f -Force
        $done++; $bytes += $m.size
        $speed = $bytes / $clock.Elapsed.TotalSeconds
        $min = [math]::Round(($total - $bytes) / $speed / 60)
        $left = if ($min -lt 1) { 'less than a minute' } else { "about $min min" }
        Write-Host ("  {0} of {1}: {2} ({3:N1} MB). {4:N1} MB/s, {5} left" -f $done, $get.Count, $m.title, ($m.size / 1MB), ($speed / 1MB), $left)
      } catch {
        if ($d.out) { $d.out.Dispose() }
        if ($d.answer) { $d.answer.Dispose() }
        Remove-Item -LiteralPath $d.part -EA 0
        if ($d.try -lt 3) { $queue.Enqueue(@{ mod = $m; try = $d.try + 1 }) }
        else { $bad += $m.title; Write-Host "  failed: $($m.title): $($_.Exception.Message)" -ForegroundColor Red }
      }
      $active = @($active | Where-Object { -not [object]::ReferenceEquals($_, $d) })
    }
  }
} finally {   # also when you stop it with Ctrl+C: leave no half files behind
  foreach ($d in $active) { if ($d.answer) { $d.answer.Dispose() }; if ($d.out) { $d.out.Dispose() }; Remove-Item -LiteralPath $d.part -EA 0 }
  $web.Dispose()
}
# An old mod must not load beside the new ones that replace it: move it aside, but only once all of them are in place.
$new = @{}
foreach ($n in $p.mods) { foreach ($w in $byName[$n].was) { if (-not $new.ContainsKey($w)) { $new[$w] = @() }; $new[$w] += $n } }
foreach ($w in $new.Keys) {
  if ($w -notmatch '^(WC_)?FS25_[A-Za-z0-9_]+$' -or $byName.ContainsKey($w)) { continue }
  if (@($new[$w] | Where-Object { -not $byName[$_] -or -not (Test-Path -LiteralPath (Join-Path $mods $byName[$_].file)) }).Count) { continue }
  $old = Join-Path $mods "$w.zip"
  if (Test-Path -LiteralPath $old) {
    Write-Host "Moved the old copy $w.zip to $(Move-Aside $old $aside)"
  }
}
if ($moved) { Write-Host "These files had the name of our mods but were not published by us. They were moved, not deleted:" -ForegroundColor Yellow; $moved | ForEach-Object { Write-Host "  $_" } }
if ($newer) {
  Write-Host 'Left alone, because your version is newer than the public one:' -ForegroundColor Yellow; $newer | ForEach-Object { Write-Host "  $_" }
  Write-Host 'To join the server you need the public version: move your file out of the mods folder, then run this again.' -ForegroundColor Yellow
}
if ($bad) { Write-Host "$done downloaded, $($bad.Count) failed: $($bad -join ', '). Run this again to retry." -ForegroundColor Yellow; return }
Write-Host "Done. $done downloaded. $(if ($newer) { "Everything else is up to date in" } else { "You have everything in" }): $($p.title)." -ForegroundColor Green
}

try { Get-Mods } catch { Write-Host "Something went wrong: $($_.Exception.Message)" -ForegroundColor Red }
if (-not $Pack) { Read-Host 'Press Enter to close this window' | Out-Null }
