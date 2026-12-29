# Hurtigtaster

Dette er referansen for hver hurtigtast Omarchy setter opp. Du trenger ikke å lære den utenat: `Super + K` viser alle de viktigste hurtigtastene på skjermen (`Super + Alt + K` for Tmux-hurtigtastene og `Super + Ctrl + K` for Herdr-hurtigtastene). Hvis du akkurat har begynt, bør du lese [vinduer og arbeidsområder](08-navigation.md) først.

Super er Windows-tasten på et PC-tastatur og Command på et Mac-tastatur.

## Hvordan hurtigtaster er lagt ut

Hver hurtigtast ligger på et plan som bestemmes av modifikatorene, og hvert plan har én jobb. Det er det som hindrer hurtigtastene i å flyte sammen, og det betyr at du som regel kan gjette hvor noe hører hjemme.

| Plan | Hva som hører hjemme der | Eksempler |
| --- | --- | --- |
| `Super + key` | Systemet: vinduer, arbeidsområder, oppsett og kjernemenyer | `Super + Space` Omarchy-meny, `Super + W` lukk vindu, `Super + F` fullskjerm |
| `Super + Shift + key` | Apper | `Super + Shift + B` nettleser, `Super + Shift + E` e-post, `Super + Shift + N` redigering |
| `Super + Ctrl + key` | Paneler og systemmenyer | `Super + Ctrl + A` lyd, `Super + Ctrl + N` nettverk, `Super + Ctrl + C` opptaksmeny |
| `Super + Ctrl + Alt + key` | Hurtighandlinger og infomeldinger | `Super + Ctrl + Alt + T` vis klokkeslett, `Super + Ctrl + Alt + B` batteri, `Super + Ctrl + Alt + C` skjermbilde |

Å legge til `Alt` i en hurtigtast gir deg en variant av det samme, aldri noe helt urelatert:

- `Super + Shift + B` åpner nettleseren; `Super + Shift + Alt + B` åpner et privat vindu
- `Super + Shift + E` åpner e-post; `Super + Shift + Alt + E` starter en ny en
- `Super + F` går til fullskjerm; `Super + Alt + F` går til full bredde
- `Super + Ctrl + C` åpner opptaksmenyen; `Super + Ctrl + Alt + C` hopper over menyen og tar et skjermbilde

Når du legger til en hurtigtast:

1. Velg planet ut fra hva den gjør, og velg deretter tasten.
2. Ikke flytt en eksisterende hurtigtast for å gjøre plass. Finn en ledig tast på riktig plan.
3. Bruk bare `Alt` for en variant av hurtigtasten uten den.

Noen få hurtigtaster bryter disse reglene fordi det er praktisk. `Shift` med en piltast eller `Tab` flytter eller reverserer i stedet for å åpne en app, og `Print`, medietastene, `Alt + Tab` og `Ctrl + Alt + Del` fungerer slik de gjør overalt ellers. De er unntak, ikke mønstre du skal kopiere.

Hvis en standard ikke passer deg (for eksempel hvis du vil ha `Super + Shift + S` for skjermbilder som på Windows), kan du tilordne den på nytt under _Oppsett > Tastatur > Hurtigtaster_ i Omarchy-menyen.

## Navigering

Se [vinduer og arbeidsområder](08-navigation.md) for en gjennomgang av disse.

### Menyer og hjelp

| Hurtigtast | Funksjon |
| --- | --- |
| `Super + Space` | Omarchy-meny (apper og alt annet) |
| `Super + Alt + Space` | Apprutenett |
| `Super + D` | Start eller slutt å snakke med Omi (si "stop" for å avslutte) |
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
| `Super + W` eller `Super + Q` | Lukk vindu |
| `Ctrl + Alt + Del` | Lukk alle vinduer |
| `Super + M` | Minimer vindu til dokken |
| `Super + T` | Veksle vindu mellom flislagt/flytende |
| `Super + J` | Veksle vindusposisjon (vannrett/loddrett) |
| `Super + O` | Veksle om vinduet spretter inn i sticky'n'floating |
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
| `Super + Alt + Minus/Equal` | Samme størrelsesendring i mindre trinn |
| `Super + Ctrl + Minus/Equal` | Samme størrelsesendring i større trinn |
| `Super + Alt + Home` | Lagre vindusbredde |
| `Super + Home` | Gjenopprett lagret vindusbredde |

