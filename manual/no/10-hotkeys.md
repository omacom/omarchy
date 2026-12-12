# Hurtigtaster

Dette er referansen for hver hurtigtast Omarchy setter opp. Du trenger ikke å lære den utenat: `Super + K` viser alle de viktigste hurtigtastene på skjermen (`Super + Alt + K` for Tmux-ene og `Super + Ctrl + K` for Herdr-ene). Hvis du akkurat har begynt, kan du lese [vinduer og arbeidsområder](08-navigation.md) først.

Super er Windows-tasten på et PC-tastatur og Command på et Mac-tastatur.

## Slik er hurtigtastene lagt opp

Hver hurtigtast ligger på et plan, bestemt av modifikatortastene, og hvert plan har én oppgave. Det er det som hindrer hurtigtastene i å flyte sammen, og det betyr at du som regel kan gjette hvor noe hører hjemme.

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

1. Velg plan ut fra hva den gjør, og velg deretter tast.
2. Ikke flytt en eksisterende hurtigtast for å få plass. Finn en ledig tast på riktig plan.
3. Bruk bare `Alt` for en variant av hurtigtasten uten den.

Noen få hurtigtaster bryter disse reglene fordi det er praktisk. `Shift` med en pil eller `Tab` flytter eller reverserer i stedet for å åpne en app, og `Print`, medietastene, `Alt + Tab` og `Ctrl + Alt + Del` fungerer slik de gjør alle andre steder. De er unntak, ikke mønstre du skal kopiere.

Hvis en standard ikke passer deg (for eksempel hvis du vil ha `Super + Shift + S` til skjermbilder som på Windows), kan du binde den på nytt under _Setup > Keyboard > Keybindings_ i Omarchy-menyen.

## Navigering

Se [vinduer og arbeidsområder](08-navigation.md) for en gjennomgang av disse.

### Menyer og hjelp

| Hurtigtast | Funksjon |
| --- | --- |
| `Super + Space` | Omarchy-meny (apper og alt annet) |
| `Super + Alt + Space` | Rutenett med apper |
| `Super + D` | Start eller stopp agentdialog (si "stop" for å avslutte) |
| `Super + Escape` | Systemmeny (hvilemodus, omstart, osv.) |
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
| `Super + T` | Veksle vindu mellom flislagt og flytende |
| `Super + J` | Veksle vindusposisjon (vannrett/loddrett) |
| `Super + O` | Veksle om vindu skal sprette inn i sticky'n'floating |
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
| `Super + 1…9/0` | Hopp til et bestemt arbeidsområde (0 er 10) på skjermen som har fokus |
| `Super + Tab` | Hopp til neste arbeidsområde på skjermen som har fokus |
| `Super + Shift + Tab` | Hopp til forrige arbeidsområde på skjermen som har fokus |
| `Super + Ctrl + Tab` | Hopp til tidligere arbeidsområde på skjermen som har fokus |
| `Super + Shift + 1…9/0` | Flytt vindu til arbeidsområde på skjermen som har fokus |
| `Super + Shift + Alt + 1…9/0` | Flytt vindu til arbeidsområde på skjermen som har fokus uten å følge etter |
| `Super + Scroll Wheel` | Rull gjennom arbeidsområder på skjermen som har fokus |
| `Super + S` | Veksle fullt scratchpad |
| `Super + Alt + S` | Flytt vindu til fullt scratchpad |
| `Super + the key above Tab` (grave on US layouts) | Veksle Quake-konsoll |
| `Super + Shift + the key above Tab` (grave on US layouts) | Flytt vindu til Quake-konsoll |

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

Endring av størrelse bruker de to tastene til høyre for 0, uansett hva tastaturet ditt har trykt på dem: `-` og `=` på amerikanske tastaturer, `+` og `´` på danske og svenske, `+` og `\` på norske, `ß` og `´` på tyske, `'` og `¡` på spanske og `-` og `^` på japanske (JIS). `Super + K` viser dem slik tastaturet ditt skriver dem. På JIS er `Super + ^` det samme som `Super + Equal`, mens `Super + Shift + -` (som skriver `=`) er `Super + Shift + Minus`. Skjermskalering og passordbehandleren bruker `/`; på oppsett som bare skriver `/` med Shift, slik de fleste europeiske gjør, bruker de i stedet tasten til venstre for høyre Shift (`-` på danske og tyske).

### Vindusgrupper

