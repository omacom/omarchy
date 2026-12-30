# Sneltoetsen

Dit is het naslagwerk voor elke sneltoets die Omarchy instelt. Je hoeft het niet uit je hoofd te leren: `Super + K` toont alle belangrijkste sneltoetsen op het scherm (`Super + Alt + K` voor de Tmux-sneltoetsen en `Super + Ctrl + K` voor de Herdr-sneltoetsen). Als je net begint, lees dan eerst [vensters & werkruimten](08-navigation.md).

Super is de Windows-toets op een pc-toetsenbord en Command op een Mac-toetsenbord.

## Hoe sneltoetsen zijn ingedeeld

Elke sneltoets staat op een vlak, bepaald door de modificatietoetsen, en elk vlak heeft één taak. Daardoor vervagen de sneltoetsen niet in elkaar, en kun je meestal raden waar iets thuishoort.

| Vlak | Wat daar thuishoort | Voorbeelden |
| --- | --- | --- |
| `Super + key` | Het systeem: vensters, werkruimten, lay-outs en kernmenu's | `Super + Space` Omarchy-menu, `Super + W` venster sluiten, `Super + F` volledig scherm |
| `Super + Shift + key` | Apps | `Super + Shift + B` browser, `Super + Shift + E` e-mail, `Super + Shift + N` editor |
| `Super + Ctrl + key` | Panelen en systeemmenu's | `Super + Ctrl + A` audio, `Super + Ctrl + N` netwerk, `Super + Ctrl + C` vastlegmenu |
| `Super + Ctrl + Alt + key` | Snelle acties en mededelingen | `Super + Ctrl + Alt + T` tijd tonen, `Super + Ctrl + Alt + B` batterij, `Super + Ctrl + Alt + C` schermafbeelding |

`Alt` toevoegen aan een sneltoets geeft je een variant van hetzelfde, nooit iets dat er niets mee te maken heeft:

- `Super + Shift + B` opent de browser; `Super + Shift + Alt + B` opent een privévenster
- `Super + Shift + E` opent e-mail; `Super + Shift + Alt + E` begint een nieuwe
- `Super + F` gaat naar volledig scherm; `Super + Alt + F` gaat naar volledige breedte
- `Super + Ctrl + C` opent het vastlegmenu; `Super + Ctrl + Alt + C` slaat het menu over en maakt een schermafbeelding

Wanneer je een sneltoets toevoegt:

1. Kies het vlak op basis van wat de sneltoets doet, en kies dan de toets.
2. Verplaats geen bestaande sneltoets om ruimte te maken. Zoek een vrije toets op het juiste vlak.
3. Gebruik `Alt` alleen voor een variant van de sneltoets zonder `Alt`.

Een paar sneltoetsen breken deze regels omdat ze handig zijn. `Shift` met een pijl of `Tab` verplaatst of keert om in plaats van een app te openen, en `Print`, de mediatoetsen, `Alt + Tab` en `Ctrl + Alt + Del` werken zoals ze overal elders werken. Het zijn uitzonderingen, geen patronen om te kopiëren.

Als een standaardinstelling je niet bevalt (stel dat je `Super + Shift + S` wilt voor schermafbeeldingen, zoals op Windows), bind die dan opnieuw onder _Setup > Keyboard > Keybindings_ in het Omarchy-menu.

## Navigeren

Zie [vensters & werkruimten](08-navigation.md) voor een doorloop hiervan.

### Menu's en help

| Sneltoets | Functie |
| --- | --- |
| `Super + Space` | Omarchy-menu (apps en al het andere) |
| `Super + Alt + Space` | Apps-raster |
| `Super + D` | Beginnen of stoppen met praten met Omi (zeg "stop" om te eindigen) |
| `Super + Escape` | Systeemmenu (slaapstand, herstarten, enz.) |
| `Super + Ctrl + L` | Computer vergrendelen |
| `Super + K` | Alle sneltoetsen tonen |
| `Super + Alt + K` | Tmux-sneltoetsen tonen |
| `Super + Ctrl + K` | Herdr-sneltoetsen tonen |
| `Super + I` | Invoertaal wisselen (met meer dan één lay-out of invoermethode) |
| `Super + Shift + I` | Invoertaal terug wisselen |

