# Sneltoetsen

Dit is de referentie voor elke sneltoets die Omarchy instelt. Je hoeft hem niet uit je hoofd te leren: `Super + K` toont alle belangrijke sneltoetsen op het scherm (`Super + Alt + K` voor de Tmux-sneltoetsen en `Super + Ctrl + K` voor de Herdr-sneltoetsen). Als je net begint, lees dan eerst [vensters en werkruimtes](08-navigation.md).

Super is de Windows-toets op een PC-toetsenbord en Command op een Mac-toetsenbord.

## Hoe sneltoetsen zijn ingedeeld

Elke sneltoets zit op een laag, bepaald door zijn modificatietoetsen, en elke laag heeft één taak. Daardoor blijven de sneltoetsen uit elkaar en kun je meestal raden waar iets zit.

| Laag | Wat daar staat | Voorbeelden |
| --- | --- | --- |
| `Super + key` | Het systeem: vensters, werkruimtes, lay-outs en kernmenu's | `Super + Space` Omarchy-menu, `Super + W` venster sluiten, `Super + F` volledig scherm |
| `Super + Shift + key` | Apps | `Super + Shift + B` browser, `Super + Shift + E` e-mail, `Super + Shift + N` editor |
| `Super + Ctrl + key` | Panelen en systeemmenu's | `Super + Ctrl + A` audio, `Super + Ctrl + N` netwerk, `Super + Ctrl + C` vastlegmenu |
| `Super + Ctrl + Alt + key` | Snelle acties en meldingen | `Super + Ctrl + Alt + T` tijd tonen, `Super + Ctrl + Alt + B` batterij, `Super + Ctrl + Alt + C` schermafbeelding |

`Alt` toevoegen aan een sneltoets geeft je een variant van hetzelfde, nooit iets dat er niets mee te maken heeft:

- `Super + Shift + B` opent de browser; `Super + Shift + Alt + B` opent een privévenster
- `Super + Shift + E` opent e-mail; `Super + Shift + Alt + E` start een nieuwe
- `Super + F` gaat naar volledig scherm; `Super + Alt + F` gaat naar volledige breedte
- `Super + Ctrl + C` opent het vastlegmenu; `Super + Ctrl + Alt + C` slaat het menu over en maakt een schermafbeelding

Als je een sneltoets toevoegt:

1. Kies de laag op basis van wat hij doet, kies dan de toets.
2. Verplaats geen bestaande sneltoets om ruimte te maken. Zoek een vrije toets op de juiste laag.
3. Gebruik `Alt` alleen voor een variant van de sneltoets zonder `Alt`.

Een paar sneltoetsen breken deze regels omdat ze handig zijn. `Shift` met een pijl of `Tab` verplaatst of keert om in plaats van een app te openen, en `Print`, de mediatoetsen, `Alt + Tab` en `Ctrl + Alt + Del` werken zoals overal elders. Het zijn uitzonderingen, geen patronen om te kopiëren.

Als een standaard je niet bevalt (stel dat je `Super + Shift + S` wilt voor schermafbeeldingen zoals op Windows), wijs hem dan opnieuw toe onder _Setup > Keyboard > Keybindings_ in het Omarchy-menu.

## Navigeren

Zie [vensters en werkruimtes](08-navigation.md) voor een rondleiding door deze sneltoetsen.

### Menu's en hulp

| Sneltoets | Functie |
| --- | --- |
| `Super + Space` | Omarchy-menu (apps en al het andere) |
| `Super + Alt + Space` | Apps-raster |
| `Super + D` | Agentgesprek starten of stoppen (zeg "stop" om te beëindigen) |
| `Super + Escape` | Systeemmenu (slaapstand, herstarten, enz.) |
| `Super + Ctrl + L` | Computer vergrendelen |
| `Super + K` | Alle sneltoetsen tonen |
| `Super + Alt + K` | tmux-sneltoetsen tonen |
| `Super + Ctrl + K` | herdr-sneltoetsen tonen |
| `Super + I` | Invoertaal wisselen (bij meer dan één lay-out of invoermethode) |
| `Super + Shift + I` | Invoertaal terug wisselen |

### Vensters en focus

