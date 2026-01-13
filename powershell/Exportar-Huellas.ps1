# Tus contraseÃ±as, en tus manos. Sin Chrome, sin LastPass.
# Uso: .\Exportar-Huellas.ps1 > mis_credenciales.txt

Add-Type -AssemblyName System.Security
$creds = cmdkey /list | Select-String "Target:"
foreach ($c in $creds) {
    $target = ($c -split " : ")[1]
    Write-Host "Guardado: $target"
}
Write-Host "Para ver contraseÃ±as, necesitas acceso fÃ­sico seguro."
Write-Host "Esto es un recordatorio: tus credenciales estÃ¡n en tu mÃ¡quina, no en la nube."