### Vensters en focus

| Sneltoets | Functie |
| --- | --- |
| `Super + W` or `Super + Q` | Venster sluiten |
| `Ctrl + Alt + Del` | Alle vensters sluiten |
| `Super + M` | Venster minimaliseren naar het dock |
| `Super + T` | Venster schakelen tussen tegelen/zweven |
| `Super + J` | Vensterpositie schakelen (horizontaal/verticaal) |
| `Super + O` | Venster als sticky'n'floating laten verschijnen in-/uitschakelen |
| `Super + F` | Naar volledig scherm gaan |
| `Super + Alt + F` | Naar volledige breedte gaan |
| `Super + Ctrl + F` | Naar volledig scherm binnen het venster gaan |
| `Super + Arrow` | Focus verplaatsen naar het venster in de richting van de pijl, aan de schermrand door naar de monitor aan die kant |
| `Super + Shift + Arrow` | Venster wisselen met een ander in de richting van de pijl, inclusief een venster op de monitor aan die kant |
| `Super + Left Mouse` | Venster rondslepen |
| `Super + Right Mouse` | Venstergrootte aanpassen |
| `Alt + Tab` | Vooruit bladeren door vensters op de actieve werkruimte |
| `Alt + Shift + Tab` | Achteruit bladeren door vensters op de actieve werkruimte |

### Lay-outs

| Sneltoets | Functie |
| --- | --- |
| `Super + L` | Bladeren door de lay-outs dwindle, floating en scrolling |
| `Super + Alt + L` | In omgekeerde volgorde bladeren door de lay-outs |

### Werkruimten

| Sneltoets | Functie |
| --- | --- |
| `Super + 1…9/0` | Naar een specifieke werkruimte springen (0 is 10) op de monitor met focus |
| `Super + Tab` | Naar de volgende werkruimte springen op de monitor met focus |
| `Super + Shift + Tab` | Naar de vorige werkruimte springen op de monitor met focus |
| `Super + Ctrl + Tab` | Naar de eerdere werkruimte springen op de monitor met focus |
| `Super + Shift + 1…9/0` | Venster verplaatsen naar een werkruimte op de monitor met focus |
| `Super + Shift + Alt + 1…9/0` | Venster verplaatsen naar een werkruimte op de monitor met focus zonder te volgen |
| `Super + Scroll Wheel` | Scrollen door werkruimten op de monitor met focus |
| `Super + S` | Volledig scratchpad in-/uitschakelen |
| `Super + Alt + S` | Venster verplaatsen naar het volledige scratchpad |
| `Super + U` | De agentwerkruimte tonen of verbergen, waar agents buiten je zicht werken |
| `Super + the key above Tab` (grave on US layouts) | Quake-console in-/uitschakelen |
| `Super + Shift + the key above Tab` (grave on US layouts) | Venster verplaatsen naar de Quake-console |

Op een touchpad wisselen vegen met drie en vier vingers van werkruimte, verplaatsen ze vensters en openen ze het menu en de Quake-console; zie [toetsenbord, muis en trackpad](35-keyboard-mouse-trackpad.md) voor de gebaren.

### Monitoren en zoomen

| Sneltoets | Functie |
| --- | --- |
| `Super + Shift + Ctrl + Arrows` | Venster verplaatsen naar de monitor in die richting |
| `Super + Shift + Alt + Arrows` | Werkruimte verplaatsen naar de monitor in die richting |
| `Ctrl + Alt + Tab`| Focus vooruit laten rouleren door monitoren |
| `Ctrl + Alt + Shift + Tab`| Focus achteruit laten rouleren door monitoren |
| `Super + /` | Stap voor stap vooruit gaan door de opties voor monitorschaling |
| `Super + Alt + /` | Stap voor stap achteruit gaan door de opties voor monitorschaling |
| `Super + Ctrl + Z` | Inzoomen op het scherm (herhaal voor meer zoom) |
| `Super + Ctrl + Alt + Z` | Volledig uitzoomen van het scherm |

### Venstergrootte aanpassen

