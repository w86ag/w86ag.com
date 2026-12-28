@echo off
setlocal
chcp 65001 >nul
:: ============================================
::  Media Gallery - Generate media.json
::  Scans media/ and podcasts/ folders
::  Double-click this file before pushing to GitHub
:: ============================================

echo.
echo  Scanning media and podcasts folders...
echo.

if not exist "%~dp0media\" (
    echo  [ERROR] "media" folder not found!
    echo  Make sure this file is in the same folder as your media folder.
    echo.
    pause
    exit /b 1
)

set "GALLERY_ROOT=%~dp0"
powershell -NoProfile -ExecutionPolicy Bypass -Command "$ErrorActionPreference = 'Stop'; $root = $env:GALLERY_ROOT.TrimEnd('\'); $mediaDir = Join-Path $root 'media'; $podDir = Join-Path $root 'podcasts'; $outFile = Join-Path $root 'media.json'; $mediaExts = @('.jpg','.jpeg','.png','.gif','.webp','.avif','.svg','.mp4','.webm','.mov','.ogg'); $podExts = @('.mp3','.wav','.m4a','.ogg','.aac','.flac','.opus','.mp4','.webm','.mov'); $items = New-Object System.Collections.Generic.List[string]; $mediaCount = 0; $podCount = 0; Get-ChildItem -LiteralPath $mediaDir -File | Where-Object { $mediaExts -contains $_.Extension.ToLowerInvariant() } | ForEach-Object { $items.Add($_.Name); $mediaCount++ }; if (Test-Path -LiteralPath $podDir) { Get-ChildItem -LiteralPath $podDir -File | Where-Object { $podExts -contains $_.Extension.ToLowerInvariant() } | ForEach-Object { $items.Add('podcasts/' + $_.Name); $podCount++ } }; [string[]]$arr = $items.ToArray(); [Array]::Sort($arr, [System.StringComparer]::OrdinalIgnoreCase); $json = ConvertTo-Json -InputObject $arr -Compress; $utf8NoBom = New-Object System.Text.UTF8Encoding($false); [System.IO.File]::WriteAllText($outFile, $json + [Environment]::NewLine, $utf8NoBom); Write-Host (' Done! Found ' + $mediaCount + ' media files and ' + $podCount + ' podcast files.');"

if errorlevel 1 (
    echo.
    echo  [ERROR] Failed to generate media.json.
    echo.
    pause
    exit /b 1
)

echo  media.json has been updated (UTF-8 safe).
echo.
echo  You can now push to GitHub!
echo.
pause
