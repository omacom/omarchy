# Toetsenbord, muis, trackpad

Toetsenbordindelingen en invoertalen kies je in het Omarchy-menu (`Super + Space`), onder _Instellingen > Toetsenbord_. Alles wat fijner is, zoals de herhaalsnelheid van toetsen, de aanwijzergevoeligheid, natuurlijk scrollen en trackpadgebaren, stel je in onder _Instellingen > Hardware > Invoer_, waarmee je invoerinstellingen in je editor worden geopend. Alles wat je daar instelt, vervangt de standaardinstellingen van Omarchy.

## Toetsenbordindelingen

Kies de indelingen waarmee je typt, zoals Engels en Frans, onder _Instellingen > Toetsenbord > Indelingen_. De keuzes zijn dezelfde als die het installatieprogramma aanbood. Als je er meer dan één hebt, druk je op `Super + I` om erdoorheen te bladeren en op `Super + Shift + I` om terug te gaan, of gebruik je de toetsenbordindicator die rechts in de bovenbalk verschijnt.

## Toetsenbord, muis en trackpad afstellen

Met Hyprland kun je al je invoer tot in detail configureren. Je kunt de toetsenbordherhaling supersonisch snel maken of het trackpad natuurlijk laten scrollen. Hier is een voorbeeld van wat je onder _Instellingen > Hardware > Invoer_ kunt zetten:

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

Op sommige toetsenborden is het niet handig om de Windows- of Cmd-toets als Super te gebruiken. Je kunt deze omwisselen met Alt met deze wijziging:

```lua
hl.config({
  input = {
    kb_options = "omarchy:shift_caps_compose,altwin:swap_alt_win",
  },
})
```

### Functietoetsen

De bovenste rij van een laptoptoetsenbord stuurt standaard de mediatoetsen (volume, helderheid enzovoort), en als je `Fn` ingedrukt houdt, krijg je F1-F12. Met `Fn + Esc` vergrendel je dit andersom totdat je er opnieuw op drukt.

De meeste toetsenborden onthouden die vergrendeling zelf. ASUS-laptops en toetsenborden in Apple-stijl laten dit aan Linux over, waardoor ze bij elke start met de mediatoetsen beginnen. Om ze in plaats daarvan met F1-F12 te laten beginnen, voer je `omarchy device keyboard toprow fnkeys` uit (en `omarchy device keyboard toprow mediakeys` om terug te gaan). Op sommige laptops wordt dit pas na een herstart van kracht. Apple Silicon Macs houden hun eigen instelling.

## Trackpadgebaren

Veeg over het trackpad om over het bureaublad te bewegen:

| Gebaar | Actie |
| --- | --- |
| Drie vingers naar links / rechts | Vorige / volgende werkruimte, inclusief lege |
| Drie vingers omhoog | AI-console in-/uitschakelen |
| Drie vingers omlaag | Het Omarchy-menu openen |
| Vier vingers naar links / rechts | Het actieve venster naar de vorige / volgende werkruimte verplaatsen |
| Vier vingers omlaag | Volledig scherm in-/uitschakelen |

