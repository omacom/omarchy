# Hurtigtaster

Dette er referansen for hver eneste hurtigtast Omarchy setter opp. Du trenger ikke lære den utenat: `Super + K` viser alle de viktigste hurtigtastene på skjermen (`Super + Alt + K` for Tmux-hurtigtastene og `Super + Ctrl + K` for Herdr-hurtigtastene). Hvis du akkurat har begynt, bør du lese [vinduer og arbeidsområder](08-navigation.md) først.

Super er Windows-tasten på et PC-tastatur og Command på et Mac-tastatur.

## Hvordan hurtigtaster er lagt opp

Hver hurtigtast ligger på et plan, bestemt av modifikatortastene, og hvert plan har én jobb. Det er det som hindrer hurtigtastene i å flyte sammen, og det betyr at du som regel kan gjette hvor noe bor.

| Plan | Hva som bor der | Eksempler |
| --- | --- | --- |
| `Super + key` | Systemet: vinduer, arbeidsområder, oppsett og kjernemenyer | `Super + Space` Omarchy-menyen, `Super + W` lukk vindu, `Super + F` fullskjerm |
| `Super + Shift + key` | Apper | `Super + Shift + B` nettleser, `Super + Shift + E` e-post, `Super + Shift + N` tekstredigerer |
| `Super + Ctrl + key` | Paneler og systemmenyer | `Super + Ctrl + A` lyd, `Super + Ctrl + N` nettverk, `Super + Ctrl + C` opptaksmeny |
| `Super + Ctrl + Alt + key` | Raske handlinger og meldinger | `Super + Ctrl + Alt + T` vis klokkeslett, `Super + Ctrl + Alt + B` batteri, `Super + Ctrl + Alt + C` skjermbilde |

Å legge `Alt` til en hurtigtast gir deg en variant av det samme, aldri noe helt annet:

- `Super + Shift + B` åpner nettleseren; `Super + Shift + Alt + B` åpner et privat vindu
- `Super + Shift + E` åpner e-post; `Super + Shift + Alt + E` starter en ny en
- `Super + F` går til fullskjerm; `Super + Alt + F` går til full bredde
- `Super + Ctrl + C` åpner opptaksmenyen; `Super + Ctrl + Alt + C` hopper over menyen og tar et skjermbilde

Når du legger til en hurtigtast:

1. Velg planet ut fra hva den gjør, og velg deretter tasten.
2. Ikke flytt en eksisterende hurtigtast for å lage plass. Finn en ledig tast på riktig plan.
3. Bruk bare `Alt` for en variant av hurtigtasten uten den.

Noen få hurtigtaster bryter disse reglene fordi det er praktisk. `Shift` med en piltast eller `Tab` flytter eller snur retningen i stedet for å åpne en app, og `Print`, medietastene, `Alt + Tab` og `Ctrl + Alt + Del` fungerer slik de gjør overalt ellers. De er unntak, ikke mønstre du skal kopiere.

Hvis en standard ikke passer deg (si at du vil ha `Super + Shift + S` til skjermbilder som på Windows), kan du binde den på nytt under _Setup > Keyboard > Keybindings_ i Omarchy-menyen.

## Navigering

Se [vinduer og arbeidsområder](08-navigation.md) for en gjennomgang av disse.

### Menyer og hjelp

| Hurtigtast | Funksjon |
| --- | --- |
| `Super + Space` | Omarchy-menyen (apper og alt annet) |
| `Super + Alt + Space` | App-rutenett |
| `Super + D` | Start eller stopp å snakke med Omavoice (si "stop" for å avslutte) |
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
| `Super + O` | Veksle vindu til sticky'n'floating |
| `Super + F` | Gå til fullskjerm |
| `Super + Alt + F` | Gå til full bredde |
| `Super + Ctrl + F` | Gå til fullskjerm inne i vindu |
| `Super + Arrow` | Flytt fokus til vindu i pilens retning, og kryss til skjermen på den siden ved skjermkanten |
| `Super + Shift + Arrow` | Bytt vindu med et annet i pilens retning, inkludert ett på skjermen på den siden |
| `Super + Left Mouse` | Dra vindu rundt |
| `Super + Right Mouse` | Endre størrelse på vindu |
| `Alt + Tab` | Bla fremover gjennom vinduer på det aktive arbeidsområdet |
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
| `Super + S` | Veksle full scratchpad |
| `Super + Alt + S` | Flytt vindu til full scratchpad |
| `Super + U` | Vis eller skjul agentarbeidsområdet, der agenter jobber uten å være i veien for deg |
| `Super + the key above Tab` (grave på amerikanske oppsett) | Veksle Quake-konsollen |
| `Super + Shift + the key above Tab` (grave på amerikanske oppsett) | Flytt vindu til Quake-konsollen |