| Sneltoets | Functie |
| --- | --- |
| `Super + W` or `Super + Q` | Venster sluiten |
| `Ctrl + Alt + Del` | Alle vensters sluiten |
| `Super + M` | Venster minimaliseren naar het dock |
| `Super + T` | Venster schakelen tussen tiling en zwevend |
| `Super + J` | Vensterpositie schakelen (horizontaal/verticaal) |
| `Super + O` | Venster in sticky'n'floating laten springen in- of uitschakelen |
| `Super + F` | Naar volledig scherm gaan |
| `Super + Alt + F` | Naar volledige breedte gaan |
| `Super + Ctrl + F` | Naar volledig scherm binnen venster gaan |
| `Super + Arrow` | Focus verplaatsen naar venster in de richting van de pijl, aan de schermrand door naar de monitor aan die kant |
| `Super + Shift + Arrow` | Venster wisselen met een ander in de richting van de pijl, ook met een op de monitor aan die kant |
| `Super + Left Mouse` | Venster rondslepen |
| `Super + Right Mouse` | Venstergrootte aanpassen |
| `Alt + Tab` | Vooruit bladeren door vensters op de actieve werkruimte |
| `Alt + Shift + Tab` | Achteruit bladeren door vensters op de actieve werkruimte |

### Lay-outs

| Sneltoets | Functie |
| --- | --- |
| `Super + L` | Bladeren door de dwindle-, zwevende en scrolling-lay-outs |
| `Super + Alt + L` | Lay-outs in omgekeerde volgorde doorlopen |

### Werkruimtes

| Sneltoets | Functie |
| --- | --- |
| `Super + 1…9/0` | Springen naar specifieke werkruimte (0 is 10) op de monitor met focus |
| `Super + Tab` | Springen naar volgende werkruimte op de monitor met focus |
| `Super + Shift + Tab` | Springen naar vorige werkruimte op de monitor met focus |
| `Super + Ctrl + Tab` | Springen naar voormalige werkruimte op de monitor met focus |
| `Super + Shift + 1…9/0` | Venster verplaatsen naar werkruimte op de monitor met focus |
| `Super + Shift + Alt + 1…9/0` | Venster verplaatsen naar werkruimte op de monitor met focus zonder mee te gaan |
| `Super + Scroll Wheel` | Scrollen door werkruimtes op de monitor met focus |
| `Super + S` | Volledig scratchpad in- of uitschakelen |
| `Super + Alt + S` | Venster verplaatsen naar volledig scratchpad |
| `Super + the key above Tab` (grave on US layouts) | Quake-console in- of uitschakelen |
| `Super + Shift + the key above Tab` (grave on US layouts) | Venster verplaatsen naar Quake-console |

Op een touchpad wisselen vegen met drie en vier vingers van werkruimte, verplaatsen ze vensters en openen ze het menu en de Quake-console; zie [toetsenbord, muis en trackpad](35-keyboard-mouse-trackpad.md) voor de gebaren.

### Monitors en zoom

| Sneltoets | Functie |
| --- | --- |
| `Super + Shift + Ctrl + Arrows` | Venster verplaatsen naar de monitor in die richting |
| `Super + Shift + Alt + Arrows` | Werkruimte verplaatsen naar de monitor in die richting |
| `Ctrl + Alt + Tab`| Focus vooruit door monitors laten lopen |
| `Ctrl + Alt + Shift + Tab`| Focus achteruit door monitors laten lopen |
| `Super + /` | Stap vooruit door opties voor monitorschaling |
| `Super + Alt + /` | Stap achteruit door opties voor monitorschaling |
| `Super + Ctrl + Z` | Inzoomen op scherm (herhalen voor meer zoom) |
| `Super + Ctrl + Alt + Z` | Volledig uitzoomen van scherm |

### Venstergrootte aanpassen

| Sneltoets | Functie |
| --- | --- |
| `Super + Minus` | Venster naar links uitbreiden |
| `Super + Equal` | Venster naar links krimpen |
| `Super + Shift + Minus` | Venster naar boven krimpen |
| `Super + Shift + Equal` | Venster naar beneden uitbreiden |
| `Super + Alt + Minus/Equal` | Zelfde aanpassing in kleinere stappen |
| `Super + Ctrl + Minus/Equal` | Zelfde aanpassing in grotere stappen |
| `Super + Alt + Home` | Vensterbreedte opslaan |
| `Super + Home` | Opgeslagen vensterbreedte herstellen |

