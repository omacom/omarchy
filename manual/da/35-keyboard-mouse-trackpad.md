# Tastatur, mus, trackpad

Tastaturlayout og inputsprog vælges i Omarchy-menuen (`Super + Space`) under _Opsætning > Tastatur_. Alt det finere, som tastaturgentagelseshastighed, markørfølsomhed, naturlig rulning og trackpad-bevægelser, indstilles under _Opsætning > Input_, som åbner dine inputindstillinger i din editor. Alt, hvad du indstiller der, erstatter Omarchys standardindstillinger.

## Tastaturlayout

Vælg de layout, du skriver med, for eksempel engelsk og fransk, under _Opsætning > Tastatur > Layout_. Valgene er de samme, som installationsprogrammet tilbød. Hvis du har mere end ét, skal du trykke på `Super + I` for at skifte mellem dem og `Super + Shift + I` for at gå tilbage, eller bruge tastaturindikatoren, der vises til højre på den øverste bjælke.

## Finjustering af tastatur, mus og trackpad

Hyprland lader dig konfigurere alle dine input i stor detalje. Du kan gøre tastaturgentagelsen supersonisk hurtig eller få trackpadden til at bruge naturlig rulning. Her er et eksempel på, hvad du kan sætte under _Opsætning > Input_:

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

