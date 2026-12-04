# Omarchy CLI

O Omarchy normalmente é controlado por meio das teclas de atalho e do menu do Omarchy (`Super + Space`). Mas você também pode controlá-lo por meio da CLI `omarchy`. Isso é particularmente útil quando você tem um agente de IA trabalhando com você em personalização ou configuração.

A CLI tem acesso a todas as ferramentas internas que são usadas tanto por meio do menu quanto de outras formas. Você pode ver tudo o que está disponível executando `omarchy` no terminal.

Parece algo assim:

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

Para diagnósticos, execute `omarchy-debug --no-sudo --print` diretamente. Isso imprime os diagnósticos e escreve em `/tmp/omarchy-debug.log` sem solicitar sudo, inclusive em instalações de pacotes em que `omarchy debug` pode falhar com "Unknown Omarchy command".

E você pode se aprofundar em cada grupo:

```
~ ❯ omarchy capture
Capture commands — Screenshots and screen recording:
  omarchy capture color                                                                                                                                                                                                    Pick a color from the screen and copy it to the clipboard
  omarchy capture qr                                                                                                                                                                                                       Decode a QR code from a screenshot region
  omarchy capture screenrecording [--fullscreen] [--with-desktop-audio] [--with-microphone-audio] [--with-webcam] [--webcam-device=<device>] [--webcam-size=<small|medium|large>] [--resolution=<size>] [--stop-recording] [--status]  Start or stop screen recording
  omarchy capture screenrecording with webcam                                                                                                                                                                              Pick a webcam and start a screen recording with it
  omarchy capture screenshot [smart|region|windows|fullscreen|scroll] [copy|save]                                                                                                                                          Take a screenshot
  omarchy capture text                                                                                                                                                                                                     Extract text from a screenshot region with OCR
  omarchy capture webcam resize <smaller|larger|reset|small|medium|large>                                                                                                                                                  Resize the active webcam recording overlay
```

Todo comando também aceita `--help`, seja consultando um grupo inteiro (`omarchy capture --help`) ou um único comando (`omarchy capture screenshot --help`).

### Abrindo o menu pelo terminal

O menu do Omarchy também é scriptável, o que é útil para seus próprios atalhos de teclado. `omarchy menu` abre o menu na raiz, e você pode pular direto para qualquer ponto da árvore nomeando-o: `omarchy menu summon appearance.theme` vai direto para o seletor de temas, `omarchy menu toggle system` abre o menu do sistema e o fecha novamente se ele já estiver aberto, e `omarchy menu close` o fecha.
