# El comando omarchy

Omarchy normalmente se controla con los atajos de teclado y el menú de Omarchy (`Super + Space`). Pero todo lo que ellos hacen también es un comando que puedes escribir en la terminal: `omarchy`, la CLI (interfaz de línea de comandos) de Omarchy. Esto es especialmente útil para scripts, para tus propios atajos de teclado y cuando tienes a un agente de IA trabajando contigo en personalización o configuración.

Puedes ver todo lo que está disponible ejecutando `omarchy` en la terminal.

Se ve más o menos así:

```
~ ❯ omarchy
Omarchy command center

Usage:
  omarchy <command> [args...]
  omarchy commands [--all] [--json] [--check]
  omarchy <group> --help
  omarchy <group> <command> --help

Common commands:
  omarchy update              Update Omarchy and system packages
  omarchy theme list          List available themes
  omarchy theme set <name>    Apply a theme
  omarchy font list           List available fonts
  omarchy screenshot          Take a screenshot
  omarchy-debug               Print debugging information

Groups:
  agent          AI coding agents, their usage, and subscription accounts
  ascii          Text drawn as ASCII art
  audio          Audio input and output controls
  bar            Omarchy shell bar layout and settings
  battery        Battery status helpers
  bluetooth      Bluetooth device controls
  boot           Boot loader, boot images and snapshot boot entries
  branding       About and screensaver branding
  brightness     Display and keyboard brightness
  camera         Webcam relay and image tuning
  capture        Screenshots and screen recording
  channel        Omarchy release channel management
  cmd            Command and shortcut helpers
  crash          Crash notification controls
  ...
```

Y puedes entrar en el detalle de cada grupo:

```
~ ❯ omarchy capture
Capture commands — Screenshots and screen recording:
  omarchy capture color              Pick a color from the screen and copy it to the clipboard
  omarchy capture qr                 Decode a QR code from a screenshot region
  omarchy capture screenrecording    Start or stop screen recording
  omarchy capture screenshot         Take a screenshot
  omarchy capture text               Extract text from a screenshot region with OCR
  omarchy capture webcam resize      Resize the active webcam recording overlay
  ...
```

La salida real también enumera las opciones que acepta cada comando.

Todo comando también admite `--help`, tanto si consultas un grupo completo (`omarchy capture --help`) como si buscas un solo comando (`omarchy capture screenshot --help`).

### Abrir el menú desde la terminal

El menú de Omarchy también se puede controlar mediante scripts, lo que viene muy bien para tus propios atajos de teclado. `omarchy menu` lo abre en la raíz, y puedes saltar directo a cualquier punto del árbol nombrándolo: `omarchy menu summon appearance.theme` va directo al selector de temas, `omarchy menu toggle system` abre el menú del sistema y lo vuelve a cerrar si ya está abierto, y `omarchy menu close` lo oculta.

### Diagnósticos

Ejecuta `omarchy debug --no-sudo --print` para imprimir la información de diagnóstico y escribir `/tmp/omarchy-debug.log` sin pedir sudo. Consulta [solución de problemas](50-troubleshooting.md) para más información.
