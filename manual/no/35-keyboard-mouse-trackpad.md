# Tastatur, mus, styreflate

Tastaturlayouter og inndataspråk velges fra Omarchy-menyen (`Super + Space`), under _Oppsett > Tastatur_. Alt finere, som tastaturgjentakelseshastighet, pekefølsomhet, naturlig rulling og styreflatebevegelser, settes under _Oppsett > Maskinvare > Inndata_, som åpner inndatainnstillingene dine i redigeringsprogrammet ditt. Alt du setter der, erstatter standardene i Omarchy.

## Tastaturlayouter

Velg layoutene du skriver med, som engelsk og fransk, under _Oppsett > Tastatur > Layouter_. Valgene er de samme som installasjonsprogrammet tilbød. Har du mer enn én, trykker du `Super + I` for å bla gjennom dem og `Super + Shift + I` for å gå tilbake, eller bruker tastaturindikatoren som vises til høyre på topplinjen.

## Justere tastatur, mus og styreflate

Hyprland lar deg konfigurere alle inndataenhetene dine i stor detalj. Du kan gjøre tastaturgjentakelse supersonisk rask eller få styreflaten til å bruke naturlig rulling. Her er et eksempel på hva du kan legge inn under _Oppsett > Maskinvare > Inndata_:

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

