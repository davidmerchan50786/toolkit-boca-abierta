#!/bin/bash
# Solo si mi USB rebelde estÃ¡ conectado, hago backup.
# Uso: ./backup_autonomo.sh

USB_LABEL="BACKUP_REBELDE"
DESTINO="/media/$USER/BACKUP_REBELDE"
ORIGEN="$HOME/Documentos"

if [[ -d "$DESTINO" ]]; then
    echo "USB detectado. Haciendo backup cifrado..."
    tar -c "$ORIGEN" | gpg --symmetric --cipher-algo AES256 --output "$DESTINO/backup_$(date +%Y%m%d).tar.gpg"
    echo "Backup listo en USB. DesconÃ©ctalo y llÃ©valo contigo."
else
    echo "USB '$USB_LABEL' no encontrado. No hay backup sin autonomÃ­a fÃ­sica."
fi
