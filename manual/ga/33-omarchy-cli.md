# An tOrdú omarchy

Rialaítear Omarchy de ghnáth trí na haicearraí méarchláir agus trí roghchlár Omarchy (`Super + Space`). Ach is ordú é gach rud a dhéanann siad freisin ar féidir leat a chlóscríobh sa teirminéal: `omarchy`, CLI Omarchy (comhéadan líne ordaithe). Tá sé seo an-chabhrach le haghaidh scripteanna, le haghaidh d'aicearraí méarchláir féin, agus nuair a bhíonn gníomhaire AI ag obair leat ar shaincheapadh nó ar chumraíocht.

Is féidir leat gach rud atá ar fáil a fheiceáil trí `omarchy` a rith sa teirminéal.

Breathnaíonn sé mar seo a leanas:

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

Agus is féidir leat dul níos doimhne isteach i ngach grúpa:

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

Liostaíonn an t-aschur fíor na roghanna a ghlacann gach ordú freisin.

Glacann gach ordú le `--help` freisin, cé acu a iarrann tú grúpa iomlán (`omarchy capture --help`) nó ordú aonair (`omarchy capture screenshot --help`).

### An roghchlár a oscailt ón teirminéal

Is féidir roghchlár Omarchy a scripteáil freisin, rud atá áisiúil do d'aicearraí méarchláir féin. Osclaíonn `omarchy menu` ag an bhfréamh é, agus is féidir leat léim go díreach chuig aon phointe sa chrann trína ainmniú: téann `omarchy menu summon appearance.theme` díreach chuig an roghnóir téama, osclaíonn `omarchy menu toggle system` roghchlár an chórais agus dúnann sé arís é má tá sé ar oscailt cheana, agus cuireann `omarchy menu close` ar shiúl é.

### Diagnóisic

Rith `omarchy debug --no-sudo --print` chun diagnóisic a phriontáil agus `/tmp/omarchy-debug.log` a scríobh gan leid sudo. Féach [fabhtcheartú](50-troubleshooting.md) le haghaidh tuilleadh eolais.