Voor grootte aanpassen gebruik je de twee toetsen rechts van 0, wat je toetsenbord er ook op drukt: `-` en `=` op Amerikaanse toetsenborden, `+` en `´` op Deense en Zweedse, `+` en `\` op Noorse, `ß` en `´` op Duitse, `'` en `¡` op Spaanse, en `-` en `^` op Japanse (JIS). `Super + K` toont ze zoals je toetsenbord ze drukt. Op JIS is `Super + ^` `Super + Equal`, terwijl `Super + Shift + -` (dat `=` typt) `Super + Shift + Minus` is. Monitorschaling en de wachtwoordmanager gebruiken `/`; op lay-outs die `/` alleen met Shift typen, zoals de meeste Europese, gebruiken ze in plaats daarvan de toets links van de rechter Shift (`-` op Deens en Duits).

### Venstergroepen

| Sneltoets | Functie |
| --- | --- |
| `Super + G` | Venstergroepering in- of uitschakelen |
| `Super + Alt + G` | Venster uit groepering halen |
| `Super + Alt + Tab` | Bladeren tussen vensters in groepering |
| `Super + Alt + Shift + Tab` | Achteruit bladeren tussen vensters in groepering |
| `Super + Alt + Scroll Wheel` | Bladeren tussen vensters in groepering |
| `Super + Alt + 1/2/3/4/5` | Springen naar specifiek venster in groepering |
| `Super + Alt + Arrow` | Venster in groepering plaatsen in de richting van de pijl, ook een op de monitor aan die kant |
| `Super + Ctrl + Left/Right` | Navigeren tussen vensters in een tiling-groep |

## Systeembesturing

| Sneltoets                  | Functie              |
| ----------------------- | --------------------- |
| `Super + Ctrl + A`           | Audiopaneel    |
| `Super + Ctrl + B`           | Bluetooth-paneel    |
| `Super + Ctrl + N`           | Wifi-/netwerkpaneel    |
| `Super + Ctrl + D`           | Beeldschermpaneel    |
| `Super + Ctrl + P`           | Energiepaneel    |
| `Super + Ctrl + X`           | Agents-paneel    |
| `Super + Ctrl + Alt + D`           | Agendapaneel    |
| `Super + Ctrl + Alt + E`           | Wereldklokpaneel    |
| `Super + Ctrl + 1-9`           | Balkpaneel op positie in- of uitschakelen    |
| `Super + Ctrl + S` | Deelmenu (via LocalSend) |
| `Super + Ctrl + C` | Vastlegmenu (schermafbeelding, opname, kleurkiezer) |
| `Super + Ctrl + O` | Menu in- of uitschakelen |
| `Super + Ctrl + H` | Hardwaremenu |
| `Super + Ctrl + E` | Emoji-kiezer |
| `Super + Ctrl + .` | Media transcoderen |
| `Super + Shift + Ctrl + A` | Je standaardagent starten |
| `Power` key | Systeemmenu |
| `Super + Shift + Copilot` key | Omarchy-menu |

## Aanpassingen

| Sneltoets                  | Functie              |
| ----------------------- | --------------------- |
| `Shift + Brightness Up` | Maximale schermhelderheid |
| `Shift + Brightness Down` | Minimale schermhelderheid |
| `Alt + Brightness Up/Down` | Nauwkeurige helderheidswijzigingen van 1% |
| `Alt + Volume Up/Down` | Nauwkeurige volumewijzigingen van 1% |
| `Keyboard Brightness Up/Down` | Toetsenbordachtergrondverlichting feller/dimmer |
| `Keyboard Backlight` | Niveaus van toetsenbordachtergrondverlichting doorlopen |
| `Ctrl + Brightness Up/Down` | Toetsenbordachtergrondverlichting feller/dimmer, op toetsenborden zonder eigen toetsen |
| `Mic Mute` | Microfoon dempen |
| `Shift + Mute` | Audio-uitvoer wisselen |
| `Touchpad Toggle` | Touchpad in- of uitschakelen |
| `Display` key | Werkruimtelay-out doorlopen |
| `Alt + Play` | Volgend nummer |
| `Alt + Shift + Play` | Vorig nummer |

