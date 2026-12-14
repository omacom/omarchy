# Genvejstaster

Dette er opslagsværket for hver genvejstast, som Omarchy sætter op. Du behøver ikke lære det udenad: `Super + K` viser alle de vigtigste genvejstaster på skærmen (`Super + Alt + K` til Tmux-genvejstasterne og `Super + Ctrl + K` til Herdr-genvejstasterne). Hvis du lige er begyndt, skal du først læse [vinduer og arbejdsområder](08-navigation.md).

Super er Windows-tasten på et PC-tastatur og Command på et Mac-tastatur.

## Sådan er genvejstaster inddelt

Hver genvejstast ligger på et plan, som bestemmes af dens modifikationstaster, og hvert plan har én opgave. Det holder genvejstasterne fra at flyde sammen, og det betyder, at du som regel kan gætte, hvor noget hører hjemme.

| Plan | Hvad der hører hjemme der | Eksempler |
| --- | --- | --- |
| `Super + key` | Systemet: vinduer, arbejdsområder, layout og kernemenuer | `Super + Space` Omarchy-menu, `Super + W` luk vindue, `Super + F` fuld skærm |
| `Super + Shift + key` | Apps | `Super + Shift + B` browser, `Super + Shift + E` e-mail, `Super + Shift + N` editor |
| `Super + Ctrl + key` | Paneler og systemmenuer | `Super + Ctrl + A` lyd, `Super + Ctrl + N` netværk, `Super + Ctrl + C` optagemenu |
| `Super + Ctrl + Alt + key` | Hurtige handlinger og meddelelser | `Super + Ctrl + Alt + T` vis tid, `Super + Ctrl + Alt + B` batteri, `Super + Ctrl + Alt + C` skærmbillede |

Når du tilføjer `Alt` til en genvejstast, får du en variant af det samme, aldrig noget urelateret:

- `Super + Shift + B` åbner browseren; `Super + Shift + Alt + B` åbner et privat vindue
- `Super + Shift + E` åbner e-mail; `Super + Shift + Alt + E` starter en ny
- `Super + F` går til fuld skærm; `Super + Alt + F` går til fuld bredde
- `Super + Ctrl + C` åbner optagemenuen; `Super + Ctrl + Alt + C` springer menuen over og tager et skærmbillede

Når du tilføjer en genvejstast:

1. Vælg planet ud fra, hvad den gør, og vælg derefter tasten.
2. Flyt ikke en eksisterende genvejstast for at gøre plads. Find en ledig tast på det rigtige plan.
3. Brug kun `Alt` til en variant af genvejstasten uden den.

Nogle få genvejstaster bryder disse regler, fordi det er praktisk. `Shift` med en pil eller `Tab` flytter eller vender retningen i stedet for at åbne en app, og `Print`, medietasterne, `Alt + Tab` og `Ctrl + Alt + Del` virker på samme måde som alle andre steder. De er undtagelser, ikke mønstre, du skal kopiere.

Hvis en standard ikke passer til dig (sig, at du vil have `Super + Shift + S` til skærmbilleder ligesom på Windows), kan du binde den om under _Setup > Keyboard > Keybindings_ i Omarchy-menuen.

## Navigation

Se [vinduer og arbejdsområder](08-navigation.md) for en gennemgang af disse.

### Menuer og hjælp

| Genvejstast | Funktion |
| --- | --- |
| `Super + Space` | Omarchy-menu (apps og alt det andet) |
| `Super + Alt + Space` | Apps-oversigt |
| `Super + D` | Start eller stop agentdialog (sig "stop" for at afslutte) |
| `Super + Escape` | Systemmenu (dvale, genstart osv.) |
| `Super + Ctrl + L` | Lås computer |
| `Super + K` | Vis alle genvejstaster |
| `Super + Alt + K` | Vis tmux-genvejstaster |
| `Super + Ctrl + K` | Vis herdr-genvejstaster |
| `Super + I` | Skift inputsprog (med mere end ét layout eller én inputmetode) |
| `Super + Shift + I` | Skift inputsprog tilbage |

### Vinduer og fokus

