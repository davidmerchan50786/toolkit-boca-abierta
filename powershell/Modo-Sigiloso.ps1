# Apaga todo lo que te espÃ­a. Ya.
# Uso: .\Modo-Sigiloso.ps1

Write-Host "Desactivando micrÃ³fono..." -ForegroundColor DarkGray
Set-PnpDevice -InstanceId (Get-PnpDevice | Where-Object {$_.FriendlyName -like "*Audio*" -and $_.Status -eq "OK"}).InstanceId -Disable

Write-Host "Bloqueando cÃ¡mara..." -ForegroundColor DarkGray
Get-PnpDevice | Where-Object {$_.FriendlyName -like "*Camera*"} | Disable-PnpDevice -Confirm:$false

Write-Host "Cortando telemetrÃ­a..." -ForegroundColor DarkGray
Set-Service "Diagnostics Tracking Service" -StartupType Disabled
Stop-Service "Diagnostics Tracking Service" -ErrorAction SilentlyContinue

Write-Host "Modo sigiloso activado. Windows ya no te ve." -ForegroundColor Green
