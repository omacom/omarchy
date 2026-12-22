# Tastatur, mus, styreflate

Tastaturlayouter og inndataspråk velges fra Omarchy-menyen (`Super + Space`), under _Setup > Keyboard_. Alt finere, som tastaturgjentakelseshastighet, pekefølsomhet, naturlig rulling og styreflatebevegelser, settes under _Setup > Input_, som åpner inndatainnstillingene dine i redigeringsprogrammet ditt. Alt du setter der, erstatter standardene i Omarchy.

## Tastaturlayouter

Velg layoutene du skriver med, som engelsk og fransk, under _Setup > Keyboard > Keyboard Inputs_. Valgene er de samme som installasjonsprogrammet tilbød. Med mer enn én trykker du `Super + I` for å bla gjennom dem og `Super + Shift + I` for å gå tilbake, eller bruker tastaturindikatoren som vises til høyre på topplinjen.

## Finjustere tastatur, mus og styreflate

Hyprland lar deg konfigurere alle inndataene dine i stor detalj. Du kan gjøre tastaturgjentakelsen supersonisk rask eller få styreflaten til å bruke naturlig rulling. Her er et eksempel på hva du kan legge inn under _Setup > Input_:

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

### Komponeringstasten

CapsLock fungerer som vanlig Caps Lock, og `Shift + CapsLock` er komponeringstasten, tasten som starter [raske emojier](10-hotkeys.md#quick-emojis) og [andre fullføringer](10-hotkeys.md#quick-completions). Hvis du heller vil ha komponeringstasten et annet sted, erstatter du `omarchy:shift_caps_compose` i `kb_options`. Dette eksemplet flytter for eksempel komponeringstasten til Right Alt:

```lua
hl.config({
  input = {
    kb_options = "compose:ralt",
  },
})
```

### Bruke Alt som Super

På enkelte tastaturer er det ikke praktisk å bruke Windows- eller Cmd-tasten som Super. Du kan bytte den med Alt med denne endringen:

```lua
hl.config({
  input = {
    kb_options = "omarchy:shift_caps_compose,altwin:swap_alt_win",
  },
})
```

### Funksjonstaster

Den øverste raden på et tastatur på en bærbar PC sender medietastene (volum, lysstyrke og så videre) som standard, og å holde inne `Fn` gir F1-F12. `Fn + Esc` låser det motsatt vei til du trykker på det igjen.

De fleste tastaturer husker den låsen selv. ASUS-bærbare og tastaturer i Apple-stil overlater det til Linux, som starter dem på medietastene ved hver oppstart. For å få dem til å starte på F1-F12 i stedet kjører du `omarchy device keyboard toprow fnkeys` (og `omarchy device keyboard toprow mediakeys` for å gå tilbake). På enkelte bærbare trer det i kraft etter en omstart. Apple Silicon-Macer beholder sin egen innstilling.

## Styreflatebevegelser

Sveip på styreflaten for å bevege deg rundt på skrivebordet:

| Bevegelse | Handling |
| --- | --- |
| Tre fingre til venstre / høyre | Forrige / neste arbeidsområde, inkludert tomme |
| Tre fingre opp | Veksle AI-konsollen |
| Tre fingre ned | Åpne Omarchy-menyen |
| Fire fingre til venstre / høyre | Flytt det aktive vinduet til forrige / neste arbeidsområde |
| Fire fingre ned | Veksle fullskjerm |

For å endre en, opphev den under _Setup > Input_ før du legger til din egen [styreflatebevegelse](https://wiki.hypr.land/Configuring/Advanced-and-Cool/Gestures/), siden Hyprland ikke tar to bevegelser på samme fingre og retning:

```lua
hl.gesture({ fingers = 3, direction = "up", action = "unset" })
hl.gesture({ fingers = 3, direction = "up", action = "fullscreen" })
```

For å slå av alle bevegelsene til Omarchy setter du `omarchy_default_gestures = false` nær toppen av `~/.config/hypr/hyprland.lua`, før standardene til Omarchy lastes.

På Dell XPS-bærbare med haptisk styreflate kan du også sette klikkstyrken til lav, middels eller høy under _Trigger > Hardware > Touchpad Haptics_.

## Skrive på kinesisk, japansk og koreansk

Disse språkene skrives via en inntastingsmetode: du taster lyder eller strøk på et vanlig tastatur, og inntastingsmetoden gjør dem om til tegn. Omarchy setter opp en for deg og gir alle språkene de samme hurtigtastene for bytte.

### Sette det opp

Ved installasjon velger du japansk, koreansk, kinesisk (forenklet, Pinyin), Taiwan (Zhuyin) eller Hong Kong (Cangjie) når installasjonsprogrammet spør om tastaturet ditt. Omarchy konfigurerer tastaturet og den tilhørende inntastingsmetoden automatisk, også under frakoblet førstegangsoppsett.

| Valg i installasjonsprogrammet | Inntastingsmetode |
| --- | --- |
| Japansk | Mozc |
| Japansk (US keyboard) | Mozc med en US-tastaturlayout |
| Koreansk | Standard Hangul med to sett |
| Kinesisk (forenklet, Pinyin) | Pinyin |
| Taiwan (Zhuyin) | Chewing, i sin standard Zhuyin-ordning |
| Hong Kong (Cangjie) | Cangjie, med tegnformer fra Hong Kong |

Etter installasjon legger du til eller fjerner inntastingsmetoder under _Setup > Keyboard > Input Methods_. Som _Keyboard Inputs_ åpnes velgeren inne i Omarchy-menyen med gjeldende valg avkrysset. Klikk eller trykk `Enter` for å veksle et valg, og hver endring trer i kraft umiddelbart. Å velge bort en inntastingsmetode fjerner den fra syklusen uten å avinstallere den, og tastaturlayouten forblir tilgjengelig.

Å velge et inntastingsspråk endrer ikke skrivebordsspråket. Motsatt vei: å velge japansk, koreansk eller kinesisk under _Setup > Region > Language_ legger til inntastingsmetoden for det når du ikke har noen ennå.

### Bytte mens du skriver

Skriving starter i latinsk modus.

| Tast | Hva den gjør |
| --- | --- |
| `Super + I` | Blar til neste inntastingsmetode eller tastaturlayout |
| `Super + Shift + I` | Blar tilbake, så med tre konfigurerte kan du bevege deg mellom to naboer |
| Trykk på `Shift` alene | Går ut av en inntastingsmetode som Pinyin til latinske bokstaver, og tilbake igjen ved neste trykk, på samme måte som Sogou, Microsoft Pinyin og macOS fungerer. `Shift` pluss en bokstav skriver fortsatt en stor bokstav. |
| 全角/半角 (japanske tastaturer) | Veksler japansk inntasting |
| 変換 / 無変換 (japanske tastaturer) | Slår japansk inntasting på / av |
| 한/영 (koreansk) | Slår Hangul på og av |
| 한자 (koreansk) | Konverterer til Hanja |

Med koreansk fungerer 한/영 og 한자 enten tastaturet ditt har egne taster eller sender Right Alt og Right Ctrl for dem, som mange bærbare gjør. Så Right Alt og Right Ctrl er ikke vanlige modifikasjonstaster der, og diktering veksles med `Alt + Space` i stedet.

Tastaturindikatoren vises til høyre på topplinjen når du har mer enn én tastaturlayout eller inntastingsmetode. Klikk på den for å bytte inntastingsspråk; japansk viser あ for hiragana. Hvis du også har flere tastaturlayouter, høyreklikker du på indikatoren for å bla gjennom dem.

For å velge mellom japanske tegnvalg, bytt til japansk, skriv et ord som `nihongo`, og trykk deretter `Space` to ganger. Trykk `Enter` for å godta valget ditt.

### Greit å vite

- Hangul-, Zhuyin- og Cangjie-taster forblir i sine standardposisjoner selv når du skriver latinske bokstaver med Dvorak, Colemak eller AZERTY. Hvis dine ikke gjør det, fordi du la til Hangul eller Chewing på en eldre versjon av Omarchy, velg det bort og velg det på nytt under _Setup > Keyboard > Input Methods_ for å flytte tastene dit. Omarchy lar en motor du allerede skriver med, være i fred.
- `Ctrl + Space` forblir tilgjengelig for Tmux og Herdr, og `Shift + CapsLock` forblir komponeringstasten.
- `Super + I` fungerer sammen med alle Fcitx-bytetaster du allerede bruker, og dine egendefinerte bytetaster bevares. Du kan overstyre hurtigtasten under _Setup > Keyboard > Keybindings_.
- Quick, Boshiamy og Array kommer i samme pakke som Cangjie og vises i _Input Methods_-velgeren.
- Inntastingsmetoder og komponeringstasten kjører begge på [Fcitx5](https://fcitx-im.org/)-tjenesten som allerede kjører i hver økt. For alternative motoroppsett eller taster, installer innstillingsverktøyet for den med `omarchy pkg add fcitx5-configtool` og start det fra en terminal.

### Fra terminalen

`omarchy setup keyboard` og `omarchy setup input` åpner de samme velgerne som menyen. For å legge til ett språk direkte, bruk `omarchy setup input mozc`, `hangul`, `pinyin`, `chewing` eller `cangjie5`.