| Genvejstast | Funktion |
| --- | --- |
| `Super + W` or `Super + Q` | Luk vindue |
| `Ctrl + Alt + Del` | Luk alle vinduer |
| `Super + M` | Minimer vindue til docken |
| `Super + T` | Skift vindue mellem fliselægning og flydende |
| `Super + J` | Skift vinduesposition (vandret/lodret) |
| `Super + O` | Skift poppende vindue til sticky'n'floating |
| `Super + F` | Gå til fuld skærm |
| `Super + Alt + F` | Gå til fuld bredde |
| `Super + Ctrl + F` | Gå til fuld skærm inde i vinduet |
| `Super + Arrow` | Flyt fokus til vindue i pilens retning, og kryds til skærmen på den side ved skærmens kant |
| `Super + Shift + Arrow` | Byt vindue med et andet i pilens retning, herunder et på skærmen på den side |
| `Super + Left Mouse` | Træk vindue rundt |
| `Super + Right Mouse` | Ændr vinduesstørrelse |
| `Alt + Tab` | Bladr frem gennem vinduer på det aktive arbejdsområde |
| `Alt + Shift + Tab` | Bladr tilbage gennem vinduer på det aktive arbejdsområde |

### Layout

| Genvejstast | Funktion |
| --- | --- |
| `Super + L` | Bladr gennem layoutene dwindle, floating og scrolling |
| `Super + Alt + L` | Bladr gennem layoutene i omvendt rækkefølge |

### Arbejdsområder

| Genvejstast | Funktion |
| --- | --- |
| `Super + 1…9/0` | Hop til et bestemt arbejdsområde (0 er 10) på den fokuserede skærm |
| `Super + Tab` | Hop til næste arbejdsområde på den fokuserede skærm |
| `Super + Shift + Tab` | Hop til forrige arbejdsområde på den fokuserede skærm |
| `Super + Ctrl + Tab` | Hop til tidligere arbejdsområde på den fokuserede skærm |
| `Super + Shift + 1…9/0` | Flyt vindue til arbejdsområde på den fokuserede skærm |
| `Super + Shift + Alt + 1…9/0` | Flyt vindue til arbejdsområde på den fokuserede skærm uden at følge med |
| `Super + Scroll Wheel` | Rul gennem arbejdsområder på den fokuserede skærm |
| `Super + S` | Slå fuld scratchpad til/fra |
| `Super + Alt + S` | Flyt vindue til fuld scratchpad |
| `Super + the key above Tab` (grave på amerikanske layout) | Slå Quake-konsol til/fra |
| `Super + Shift + the key above Tab` (grave på amerikanske layout) | Flyt vindue til Quake-konsol |

På en touchpad skifter stryg med tre og fire fingre arbejdsområder, flytter vinduer og åbner menuen og Quake-konsollen; se [tastatur, mus og trackpad](35-keyboard-mouse-trackpad.md) for bevægelserne.

### Skærme og zoom

| Genvejstast | Funktion |
| --- | --- |
| `Super + Shift + Ctrl + Arrows` | Flyt vindue til skærmen i den retning |
| `Super + Shift + Alt + Arrows` | Flyt arbejdsområde til skærmen i den retning |
| `Ctrl + Alt + Tab`| Bladr fokus frem gennem skærme |
| `Ctrl + Alt + Shift + Tab`| Bladr fokus tilbage gennem skærme |
| `Super + /` | Gå frem gennem indstillinger for skærmskalering |
| `Super + Alt + /` | Gå tilbage gennem indstillinger for skærmskalering |
| `Super + Ctrl + Z` | Zoom ind på skærmen (gentag for mere zoom) |
| `Super + Ctrl + Alt + Z` | Zoom helt ud fra skærmen |

### Ændring af vinduesstørrelse

| Genvejstast | Funktion |
| --- | --- |
| `Super + Minus` | Udvid vindue til venstre |
| `Super + Equal` | Krymp vindue til venstre |
| `Super + Shift + Minus` | Krymp vindue opad |
| `Super + Shift + Equal` | Udvid vindue nedad |
| `Super + Alt + Minus/Equal` | Samme ændring af størrelse i mindre trin |
| `Super + Ctrl + Minus/Equal` | Samme ændring af størrelse i større trin |
| `Super + Alt + Home` | Gem vinduesbredde |
| `Super + Home` | Gendan gemt vinduesbredde |

