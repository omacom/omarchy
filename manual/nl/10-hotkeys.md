# Sneltoetsen

Dit is de referentie voor elke sneltoets die Omarchy instelt. Je hoeft hem niet uit je hoofd te leren: `Super + K` toont alle belangrijke sneltoetsen op het scherm (`Super + Alt + K` voor die van Tmux en `Super + Ctrl + K` voor die van Herdr). Als je net begint, lees dan eerst [vensters & werkruimten](08-navigation.md).

Super is de Windows-toets op een pc-toetsenbord en Command op een Mac-toetsenbord.

## Hoe sneltoetsen zijn ingedeeld

Elke sneltoets zit op een vlak, bepaald door de modificatietoetsen ervan, en elk vlak heeft één taak. Daardoor blijven de sneltoetsen niet door elkaar lopen, en kun je meestal raden waar iets thuishoort.

| Vlak | Wat daar thuishoort | Voorbeelden |
| --- | --- | --- |
| `Super + key` | Het systeem: vensters, werkruimten, indelingen en kernmenu's | `Super + Space` Omarchy-menu, `Super + W` venster sluiten, `Super + F` volledig scherm |
| `Super + Shift + key` | Apps | `Super + Shift + B` browser, `Super + Shift + E` e-mail, `Super + Shift + N` editor |
| `Super + Ctrl + key` | Panelen en systeemmenu's | `Super + Ctrl + A` audio, `Super + Ctrl + N` netwerk, `Super + Ctrl + C` vastlegmenu |
| `Super + Ctrl + Alt + key` | Snelle acties en meldingen | `Super + Ctrl + Alt + T` tijd weergeven, `Super + Ctrl + Alt + B` batterij, `Super + Ctrl + Alt + C` schermafbeelding |

`Alt` toevoegen aan een sneltoets geeft je een variant van hetzelfde, nooit iets dat er niets mee te maken heeft:

- `Super + Shift + B` opent de browser; `Super + Shift + Alt + B` opent een privévenster
- `Super + Shift + E` opent e-mail; `Super + Shift + Alt + E` begint een nieuwe
- `Super + F` gaat naar volledig scherm; `Super + Alt + F` gaat naar volledige breedte
- `Super + Ctrl + C` opent het vastlegmenu; `Super + Ctrl + Alt + C` slaat het menu over en maakt een schermafbeelding

Wanneer je een sneltoets toevoegt:

1. Kies het vlak op basis van wat hij doet, en kies daarna de toets.
2. Verplaats geen bestaande sneltoets om ruimte te maken. Zoek een vrije toets op het juiste vlak.
3. Gebruik `Alt` alleen voor een variant van de sneltoets zonder `Alt`.

Een paar sneltoetsen breken deze regels omdat ze handig zijn. `Shift` met een pijl of `Tab` verplaatst of keert om in plaats van een app te openen, en `Print`, de mediatoetsen, `Alt + Tab` en `Ctrl + Alt + Del` werken zoals ze overal elders werken. Het zijn uitzonderingen, geen patronen om te kopiëren.

Als een standaardinstelling je niet bevalt (stel dat je `Super + Shift + S` wilt voor schermafbeeldingen, zoals op Windows), wijs hem dan opnieuw toe onder _Setup > Keyboard > Keybindings_ in het Omarchy-menu.

## Navigeren

Zie [vensters & werkruimten](08-navigation.md) voor een rondleiding door deze sneltoetsen.

### Menu's en hulp

| Sneltoets | Functie |
| --- | --- |
| `Super + Space` | Omarchy-menu (apps en al het andere) |
| `Super + Alt + Space` | Apps-raster |
| `Super + D` | Begin of stop met praten met Omi (zeg "stop" om te eindigen) |
| `Super + Escape` | Systeemmenu (slaapstand, herstarten, enz.) |
| `Super + Ctrl + L` | Computer vergrendelen |
| `Super + K` | Alle sneltoetsen weergeven |
| `Super + Alt + K` | tmux-sneltoetsen weergeven |
| `Super + Ctrl + K` | herdr-sneltoetsen weergeven |
| `Super + I` | Invoertaal wisselen (met meer dan één indeling of invoermethode) |
| `Super + Shift + I` | Invoertaal terugwisselen |