På en styreflate bytter sveip med tre og fire fingre arbeidsområder, flytter vinduer og åpner menyen og Quake-konsollen; se [tastatur, mus og styreflate](35-keyboard-mouse-trackpad.md) for bevegelsene.

### Skjermer og zoom

| Hurtigtast | Funksjon |
| --- | --- |
| `Super + Shift + Ctrl + Arrows` | Flytt vindu til skjermen i den retningen |
| `Super + Shift + Alt + Arrows` | Flytt arbeidsområde til skjermen i den retningen |
| `Ctrl + Alt + Tab`| Bla fokus fremover gjennom skjermer |
| `Ctrl + Alt + Shift + Tab`| Bla fokus bakover gjennom skjermer |
| `Super + /` | Gå fremover gjennom alternativer for skjermskalering |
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
| `Super + Alt + Minus/Equal` | Samme endring av størrelse i mindre trinn |
| `Super + Ctrl + Minus/Equal` | Samme endring av størrelse i større trinn |
| `Super + Alt + Home` | Lagre vindusbredde |
| `Super + Home` | Gjenopprett lagret vindusbredde |

Endring av størrelse bruker de to tastene til høyre for 0, uansett hva tastaturet ditt har trykt på dem: `-` og `=` på amerikanske tastaturer, `+` og `´` på danske og svenske, `+` og `\` på norske, `ß` og `´` på tyske, `'` og `¡` på spanske og `-` og `^` på japanske (JIS). `Super + K` viser dem slik tastaturet ditt trykker dem. På JIS er `Super + ^` `Super + Equal`, mens `Super + Shift + -` (som skriver `=`) er `Super + Shift + Minus`. Skjermskalering og passordbehandleren bruker `/`; på oppsett som bare skriver `/` med Shift, slik de fleste europeiske gjør, bruker de i stedet tasten til venstre for høyre Shift (`-` på dansk og tysk).

### Vindusgrupper

| Hurtigtast | Funksjon |
| --- | --- |
| `Super + G` | Veksle vindusgruppering |
| `Super + Alt + G` | Flytt vindu ut av grupperingen |
| `Super + Alt + Tab` | Bla mellom vinduer i grupperingen |
| `Super + Alt + Shift + Tab` | Bla bakover mellom vinduer i grupperingen |
| `Super + Alt + Scroll Wheel` | Bla mellom vinduer i grupperingen |
| `Super + Alt + 1/2/3/4/5` | Hopp til et bestemt vindu i grupperingen |
| `Super + Alt + Arrow` | Flytt vindu inn i gruppering i pilens retning, inkludert ett på skjermen på den siden |
| `Super + Ctrl + Left/Right` | Beveg deg mellom vinduer inne i en flisleggingsgruppe |

## Systemkontroller

| Hurtigtast                  | Funksjon              |
| ----------------------- | --------------------- |
| `Super + Ctrl + A`           | Lydpanel    |
| `Super + Ctrl + B`           | Bluetooth-panel    |
| `Super + Ctrl + N`           | Wifi/nettverkspanel    |
| `Super + Ctrl + D`           | Skjermpanel    |
| `Super + Ctrl + P`           | Strømpanel    |
| `Super + Ctrl + X`           | Agentpanel    |
| `Super + Ctrl + Alt + D`           | Kalenderpanel    |
| `Super + Ctrl + Alt + E`           | Verdensklokkepanel    |
| `Super + Ctrl + 1-9`           | Veksle linjepanel etter posisjon    |
| `Super + Ctrl + S` | Delingsmeny (via LocalSend) |
| `Super + Ctrl + C` | Opptaksmeny (skjermbilde, opptak, fargevelger) |
| `Super + Ctrl + O` | Vekslemeny |
| `Super + Ctrl + H` | Maskinvaremeny |
| `Super + Ctrl + E` | Emoji-velger |
| `Super + Ctrl + .` | Transkod medier |
| `Super + Shift + Ctrl + A` | Start standardagenten din |
| `Power` key | Systemmeny |
| `Super + Shift + Copilot` key | Omarchy-meny |

