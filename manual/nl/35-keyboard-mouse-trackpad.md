# Toetsenbord, muis, trackpad

Toetsenbordindelingen en invoertalen kies je in het Omarchy-menu (`Super + Space`), onder _Setup > Keyboard_. Alles wat fijner is, zoals de snelheid van toetsherhaling, aanwijzergevoeligheid, natuurlijk scrollen en trackpadgebaren, stel je in onder _Setup > Input_, waarmee je je invoerinstellingen in je editor opent. Alles wat je daar instelt, vervangt de standaardinstellingen van Omarchy.

## Toetsenbordindelingen

Kies de indelingen waarmee je typt, zoals Engels en Frans, onder _Setup > Keyboard > Keyboard Inputs_. De keuzes zijn dezelfde als die het installatieprogramma aanbood. Als je er meer dan één hebt, druk je op `Super + I` om erdoorheen te bladeren en op `Super + Shift + I` om terug te gaan, of gebruik je de toetsenbordindicator die rechts in de bovenbalk verschijnt.

## Toetsenbord, muis en trackpad afstellen

Met Hyprland kun je al je invoer tot in groot detail configureren. Je kunt de toetsherhaling supersonisch snel maken of het trackpad natuurlijk laten scrollen. Hier is een voorbeeld van wat je onder _Setup > Input_ kunt zetten:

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