Størrelsesendring bruker de to tastene til høyre for 0, uansett hva tastaturet ditt har trykt på dem: `-` og `=` på amerikanske tastaturer, `+` og `´` på dansk og svensk, `+` og `\` på norsk, `ß` og `´` på tysk, `'` og `¡` på spansk, og `-` og `^` på japansk (JIS). `Super + K` lister dem slik tastaturet ditt har trykt dem. På JIS er `Super + ^` `Super + Equal`, mens `Super + Shift + -` (som skriver `=`) er `Super + Shift + Minus`. Skjermskalering og passordbehandleren bruker `/`; på oppsett som bare skriver `/` med Shift, slik de fleste europeiske gjør, bruker de i stedet tasten til venstre for høyre Shift (`-` på dansk og tysk).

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
| `Super + Ctrl + Left/Right` | Flytt mellom vinduer inne i en flisleggingsgruppe |

## Systemkontroller

| Hurtigtast                  | Funksjon              |
| ----------------------- | --------------------- |
| `Super + Ctrl + A`           | Lydpanel    |
| `Super + Ctrl + B`           | Bluetooth-panel    |
| `Super + Ctrl + N`           | Wi-Fi-/nettverkspanel    |
| `Super + Ctrl + D`           | Skjermpanel    |
| `Super + Ctrl + P`           | Strømpanel    |
| `Super + Ctrl + X`           | Agentpanel    |
| `Super + Ctrl + Alt + D`           | Kalenderpanel    |
| `Super + Ctrl + Alt + E`           | Verdensklokkepanel    |
| `Super + Ctrl + 1-9`           | Veksle panel på linjen etter posisjon    |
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
| `Alt + Volume Up/Down` | Presise endringer av volum på 1 % |
| `Keyboard Brightness Up/Down` | Tastaturbaklys lysere/mørkere |
| `Keyboard Backlight` | Bla gjennom nivåene for tastaturbaklys |
| `Ctrl + Brightness Up/Down` | Tastaturbaklys lysere/mørkere, på tastaturer uten egne taster for det |
| `Mic Mute` | Demp mikrofonen |
| `Shift + Mute` | Bytt lydutgang |
| `Touchpad Toggle` | Slå styreflaten av eller på |
| `Display` key | Bla gjennom arbeidsområdeoppsettet |
| `Alt + Play` | Neste spor |
| `Alt + Shift + Play` | Forrige spor |

## Starte apper

| Hurtigtast                  | Funksjon              |
| ----------------------- | --------------------- |
| `Super + Return`           | Terminal    |
| `Super + Alt + Return` | Tmux-terminal |
| `Super + Ctrl + Return` | Herdr (agentbehandler) |
| `Super + Shift + Return` eller `Super + Shift + B`  | Nettleser    |
| `Super + Shift + Alt + B`           | Nettleser (privat/inkognito)    |
| `Super + Shift + F`           | Filbehandler    |
| `Super + Shift + Alt + F`           | Filbehandler i terminalens cwd    |
| `Super + Shift + M`           | Musikk (Spotify)    |
| `Super + Shift + Alt + M`           | Musikk (cliamp)    |
| `Super + Shift + /`           | Passordbehandler (1password)    |
| `Super + Shift + Q` eller `Calculator` key  | Kalkulator (Omacalc)    |
| `Super + Shift + D`           | Docker (lazydocker, når den er installert)    |
| `Super + Shift + T`           | Aktivitet (btop)    |
| `Super + Shift + N`           | Redigering (Plain, eller standarden du har valgt)  |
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

Endre eller legg til hurtigtaster under _Oppsett > Tastatur > Hurtigtaster_.

På China-utgaven går hurtigtastene for tjenester som ikke fungerer i Fastlands-Kina, til deres lokale erstatninger: `Super + Shift + A` åpner DeepSeek, `Super + Shift + Alt + A` Qwen, `Super + Shift + Y` Bilibili, `Super + Shift + S` Amap, og `Super + Shift + X` Weibo. Hurtigtastene for Spotify, Signal, HEY, WhatsApp, Google Messages og Google Photos er ikke tilordnet der.

## Universell utklippstavle

| Hurtigtast                  | Funksjon              |
| ----------------------- | --------------------- |
| `Super + A`           | Velg alt i apper som støtter `Ctrl + A`    |
| `Super + C`           | Kopier    |
| `Super + X`           | Klipp ut (ikke i terminal)    |
| `Super + V`           | Lim inn    |
| `Super + Ctrl + V`           | Utklippstavlebehandler    |

