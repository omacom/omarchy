# Genvejstaster

Dette er oversigten over alle de genvejstaster, Omarchy sætter op. Du behøver ikke at lære den udenad: `Super + K` viser alle de vigtigste genvejstaster på skærmen (`Super + Alt + K` til Tmux-genvejstasterne og `Super + Ctrl + K` til Herdr-genvejstasterne). Hvis du lige er begyndt, så læs [vinduer og arbejdsområder](08-navigation.md) først.

Super er Windows-tasten på et PC-tastatur og Command på et Mac-tastatur.

## Sådan er genvejstasterne lagt ud

Hver genvejstast ligger på et plan, som bestemmes af dens modifikationstaster, og hvert plan har én opgave. Det er det, der holder genvejstasterne adskilt fra hinanden, og det betyder, at du som regel kan gætte, hvor noget hører til.

| Plan | Hvad der hører til der | Eksempler |
| --- | --- | --- |
| `Super + key` | Systemet: vinduer, arbejdsområder, layouts og kernemenuer | `Super + Space` Omarchy-menu, `Super + W` luk vindue, `Super + F` fuld skærm |
| `Super + Shift + key` | Apps | `Super + Shift + B` browser, `Super + Shift + E` e-mail, `Super + Shift + N` editor |
| `Super + Ctrl + key` | Paneler og systemmenuer | `Super + Ctrl + A` lyd, `Super + Ctrl + N` netværk, `Super + Ctrl + C` optagemenu |
| `Super + Ctrl + Alt + key` | Hurtige handlinger og meddelelser | `Super + Ctrl + Alt + T` vis tid, `Super + Ctrl + Alt + B` batteri, `Super + Ctrl + Alt + C` skærmbillede |

At tilføje `Alt` til en genvejstast giver dig en variant af det samme, aldrig noget urelateret:

- `Super + Shift + B` åbner browseren; `Super + Shift + Alt + B` åbner et privat vindue
- `Super + Shift + E` åbner e-mail; `Super + Shift + Alt + E` starter en ny
- `Super + F` går i fuld skærm; `Super + Alt + F` går i fuld bredde
- `Super + Ctrl + C` åbner optagemenuen; `Super + Ctrl + Alt + C` springer menuen over og tager et skærmbillede

Når du tilføjer en genvejstast:

1. Vælg planet ud fra, hvad den gør, og vælg derefter tasten.
2. Flyt ikke en eksisterende genvejstast for at gøre plads. Find en ledig tast på det rigtige plan.
3. Brug kun `Alt` til en variant af genvejstasten uden den.

Nogle få genvejstaster bryder disse regler, fordi de er praktiske. `Shift` sammen med en pil eller `Tab` flytter eller vender i stedet for at åbne en app, og `Print`, medietasterne, `Alt + Tab` og `Ctrl + Alt + Del` fungerer, som de gør alle andre steder. De er undtagelser, ikke mønstre, du skal kopiere.

Hvis en standard ikke passer dig (f.eks. hvis du vil have `Super + Shift + S` til skærmbilleder som på Windows), kan du binde den om under _Setup > Keyboard > Keybindings_ i Omarchy-menuen.

## Navigation

Se [vinduer og arbejdsområder](08-navigation.md) for en gennemgang af disse.

### Menuer og hjælp

| Genvejstast | Funktion |
| --- | --- |
| `Super + Space` | Omarchy-menu (apps og alt det andet) |
| `Super + Alt + Space` | Oversigt over apps |
| `Super + D` | Start eller stop med at tale med Omi (sig "stop" for at afslutte) |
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
| `Super + M` | Minimér vindue til docken |
| `Super + T` | Skift vindue mellem tiling/flydende |
| `Super + J` | Skift vinduesposition (vandret/lodret) |
| `Super + O` | Skift et poppet vindue til sticky'n'floating |
| `Super + F` | Gå i fuld skærm |
| `Super + Alt + F` | Gå i fuld bredde |
| `Super + Ctrl + F` | Gå i fuld skærm inde i vinduet |
| `Super + Arrow` | Flyt fokus til vinduet i pilens retning, og kryds over til skærmen på den side ved skærmkanten |
| `Super + Shift + Arrow` | Byt vindue med et andet i pilens retning, herunder et på skærmen på den side |
| `Super + Left Mouse` | Træk vindue rundt |
| `Super + Right Mouse` | Ændr størrelse på vindue |
| `Alt + Tab` | Bladr frem gennem vinduer på det aktive arbejdsområde |
| `Alt + Shift + Tab` | Bladr tilbage gennem vinduer på det aktive arbejdsområde |

