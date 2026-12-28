@echo off
rem Woke Crusader Mod Pack for Farming Simulator 25: downloads only the mods that are missing or changed.
powershell -NoProfile -ExecutionPolicy Bypass -Command "[Net.ServicePointManager]::SecurityProtocol='Tls12'; $f=Join-Path $env:TEMP 'WokeCrusader-Packs.ps1'; Invoke-WebRequest 'https://raw.githubusercontent.com/WokeCrusader/woke-crusader-mods/main/fs25/get.ps1' -OutFile $f -UseBasicParsing; & $f"
pause
