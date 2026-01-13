#!/bin/bash
# Carpeta vigilada: lo que entra, se encripta. Punto.
# Uso: ./auto_encrypt.sh ~/CarpetaSecreta

carpeta="$1"
[[ -z "$carpeta" ]] && { echo "Dime la carpeta"; exit 1; }
[[ ! -d "$carpeta" ]] && { echo "No existe"; exit 1; }

echo "Vigilando $carpeta. Todo lo que entre se encriptarÃ¡."
inotifywait -m -e create -e moved_to --format '%f' "$carpeta" | while read archivo; do
    if [[ ! "$archivo" == *.gpg ]]; then
        echo "Encriptando: $archivo"
        gpg --batch --yes --passphrase-file ~/.clave_secreta.txt --symmetric --cipher-algo AES256 "$carpeta/$archivo"
        shred -u "$carpeta/$archivo"
    fi
done