### Layouts

| Genvejstast | Funktion |
| --- | --- |
| `Super + L` | Bladr gennem layoutsene dwindle, floating og scrolling |
| `Super + Alt + L` | Bladr gennem layoutsene i omvendt rækkefølge |

### Arbejdsområder

| Genvejstast | Funktion |
| --- | --- |
| `Super + 1…9/0` | Spring til et bestemt arbejdsområde (0 er 10) på den fokuserede skærm |
| `Super + Tab` | Spring til næste arbejdsområde på den fokuserede skærm |
| `Super + Shift + Tab` | Spring til forrige arbejdsområde på den fokuserede skærm |
| `Super + Ctrl + Tab` | Spring til det tidligere arbejdsområde på den fokuserede skærm |
| `Super + Shift + 1…9/0` | Flyt vindue til arbejdsområde på den fokuserede skærm |
| `Super + Shift + Alt + 1…9/0` | Flyt vindue til arbejdsområde på den fokuserede skærm uden at følge med |
| `Super + Scroll Wheel` | Rul gennem arbejdsområder på den fokuserede skærm |
| `Super + S` | Slå fuld scratchpad til/fra |
| `Super + Alt + S` | Flyt vindue til fuld scratchpad |
| `Super + U` | Vis eller skjul agent-arbejdsområdet, hvor agenter arbejder uden at være i vejen for dig |
| `Super + the key above Tab` (grave på US layouts) | Slå Quake console til/fra |
| `Super + Shift + the key above Tab` (grave på US layouts) | Flyt vindue til Quake console |

På en touchpad skifter stryg med tre og fire fingre arbejdsområder, flytter vinduer og åbner menuen og Quake-konsollen; se [tastatur, mus og trackpad](35-keyboard-mouse-trackpad.md) for bevægelserne.

### Skærme og zoom

| Genvejstast | Funktion |
| --- | --- |
| `Super + Shift + Ctrl + Arrows` | Flyt vindue til skærmen i den retning |
| `Super + Shift + Alt + Arrows` | Flyt arbejdsområde til skærmen i den retning |
| `Ctrl + Alt + Tab`| Bladr fokus frem gennem skærme |
| `Ctrl + Alt + Shift + Tab`| Bladr fokus tilbage gennem skærme |
| `Super + /` | Gå frem gennem valgmuligheder for skærmskalering |
| `Super + Alt + /` | Gå tilbage gennem valgmuligheder for skærmskalering |
| `Super + Ctrl + Z` | Zoom ind på skærmen (gentag for mere zoom) |
| `Super + Ctrl + Alt + Z` | Zoom helt ud fra skærmen |

### Ændring af vinduesstørrelse

| Genvejstast | Funktion |
| --- | --- |
| `Super + Minus` | Udvid vindue til venstre |
| `Super + Equal` | Formindsk vindue til venstre |
| `Super + Shift + Minus` | Formindsk vindue opad |
| `Super + Shift + Equal` | Udvid vindue nedad |
| `Super + Alt + Minus/Equal` | Samme ændring af størrelse i mindre trin |
| `Super + Ctrl + Minus/Equal` | Samme ændring af størrelse i større trin |
| `Super + Alt + Home` | Gem vinduesbredde |
| `Super + Home` | Gendan gemt vinduesbredde |

Ændring af størrelse bruger de to taster til højre for 0, uanset hvad dit tastatur har trykt på dem: `-` og `=` på US keyboards, `+` og `´` på Danish and Swedish, `+` og `\` på Norwegian, `ß` og `´` på German, `'` og `¡` på Spanish og `-` og `^` på Japanese (JIS). `Super + K` viser dem, som dit tastatur trykker dem. På JIS er `Super + ^` `Super + Equal`, mens `Super + Shift + -` (som skriver `=`) er `Super + Shift + Minus`. Skærmskalering og adgangskodeadministratoren bruger `/`; på layouts, der kun skriver `/` med Shift, som de fleste europæiske gør, bruger de i stedet tasten til venstre for højre Shift (`-` på Danish and German).

### Vinduesgrupper

