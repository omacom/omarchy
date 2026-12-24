# Toetsenbord, muis, trackpad

Toetsenbordindelingen en invoertalen kies je vanuit het Omarchy-menu (`Super + Space`), onder _Setup > Keyboard_. Alles wat fijner is, zoals de snelheid van toetsherhaling, aanwijzergevoeligheid, natuurlijk scrollen en trackpadgebaren, stel je in onder _Setup > Input_, waarmee je invoerinstellingen in je editor worden geopend. Alles wat je daar instelt, vervangt de standaardwaarden van Omarchy.

## Toetsenbordindelingen

Kies de indelingen waarmee je typt, zoals Engels en Frans, onder _Setup > Keyboard > Layouts_. De keuzes zijn dezelfde als die het installatieprogramma aanbood. Als je er meer dan één hebt, druk je op `Super + I` om erdoorheen te schakelen en op `Super + Shift + I` om terug te gaan, of gebruik je de toetsenbordindicator die rechts in de bovenbalk verschijnt.

## Toetsenbord, muis en trackpad afstellen

Met Hyprland kun je al je invoer tot in detail configureren. Je kunt de toetsherhaling supersonisch snel maken of het trackpad natuurlijk laten scrollen. Hier is een voorbeeld van wat je onder _Setup > Input_ kunt zetten:

```lua
hl.config({
  input = {
    -- Use multiple keyboard layouts and switch between them with Left Alt + Right Alt
    kb_layout = "us,dk",
    kb_options = "omarchy:shift_caps_compose,grp:alts_toggle",

    -- Change speed of keyboard repeat
    repeat_rate = 40,
    repeat_delay = 600,

    -- Increase sensitivity for mouse/trackpad (default: 0)
    sensitivity = 0.35,

    touchpad = {
      -- Use natural (inverse) scrolling
      natural_scroll = true,

      -- Use two-finger clicks for right-click instead of lower-right corner
      clickfinger_behavior = true,

      -- Control the speed of your scrolling
      scroll_factor = 0.3,
    },
  },
})

-- Scroll faster in the terminal
o.window("(Alacritty|kitty|foot)", { scroll_touchpad = 1.5 })
```