Du kan [se alle inputindstillingerne](https://wiki.hypr.land/Configuring/Basics/Variables/#input) på Hyprland-wikien.

### Compose-tasten

CapsLock fungerer som en normal Caps Lock, og `Shift + CapsLock` er compose-tasten, den tast, der starter [hurtige emojis](10-hotkeys.md#quick-emojis) og [andre fuldførelser](10-hotkeys.md#quick-completions). Hvis du hellere vil have compose-tasten et andet sted, skal du erstatte `omarchy:shift_caps_compose` i `kb_options`. Dette eksempel flytter for eksempel compose-tasten til Right Alt:

```lua
hl.config({
  input = {
    kb_options = "compose:ralt",
  },
})
```

### Brug af Alt som Super

På nogle tastaturer er det ikke praktisk at bruge Windows- eller Cmd-tasten som Super. Du kan bytte den med Alt ved hjælp af denne ændring:

```lua
hl.config({
  input = {
    kb_options = "omarchy:shift_caps_compose,altwin:swap_alt_win",
  },
})
```

### Funktionstaster

Den øverste række på et laptoptastatur sender medietasterne (lydstyrke, lysstyrke og så videre) som standard, og hvis du holder `Fn` nede, får du F1-F12. `Fn + Esc` låser det den anden vej rundt, indtil du trykker på det igen.

De fleste tastaturer husker selv den lås. ASUS-bærbare og tastaturer i Apple-stil overlader det til Linux, som starter dem på medietasterne ved hver opstart. Hvis de i stedet skal starte på F1-F12, skal du køre `omarchy device keyboard toprow fnkeys` (og `omarchy device keyboard toprow mediakeys` for at gå tilbage). På nogle bærbare træder det først i kraft efter en genstart. Apple Silicon Macs beholder deres egen indstilling.

## Trackpad-bevægelser

Stryg på trackpadden for at bevæge dig rundt på skrivebordet:

| Bevægelse | Handling |
| --- | --- |
| Tre fingre til venstre / højre | Forrige / næste arbejdsområde, inklusive tomme |
| Tre fingre op | Slå AI-konsollen til/fra |
| Tre fingre ned | Åbn Omarchy-menuen |
| Fire fingre til venstre / højre | Flyt det aktive vindue til forrige / næste arbejdsområde |
| Fire fingre ned | Slå fuldskærm til/fra |

Hvis du vil ændre en bevægelse, skal du deaktivere den under _Opsætning > Input_, før du tilføjer din egen [touchpad-bevægelse](https://wiki.hypr.land/Configuring/Advanced-and-Cool/Gestures/), da Hyprland ikke accepterer to bevægelser med samme fingre og retning:

```lua
hl.gesture({ fingers = 3, direction = "up", action = "unset" })
hl.gesture({ fingers = 3, direction = "up", action = "fullscreen" })
```

Hvis du vil slå alle Omarchys bevægelser fra, skal du sætte `omarchy_default_gestures = false` nær toppen af `~/.config/hypr/hyprland.lua`, før Omarchys standardindstillinger indlæses.

På Dell XPS-bærbare med en haptisk touchpad kan du også sætte klikstyrken til lav, mellem eller høj under _Udløser > Hardware > Touchpad-haptik_.

## Skrivning på kinesisk, japansk og koreansk

Disse sprog skrives via en inputmetode: Du skriver lyde eller streger på et almindeligt tastatur, og inputmetoden omdanner dem til tegn. Omarchy sætter en op for dig og giver alle sprog de samme genvejstaster til at skifte.

### Opsætning

Vælg ved installationen japansk, koreansk, kinesisk (forenklet, Pinyin), Taiwan (Zhuyin) eller Hong Kong (Cangjie), når installationsprogrammet spørger om dit tastatur. Omarchy konfigurerer automatisk tastaturet og den tilsvarende inputmetode, også under offline opsætning ved første opstart.

| Installationsvalg | Inputmetode |
| --- | --- |
| Japansk | Mozc |
| Japansk (US-tastatur) | Mozc med et US-tastaturlayout |
| Koreansk | Standard Hangul med to sæt |
| Kinesisk (forenklet, Pinyin) | Pinyin |
| Taiwan (Zhuyin) | Chewing i sit standard Zhuyin-arrangement |
| Hong Kong (Cangjie) | Cangjie med tegnformer fra Hong Kong |

Efter installationen kan du tilføje eller fjerne inputmetoder under _Opsætning > Tastatur > Inputmetoder_. Ligesom _Layout_ åbner vælgeren inde i Omarchy-menuen med dine nuværende valg markeret. Klik eller tryk på `Enter` for at slå et valg til eller fra, og hver ændring træder i kraft med det samme. Hvis du fravælger en inputmetode, fjernes den fra cyklussen uden at blive afinstalleret, og tastaturlayoutet forbliver tilgængeligt.

Valg af et inputsprog ændrer ikke skrivebordssproget. Den anden vej rundt tilføjer valg af japansk, koreansk eller kinesisk under _Opsætning > Region > Sprog_ dets inputmetode, når du endnu ikke har nogen.

### Skift, mens du skriver

Skrivning starter i latinsk tilstand.

| Tast | Hvad den gør |
| --- | --- |
| `Super + I` | Skifter til næste inputmetode eller tastaturlayout |
| `Super + Shift + I` | Skifter tilbage, så du med tre konfigurerede kan bevæge dig mellem to naboer |
| Tryk på `Shift` alene | Træder ud af en inputmetode som Pinyin til latinske bogstaver og tilbage igen ved næste tryk, på samme måde som Sogou, Microsoft Pinyin og macOS fungerer. `Shift` plus et bogstav skriver stadig et stort bogstav. |
| 全角/半角 (japanske tastaturer) | Slår japansk input til/fra |
| 変換 / 無変換 (japanske tastaturer) | Slår japansk input til / fra |
| 한/영 (koreansk) | Slår Hangul til og fra |
| 한자 (koreansk) | Konverterer til Hanja |

Med koreansk fungerer 한/영 og 한자, uanset om dit tastatur har dedikerede taster eller sender Right Alt og Right Ctrl for dem, som mange bærbare gør. Right Alt og Right Ctrl er derfor ikke almindelige modifikatortaster der, og diktering slås i stedet til/fra med `Alt + Space`.

Tastaturindikatoren vises til højre på den øverste bjælke, når du har mere end ét tastaturlayout eller én inputmetode. Klik på den for at skifte inputsprog; japansk viser あ for hiragana. Hvis du også har flere tastaturlayout, skal du højreklikke på indikatoren for at skifte mellem dem.

For at vælge mellem japanske tegnvalg skal du skifte til japansk, skrive et ord som `nihongo` og derefter trykke to gange på `Space`. Tryk på `Enter` for at acceptere dit valg.

### Godt at vide

- Hangul-, Zhuyin- og Cangjie-taster forbliver på deres standardpositioner, også når du skriver latinske bogstaver med Dvorak, Colemak eller AZERTY. Hvis dine ikke gør det, fordi du tilføjede Hangul eller Chewing på en ældre version af Omarchy, skal du fravælge og vælge det igen under _Opsætning > Tastatur > Inputmetoder_ for at flytte dets taster dertil. Omarchy lader en motor, du allerede skriver med, være i fred.
- `Ctrl + Space` forbliver tilgængelig til Tmux og Herdr, og `Shift + CapsLock` forbliver compose-tasten.
- `Super + I` fungerer sammen med alle Fcitx-skiftetaster, du allerede bruger, og dine brugerdefinerede skiftetaster bevares. Du kan tilsidesætte genvejstasten under _Opsætning > Tastatur > Tastebindinger_.
- Quick, Boshiamy og Array leveres i samme pakke som Cangjie og vises i vælgeren _Inputmetoder_.
- Inputmetoder og compose-tasten kører begge på [Fcitx5](https://fcitx-im.org/)-tjenesten, som allerede kører i hver session. Til alternative motorlayout eller taster skal du installere dens indstillingsværktøj med `omarchy pkg add fcitx5-configtool` og starte det fra en terminal.

### Fra terminalen

`omarchy setup keyboard` og `omarchy setup input` åbner de samme vælgere som menuen. For at tilføje ét sprog direkte skal du bruge `omarchy setup input mozc`, `hangul`, `pinyin`, `chewing` eller `cangjie5`.
