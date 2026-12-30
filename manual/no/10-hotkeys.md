# Hurtigtaster

Dette er referansen for alle hurtigtaster Omarchy setter opp. Du trenger ikke lære den utenat: `Super + K` viser alle de viktigste hurtigtastene på skjermen (`Super + Alt + K` for Tmux-hurtigtastene og `Super + Ctrl + K` for Herdr-hurtigtastene). Hvis du akkurat har begynt, les [vinduer og arbeidsområder](08-navigation.md) først.

Super er Windows-tasten på et PC-tastatur og Command på et Mac-tastatur.

## Hvordan hurtigtaster er lagt opp

Hver hurtigtast ligger på et plan, bestemt av modifikatortastene, og hvert plan har én jobb. Det er det som hindrer hurtigtastene i å flyte sammen, og det betyr at du som regel kan gjette hvor noe bor.

| Plan | Hva som bor der | Eksempler |
| --- | --- | --- |
| `Super + key` | Systemet: vinduer, arbeidsområder, oppsett og kjernemenyer | `Super + Space` Omarchy-menyen, `Super + W` lukk vindu, `Super + F` fullskjerm |
| `Super + Shift + key` | Apper | `Super + Shift + B` nettleser, `Super + Shift + E` e-post, `Super + Shift + N` redigeringsprogram |
| `Super + Ctrl + key` | Paneler og systemmenyer | `Super + Ctrl + A` lyd, `Super + Ctrl + N` nettverk, `Super + Ctrl + C` opptaksmeny |
| `Super + Ctrl + Alt + key` | Hurtighandlinger og meldinger | `Super + Ctrl + Alt + T` vis klokkeslett, `Super + Ctrl + Alt + B` batteri, `Super + Ctrl + Alt + C` skjermbilde |

Å legge til `Alt` på en hurtigtast gir deg en variant av det samme, aldri noe helt annet:

- `Super + Shift + B` åpner nettleseren; `Super + Shift + Alt + B` åpner et privat vindu
- `Super + Shift + E` åpner e-post; `Super + Shift + Alt + E` starter en ny en
- `Super + F` går til fullskjerm; `Super + Alt + F` går til full bredde
- `Super + Ctrl + C` åpner opptaksmenyen; `Super + Ctrl + Alt + C` hopper over menyen og tar et skjermbilde

Når du legger til en hurtigtast:

1. Velg planet ut fra hva den gjør, velg deretter tasten.
2. Ikke flytt en eksisterende hurtigtast for å lage plass. Finn en ledig tast på riktig plan.
3. Bruk bare `Alt` for en variant av hurtigtasten uten den.

Noen få hurtigtaster bryter disse reglene fordi de er praktiske. `Shift` med en piltast eller `Tab` flytter eller reverserer i stedet for å åpne en app, og `Print`, medietastene, `Alt + Tab` og `Ctrl + Alt + Del` fungerer slik de gjør overalt ellers. De er unntak, ikke mønstre du skal kopiere.

Hvis en standard ikke passer deg (for eksempel at du vil ha `Super + Shift + S` for skjermbilder som på Windows), bind den på nytt under _Setup > Keyboard > Keybindings_ i Omarchy-menyen.

## Navigering

Se [vinduer og arbeidsområder](08-navigation.md) for en gjennomgang av disse.

### Menyer og hjelp

| Hurtigtast | Funksjon |
| --- | --- |
| `Super + Space` | Omarchy-menyen (apper og alt annet) |
| `Super + Alt + Space` | Apprutenett |
| `Super + D` | Start eller stopp å snakke med Omi (si «stop» for å avslutte) |
| `Super + Escape` | Systemmeny (hvilemodus, omstart osv.) |
| `Super + Ctrl + L` | Lås datamaskinen |
| `Super + K` | Vis alle hurtigtaster |
| `Super + Alt + K` | Vis tmux-hurtigtaster |
| `Super + Ctrl + K` | Vis herdr-hurtigtaster |
| `Super + I` | Bytt inndataspråk (med mer enn ett oppsett eller én inndatametode) |
| `Super + Shift + I` | Bytt inndataspråk tilbake |

### Vinduer og fokus