Je kunt [alle invoeropties bekijken](https://wiki.hypr.land/Configuring/Basics/Variables/#input) op de Hyprland-wiki.

### De compose-toets

CapsLock werkt als een normale Caps Lock, en `Shift + CapsLock` is de compose-toets, de toets waarmee [snelle emoji's](10-hotkeys.md#quick-emojis) en [andere aanvullingen](10-hotkeys.md#quick-completions) beginnen. Als je de compose-toets liever ergens anders hebt, vervang je `omarchy:shift_caps_compose` in `kb_options`. Dit voorbeeld verplaatst de compose-toets bijvoorbeeld naar Right Alt:

```lua
hl.config({
  input = {
    kb_options = "compose:ralt",
  },
})
```

### Alt als Super gebruiken

Op sommige toetsenborden is het niet handig om de Windows- of Cmd-toets als Super te gebruiken. Met deze wijziging kun je hem omwisselen met Alt:

```lua
hl.config({
  input = {
    kb_options = "omarchy:shift_caps_compose,altwin:swap_alt_win",
  },
})
```

### Functietoetsen

De bovenste rij van een laptoptoetsenbord stuurt standaard de mediatoetsen (volume, helderheid enzovoort), en als je `Fn` ingedrukt houdt, krijg je F1-F12. `Fn + Esc` vergrendelt het andersom totdat je er opnieuw op drukt.

De meeste toetsenborden onthouden die vergrendeling zelf. ASUS-laptops en toetsenborden in Apple-stijl laten het aan Linux over, waardoor ze bij elke opstart met de mediatoetsen beginnen. Voer `omarchy device keyboard toprow fnkeys` uit om ze in plaats daarvan met F1-F12 te laten beginnen (en `omarchy device keyboard toprow mediakeys` om terug te gaan). Op sommige laptops wordt het pas na een herstart van kracht. Apple Silicon Macs houden hun eigen instelling aan.

## Trackpadgebaren

Veeg over het trackpad om je over het bureaublad te bewegen:

| Gebaar | Actie |
| --- | --- |
| Drie vingers naar links / rechts | Vorige / volgende werkruimte, inclusief lege |
| Drie vingers omhoog | AI-console in-/uitschakelen |
| Drie vingers omlaag | Het Omarchy-menu openen |
| Vier vingers naar links / rechts | Het actieve venster naar de vorige / volgende werkruimte verplaatsen |
| Vier vingers omlaag | Volledig scherm in-/uitschakelen |

Als je er een wilt wijzigen, schakel je hem eerst uit onder _Setup > Input_ voordat je je eigen [touchpadgebaar](https://wiki.hypr.land/Configuring/Advanced-and-Cool/Gestures/) toevoegt, omdat Hyprland geen twee gebaren met dezelfde vingers en richting accepteert:

```lua
hl.gesture({ fingers = 3, direction = "up", action = "unset" })
hl.gesture({ fingers = 3, direction = "up", action = "fullscreen" })
```

Als je alle gebaren van Omarchy wilt uitschakelen, stel je `omarchy_default_gestures = false` in bovenaan `~/.config/hypr/hyprland.lua`, voordat de standaardwaarden van Omarchy worden geladen.

Op Dell XPS-laptops met een haptisch touchpad kun je de kliksterkte ook op laag, middel of hoog instellen onder _Trigger > Hardware > Touchpad Haptics_.

## Typen in het Chinees, Japans en Koreaans

Deze talen typ je via een invoermethode: je typt klanken of streken op een gewoon toetsenbord, en de invoermethode zet ze om in tekens. Omarchy stelt er een voor je in en geeft elke taal dezelfde sneltoetsen om te schakelen.

### Instellen

Selecteer tijdens de installatie Japans, Koreaans, Chinees (Vereenvoudigd, Pinyin), Taiwan (Zhuyin) of Hong Kong (Cangjie) wanneer het installatieprogramma naar je toetsenbord vraagt. Omarchy configureert het toetsenbord en de bijpassende invoermethode automatisch, ook tijdens de offline instelling bij de eerste opstart.

| Keuze in het installatieprogramma | Invoermethode |
| --- | --- |
| Japans | Mozc |
| Japans (US-toetsenbord) | Mozc met een US-toetsenbordindeling |
| Koreaans | Standaard Hangul met twee sets |
| Chinees (Vereenvoudigd, Pinyin) | Pinyin |
| Taiwan (Zhuyin) | Chewing, in de standaard Zhuyin-indeling |
| Hong Kong (Cangjie) | Cangjie, met tekenvormen uit Hong Kong |

Voeg na de installatie invoermethoden toe of verwijder ze onder _Setup > Keyboard > Input Methods_. Net als _Layouts_ opent de kiezer in het Omarchy-menu met je huidige selecties aangevinkt. Klik of druk op `Enter` om een keuze in of uit te schakelen, en elke wijziging wordt onmiddellijk van kracht. Als je een invoermethode deselecteert, wordt deze uit de cyclus verwijderd zonder hem te deïnstalleren, en blijft de toetsenbordindeling beschikbaar.

Het selecteren van een invoertaal verandert de bureaubladtaal niet. Andersom voegt het kiezen van Japans, Koreaans of Chinees onder _Setup > Region > Language_ de bijbehorende invoermethode toe wanneer je er nog geen hebt.

### Schakelen terwijl je typt

Typen begint in de Latijnse modus.

| Toets | Wat deze doet |
| --- | --- |
| `Super + I` | Schakelt door naar de volgende invoermethode of toetsenbordindeling |
| `Super + Shift + I` | Schakelt terug, zodat je met drie geconfigureerde opties tussen twee buren heen en weer kunt bewegen |
| Tik alleen op `Shift` | Stapt uit een invoermethode zoals Pinyin naar Latijnse letters, en met de volgende tik weer terug, zoals Sogou, Microsoft Pinyin en macOS werken. `Shift` plus een letter typt nog steeds een hoofdletter. |
| 全角/半角 (Japanse toetsenborden) | Schakelt Japanse invoer in/uit |
| 変換 / 無変換 (Japanse toetsenborden) | Zet Japanse invoer aan / uit |
| 한/영 (Koreaans) | Schakelt Hangul in en uit |
| 한자 (Koreaans) | Zet om naar Hanja |

Bij Koreaans werken 한/영 en 한자 ongeacht of je toetsenbord speciale toetsen heeft of daarvoor Right Alt en Right Ctrl stuurt, zoals veel laptops doen. Right Alt en Right Ctrl zijn daar dus geen gewone modificatietoetsen, en dicteren schakelt in plaats daarvan met `Alt + Space`.

De toetsenbordindicator verschijnt rechts in de bovenbalk zodra je meer dan één toetsenbordindeling of invoermethode hebt. Klik erop om van invoertaal te wisselen; Japans toont あ voor hiragana. Als je ook meerdere toetsenbordindelingen hebt, klik je met de rechtermuisknop op de indicator om daardoorheen te schakelen.

Als je tussen Japanse tekenkeuzes wilt kiezen, schakel je naar Japans, typ je een woord zoals `nihongo` en druk je vervolgens twee keer op `Space`. Druk op `Enter` om je keuze te accepteren.

### Goed om te weten

- De toetsen voor Hangul, Zhuyin en Cangjie blijven op hun standaardposities, zelfs wanneer je Latijnse letters typt met Dvorak, Colemak of AZERTY. Als die van jou dat niet doen, omdat je Hangul of Chewing hebt toegevoegd op een oudere versie van Omarchy, deselecteer en selecteer je hem opnieuw onder _Setup > Keyboard > Input Methods_ om de toetsen daarheen te verplaatsen. Een engine waarmee je al typt, laat Omarchy met rust.
- `Ctrl + Space` blijft beschikbaar voor Tmux en Herdr, en `Shift + CapsLock` blijft de compose-toets.
- `Super + I` werkt naast alle Fcitx-schakeltoetsen die je al gebruikt, en je aangepaste schakeltoetsen blijven behouden. Je kunt de sneltoets overschrijven onder _Setup > Keyboard > Keybindings_.
- Quick, Boshiamy en Array zitten in hetzelfde pakket als Cangjie en verschijnen in de kiezer voor _Input Methods_.
- Invoermethoden en de compose-toets draaien beide op de [Fcitx5](https://fcitx-im.org/)-dienst die al in elke sessie draait. Installeer voor alternatieve engine-indelingen of -toetsen het instellingenprogramma met `omarchy pkg add fcitx5-configtool` en start het vanuit een terminal.

### Vanuit de terminal

`omarchy setup keyboard` en `omarchy setup input` openen dezelfde kiezers als het menu. Gebruik `omarchy setup input mozc`, `hangul`, `pinyin`, `chewing` of `cangjie5` om rechtstreeks één taal toe te voegen.
