@echo off
:: Link the packs in this repo into the Murder Mystery Modrinth profile for single player testing.
:: Usage: link.bat "World Name"
if "%~1"=="" (
  echo Usage: link.bat "World Name"
  exit /b 1
)
set "PROFILE=%APPDATA%\ModrinthApp\profiles\Murder Mystery"
if not exist "%PROFILE%\saves\%~1\" (
  echo World not found: "%PROFILE%\saves\%~1"
  exit /b 1
)
if not exist "%PROFILE%\saves\%~1\datapacks\" mkdir "%PROFILE%\saves\%~1\datapacks"
mklink /J "%PROFILE%\saves\%~1\datapacks\murder-mystery" "%~dp0datapacks\murder-mystery"
mklink /J "%PROFILE%\saves\%~1\datapacks\buckshot" "%~dp0datapacks\buckshot"
mklink /J "%PROFILE%\resourcepacks\0-base" "%~dp0resourcepacks\0-base"
