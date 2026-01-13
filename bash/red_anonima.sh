#!/bin/bash
# Rutas sin rastro. Todo pasa por Tor.
# Uso: ./red_anonima.sh

if ! command -v tor &> /dev/null; then
    echo "Instala Tor primero: sudo apt install tor"
    exit 1
fi

echo "Iniciando Tor..."
sudo tor --HTTPTunnelPort 9150 --SOCKSPort 9150 --RunAsDaemon 1

echo "Usa:"
echo "   http_proxy=http://localhost:9150 curl ifconfig.me"
echo "   Tu IP real ya no importa."
