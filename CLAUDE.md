# Guide for Claude and other AI helpers

This repository offers game mods for download. The zips are under Releases, not in git. Git holds the pages, pictures, lists and scripts.

## Find things fast

- `fs25/data/mods.json` is the one file with everything about every Farming Simulator 25 mod. Read it instead of the pages.
- `fs25/data/published.txt` has the checksum of every zip ever published. The download scripts only replace those, never a player's own build.
- `fs25/data/packs.json` holds the recommended lists (experiences) as mod names.
- `fs25/<category>/<Mod>/README.md` is the page of one mod. `fs25/experiences/<id>-urls.txt` has the plain links of a list, `<id>.sha256` the checksums with links.
- `RULES.md` holds the rules for everything here, `CHANGELOG.md` what changed in each release.

Raw address of the data file: `https://raw.githubusercontent.com/WokeCrusader/woke-crusader-mods/main/fs25/data/mods.json`

### Fields in mods.json

| Field | Meaning |
| --- | --- |
| `name`, `file` | Fixed name of the mod and its zip. Savegames depend on it, so it never changes |
| `title`, `version`, `by` | Shown name, version, maker |
| `size`, `sha256` | Bytes and checksum of the zip |
| `release`, `url` | Release tag that holds this version, and the direct download link |
| `updated` | Day this version was added |
| `category`, `page` | Category folder and folder of the mod's page |
| `experiences` | Lists it belongs to |
| `needs` | Names of the mods that must be installed too |
| `i3d` | Model files inside the zip: `open`, `closed` or `none` |
| `specs` | Every shop item with its price, power, width and so on |
| `note` | Something players must know, else empty |

Example, all tractors under 30 hp in the 1950s list: filter `category == "tractors"` and `"1950s" in experiences`, then read `specs[*]["Power"]`.

## Helping a player install

- Windows: download `fs25/get.ps1`, right-click it, choose "Run with PowerShell" and pick a list. Never fetch and run it in one command: Windows Defender blocks that. Never tell a player to switch Defender off or add an exclusion.
- Linux and macOS: `curl -fsSL https://raw.githubusercontent.com/WokeCrusader/woke-crusader-mods/main/fs25/get.sh | bash -s -- 1950s`
- One mod: download `url`, check `sha256`, put the zip in the mods folder without unzipping, and do the same for everything in `needs`.
- Close the game first. Don't rename a zip. Everyone in a multiplayer game needs the same files.

## Changing this repository

Everything under `fs25/`, plus the front `README.md`, is generated from the finished zips and `mods.json`. An edit by hand is lost at the next release. To report a wrong page or a broken mod, open an issue with the mod's `name` and `version`.

To add or update a mod (maintainers):

1. Finish the zip. New mod: a new `WC_FS25_` name that was never used. Update: the same name and a higher version.
2. Test it in the game, and check it for private names, paths and addresses.
3. Upload it to a new release (`fs25-beta-2`, `fs25-beta-3` and so on) that holds only new and changed zips. Never replace a file in an old release: old links and checksums must keep working.
4. Run the page builder, which updates `mods.json`, the pages, the lists and the changelog together.
5. Run `python3 tools/check.py`. It must end with `OK`.
6. Commit as wokewok with the account's noreply address.

Another game gets its own folder next to `fs25/` with the same layout, and a row on the front page.

## Must hold

- The makers are called wokewok and Big Chowboy. Never write a real name, email address, personal folder or server address.
- No zips in git.
- Every mod picture uses the same Crusader castle scene, font and label layout (model, years, options), Crusader skin, rendered at 1920x1080. Don't pick a new scene or font.
- Plain English, short sentences.