Ændring af størrelse bruger de to taster til højre for 0, uanset hvad dit tastatur har trykt på dem: `-` og `=` på amerikanske tastaturer, `+` og `´` på danske og svenske, `+` og `\` på norske, `ß` og `´` på tyske, `'` og `¡` på spanske og `-` og `^` på japanske (JIS). `Super + K` viser dem, som dit tastatur har trykt dem. På JIS er `Super + ^` `Super + Equal`, mens `Super + Shift + -` (som skriver `=`) er `Super + Shift + Minus`. Skærmskalering og adgangskodehåndteringen bruger `/`; på layout, der kun skriver `/` med Shift, som de fleste europæiske gør, bruger de i stedet tasten til venstre for højre Shift (`-` på dansk og tysk).

### Vinduesgrupper

| Genvejstast | Funktion |
| --- | --- |
| `Super + G` | Slå vinduesgruppering til/fra |
| `Super + Alt + G` | Flyt vindue ud af gruppering |
| `Super + Alt + Tab` | Bladr mellem vinduer i gruppering |
| `Super + Alt + Shift + Tab` | Bladr tilbage mellem vinduer i gruppering |
| `Super + Alt + Scroll Wheel` | Bladr mellem vinduer i gruppering |
| `Super + Alt + 1/2/3/4/5` | Hop til et bestemt vindue i gruppering |
| `Super + Alt + Arrow` | Flyt vindue ind i gruppering i pilens retning, herunder et på skærmen på den side |
| `Super + Ctrl + Left/Right` | Flyt mellem vinduer i en tiling-gruppe |

## Systemstyring

| Genvejstast                  | Funktion              |
| ----------------------- | --------------------- |
| `Super + Ctrl + A`           | Lydpanel    |
| `Super + Ctrl + B`           | Bluetooth-panel    |
| `Super + Ctrl + N`           | Wi-Fi/netværkspanel    |
| `Super + Ctrl + D`           | Skærmpanel    |
| `Super + Ctrl + P`           | Strømpanel    |
| `Super + Ctrl + X`           | Agentpanel    |
| `Super + Ctrl + Alt + D`           | Kalenderpanel    |
| `Super + Ctrl + Alt + E`           | Verdensurpanel    |
| `Super + Ctrl + 1-9`           | Slå bjælkepanel til/fra efter position    |
| `Super + Ctrl + S` | Delingsmenu (via LocalSend) |
| `Super + Ctrl + C` | Optagemenu (skærmbillede, optagelse, farvevælger) |
| `Super + Ctrl + O` | Til/fra-menu |
| `Super + Ctrl + H` | Hardwaremenu |
| `Super + Ctrl + E` | Emoji-vælger |
| `Super + Ctrl + .` | Omkod medier |
| `Super + Shift + Ctrl + A` | Start din standardagent |
| `Power` key | Systemmenu |
| `Super + Shift + Copilot` key | Omarchy-menu |

## Justeringer

| Genvejstast                  | Funktion              |
| ----------------------- | --------------------- |
| `Shift + Brightness Up` | Maksimal skærmlysstyrke |
| `Shift + Brightness Down` | Minimal skærmlysstyrke |
| `Alt + Brightness Up/Down` | Præcise ændringer af lysstyrke på 1 % |
| `Alt + Volume Up/Down` | Præcise ændringer af lydstyrke på 1 % |
| `Keyboard Brightness Up/Down` | Tastaturbaggrundslys lysere/mørkere |
| `Keyboard Backlight` | Bladr gennem niveauer for tastaturbaggrundslys |
| `Ctrl + Brightness Up/Down` | Tastaturbaggrundslys lysere/mørkere, på tastaturer uden egne taster |
| `Mic Mute` | Slå mikrofonen fra |
| `Shift + Mute` | Skift lydudgang |
| `Touchpad Toggle` | Slå touchpaden til eller fra |
| `Display` key | Bladr gennem arbejdsområdelayout |
| `Alt + Play` | Næste nummer |
| `Alt + Shift + Play` | Forrige nummer |

