@echo off
setlocal
chcp 65001 >nul
:: ============================================
::  Media Gallery - Generate media.json
::  Double-click this file before pushing to GitHub
:: ============================================

echo.
echo  Scanning media folder...
echo.

if not exist "%~dp0media\" (
    echo  [ERROR] "media" folder not found!
    echo  Make sure this file is in the same folder as your media folder.
    echo.
    pause
    exit /b 1
)

set "GALLERY_ROOT=%~dp0"
powershell -NoProfile -ExecutionPolicy Bypass -Command "$ErrorActionPreference = 'Stop'; $root = $env:GALLERY_ROOT.TrimEnd('\'); $mediaDir = Join-Path $root 'media'; $outFile = Join-Path $root 'media.json'; $exts = @('.jpg','.jpeg','.png','.gif','.webp','.avif','.svg','.mp4','.webm','.mov','.ogg'); [string[]]$files = @(Get-ChildItem -LiteralPath $mediaDir -File | Where-Object { $exts -contains $_.Extension.ToLowerInvariant() } | ForEach-Object { $_.Name }); [Array]::Sort($files, [System.StringComparer]::OrdinalIgnoreCase); $json = ConvertTo-Json -InputObject $files -Compress; $utf8NoBom = New-Object System.Text.UTF8Encoding($false); [System.IO.File]::WriteAllText($outFile, $json + [Environment]::NewLine, $utf8NoBom); Write-Host (' Done! Found ' + $files.Count + ' media files.')"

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
