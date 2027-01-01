@echo off
:: Zip the Bedrock resource pack into build\murder-mystery.mcpack, ready for Geyser's packs folder.
:: Usage: build-bedrock.bat
setlocal
cd /d "%~dp0"
if not exist build mkdir build
if exist build\murder-mystery.mcpack del build\murder-mystery.mcpack
:: Use Windows' own tar, because Git's can't make zip files.
"%SystemRoot%\System32\tar.exe" -a -c -f build\murder-mystery.zip -C geyser\pack manifest.json attachables models textures
if errorlevel 1 exit /b 1
ren build\murder-mystery.zip murder-mystery.mcpack
echo Made build\murder-mystery.mcpack