| Genvejstast | Funktion |
| --- | --- |
| `Super + G` | Slå vinduesgruppering til/fra |
| `Super + Alt + G` | Flyt vindue ud af gruppering |
| `Super + Alt + Tab` | Bladr mellem vinduer i gruppering |
| `Super + Alt + Shift + Tab` | Bladr tilbage mellem vinduer i gruppering |
| `Super + Alt + Scroll Wheel` | Bladr mellem vinduer i gruppering |
| `Super + Alt + 1/2/3/4/5` | Spring til et bestemt vindue i gruppering |
| `Super + Alt + Arrow` | Flyt vindue ind i gruppering i pilens retning, herunder et på skærmen på den side |
| `Super + Ctrl + Left/Right` | Flyt mellem vinduer inde i en tiling-gruppe |

## Systemkontroller

| Genvejstast | Funktion |
| --- | --- |
| `Super + Ctrl + A` | Lydpanel |
| `Super + Ctrl + B` | Bluetooth-panel |
| `Super + Ctrl + N` | Wifi/netværkspanel |
| `Super + Ctrl + D` | Skærmpanel |
| `Super + Ctrl + P` | Strømpanel |
| `Super + Ctrl + X` | Agentpanel |
| `Super + Ctrl + Alt + D` | Kalenderpanel |
| `Super + Ctrl + Alt + E` | Verdensurpanel |
| `Super + Ctrl + 1-9` | Slå bjælkepanel til/fra efter position |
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

| Genvejstast | Funktion |
| --- | --- |
| `Shift + Brightness Up` | Maksimal skærmlysstyrke |
| `Shift + Brightness Down` | Minimal skærmlysstyrke |
| `Alt + Brightness Up/Down` | Præcise ændringer på 1% af lysstyrken |
| `Alt + Volume Up/Down` | Præcise ændringer på 1% af lydstyrken |
| `Keyboard Brightness Up/Down` | Tastaturbaggrundsbelysning lysere/mørkere |
| `Keyboard Backlight` | Bladr gennem niveauerne for tastaturbaggrundsbelysning |
| `Ctrl + Brightness Up/Down` | Tastaturbaggrundsbelysning lysere/mørkere på tastaturer uden deres egne taster |
| `Mic Mute` | Slå mikrofonen fra |
| `Shift + Mute` | Skift lydudgang |
| `Touchpad Toggle` | Slå touchpadden til eller fra |
| `Display` key | Bladr gennem arbejdsområdelayoutet |
| `Alt + Play` | Næste nummer |
| `Alt + Shift + Play` | Forrige nummer |

## Start af apps