## Start af apps

| Genvejstast                  | Funktion              |
| ----------------------- | --------------------- |
| `Super + Return`           | Terminal    |
| `Super + Alt + Return` | Tmux-terminal |
| `Super + Ctrl + Return` | Herdr (agenthåndtering) |
| `Super + Shift + Return` or `Super + Shift + B`  | Browser    |
| `Super + Shift + Alt + B`           | Browser (privat/inkognito)    |
| `Super + Shift + F`           | Filhåndtering    |
| `Super + Shift + Alt + F`           | Filhåndtering i terminalens cwd    |
| `Super + Shift + M`           | Musik (Spotify)    |
| `Super + Shift + Alt + M`           | Musik (cliamp)    |
| `Super + Shift + /`           | Adgangskodehåndtering (1password)    |
| `Super + Shift + Q` or `Calculator` key  | Lommeregner (Omacalc)    |
| `Super + Shift + D`           | Docker (lazydocker, når den er installeret)    |
| `Super + Shift + T`           | Aktivitet (btop)    |
| `Super + Shift + N`           | Editor (Plain eller dit valgte standardprogram)  |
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

Skift eller tilføj genvejstaster under _Setup > Keyboard > Keybindings_.

På Kina-udgaven går genvejstasterne til tjenester, der ikke virker i Fastlandskina, til deres lokale erstatninger: `Super + Shift + A` åbner DeepSeek, `Super + Shift + Alt + A` Qwen, `Super + Shift + Y` Bilibili, `Super + Shift + S` Amap og `Super + Shift + X` Weibo. Genvejstasterne til Spotify, Signal, HEY, WhatsApp, Google Messages og Google Photos er ikke bundet der.

## Universel udklipsholder

| Genvejstast                  | Funktion              |
| ----------------------- | --------------------- |
| `Super + A`           | Vælg alt i apps, der understøtter `Ctrl + A`    |
| `Super + C`           | Kopier    |
| `Super + X`           | Klip (ikke i terminal)    |
| `Super + V`           | Indsæt    |
| `Super + Ctrl + V`           | Udklipsholderhåndtering    |

Disse virker overalt, også i terminalen. Se [udklipsholder](11-unified-clipboard-history.md).

## Optagelse

| Genvejstast              | Funktion                       |
| ------------------- | ------------------------------ |
| `Print Screen`            | Skærmbillede                      |
| `Super + Ctrl + Alt + C`            | Skærmbillede (samme optagelse, til tastaturer uden Print Screen-tast) |
| `Super + Ctrl + C` | Optagemenu |
| `Alt + Print Screen`            | Skærmoptagelse                     |
| `Super + Shift + Ctrl + Alt + C` | Skærmoptagelse uden lyd, uden om menuen (tryk igen for at stoppe) |
| `Super + Print Screen` | Farvevælger |
| `Super + Ctrl + Print Screen` | Tekstudtræk til udklipsholder |
| `Super + Alt + [` | Gør webcam-overlay mindre under optagelse |
| `Super + Alt + ]` | Gør webcam-overlay større under optagelse |
| `Alt + Shift + L` | Kopier den aktuelle URL fra webapp eller browser |
| `Alt + Shift + D` | Download videoen på den aktuelle side til `~/Videos` |
| `Alt + Space` | Start/stop diktering (kræver _Setup > Defaults > Dictation_) |
| `Right Alt` | Hold nede for at diktere (kræver _Setup > Defaults > Dictation_) |

Ved skærmoptagelser spørger genvejstasten først, hvilken lyd du vil have, og starter derefter optagelsen. Tryk på den igen for at stoppe. Se [skærmbilleder og optagelse](14-screenshots-recording.md) for detaljerne.

Alle optagemuligheder er også tilgængelige under _Trigger > Capture_ i Omarchy-menuen (`Super + Space`).

## Notifikationer

