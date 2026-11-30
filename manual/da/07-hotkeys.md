# Genvejstaster

Du kan se alle de vigtigste tastaturbindinger med `Super + K` (Tmux-bindinger med `Super + Alt + K` og Herdr-bindinger med `Super + Ctrl + K`).

## Sådan er genvejstasterne lagt ud

Hver genvejstast ligger på et plan, bestemt af dens modifikationstaster, og hvert plan har én opgave. Det er det, der holder genvejstasterne fra at flyde sammen, og det betyder, at du som regel kan gætte, hvor noget hører hjemme.

| Plan | Hvad der hører hjemme der | Eksempler |
| --- | --- | --- |
| `Super + key` | Systemet: vinduer, arbejdsområder, layouts og kernemenuer | `Super + Space` Omarchy-menu, `Super + W` luk vindue, `Super + F` fuld skærm |
| `Super + Shift + key` | Programmer | `Super + Shift + B` browser, `Super + Shift + E` e-mail, `Super + Shift + N` editor |
| `Super + Ctrl + key` | Paneler og systemmenuer | `Super + Ctrl + A` lyd, `Super + Ctrl + N` netværk, `Super + Ctrl + C` optagelsesmenu |
| `Super + Ctrl + Alt + key` | Hurtige handlinger og meddelelser | `Super + Ctrl + Alt + T` vis klokkeslæt, `Super + Ctrl + Alt + B` batteri, `Super + Ctrl + Alt + C` skærmbillede |

Hvis du tilføjer `Alt` til en genvejstast, får du en variant af det samme, aldrig noget ubeslægtet:

- `Super + Shift + B` åbner browseren; `Super + Shift + Alt + B` åbner et privat vindue
- `Super + Shift + E` åbner e-mail; `Super + Shift + Alt + E` starter en ny
- `Super + F` går til fuld skærm; `Super + Alt + F` går til fuld bredde
- `Super + Ctrl + C` åbner optagelsesmenuen; `Super + Ctrl + Alt + C` springer menuen over og tager et skærmbillede

Når du tilføjer en genvejstast:

1. Vælg planet ud fra, hvad den gør, og vælg derefter tasten.
2. Flyt ikke en eksisterende genvejstast for at gøre plads. Find en ledig tast på det rigtige plan.
3. Brug kun `Alt` til en variant af genvejstasten uden den.

Nogle få genvejstaster bryder disse regler, fordi de er praktiske. `Shift` med en pil eller `Tab` flytter eller vender i stedet for at åbne et program, og `Print`, medietasterne, `Alt + Tab` og `Ctrl + Alt + Del` fungerer, som de gør alle andre steder. De er undtagelser, ikke mønstre, du skal kopiere.

Hvis en standardindstilling ikke passer dig (sig, at du vil have `Super + Shift + S` til skærmbilleder ligesom på Windows), så ombind den i `~/.config/hypr/bindings.lua`.

## Navigation

