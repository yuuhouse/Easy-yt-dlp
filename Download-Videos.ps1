$ErrorActionPreference = "Continue"

$toolDir = Split-Path -Parent $MyInvocation.MyCommand.Path
$ytdlp = Join-Path $toolDir "yt-dlp.exe"
$outDir = Join-Path $env:USERPROFILE "Downloads\YTDL"
$ffmpeg = "ffmpeg.exe"

function Wait-And-Exit {
    Write-Host ""
    Read-Host "Press Enter to close"
    exit
}

function Show-Header {
    Clear-Host
    Write-Host "YouTube downloader"
    Write-Host "=================="
    Write-Host "Default download: H.264 MP4, Premiere Pro friendly"
    Write-Host "Command: convert [file path]  -> transcode a file for Premiere Pro"
}

function Convert-ToPremiereFile {
    param([string]$InputPath)

    if ([string]::IsNullOrWhiteSpace($InputPath)) {
        $InputPath = Read-Host "Paste the file path to convert"
    }

    $InputPath = $InputPath.Trim().Trim('"')

    if (-not (Test-Path $InputPath)) {
        Write-Host ""
        Write-Host "File not found: $InputPath"
        return
    }

    $source = Get-Item -LiteralPath $InputPath
    $outputPath = Join-Path $source.DirectoryName "$($source.BaseName).pr.mp4"

    Write-Host ""
    Write-Host "Converting to Premiere Pro friendly H.264 MP4..."
    Write-Host "Output: $outputPath"
    Write-Host ""

    & $ffmpeg -hide_banner -y -i $source.FullName -c:v libx264 -preset medium -crf 18 -pix_fmt yuv420p -c:a aac -b:a 192k -movflags +faststart $outputPath

    Write-Host ""
    if (Test-Path $outputPath) {
        Write-Host "Done. Check: $outputPath"
    } else {
        Write-Host "Conversion did not create the output file."
    }
}

Show-Header
Write-Host ""

if (-not (Test-Path $ytdlp)) {
    Write-Host "Could not find yt-dlp.exe next to this script."
    Write-Host "Expected: $ytdlp"
    Wait-And-Exit
}

New-Item -ItemType Directory -Force -Path $outDir | Out-Null

while ($true) {
    Write-Host ""
    Write-Host "Downloads go to: $outDir"
    $url = Read-Host "Paste a video URL, type convert, or press Enter to quit"

    if ([string]::IsNullOrWhiteSpace($url)) {
        exit
    }

    if ($url -match '^\s*convert(?:\s+(.*))?$') {
        Convert-ToPremiereFile -InputPath $Matches[1]
        Write-Host ""
        Read-Host "Press Enter to continue"
        Show-Header
        continue
    }

    Write-Host ""
    Write-Host "Starting download..."
    Write-Host ""

    & $ytdlp --newline --no-mtime --retries infinite --fragment-retries infinite --merge-output-format mp4 -f "bv*[ext=mp4][vcodec^=avc1]+ba[ext=m4a]/b[ext=mp4][vcodec^=avc1]" -o "$outDir\%(title)s.%(ext)s" $url

    Write-Host ""
    Write-Host "Done. Check: $outDir"
    Write-Host ""
    Read-Host "Press Enter for another download"
    Show-Header
}