Disse fungerer overalt, inkludert i terminalen. Se [utklippstavle](11-unified-clipboard-history.md).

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
| `Super + Alt + [` | Gjør webkameraoverlegget mindre mens du tar opp |
| `Super + Alt + ]` | Gjør webkameraoverlegget større mens du tar opp |
| `Alt + Shift + L` | Kopier gjeldende URL fra webapp eller nettleser |
| `Alt + Shift + D` | Last ned videoen på gjeldende side til `~/Videos` |
| `Alt + Space` | Start/stopp diktering (krever _Oppsett > Standarder > Diktering_) |
| `Right Alt` | Hold inne for å diktere (krever _Oppsett > Standarder > Diktering_) |

Ved skjermopptak spør hurtigtasten først hvilken lyd du vil ha, og starter deretter opptaket. Trykk den igjen for å stoppe. Se [skjermbilder og opptak](14-screenshots-recording.md) for detaljene.

Alle opptaksalternativer er også tilgjengelige under _Utløser > Opptak_ i Omarchy-menyen (`Super + Space`).

## Varsler

| Hurtigtast                  | Funksjon              |
| ----------------------- | --------------------- |
| `Super + ,` | Handle på siste varsel: åpne det eller trykk på den eneste knappen, velg blant valgene, eller avvis det når det ikke har noen  |
| `Super + Shift + ,` | Avvis alle varsler |
| `Super + Ctrl + ,` | Styr varsler med tastaturet  |
| `Super + Alt + ,` | Avvis siste varsel  |
| `Super + Shift + Alt + ,` | Åpne varselhistorikk  |
| `Super + Ctrl + Alt + ,` | Veksle demping av varsler  |

## Stil

| Hurtigtast                  | Funksjon              |
| ----------------------- | --------------------- |
| `Super + Ctrl + T` | Velg et nytt tema (også `Super + Ctrl + Shift + Space`) |
| `Super + Ctrl + W` | Velg temabakgrunn (også `Super + Ctrl + Space`) |
| `Super + Backspace` | Veksle gjennomsiktighet på et vindu |
| `Super + Ctrl + Backspace` | Veksle kvadratisk format for enkeltvindu |

Legg til dine egne bakgrunnsbilder med _Utseende > Bakgrunn > Installer_ i Omarchy-menyen.

Alle stilalternativer er også tilgjengelige under _Utseende_ i Omarchy-menyen (`Super + Space`).

## Veksler

| Hurtigtast                  | Funksjon              |
| ----------------------- | --------------------- |
| `Super + Ctrl + I` | Veksle låsing ved inaktivitet |
| `Super + Ctrl + Delete` | Slå skjermen på den bærbare av/på |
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

## Infomeldinger

| Hurtigtast                  | Funksjon              |
| ----------------------- | --------------------- |
| `Super + Ctrl + Alt + T` | Vis klokkeslett som varsel  |
| `Super + Ctrl + Alt + B` | Vis batteri som varsel  |
| `Super + Ctrl + Alt + W` | Veksle vær som varsel  |

## Tmux

