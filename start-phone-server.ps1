$ErrorActionPreference = "Stop"

$root = Split-Path -Parent $MyInvocation.MyCommand.Path
Set-Location $root

$ipLine = ipconfig | Select-String -Pattern "IPv4 Address" | Select-Object -First 1
$ip = if ($ipLine) { ($ipLine.ToString() -split ":\s*")[-1].Trim() } else { "YOUR-COMPUTER-IP" }

Write-Host ""
Write-Host "Little Strings Studio is starting for phone/tablet viewing..."
Write-Host ""
Write-Host "On this computer: http://127.0.0.1:4173/"
Write-Host "On your phone, while on the same Wi-Fi: http://$ip`:4173/"
Write-Host ""
Write-Host "Keep this window open while using the app. Press Ctrl+C to stop."
Write-Host ""

python -m http.server 4173 --bind 0.0.0.0