| Sneltoets | Functie |
| --- | --- |
| `Super + Minus` | Venster naar links uitbreiden |
| `Super + Equal` | Venster aan de linkerkant verkleinen |
| `Super + Shift + Minus` | Venster naar boven verkleinen |
| `Super + Shift + Equal` | Venster naar beneden uitbreiden |
| `Super + Alt + Minus/Equal` | Dezelfde aanpassing in kleinere stappen |
| `Super + Ctrl + Minus/Equal` | Dezelfde aanpassing in grotere stappen |
| `Super + Alt + Home` | Vensterbreedte opslaan |
| `Super + Home` | Opgeslagen vensterbreedte herstellen |

Voor het aanpassen van de grootte gebruik je de twee toetsen rechts van 0, wat je toetsenbord er ook op drukt: `-` en `=` op Amerikaanse toetsenborden, `+` en `´` op Deense en Zweedse, `+` en `\` op Noorse, `ß` en `´` op Duitse, `'` en `¡` op Spaanse, en `-` en `^` op Japanse (JIS). `Super + K` geeft ze weer zoals je toetsenbord ze drukt. Op JIS is `Super + ^` `Super + Equal`, terwijl `Super + Shift + -` (waarmee je `=` typt) `Super + Shift + Minus` is. Monitorschaling en de wachtwoordbeheerder gebruiken `/`; op lay-outs die `/` alleen met Shift typen, zoals de meeste Europese, gebruiken ze in plaats daarvan de toets links van de rechter Shift (`-` op Deense en Duitse).

### Venstergroepen

| Sneltoets | Functie |
| --- | --- |
| `Super + G` | Venstergroepering in-/uitschakelen |
| `Super + Alt + G` | Venster uit de groepering halen |
| `Super + Alt + Tab` | Bladeren tussen vensters in de groepering |
| `Super + Alt + Shift + Tab` | Achteruit bladeren tussen vensters in de groepering |
| `Super + Alt + Scroll Wheel` | Bladeren tussen vensters in de groepering |
| `Super + Alt + 1/2/3/4/5` | Naar een specifiek venster in de groepering springen |
| `Super + Alt + Arrow` | Venster in de groepering plaatsen in de richting van de pijl, inclusief een venster op de monitor aan die kant |
| `Super + Ctrl + Left/Right` | Bewegen tussen vensters binnen een tegelgroep |

## Systeembesturing

| Sneltoets                  | Functie              |
| ----------------------- | --------------------- |
| `Super + Ctrl + A`           | Audiopaneel    |
| `Super + Ctrl + B`           | Bluetooth-paneel    |
| `Super + Ctrl + N`           | Wifi/netwerkpaneel    |
| `Super + Ctrl + D`           | Weergavepaneel    |
| `Super + Ctrl + P`           | Energiepaneel    |
| `Super + Ctrl + X`           | Agents-paneel    |
| `Super + Ctrl + Alt + D`           | Kalenderpaneel    |
| `Super + Ctrl + Alt + E`           | Wereldklokpaneel    |
| `Super + Ctrl + 1-9`           | Balkpaneel op positie in-/uitschakelen    |
| `Super + Ctrl + S` | Deelmenu (via LocalSend) |
| `Super + Ctrl + C` | Vastlegmenu (schermafbeelding, opname, kleurkiezer) |
| `Super + Ctrl + O` | Menu in-/uitschakelen |
| `Super + Ctrl + H` | Hardwaremenu |
| `Super + Ctrl + E` | Emoji-kiezer |
| `Super + Ctrl + .` | Media transcoden |
| `Super + Shift + Ctrl + A` | Je standaardagent starten |
| `Power` key | Systeemmenu |
| `Super + Shift + Copilot` key | Omarchy-menu |

## Aanpassingen

