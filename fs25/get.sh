#!/usr/bin/env bash
# Woke Crusader Mod Pack for Farming Simulator 25: download only the mods that are missing or changed.
#   curl -fsSL https://raw.githubusercontent.com/WokeCrusader/woke-crusader-mods/main/fs25/get.sh | bash -s -- 1950s ["/path/to/your/mods folder"]
# Works on Linux (Steam), macOS and Git Bash on Windows. It only replaces files that we published.
# Any other file with the name of one of our mods, for example your own build, is moved to mods_retired_wc and never deleted.
set -euo pipefail
pack="${1:-}"; mods="${2:-}"; raw="${WC_BASE:-https://raw.githubusercontent.com/WokeCrusader/woke-crusader-mods/main}"
case "$pack" in 1950s|1980s|all) ;; *) echo "Say which list you want: 1950s, 1980s or all"; exit 1;; esac
if [ -z "$mods" ]; then
  for d in "${USERPROFILE:-/none}/Documents/My Games/FarmingSimulator2025" \
           "$HOME/Library/Application Support/FarmingSimulator2025" \
           "$HOME/.steam/steam/steamapps/compatdata/2300320/pfx/drive_c/users/steamuser/Documents/My Games/FarmingSimulator2025" \
           "$HOME/.local/share/Steam/steamapps/compatdata/2300320/pfx/drive_c/users/steamuser/Documents/My Games/FarmingSimulator2025"; do
    if [ -d "$d" ]; then mods="$d/mods"; break; fi
  done
fi
[ -n "$mods" ] || { echo "Couldn't find your FS25 folder. Add your mods folder at the end of the command, in quotes."; exit 1; }
mkdir -p "$mods"; echo "Using mods folder: $mods"
if command -v sha256sum >/dev/null; then sum() { sha256sum "$1" | cut -d' ' -f1; }; else sum() { shasum -a 256 "$1" | cut -d' ' -f1; }; fi
published="$(curl -fsSL "$raw/fs25/data/published.txt")"; [ -n "$published" ]   # checksums of every zip we ever published
list="$(curl -fsSL "$raw/fs25/experiences/$pack.sha256")"
echo "Checking the mods you already have. This can take a few minutes..."
new=0; same=0; bad=0
while read -r hash url; do
  file="${url##*/}"
  [[ "$file" =~ ^WC_[A-Za-z0-9_]+\.zip$ && "$hash" =~ ^[0-9a-f]{64}$ ]] || continue
  old=""; if [ -f "$mods/$file" ]; then old="$(sum "$mods/$file")"; fi
  if [ "$old" = "$hash" ]; then same=$((same+1)); continue; fi
  echo "Downloading $file"
  if curl -fL --retry 3 -sS -o "$mods/$file.part" "$url" </dev/null && [ "$(sum "$mods/$file.part")" = "$hash" ]; then
    if [ -f "$mods/$file" ]; then   # replace only a file of ours that nobody has changed since the check above
      now="$(sum "$mods/$file")"
      if [ "$now" != "$old" ] || ! grep -qx "$now" <<< "$published"; then
        aside="$(dirname "$mods")/mods_retired_wc"; mkdir -p "$aside"; to="$aside/$file"
        if [ -e "$to" ]; then to="$aside/${file%.zip} $(date +%Y-%m-%d\ %H%M%S)-$RANDOM.zip"; fi
        mv "$mods/$file" "$to"; echo "  moved your own copy to $to"
      fi
    fi
    mv -f "$mods/$file.part" "$mods/$file"; new=$((new+1))
  else rm -f "$mods/$file.part"; bad=$((bad+1)); echo "  failed: $file"; fi
done <<< "$list"
echo "$new downloaded, $same already up to date, $bad failed."
[ "$bad" -eq 0 ] || { echo "Run the same command again to retry."; exit 1; }
