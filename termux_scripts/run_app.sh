#!/bin/bash

# Script para ejecutar la aplicación Android desde Termux

PACKAGE_NAME="com.example.android_termux_project"
MAIN_ACTIVITY="com.example.android_termux_project.MainActivity"

echo "Lanzando la aplicación Android: $PACKAGE_NAME/$MAIN_ACTIVITY"

am start --user 0 -n "$PACKAGE_NAME/$MAIN_ACTIVITY"

if [ $? -eq 0 ]; then
    echo "Aplicación lanzada exitosamente."
else
    echo "Error al lanzar la aplicación. Asegúrate de que la aplicación esté instalada y que Termux tenga los permisos necesarios."
    echo "Puedes intentar: adb shell am start -n $PACKAGE_NAME/$MAIN_ACTIVITY"
fi
