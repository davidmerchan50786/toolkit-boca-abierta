#!/bin/bash
# Â¿QuiÃ©n estÃ¡ tocando mi puerta? Lo veo y lo registro.
# Uso: sudo ./espia_red.sh

echo "Espiando conexiones entrantes (Ctrl+C para salir)..."
echo "Hora       | IP Remota     | Puerto | Proceso"
echo "-----------|---------------|--------|--------"

while true; do
    ss -tuln | grep "LISTEN" | while read line; do
        puerto=$(echo "$line" | awk '{print $5}' | cut -d: -f2)
        pid=$(sudo lsof -i :"$puerto" -t 2>/dev/null | head -1)
        if [[ -n "$pid" ]]; then
            proc=$(ps -p "$pid" -o comm= 2>/dev/null || echo "???")
            ss -tn | grep ":$puerto " | grep ESTAB | while read conn; do
                ip=$(echo "$conn" | awk '{print $5}' | cut -d: -f1)
                echo "$(date +%H:%M:%S) | $ip | $puerto | $proc"
            done
        fi
    done
    sleep 2
done