CapsLock werkt als een normale Caps Lock, en `Shift + CapsLock` is de compose-toets, de toets waarmee je [snelle emoji's](10-hotkeys.md#quick-emojis) en [andere aanvullingen](10-hotkeys.md#quick-completions) start. Als je de compose-toets liever ergens anders hebt, vervang je `omarchy:shift_caps_compose` in `kb_options`. Dit voorbeeld verplaatst de compose-toets bijvoorbeeld naar Right Alt:

```lua
hl.config({
  input = {
    kb_options = "compose:ralt",
  },
})
```

### Alt gebruiken als Super

Op sommige toetsenborden is het niet handig om de Windows- of Cmd-toets als Super te gebruiken. Je kunt die met Alt omwisselen met deze wijziging:

```lua
hl.config({
  input = {
    kb_options = "omarchy:shift_caps_compose,altwin:swap_alt_win",
  },
})
```

### Functietoetsen

De bovenste rij van een laptoptoetsenbord stuurt standaard de mediatoetsen (volume, helderheid enzovoort), en als je `Fn` ingedrukt houdt, krijg je F1-F12. Met `Fn + Esc` vergrendel je het andersom, totdat je er opnieuw op drukt.

De meeste toetsenborden onthouden die vergrendeling zelf. ASUS-laptops en toetsenborden in Apple-stijl laten het over aan Linux, dat ze bij elke start op de mediatoetsen zet. Om ze in plaats daarvan op F1-F12 te laten starten, voer je `omarchy device keyboard toprow fnkeys` uit (en `omarchy device keyboard toprow mediakeys` om terug te gaan). Op sommige laptops wordt het pas na een herstart van kracht. Apple Silicon-Macs behouden hun eigen instelling.

## Trackpadgebaren

Veeg over het trackpad om je over het bureaublad te bewegen:

| Gebaar | Actie |
| --- | --- |
| Drie vingers naar links / rechts | Vorige / volgende werkruimte, inclusief lege |
| Drie vingers omhoog | AI-console in-/uitschakelen |
| Drie vingers omlaag | Het Omarchy-menu openen |
| Vier vingers naar links / rechts | Het actieve venster naar de vorige / volgende werkruimte verplaatsen |
| Vier vingers omlaag | Volledig scherm in-/uitschakelen |

Om er een te wijzigen, schakel je hem eerst uit onder _Setup > Input_ voordat je je eigen [touchpadgebaar](https://wiki.hypr.land/Configuring/Advanced-and-Cool/Gestures/) toevoegt, aangezien Hyprland geen twee gebaren met dezelfde vingers en richting accepteert:

```lua
hl.gesture({ fingers = 3, direction = "up", action = "unset" })
hl.gesture({ fingers = 3, direction = "up", action = "fullscreen" })
```

Om alle gebaren van Omarchy uit te schakelen, stel je `omarchy_default_gestures = false` in bovenaan `~/.config/hypr/hyprland.lua`, voordat de standaardinstellingen van Omarchy worden geladen.

Op Dell XPS-laptops met een haptisch touchpad kun je onder _Trigger > Hardware > Touchpad Haptics_ ook de kliksterkte instellen op laag, midden of hoog.

## Typen in het Chinees, Japans en Koreaans

Deze talen typ je via een invoermethode: je typt klanken of streken op een gewoon toetsenbord, en de invoermethode zet ze om in tekens. Omarchy stelt er een voor je in en geeft elke taal dezelfde sneltoetsen om te schakelen.

### Instellen

Selecteer bij de installatie Japans, Koreaans, Chinees (vereenvoudigd, Pinyin), Taiwan (Zhuyin) of Hong Kong (Cangjie) wanneer het installatieprogramma naar je toetsenbord vraagt. Omarchy configureert het toetsenbord en de bijpassende invoermethode automatisch, ook tijdens de offline installatie bij de eerste start.

| Keuze in het installatieprogramma | Invoermethode |
| --- | --- |
| Japans | Mozc |
| Japans (Amerikaans toetsenbord) | Mozc met een Amerikaanse toetsenbordindeling |
| Koreaans | Standaard Hangul met twee sets |
| Chinees (vereenvoudigd, Pinyin) | Pinyin |
| Taiwan (Zhuyin) | Chewing, in zijn standaard Zhuyin-indeling |
| Hong Kong (Cangjie) | Cangjie, met tekenvormen uit Hong Kong |

Voeg na de installatie invoermethoden toe of verwijder ze onder _Setup > Keyboard > Input Methods_. Net als _Keyboard Inputs_ opent de kiezer in het Omarchy-menu, met je huidige selecties aangevinkt. Klik of druk op `Enter` om een keuze in of uit te schakelen, en elke wijziging is onmiddellijk van kracht. Als je een invoermethode deselecteert, wordt die uit de cyclus verwijderd zonder hem te de-installeren, en blijft de toetsenbordindeling beschikbaar.

Het selecteren van een invoertaal verandert de bureaubladtaal niet. Omgekeerd voegt het kiezen van Japans, Koreaans of Chinees onder _Setup > Region > Language_ de bijbehorende invoermethode toe als je er nog geen hebt.

### Schakelen terwijl je typt

Typen begint in Latijnse modus.

| Toets | Wat deze doet |
| --- | --- |
| `Super + I` | Bladert naar de volgende invoermethode of toetsenbordindeling |
| `Super + Shift + I` | Bladert terug, dus met drie geconfigureerde methoden kun je tussen twee buren heen en weer bewegen |
| Tik op zichzelf op `Shift` | Stapt uit een invoermethode zoals Pinyin naar Latijnse letters, en met de volgende tik weer terug, zoals Sogou, Microsoft Pinyin en macOS werken. `Shift` plus een letter typt nog steeds een hoofdletter. |
| 全角/半角 (Japanse toetsenborden) | Schakelt Japanse invoer in/uit |
| 変換 / 無変換 (Japanse toetsenborden) | Zet Japanse invoer aan / uit |
| 한/영 (Koreaans) | Schakelt Hangul aan en uit |
| 한자 (Koreaans) | Zet om naar Hanja |

Bij Koreaans werken 한/영 en 한자 ongeacht of je toetsenbord speciale toetsen heeft of daarvoor Right Alt en Right Ctrl stuurt, zoals veel laptops doen. Dus Right Alt en Right Ctrl zijn daar geen gewone modificatietoetsen, en dicteren schakel je in plaats daarvan met `Alt + Space`.

De toetsenbordindicator verschijnt rechts in de bovenbalk zodra je meer dan één toetsenbordindeling of invoermethode hebt. Klik erop om van invoertaal te wisselen; Japans toont あ voor hiragana. Als je ook meerdere toetsenbordindelingen hebt, klik je met de rechtermuisknop op de indicator om door die te bladeren.

Om te kiezen tussen Japanse tekenopties schakel je over naar Japans, typ je een woord zoals `nihongo` en druk je twee keer op `Space`. Druk op `Enter` om je keuze te accepteren.

### Goed om te weten

- Hangul-, Zhuyin- en Cangjie-toetsen blijven op hun standaardposities, zelfs als je Latijnse letters typt met Dvorak, Colemak of AZERTY. Als die van jou dat niet doen, omdat je Hangul of Chewing hebt toegevoegd op een oudere versie van Omarchy, deselecteer hem dan en selecteer hem opnieuw onder _Setup > Keyboard > Input Methods_ om zijn toetsen daarheen te verplaatsen. Omarchy laat een engine waarmee je al typt met rust.
- `Ctrl + Space` blijft beschikbaar voor Tmux en Herdr, en `Shift + CapsLock` blijft de compose-toets.
- `Super + I` werkt naast alle Fcitx-schakeltoetsen die je al gebruikt, en je aangepaste schakeltoetsen blijven behouden. Je kunt de sneltoets overschrijven onder _Setup > Keyboard > Keybindings_.
- Quick, Boshiamy en Array zitten in hetzelfde pakket als Cangjie en verschijnen in de kiezer voor _Input Methods_.
- Invoermethoden en de compose-toets draaien beide op de [Fcitx5](https://fcitx-im.org/)-service die al in elke sessie draait. Voor alternatieve engine-indelingen of -toetsen installeer je de instellingentool met `omarchy pkg add fcitx5-configtool` en start je die vanaf een terminal.

### Vanaf de terminal

`omarchy setup keyboard` en `omarchy setup input` openen dezelfde kiezers als het menu. Om rechtstreeks één taal toe te voegen, gebruik je `omarchy setup input mozc`, `hangul`, `pinyin`, `chewing` of `cangjie5`.
