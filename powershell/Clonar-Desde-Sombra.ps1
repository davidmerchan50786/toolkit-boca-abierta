# Copio archivos bloqueados usando instantÃ¡neas del sistema.
# Uso: .\Clonar-Desde-Sombra.ps1 -Origen "C:\bd.sqlite" -Destino "D:\backup\"

param([string]$Origen, [string]$Destino)

if (-not (Test-Path $Origen)) { Write-Host "Origen no existe"; return }

$id = (Invoke-WmiMethod -Class Win32_ShadowCopy -Name Create -ArgumentList "$($Origen | Split-Path -Qualifier)", "ClientAccessible").ShadowID
$shadow = Get-WmiObject -Class Win32_ShadowCopy | Where-Object { $_.ID -eq $id }
$shadowPath = "$($shadow.DeviceObject)\$($Origen | Split-Path -NoQualifier)"

Copy-Item -Path $shadowPath -Destination $Destino -Force
$shadow.Delete()

Write-Host "Archivo en uso clonado desde sombra: $Destino" -ForegroundColor Green
