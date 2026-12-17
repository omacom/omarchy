# Sneltoetsen

Dit is het overzicht van elke sneltoets die Omarchy instelt. Je hoeft het niet uit je hoofd te leren: `Super + K` toont alle belangrijke sneltoetsen op het scherm (`Super + Alt + K` voor de Tmux-sneltoetsen en `Super + Ctrl + K` voor de Herdr-sneltoetsen). Als je net begint, lees dan eerst [vensters en werkruimten](08-navigation.md).

Super is de Windows-toets op een pc-toetsenbord en Command op een Mac-toetsenbord.

## Hoe sneltoetsen zijn ingedeeld

Elke sneltoets ligt op een vlak, bepaald door de modificatietoetsen, en elk vlak heeft één taak. Daardoor blijven de sneltoetsen duidelijk van elkaar gescheiden, en kun je meestal raden waar iets zit.

| Vlak | Wat daar zit | Voorbeelden |
| --- | --- | --- |
| `Super + key` | Het systeem: vensters, werkruimten, indelingen en kernmenu's | `Super + Space` Omarchy-menu, `Super + W` venster sluiten, `Super + F` volledig scherm |
| `Super + Shift + key` | Apps | `Super + Shift + B` browser, `Super + Shift + E` e-mail, `Super + Shift + N` editor |
| `Super + Ctrl + key` | Panelen en systeemmenu's | `Super + Ctrl + A` audio, `Super + Ctrl + N` netwerk, `Super + Ctrl + C` vastlegmenu |
| `Super + Ctrl + Alt + key` | Snelle acties en mededelingen | `Super + Ctrl + Alt + T` tijd tonen, `Super + Ctrl + Alt + B` batterij, `Super + Ctrl + Alt + C` schermafbeelding |

`Alt` toevoegen aan een sneltoets geeft je een variant van hetzelfde, nooit iets dat er niets mee te maken heeft:

- `Super + Shift + B` opent de browser; `Super + Shift + Alt + B` opent een privévenster
- `Super + Shift + E` opent e-mail; `Super + Shift + Alt + E` begint een nieuwe e-mail
- `Super + F` gaat naar volledig scherm; `Super + Alt + F` gaat naar volledige breedte
- `Super + Ctrl + C` opent het vastlegmenu; `Super + Ctrl + Alt + C` slaat het menu over en maakt een schermafbeelding

Bij het toevoegen van een sneltoets:

1. Kies het vlak op basis van wat de sneltoets doet, kies dan de toets.
2. Verplaats geen bestaande sneltoets om ruimte te maken. Zoek een vrije toets op het juiste vlak.
3. Gebruik `Alt` alleen voor een variant van de sneltoets zonder `Alt`.

Een paar sneltoetsen breken deze regels omdat ze handig zijn. `Shift` met een pijl of `Tab` verplaatst of keert om in plaats van een app te openen, en `Print`, de mediatoetsen, `Alt + Tab` en `Ctrl + Alt + Del` werken zoals ze overal elders werken. Het zijn uitzonderingen, geen patronen om te kopiëren.

Als een standaardinstelling je niet bevalt (stel dat je `Super + Shift + S` wilt voor schermafbeeldingen, zoals op Windows), koppel die dan opnieuw onder _Setup > Keyboard > Keybindings_ in het Omarchy-menu.

## Navigeren

Zie [vensters en werkruimten](08-navigation.md) voor een rondleiding door deze sneltoetsen.

### Menu's en hulp

| Sneltoets | Functie |
| --- | --- |
| `Super + Space` | Omarchy-menu (apps en al het andere) |
| `Super + Alt + Space` | Apps-raster |
| `Super + D` | Dialoog met agent starten of stoppen (zeg "stop" om te beëindigen) |
| `Super + Escape` | Systeemmenu (slaapstand, herstarten, enz.) |
| `Super + Ctrl + L` | Computer vergrendelen |
| `Super + K` | Alle sneltoetsen tonen |
| `Super + Alt + K` | Tmux-sneltoetsen tonen |
| `Super + Ctrl + K` | Herdr-sneltoetsen tonen |
| `Super + I` | Invoertaal wisselen (met meer dan één indeling of invoermethode) |
| `Super + Shift + I` | Invoertaal terugwisselen |