| Genvejstast                  | Funktion              |
| ----------------------- | --------------------- |
| `Super + ,` | Handl på den seneste notifikation: åbn den eller tryk på dens eneste knap, vælg blandt dens valgmuligheder, eller afvis den, når den ingen har  |
| `Super + Shift + ,` | Afvis alle notifikationer |
| `Super + Ctrl + ,` | Styr notifikationer med tastaturet  |
| `Super + Alt + ,` | Afvis den seneste notifikation  |
| `Super + Shift + Alt + ,` | Åbn notifikationshistorik  |
| `Super + Ctrl + Alt + ,` | Slå lydløs tilstand for notifikationer til/fra  |

## Stil

| Genvejstast                  | Funktion              |
| ----------------------- | --------------------- |
| `Super + Ctrl + T` | Vælg et nyt tema (også `Super + Ctrl + Shift + Space`) |
| `Super + Ctrl + W` | Vælg temabaggrund (også `Super + Ctrl + Space`) |
| `Super + Backspace` | Slå gennemsigtighed til/fra på et vindue |
| `Super + Ctrl + Backspace` | Slå kvadratisk format for enkelt vindue til/fra |

Tilføj dine egne baggrundsbilleder med _Install > Style > Background_ i Omarchy-menuen.

Alle stilmuligheder er også tilgængelige under _Appearance_ i Omarchy-menuen (`Super + Space`).

## Til/fra-indstillinger

| Genvejstast                  | Funktion              |
| ----------------------- | --------------------- |
| `Super + Ctrl + I` | Slå låsning ved inaktivitet til/fra |
| `Super + Ctrl + Delete` | Slå bærbar skærm til/fra |
| `Super + Ctrl + Alt + Delete` | Slå spejling af bærbar skærm til/fra |
| `Super + Shift + Space` | Slå den øverste bjælke til/fra  |
| `Shift + Play` | Skift til næste mediekilde |
| `Super + Shift + Backspace` | Slå vinduesmellemrum til/fra |
| `Super + Ctrl + Alt + F` | Slå fuldskærmsskrivebord til/fra (øverste bjælke + vinduesmellemrum) |

## Påmindelser

| Genvejstast                  | Funktion              |
| ----------------------- | --------------------- |
| `Super + Ctrl + R` | Opret en påmindelse  |
| `Super + Ctrl + Alt + R` | Se alle påmindelser  |
| `Super + Ctrl + Shift + R` | Ryd alle påmindelser  |

## Meddelelser

| Genvejstast                  | Funktion              |
| ----------------------- | --------------------- |
| `Super + Ctrl + Alt + T` | Vis tid som meddelelse  |
| `Super + Ctrl + Alt + B` | Vis batteri som meddelelse  |
| `Super + Ctrl + Alt + W` | Slå vejr som meddelelse til/fra  |

## Tmux