| Sneltoets                  | Functie              |
| ----------------------- | --------------------- |
| `Shift + Brightness Up` | Maximale schermhelderheid |
| `Shift + Brightness Down` | Minimale schermhelderheid |
| `Alt + Brightness Up/Down` | Nauwkeurige helderheidsaanpassingen van 1% |
| `Alt + Volume Up/Down` | Nauwkeurige volumeaanpassingen van 1% |
| `Keyboard Brightness Up/Down` | Toetsenbordachtergrondverlichting feller/dimmer |
| `Keyboard Backlight` | Bladeren door de niveaus van de toetsenbordachtergrondverlichting |
| `Ctrl + Brightness Up/Down` | Toetsenbordachtergrondverlichting feller/dimmer, op toetsenborden zonder eigen toetsen daarvoor |
| `Mic Mute` | De microfoon dempen |
| `Shift + Mute` | Audio-uitvoer wisselen |
| `Touchpad Toggle` | Het touchpad in- of uitschakelen |
| `Display` key | Bladeren door de werkruimtelayout |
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
| `Super + Shift + G`           | Messenger (Signal)  |
| `Super + Shift + P`           | Google Photos  |
| `Super + Shift + S`           | Google Maps  |
| `Super + Shift + Alt + G`           | Messenger (WhatsApp)  |
| `Super + Shift + Ctrl + G`           | Messenger (Google)  |
| `Super + Shift + O`           | Obsidian  |
| `Super + Shift + W`           | Schrijven (Omawrite)  |
| `Super + Shift + X`           | X |
| `Super + Shift + Alt + X`           | X (nieuwe post) |
| `Super + Shift + Y`           | YouTube |

Wijzig of voeg sneltoetsen toe onder _Setup > Keyboard > Keybindings_.

Op de China-editie gaan de sneltoetsen voor diensten die op het Chinese vasteland niet werken naar hun lokale tegenhangers: `Super + Shift + A` opent DeepSeek, `Super + Shift + Alt + A` Qwen, `Super + Shift + Y` Bilibili, `Super + Shift + S` Amap en `Super + Shift + X` Weibo. De sneltoetsen voor Spotify, Signal, HEY, WhatsApp, Google Messages en Google Photos blijven daar ongebonden.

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
| `Super + Shift + Ctrl + Alt + C` | Schermopname zonder audio, met overslaan van het menu (druk opnieuw om te stoppen) |
| `Super + Print Screen` | Kleurkiezer |
| `Super + Ctrl + Print Screen` | Tekstextractie naar het klembord |
| `Super + Alt + [` | Webcamoverlay kleiner maken tijdens het opnemen |
| `Super + Alt + ]` | Webcamoverlay groter maken tijdens het opnemen |
| `Alt + Shift + L` | Huidige URL kopiëren uit een webapp of browser |
| `Alt + Shift + D` | De video op de huidige pagina downloaden naar `~/Videos` |
| `Alt + Space` | Dicteren starten/stoppen (vereist _Setup > Defaults > Dictation_) |
| `Right Alt` | Ingedrukt houden om te dicteren (vereist _Setup > Defaults > Dictation_) |

Bij schermopnames vraagt de sneltoets eerst welke audio je wilt, en begint dan met opnemen. Druk er opnieuw op om te stoppen. Zie [schermafbeeldingen en opnamen](14-screenshots-recording.md) voor de details.

Alle vastlegopties zijn ook toegankelijk onder _Trigger > Capture_ in het Omarchy-menu (`Super + Space`).

## Meldingen

| Sneltoets                  | Functie              |
| ----------------------- | --------------------- |
| `Super + ,` | Handelen op de nieuwste melding: open haar of druk op haar enige knop, kies uit haar opties, of wijs haar af als ze er geen heeft  |
| `Super + Shift + ,` | Alle meldingen afwijzen |
| `Super + Ctrl + ,` | Meldingen bedienen met het toetsenbord  |
| `Super + Alt + ,` | Nieuwste melding afwijzen  |
| `Super + Shift + Alt + ,` | Meldingsgeschiedenis openen  |
| `Super + Ctrl + Alt + ,` | Meldingen dempen in-/uitschakelen  |

## Stijl

| Sneltoets                  | Functie              |
| ----------------------- | --------------------- |
| `Super + Ctrl + T` | Een nieuw thema kiezen (ook `Super + Ctrl + Shift + Space`) |
| `Super + Ctrl + W` | Achtergrond van het thema kiezen (ook `Super + Ctrl + Space`) |
| `Super + Backspace` | Transparantie op een venster in-/uitschakelen |
| `Super + Ctrl + Backspace` | Vierkante beeldverhouding voor één venster in-/uitschakelen |

