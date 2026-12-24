# Команда omarchy

Omarchy се обично контролише преко пречица и Omarchy менија (`Super + Space`). Али све што они раде је и команда коју можете да откуцате у терминалу: `omarchy`, Omarchy-јев CLI (интерфејс командне линије). Ово је посебно корисно за скрипте, за ваше сопствене пречице и када вам AI агент помаже око прилагођавања или конфигурисања.

Све што је доступно можете да видите покретањем `omarchy` у терминалу.

Изгледа отприлике овако:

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

И можете да зароните дубље у сваку групу:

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

Прави излаз такође наводи опције које свака команда прихвата.

Свака команда такође прихвата `--help`, било да питате целу групу (`omarchy capture --help`) или појединачну команду (`omarchy capture screenshot --help`).

### Отварање менија из терминала

Omarchy менијем се такође може управљати скриптама, што је згодно за ваше сопствене пречице. `omarchy menu` га отвара у корену, а можете да скочите директно на било коју тачку у стаблу тако што ћете је именовати: `omarchy menu summon appearance.theme` иде право на бирач тема, `omarchy menu toggle system` отвара системски мени и поново га затвара ако је већ отворен, а `omarchy menu close` га склања.

### Дијагностика

Покрените `omarchy debug --no-sudo --print` да бисте одштампали дијагностику и записали `/tmp/omarchy-debug.log` без захтева за sudo. Погледајте [решавање проблема](50-troubleshooting.md) за више информација.
