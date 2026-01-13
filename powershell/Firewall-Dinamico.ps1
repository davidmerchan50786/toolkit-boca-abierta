# Analiza logs y bloquea atacantes automÃ¡ticamente.
# Uso: .\Firewall-Dinamico.ps1

Write-Host "Iniciando firewall autÃ³nomo..."

while ($true) {
    $atacantes = Get-WinEvent -LogName "Security" -MaxEvents 100 -ErrorAction SilentlyContinue |
        Where-Object { $_.Id -eq 4625 } |
        ForEach-Object { $_.Properties[18].Value } |
        Sort-Object -Unique

    foreach ($ip in $atacantes) {
        if ($ip -match "\d+\.\d+\.\d+\.\d+") {
            $regla = "Bloqueo-Automatico-$ip"
            if (-not (Get-NetFirewallRule -DisplayName $regla -ErrorAction SilentlyContinue)) {
                Write-Host "Bloqueando: $ip"
                New-NetFirewallRule -DisplayName $regla -Direction Inbound -RemoteAddress $ip -Action Block
            }
        }
    }
    Start-Sleep -Seconds 30
}