## Justeringer

| Hurtigtast                  | Funksjon              |
| ----------------------- | --------------------- |
| `Shift + Brightness Up` | Maksimal skjermlysstyrke |
| `Shift + Brightness Down` | Minimal skjermlysstyrke |
| `Alt + Brightness Up/Down` | Presise endringer av lysstyrke på 1 % |
| `Alt + Volume Up/Down` | Presise volumendringer på 1 % |
| `Keyboard Brightness Up/Down` | Baklys på tastaturet lysere/dempere |
| `Keyboard Backlight` | Bla gjennom nivåene for baklys på tastaturet |
| `Ctrl + Brightness Up/Down` | Baklys på tastaturet lysere/dempere, på tastaturer uten egne taster |
| `Mic Mute` | Demp mikrofonen |
| `Shift + Mute` | Bytt lydutgang |
| `Touchpad Toggle` | Slå styreflaten på eller av |
| `Display` key | Bla gjennom arbeidsområdeoppsettet |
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
| `Super + Shift + M`           | Music (Spotify)    |
| `Super + Shift + Alt + M`           | Music (cliamp)    |
| `Super + Shift + /`           | Passordbehandler (1password)    |
| `Super + Shift + Q` or `Calculator` key  | Kalkulator (Omacalc)    |
| `Super + Shift + D`           | Docker (lazydocker, når den er installert)    |
| `Super + Shift + T`           | Aktivitet (btop)    |
| `Super + Shift + N`           | Tekstredigerer (Plain, eller den du har valgt som standard)  |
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
| `Super + X`           | Klipp ut (ikke i terminalen)    |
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
| `Alt + Space` | Start/stopp diktering (krever _Setup > Defaults > Dictation_) |
| `Right Alt` | Hold inne for å diktere (krever _Setup > Defaults > Dictation_) |

Ved skjermopptak spør hurtigtasten først hvilken lyd du vil ha, og starter deretter opptaket. Trykk den igjen for å stoppe. Se [skjermbilder og opptak](14-screenshots-recording.md) for detaljene.

Alle opptaksalternativer er også tilgjengelige under _Trigger > Capture_ i Omarchy-menyen (`Super + Space`).

## Varsler

| Hurtigtast                  | Funksjon              |
| ----------------------- | --------------------- |
| `Super + ,` | Handle nyeste varsel: åpne det eller trykk på den eneste knappen, velg blant valgene, eller avvis det når det ikke har noen  |
| `Super + Shift + ,` | Avvis alle varsler |
| `Super + Ctrl + ,` | Styr varsler med tastaturet  |
| `Super + Alt + ,` | Avvis nyeste varsel  |
| `Super + Shift + Alt + ,` | Åpne varselhistorikk  |
| `Super + Ctrl + Alt + ,` | Veksle demping av varsler  |

## Stil

| Hurtigtast                  | Funksjon              |
| ----------------------- | --------------------- |
| `Super + Ctrl + T` | Velg et nytt tema (også `Super + Ctrl + Shift + Space`) |
| `Super + Ctrl + W` | Velg temabakgrunn (også `Super + Ctrl + Space`) |
| `Super + Backspace` | Veksle gjennomsiktighet på et vindu |
| `Super + Ctrl + Backspace` | Veksle kvadratisk format for enkeltvindu |

Legg til dine egne bakgrunnsbilder med _Appearance > Background > Install_ i Omarchy-menyen.

Alle stilalternativer er også tilgjengelige under _Appearance_ i Omarchy-menyen (`Super + Space`).

## Veksler

| Hurtigtast                  | Funksjon              |
| ----------------------- | --------------------- |
| `Super + Ctrl + I` | Veksle låsing ved inaktivitet |
| `Super + Ctrl + Delete` | Veksle skjermen på den bærbare av/på |
| `Super + Ctrl + Alt + Delete` | Veksle speiling av skjermen på den bærbare |
| `Super + Shift + Space` | Veksle topplinjen  |
| `Shift + Play` | Bytt til neste mediekilde |
| `Super + Shift + Backspace` | Veksle vindusavstand |
| `Super + Ctrl + Alt + F` | Veksle fullskjermsskrivebord (topplinje + vindusavstand) |