### Vensters en focus

| Sneltoets | Functie |
| --- | --- |
| `Super + W` or `Super + Q` | Venster sluiten |
| `Ctrl + Alt + Del` | Alle vensters sluiten |
| `Super + M` | Venster minimaliseren naar het dock |
| `Super + T` | Venster schakelen tussen tegelen/zweven |
| `Super + J` | Vensterpositie schakelen (horizontaal/verticaal) |
| `Super + O` | Pop-upvenster omzetten naar sticky'n'floating |
| `Super + F` | Naar volledig scherm |
| `Super + Alt + F` | Naar volledige breedte |
| `Super + Ctrl + F` | Naar volledig scherm binnen het venster |
| `Super + Arrow` | Verplaats de focus naar het venster in de richting van de pijl, en ga aan de rand van het scherm over naar de monitor aan die kant |
| `Super + Shift + Arrow` | Wissel het venster met een ander in de richting van de pijl, inclusief een op de monitor aan die kant |
| `Super + Left Mouse` | Venster verslepen |
| `Super + Right Mouse` | Venstergrootte aanpassen |
| `Alt + Tab` | Vooruit door de vensters op de actieve werkruimte bladeren |
| `Alt + Shift + Tab` | Achteruit door de vensters op de actieve werkruimte bladeren |

### Indelingen

| Sneltoets | Functie |
| --- | --- |
| `Super + L` | Door de indelingen dwindle, floating en scrolling bladeren |
| `Super + Alt + L` | In omgekeerde volgorde door de indelingen bladeren |

### Werkruimten

| Sneltoets | Functie |
| --- | --- |
| `Super + 1…9/0` | Spring naar een specifieke werkruimte (0 is 10) op de monitor met de focus |
| `Super + Tab` | Spring naar de volgende werkruimte op de monitor met de focus |
| `Super + Shift + Tab` | Spring naar de vorige werkruimte op de monitor met de focus |
| `Super + Ctrl + Tab` | Spring naar de voormalige werkruimte op de monitor met de focus |
| `Super + Shift + 1…9/0` | Verplaats het venster naar een werkruimte op de monitor met de focus |
| `Super + Shift + Alt + 1…9/0` | Verplaats het venster naar een werkruimte op de monitor met de focus, zonder mee te gaan |
| `Super + Scroll Wheel` | Scroll door de werkruimten op de monitor met de focus |
| `Super + S` | Volledige scratchpad aan-/uitzetten |
| `Super + Alt + S` | Verplaats het venster naar de volledige scratchpad |
| `Super + U` | Toon of verberg de agent-werkruimte, waar agents uit je weg werken |
| `Super + the key above Tab` (grave on US layouts) | Quake-console aan-/uitzetten |
| `Super + Shift + the key above Tab` (grave on US layouts) | Verplaats het venster naar de Quake-console |

Op een touchpad wisselen veegbewegingen met drie en vier vingers van werkruimte, verplaatsen ze vensters en openen ze het menu en de Quake-console; zie [toetsenbord, muis en trackpad](35-keyboard-mouse-trackpad.md) voor de gebaren.

### Monitors en zoom

| Sneltoets | Functie |
| --- | --- |
| `Super + Shift + Ctrl + Arrows` | Verplaats het venster naar de monitor in die richting |
| `Super + Shift + Alt + Arrows` | Verplaats de werkruimte naar de monitor in die richting |
| `Ctrl + Alt + Tab`| Focus vooruit door monitors bladeren |
| `Ctrl + Alt + Shift + Tab`| Focus achteruit door monitors bladeren |
| `Super + /` | Stap vooruit door de opties voor monitorschaling |
| `Super + Alt + /` | Stap achteruit door de opties voor monitorschaling |
| `Super + Ctrl + Z` | Inzoomen op het scherm (herhaal voor meer zoom) |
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