| Genvejstast                  | Funktion              |
| ----------------------- | --------------------- |
| `Super + Space`           | Omarchy-menu (programmer og alt andet)    |
| `Super + Alt + Space` | Programgitter |
| `Super + Escape` | Systemmenu (dvale, genstart osv.)  |
| `Super + Ctrl + L` | Lås computer |
| `Super + W` eller `Super + Q` | Luk vindue             |
| `Ctrl + Alt + Del` | Luk alle vinduer |
| `Super + K` | Vis alle genvejstaster |
| `Super + Alt + K` | Vis tmux-genvejstaster |
| `Super + Ctrl + K` | Vis herdr-genvejstaster |
| `Super + M` | Minimér vindue til docken |
| `Super + T`               | Skift vindue mellem tiling/floating             |
| `Super + J` | Skift vinduesposition (vandret/lodret) |
| `Super + O`               | Skift poppende vindue til sticky'n'floating |
| `Super + L`               | Skift igennem dwindle-, floating- og scrolling-layoutsene |
| `Super + Alt + L`         | Skift igennem layoutsene i omvendt rækkefølge |
| `Super + F`                 | Gå til fuld skærm              |
| `Super + Alt + F`                 | Gå til fuld bredde              |
| `Super + Ctrl + F`                 | Gå til fuld skærm inde i vinduet              |
| `Super + 1…9/0`         | Gå til et bestemt arbejdsområde (0 er 10) på den fokuserede skærm |
| `Super + Tab` | Gå til næste arbejdsområde på den fokuserede skærm |
| `Super + Shift + Tab` | Gå til forrige arbejdsområde på den fokuserede skærm |
| `Super + Ctrl + Tab` | Gå til tidligere arbejdsområde på den fokuserede skærm |
| `Super + Shift + 1…9/0` | Flyt vindue til arbejdsområde på den fokuserede skærm |
| `Super + Shift + Alt + 1…9/0` | Flyt vindue til arbejdsområde på den fokuserede skærm uden at følge med |
| `Super + S` | Slå fuldt scratchpad til/fra |
| `Super + Alt + S` | Flyt vindue til fuldt scratchpad |
| `Super + the key above Tab` (grave på amerikanske layouts) | Slå Quake-konsol til/fra |
| `Super + Shift + the key above Tab` (grave på amerikanske layouts) | Flyt vindue til Quake-konsol |
| `Super + Shift + Ctrl + Arrows` | Flyt vindue til skærmen i den retning |
| `Super + Shift + Alt + Arrows` | Flyt arbejdsområde til skærmen i den retning |
| `Super + Arrow`  | Flyt fokus til vinduet i pilens retning, kryds til skærmen på den side ved skærmens kant |
| `Super + Shift + Arrow`  | Byt vindue med et andet i pilens retning, inklusive et på skærmen på den side |
| `Super + Minus` | Udvid vindue til venstre |
| `Super + Equal` | Formindsk vindue til venstre |
| `Super + Shift + Minus` | Formindsk vindue opad |
| `Super + Shift + Equal` | Udvid vindue nedad |
| `Super + Alt + Minus/Equal` | Samme ændring af størrelse i mindre trin |
| `Super + Ctrl + Minus/Equal` | Samme ændring af størrelse i større trin |
| `Super + Alt + Home` | Gem vinduesbredde |
| `Super + Home` | Gendan gemt vinduesbredde |
| `Super + Left Mouse` | Træk vindue rundt |
| `Super + Right Mouse` | Ændr størrelse på vindue |
| `Super + Scroll Wheel` | Rul gennem arbejdsområder på den fokuserede skærm |
| `Super + G`               | Slå vinduesgruppering til/fra      |
| `Super + Alt + G`               | Flyt vindue ud af gruppering      |
| `Super + Alt + Tab`               | Skift mellem vinduer i gruppering      |
| `Super + Alt + Shift + Tab`               | Skift baglæns mellem vinduer i gruppering      |
| `Super + Alt + Scroll Wheel` | Skift mellem vinduer i gruppering |
| `Super + Alt + 1/2/3/4/5`               | Gå til et bestemt vindue i gruppering      |
| `Super + Alt + Arrow`  | Flyt vindue ind i gruppering i pilens retning, inklusive et på skærmen på den side |
| `Super + Ctrl + Left/Right`  | Bevæg dig mellem vinduer inde i en tiling-gruppe |
| `Super + Ctrl + Z` | Zoom ind på skærmen (gentag for mere zoom) |
| `Super + Ctrl + Alt + Z` | Zoom helt ud fra skærmen |
| `Super + /` | Gå frem gennem skaleringsmuligheder for skærm |
| `Super + Alt + /` | Gå tilbage gennem skaleringsmuligheder for skærm |
| `Alt + Tab` | Skift frem gennem vinduer på det aktive arbejdsområde |
| `Alt + Shift + Tab` | Skift baglæns gennem vinduer på det aktive arbejdsområde |
| `Ctrl + Alt + Tab`| Skift fokus frem gennem skærme |
| `Ctrl + Alt + Shift + Tab`| Skift fokus baglæns gennem skærme |
| `Super + I` | Skift inputsprog (med mere end ét layout eller én inputmetode) |
| `Super + Shift + I` | Skift inputsprog tilbage |