## Påminnelser

| Hurtigtast                  | Funksjon              |
| ----------------------- | --------------------- |
| `Super + Ctrl + R` | Sett en påminnelse  |
| `Super + Ctrl + Alt + R` | Se alle påminnelser  |
| `Super + Ctrl + Shift + R` | Fjern alle påminnelser  |

## Meldinger

| Hurtigtast                  | Funksjon              |
| ----------------------- | --------------------- |
| `Super + Ctrl + Alt + T` | Vis klokkeslett som varsel  |
| `Super + Ctrl + Alt + B` | Vis batteri som varsel  |
| `Super + Ctrl + Alt + W` | Veksle vær som varsel  |

## Tmux

De fleste Tmux-hurtigtaster starter med prefikstasten: trykk den, slipp den, og trykk deretter neste tast. Prefikset er `Ctrl + Space` (`Ctrl + B` fungerer også). Du kan endre disse hurtigtastene i `~/.config/tmux/tmux.conf`. Se [terminal](25-terminal.md#tmux) for hva Tmux er.

### Ruter

| Hurtigtast                  | Funksjon              |
| ----------------------- | --------------------- |
| `Prefix + v` | Del rute ved siden av (loddrett) |
| `Prefix + h` | Del rute under (vannrett) |
| `Prefix + x` | Avslutt rute |
| `Prefix + z` | Veksle rutezoom (fullskjerm) |
| `Alt + Return` | Del rute under (uten prefiks) |
| `Alt + Shift + Return` | Del rute ved siden av (uten prefiks) |
| `Alt + Escape` | Avslutt rute (uten prefiks) |
| `Ctrl + Alt + Arrows` | Beveg deg mellom ruter |
| `Ctrl + Alt + Shift + Arrows` | Endre størrelse på ruter |

### Vinduer

| Hurtigtast                  | Funksjon              |
| ----------------------- | --------------------- |
| `Prefix + c` | Nytt vindu |
| `Prefix + k` | Avslutt vindu |
| `Prefix + r` | Endre navn på vindu |
| `Alt + 1-9` | Gå til et bestemt vindu |
| `Alt + Arrow Left/Right` | Beveg deg mellom vinduer |
| `Alt + Shift + Arrow Left/Right` | Flytt vindu til venstre/høyre |

### Økter

| Hurtigtast                  | Funksjon              |
| ----------------------- | --------------------- |
| `Prefix + C` | Ny økt |
| `Prefix + K` | Avslutt økt |
| `Prefix + R` | Endre navn på økt |
| `Prefix + N` | Neste økt |
| `Prefix + P` | Forrige økt |
| `Alt + Arrow Up/Down` | Beveg deg mellom økter |
| `Prefix + s` | List opp økter |
| `Prefix + d` | Koble fra økt |

### Kopieringsmodus (vi-stil)

| Hurtigtast                  | Funksjon              |
| ----------------------- | --------------------- |
| `Prefix + [` | Gå inn i kopieringsmodus |
| `v` | Begynn markering (i kopieringsmodus) |
| `y` | Kopier markering (i kopieringsmodus) |

### Generelt

| Hurtigtast                  | Funksjon              |
| ----------------------- | --------------------- |
| `Prefix + q` | Last konfigurasjon på nytt |
| `Prefix + ?` | Vis Tmux-hurtigtaster |
| `Prefix + :` | Kommandolinje |

### Tmux-oppsettfunksjoner

Disse funksjonene må kjøres inne i en Tmux-økt. Se [Tmux-oppsettfunksjoner](25-terminal.md#tmux-layout-functions) for hvordan hver av dem ser ut.

| Kommando | Funksjon |
| ------- | -------- |
| `tdl <ai> [<second_ai>]` | Opprett utvikleroppsett med tekstredigerer, AI og terminal |
| `tdlm <ai> [<second_ai>]` | Opprett utvikleroppsett per undermappe |
| `tds` | Opprett utviklerfirkant med tekstredigerer, diff-overvåker, terminal og opencode |
| `tsl <count> <command>` | Opprett svermeoppsett med flere ruter |

## Ghostty Terminal

Ghostty er en av [terminalene](25-terminal.md) du kan installere med _Install > Terminal_ i Omarchy-menyen.

| Hurtigtast                  | Funksjon              |
| ----------------------- | --------------------- |
| `Ctrl + Shift + E` | Ny deling under |
| `Ctrl + Shift + O` | Ny deling ved siden av |
| `Ctrl + Alt + Arrows` | Beveg deg mellom delinger |
| `Super + Ctrl + Shift + Arrows` | Endre størrelse på deling med 10 linjer |
| `Super + Ctrl + Shift + Alt + Arrows` | Endre størrelse på deling med 100 linjer |
| `Ctrl + Shift + T` | Ny fane  |
| `Ctrl + Shift + Arrows` | Beveg deg mellom faner |
| `Alt + Numbers` | Gå til en bestemt fane |
| `Shift + Pg Up/Down` | Rull i historikken |
| `Ctrl + Left mouse` | Åpne lenke i nettleser |

## Filbehandler

| Hurtigtast              | Funksjon                       |
| ------------------- | ------------------------------ |
| `Ctrl + L`            | Gå til sti                     |
| `Space`               | Forhåndsvis fil (piltastene navigerer) |
| `Alt + Up`       | Gå opp til overordnet mappe        |

## Neovim (w/ lazyvim)

### Navigasjon

| Hurtigtast                   | Funksjon                        |
| ------------------------ | ------------------------------- |
| `Space`                    | Vis kommandoalternativer            |
| `Space Space`              | Åpne fil via fuzzy-søk      |
| `Space E`                  | Veksle sidefelt                  |
| `Space G G`                | Vis git-kontroller               |
| `Space S G`                | Søk i filinnhold             |
| `Ctrl + W W`               | Hopp mellom sidefelt og tekstredigerer |
| `Ctrl + Left/right arrow`  | Endre størrelse på sidefelt          |
| `Shift + H`                      | Gå til filfane til venstre             |
| `Shift + L`                      | Gå til filfane til høyre            |
| `Space B D`                | Lukk filfane                  |

### Mens du er i sidefeltet

| Hurtigtast                   | Funksjon                        |
| ------------------------ | ------------------------------- |
| `A`                        | Legg til ny fil i overordnet mappe      |
| `Shift + A`                | Legg til ny undermappe i overordnet mappe    |
| `D`                        | Slett markert fil/mappe     |
| `M`                        | Flytt markert fil/mappe       |
| `R`                        | Endre navn på markert fil/mappe     |
| `?`                        | Vis hjelp for alle kommandoer      |

[Se alle Neovim-hurtigtastene som er konfigurert av LazyVim](https://www.lazyvim.org/keymaps).

## Raske emojier

Du kan bruke `Super + Ctrl + E` til å vise en komplett emoji-velger som skriver valget ditt rett inn i appen du er i, eller du kan bruke disse alternativene for rask tilgang. Trykk `Shift + CapsLock`, slipp, og skriv deretter de to tastene som følger.

| Hurtigtast       | EM | Hint       |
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
| `Shift + CapsLock M E` | 🙄 | himling    |
| `Shift + CapsLock M I` | 😉 | blunk       |
| `Shift + CapsLock M P` | 🙏 | be |
| `Shift + CapsLock M D` | 🤤 | sikle      |
| `Shift + CapsLock M M` | 💰 | penger      |
| `Shift + CapsLock M X` | 🎉 | xellebrate |
| `Shift + CapsLock M 1` | 💯 | 100%       |
| `Shift + CapsLock M T` | 🥂 | skål      |
| `Shift + CapsLock M O` |👌 | ok |
| `Shift + CapsLock M G` |👋 | hilsen |
| `Shift + CapsLock M A` |💪 | arm |
| `Shift + CapsLock M B` |🤯 | blåser |

## Raske fullføringer

| Hurtigtast       | Fullføring       |
| ------------ |  ---------- |
| `Shift + CapsLock Space Space` | — (tankestrek)   |
| `Shift + CapsLock Space N` | Navnet ditt (som oppgitt under oppsettet)  |
| `Shift + CapsLock Space E` | E-postadressen din (som oppgitt under oppsettet)  |

Du kan legge til flere av dine egne ved å redigere `~/.XCompose`, og deretter kjøre `omarchy restart xcompose` i terminalen for å få endringene plukket opp.
