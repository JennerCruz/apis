# Guía de Implementación: Proyecto Android Multi-API con GitHub Actions y Termux

Este documento detalla la estructura y el funcionamiento del proyecto Android diseñado para interactuar con APIs críticas del sistema, automatizar su compilación mediante GitHub Actions y facilitar su gestión desde Termux.

## Resumen de Funcionalidades e Integración de APIs

La aplicación integra una amplia gama de servicios de Android, organizados para cumplir con los requisitos de automatización y gestión de permisos.

| API / Servicio | Propósito Principal | Requerimiento de Permiso |
| :--- | :--- | :--- |
| **AccessibilityService** | Detectar elementos, pulsar botones, escribir texto y abrir apps. | Habilitación manual en Ajustes. |
| **DevicePolicyManager** | Gestión de políticas y administración del dispositivo. | Activación como Administrador. |
| **UserManager** | Detección de tipos de usuario y restricciones. | Nivel de Sistema. |
| **RoleManager** | Consulta de roles disponibles en el sistema. | API de Android 10+. |
| **PackageManager** | Listado de aplicaciones y verificación de componentes. | QUERY_ALL_PACKAGES. |
| **NotificationListener** | Intercepción y lectura de notificaciones entrantes. | Acceso a Notificaciones. |
| **UsageStatsManager** | Seguimiento de estadísticas de uso de aplicaciones. | Acceso a Uso. |
| **MediaProjection** | Captura y compartición de pantalla. | Consentimiento en tiempo de ejecución. |
| **PowerManager** | Gestión de optimización de batería y energía. | Exención de optimización. |
| **VpnService** | Detección y establecimiento de túneles VPN. | Confirmación del usuario. |
| **Bluetooth/Wifi** | Control y consulta de estado de conectividad. | Permisos de ubicación y admin. |

## Estructura Técnica del Proyecto

El proyecto está estructurado siguiendo las mejores prácticas de desarrollo de Android, con una separación clara entre la lógica de servicios y la interfaz de usuario.

### Componentes Clave

1.  **`MyAccessibilityService.java`**: Implementa la lógica para interactuar con la interfaz de usuario de otras aplicaciones. Utiliza `AccessibilityNodeInfo` para localizar elementos y `performAction` para ejecutar clics o entrada de texto.
2.  **`MyDeviceAdminReceiver.java`**: Actúa como el punto de entrada para las políticas de administración del dispositivo, permitiendo a la app realizar tareas protegidas.
3.  **`PermissionUtils.java`**: Centraliza la comprobación de permisos complejos que no se manejan mediante el flujo estándar, como la accesibilidad o el acceso a estadísticas de uso.
4.  **`MainActivity.java`**: Proporciona una interfaz minimalista para que el usuario pueda activar manualmente los servicios que requieren intervención directa en los ajustes del sistema.

## Automatización con GitHub Actions

El flujo de trabajo definido en `.github/workflows/android_build.yml` permite la integración continua. Cada vez que se realiza un *push* a la rama principal, el sistema:

*   Configura un entorno virtual con **Java 17**.
*   Utiliza el **Gradle Wrapper** para compilar el proyecto.
*   Genera un **APK de depuración** (`app-debug.apk`).
*   Almacena el APK como un artefacto descargable desde la pestaña "Actions" de GitHub.

## Integración y Ejecución en Termux

Para facilitar la interacción desde la línea de comandos de Android, se han incluido scripts en el directorio `termux_scripts/`:

*   **`install_apk.sh`**: Automatiza la apertura del instalador del sistema desde Termux.
*   **`run_app.sh`**: Utiliza el comando `am` (Activity Manager) para lanzar la actividad principal de la aplicación sin necesidad de tocar la pantalla.

> **Nota de Seguridad**: Debido a la naturaleza sensible de permisos como `AccessibilityService` y `DevicePolicyManager`, Android requiere que el usuario los habilite explícitamente a través de la interfaz gráfica. La aplicación facilita este proceso abriendo las pantallas de configuración correspondientes mediante la clase `Settings`.

## Referencias y Documentación Oficial

1. [Documentación de AccessibilityService](https://developer.android.com/guide/topics/ui/accessibility/service)
2. [Guía de Administración de Dispositivos](https://developer.android.com/guide/topics/admin/device-admin)
3. [Referencia de GitHub Actions para Android](https://github.com/marketplace/actions/android-build)
4. [Uso de comandos 'am' y 'pm' en Android/Termux](https://developer.android.com/tools/adb#am)