De fleste Tmux-genvejstaster starter med præfikstasten: tryk på den, slip den, og tryk derefter på den næste tast. Præfikset er `Ctrl + Space` (`Ctrl + B` virker også). Du kan ændre disse genvejstaster i `~/.config/tmux/tmux.conf`. Se [terminal](25-terminal.md#tmux) for at se, hvad Tmux er.

### Ruder

| Genvejstast                  | Funktion              |
| ----------------------- | --------------------- |
| `Prefix + v` | Del rude ved siden af (lodret) |
| `Prefix + h` | Del rude nedenunder (vandret) |
| `Prefix + x` | Luk rude |
| `Prefix + z` | Slå rudezoom til/fra (fuld skærm) |
| `Alt + Return` | Del rude nedenunder (intet præfiks) |
| `Alt + Shift + Return` | Del rude ved siden af (intet præfiks) |
| `Alt + Escape` | Luk rude (intet præfiks) |
| `Ctrl + Alt + Arrows` | Flyt mellem ruder |
| `Ctrl + Alt + Shift + Arrows` | Ændr størrelse på ruder |

### Vinduer

| Genvejstast                  | Funktion              |
| ----------------------- | --------------------- |
| `Prefix + c` | Nyt vindue |
| `Prefix + k` | Luk vindue |
| `Prefix + r` | Omdøb vindue |
| `Alt + 1-9` | Gå til et bestemt vindue |
| `Alt + Arrow Left/Right` | Flyt mellem vinduer |
| `Alt + Shift + Arrow Left/Right` | Flyt vindue til venstre/højre |

### Sessioner

| Genvejstast                  | Funktion              |
| ----------------------- | --------------------- |
| `Prefix + C` | Ny session |
| `Prefix + K` | Luk session |
| `Prefix + R` | Omdøb session |
| `Prefix + N` | Næste session |
| `Prefix + P` | Forrige session |
| `Alt + Arrow Up/Down` | Flyt mellem sessioner |
| `Prefix + s` | Vis liste over sessioner |
| `Prefix + d` | Løsriv fra session |

### Kopitilstand (vi-stil)

| Genvejstast                  | Funktion              |
| ----------------------- | --------------------- |
| `Prefix + [` | Gå til kopitilstand |
| `v` | Begynd markering (i kopitilstand) |
| `y` | Kopier markering (i kopitilstand) |

### Generelt

| Genvejstast                  | Funktion              |
| ----------------------- | --------------------- |
| `Prefix + q` | Genindlæs konfiguration |
| `Prefix + ?` | Vis Tmux-genvejstaster |
| `Prefix + :` | Kommandoprompt |

### Tmux-layoutfunktioner

Disse funktioner skal køres inde i en Tmux-session. Se [Tmux-layoutfunktioner](25-terminal.md#tmux-layout-functions) for at se, hvordan hver enkelt ser ud.

| Kommando | Funktion |
| ------- | -------- |
| `tdl <ai> [<second_ai>]` | Opret udviklingslayout med editor, AI og terminal |
| `tdlm <ai> [<second_ai>]` | Opret udviklingslayout pr. undermappe |
| `tds` | Opret udviklingsfirkant med editor, diff-overvåger, terminal og opencode |
| `tsl <count> <command>` | Opret sværmlayout med flere ruder |

## Ghostty Terminal

Ghostty er en af de [terminaler](25-terminal.md), som du kan installere med _Install > Terminal_ i Omarchy-menuen.

| Genvejstast                  | Funktion              |
| ----------------------- | --------------------- |
| `Ctrl + Shift + E` | Ny opdeling nedenunder |
| `Ctrl + Shift + O` | Ny opdeling ved siden af |
| `Ctrl + Alt + Arrows` | Flyt mellem opdelinger |
| `Super + Ctrl + Shift + Arrows` | Ændr opdeling med 10 linjer |
| `Super + Ctrl + Shift + Alt + Arrows` | Ændr opdeling med 100 linjer |
| `Ctrl + Shift + T` | Ny fane  |
| `Ctrl + Shift + Arrows` | Flyt mellem faner |
| `Alt + Numbers` | Gå til en bestemt fane |
| `Shift + Pg Up/Down` | Rul gennem historikken |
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
| `Space`                    | Vis kommandoindstillinger            |
| `Space Space`              | Åbn fil via fuzzy-søgning      |
| `Space E`                  | Slå sidebjælke til/fra                  |
| `Space G G`                | Vis git-kontroller               |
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

[Se alle Neovim-genvejstaster, som LazyVim har konfigureret](https://www.lazyvim.org/keymaps).

## Hurtige emojis

Du kan bruge `Super + Ctrl + E` til at vise en komplet emoji-vælger, som skriver dit valg direkte ind i den app, du er i, eller du kan bruge disse muligheder for hurtig adgang. Tryk på `Shift + CapsLock`, slip, og skriv derefter de to taster, der følger.

| Genvejstast       | EM | Vink       |
| ------------ | -- | ---------- |
| `Shift + CapsLock M S` | 😄 | smil      |
| `Shift + CapsLock M C` | 😂 | græd        |
| `Shift + CapsLock M L` | 😍 | kærlighed       |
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
| `Shift + CapsLock M B` |🤯 | sprængt |

## Hurtige fuldførelser

| Genvejstast       | Fuldførelse       |
| ------------ |  ---------- |
| `Shift + CapsLock Space Space` | — (mdash)   |
| `Shift + CapsLock Space N` | Dit navn (som indtastet under opsætning)  |
| `Shift + CapsLock Space E` | Din e-mail (som indtastet under opsætning)  |

Du kan tilføje flere af dine egne ved at redigere `~/.XCompose` og derefter køre `omarchy restart xcompose` i terminalen for at få ændringerne indlæst.