Voor het aanpassen van de grootte gebruik je de twee toetsen rechts van 0, wat je toetsenbord er ook op afdrukt: `-` en `=` op Amerikaanse toetsenborden, `+` en `´` op Deense en Zweedse, `+` en `\` op Noorse, `ß` en `´` op Duitse, `'` en `¡` op Spaanse, en `-` en `^` op Japanse (JIS). `Super + K` vermeldt ze zoals je toetsenbord ze afdrukt. Op JIS is `Super + ^` gelijk aan `Super + Equal`, terwijl `Super + Shift + -` (wat `=` typt) gelijk is aan `Super + Shift + Minus`. Monitorschaling en de wachtwoordbeheerder gebruiken `/`; op indelingen die `/` alleen met Shift typen, zoals de meeste Europese doen, gebruiken ze in plaats daarvan de toets links van de rechter Shift (`-` op Deens en Duits).

### Venstergroepen

| Sneltoets | Functie |
| --- | --- |
| `Super + G` | Venstergroepering aan-/uitzetten |
| `Super + Alt + G` | Venster uit de groepering verplaatsen |
| `Super + Alt + Tab` | Tussen vensters in de groepering bladeren |
| `Super + Alt + Shift + Tab` | Achteruit tussen vensters in de groepering bladeren |
| `Super + Alt + Scroll Wheel` | Tussen vensters in de groepering bladeren |
| `Super + Alt + 1/2/3/4/5` | Spring naar een specifiek venster in de groepering |
| `Super + Alt + Arrow` | Verplaats het venster in de groepering in de richting van de pijl, inclusief een op de monitor aan die kant |
| `Super + Ctrl + Left/Right` | Tussen vensters binnen een tegelgroep bewegen |

## Systeembediening

| Sneltoets                  | Functie              |
| ----------------------- | --------------------- |
| `Super + Ctrl + A`           | Audiopaneel    |
| `Super + Ctrl + B`           | Bluetooth-paneel    |
| `Super + Ctrl + N`           | Wifi-/netwerkpaneel    |
| `Super + Ctrl + D`           | Weergavepaneel    |
| `Super + Ctrl + P`           | Energiepaneel    |
| `Super + Ctrl + X`           | Agents-paneel    |
| `Super + Ctrl + Alt + D`           | Kalenderpaneel    |
| `Super + Ctrl + Alt + E`           | Wereldklokpaneel    |
| `Super + Ctrl + 1-9`           | Balkpaneel op positie aan-/uitschakelen    |
| `Super + Ctrl + S` | Deelmenu (via LocalSend) |
| `Super + Ctrl + C` | Vastlegmenu (schermafbeelding, opname, kleurkiezer) |
| `Super + Ctrl + O` | Menu aan-/uitzetten |
| `Super + Ctrl + H` | Hardwaremenu |
| `Super + Ctrl + E` | Emoji-kiezer |
| `Super + Ctrl + .` | Media transcoderen |
| `Super + Shift + Ctrl + A` | Je standaardagent starten |
| `Power` key | Systeemmenu |
| `Copilot` key | Begin of stop met praten met Omi |

## Aanpassingen