### Vensters en focus

| Sneltoets | Functie |
| --- | --- |
| `Super + W` or `Super + Q` | Venster sluiten |
| `Ctrl + Alt + Del` | Alle vensters sluiten |
| `Super + M` | Venster minimaliseren naar het dock |
| `Super + T` | Venster wisselen tussen betegeld en zwevend |
| `Super + J` | Vensterpositie wisselen (horizontaal/verticaal) |
| `Super + O` | Venster laten uitspringen naar sticky'n'floating in- of uitschakelen |
| `Super + F` | Naar volledig scherm gaan |
| `Super + Alt + F` | Naar volledige breedte gaan |
| `Super + Ctrl + F` | Naar volledig scherm binnen het venster gaan |
| `Super + Arrow` | Focus verplaatsen naar het venster in de richting van de pijl, aan de rand van het scherm door naar de monitor aan die kant |
| `Super + Shift + Arrow` | Venster wisselen met een ander in de richting van de pijl, inclusief een venster op de monitor aan die kant |
| `Super + Left Mouse` | Venster rond slepen |
| `Super + Right Mouse` | Venstergrootte aanpassen |
| `Alt + Tab` | Vooruit bladeren door vensters op de actieve werkruimte |
| `Alt + Shift + Tab` | Achteruit bladeren door vensters op de actieve werkruimte |

### Indelingen

| Sneltoets | Functie |
| --- | --- |
| `Super + L` | Bladeren door de indelingen dwindle, floating en scrolling |
| `Super + Alt + L` | In omgekeerde volgorde bladeren door de indelingen |

### Werkruimten

| Sneltoets | Functie |
| --- | --- |
| `Super + 1…9/0` | Naar een specifieke werkruimte springen (0 is 10) op de monitor met de focus |
| `Super + Tab` | Naar de volgende werkruimte springen op de monitor met de focus |
| `Super + Shift + Tab` | Naar de vorige werkruimte springen op de monitor met de focus |
| `Super + Ctrl + Tab` | Naar de vroegere werkruimte springen op de monitor met de focus |
| `Super + Shift + 1…9/0` | Venster verplaatsen naar een werkruimte op de monitor met de focus |
| `Super + Shift + Alt + 1…9/0` | Venster verplaatsen naar een werkruimte op de monitor met de focus zonder te volgen |
| `Super + Scroll Wheel` | Scrollen door werkruimten op de monitor met de focus |
| `Super + S` | Volledige scratchpad in- of uitschakelen |
| `Super + Alt + S` | Venster verplaatsen naar de volledige scratchpad |
| `Super + U` | De agentwerkruimte tonen of verbergen, waar agents uit je weg werken |
| `Super + the key above Tab` (grave on US layouts) | Quake-console in- of uitschakelen |
| `Super + Shift + the key above Tab` (grave on US layouts) | Venster verplaatsen naar de Quake-console |

Op een touchpad wisselen veegbewegingen met drie en vier vingers van werkruimte, verplaatsen ze vensters en openen ze het menu en de Quake-console; zie [toetsenbord, muis en trackpad](35-keyboard-mouse-trackpad.md) voor de gebaren.

### Monitoren en zoom

| Sneltoets | Functie |
| --- | --- |
| `Super + Shift + Ctrl + Arrows` | Venster verplaatsen naar de monitor in die richting |
| `Super + Shift + Alt + Arrows` | Werkruimte verplaatsen naar de monitor in die richting |
| `Ctrl + Alt + Tab`| Focus vooruit bladeren door monitoren |
| `Ctrl + Alt + Shift + Tab`| Focus achteruit bladeren door monitoren |
| `Super + /` | Vooruit stappen door de opties voor monitorschaling |
| `Super + Alt + /` | Achteruit stappen door de opties voor monitorschaling |
| `Super + Ctrl + Z` | Inzoomen op het scherm (herhalen voor meer zoom) |
| `Super + Ctrl + Alt + Z` | Volledig uitzoomen van het scherm |