| Hurtigtast | Funksjon |
| --- | --- |
| `Super + W` or `Super + Q` | Lukk vindu |
| `Ctrl + Alt + Del` | Lukk alle vinduer |
| `Super + M` | Minimer vindu til dokken |
| `Super + T` | Veksle vindu mellom flislagt/flytende |
| `Super + J` | Veksle vindusposisjon (vannrett/loddrett) |
| `Super + O` | Veksle om vindu skal sprette inn i sticky'n'floating |
| `Super + F` | Gå til fullskjerm |
| `Super + Alt + F` | Gå til full bredde |
| `Super + Ctrl + F` | Gå til fullskjerm inni vinduet |
| `Super + Arrow` | Flytt fokus til vindu i piltastens retning, og kryss til skjermen på den siden ved skjermkanten |
| `Super + Shift + Arrow` | Bytt vindu med et annet i piltastens retning, inkludert ett på skjermen på den siden |
| `Super + Left Mouse` | Dra vindu rundt |
| `Super + Right Mouse` | Endre størrelse på vindu |
| `Alt + Tab` | Bla forover gjennom vinduer på det aktive arbeidsområdet |
| `Alt + Shift + Tab` | Bla bakover gjennom vinduer på det aktive arbeidsområdet |

### Oppsett

| Hurtigtast | Funksjon |
| --- | --- |
| `Super + L` | Bla gjennom oppsettene dwindle, floating og scrolling |
| `Super + Alt + L` | Bla gjennom oppsettene i motsatt rekkefølge |

### Arbeidsområder

| Hurtigtast | Funksjon |
| --- | --- |
| `Super + 1…9/0` | Hopp til et bestemt arbeidsområde (0 er 10) på skjermen med fokus |
| `Super + Tab` | Hopp til neste arbeidsområde på skjermen med fokus |
| `Super + Shift + Tab` | Hopp til forrige arbeidsområde på skjermen med fokus |
| `Super + Ctrl + Tab` | Hopp til tidligere arbeidsområde på skjermen med fokus |
| `Super + Shift + 1…9/0` | Flytt vindu til arbeidsområde på skjermen med fokus |
| `Super + Shift + Alt + 1…9/0` | Flytt vindu til arbeidsområde på skjermen med fokus uten å følge etter |
| `Super + Scroll Wheel` | Rull gjennom arbeidsområder på skjermen med fokus |
| `Super + S` | Slå full scratchpad av/på |
| `Super + Alt + S` | Flytt vindu til full scratchpad |
| `Super + U` | Vis eller skjul agentarbeidsområdet, der agenter jobber uten å være i veien for deg |
| `Super + the key above Tab` (gravaksent på amerikanske oppsett) | Slå Quake-konsollen av/på |
| `Super + Shift + the key above Tab` (gravaksent på amerikanske oppsett) | Flytt vindu til Quake-konsollen |

På en styreflate bytter sveip med tre og fire fingre arbeidsområder, flytter vinduer og åpner menyen og Quake-konsollen; se [tastatur, mus og styreflate](35-keyboard-mouse-trackpad.md) for bevegelsene.

### Skjermer og zoom

| Hurtigtast | Funksjon |
| --- | --- |
| `Super + Shift + Ctrl + Arrows` | Flytt vindu til skjermen i den retningen |
| `Super + Shift + Alt + Arrows` | Flytt arbeidsområde til skjermen i den retningen |
| `Ctrl + Alt + Tab`| Bla fokus forover gjennom skjermer |
| `Ctrl + Alt + Shift + Tab`| Bla fokus bakover gjennom skjermer |
| `Super + /` | Gå forover gjennom alternativer for skjermskalering |
| `Super + Alt + /` | Gå bakover gjennom alternativer for skjermskalering |
| `Super + Ctrl + Z` | Zoom inn på skjermen (gjenta for mer zoom) |
| `Super + Ctrl + Alt + Z` | Zoom helt ut fra skjermen |

### Endre størrelse på vinduer