| Hurtigtast | Funksjon |
| --- | --- |
| `Super + G` | Veksle vindusgruppering |
| `Super + Alt + G` | Flytt vindu ut av gruppering |
| `Super + Alt + Tab` | Bla mellom vinduer i gruppering |
| `Super + Alt + Shift + Tab` | Bla bakover mellom vinduer i gruppering |
| `Super + Alt + Scroll Wheel` | Bla mellom vinduer i gruppering |
| `Super + Alt + 1/2/3/4/5` | Hopp til et bestemt vindu i gruppering |
| `Super + Alt + Arrow` | Flytt vindu inn i gruppering i pilens retning, inkludert ett på skjermen på den siden |
| `Super + Ctrl + Left/Right` | Flytt mellom vinduer inne i en flislagt gruppe |

## Systemkontroller

| Hurtigtast                  | Funksjon              |
| ----------------------- | --------------------- |
| `Super + Ctrl + A`           | Lydpanel    |
| `Super + Ctrl + B`           | Bluetooth-panel    |
| `Super + Ctrl + N`           | Wi-Fi/nettverkspanel    |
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
| `Shift + Brightness Up` | Maksimal lysstyrke på skjermen |
| `Shift + Brightness Down` | Minimal lysstyrke på skjermen |
| `Alt + Brightness Up/Down` | Presise endringer av lysstyrke på 1 % |
| `Alt + Volume Up/Down` | Presise endringer av volum på 1 % |
| `Keyboard Brightness Up/Down` | Tastaturbaklys lysere/mørkere |
| `Keyboard Backlight` | Bla gjennom nivåene for tastaturbaklys |
| `Ctrl + Brightness Up/Down` | Tastaturbaklys lysere/mørkere, på tastaturer uten egne taster |
| `Mic Mute` | Demp mikrofonen |
| `Shift + Mute` | Bytt lydutgang |
| `Touchpad Toggle` | Slå styreflaten av eller på |
| `Display` key | Bla gjennom oppsettet for arbeidsområder |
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
| `Super + Shift + Q` or `Calculator` key  | Kalkulator (Omacalc)    |
| `Super + Shift + D`           | Docker (lazydocker, når den er installert)    |
| `Super + Shift + T`           | Aktivitet (btop)    |
| `Super + Shift + N`           | Redigeringsprogram (Plain, eller det standardprogrammet du har valgt)  |
| `Super + Shift + C`           | Kalender ([HEY](https://hey.com/))  |
| `Super + Shift + E`           | E-post ([HEY](https://hey.com/))  |
| `Super + Shift + Alt + E`           | Ny e-post ([HEY](https://hey.com/))  |
| `Super + Shift + A`           | KI (ChatGPT)  |
| `Super + Shift + Alt + A`           | KI (Grok)  |
| `Super + Shift + G`           | Meldingsapp (Signal)  |
| `Super + Shift + P`           | Google Photos  |
| `Super + Shift + S`           | Google Maps  |
| `Super + Shift + Alt + G`           | Meldingsapp (WhatsApp)  |
| `Super + Shift + Ctrl + G`           | Meldingsapp (Google)  |
| `Super + Shift + O`           | Obsidian  |
| `Super + Shift + W`           | Skriving (Omawrite)  |
| `Super + Shift + X`           | X |
| `Super + Shift + Alt + X`           | X (nytt innlegg) |
| `Super + Shift + Y`           | YouTube |

Endre eller legg til hurtigtaster under _Setup > Keyboard > Keybindings_.

I Kina-utgaven går hurtigtastene for tjenester som ikke fungerer på det kinesiske fastlandet, til sine lokale erstatninger: `Super + Shift + A` åpner DeepSeek, `Super + Shift + Alt + A` Qwen, `Super + Shift + Y` Bilibili, `Super + Shift + S` Amap og `Super + Shift + X` Weibo. Hurtigtastene for Spotify, Signal, HEY, WhatsApp, Google Messages og Google Photos er latt være ubundet der.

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
| `Super + Shift + Ctrl + Alt + C` | Skjermopptak uten lyd, hopp over menyen (trykk igjen for å stoppe) |
| `Super + Print Screen` | Fargevelger |
| `Super + Ctrl + Print Screen` | Tekstuttrekk til utklippstavlen |
| `Super + Alt + [` | Gjør webkameraoverlegget mindre under opptak |
| `Super + Alt + ]` | Gjør webkameraoverlegget større under opptak |
| `Alt + Shift + L` | Kopier gjeldende URL fra webapp eller nettleser |
| `Alt + Shift + D` | Last ned videoen på gjeldende side til `~/Videos` |
| `Alt + Space` | Start/stopp diktering (krever _Setup > Defaults > Dictation_) |
| `Right Alt` | Hold for å diktere (krever _Setup > Defaults > Dictation_) |

Ved skjermopptak spør hurtigtasten først hvilken lyd du vil ha, og starter deretter opptaket. Trykk den igjen for å stoppe. Se [skjermbilder og opptak](14-screenshots-recording.md) for detaljene.

Alle opptaksalternativer er også tilgjengelige under _Trigger > Capture_ i Omarchy-menyen (`Super + Space`).

## Varsler

| Hurtigtast                  | Funksjon              |
| ----------------------- | --------------------- |
| `Super + ,` | Handle på siste varsel: åpne det eller trykk på den eneste knappen, velg blant valgene, eller avvis det når det ikke har noen  |
| `Super + Shift + ,` | Avvis alle varsler |
| `Super + Ctrl + ,` | Kontroller varsler med tastaturet  |
| `Super + Alt + ,` | Avvis siste varsel  |
| `Super + Shift + Alt + ,` | Åpne varselhistorikk  |
| `Super + Ctrl + Alt + ,` | Veksle demping av varsler  |

## Stil

| Hurtigtast                  | Funksjon              |
| ----------------------- | --------------------- |
| `Super + Ctrl + T` | Velg et nytt tema (også `Super + Ctrl + Shift + Space`) |
| `Super + Ctrl + W` | Velg bakgrunn for tema (også `Super + Ctrl + Space`) |
| `Super + Backspace` | Veksle gjennomsiktighet på et vindu |
| `Super + Ctrl + Backspace` | Veksle kvadratisk format for ett enkelt vindu |

Legg til dine egne bakgrunnsbilder med _Install > Style > Background_ i Omarchy-menyen.

Alle stilalternativer er også tilgjengelige under _Appearance_ i Omarchy-menyen (`Super + Space`).

## Vekslere

| Hurtigtast                  | Funksjon              |
| ----------------------- | --------------------- |
| `Super + Ctrl + I` | Veksle låsing ved inaktivitet |
| `Super + Ctrl + Delete` | Slå skjermen på den bærbare av eller på |
| `Super + Ctrl + Alt + Delete` | Veksle speiling av skjermen på den bærbare |
| `Super + Shift + Space` | Veksle den øverste linjen  |
| `Shift + Play` | Bytt til neste mediekilde |
| `Super + Shift + Backspace` | Veksle vindusmellomrom |
| `Super + Ctrl + Alt + F` | Veksle fullskjermsskrivebord (øverste linje + vindusmellomrom) |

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

De fleste Tmux-hurtigtaster starter med prefiks-tasten: trykk den, slipp, og trykk deretter neste tast. Prefikset er `Ctrl + Space` (`Ctrl + B` fungerer også). Du kan endre disse hurtigtastene i `~/.config/tmux/tmux.conf`. Se [terminal](25-terminal.md#tmux) for hva Tmux er.

### Ruter

| Hurtigtast                  | Funksjon              |
| ----------------------- | --------------------- |
| `Prefix + v` | Del rute ved siden av (loddrett) |
| `Prefix + h` | Del rute under (vannrett) |
| `Prefix + x` | Avslutt rute |
| `Prefix + z` | Veksle zoom for rute (fullskjerm) |
| `Alt + Return` | Del rute under (uten prefiks) |
| `Alt + Shift + Return` | Del rute ved siden av (uten prefiks) |
| `Alt + Escape` | Avslutt rute (uten prefiks) |
| `Ctrl + Alt + Arrows` | Flytt mellom ruter |
| `Ctrl + Alt + Shift + Arrows` | Endre størrelse på ruter |

### Vinduer

| Hurtigtast                  | Funksjon              |
| ----------------------- | --------------------- |
| `Prefix + c` | Nytt vindu |
| `Prefix + k` | Avslutt vindu |
| `Prefix + r` | Gi vindu nytt navn |
| `Alt + 1-9` | Gå til et bestemt vindu |
| `Alt + Arrow Left/Right` | Flytt mellom vinduer |
| `Alt + Shift + Arrow Left/Right` | Flytt vindu til venstre/høyre |

### Økter

| Hurtigtast                  | Funksjon              |
| ----------------------- | --------------------- |
| `Prefix + C` | Ny økt |
| `Prefix + K` | Avslutt økt |
| `Prefix + R` | Gi økt nytt navn |
| `Prefix + N` | Neste økt |
| `Prefix + P` | Forrige økt |
| `Alt + Arrow Up/Down` | Flytt mellom økter |
| `Prefix + s` | Vis liste over økter |
| `Prefix + d` | Koble fra økt |

### Kopieringsmodus (vi-stil)

| Hurtigtast                  | Funksjon              |
| ----------------------- | --------------------- |
| `Prefix + [` | Gå inn i kopieringsmodus |
| `v` | Start markering (i kopieringsmodus) |
| `y` | Kopier markering (i kopieringsmodus) |

### Generelt

| Hurtigtast                  | Funksjon              |
| ----------------------- | --------------------- |
| `Prefix + q` | Last konfigurasjon på nytt |
| `Prefix + ?` | Vis Tmux-hurtigtaster |
| `Prefix + :` | Kommandoprompt |

### Tmux-oppsettfunksjoner

Disse funksjonene må kjøres inne i en Tmux-økt. Se [Tmux-oppsettfunksjoner](25-terminal.md#tmux-layout-functions) for hvordan hver av dem ser ut.

| Kommando | Funksjon |
| ------- | -------- |
| `tdl <ai> [<second_ai>]` | Opprett utvikleroppsett med redigeringsprogram, KI og terminal |
| `tdlm <ai> [<second_ai>]` | Opprett utvikleroppsett per undermappe |
| `tds` | Opprett utviklerfirkant med redigeringsprogram, diff-overvåker, terminal og opencode |
| `tsl <count> <command>` | Opprett svermeoppsett med flere ruter |

## Ghostty-terminal

Ghostty er en av [terminalene](25-terminal.md) du kan installere med _Install > Terminal_ i Omarchy-menyen.

| Hurtigtast                  | Funksjon              |
| ----------------------- | --------------------- |
| `Ctrl + Shift + E` | Ny deling under |
| `Ctrl + Shift + O` | Ny deling ved siden av |
| `Ctrl + Alt + Arrows` | Flytt mellom delinger |
| `Super + Ctrl + Shift + Arrows` | Endre størrelse på deling med 10 linjer |
| `Super + Ctrl + Shift + Alt + Arrows` | Endre størrelse på deling med 100 linjer |
| `Ctrl + Shift + T` | Ny fane  |
| `Ctrl + Shift + Arrows` | Flytt mellom faner |
| `Alt + Numbers` | Gå til en bestemt fane |
| `Shift + Pg Up/Down` | Rull i historikken |
| `Ctrl + Left mouse` | Åpne lenke i nettleser |

## Filbehandler

| Hurtigtast              | Funksjon                       |
| ------------------- | ------------------------------ |
| `Ctrl + L`            | Gå til sti                     |
| `Space`               | Forhåndsvis fil (piler navigerer) |
| `Alt + Up`       | Gå opp til overordnet mappe        |

## Neovim (med lazyvim)

### Navigasjon

| Hurtigtast                   | Funksjon                        |
| ------------------------ | ------------------------------- |
| `Space`                    | Vis kommandoalternativer            |
| `Space Space`              | Åpne fil via fuzzy-søk      |
| `Space E`                  | Veksle sidefelt                  |
| `Space G G`                | Vis git-kontroller               |
| `Space S G`                | Søk i filinnhold             |
| `Ctrl + W W`               | Hopp mellom sidefelt og redigeringsprogram |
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
| `R`                        | Gi markert fil/mappe nytt navn     |
| `?`                        | Vis hjelp for alle kommandoer      |

[Se alle Neovim-hurtigtastene som LazyVim konfigurerer](https://www.lazyvim.org/keymaps).

## Hurtige emojier

Du kan bruke `Super + Ctrl + E` til å vise en fullstendig emoji-velger som skriver valget ditt rett inn i appen du er i, eller du kan bruke disse hurtigvalgene. Trykk `Shift + CapsLock`, slipp, og skriv deretter de to tastene som følger.

| Hurtigtast       | EM | Ledetråd       |
| ------------ | -- | ---------- |
| `Shift + CapsLock M S` | 😄 | smil      |
| `Shift + CapsLock M C` | 😂 | gråt        |
| `Shift + CapsLock M L` | 😍 | kjærlighet       |
| `Shift + CapsLock M V` | ✌️ | seier    |
| `Shift + CapsLock M H` | ❤️ | hjerte      |
| `Shift + CapsLock M Y` | 👍 | ja        |
| `Shift + CapsLock M N` | 👎 | nei         |
| `Shift + CapsLock M F` | 🖕 | fuck       |
| `Shift + CapsLock M W` | 🤞 | ønske       |
| `Shift + CapsLock M R` | 🤘 | rock       |
| `Shift + CapsLock M K` | 😘 | kyss       |
| `Shift + CapsLock M E` | 🙄 | himle med øynene    |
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
| `Shift + CapsLock M B` |🤯 | eksploderende hode |

## Hurtigfullføringer

| Hurtigtast       | Fullføring       |
| ------------ |  ---------- |
| `Shift + CapsLock Space Space` | — (mdash)   |
| `Shift + CapsLock Space N` | Navnet ditt (slik du skrev det under oppsettet)  |
| `Shift + CapsLock Space E` | E-postadressen din (slik du skrev den under oppsettet)  |

Du kan legge til flere av dine egne ved å redigere `~/.XCompose`, og deretter kjøre `omarchy restart xcompose` i terminalen for å få endringene tatt i bruk.