| Genvejstast | Funktion |
| --- | --- |
| `Super + Return` | Terminal |
| `Super + Alt + Return` | Tmux-terminal |
| `Super + Ctrl + Return` | Herdr (agenthåndtering) |
| `Super + Shift + Return` or `Super + Shift + B` | Browser |
| `Super + Shift + Alt + B` | Browser (privat/inkognito) |
| `Super + Shift + F` | Filhåndtering |
| `Super + Shift + Alt + F` | Filhåndtering i terminalens cwd |
| `Super + Shift + M` | Musik (Spotify) |
| `Super + Shift + Alt + M` | Musik (cliamp) |
| `Super + Shift + /` | Adgangskodeadministrator (1password) |
| `Super + Shift + Q` or `Calculator` key | Lommeregner (Omacalc) |
| `Super + Shift + D` | Docker (lazydocker, når den er installeret) |
| `Super + Shift + T` | Aktivitet (btop) |
| `Super + Shift + N` | Editor (Plain eller dit valgte standardprogram) |
| `Super + Shift + C` | Kalender ([HEY](https://hey.com/)) |
| `Super + Shift + E` | E-mail ([HEY](https://hey.com/)) |
| `Super + Shift + Alt + E` | Ny e-mail ([HEY](https://hey.com/)) |
| `Super + Shift + A` | AI (ChatGPT) |
| `Super + Shift + Alt + A` | AI (Grok) |
| `Super + Shift + G` | Beskeder (Signal) |
| `Super + Shift + P` | Google Photos |
| `Super + Shift + S` | Google Maps |
| `Super + Shift + Alt + G` | Beskeder (WhatsApp) |
| `Super + Shift + Ctrl + G` | Beskeder (Google) |
| `Super + Shift + O` | Obsidian |
| `Super + Shift + W` | Skrivning (Omawrite) |
| `Super + Shift + X` | X |
| `Super + Shift + Alt + X` | X (nyt opslag) |
| `Super + Shift + Y` | YouTube |

Skift eller tilføj genvejstaster under _Setup > Keyboard > Keybindings_.

På Kina-udgaven går genvejstasterne til tjenester, der ikke virker i det kinesiske fastland, til deres lokale erstatninger: `Super + Shift + A` åbner DeepSeek, `Super + Shift + Alt + A` Qwen, `Super + Shift + Y` Bilibili, `Super + Shift + S` Amap og `Super + Shift + X` Weibo. Genvejstasterne til Spotify, Signal, HEY, WhatsApp, Google Messages og Google Photos er efterladt ubundne der.

## Universel udklipsholder

| Genvejstast | Funktion |
| --- | --- |
| `Super + A` | Vælg alt i apps, der understøtter `Ctrl + A` |
| `Super + C` | Kopiér |
| `Super + X` | Klip (ikke i terminalen) |
| `Super + V` | Sæt ind |
| `Super + Ctrl + V` | Udklipsholderstyring |

Disse virker overalt, også i terminalen. Se [udklipsholder](11-unified-clipboard-history.md).

## Optagelse

| Genvejstast | Funktion |
| --- | --- |
| `Print Screen` | Skærmbillede |
| `Super + Ctrl + Alt + C` | Skærmbillede (det samme billede, til tastaturer uden en Print Screen-tast) |
| `Super + Ctrl + C` | Optagemenu |
| `Alt + Print Screen` | Skærmoptagelse |
| `Super + Shift + Ctrl + Alt + C` | Skærmoptagelse uden lyd, uden menuen (tryk igen for at stoppe) |
| `Super + Print Screen` | Farvevælger |
| `Super + Ctrl + Print Screen` | Tekstudtrækning til udklipsholderen |
| `Super + Alt + [` | Gør webcam-overlay mindre under optagelse |
| `Super + Alt + ]` | Gør webcam-overlay større under optagelse |
| `Alt + Shift + L` | Kopiér den aktuelle URL fra webapp eller browser |
| `Alt + Shift + D` | Download videoen på den aktuelle side til `~/Videos` |
| `Alt + Space` | Start/stop diktering (kræver _Setup > Defaults > Dictation_) |
| `Right Alt` | Hold nede for at diktere (kræver _Setup > Defaults > Dictation_) |

Ved skærmoptagelser spørger genvejstasten først, hvilken lyd du vil have, og starter derefter optagelsen. Tryk på den igen for at stoppe. Se [skærmbilleder og optagelse](14-screenshots-recording.md) for detaljerne.

Alle optagemuligheder er også tilgængelige under _Trigger > Capture_ i Omarchy-menuen (`Super + Space`).

## Notifikationer

| Genvejstast | Funktion |
| --- | --- |
| `Super + ,` | Handl på den seneste notifikation: åbn den, eller tryk på dens eneste knap, vælg blandt dens valgmuligheder, eller afvis den, når den ingen har |
| `Super + Shift + ,` | Afvis alle notifikationer |
| `Super + Ctrl + ,` | Styr notifikationer med tastaturet |
| `Super + Alt + ,` | Afvis den seneste notifikation |
| `Super + Shift + Alt + ,` | Åbn notifikationshistorik |
| `Super + Ctrl + Alt + ,` | Slå lydløs tilstand for notifikationer til/fra |

## Stil

| Genvejstast | Funktion |
| --- | --- |
| `Super + Ctrl + T` | Vælg et nyt tema (også `Super + Ctrl + Shift + Space`) |
| `Super + Ctrl + W` | Vælg temabaggrund (også `Super + Ctrl + Space`) |
| `Super + Backspace` | Slå gennemsigtighed til/fra på et vindue |
| `Super + Ctrl + Backspace` | Slå kvadratisk format for enkeltvindue til/fra |

Tilføj dine egne baggrundsbilleder med _Appearance > Background > Install_ i Omarchy-menuen.

Alle stilmuligheder er også tilgængelige under _Appearance_ i Omarchy-menuen (`Super + Space`).

## Til/fra-skift

| Genvejstast | Funktion |
| --- | --- |
| `Super + Ctrl + I` | Slå låsning ved inaktivitet til/fra |
| `Super + Ctrl + Delete` | Slå bærbarens skærm til/fra |
| `Super + Ctrl + Alt + Delete` | Slå spejling af bærbarens skærm til/fra |
| `Super + Shift + Space` | Slå den øverste bjælke til/fra |
| `Shift + Play` | Skift til næste mediekilde |
| `Super + Shift + Backspace` | Slå vinduesmellemrum til/fra |
| `Super + Ctrl + Alt + F` | Slå fuldskærmsskrivebord til/fra (øverste bjælke + vinduesmellemrum) |

## Påmindelser

| Genvejstast | Funktion |
| --- | --- |
| `Super + Ctrl + R` | Opret en påmindelse |
| `Super + Ctrl + Alt + R` | Se alle påmindelser |
| `Super + Ctrl + Shift + R` | Ryd alle påmindelser |

## Meddelelser

| Genvejstast | Funktion |
| --- | --- |
| `Super + Ctrl + Alt + T` | Vis tid som notifikation |
| `Super + Ctrl + Alt + B` | Vis batteri som notifikation |
| `Super + Ctrl + Alt + W` | Slå vejr som notifikation til/fra |

## Tmux

De fleste Tmux-genvejstaster starter med præfikstasten: tryk på den, slip den, og tryk derefter på den næste tast. Præfikset er `Ctrl + Space` (`Ctrl + B` virker også). Du kan ændre disse genvejstaster i `~/.config/tmux/tmux.conf`. Se [terminal](25-terminal.md#tmux) for, hvad Tmux er.

### Ruder

| Genvejstast | Funktion |
| --- | --- |
| `Prefix + v` | Opdel rude ved siden af (lodret) |
| `Prefix + h` | Opdel rude nedenunder (vandret) |
| `Prefix + x` | Luk rude |
| `Prefix + z` | Slå rudezoom til/fra (fuld skærm) |
| `Alt + Return` | Opdel rude nedenunder (uden præfiks) |
| `Alt + Shift + Return` | Opdel rude ved siden af (uden præfiks) |
| `Alt + Escape` | Luk rude (uden præfiks) |
| `Ctrl + Alt + Arrows` | Flyt mellem ruder |
| `Ctrl + Alt + Shift + Arrows` | Ændr størrelse på ruder |

### Vinduer

| Genvejstast | Funktion |
| --- | --- |
| `Prefix + c` | Nyt vindue |
| `Prefix + k` | Luk vindue |
| `Prefix + r` | Omdøb vindue |
| `Alt + 1-9` | Gå til et bestemt vindue |
| `Alt + Arrow Left/Right` | Flyt mellem vinduer |
| `Alt + Shift + Arrow Left/Right` | Flyt vindue til venstre/højre |

### Sessioner

| Genvejstast | Funktion |
| --- | --- |
| `Prefix + C` | Ny session |
| `Prefix + K` | Luk session |
| `Prefix + R` | Omdøb session |
| `Prefix + N` | Næste session |
| `Prefix + P` | Forrige session |
| `Alt + Arrow Up/Down` | Flyt mellem sessioner |
| `Prefix + s` | Vis liste over sessioner |
| `Prefix + d` | Kobl fra session |

### Kopieringstilstand (vi-stil)

| Genvejstast | Funktion |
| --- | --- |
| `Prefix + [` | Gå i kopieringstilstand |
| `v` | Begynd markering (i kopieringstilstand) |
| `y` | Kopiér markering (i kopieringstilstand) |

### Generelt

| Genvejstast | Funktion |
| --- | --- |
| `Prefix + q` | Genindlæs konfiguration |
| `Prefix + ?` | Vis Tmux-genvejstaster |
| `Prefix + :` | Kommandoprompt |

### Tmux-layoutfunktioner

Disse funktioner skal køres inde i en Tmux-session. Se [Tmux-layoutfunktioner](25-terminal.md#tmux-layout-functions) for, hvordan hver enkelt ser ud.

| Kommando | Funktion |
| --- | --- |
| `tdl <ai> [<second_ai>]` | Opret udviklingslayout med editor, AI og terminal |
| `tdlm <ai> [<second_ai>]` | Opret udviklingslayout pr. undermappe |
| `tds` | Opret udviklingsfirkant med editor, diff-overvåger, terminal og opencode |
| `tsl <count> <command>` | Opret sværmlayout med flere ruder |

## Ghostty Terminal

Ghostty er en af de [terminaler](25-terminal.md), du kan installere med _Install > Terminal_ i Omarchy-menuen.

| Genvejstast | Funktion |
| --- | --- |
| `Ctrl + Shift + E` | Ny opdeling nedenunder |
| `Ctrl + Shift + O` | Ny opdeling ved siden af |
| `Ctrl + Alt + Arrows` | Flyt mellem opdelinger |
| `Super + Ctrl + Shift + Arrows` | Ændr størrelse på opdeling med 10 linjer |
| `Super + Ctrl + Shift + Alt + Arrows` | Ændr størrelse på opdeling med 100 linjer |
| `Ctrl + Shift + T` | Ny fane |
| `Ctrl + Shift + Arrows` | Flyt mellem faner |
| `Alt + Numbers` | Gå til en bestemt fane |
| `Shift + Pg Up/Down` | Rul i historikken |
| `Ctrl + Left mouse` | Åbn link i browser |

## Filhåndtering

| Genvejstast | Funktion |
| --- | --- |
| `Ctrl + L` | Gå til sti |
| `Space` | Forhåndsvis fil (pile navigerer) |
| `Alt + Up` | Gå op til den overordnede mappe |

## Neovim (med lazyvim)

### Navigation

| Genvejstast | Funktion |
| --- | --- |
| `Space` | Vis kommandomuligheder |
| `Space Space` | Åbn fil via fuzzy-søgning |
| `Space E` | Slå sidebjælke til/fra |
| `Space G G` | Vis git-kontroller |
| `Space S G` | Søg i filindhold |
| `Ctrl + W W` | Spring mellem sidebjælke og editor |
| `Ctrl + Left/right arrow` | Ændr størrelse på sidebjælke |
| `Shift + H` | Gå til venstre filfane |
| `Shift + L` | Gå til højre filfane |
| `Space B D` | Luk filfane |

### Mens du er i sidebjælken

| Genvejstast | Funktion |
| --- | --- |
| `A` | Tilføj ny fil i den overordnede mappe |
| `Shift + A` | Tilføj ny undermappe i den overordnede mappe |
| `D` | Slet den fremhævede fil/mappe |
| `M` | Flyt den fremhævede fil/mappe |
| `R` | Omdøb den fremhævede fil/mappe |
| `?` | Vis hjælp til alle kommandoer |

[Se alle Neovim-genvejstasterne, som LazyVim konfigurerer](https://www.lazyvim.org/keymaps).

## Hurtige emojis

Du kan bruge `Super + Ctrl + E` til at vise en komplet emoji-vælger, som skriver dit valg direkte ind i den app, du er i, eller du kan bruge disse hurtigvalgsmuligheder. Tryk på `Shift + CapsLock`, slip, og skriv derefter de to taster, der følger.

| Genvejstast | EM | Hint |
| --- | --- | --- |
| `Shift + CapsLock M S` | 😄 | smil |
| `Shift + CapsLock M C` | 😂 | græd |
| `Shift + CapsLock M L` | 😍 | kærlighed |
| `Shift + CapsLock M V` | ✌️ | sejr |
| `Shift + CapsLock M H` | ❤️ | hjerte |
| `Shift + CapsLock M Y` | 👍 | ja |
| `Shift + CapsLock M N` | 👎 | nej |
| `Shift + CapsLock M F` | 🖕 | fuck |
| `Shift + CapsLock M W` | 🤞 | ønske |
| `Shift + CapsLock M R` | 🤘 | rock |
| `Shift + CapsLock M K` | 😘 | kys |
| `Shift + CapsLock M E` | 🙄 | øjenrul |
| `Shift + CapsLock M I` | 😉 | blink |
| `Shift + CapsLock M P` | 🙏 | bed |
| `Shift + CapsLock M D` | 🤤 | savl |
| `Shift + CapsLock M M` | 💰 | penge |
| `Shift + CapsLock M X` | 🎉 | xellebrate |
| `Shift + CapsLock M 1` | 💯 | 100% |
| `Shift + CapsLock M T` | 🥂 | skål |
| `Shift + CapsLock M O` | 👌 | ok |
| `Shift + CapsLock M G` | 👋 | hilsen |
| `Shift + CapsLock M A` | 💪 | arm |
| `Shift + CapsLock M B` | 🤯 | sprængt |

## Hurtige fuldførelser

| Genvejstast | Fuldførelse |
| --- | --- |
| `Shift + CapsLock Space Space` | — (lang tankestreg) |
| `Shift + CapsLock Space N` | Dit navn (som indtastet under opsætningen) |
| `Shift + CapsLock Space E` | Din e-mail (som indtastet under opsætningen) |

Du kan tilføje flere af dine egne ved at redigere `~/.XCompose` og derefter køre `omarchy restart xcompose` i terminalen for at få ændringerne registreret.