Voeg je eigen achtergrondafbeeldingen toe met _Appearance > Background > Install_ in het Omarchy-menu.

Alle stijlopties zijn ook toegankelijk onder _Appearance_ in het Omarchy-menu (`Super + Space`).

## Schakelaars

| Sneltoets                  | Functie              |
| ----------------------- | --------------------- |
| `Super + Ctrl + I` | Vergrendelen bij inactiviteit in-/uitschakelen |
| `Super + Ctrl + Delete` | Laptopscherm in-/uitschakelen |
| `Super + Ctrl + Alt + Delete` | Spiegelen van het laptopscherm in-/uitschakelen |
| `Super + Shift + Space` | De bovenbalk in-/uitschakelen  |
| `Shift + Play` | Overschakelen naar de volgende mediabron |
| `Super + Shift + Backspace` | Vensterafstanden in-/uitschakelen |
| `Super + Ctrl + Alt + F` | Bureaublad op volledig scherm in-/uitschakelen (bovenbalk + vensterafstanden) |

## Herinneringen

| Sneltoets                  | Functie              |
| ----------------------- | --------------------- |
| `Super + Ctrl + R` | Een herinnering instellen  |
| `Super + Ctrl + Alt + R` | Alle herinneringen bekijken  |
| `Super + Ctrl + Shift + R` | Alle herinneringen wissen  |

## Mededelingen

| Sneltoets                  | Functie              |
| ----------------------- | --------------------- |
| `Super + Ctrl + Alt + T` | Tijd tonen als melding  |
| `Super + Ctrl + Alt + B` | Batterij tonen als melding  |
| `Super + Ctrl + Alt + W` | Weer als melding in-/uitschakelen  |

## Tmux

