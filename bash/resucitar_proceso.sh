#!/bin/bash
# Mi camarada no puede morir. Si cae, lo levanto.
# Uso: ./resucitar_proceso.sh "python3 mi_bot.py"

comando="$*"
if [[ -z "$comando" ]]; then
    echo "Necesito un comando. Ej: ./resucitar_proceso.sh 'mi_script.sh'"
    exit 1
fi

echo "Vigilando: $comando"
while true; do
    echo "Iniciando proceso..."
    eval "$comando"
    echo "Proceso muerto. Reintentando en 3s..."
    sleep 3
done