| Hurtigtast | Funksjon |
| --- | --- |
| `Super + Minus` | Utvid vindu til venstre |
| `Super + Equal` | Krymp vindu til venstre |
| `Super + Shift + Minus` | Krymp vindu oppover |
| `Super + Shift + Equal` | Utvid vindu nedover |
| `Super + Alt + Minus/Equal` | Samme størrelsesendring i mindre trinn |
| `Super + Ctrl + Minus/Equal` | Samme størrelsesendring i større trinn |
| `Super + Alt + Home` | Lagre vindusbredde |
| `Super + Home` | Gjenopprett lagret vindusbredde |

Størrelsesendring bruker de to tastene til høyre for 0, uansett hva tastaturet ditt har trykt på dem: `-` og `=` på amerikanske tastaturer, `+` og `´` på danske og svenske, `+` og `\` på norske, `ß` og `´` på tyske, `'` og `¡` på spanske og `-` og `^` på japanske (JIS). `Super + K` lister dem slik tastaturet ditt trykker dem. På JIS er `Super + ^` det samme som `Super + Equal`, mens `Super + Shift + -` (som skriver `=`) er `Super + Shift + Minus`. Skjermskalering og passordbehandleren bruker `/`; på oppsett som bare skriver `/` med Shift, slik de fleste europeiske gjør, bruker de tasten til venstre for høyre Shift i stedet (`-` på danske og tyske).

### Vindusgrupper

| Hurtigtast | Funksjon |
| --- | --- |
| `Super + G` | Slå vindusgruppering av/på |
| `Super + Alt + G` | Flytt vindu ut av gruppering |
| `Super + Alt + Tab` | Bla mellom vinduer i gruppering |
| `Super + Alt + Shift + Tab` | Bla bakover mellom vinduer i gruppering |
| `Super + Alt + Scroll Wheel` | Bla mellom vinduer i gruppering |
| `Super + Alt + 1/2/3/4/5` | Hopp til et bestemt vindu i gruppering |
| `Super + Alt + Arrow` | Flytt vindu inn i gruppering i piltastens retning, inkludert ett på skjermen på den siden |
| `Super + Ctrl + Left/Right` | Beveg deg mellom vinduer inni en flisleggingsgruppe |

## Systemkontroller

| Hurtigtast                  | Funksjon              |
| ----------------------- | --------------------- |
| `Super + Ctrl + A`           | Lydpanel    |
| `Super + Ctrl + B`           | Bluetooth-panel    |
| `Super + Ctrl + N`           | Wifi-/nettverkspanel    |
| `Super + Ctrl + D`           | Skjermpanel    |
| `Super + Ctrl + P`           | Strømpanel    |
| `Super + Ctrl + X`           | Agentpanel    |
| `Super + Ctrl + Alt + D`           | Kalenderpanel    |
| `Super + Ctrl + Alt + E`           | Verdensurpanel    |
| `Super + Ctrl + 1-9`           | Slå av/på panel på linjen etter posisjon    |
| `Super + Ctrl + S` | Delemeny (via LocalSend) |
| `Super + Ctrl + C` | Opptaksmeny (skjermbilde, opptak, fargevelger) |
| `Super + Ctrl + O` | Vekslemeny |
| `Super + Ctrl + H` | Maskinvaremeny |
| `Super + Ctrl + E` | Emoji-velger |
| `Super + Ctrl + .` | Transkod medier |
| `Super + Shift + Ctrl + A` | Start standardagenten din |
| `Power`-tasten | Systemmeny |
| `Super + Shift + Copilot`-tasten | Omarchy-menyen |

## Justeringer

| Hurtigtast                  | Funksjon              |
| ----------------------- | --------------------- |
| `Shift + Brightness Up` | Maksimal skjermlysstyrke |
| `Shift + Brightness Down` | Minimal skjermlysstyrke |
| `Alt + Brightness Up/Down` | Presise lysstyrkeendringer på 1 % |
| `Alt + Volume Up/Down` | Presise volumendringer på 1 % |
| `Keyboard Brightness Up/Down` | Tastaturbaklys lysere/dempet |
| `Keyboard Backlight` | Bla gjennom nivåene for tastaturbaklys |
| `Ctrl + Brightness Up/Down` | Tastaturbaklys lysere/dempet, på tastaturer uten egne taster |
| `Mic Mute` | Demp mikrofonen |
| `Shift + Mute` | Bytt lydutgang |
| `Touchpad Toggle` | Slå styreflaten på eller av |
| `Display`-tasten | Bla gjennom arbeidsområdeoppsettet |
| `Alt + Play` | Neste spor |
| `Alt + Shift + Play` | Forrige spor |