De meeste Tmux-sneltoetsen beginnen met de prefixtoets: druk erop, laat los en druk dan op de volgende toets. De prefix is `Ctrl + Space` (`Ctrl + B` werkt ook). Je kunt deze sneltoetsen wijzigen in `~/.config/tmux/tmux.conf`. Zie [terminal](25-terminal.md#tmux) voor wat Tmux is.

### Panelen

| Sneltoets                  | Functie              |
| ----------------------- | --------------------- |
| `Prefix + v` | Paneel ernaast splitsen (verticaal) |
| `Prefix + h` | Paneel eronder splitsen (horizontaal) |
| `Prefix + x` | Paneel beëindigen |
| `Prefix + z` | Paneelzoom in-/uitschakelen (volledig scherm) |
| `Alt + Return` | Paneel eronder splitsen (geen prefix) |
| `Alt + Shift + Return` | Paneel ernaast splitsen (geen prefix) |
| `Alt + Escape` | Paneel beëindigen (geen prefix) |
| `Ctrl + Alt + Arrows` | Bewegen tussen panelen |
| `Ctrl + Alt + Shift + Arrows` | Grootte van panelen aanpassen |

### Vensters

| Sneltoets                  | Functie              |
| ----------------------- | --------------------- |
| `Prefix + c` | Nieuw venster |
| `Prefix + k` | Venster beëindigen |
| `Prefix + r` | Venster hernoemen |
| `Alt + 1-9` | Naar een specifiek venster gaan |
| `Alt + Arrow Left/Right` | Bewegen tussen vensters |
| `Alt + Shift + Arrow Left/Right` | Venster naar links/rechts verplaatsen |

### Sessies

| Sneltoets                  | Functie              |
| ----------------------- | --------------------- |
| `Prefix + C` | Nieuwe sessie |
| `Prefix + K` | Sessie beëindigen |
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
| `Prefix + q` | Configuratie opnieuw laden |
| `Prefix + ?` | Tmux-sneltoetsen tonen |
| `Prefix + :` | Opdrachtprompt |

### Tmux-lay-outfuncties

Deze functies moeten worden uitgevoerd binnen een Tmux-sessie. Zie [Tmux-lay-outfuncties](25-terminal.md#tmux-layout-functions) voor hoe elk ervan eruitziet.

| Opdracht | Functie |
| ------- | -------- |
| `tdl <ai> [<second_ai>]` | Dev-lay-out maken met editor, AI en terminal |
| `tdlm <ai> [<second_ai>]` | Dev-lay-out per submap maken |
| `tds` | Dev-vierkant maken met editor, diff-watcher, terminal en opencode |
| `tsl <count> <command>` | Swarm-lay-out met meerdere panelen maken |

## Ghostty Terminal

Ghostty is een van de [terminals](25-terminal.md) die je kunt installeren met _Install > Terminal_ in het Omarchy-menu.

| Sneltoets                  | Functie              |
| ----------------------- | --------------------- |
| `Ctrl + Shift + E` | Nieuwe splitsing eronder |
| `Ctrl + Shift + O` | Nieuwe splitsing ernaast |
| `Ctrl + Alt + Arrows` | Bewegen tussen splitsingen |
| `Super + Ctrl + Shift + Arrows` | Grootte van de splitsing aanpassen met 10 regels |
| `Super + Ctrl + Shift + Alt + Arrows` | Grootte van de splitsing aanpassen met 100 regels |
| `Ctrl + Shift + T` | Nieuw tabblad  |
| `Ctrl + Shift + Arrows` | Bewegen tussen tabbladen |
| `Alt + Numbers` | Naar een specifiek tabblad gaan |
| `Shift + Pg Up/Down` | Door de geschiedenis scrollen |
| `Ctrl + Left mouse` | Link openen in de browser |

## Bestandsbeheerder

| Sneltoets              | Functie                       |
| ------------------- | ------------------------------ |
| `Ctrl + L`            | Naar een pad gaan                     |
| `Space`               | Bestand voorvertonen (pijlen navigeren) |
| `Alt + Up`       | Omhoog gaan naar de bovenliggende map        |

## Neovim (w/ lazyvim)

### Navigatie

| Sneltoets                   | Functie                        |
| ------------------------ | ------------------------------- |
| `Space`                    | Opdrachtopties tonen            |
| `Space Space`              | Bestand openen via fuzzy search      |
| `Space E`                  | Zijbalk in-/uitschakelen                  |
| `Space G G`                | Git-besturing tonen               |
| `Space S G`                | Bestandsinhoud doorzoeken             |
| `Ctrl + W W`               | Springen tussen zijbalk en editor |
| `Ctrl + Left/right arrow`  | Grootte van de zijbalk aanpassen          |
| `Shift + H`                      | Naar het linker bestandstabblad gaan             |
| `Shift + L`                      | Naar het rechter bestandstabblad gaan            |
| `Space B D`                | Bestandstabblad sluiten                  |

### In de zijbalk

| Sneltoets                   | Functie                        |
| ------------------------ | ------------------------------- |
| `A`                        | Nieuw bestand toevoegen in de bovenliggende map      |
| `Shift + A`                | Nieuwe submap toevoegen in de bovenliggende map    |
| `D`                        | Geselecteerd bestand/map verwijderen     |
| `M`                        | Geselecteerd bestand/map verplaatsen       |
| `R`                        | Geselecteerd bestand/map hernoemen     |
| `?`                        | Help voor alle opdrachten tonen      |

[Bekijk alle Neovim-sneltoetsen die LazyVim configureert](https://www.lazyvim.org/keymaps).

## Snelle emoji's

Je kunt `Super + Ctrl + E` gebruiken om een volledige emoji-kiezer te tonen die je keuze rechtstreeks typt in de app waarin je zit, of je kunt deze snelle toegangsopties gebruiken. Druk op `Shift + CapsLock`, laat los en typ dan de twee toetsen die volgen.

| Sneltoets       | EM | Aanwijzing       |
| ------------ | -- | ---------- |
| `Shift + CapsLock M S` | 😄 | lach      |
| `Shift + CapsLock M C` | 😂 | huil        |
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
| `Shift + CapsLock M D` | 🤤 | kwijl      |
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
| `Shift + CapsLock Space N` | Je naam (zoals ingevoerd bij de installatie)  |
| `Shift + CapsLock Space E` | Je e-mail (zoals ingevoerd bij de installatie)  |

Je kunt er meer van jezelf toevoegen door `~/.XCompose` te bewerken en vervolgens `omarchy restart xcompose` uit te voeren in de terminal om de wijzigingen te laten overnemen.
