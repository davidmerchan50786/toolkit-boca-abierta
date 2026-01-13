# Windows sin vigilancia. Solo herramientas.
# Uso: .\Modo-Resistencia.ps1

Write-Host "Activando modo resistencia..."

"DiagTrack", "dmwappushservice", "WSearch" | ForEach-Object {
    if (Get-Service $_ -ErrorAction SilentlyContinue) {
        Stop-Service $_ -Force
        Set-Service $_ -StartupType Disabled
    }
}

Set-ItemProperty -Path "HKLM:\SOFTWARE\Policies\Microsoft\Windows\DataCollection" -Name "AllowTelemetry" -Value 0 -Force

Get-AppxPackage *Microsoft.SkypeApp*,*Microsoft.Xbox*,*Microsoft.Cortana* | Remove-AppxPackage

Write-Host "Windows limpio. Ahora es una herramienta, no un producto." -ForegroundColor Green
