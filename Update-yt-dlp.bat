@echo off
setlocal
set "ROOT=%~dp0"
set "YTDLP=%ROOT%yt-dlp.exe"
set "TEMPFILE=%ROOT%yt-dlp.exe.download"
set "SOURCE=https://github.com/yt-dlp/yt-dlp/releases/latest/download/yt-dlp.exe"

echo Downloading the latest yt-dlp release...
powershell.exe -NoLogo -NoProfile -ExecutionPolicy Bypass -Command ^
  "$ErrorActionPreference='Stop'; $ProgressPreference='SilentlyContinue';" ^
  "try { Invoke-WebRequest -Uri '%SOURCE%' -OutFile '%TEMPFILE%' -UseBasicParsing; if ((Get-Item -LiteralPath '%TEMPFILE%').Length -lt 1MB) { throw 'Downloaded file is unexpectedly small.' } } catch { Write-Error $_; exit 1 }"

if errorlevel 1 (
  echo Update download failed. The existing yt-dlp.exe was left unchanged.
  if exist "%TEMPFILE%" del "%TEMPFILE%"
  pause
  exit /b 1
)

if exist "%YTDLP%" (
  move /y "%TEMPFILE%" "%YTDLP%" >nul
) else (
  move "%TEMPFILE%" "%YTDLP%" >nul
)

if errorlevel 1 (
  echo Could not replace yt-dlp.exe. Close any program using it and try again.
  if exist "%TEMPFILE%" del "%TEMPFILE%"
  pause
  exit /b 1
)

echo yt-dlp updated successfully.
"%YTDLP%" --version
pause
exit /b 0
