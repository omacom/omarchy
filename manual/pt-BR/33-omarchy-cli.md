# O comando omarchy

O Omarchy geralmente é controlado pelas teclas de atalho e pelo menu do Omarchy (`Super + Space`). Mas tudo o que eles fazem também é um comando que você pode digitar no terminal: `omarchy`, a CLI (interface de linha de comando) do Omarchy. Isso é particularmente útil para scripts, para as suas próprias teclas de atalho e quando você tem um agente de IA trabalhando com você em personalização ou configuração.

Você pode ver tudo o que está disponível executando `omarchy` no terminal.

Ele se parece com algo assim:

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

E você pode se aprofundar em cada grupo:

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

A saída real também lista as opções aceitas por cada comando.

Cada comando também aceita `--help`, seja você consultando um grupo inteiro (`omarchy capture --help`) ou um único comando (`omarchy capture screenshot --help`).

### Abrindo o menu pelo terminal

O menu do Omarchy também pode ser controlado por script, o que é útil para as suas próprias teclas de atalho. `omarchy menu` abre o menu na raiz, e você pode ir direto para qualquer ponto da árvore nomeando-o: `omarchy menu summon theme` vai direto para o seletor de temas, `omarchy menu toggle system` abre o menu do sistema e o fecha de novo se ele já estiver aberto, e `omarchy menu close` o fecha.

### Diagnóstico

Execute `omarchy debug --no-sudo --print` para imprimir o diagnóstico e gravar `/tmp/omarchy-debug.log` sem um prompt de sudo. Consulte [solução de problemas](50-troubleshooting.md) para saber mais.