### Venstergrootte aanpassen

| Sneltoets | Functie |
| --- | --- |
| `Super + Minus` | Venster naar links uitbreiden |
| `Super + Equal` | Venster naar links verkleinen |
| `Super + Shift + Minus` | Venster naar boven verkleinen |
| `Super + Shift + Equal` | Venster naar beneden uitbreiden |
| `Super + Alt + Minus/Equal` | Dezelfde grootteaanpassing in kleinere stappen |
| `Super + Ctrl + Minus/Equal` | Dezelfde grootteaanpassing in grotere stappen |
| `Super + Alt + Home` | Vensterbreedte opslaan |
| `Super + Home` | Opgeslagen vensterbreedte herstellen |

Voor het aanpassen van de grootte gebruik je de twee toetsen rechts van 0, wat je toetsenbord er ook op drukt: `-` en `=` op Amerikaanse toetsenborden, `+` en `´` op Deense en Zweedse, `+` en `\` op Noorse, `ß` en `´` op Duitse, `'` en `¡` op Spaanse, en `-` en `^` op Japanse (JIS). `Super + K` geeft ze weer zoals je toetsenbord ze drukt. Op JIS is `Super + ^` gelijk aan `Super + Equal`, terwijl `Super + Shift + -` (wat `=` typt) gelijk is aan `Super + Shift + Minus`. Monitorschaling en de wachtwoordbeheerder gebruiken `/`; op indelingen die `/` alleen met Shift typen, zoals de meeste Europese doen, gebruiken ze in plaats daarvan de toets links van de rechter Shift (`-` op Deense en Duitse).

### Venstergroepen

| Sneltoets | Functie |
| --- | --- |
| `Super + G` | Venstergroepering in- of uitschakelen |
| `Super + Alt + G` | Venster uit de groepering verplaatsen |
| `Super + Alt + Tab` | Bladeren tussen vensters in de groepering |
| `Super + Alt + Shift + Tab` | Achteruit bladeren tussen vensters in de groepering |
| `Super + Alt + Scroll Wheel` | Bladeren tussen vensters in de groepering |
| `Super + Alt + 1/2/3/4/5` | Naar een specifiek venster in de groepering springen |
| `Super + Alt + Arrow` | Venster in de groepering verplaatsen in de richting van de pijl, inclusief een venster op de monitor aan die kant |
| `Super + Ctrl + Left/Right` | Bewegen tussen vensters binnen een tegelgroep |

## Systeembesturing

| Sneltoets                  | Functie              |
| ----------------------- | --------------------- |
| `Super + Ctrl + A`           | Audiopaneel    |
| `Super + Ctrl + B`           | Bluetooth-paneel    |
| `Super + Ctrl + N`           | Wi-Fi/netwerkpaneel    |
| `Super + Ctrl + D`           | Beeldschermpaneel    |
| `Super + Ctrl + P`           | Energiepaneel    |
| `Super + Ctrl + X`           | Agentspaneel    |
| `Super + Ctrl + Alt + D`           | Kalenderpaneel    |
| `Super + Ctrl + Alt + E`           | Wereldklokpaneel    |
| `Super + Ctrl + 1-9`           | Balkpaneel op positie in- of uitschakelen    |
| `Super + Ctrl + S` | Deelmenu (via LocalSend) |
| `Super + Ctrl + C` | Vastlegmenu (schermafbeelding, opname, kleurkiezer) |
| `Super + Ctrl + O` | Schakelmenu |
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
| `Alt + Brightness Up/Down` | Nauwkeurige helderheidsveranderingen van 1% |
| `Alt + Volume Up/Down` | Nauwkeurige volumeveranderingen van 1% |
| `Keyboard Brightness Up/Down` | Toetsenbordverlichting helderder/donkerder |
| `Keyboard Backlight` | Bladeren door de niveaus van de toetsenbordverlichting |
| `Ctrl + Brightness Up/Down` | Toetsenbordverlichting helderder/donkerder, op toetsenborden zonder eigen toetsen daarvoor |
| `Mic Mute` | De microfoon dempen |
| `Shift + Mute` | Audio-uitvoer wisselen |
| `Touchpad Toggle` | Het touchpad in- of uitschakelen |
| `Display` key | De werkruimte-indeling doorlopen |
| `Alt + Play` | Volgend nummer |
| `Alt + Shift + Play` | Vorig nummer |