## Apps starten

| Sneltoets                  | Functie              |
| ----------------------- | --------------------- |
| `Super + Return`           | Terminal    |
| `Super + Alt + Return` | Tmux-terminal |
| `Super + Ctrl + Return` | Herdr (agentmanager) |
| `Super + Shift + Return` or `Super + Shift + B`  | Browser    |
| `Super + Shift + Alt + B`           | Browser (privé/incognito)    |
| `Super + Shift + F`           | Bestandsbeheerder    |
| `Super + Shift + Alt + F`           | Bestandsbeheerder in cwd van terminal    |
| `Super + Shift + M`           | Muziek (Spotify)    |
| `Super + Shift + Alt + M`           | Muziek (cliamp)    |
| `Super + Shift + /`           | Wachtwoordmanager (1password)    |
| `Super + Shift + Q` or `Calculator` key  | Rekenmachine (Omacalc)    |
| `Super + Shift + D`           | Docker (lazydocker, zodra geïnstalleerd)    |
| `Super + Shift + T`           | Activiteit (btop)    |
| `Super + Shift + N`           | Editor (Plain, of je gekozen standaard)  |
| `Super + Shift + C`           | Agenda ([HEY](https://hey.com/))  |
| `Super + Shift + E`           | E-mail ([HEY](https://hey.com/))  |
| `Super + Shift + Alt + E`           | Nieuwe e-mail ([HEY](https://hey.com/))  |
| `Super + Shift + A`           | AI (ChatGPT)  |
| `Super + Shift + Alt + A`           | AI (Grok)  |
| `Super + Shift + G`           | Berichtenapp (Signal)  |
| `Super + Shift + P`           | Google Photos  |
| `Super + Shift + S`           | Google Maps  |
| `Super + Shift + Alt + G`           | Berichtenapp (WhatsApp)  |
| `Super + Shift + Ctrl + G`           | Berichtenapp (Google)  |
| `Super + Shift + O`           | Obsidian  |
| `Super + Shift + W`           | Schrijven (Omawrite)  |
| `Super + Shift + X`           | X |
| `Super + Shift + Alt + X`           | X (nieuw bericht) |
| `Super + Shift + Y`           | YouTube |

Wijzig of voeg sneltoetsen toe onder _Setup > Keyboard > Keybindings_.

Op de China-editie gaan de sneltoetsen voor diensten die op het Chinese vasteland niet werken naar hun lokale tegenhangers: `Super + Shift + A` opent DeepSeek, `Super + Shift + Alt + A` Qwen, `Super + Shift + Y` Bilibili, `Super + Shift + S` Amap en `Super + Shift + X` Weibo. De sneltoetsen voor Spotify, Signal, HEY, WhatsApp, Google Messages en Google Photos blijven daar ongebonden.

## Universeel klembord

| Sneltoets                  | Functie              |
| ----------------------- | --------------------- |
| `Super + A`           | Alles selecteren in apps die `Ctrl + A` ondersteunen    |
| `Super + C`           | Kopiëren    |
| `Super + X`           | Knippen (niet in terminal)    |
| `Super + V`           | Plakken    |
| `Super + Ctrl + V`           | Klembordmanager    |

Deze werken overal, ook in de terminal. Zie [klembord](11-unified-clipboard-history.md).

## Vastleggen

| Sneltoets              | Functie                       |
| ------------------- | ------------------------------ |
| `Print Screen`            | Schermafbeelding                      |
| `Super + Ctrl + Alt + C`            | Schermafbeelding (zelfde opname, voor toetsenborden zonder Print Screen-toets) |
| `Super + Ctrl + C` | Vastlegmenu |
| `Alt + Print Screen`            | Schermopname                     |
| `Super + Shift + Ctrl + Alt + C` | Schermopname zonder audio, menu overslaan (opnieuw indrukken om te stoppen) |
| `Super + Print Screen` | Kleurkiezer |
| `Super + Ctrl + Print Screen` | Tekstextractie naar klembord |
| `Super + Alt + [` | Webcam-overlay kleiner maken tijdens opname |
| `Super + Alt + ]` | Webcam-overlay groter maken tijdens opname |
| `Alt + Shift + L` | Huidige URL kopiëren uit webapp of browser |
| `Alt + Shift + D` | Video op huidige pagina downloaden naar `~/Videos` |
| `Alt + Space` | Dicteren starten/stoppen (vereist _Setup > Defaults > Dictation_) |
| `Right Alt` | Ingedrukt houden om te dicteren (vereist _Setup > Defaults > Dictation_) |

Bij schermopnames vraagt de sneltoets eerst welke audio je wilt en start dan de opname. Druk hem opnieuw in om te stoppen. Zie [schermafbeeldingen en opname](14-screenshots-recording.md) voor de details.

Alle vastlegopties zijn ook beschikbaar onder _Trigger > Capture_ in het Omarchy-menu (`Super + Space`).

## Meldingen

| Sneltoets                  | Functie              |
| ----------------------- | --------------------- |
| `Super + ,` | Actie uitvoeren op laatste melding: open hem of druk op zijn enige knop, kies uit zijn opties, of negeer hem als hij er geen heeft  |
| `Super + Shift + ,` | Alle meldingen negeren |
| `Super + Ctrl + ,` | Meldingen bedienen met het toetsenbord  |
| `Super + Alt + ,` | Laatste melding negeren  |
| `Super + Shift + Alt + ,` | Meldingsgeschiedenis openen  |
| `Super + Ctrl + Alt + ,` | Meldingen dempen in- of uitschakelen  |

## Stijl

| Sneltoets                  | Functie              |
| ----------------------- | --------------------- |
| `Super + Ctrl + T` | Nieuw thema kiezen (ook `Super + Ctrl + Shift + Space`) |
| `Super + Ctrl + W` | Achtergrond van thema kiezen (ook `Super + Ctrl + Space`) |
| `Super + Backspace` | Transparantie op een venster in- of uitschakelen |
| `Super + Ctrl + Backspace` | Vierkante verhouding voor één venster in- of uitschakelen |

Voeg je eigen achtergrondafbeeldingen toe met _Install > Style > Background_ in het Omarchy-menu.

Alle stijlopties zijn ook beschikbaar onder _Appearance_ in het Omarchy-menu (`Super + Space`).

## Schakelaars

| Sneltoets                  | Functie              |
| ----------------------- | --------------------- |
| `Super + Ctrl + I` | Vergrendelen bij inactiviteit in- or uitschakelen |
| `Super + Ctrl + Delete` | Laptopscherm in- of uitschakelen |
| `Super + Ctrl + Alt + Delete` | Laptopscherm spiegelen in- of uitschakelen |
| `Super + Shift + Space` | Bovenbalk in- of uitschakelen  |
| `Shift + Play` | Wisselen naar volgende mediabron |
| `Super + Shift + Backspace` | Vensterafstanden in- of uitschakelen |
| `Super + Ctrl + Alt + F` | Volledig scherm bureaublad in- of uitschakelen (bovenbalk + vensterafstanden) |

## Herinneringen

| Sneltoets                  | Functie              |
| ----------------------- | --------------------- |
| `Super + Ctrl + R` | Herinnering instellen  |
| `Super + Ctrl + Alt + R` | Alle herinneringen bekijken  |
| `Super + Ctrl + Shift + R` | Alle herinneringen wissen  |

## Info

| Sneltoets                  | Functie              |
| ----------------------- | --------------------- |
| `Super + Ctrl + Alt + T` | Tijd tonen als melding  |
| `Super + Ctrl + Alt + B` | Batterij tonen als melding  |
| `Super + Ctrl + Alt + W` | Weer tonen als melding in- of uitschakelen  |

## Tmux

De meeste Tmux-sneltoetsen beginnen met de prefix-toets: druk hem in, laat los en druk dan op de volgende toets. De prefix is `Ctrl + Space` (`Ctrl + B` werkt ook). Je kunt deze sneltoetsen wijzigen in `~/.config/tmux/tmux.conf`. Zie [terminal](25-terminal.md#tmux) voor wat Tmux is.

### Panelen

| Sneltoets                  | Functie              |
| ----------------------- | --------------------- |
| `Prefix + v` | Paneel naast splitsen (verticaal) |
| `Prefix + h` | Paneel onder splitsen (horizontaal) |
| `Prefix + x` | Paneel beëindigen |
| `Prefix + z` | Paneelzoom in- of uitschakelen (volledig scherm) |
| `Alt + Return` | Paneel onder splitsen (geen prefix) |
| `Alt + Shift + Return` | Paneel naast splitsen (geen prefix) |
| `Alt + Escape` | Paneel beëindigen (geen prefix) |
| `Ctrl + Alt + Arrows` | Navigeren tussen panelen |
| `Ctrl + Alt + Shift + Arrows` | Paneelgrootte aanpassen |

### Vensters

| Sneltoets                  | Functie              |
| ----------------------- | --------------------- |
| `Prefix + c` | Nieuw venster |
| `Prefix + k` | Venster beëindigen |
| `Prefix + r` | Venster hernoemen |
| `Alt + 1-9` | Naar specifiek venster gaan |
| `Alt + Arrow Left/Right` | Navigeren tussen vensters |
| `Alt + Shift + Arrow Left/Right` | Venster naar links/rechts verplaatsen |

### Sessies

| Sneltoets                  | Functie              |
| ----------------------- | --------------------- |
| `Prefix + C` | Nieuwe sessie |
| `Prefix + K` | Sessie beëindigen |
| `Prefix + R` | Sessie hernoemen |
| `Prefix + N` | Volgende sessie |
| `Prefix + P` | Vorige sessie |
| `Alt + Arrow Up/Down` | Navigeren tussen sessies |
| `Prefix + s` | Sessies weergeven |
| `Prefix + d` | Loskoppelen van sessie |

### Kopieermodus (vi-stijl)

| Sneltoets                  | Functie              |
| ----------------------- | --------------------- |
| `Prefix + [` | Kopieermodus openen |
| `v` | Selectie starten (in kopieermodus) |
| `y` | Selectie kopiëren (in kopieermodus) |

### Algemeen

| Sneltoets                  | Functie              |
| ----------------------- | --------------------- |
| `Prefix + q` | Configuratie herladen |
| `Prefix + ?` | Tmux-sneltoetsen tonen |
| `Prefix + :` | Opdrachtprompt |

### Tmux-lay-outfuncties

Deze functies moet je in een Tmux-sessie uitvoeren. Zie [Tmux-lay-outfuncties](25-terminal.md#tmux-layout-functions) voor hoe elk eruitziet.

| Opdracht | Functie |
| ------- | -------- |
| `tdl <ai> [<second_ai>]` | Dev-lay-out maken met editor, AI en terminal |
| `tdlm <ai> [<second_ai>]` | Dev-lay-out per submap maken |
| `tds` | Dev-vierkant maken met editor, diff-watcher, terminal en opencode |
| `tsl <count> <command>` | Swarm-lay-out met meerdere panelen maken |

## Ghostty Terminal

Ghostty is een van de [terminals](25-terminal.md) die je kunt installeren via _Install > Terminal_ in het Omarchy-menu.

| Sneltoets                  | Functie              |
| ----------------------- | --------------------- |
| `Ctrl + Shift + E` | Nieuwe splitsing onder |
| `Ctrl + Shift + O` | Nieuwe splitsing naast |
| `Ctrl + Alt + Arrows` | Navigeren tussen splitsingen |
| `Super + Ctrl + Shift + Arrows` | Grootte splitsing met 10 regels aanpassen |
| `Super + Ctrl + Shift + Alt + Arrows` | Grootte splitsing met 100 regels aanpassen |
| `Ctrl + Shift + T` | Nieuw tabblad  |
| `Ctrl + Shift + Arrows` | Navigeren tussen tabbladen |
| `Alt + Numbers` | Naar specifiek tabblad gaan |
| `Shift + Pg Up/Down` | Door geschiedenis scrollen |
| `Ctrl + Left mouse` | Link openen in browser |

## Bestandsbeheerder

| Sneltoets              | Functie                       |
| ------------------- | ------------------------------ |
| `Ctrl + L`            | Naar pad gaan                     |
| `Space`               | Bestand voorvertonen (pijlen navigeren) |
| `Alt + Up`       | Omhoog naar bovenliggende map        |

## Neovim (w/ lazyvim)

### Navigatie

| Sneltoets                   | Functie                        |
| ------------------------ | ------------------------------- |
| `Space`                    | Opdrachtopties tonen            |
| `Space Space`              | Bestand openen via fuzzy zoeken      |
| `Space E`                  | Zijbalk in- of uitschakelen                  |
| `Space G G`                | git-bediening tonen               |
| `Space S G`                | Bestandsinhoud zoeken             |
| `Ctrl + W W`               | Springen tussen zijbalk en editor |
| `Ctrl + Left/right arrow`  | Grootte van zijbalk aanpassen          |
| `Shift + H`                      | Naar linker bestandstabblad gaan             |
| `Shift + L`                      | Naar rechter bestandstabblad gaan            |
| `Space B D`                | Bestandstabblad sluiten                  |

### In de zijbalk

| Sneltoets                   | Functie                        |
| ------------------------ | ------------------------------- |
| `A`                        | Nieuw bestand toevoegen in bovenliggende map      |
| `Shift + A`                | Nieuwe submap toevoegen in bovenliggende map    |
| `D`                        | Gemarkeerd bestand/map verwijderen     |
| `M`                        | Gemarkeerd bestand/map verplaatsen       |
| `R`                        | Gemarkeerd bestand/map hernoemen     |
| `?`                        | Hulp voor alle opdrachten tonen      |

[Bekijk alle Neovim-sneltoetsen die LazyVim configureert](https://www.lazyvim.org/keymaps).

## Snelle emoji's

Je kunt `Super + Ctrl + E` gebruiken om een complete emoji-kiezer te tonen die je keuze direct typt in de app waarin je zit, of je kunt deze snelle toegangsopties gebruiken. Druk op `Shift + CapsLock`, laat los en typ dan de twee toetsen die volgen.

| Sneltoets       | EM | Aanwijzing       |
| ------------ | -- | ---------- |
| `Shift + CapsLock M S` | 😄 | glimlach      |
| `Shift + CapsLock M C` | 😂 | huilen        |
| `Shift + CapsLock M L` | 😍 | liefde       |
| `Shift + CapsLock M V` | ✌️ | overwinning    |
| `Shift + CapsLock M H` | ❤️ | hart      |
| `Shift + CapsLock M Y` | 👍 | ja        |
| `Shift + CapsLock M N` | 👎 | nee         |
| `Shift + CapsLock M F` | 🖕 | fuck       |
| `Shift + CapsLock M W` | 🤞 | wens       |
| `Shift + CapsLock M R` | 🤘 | rock       |
| `Shift + CapsLock M K` | 😘 | kus       |
| `Shift + CapsLock M E` | 🙄 | oogrol    |
| `Shift + CapsLock M I` | 😉 | knipoog       |
| `Shift + CapsLock M P` | 🙏 | bidden |
| `Shift + CapsLock M D` | 🤤 | kwijlen      |
| `Shift + CapsLock M M` | 💰 | geld      |
| `Shift + CapsLock M X` | 🎉 | xellebrate |
| `Shift + CapsLock M 1` | 💯 | 100%       |
| `Shift + CapsLock M T` | 🥂 | toast      |
| `Shift + CapsLock M O` |👌 | ok |
| `Shift + CapsLock M G` |👋 | groet |
| `Shift + CapsLock M A` |💪 | arm |
| `Shift + CapsLock M B` |🤯 | blazen |

## Snelle aanvullingen

| Sneltoets       | Aanvulling       |
| ------------ |  ---------- |
| `Shift + CapsLock Space Space` | — (mdash)   |
| `Shift + CapsLock Space N` | Je naam (zoals ingevoerd bij installatie)  |
| `Shift + CapsLock Space E` | Je e-mail (zoals ingevoerd bij installatie)  |

Je kunt er meer van jezelf toevoegen door `~/.XCompose` te bewerken en daarna `omarchy restart xcompose` in de terminal uit te voeren, zodat de wijzigingen worden opgepikt.
