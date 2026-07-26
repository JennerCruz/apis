#!/bin/bash

# Script para instalar el APK generado en Termux

APK_PATH="$1"

if [ -z "$APK_PATH" ]; then
    echo "Uso: ./install_apk.sh <ruta_al_apk>"
    echo "Ejemplo: ./install_apk.sh /sdcard/Download/app-debug.apk"
    exit 1
fi

if [ ! -f "$APK_PATH" ]; then
    echo "Error: El archivo APK no existe en la ruta especificada: $APK_PATH"
    exit 1
fi

echo "Instalando APK: $APK_PATH"
termux-open "$APK_PATH"

echo "Por favor, sigue las instrucciones en pantalla para completar la instalación."
