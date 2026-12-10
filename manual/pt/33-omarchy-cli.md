# O comando omarchy

O Omarchy é normalmente controlado através dos atalhos de teclado e do menu do Omarchy (`Super + Space`). Mas tudo o que estes fazem também é um comando que pode escrever no terminal: `omarchy`, a CLI (interface de linha de comandos) do Omarchy. Isto é particularmente útil para scripts, para os seus próprios atalhos de teclado e quando tem um agente de IA a trabalhar consigo na personalização ou na configuração.

Pode ver tudo o que está disponível ao executar `omarchy` no terminal.

Tem um aspeto semelhante a este:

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

E pode explorar cada grupo em maior detalhe:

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

O resultado real também lista as opções que cada comando aceita.

Todos os comandos também aceitam `--help`, quer pergunte por um grupo inteiro (`omarchy capture --help`) quer por um único comando (`omarchy capture screenshot --help`).

### Abrir o menu a partir do terminal

O menu do Omarchy também pode ser controlado por script, o que é prático para os seus próprios atalhos de teclado. `omarchy menu` abre-o na raiz, e pode saltar diretamente para qualquer ponto da árvore ao nomeá-lo: `omarchy menu summon appearance.theme` vai diretamente para o seletor de temas, `omarchy menu toggle system` abre o menu do sistema e volta a fechá-lo se já estiver aberto, e `omarchy menu close` fecha-o.

### Diagnósticos

Execute `omarchy debug --no-sudo --print` para imprimir os diagnósticos e escrever `/tmp/omarchy-debug.log` sem um pedido de sudo. Consulte [resolução de problemas](50-troubleshooting.md) para mais informações.