## Apps starten

| Sneltoets                  | Functie              |
| ----------------------- | --------------------- |
| `Super + Return`           | Terminal    |
| `Super + Alt + Return` | Tmux-terminal |
| `Super + Ctrl + Return` | Herdr (agentbeheerder) |
| `Super + Shift + Return` or `Super + Shift + B`  | Browser    |
| `Super + Shift + Alt + B`           | Browser (privé/incognito)    |
| `Super + Shift + F`           | Bestandsbeheerder    |
| `Super + Shift + Alt + F`           | Bestandsbeheerder in de cwd van de terminal    |
| `Super + Shift + M`           | Muziek (Spotify)    |
| `Super + Shift + Alt + M`           | Muziek (cliamp)    |
| `Super + Shift + /`           | Wachtwoordbeheerder (1password)    |
| `Super + Shift + Q` or `Calculator` key  | Rekenmachine (Omacalc)    |
| `Super + Shift + D`           | Docker (lazydocker, na installatie)    |
| `Super + Shift + T`           | Activiteit (btop)    |
| `Super + Shift + N`           | Editor (Plain, of je gekozen standaard)  |
| `Super + Shift + C`           | Kalender ([HEY](https://hey.com/))  |
| `Super + Shift + E`           | E-mail ([HEY](https://hey.com/))  |
| `Super + Shift + Alt + E`           | Nieuwe e-mail ([HEY](https://hey.com/))  |
| `Super + Shift + A`           | AI (ChatGPT)  |
| `Super + Shift + Alt + A`           | AI (Grok)  |
| `Super + Shift + G`           | Messenger (Signal)  |
| `Super + Shift + P`           | Google Photos  |
| `Super + Shift + S`           | Google Maps  |
| `Super + Shift + Alt + G`           | Messenger (WhatsApp)  |
| `Super + Shift + Ctrl + G`           | Messenger (Google)  |
| `Super + Shift + O`           | Obsidian  |
| `Super + Shift + W`           | Schrijven (Omawrite)  |
| `Super + Shift + X`           | X |
| `Super + Shift + Alt + X`           | X (nieuw bericht) |
| `Super + Shift + Y`           | YouTube |

Wijzig of voeg sneltoetsen toe onder _Setup > Keyboard > Keybindings_.

In de China-editie gaan de sneltoetsen voor diensten die op het Chinese vasteland niet werken naar hun lokale tegenhangers: `Super + Shift + A` opent DeepSeek, `Super + Shift + Alt + A` Qwen, `Super + Shift + Y` Bilibili, `Super + Shift + S` Amap en `Super + Shift + X` Weibo. De sneltoetsen voor Spotify, Signal, HEY, WhatsApp, Google Messages en Google Photos blijven daar ongebonden.

## Universeel klembord

| Sneltoets                  | Functie              |
| ----------------------- | --------------------- |
| `Super + A`           | Alles selecteren in apps die `Ctrl + A` ondersteunen    |
| `Super + C`           | Kopiëren    |
| `Super + X`           | Knippen (niet in de terminal)    |
| `Super + V`           | Plakken    |
| `Super + Ctrl + V`           | Klembordbeheerder    |

Deze werken overal, ook in de terminal. Zie [klembord](11-unified-clipboard-history.md).

## Vastleggen

| Sneltoets              | Functie                       |
| ------------------- | ------------------------------ |
| `Print Screen`            | Schermafbeelding                      |
| `Super + Ctrl + Alt + C`            | Schermafbeelding (dezelfde opname, voor toetsenborden zonder Print Screen-toets) |
| `Super + Ctrl + C` | Vastlegmenu |
| `Alt + Print Screen`            | Schermopname                     |
| `Super + Shift + Ctrl + Alt + C` | Schermopname zonder audio, met overslaan van het menu (druk nogmaals om te stoppen) |
| `Super + Print Screen` | Kleurkiezer |
| `Super + Ctrl + Print Screen` | Tekstextractie naar het klembord |
| `Super + Alt + [` | Webcam-overlay kleiner maken tijdens het opnemen |
| `Super + Alt + ]` | Webcam-overlay groter maken tijdens het opnemen |
| `Alt + Shift + L` | Huidige URL kopiëren uit webapp of browser |
| `Alt + Shift + D` | De video op de huidige pagina downloaden naar `~/Videos` |
| `Alt + Space` | Dicteren starten/stoppen (vereist _Setup > Defaults > Dictation_) |
| `Right Alt` | Ingedrukt houden om te dicteren (vereist _Setup > Defaults > Dictation_) |

Bij schermopnamen vraagt de sneltoets eerst welke audio je wilt, en start dan de opname. Druk er nogmaals op om te stoppen. Zie [schermafbeeldingen en opname](14-screenshots-recording.md) voor de details.

Alle vastlegopties zijn ook toegankelijk onder _Trigger > Capture_ in het Omarchy-menu (`Super + Space`).

## Meldingen

| Sneltoets                  | Functie              |
| ----------------------- | --------------------- |
| `Super + ,` | Handelen op de nieuwste melding: deze openen of op de enige knop drukken, kiezen uit de opties, of deze verwerpen als ze er geen heeft  |
| `Super + Shift + ,` | Alle meldingen verwerpen |
| `Super + Ctrl + ,` | Meldingen bedienen met het toetsenbord  |
| `Super + Alt + ,` | Nieuwste melding verwerpen  |
| `Super + Shift + Alt + ,` | Meldingsgeschiedenis openen  |
| `Super + Ctrl + Alt + ,` | Meldingen dempen in- of uitschakelen  |

## Stijl

| Sneltoets                  | Functie              |
| ----------------------- | --------------------- |
| `Super + Ctrl + T` | Een nieuw thema kiezen (ook `Super + Ctrl + Shift + Space`) |
| `Super + Ctrl + W` | Thema-achtergrond kiezen (ook `Super + Ctrl + Space`) |
| `Super + Backspace` | Transparantie op een venster in- of uitschakelen |
| `Super + Ctrl + Backspace` | Vierkante verhouding voor één venster in- of uitschakelen |

Voeg je eigen achtergrondafbeeldingen toe met _Install > Style > Background_ in het Omarchy-menu.

Alle stijlopties zijn ook toegankelijk onder _Appearance_ in het Omarchy-menu (`Super + Space`).

## Schakelaars

| Sneltoets                  | Functie              |
| ----------------------- | --------------------- |
| `Super + Ctrl + I` | Vergrendelen bij inactiviteit in- of uitschakelen |
| `Super + Ctrl + Delete` | Laptopscherm in- of uitschakelen |
| `Super + Ctrl + Alt + Delete` | Laptopscherm spiegelen in- of uitschakelen |
| `Super + Shift + Space` | De bovenbalk in- of uitschakelen  |
| `Shift + Play` | Naar de volgende mediabron wisselen |
| `Super + Shift + Backspace` | Vensterruimten in- of uitschakelen |
| `Super + Ctrl + Alt + F` | Volledig scherm voor het bureaublad in- of uitschakelen (bovenbalk + vensterruimten) |

## Herinneringen

| Sneltoets                  | Functie              |
| ----------------------- | --------------------- |
| `Super + Ctrl + R` | Een herinnering instellen  |
| `Super + Ctrl + Alt + R` | Alle herinneringen bekijken  |
| `Super + Ctrl + Shift + R` | Alle herinneringen wissen  |

## Kennisgevingen

| Sneltoets                  | Functie              |
| ----------------------- | --------------------- |
| `Super + Ctrl + Alt + T` | Tijd tonen als melding  |
| `Super + Ctrl + Alt + B` | Batterij tonen als melding  |
| `Super + Ctrl + Alt + W` | Weer als melding in- of uitschakelen  |

## Tmux

De meeste Tmux-sneltoetsen beginnen met de prefix-toets: druk erop, laat los en druk dan op de volgende toets. De prefix is `Ctrl + Space` (`Ctrl + B` werkt ook). Je kunt deze sneltoetsen wijzigen in `~/.config/tmux/tmux.conf`. Zie [terminal](25-terminal.md#tmux) voor wat Tmux is.

### Panelen

| Sneltoets                  | Functie              |
| ----------------------- | --------------------- |
| `Prefix + v` | Paneel ernaast splitsen (verticaal) |
| `Prefix + h` | Paneel eronder splitsen (horizontaal) |
| `Prefix + x` | Paneel doden |
| `Prefix + z` | Paneelzoom in- of uitschakelen (volledig scherm) |
| `Alt + Return` | Paneel eronder splitsen (geen prefix) |
| `Alt + Shift + Return` | Paneel ernaast splitsen (geen prefix) |
| `Alt + Escape` | Paneel doden (geen prefix) |
| `Ctrl + Alt + Arrows` | Bewegen tussen panelen |
| `Ctrl + Alt + Shift + Arrows` | Panelen vergroten of verkleinen |

### Vensters

| Sneltoets                  | Functie              |
| ----------------------- | --------------------- |
| `Prefix + c` | Nieuw venster |
| `Prefix + k` | Venster doden |
| `Prefix + r` | Venster hernoemen |
| `Alt + 1-9` | Naar een specifiek venster gaan |
| `Alt + Arrow Left/Right` | Bewegen tussen vensters |
| `Alt + Shift + Arrow Left/Right` | Venster naar links/rechts verplaatsen |

### Sessies

| Sneltoets                  | Functie              |
| ----------------------- | --------------------- |
| `Prefix + C` | Nieuwe sessie |
| `Prefix + K` | Sessie doden |
| `Prefix + R` | Sessie hernoemen |
| `Prefix + N` | Volgende sessie |
| `Prefix + P` | Vorige sessie |
| `Alt + Arrow Up/Down` | Bewegen tussen sessies |
| `Prefix + s` | Sessies weergeven |
| `Prefix + d` | Loskoppelen van de sessie |

### Kopieermodus (vi-stijl)

| Sneltoets                  | Functie              |
| ----------------------- | --------------------- |
| `Prefix + [` | Kopieermodus openen |
| `v` | Selectie beginnen (in kopieermodus) |
| `y` | Selectie kopiëren (in kopieermodus) |

### Algemeen

| Sneltoets                  | Functie              |
| ----------------------- | --------------------- |
| `Prefix + q` | Configuratie herladen |
| `Prefix + ?` | Tmux-sneltoetsen tonen |
| `Prefix + :` | Opdrachtprompt |

### Tmux-indelingsfuncties

Deze functies moeten worden uitgevoerd binnen een Tmux-sessie. Zie [Tmux-indelingsfuncties](25-terminal.md#tmux-layout-functions) voor hoe elk ervan eruitziet.

| Opdracht | Functie |
| ------- | -------- |
| `tdl <ai> [<second_ai>]` | Dev-indeling maken met editor, AI en terminal |
| `tdlm <ai> [<second_ai>]` | Dev-indeling per submap maken |
| `tds` | Dev-vierkant maken met editor, diff-watcher, terminal en opencode |
| `tsl <count> <command>` | Swarm-indeling met meerdere panelen maken |

## Ghostty-terminal

Ghostty is een van de [terminals](25-terminal.md) die je kunt installeren met _Install > Terminal_ in het Omarchy-menu.

| Sneltoets                  | Functie              |
| ----------------------- | --------------------- |
| `Ctrl + Shift + E` | Nieuwe splitsing eronder |
| `Ctrl + Shift + O` | Nieuwe splitsing ernaast |
| `Ctrl + Alt + Arrows` | Bewegen tussen splitsingen |
| `Super + Ctrl + Shift + Arrows` | Splitsing met 10 regels vergroten of verkleinen |
| `Super + Ctrl + Shift + Alt + Arrows` | Splitsing met 100 regels vergroten of verkleinen |
| `Ctrl + Shift + T` | Nieuw tabblad  |
| `Ctrl + Shift + Arrows` | Bewegen tussen tabbladen |
| `Alt + Numbers` | Naar een specifiek tabblad gaan |
| `Shift + Pg Up/Down` | Door de geschiedenis scrollen |
| `Ctrl + Left mouse` | Link openen in de browser |

## Bestandsbeheerder

| Sneltoets              | Functie                       |
| ------------------- | ------------------------------ |
| `Ctrl + L`            | Naar pad gaan                     |
| `Space`               | Bestand voorvertonen (pijlen navigeren) |
| `Alt + Up`       | Omhoog gaan naar de bovenliggende map        |

## Neovim (met lazyvim)

### Navigatie

| Sneltoets                   | Functie                        |
| ------------------------ | ------------------------------- |
| `Space`                    | Opdrachtopties tonen            |
| `Space Space`              | Bestand openen via fuzzy zoeken      |
| `Space E`                  | Zijbalk in- of uitschakelen                  |
| `Space G G`                | Git-bediening tonen               |
| `Space S G`                | Bestandsinhoud zoeken             |
| `Ctrl + W W`               | Springen tussen zijbalk en editor |
| `Ctrl + Left/right arrow`  | Grootte van de zijbalk wijzigen          |
| `Shift + H`                      | Naar het linker bestandstabblad gaan             |
| `Shift + L`                      | Naar het rechter bestandstabblad gaan            |
| `Space B D`                | Bestandstabblad sluiten                  |

### In de zijbalk

| Sneltoets                   | Functie                        |
| ------------------------ | ------------------------------- |
| `A`                        | Nieuw bestand toevoegen in de bovenliggende map      |
| `Shift + A`                | Nieuwe submap toevoegen in de bovenliggende map    |
| `D`                        | Gemarkeerd bestand/map verwijderen     |
| `M`                        | Gemarkeerd bestand/map verplaatsen       |
| `R`                        | Gemarkeerd bestand/map hernoemen     |
| `?`                        | Hulp tonen voor alle opdrachten      |

[Bekijk alle Neovim-sneltoetsen die LazyVim configureert](https://www.lazyvim.org/keymaps).

## Snelle emoji's

Je kunt `Super + Ctrl + E` gebruiken om een volledige emoji-kiezer te tonen die je keuze rechtstreeks typt in de app waarin je zit, of je kunt deze snelle toegangsopties gebruiken. Druk op `Shift + CapsLock`, laat los en typ dan de twee toetsen die volgen.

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
| `Shift + CapsLock M T` | 🥂 | proost      |
| `Shift + CapsLock M O` |👌 | ok |
| `Shift + CapsLock M G` |👋 | groet |
| `Shift + CapsLock M A` |💪 | arm |
| `Shift + CapsLock M B` |🤯 | blazen |

## Snelle aanvullingen

| Sneltoets       | Aanvulling       |
| ------------ |  ---------- |
| `Shift + CapsLock Space Space` | — (mdash)   |
| `Shift + CapsLock Space N` | Je naam (zoals ingevoerd tijdens de installatie)  |
| `Shift + CapsLock Space E` | Je e-mail (zoals ingevoerd tijdens de installatie)  |

Je kunt er meer van jezelf toevoegen door `~/.XCompose` te bewerken en daarna `omarchy restart xcompose` in de terminal uit te voeren om de wijzigingen te laten oppikken.