## Starte apper

| Hurtigtast                  | Funksjon              |
| ----------------------- | --------------------- |
| `Super + Return`           | Terminal    |
| `Super + Alt + Return` | Tmux-terminal |
| `Super + Ctrl + Return` | Herdr (agentbehandler) |
| `Super + Shift + Return` or `Super + Shift + B`  | Nettleser    |
| `Super + Shift + Alt + B`           | Nettleser (privat/inkognito)    |
| `Super + Shift + F`           | Filbehandler    |
| `Super + Shift + Alt + F`           | Filbehandler i terminalens cwd    |
| `Super + Shift + M`           | Musikk (Spotify)    |
| `Super + Shift + Alt + M`           | Musikk (cliamp)    |
| `Super + Shift + /`           | Passordbehandler (1password)    |
| `Super + Shift + Q` or `Calculator`-tasten  | Kalkulator (Omacalc)    |
| `Super + Shift + D`           | Docker (lazydocker, når den er installert)    |
| `Super + Shift + T`           | Aktivitet (btop)    |
| `Super + Shift + N`           | Redigeringsprogram (Plain, eller standarden du har valgt)  |
| `Super + Shift + C`           | Kalender ([HEY](https://hey.com/))  |
| `Super + Shift + E`           | E-post ([HEY](https://hey.com/))  |
| `Super + Shift + Alt + E`           | Ny e-post ([HEY](https://hey.com/))  |
| `Super + Shift + A`           | AI (ChatGPT)  |
| `Super + Shift + Alt + A`           | AI (Grok)  |
| `Super + Shift + G`           | Meldinger (Signal)  |
| `Super + Shift + P`           | Google Photos  |
| `Super + Shift + S`           | Google Maps  |
| `Super + Shift + Alt + G`           | Meldinger (WhatsApp)  |
| `Super + Shift + Ctrl + G`           | Meldinger (Google)  |
| `Super + Shift + O`           | Obsidian  |
| `Super + Shift + W`           | Skriving (Omawrite)  |
| `Super + Shift + X`           | X |
| `Super + Shift + Alt + X`           | X (nytt innlegg) |
| `Super + Shift + Y`           | YouTube |

Endre eller legg til hurtigtaster under _Setup > Keyboard > Keybindings_.

På Kina-utgaven går hurtigtastene for tjenester som ikke fungerer i Fastlands-Kina, til sine lokale erstatninger: `Super + Shift + A` åpner DeepSeek, `Super + Shift + Alt + A` Qwen, `Super + Shift + Y` Bilibili, `Super + Shift + S` Amap og `Super + Shift + X` Weibo. Hurtigtastene for Spotify, Signal, HEY, WhatsApp, Google Messages og Google Photos er ikke bundet der.

## Universell utklippstavle

| Hurtigtast                  | Funksjon              |
| ----------------------- | --------------------- |
| `Super + A`           | Velg alt i apper som støtter `Ctrl + A`    |
| `Super + C`           | Kopier    |
| `Super + X`           | Klipp ut (ikke i terminal)    |
| `Super + V`           | Lim inn    |
| `Super + Ctrl + V`           | Utklippstavlebehandler    |

Disse fungerer overalt, også i terminalen. Se [utklippstavle](11-unified-clipboard-history.md).

## Opptak

| Hurtigtast              | Funksjon                       |
| ------------------- | ------------------------------ |
| `Print Screen`            | Skjermbilde                      |
| `Super + Ctrl + Alt + C`            | Skjermbilde (samme bilde, for tastaturer uten Print Screen-tast) |
| `Super + Ctrl + C` | Opptaksmeny |
| `Alt + Print Screen`            | Skjermopptak                     |
| `Super + Shift + Ctrl + Alt + C` | Skjermopptak uten lyd, uten menyen (trykk igjen for å stoppe) |
| `Super + Print Screen` | Fargevelger |
| `Super + Ctrl + Print Screen` | Tekstuttrekk til utklippstavlen |
| `Super + Alt + [` | Gjør webkameraoverlegget mindre under opptak |
| `Super + Alt + ]` | Gjør webkameraoverlegget større under opptak |
| `Alt + Shift + L` | Kopier gjeldende URL fra webapp eller nettleser |
| `Alt + Shift + D` | Last ned videoen på gjeldende side til `~/Videos` |
| `Alt + Space` | Start/stopp diktering (krever _Setup > Dictation > Engine_) |
| `Right Alt` | Hold for å diktere (krever _Setup > Dictation > Engine_) |

Med skjermopptak spør hurtigtasten først hvilken lyd du vil ha, deretter starter opptaket. Trykk den igjen for å stoppe. Se [skjermbilder og opptak](14-screenshots-recording.md) for detaljene.

Alle opptaksalternativer er også tilgjengelige under _Trigger > Capture_ i Omarchy-menyen (`Super + Space`).

## Varsler

| Hurtigtast                  | Funksjon              |
| ----------------------- | --------------------- |
| `Super + ,` | Handle på siste varsel: åpne det eller trykk på den eneste knappen, velg blant valgene, eller avvis det når det ikke har noen  |
| `Super + Shift + ,` | Avvis alle varsler |
| `Super + Ctrl + ,` | Styr varsler med tastaturet  |
| `Super + Alt + ,` | Avvis siste varsel  |
| `Super + Shift + Alt + ,` | Åpne varselhistorikk  |
| `Super + Ctrl + Alt + ,` | Slå demping av varsler av/på  |

## Stil

| Hurtigtast                  | Funksjon              |
| ----------------------- | --------------------- |
| `Super + Ctrl + T` | Velg et nytt tema (også `Super + Ctrl + Shift + Space`) |
| `Super + Ctrl + W` | Velg temabakgrunn (også `Super + Ctrl + Space`) |
| `Super + Backspace` | Slå gjennomsiktighet på et vindu av/på |
| `Super + Ctrl + Backspace` | Slå kvadratisk sideforhold for ett enkelt vindu av/på |

Legg til dine egne bakgrunnsbilder med _Appearance > Background > Install_ i Omarchy-menyen.

Alle stilalternativer er også tilgjengelige under _Appearance_ i Omarchy-menyen (`Super + Space`).

## Av/på-brytere

| Hurtigtast                  | Funksjon              |
| ----------------------- | --------------------- |
| `Super + Ctrl + I` | Slå låsing ved inaktivitet av/på |
| `Super + Ctrl + Delete` | Slå bærbar-skjermen på/av |
| `Super + Ctrl + Alt + Delete` | Slå speiling av bærbar-skjermen av/på |
| `Super + Shift + Space` | Slå topplinjen av/på  |
| `Shift + Play` | Bytt til neste mediekilde |
| `Super + Shift + Backspace` | Slå vindusgap av/på |
| `Super + Ctrl + Alt + F` | Slå fullskjermsskrivebord av/på (topplinje + vindusgap) |

## Påminnelser

| Hurtigtast                  | Funksjon              |
| ----------------------- | --------------------- |
| `Super + Ctrl + R` | Sett en påminnelse  |
| `Super + Ctrl + Alt + R` | Se alle påminnelser  |
| `Super + Ctrl + Shift + R` | Slett alle påminnelser  |

## Meldinger

| Hurtigtast                  | Funksjon              |
| ----------------------- | --------------------- |
| `Super + Ctrl + Alt + T` | Vis klokkeslett som varsel  |
| `Super + Ctrl + Alt + B` | Vis batteri som varsel  |
| `Super + Ctrl + Alt + W` | Slå vær som varsel av/på  |

## Tmux

De fleste Tmux-hurtigtaster starter med prefikstasten: trykk på den, slipp, og trykk deretter på neste tast. Prefikset er `Ctrl + Space` (`Ctrl + B` fungerer også). Du kan endre disse hurtigtastene i `~/.config/tmux/tmux.conf`. Se [terminal](25-terminal.md#tmux) for hva Tmux er.

### Ruter

| Hurtigtast                  | Funksjon              |
| ----------------------- | --------------------- |
| `Prefix + v` | Del rute ved siden av (loddrett) |
| `Prefix + h` | Del rute nedenfor (vannrett) |
| `Prefix + x` | Avslutt rute |
| `Prefix + z` | Slå rutezoom av/på (fullskjerm) |
| `Alt + Return` | Del rute nedenfor (uten prefiks) |
| `Alt + Shift + Return` | Del rute ved siden av (uten prefiks) |
| `Alt + Escape` | Avslutt rute (uten prefiks) |
| `Ctrl + Alt + Arrows` | Beveg deg mellom ruter |
| `Ctrl + Alt + Shift + Arrows` | Endre størrelse på ruter |

### Vinduer

| Hurtigtast                  | Funksjon              |
| ----------------------- | --------------------- |
| `Prefix + c` | Nytt vindu |
| `Prefix + k` | Avslutt vindu |
| `Prefix + r` | Gi vindu nytt navn |
| `Alt + 1-9` | Gå til et bestemt vindu |
| `Alt + Arrow Left/Right` | Beveg deg mellom vinduer |
| `Alt + Shift + Arrow Left/Right` | Flytt vindu til venstre/høyre |

### Økter

| Hurtigtast                  | Funksjon              |
| ----------------------- | --------------------- |
| `Prefix + C` | Ny økt |
| `Prefix + K` | Avslutt økt |
| `Prefix + R` | Gi økt nytt navn |
| `Prefix + N` | Neste økt |
| `Prefix + P` | Forrige økt |
| `Alt + Arrow Up/Down` | Beveg deg mellom økter |
| `Prefix + s` | List opp økter |
| `Prefix + d` | Koble fra økt |

### Kopimodus (vi-stil)

| Hurtigtast                  | Funksjon              |
| ----------------------- | --------------------- |
| `Prefix + [` | Gå inn i kopimodus |
| `v` | Start markering (i kopimodus) |
| `y` | Kopier markering (i kopimodus) |

### Generelt

| Hurtigtast                  | Funksjon              |
| ----------------------- | --------------------- |
| `Prefix + q` | Last konfigurasjon på nytt |
| `Prefix + ?` | Vis Tmux-hurtigtaster |
| `Prefix + :` | Ledetekst for kommandoer |

### Tmux-oppsettfunksjoner

Disse funksjonene må kjøres inni en Tmux-økt. Se [Tmux-oppsettfunksjoner](25-terminal.md#tmux-layout-functions) for hvordan hver av dem ser ut.

| Kommando | Funksjon |
| ------- | -------- |
| `tdl <ai> [<second_ai>]` | Lag utvikleroppsett med redigeringsprogram, AI og terminal |
| `tdlm <ai> [<second_ai>]` | Lag utvikleroppsett per undermappe |
| `tds` | Lag utviklerfirkant med redigeringsprogram, diff-overvåker, terminal og opencode |
| `tsl <count> <command>` | Lag svermoppsett med flere ruter |

## Ghostty-terminal

Ghostty er en av [terminalene](25-terminal.md) du kan installere med _Install > Terminal_ i Omarchy-menyen.

| Hurtigtast                  | Funksjon              |
| ----------------------- | --------------------- |
| `Ctrl + Shift + E` | Ny deling nedenfor |
| `Ctrl + Shift + O` | Ny deling ved siden av |
| `Ctrl + Alt + Arrows` | Beveg deg mellom delinger |
| `Super + Ctrl + Shift + Arrows` | Endre deling med 10 linjer |
| `Super + Ctrl + Shift + Alt + Arrows` | Endre deling med 100 linjer |
| `Ctrl + Shift + T` | Ny fane  |
| `Ctrl + Shift + Arrows` | Beveg deg mellom faner |
| `Alt + Numbers` | Gå til en bestemt fane |
| `Shift + Pg Up/Down` | Rull i historikken |
| `Ctrl + Left mouse` | Åpne lenke i nettleser |

## Filbehandler

| Hurtigtast              | Funksjon                       |
| ------------------- | ------------------------------ |
| `Ctrl + L`            | Gå til sti                     |
| `Space`               | Forhåndsvis fil (piltaster navigerer) |
| `Alt + Up`       | Gå opp til overordnet mappe        |

## Neovim (med lazyvim)

### Navigasjon

| Hurtigtast                   | Funksjon                        |
| ------------------------ | ------------------------------- |
| `Space`                    | Vis kommandoalternativer            |
| `Space Space`              | Åpne fil via fuzzy-søk      |
| `Space E`                  | Slå sidepanel av/på                  |
| `Space G G`                | Vis git-kontroller               |
| `Space S G`                | Søk i filinnhold             |
| `Ctrl + W W`               | Hopp mellom sidepanel og redigeringsprogram |
| `Ctrl + Left/right arrow`  | Endre størrelse på sidepanel          |
| `Shift + H`                      | Gå til filfane til venstre             |
| `Shift + L`                      | Gå til filfane til høyre            |
| `Space B D`                | Lukk filfane                  |

### Mens du er i sidepanelet

| Hurtigtast                   | Funksjon                        |
| ------------------------ | ------------------------------- |
| `A`                        | Legg til ny fil i overordnet mappe      |
| `Shift + A`                | Legg til ny undermappe i overordnet mappe    |
| `D`                        | Slett markert fil/mappe     |
| `M`                        | Flytt markert fil/mappe       |
| `R`                        | Gi markert fil/mappe nytt navn     |
| `?`                        | Vis hjelp for alle kommandoer      |

[Se alle Neovim-hurtigtastene som er konfigurert av LazyVim](https://www.lazyvim.org/keymaps).

## Hurtigemojier

Du kan bruke `Super + Ctrl + E` for å vise en fullstendig emoji-velger som skriver valget ditt rett inn i appen du er i, eller du kan bruke disse hurtigtilgangsalternativene. Trykk på `Shift + CapsLock`, slipp, og skriv deretter de to tastene som følger.

| Hurtigtast       | EM | Ledetråd       |
| ------------ | -- | ---------- |
| `Shift + CapsLock M S` | 😄 | smil      |
| `Shift + CapsLock M C` | 😂 | gråt        |
| `Shift + CapsLock M L` | 😍 | kjærlighet       |
| `Shift + CapsLock M V` | ✌️ | seier    |
| `Shift + CapsLock M H` | ❤️ | hjerte      |
| `Shift + CapsLock M Y` | 👍 | ja        |
| `Shift + CapsLock M N` | 👎 | nei         |
| `Shift + CapsLock M F` | 🖕 | faen       |
| `Shift + CapsLock M W` | 🤞 | ønske       |
| `Shift + CapsLock M R` | 🤘 | rock       |
| `Shift + CapsLock M K` | 😘 | kyss       |
| `Shift + CapsLock M E` | 🙄 | himling med øynene    |
| `Shift + CapsLock M I` | 😉 | blink       |
| `Shift + CapsLock M P` | 🙏 | be |
| `Shift + CapsLock M D` | 🤤 | sikle      |
| `Shift + CapsLock M M` | 💰 | penger      |
| `Shift + CapsLock M X` | 🎉 | xellebrate |
| `Shift + CapsLock M 1` | 💯 | 100%       |
| `Shift + CapsLock M T` | 🥂 | skål      |
| `Shift + CapsLock M O` |👌 | ok |
| `Shift + CapsLock M G` |👋 | hilsen |
| `Shift + CapsLock M A` |💪 | arm |
| `Shift + CapsLock M B` |🤯 | eksploderer |

## Hurtigfullføringer

| Hurtigtast       | Fullføring       |
| ------------ |  ---------- |
| `Shift + CapsLock Space Space` | — (mdash)   |
| `Shift + CapsLock Space N` | Navnet ditt (som skrevet inn under oppsettet)  |
| `Shift + CapsLock Space E` | E-postadressen din (som skrevet inn under oppsettet)  |

Du kan legge til flere av dine egne ved å redigere `~/.XCompose` og deretter kjøre `omarchy restart xcompose` i terminalen for å få endringene plukket opp.