Du kan [se alle inndataalternativene](https://wiki.hypr.land/Configuring/Basics/Variables/#input) på Hyprland-wikien.

### Compose-tasten

CapsLock fungerer som vanlig Caps Lock, og `Shift + CapsLock` er compose-tasten, tasten som starter [hurtige emojier](10-hotkeys.md#quick-emojis) og [andre fullføringer](10-hotkeys.md#quick-completions). Hvis du heller vil ha compose-tasten et annet sted, erstatter du `omarchy:shift_caps_compose` i `kb_options`. Dette eksemplet flytter for eksempel compose-tasten til Høyre Alt:

```lua
hl.config({
  input = {
    kb_options = "compose:ralt",
  },
})
```

### Bruke Alt som Super

På noen tastaturer er det ikke praktisk å bruke Windows- eller Cmd-tasten som Super. Du kan bytte den med Alt med denne endringen:

```lua
hl.config({
  input = {
    kb_options = "omarchy:shift_caps_compose,altwin:swap_alt_win",
  },
})
```

### Funksjonstaster

Den øverste raden på et tastatur for bærbare datamaskiner sender medietastene (volum, lysstyrke og så videre) som standard, og når du holder `Fn` inne, får du F1-F12. `Fn + Esc` låser det den motsatte veien til du trykker igjen.

De fleste tastaturer husker den låsen selv. ASUS-bærbare og tastaturer i Apple-stil overlater det til Linux, som starter dem med medietastene ved hver oppstart. For å få dem til å starte på F1-F12 i stedet kjører du `omarchy device keyboard toprow fnkeys` (og `omarchy device keyboard toprow mediakeys` for å gå tilbake). På noen bærbare trer det i kraft etter en omstart. Apple Silicon-Mac-er beholder sin egen innstilling.

## Styreflatebevegelser

Sveip på styreflaten for å bevege deg rundt på skrivebordet:

| Bevegelse | Handling |
| --- | --- |
| Tre fingre til venstre / høyre | Forrige / neste arbeidsområde, inkludert tomme |
| Tre fingre opp | Slå AI-konsollen av/på |
| Tre fingre ned | Åpne Omarchy-menyen |
| Fire fingre til venstre / høyre | Flytt det aktive vinduet til forrige / neste arbeidsområde |
| Fire fingre ned | Slå fullskjerm av/på |

For å endre en av dem fjerner du den under _Oppsett > Maskinvare > Inndata_ før du legger til din egen [styreflatebevegelse](https://wiki.hypr.land/Configuring/Advanced-and-Cool/Gestures/), siden Hyprland ikke godtar to bevegelser på samme fingre og i samme retning:

```lua
hl.gesture({ fingers = 3, direction = "up", action = "unset" })
hl.gesture({ fingers = 3, direction = "up", action = "fullscreen" })
```

For å slå av alle bevegelsene i Omarchy setter du `omarchy_default_gestures = false` nær toppen av `~/.config/hypr/hyprland.lua`, før standardene i Omarchy lastes inn.

På Dell XPS-bærbare med haptisk styreflate kan du også sette klikkstyrken til lav, middels eller høy under _Trigger > Maskinvare > Touchpad Haptics_.

## Skrive på kinesisk, japansk og koreansk

Disse språkene skrives gjennom en inndatametode: du skriver lyder eller strøk på et vanlig tastatur, og inndatametoden gjør dem til tegn. Omarchy setter opp en for deg og gir alle språkene de samme hurtigtastene for bytting.

### Sette det opp

Velg japansk, koreansk, kinesisk (forenklet, Pinyin), Taiwan (Zhuyin) eller Hong Kong (Cangjie) ved installasjon når installasjonsprogrammet spør om tastaturet ditt. Omarchy konfigurerer tastaturet og den samsvarende inndatametoden automatisk, også under frakoblet førstegangsoppsett.

| Valg i installasjonsprogrammet | Inndatametode |
| --- | --- |
| Japansk | Mozc |
| Japansk (amerikansk tastatur) | Mozc med amerikansk tastaturlayout |
| Koreansk | Standard Hangul med to sett |
| Kinesisk (forenklet, Pinyin) | Pinyin |
| Taiwan (Zhuyin) | Chewing, i sitt standard Zhuyin-oppsett |
| Hong Kong (Cangjie) | Cangjie, med tegnformer fra Hong Kong |

Etter installasjon legger du til eller fjerner inndatametoder under _Oppsett > Tastatur > Inndatametoder_. Som _Layouter_ åpnes velgeren inne i Omarchy-menyen med de gjeldende valgene dine avkrysset. Klikk eller trykk `Enter` for å slå et valg av/på, og hver endring trer i kraft umiddelbart. Når du velger bort en inndatametode, fjernes den fra syklusen uten å avinstalleres, og tastaturlayouten forblir tilgjengelig.

Å velge et inndataspråk endrer ikke skrivebordsspråket. Den andre veien legger valg av japansk, koreansk eller kinesisk under _Oppsett > Region > Språk_ til inndatametoden for språket når du ikke har noen fra før.

### Bytte mens du skriver

Skriving starter i latinsk modus.

| Tast | Hva den gjør |
| --- | --- |
| `Super + I` | Bla til neste inndatametode eller tastaturlayout |
| `Super + Shift + I` | Bla tilbake, så med tre konfigurerte kan du bevege deg mellom to naboer |
| Trykk `Shift` alene | Trer ut av en inndatametode som Pinyin til latinske bokstaver, og tilbake igjen ved neste trykk, slik Sogou, Microsoft Pinyin og macOS fungerer. `Shift` pluss en bokstav skriver fortsatt en stor bokstav. |
| 全角/半角 (japanske tastaturer) | Slår japansk inndata av/på |
| 変換 / 無変換 (japanske tastaturer) | Slår japansk inndata på / av |
| 한/영 (koreansk) | Slår Hangul av og på |
| 한자 (koreansk) | Konverterer til Hanja |

Med koreansk fungerer 한/영 og 한자 enten tastaturet ditt har egne taster eller sender Høyre Alt og Høyre Ctrl for dem, slik mange bærbare datamaskiner gjør. Så Høyre Alt og Høyre Ctrl er ikke vanlige modifier-taster der, og diktering slås av/på med `Alt + Space` i stedet.

Tastaturindikatoren vises til høyre på topplinjen når du har mer enn én tastaturlayout eller inndatametode. Klikk den for å bytte inndataspråk; japansk viser あ for hiragana. Hvis du også har flere tastaturlayouter, høyreklikker du indikatoren for å bla gjennom dem.

For å velge mellom japanske tegnvalg bytter du til japansk, skriver et ord som `nihongo`, og trykker deretter `Space` to ganger. Trykk `Enter` for å godta valget ditt.

### Godt å vite

- Hangul-, Zhuyin- og Cangjie-taster forblir i standardposisjonene sine selv når du skriver latinske bokstaver med Dvorak, Colemak eller AZERTY. Hvis dine ikke gjør det, fordi du la til Hangul eller Chewing på en eldre versjon av Omarchy, velger du den bort og velger den på nytt under _Oppsett > Tastatur > Inndatametoder_ for å flytte tastene dit. Omarchy lar en motor du allerede skriver med, være i fred.
- `Ctrl + Space` forblir tilgjengelig for Tmux og Herdr, og `Shift + CapsLock` forblir compose-tasten.
- `Super + I` fungerer sammen med alle Fcitx-byttetaster du allerede bruker, og de tilpassede byttetastene dine bevares. Du kan overstyre hurtigtasten under _Oppsett > Tastatur > Hurtigtaster_.
- Quick, Boshiamy og Array kommer i samme pakke som Cangjie og vises i velgeren _Inndatametoder_.
- Inndatametoder og compose-tasten kjører begge på [Fcitx5](https://fcitx-im.org/)-tjenesten som allerede kjører i hver økt. For alternative motoroppsett eller taster installerer du innstillingsverktøyet med `omarchy pkg add fcitx5-configtool` og starter det fra en terminal.

### Fra terminalen

`omarchy setup keyboard` og `omarchy setup input` åpner de samme velgerne som menyen. For å legge til ett språk direkte bruker du `omarchy setup input mozc`, `hangul`, `pinyin`, `chewing` eller `cangjie5`.