På en touchpad skifter stryg med tre og fire fingre arbejdsområder, flytter vinduer og åbner menuen og Quake-konsollen; se [tastatur, mus og trackpad](34-keyboard-mouse-trackpad.md) for bevægelserne.

Ændring af størrelse bruger de to taster til højre for 0, uanset hvad dit tastatur har trykt på dem: `-` og `=` på amerikanske tastaturer, `+` og `´` på danske og svenske, `+` og `\` på norske, `ß` og `´` på tyske, `'` og `¡` på spanske og `-` og `^` på japanske (JIS). `Super + K` viser dem, som dit tastatur trykker dem. På JIS er `Super + ^` lig med `Super + Equal`, mens `Super + Shift + -` (som skriver `=`) er `Super + Shift + Minus`. Skærmskalering og adgangskodehåndteringen bruger `/`; på layouts, der kun skriver `/` med Shift, som de fleste europæiske gør, bruger de tasten til venstre for højre Shift i stedet (`-` på danske og tyske).

## Systemstyring

| Genvejstast                  | Funktion              |
| ----------------------- | --------------------- |
| `Super + Ctrl + A`           | Lydpanel    |
| `Super + Ctrl + B`           | Bluetooth-panel    |
| `Super + Ctrl + N`           | Wifi/netværkspanel    |
| `Super + Ctrl + D`           | Skærmpanel    |
| `Super + Ctrl + P`           | Strømpanel    |
| `Super + Ctrl + X`           | Agentpanel    |
| `Super + Ctrl + Alt + D`           | Kalenderpanel    |
| `Super + Ctrl + Alt + E`           | Verdensurpanel    |
| `Super + Ctrl + 1-9`           | Slå bjælkepanel til/fra efter position    |
| `Super + Ctrl + S` | Del-menu (via LocalSend) |
| `Super + Ctrl + C` | Optagelsesstyring (skærmbillede/-optagelse/vælger) |
| `Super + Ctrl + O` | Slå menu til/fra |
| `Super + Ctrl + H` | Hardwaremenu |
| `Super + Ctrl + E` | Emoji-vælger |
| `Super + Ctrl + .` | Transkod medier |
| `Super + Shift + Ctrl + A` | Start din standardagent |
| `Power`-tast | Systemmenu |
| `Super + Shift + Copilot`-tast | Omarchy-menu |

## Justeringer

| Genvejstast                  | Funktion              |
| ----------------------- | --------------------- |
| `Shift + Brightness Up` | Maksimal skærmlysstyrke |
| `Shift + Brightness Down` | Minimal skærmlysstyrke |
| `Alt + Brightness Up/Down` | Præcise ændringer af lysstyrke på 1 % |
| `Alt + Volume Up/Down` | Præcise ændringer af lydstyrke på 1 % |
| `Keyboard Brightness Up/Down` | Tastaturbaggrundsbelysning lysere/mørkere |
| `Keyboard Backlight` | Skift mellem niveauerne for tastaturbaggrundsbelysning |
| `Ctrl + Brightness Up/Down` | Tastaturbaggrundsbelysning lysere/mørkere på tastaturer uden deres egne taster |
| `Mic Mute` | Slå mikrofonen fra |
| `Shift + Mute` | Skift lydudgang |
| `Touchpad Toggle` | Slå touchpad til eller fra |
| `Display`-tast | Skift arbejdsområdelayoutet igennem |
| `Alt + Play` | Næste nummer |
| `Alt + Shift + Play` | Forrige nummer |

