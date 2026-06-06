@echo off
setlocal enabledelayedexpansion
set "ROOT=%~dp0"
set "SCRIPT=%ROOT%Download-Videos.ps1"
set "YTDLP=%ROOT%yt-dlp.exe"

if not exist "%SCRIPT%" (
  echo Missing Download-Videos.ps1
  echo Please make sure the repository files are in the same folder.
  pause
  exit /b 1
)

if not exist "%YTDLP%" (
  echo yt-dlp.exe not found.
  echo Downloading yt-dlp from the official release...
  powershell.exe -NoLogo -NoProfile -ExecutionPolicy Bypass -Command ^
    "$source='https://github.com/yt-dlp/yt-dlp/releases/latest/download/yt-dlp.exe';" ^
    "$dest='%ROOT%yt-dlp.exe';" ^
    "Invoke-WebRequest -Uri $source -OutFile $dest -UseBasicParsing"

  if not exist "%YTDLP%" (
    echo Failed to download yt-dlp.exe.
    echo Please check your internet connection and try again.
    pause
    exit /b 1
  )
)

echo Launching downloader...

powershell.exe -NoLogo -NoProfile -ExecutionPolicy Bypass -File "%SCRIPT%"