Om er een te wijzigen, schakel je deze eerst uit onder _Instellingen > Hardware > Invoer_ voordat je je eigen [touchpadgebaar](https://wiki.hypr.land/Configuring/Advanced-and-Cool/Gestures/) toevoegt, omdat Hyprland geen twee gebaren met dezelfde vingers en richting accepteert:

```lua
hl.gesture({ fingers = 3, direction = "up", action = "unset" })
hl.gesture({ fingers = 3, direction = "up", action = "fullscreen" })
```

Om alle gebaren van Omarchy uit te schakelen, stel je `omarchy_default_gestures = false` in bovenaan `~/.config/hypr/hyprland.lua`, voordat de standaardinstellingen van Omarchy worden geladen.

Op Dell XPS-laptops met een haptisch touchpad kun je ook de kliksterkte instellen op laag, midden of hoog onder _Trigger > Hardware > Touchpad Haptics_.

## Typen in het Chinees, Japans en Koreaans

Deze talen typ je via een invoermethode: je typt klanken of streken op een gewoon toetsenbord, en de invoermethode zet ze om in tekens. Omarchy stelt er een voor je in en geeft elke taal dezelfde sneltoetsen om te schakelen.

### Instellen

Selecteer bij de installatie Japans, Koreaans, Chinees (Vereenvoudigd, Pinyin), Taiwan (Zhuyin) of Hong Kong (Cangjie) wanneer het installatieprogramma naar je toetsenbord vraagt. Omarchy configureert het toetsenbord en de bijpassende invoermethode automatisch, ook tijdens de offline configuratie bij de eerste start.

| Keuze in het installatieprogramma | Invoermethode |
| --- | --- |
| Japans | Mozc |
| Japans (Amerikaans toetsenbord) | Mozc met een Amerikaanse toetsenbordindeling |
| Koreaans | Standaard Hangul met twee sets |
| Chinees (Vereenvoudigd, Pinyin) | Pinyin |
| Taiwan (Zhuyin) | Chewing, in de standaard Zhuyin-indeling |
| Hong Kong (Cangjie) | Cangjie, met tekenvormen uit Hong Kong |

Voeg na de installatie invoermethoden toe of verwijder ze onder _Instellingen > Toetsenbord > Invoermethoden_. Net als _Indelingen_ opent de kiezer in het Omarchy-menu met je huidige selecties aangevinkt. Klik of druk op `Enter` om een keuze in of uit te schakelen, en elke wijziging wordt onmiddellijk van kracht. Als je een invoermethode deselecteert, wordt deze uit de cyclus verwijderd zonder de methode te de-installeren, en blijft de toetsenbordindeling beschikbaar.

Als je een invoertaal selecteert, verandert de taal van het bureaublad niet. Andersom: als je Japans, Koreaans of Chinees kiest onder _Instellingen > Regio > Taal_, wordt de bijbehorende invoermethode toegevoegd als je er nog geen hebt.

### Schakelen terwijl je typt

Typen begint in Latijnse modus.

| Toets | Wat deze doet |
| --- | --- |
| `Super + I` | Schakelt door naar de volgende invoermethode of toetsenbordindeling |
| `Super + Shift + I` | Schakelt terug, zodat je met drie geconfigureerde opties tussen twee buren kunt bewegen |
| Tik alleen op `Shift` | Gaat uit een invoermethode zoals Pinyin naar Latijnse letters, en met de volgende tik weer terug, zoals Sogou, Microsoft Pinyin en macOS werken. Met `Shift` plus een letter typ je nog steeds een hoofdletter. |
| 全角/半角 (Japanse toetsenborden) | Schakelt Japanse invoer in/uit |
| 変換 / 無変換 (Japanse toetsenborden) | Zet Japanse invoer aan / uit |
| 한/영 (Koreaans) | Schakelt Hangul in en uit |
| 한자 (Koreaans) | Zet om naar Hanja |

Bij Koreaans werken 한/영 en 한자, of je toetsenbord nu speciale toetsen heeft of daarvoor Right Alt en Right Ctrl stuurt, zoals veel laptops doen. Dus Right Alt en Right Ctrl zijn daar geen gewone modificatietoetsen, en dicteren schakel je in plaats daarvan met `Alt + Space`.

De toetsenbordindicator verschijnt rechts in de bovenbalk zodra je meer dan één toetsenbordindeling of invoermethode hebt. Klik erop om van invoertaal te wisselen; Japans toont あ voor hiragana. Als je ook meerdere toetsenbordindelingen hebt, klik je met rechts op de indicator om daardoorheen te bladeren.

Om tussen Japanse tekenkeuzes te kiezen, schakel je over naar Japans, typ je een woord zoals `nihongo` en druk je vervolgens twee keer op `Space`. Druk op `Enter` om je keuze te accepteren.

### Goed om te weten

- Hangul, Zhuyin en Cangjie-toetsen blijven op hun standaardposities, zelfs als je Latijnse letters typt met Dvorak, Colemak of AZERTY. Als dat bij jou niet zo is, omdat je Hangul of Chewing hebt toegevoegd op een oudere versie van Omarchy, deselecteer je de methode en selecteer je deze opnieuw onder _Instellingen > Toetsenbord > Invoermethoden_ om de toetsen daarheen te verplaatsen. Omarchy laat een engine waarmee je al typt ongemoeid.
- `Ctrl + Space` blijft beschikbaar voor Tmux en Herdr, en `Shift + CapsLock` blijft de compose-toets.
- `Super + I` werkt naast alle Fcitx-schakeltoetsen die je al gebruikt, en je aangepaste schakeltoetsen blijven behouden. Je kunt de sneltoets overschrijven onder _Instellingen > Toetsenbord > Toetsbindingen_.
- Quick, Boshiamy en Array worden in hetzelfde pakket als Cangjie geleverd en verschijnen in de kiezer _Invoermethoden_.
- Invoermethoden en de compose-toets draaien beide op de [Fcitx5](https://fcitx-im.org/)-service die al in elke sessie draait. Voor alternatieve engine-indelingen of -toetsen installeer je het instelprogramma met `omarchy pkg add fcitx5-configtool` en start je het vanuit een terminal.

### Vanuit de terminal

`omarchy setup keyboard` en `omarchy setup input` openen dezelfde kiezers als het menu. Om direct één taal toe te voegen, gebruik je `omarchy setup input mozc`, `hangul`, `pinyin`, `chewing` of `cangjie5`.