## Start af programmer

| Genvejstast                  | Funktion              |
| ----------------------- | --------------------- |
| `Super + Return`           | Terminal    |
| `Super + Alt + Return` | Tmux-terminal |
| `Super + Ctrl + Return` | Herdr (agenthåndtering) |
| `Super + Shift + Return` eller `Super + Shift + B`  | Browser    |
| `Super + Shift + Alt + B`           | Browser (privat/inkognito)    |
| `Super + Shift + F`           | Filhåndtering    |
| `Super + Shift + Alt + F`           | Filhåndtering i terminalens cwd    |
| `Super + Shift + M`           | Musik (Spotify)    |
| `Super + Shift + Alt + M`           | Musik (cliamp)    |
| `Super + Shift + /`           | Adgangskodehåndtering (1password)    |
| `Super + Shift + Q` eller `Calculator`-tast  | Lommeregner (Omacalc)    |
| `Super + Shift + D`           | Docker (lazydocker, når installeret)    |
| `Super + Shift + T`           | Aktivitet (btop)    |
| `Super + Shift + N`           | Editor (Plain eller din valgte standard)  |
| `Super + Shift + C`           | Kalender ([HEY](https://hey.com/))  |
| `Super + Shift + E`           | E-mail ([HEY](https://hey.com/))  |
| `Super + Shift + Alt + E`           | Ny e-mail ([HEY](https://hey.com/))  |
| `Super + Shift + A`           | AI (ChatGPT)  |
| `Super + Shift + Alt + A`           | AI (Grok)  |
| `Super + Shift + G`           | Beskeder (Signal)  |
| `Super + Shift + P`           | Google Photos  |
| `Super + Shift + S`           | Google Maps  |
| `Super + Shift + Alt + G`           | Beskeder (WhatsApp)  |
| `Super + Shift + Ctrl + G`           | Beskeder (Google)  |
| `Super + Shift + O`           | Obsidian  |
| `Super + Shift + W`           | Skrivning (Omawrite)  |
| `Super + Shift + X`           | X |
| `Super + Shift + Alt + X`           | X (nyt opslag) |
| `Super + Shift + Y`           | YouTube |

Skift/tilføj bindinger i `~/.config/hypr/bindings.lua`.

## Universel udklipsholder

| Genvejstast                  | Funktion              |
| ----------------------- | --------------------- |
| `Super + A`           | Markér alt i programmer, der understøtter `Ctrl + A`    |
| `Super + C`           | Kopiér    |
| `Super + X`           | Klip (ikke i terminal)    |
| `Super + V`           | Sæt ind    |
| `Super + Ctrl + V`           | Udklipsholderhåndtering    |

Normalt på Linux skal du bruge `Ctrl + Shift + C/V` for at kopiere og sætte ind i terminalen og `Ctrl + C/V` for at gøre det alle andre steder. Disse samlede Omarchy-genvejstaster til udklipsholderen fungerer overalt.

## Optagelse

| Genvejstast              | Funktion                       |
| ------------------- | ------------------------------ |
| `Print Screen`            | Skærmbillede                      |
| `Super + Ctrl + Alt + C`            | Skærmbillede (det samme billede, til tastaturer uden Print Screen-tast) |
| `Super + Ctrl + C` | Optagelsesmenu |
| `Alt + Print Screen`            | Skærmoptagelse                     |
| `Super + Shift + Ctrl + Alt + C` | Skærmoptagelse uden lyd, spring menuen over (tryk igen for at stoppe) |
| `Super + Print Screen` | Farvevælger |
| `Super + Ctrl + Print Screen` | Tekstudtræk til udklipsholder |
| `Super + Alt + [` | Gør webcam-overlay mindre under optagelse |
| `Super + Alt + ]` | Gør webcam-overlay større under optagelse |
| `Alt + Shift + L` | Kopiér aktuel URL fra webapp eller browser |
| `Alt + Shift + D` | Download videoen på den aktuelle side til `~/Videos` |
| `Alt + Space` | Start/stop diktering (kræver _Opsætning > Standarder > Diktering_) |
| `Right Alt` | Hold nede for at diktere (kræver _Opsætning > Standarder > Diktering_) |

Ved skærmoptagelser spørger genvejstasten først, hvilken lyd du vil have, og starter derefter optagelsen. Tryk på den igen for at stoppe. Se [skærmbilleder og optagelse](12-screenshots-recording.md) for detaljerne.

Alle optagelsesmuligheder er også tilgængelige under _Udløser > Optagelse_ i Omarchy-menuen (`Super + Space`).

## Notifikationer

| Genvejstast                  | Funktion              |
| ----------------------- | --------------------- |
| `Super + ,` | Handl på seneste notifikation: åbn den eller tryk på dens eneste knap, vælg blandt dens valgmuligheder, eller afvis den, når den ingen har  |
| `Super + Shift + ,` | Afvis alle notifikationer |
| `Super + Ctrl + ,` | Styr notifikationer med tastaturet  |
| `Super + Alt + ,` | Afvis seneste notifikation  |
| `Super + Shift + Alt + ,` | Åbn notifikationshistorik  |
| `Super + Ctrl + Alt + ,` | Slå lydløs tilstand for notifikationer til/fra  |

## Stil

| Genvejstast                  | Funktion              |
| ----------------------- | --------------------- |
| `Super + Ctrl + T` | Vælg et nyt tema (også `Super + Ctrl + Shift + Space`) |
| `Super + Ctrl + W` | Vælg temabaggrund (også `Super + Ctrl + Space`) |
| `Super + Backspace` | Slå gennemsigtighed til/fra på et vindue |
| `Super + Ctrl + Backspace` | Slå kvadratisk format for enkeltvindue til/fra |

Ekstra baggrundsbilleder ligger i `~/.config/omarchy/backgrounds/<theme name>`. Også tilgængelige via _Installér > Stil > Baggrund_ i Omarchy-menuen.

Alle stilmuligheder er også tilgængelige under _Udseende_ i Omarchy-menuen (`Super + Space`).

## Til/fra

| Genvejstast                  | Funktion              |
| ----------------------- | --------------------- |
| `Super + Ctrl + I` | Slå låsning ved inaktivitet til/fra |
| `Super + Ctrl + Delete` | Slå bærbar skærm til/fra |
| `Super + Ctrl + Alt + Delete` | Slå spejling af bærbar skærm til/fra |
| `Super + Shift + Space` | Slå den øverste bjælke til/fra  |
| `Shift + Mute` | Skift til næste lydudgang |
| `Shift + Play` | Skift til næste mediekilde |
| `Super + Shift + Backspace` | Slå vinduesmellemrum til/fra |
| `Super + Ctrl + Alt + F` | Slå fuldskærmsskrivebord til/fra (øverste bjælke + vinduesmellemrum) |

## Påmindelser

| Genvejstast                  | Funktion              |
| ----------------------- | --------------------- |
| `Super + Ctrl + R` | Indstil en påmindelse  |
| `Super + Ctrl + Alt + R` | Se alle påmindelser  |
| `Super + Ctrl + Shift + R` | Ryd alle påmindelser  |

## Meddelelser

| Genvejstast                  | Funktion              |
| ----------------------- | --------------------- |
| `Super + Ctrl + Alt + T` | Vis klokkeslæt som notifikation  |
| `Super + Ctrl + Alt + B` | Vis batteri som notifikation  |
| `Super + Ctrl + Alt + W` | Slå vejr som notifikation til/fra  |

## Tmux

Præfikstasten er `Ctrl + Space` (`Ctrl + B` fungerer også). Du kan ændre disse bindinger i `~/.config/tmux/tmux.conf`.

### Paneler

| Genvejstast                  | Funktion              |
| ----------------------- | --------------------- |
| `Prefix + v` | Del panel ved siden af (lodret) |
| `Prefix + h` | Del panel nedenunder (vandret) |
| `Prefix + x` | Luk panel |
| `Prefix + z` | Slå panelzoom til/fra (fuld skærm) |
| `Alt + Enter` | Del panel nedenunder (intet præfiks) |
| `Alt + Shift + Enter` | Del panel ved siden af (intet præfiks) |
| `Alt + Escape` | Luk panel (intet præfiks) |
| `Ctrl + Alt + Arrows` | Bevæg dig mellem paneler |
| `Ctrl + Alt + Shift + Arrows` | Ændr størrelse på paneler |

### Vinduer

| Genvejstast                  | Funktion              |
| ----------------------- | --------------------- |
| `Prefix + c` | Nyt vindue |
| `Prefix + k` | Luk vindue |
| `Prefix + r` | Omdøb vindue |
| `Alt + 1-9` | Gå til et bestemt vindue |
| `Alt + Arrow Left/Right` | Bevæg dig mellem vinduer |
| `Alt + Shift + Arrow Left/Right` | Flyt vindue til venstre/højre |

### Sessioner

| Genvejstast                  | Funktion              |
| ----------------------- | --------------------- |
| `Prefix + C` | Ny session |
| `Prefix + K` | Luk session |
| `Prefix + R` | Omdøb session |
| `Prefix + N` | Næste session |
| `Prefix + P` | Forrige session |
| `Alt + Arrow Up/Down` | Bevæg dig mellem sessioner |
| `Prefix + s` | Vis sessioner |
| `Prefix + d` | Frakobl fra session |

### Kopieringstilstand (vi-stil)

| Genvejstast                  | Funktion              |
| ----------------------- | --------------------- |
| `Prefix + [` | Gå til kopieringstilstand |
| `v` | Begynd markering (i kopieringstilstand) |
| `y` | Kopiér markering (i kopieringstilstand) |

### Generelt

| Genvejstast                  | Funktion              |
| ----------------------- | --------------------- |
| `Prefix + q` | Genindlæs konfiguration |
| `Prefix + ?` | Vis Tmux-tastebindinger |
| `Prefix + :` | Kommandoprompt |

### Tmux-layoutfunktioner

Disse funktioner skal køres inde i en Tmux-session.

| Kommando | Funktion |
| ------- | -------- |
| `tdl <ai> [<second_ai>]` | Opret udviklingslayout med editor, AI og terminal |
| `tdlm <ai> [<second_ai>]` | Opret udviklingslayout pr. undermappe |
| `tsl <count> <command>` | Opret swarm-layout med flere paneler |

## Ghostty Terminal

Ghostty-terminalen installeres med _Installér > Terminal_ via Omarchy-menuen.

| Genvejstast                  | Funktion              |
| ----------------------- | --------------------- |
| `Ctrl + Shift + E` | Ny opdeling nedenunder |
| `Ctrl + Shift + O` | Ny opdeling ved siden af |
| `Ctrl + Alt + Arrows` | Bevæg dig mellem opdelinger |
| `Super + Ctrl + Shift + Arrows` | Ændr størrelse på opdeling med 10 linjer |
| `Super + Ctrl + Shift + Alt + Arrows` | Ændr størrelse på opdeling med 100 linjer |
| `Ctrl + Shift + T` | Ny fane  |
| `Ctrl + Shift + Arrows` | Bevæg dig mellem faner |
| `Alt + Numbers` | Gå til en bestemt fane |
| `Shift + Pg Up/Down` | Rul i historikken |
| `Ctrl + Left mouse` | Åbn link i browser |

## Filhåndtering

| Genvejstast              | Funktion                       |
| ------------------- | ------------------------------ |
| `Ctrl + L`            | Gå til sti                     |
| `Space`               | Forhåndsvis fil (pile navigerer) |
| `Alt + Up`       | Gå op til overordnet mappe        |

## Neovim (w/ lazyvim)

### Navigation

| Genvejstast                   | Funktion                        |
| ------------------------ | ------------------------------- |
| `Space`                    | Vis kommandomuligheder            |
| `Space Space`              | Åbn fil via fuzzy-søgning      |
| `Space E`                  | Slå sidebjælke til/fra                  |
| `Space G G`                | Vis git-styring               |
| `Space S G`                | Søg i filindhold             |
| `Ctrl + W W`               | Hop mellem sidebjælke og editor |
| `Ctrl + Left/right arrow`  | Ændr størrelse på sidebjælke          |
| `Shift + H`                      | Gå til venstre filfane             |
| `Shift + L`                      | Gå til højre filfane            |
| `Space B D`                | Luk filfane                  |

### Mens du er i sidebjælken

| Genvejstast                   | Funktion                        |
| ------------------------ | ------------------------------- |
| `A`                        | Tilføj ny fil i overordnet mappe      |
| `Shift + A`                | Tilføj ny undermappe i overordnet mappe    |
| `D`                        | Slet fremhævet fil/mappe     |
| `M`                        | Flyt fremhævet fil/mappe       |
| `R`                        | Omdøb fremhævet fil/mappe     |
| `?`                        | Vis hjælp til alle kommandoer      |

[Se alle Neovim-genvejstaster, der er konfigureret af LazyVim](https://www.lazyvim.org/keymaps).

## Hurtige emojis

Du kan bruge `Super + Ctrl + E` til at vise en komplet emoji-vælger, der lægger det valgte på udklipsholderen, eller du kan bruge disse hurtigadgangsmuligheder.

| Genvejstast       | EM | Antydning       |
| ------------ | -- | ---------- |
| `Shift + CapsLock M S` | 😄 | smil      |
| `Shift + CapsLock M C` | 😂 | græd        |
| `Shift + CapsLock M L` | 😍 | elsk       |
| `Shift + CapsLock M V` | ✌️ | sejr    |
| `Shift + CapsLock M H` | ❤️ | hjerte      |
| `Shift + CapsLock M Y` | 👍 | ja        |
| `Shift + CapsLock M N` | 👎 | nej         |
| `Shift + CapsLock M F` | 🖕 | fuck       |
| `Shift + CapsLock M W` | 🤞 | ønske       |
| `Shift + CapsLock M R` | 🤘 | rock       |
| `Shift + CapsLock M K` | 😘 | kys       |
| `Shift + CapsLock M E` | 🙄 | øjenrul    |
| `Shift + CapsLock M I` | 😉 | blink       |
| `Shift + CapsLock M P` | 🙏 | bed |
| `Shift + CapsLock M D` | 🤤 | savl      |
| `Shift + CapsLock M M` | 💰 | penge      |
| `Shift + CapsLock M X` | 🎉 | xellebrate |
| `Shift + CapsLock M 1` | 💯 | 100%       |
| `Shift + CapsLock M T` | 🥂 | skål      |
| `Shift + CapsLock M O` |👌 | ok |
| `Shift + CapsLock M G` |👋 | hilsen |
| `Shift + CapsLock M A` |💪 | arm |
| `Shift + CapsLock M B` |🤯 | blæser |

## Hurtige fuldførelser

| Genvejstast       | Fuldførelse       |
| ------------ |  ---------- |
| `Shift + CapsLock Space Space` | — (mdash)   |
| `Shift + CapsLock Space N` | Dit navn (som indtastet under opsætning)  |
| `Shift + CapsLock Space E` | Din e-mail (som indtastet under opsætning)  |

Du kan tilføje flere af dine egne ved at redigere `~/.XCompose` og derefter køre `omarchy restart xcompose` i terminalen for at få ændringerne registreret.