| Sneltoets                  | Functie              |
| ----------------------- | --------------------- |
| `Shift + Brightness Up` | Maximale schermhelderheid |
| `Shift + Brightness Down` | Minimale schermhelderheid |
| `Alt + Brightness Up/Down` | Nauwkeurige helderheidsaanpassingen van 1% |
| `Alt + Volume Up/Down` | Nauwkeurige volumeaanpassingen van 1% |
| `Keyboard Brightness Up/Down` | Toetsenbordverlichting feller/donkerder |
| `Keyboard Backlight` | Door de niveaus van de toetsenbordverlichting bladeren |
| `Ctrl + Brightness Up/Down` | Toetsenbordverlichting feller/donkerder, op toetsenborden zonder eigen toetsen daarvoor |
| `Mic Mute` | De microfoon dempen |
| `Shift + Mute` | Van audio-uitvoer wisselen |
| `Touchpad Toggle` | Het touchpad aan- of uitzetten |
| `Display` key | Door de werkruimte-indeling bladeren |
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
| `Super + Shift + D`           | Docker (lazydocker, zodra geïnstalleerd)    |
| `Super + Shift + T`           | Activiteit (btop)    |
| `Super + Shift + N`           | Editor (Plain, of je gekozen standaard)  |
| `Super + Shift + C`           | Kalender ([HEY](https://hey.com/))  |
| `Super + Shift + E`           | E-mail ([HEY](https://hey.com/))  |
| `Super + Shift + Alt + E`           | Nieuwe e-mail ([HEY](https://hey.com/))  |
| `Super + Shift + A`           | AI (ChatGPT)  |
| `Super + Shift + Alt + A`           | AI (Grok)  |
| `Super + Shift + G`           | Berichten (Signal)  |
| `Super + Shift + P`           | Google Photos  |
| `Super + Shift + S`           | Google Maps  |
| `Super + Shift + Alt + G`           | Berichten (WhatsApp)  |
| `Super + Shift + Ctrl + G`           | Berichten (Google)  |
| `Super + Shift + O`           | Obsidian  |
| `Super + Shift + W`           | Schrijven (Omawrite)  |
| `Super + Shift + X`           | X |
| `Super + Shift + Alt + X`           | X (nieuwe post) |
| `Super + Shift + Y`           | YouTube |

Wijzig of voeg sneltoetsen toe onder _Setup > Keyboard > Keybindings_.

Op de China-editie gaan de sneltoetsen voor diensten die niet werken in het vasteland van China naar hun lokale tegenhangers: `Super + Shift + A` opent DeepSeek, `Super + Shift + Alt + A` Qwen, `Super + Shift + Y` Bilibili, `Super + Shift + S` Amap en `Super + Shift + X` Weibo. De sneltoetsen voor Spotify, Signal, HEY, WhatsApp, Google Messages en Google Photos zijn daar ongebonden gelaten.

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
| `Super + Shift + Ctrl + Alt + C` | Schermopname zonder audio, zonder het menu (druk opnieuw om te stoppen) |
| `Super + Print Screen` | Kleurkiezer |
| `Super + Ctrl + Print Screen` | Tekstextractie naar het klembord |
| `Super + Alt + [` | Webcam-overlay kleiner maken tijdens het opnemen |
| `Super + Alt + ]` | Webcam-overlay groter maken tijdens het opnemen |
| `Alt + Shift + L` | Kopieer de huidige URL uit de webapp of browser |
| `Alt + Shift + D` | Download de video op de huidige pagina naar `~/Videos` |
| `Alt + Space` | Dicteren starten/stoppen (vereist _Setup > Dictation > Engine_) |
| `Right Alt` | Ingedrukt houden om te dicteren (vereist _Setup > Dictation > Engine_) |

Bij schermopnamen vraagt de sneltoets eerst welke audio je wilt, en begint hij daarna met opnemen. Druk er opnieuw op om te stoppen. Zie [schermafbeeldingen en opnamen](14-screenshots-recording.md) voor de details.

Alle vastlegopties zijn ook toegankelijk onder _Trigger > Capture_ in het Omarchy-menu (`Super + Space`).

## Meldingen

| Sneltoets                  | Functie              |
| ----------------------- | --------------------- |
| `Super + ,` | Handel de nieuwste melding af: open deze of druk op de enige knop ervan, kies uit de keuzemogelijkheden, of sluit deze als er geen zijn  |
| `Super + Shift + ,` | Alle meldingen sluiten |
| `Super + Ctrl + ,` | Meldingen bedienen met het toetsenbord  |
| `Super + Alt + ,` | Nieuwste melding sluiten  |
| `Super + Shift + Alt + ,` | Meldingsgeschiedenis openen  |
| `Super + Ctrl + Alt + ,` | Meldingen dempen aan-/uitzetten  |

## Stijl

| Sneltoets                  | Functie              |
| ----------------------- | --------------------- |
| `Super + Ctrl + T` | Kies een nieuw thema (ook `Super + Ctrl + Shift + Space`) |
| `Super + Ctrl + W` | Kies een achtergrond voor het thema (ook `Super + Ctrl + Space`) |
| `Super + Backspace` | Transparantie op een venster aan-/uitzetten |
| `Super + Ctrl + Backspace` | Vierkante verhouding voor één venster aan-/uitzetten |

Voeg je eigen achtergrondafbeeldingen toe met _Appearance > Background > Install_ in het Omarchy-menu.

Alle stijlopties zijn ook toegankelijk onder _Appearance_ in het Omarchy-menu (`Super + Space`).

## Schakelopties

| Sneltoets                  | Functie              |
| ----------------------- | --------------------- |
| `Super + Ctrl + I` | Vergrendelen bij inactiviteit aan-/uitzetten |
| `Super + Ctrl + Delete` | Laptopscherm aan-/uitzetten |
| `Super + Ctrl + Alt + Delete` | Spiegelen van het laptopscherm aan-/uitzetten |
| `Super + Shift + Space` | De bovenste balk aan-/uitzetten  |
| `Shift + Play` | Naar de volgende mediabron schakelen |
| `Super + Shift + Backspace` | Venstertussenruimten aan-/uitzetten |
| `Super + Ctrl + Alt + F` | Bureaublad op volledig scherm aan-/uitzetten (bovenste balk + venstertussenruimten) |

## Herinneringen

| Sneltoets                  | Functie              |
| ----------------------- | --------------------- |
| `Super + Ctrl + R` | Een herinnering instellen  |
| `Super + Ctrl + Alt + R` | Alle herinneringen bekijken  |
| `Super + Ctrl + Shift + R` | Alle herinneringen wissen  |

## Mededelingen

| Sneltoets                  | Functie              |
| ----------------------- | --------------------- |
| `Super + Ctrl + Alt + T` | De tijd als melding tonen  |
| `Super + Ctrl + Alt + B` | De batterij als melding tonen  |
| `Super + Ctrl + Alt + W` | Het weer als melding aan-/uitzetten  |

## Tmux

De meeste Tmux-sneltoetsen beginnen met de prefix-toets: druk erop, laat los en druk daarna op de volgende toets. De prefix is `Ctrl + Space` (`Ctrl + B` werkt ook). Je kunt deze sneltoetsen wijzigen in `~/.config/tmux/tmux.conf`. Zie [terminal](25-terminal.md#tmux) voor wat Tmux is.

### Deelvensters

| Sneltoets                  | Functie              |
| ----------------------- | --------------------- |
| `Prefix + v` | Deelvenster ernaast splitsen (verticaal) |
| `Prefix + h` | Deelvenster eronder splitsen (horizontaal) |
| `Prefix + x` | Deelvenster beëindigen |
| `Prefix + z` | Zoom van het deelvenster aan-/uitzetten (volledig scherm) |
| `Alt + Return` | Deelvenster eronder splitsen (geen prefix) |
| `Alt + Shift + Return` | Deelvenster ernaast splitsen (geen prefix) |
| `Alt + Escape` | Deelvenster beëindigen (geen prefix) |
| `Ctrl + Alt + Arrows` | Tussen deelvensters bewegen |
| `Ctrl + Alt + Shift + Arrows` | Grootte van deelvensters aanpassen |

### Vensters

| Sneltoets                  | Functie              |
| ----------------------- | --------------------- |
| `Prefix + c` | Nieuw venster |
| `Prefix + k` | Venster beëindigen |
| `Prefix + r` | Venster hernoemen |
| `Alt + 1-9` | Naar een specifiek venster gaan |
| `Alt + Arrow Left/Right` | Tussen vensters bewegen |
| `Alt + Shift + Arrow Left/Right` | Venster naar links/rechts verplaatsen |

### Sessies

| Sneltoets                  | Functie              |
| ----------------------- | --------------------- |
| `Prefix + C` | Nieuwe sessie |
| `Prefix + K` | Sessie beëindigen |
| `Prefix + R` | Sessie hernoemen |
| `Prefix + N` | Volgende sessie |
| `Prefix + P` | Vorige sessie |
| `Alt + Arrow Up/Down` | Tussen sessies bewegen |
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
| `Prefix + q` | Configuratie opnieuw laden |
| `Prefix + ?` | Tmux-sneltoetsen weergeven |
| `Prefix + :` | Opdrachtprompt |

### Tmux-indelingsfuncties

Deze functies moeten binnen een Tmux-sessie worden uitgevoerd. Zie [Tmux-indelingsfuncties](25-terminal.md#tmux-layout-functions) om te zien hoe elk ervan eruitziet.

| Opdracht | Functie |
| ------- | -------- |
| `tdl <ai> [<second_ai>]` | Maak een dev-indeling met editor, AI en terminal |
| `tdlm <ai> [<second_ai>]` | Maak een dev-indeling per submap |
| `tds` | Maak een dev-vierkant met editor, diff-watcher, terminal en opencode |
| `tsl <count> <command>` | Maak een zwermindeling met meerdere deelvensters |

## Ghostty-terminal

Ghostty is een van de [terminals](25-terminal.md) die je kunt installeren via _Install > Terminal_ in het Omarchy-menu.

| Sneltoets                  | Functie              |
| ----------------------- | --------------------- |
| `Ctrl + Shift + E` | Nieuwe splitsing eronder |
| `Ctrl + Shift + O` | Nieuwe splitsing ernaast |
| `Ctrl + Alt + Arrows` | Tussen splitsingen bewegen |
| `Super + Ctrl + Shift + Arrows` | Grootte van de splitsing met 10 regels aanpassen |
| `Super + Ctrl + Shift + Alt + Arrows` | Grootte van de splitsing met 100 regels aanpassen |
| `Ctrl + Shift + T` | Nieuw tabblad  |
| `Ctrl + Shift + Arrows` | Tussen tabbladen bewegen |
| `Alt + Numbers` | Naar een specifiek tabblad gaan |
| `Shift + Pg Up/Down` | Door de geschiedenis scrollen |
| `Ctrl + Left mouse` | Link in de browser openen |

## Bestandsbeheerder

| Sneltoets              | Functie                       |
| ------------------- | ------------------------------ |
| `Ctrl + L`            | Naar een pad gaan                     |
| `Space`               | Bestand voorvertonen (pijlen navigeren) |
| `Alt + Up`       | Omhoog naar de bovenliggende map        |

## Neovim (met lazyvim)

### Navigatie

| Sneltoets                   | Functie                        |
| ------------------------ | ------------------------------- |
| `Space`                    | Opdrachtopties weergeven            |
| `Space Space`              | Bestand openen via fuzzy zoeken      |
| `Space E`                  | Zijbalk aan-/uitzetten                  |
| `Space G G`                | git-bediening weergeven               |
| `Space S G`                | Bestandsinhoud doorzoeken             |
| `Ctrl + W W`               | Tussen de zijbalk en de editor springen |
| `Ctrl + Left/right arrow`  | Grootte van de zijbalk wijzigen          |
| `Shift + H`                      | Naar het linker bestandstabblad gaan             |
| `Shift + L`                      | Naar het rechter bestandstabblad gaan            |
| `Space B D`                | Bestandstabblad sluiten                  |

### In de zijbalk

| Sneltoets                   | Functie                        |
| ------------------------ | ------------------------------- |
| `A`                        | Nieuw bestand toevoegen in de bovenliggende map      |
| `Shift + A`                | Nieuwe submap toevoegen in de bovenliggende map    |
| `D`                        | Gemarkeerd bestand/gemarkeerde map verwijderen     |
| `M`                        | Gemarkeerd bestand/gemarkeerde map verplaatsen       |
| `R`                        | Gemarkeerd bestand/gemarkeerde map hernoemen     |
| `?`                        | Help voor alle opdrachten weergeven      |

[Bekijk alle Neovim-sneltoetsen die door LazyVim zijn geconfigureerd](https://www.lazyvim.org/keymaps).

## Snelle emoji's

Je kunt `Super + Ctrl + E` gebruiken om een volledige emoji-kiezer te tonen die je keuze rechtstreeks typt in de app waarin je zit, of je kunt deze snelle toegangsopties gebruiken. Druk op `Shift + CapsLock`, laat los en typ daarna de twee toetsen die volgen.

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
| `Shift + CapsLock M T` | 🥂 | toost      |
| `Shift + CapsLock M O` |👌 | ok |
| `Shift + CapsLock M G` |👋 | begroeting |
| `Shift + CapsLock M A` |💪 | arm |
| `Shift + CapsLock M B` |🤯 | blazen |

## Snelle aanvullingen

| Sneltoets       | Aanvulling       |
| ------------ |  ---------- |
| `Shift + CapsLock Space Space` | — (mdash)   |
| `Shift + CapsLock Space N` | Je naam (zoals ingevoerd bij het instellen)  |
| `Shift + CapsLock Space E` | Je e-mail (zoals ingevoerd bij het instellen)  |

Je kunt er zelf meer toevoegen door `~/.XCompose` te bewerken en daarna `omarchy restart xcompose` in de terminal uit te voeren, zodat de wijzigingen worden opgepikt.