De fleste Tmux-hurtigtaster starter med prefikstasten: trykk den, slipp, og trykk deretter neste tast. Prefikset er `Ctrl + Space` (`Ctrl + B` fungerer også). Du kan endre disse hurtigtastene i `~/.config/tmux/tmux.conf`. Se [terminal](25-terminal.md#tmux) for hva Tmux er.

### Ruter

| Hurtigtast                  | Funksjon              |
| ----------------------- | --------------------- |
| `Prefix + v` | Del rute ved siden av (loddrett) |
| `Prefix + h` | Del rute under (vannrett) |
| `Prefix + x` | Lukk rute |
| `Prefix + z` | Veksle rutezoom (fullskjerm) |
| `Alt + Return` | Del rute under (uten prefiks) |
| `Alt + Shift + Return` | Del rute ved siden av (uten prefiks) |
| `Alt + Escape` | Lukk rute (uten prefiks) |
| `Ctrl + Alt + Arrows` | Flytt mellom ruter |
| `Ctrl + Alt + Shift + Arrows` | Endre størrelse på ruter |

### Vinduer

| Hurtigtast                  | Funksjon              |
| ----------------------- | --------------------- |
| `Prefix + c` | Nytt vindu |
| `Prefix + k` | Lukk vindu |
| `Prefix + r` | Gi vindu nytt navn |
| `Alt + 1-9` | Gå til et bestemt vindu |
| `Alt + Arrow Left/Right` | Flytt mellom vinduer |
| `Alt + Shift + Arrow Left/Right` | Flytt vindu til venstre/høyre |

### Økter

| Hurtigtast                  | Funksjon              |
| ----------------------- | --------------------- |
| `Prefix + C` | Ny økt |
| `Prefix + K` | Lukk økt |
| `Prefix + R` | Gi økt nytt navn |
| `Prefix + N` | Neste økt |
| `Prefix + P` | Forrige økt |
| `Alt + Arrow Up/Down` | Flytt mellom økter |
| `Prefix + s` | List opp økter |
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
| `Prefix + :` | Kommandotekst |

### Tmux-oppsettfunksjoner

Disse funksjonene må kjøres inne i en Tmux-økt. Se [Tmux-oppsettfunksjoner](25-terminal.md#tmux-layout-functions) for hvordan hver av dem ser ut.

| Kommando | Funksjon |
| ------- | -------- |
| `tdl <ai> [<second_ai>]` | Opprett utvikleroppsett med redigering, AI og terminal |
| `tdlm <ai> [<second_ai>]` | Opprett utvikleroppsett per undermappe |
| `tds` | Opprett utviklerfirkant med redigering, diff-overvåker, terminal og opencode |
| `tsl <count> <command>` | Opprett svermoppsett med flere ruter |

## Ghostty Terminal

Ghostty er en av [terminalene](25-terminal.md) du kan installere med _Installer > Terminal_ i Omarchy-menyen.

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
| `Space`               | Forhåndsvis fil (piltaster navigerer) |
| `Alt + Up`       | Gå opp til overordnet mappe        |

## Neovim (med lazyvim)

### Navigering

| Hurtigtast                   | Funksjon                        |
| ------------------------ | ------------------------------- |
| `Space`                    | Vis kommandoalternativer            |
| `Space Space`              | Åpne fil med fuzzy-søk      |
| `Space E`                  | Veksle sidepanel                  |
| `Space G G`                | Vis git-kontroller               |
| `Space S G`                | Søk i filinnhold             |
| `Ctrl + W W`               | Hopp mellom sidepanel og redigering |
| `Ctrl + Left/right arrow`  | Endre størrelse på sidepanel          |
| `Shift + H`                      | Gå til filfane til venstre             |
| `Shift + L`                      | Gå til filfane til høyre            |
| `Space B D`                | Lukk filfane                  |

### I sidepanelet

| Hurtigtast                   | Funksjon                        |
| ------------------------ | ------------------------------- |
| `A`                        | Legg til ny fil i overordnet mappe      |
| `Shift + A`                | Legg til ny undermappe i overordnet mappe    |
| `D`                        | Slett uthevet fil/mappe     |
| `M`                        | Flytt uthevet fil/mappe       |
| `R`                        | Gi uthevet fil/mappe nytt navn     |
| `?`                        | Vis hjelp for alle kommandoer      |

[Se alle Neovim-hurtigtastene som LazyVim konfigurerer](https://www.lazyvim.org/keymaps).

## Hurtige emojier

Du kan bruke `Super + Ctrl + E` for å vise en komplett emoji-velger som skriver valget ditt rett inn i appen du er i, eller du kan bruke disse hurtigtilgangsalternativene. Trykk `Shift + CapsLock`, slipp, og skriv deretter de to tastene som følger.

| Hurtigtast       | EM | Hint       |
| ------------ | -- | ---------- |
| `Shift + CapsLock M S` | 😄 | smil      |
| `Shift + CapsLock M C` | 😂 | gråt        |
| `Shift + CapsLock M L` | 😍 | elsk       |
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
| `Shift + CapsLock M B` |🤯 | sprengt |

## Hurtige utfyllinger

| Hurtigtast       | Utfylling       |
| ------------ |  ---------- |
| `Shift + CapsLock Space Space` | — (lang tankestrek)   |
| `Shift + CapsLock Space N` | Navnet ditt (som oppgitt ved oppsett)  |
| `Shift + CapsLock Space E` | E-postadressen din (som oppgitt ved oppsett)  |

Du kan legge til flere selv ved å redigere `~/.XCompose`, og deretter kjøre `omarchy restart xcompose` i terminalen for å få endringene tatt i bruk.
