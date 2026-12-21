# Sneltoetsen

Dit is de referentie voor elke sneltoets die Omarchy instelt. Je hoeft het niet uit je hoofd te leren: `Super + K` toont alle belangrijkste sneltoetsen op het scherm (`Super + Alt + K` voor die van Tmux en `Super + Ctrl + K` voor die van Herdr). Als je net begint, lees dan eerst [vensters & werkruimten](08-navigation.md).

Super is de Windows-toets op een pc-toetsenbord en Command op een Mac-toetsenbord.

## Hoe sneltoetsen zijn ingedeeld

Elke sneltoets bevindt zich op een vlak, bepaald door zijn modificatietoetsen, en elk vlak heeft één taak. Daardoor blijven de sneltoetsen overzichtelijk, en dat betekent dat je meestal kunt raden waar iets te vinden is.

| Vlak | Wat daar hoort | Voorbeelden |
| --- | --- | --- |
| `Super + key` | Het systeem: vensters, werkruimten, lay-outs en kernmenu's | `Super + Space` Omarchy-menu, `Super + W` venster sluiten, `Super + F` volledig scherm |
| `Super + Shift + key` | Apps | `Super + Shift + B` browser, `Super + Shift + E` e-mail, `Super + Shift + N` editor |
| `Super + Ctrl + key` | Panelen en systeemmenu's | `Super + Ctrl + A` audio, `Super + Ctrl + N` netwerk, `Super + Ctrl + C` opnamemenu |
| `Super + Ctrl + Alt + key` | Snelle acties en meldingen | `Super + Ctrl + Alt + T` tijd weergeven, `Super + Ctrl + Alt + B` batterij, `Super + Ctrl + Alt + C` schermafbeelding |

Als je `Alt` aan een sneltoets toevoegt, krijg je een variant van hetzelfde, nooit iets dat er niets mee te maken heeft:

- `Super + Shift + B` opent de browser; `Super + Shift + Alt + B` opent een privévenster
- `Super + Shift + E` opent e-mail; `Super + Shift + Alt + E` begint een nieuwe
- `Super + F` gaat naar volledig scherm; `Super + Alt + F` gaat naar volledige breedte
- `Super + Ctrl + C` opent het opnamemenu; `Super + Ctrl + Alt + C` slaat het menu over en maakt een schermafbeelding

Wanneer je een sneltoets toevoegt:

1. Kies het vlak op basis van wat het doet, kies dan de toets.
2. Verplaats geen bestaande sneltoets om ruimte te maken. Zoek een vrije toets op het juiste vlak.
3. Gebruik `Alt` alleen voor een variant van de sneltoets zonder `Alt`.

Enkele sneltoetsen breken deze regels omdat ze handig zijn. `Shift` met een pijl of `Tab` verplaatst of keert om in plaats van een app te openen, en `Print`, de mediatoetsen, `Alt + Tab` en `Ctrl + Alt + Del` werken zoals ze overal elders werken. Het zijn uitzonderingen, geen patronen om te kopiëren.

Als een standaardinstelling je niet bevalt (stel dat je `Super + Shift + S` wilt voor schermafbeeldingen zoals op Windows), wijs hem dan opnieuw toe onder _Setup > Keyboard > Keybindings_ in het Omarchy-menu.

## Navigeren

Zie [vensters & werkruimten](08-navigation.md) voor een rondleiding hierdoor.

### Menu's en hulp

| Sneltoets | Functie |
| --- | --- |
| `Super + Space` | Omarchy-menu (apps en al het andere) |
| `Super + Alt + Space` | Apps-raster |
| `Super + D` | Begin of stop met praten met Omavoice (zeg "stop" om te beëindigen) |
| `Super + Escape` | Systeemmenu (slaapstand, herstarten, enz.) |
| `Super + Ctrl + L` | Computer vergrendelen |
| `Super + K` | Alle sneltoetsen weergeven |
| `Super + Alt + K` | Tmux-sneltoetsen weergeven |
| `Super + Ctrl + K` | Herdr-sneltoetsen weergeven |
| `Super + I` | Invoertaal wisselen (met meer dan één lay-out of invoermethode) |
| `Super + Shift + I` | Invoertaal terugwisselen |

### Vensters en focus

| Sneltoets | Functie |
| --- | --- |
| `Super + W` or `Super + Q` | Venster sluiten |
| `Ctrl + Alt + Del` | Alle vensters sluiten |
| `Super + M` | Venster minimaliseren naar het dock |
| `Super + T` | Venster wisselen tussen tegelend/zwevend |
| `Super + J` | Vensterpositie wisselen (horizontaal/verticaal) |
| `Super + O` | Uitspringend venster naar sticky'n'floating in-/uitschakelen |
| `Super + F` | Naar volledig scherm gaan |
| `Super + Alt + F` | Naar volledige breedte gaan |
| `Super + Ctrl + F` | Naar volledig scherm binnen venster gaan |
| `Super + Arrow` | Focus verplaatsen naar venster in de richting van de pijl, aan de schermrand oversteken naar de monitor aan die kant |
| `Super + Shift + Arrow` | Venster verwisselen met een ander in de richting van de pijl, inclusief een op de monitor aan die kant |
| `Super + Left Mouse` | Venster rond slepen |
| `Super + Right Mouse` | Venstergrootte aanpassen |
| `Alt + Tab` | Vooruit bladeren door vensters op de actieve werkruimte |
| `Alt + Shift + Tab` | Achteruit bladeren door vensters op de actieve werkruimte |

### Lay-outs

| Sneltoets | Functie |
| --- | --- |
| `Super + L` | Bladeren door de lay-outs dwindle, floating en scrolling |
| `Super + Alt + L` | In omgekeerde volgorde door de lay-outs bladeren |

### Werkruimten

| Sneltoets | Functie |
| --- | --- |
| `Super + 1…9/0` | Springen naar specifieke werkruimte (0 is 10) op de gefocusde monitor |
| `Super + Tab` | Springen naar volgende werkruimte op de gefocusde monitor |
| `Super + Shift + Tab` | Springen naar vorige werkruimte op de gefocusde monitor |
| `Super + Ctrl + Tab` | Springen naar vroegere werkruimte op de gefocusde monitor |
| `Super + Shift + 1…9/0` | Venster verplaatsen naar werkruimte op de gefocusde monitor |
| `Super + Shift + Alt + 1…9/0` | Venster verplaatsen naar werkruimte op de gefocusde monitor zonder mee te gaan |
| `Super + Scroll Wheel` | Scrollen door werkruimten op de gefocusde monitor |
| `Super + S` | Volledig scratchpad in-/uitschakelen |
| `Super + Alt + S` | Venster verplaatsen naar volledig scratchpad |
| `Super + U` | De agent-werkruimte weergeven of verbergen, waar agents uit je weg werken |
| `Super + the key above Tab` (grave op Amerikaanse lay-outs) | Quake-console in-/uitschakelen |
| `Super + Shift + the key above Tab` (grave op Amerikaanse lay-outs) | Venster verplaatsen naar Quake-console |

Op een touchpad wisselen vegen met drie en vier vingers van werkruimte, verplaatsen ze vensters en openen ze het menu en de Quake-console; zie [toetsenbord, muis en trackpad](35-keyboard-mouse-trackpad.md) voor de gebaren.

### Monitors en zoom

| Sneltoets | Functie |
| --- | --- |
| `Super + Shift + Ctrl + Arrows` | Venster verplaatsen naar de monitor in die richting |
| `Super + Shift + Alt + Arrows` | Werkruimte verplaatsen naar de monitor in die richting |
| `Ctrl + Alt + Tab`| Focus vooruit bladeren door monitors |
| `Ctrl + Alt + Shift + Tab`| Focus achteruit bladeren door monitors |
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

Voor het aanpassen van de grootte gebruik je de twee toetsen rechts van 0, wat je toetsenbord er ook op print: `-` en `=` op Amerikaanse toetsenborden, `+` en `´` op Deense en Zweedse, `+` en `\` op Noorse, `ß` en `´` op Duitse, `'` en `¡` op Spaanse, en `-` en `^` op Japanse (JIS). `Super + K` geeft ze weer zoals je toetsenbord ze print. Op JIS is `Super + ^` gelijk aan `Super + Equal`, terwijl `Super + Shift + -` (waarmee je `=` typt) gelijk is aan `Super + Shift + Minus`. Monitorschaling en de wachtwoordmanager gebruiken `/`; op lay-outs die `/` alleen met Shift typen, zoals de meeste Europese, gebruiken ze in plaats daarvan de toets links van de rechter Shift (`-` op Deens en Duits).

### Venstergroepen

| Sneltoets | Functie |
| --- | --- |
| `Super + G` | Venstergroepering in-/uitschakelen |
| `Super + Alt + G` | Venster uit groepering verplaatsen |
| `Super + Alt + Tab` | Bladeren tussen vensters in groepering |
| `Super + Alt + Shift + Tab` | Achteruit bladeren tussen vensters in groepering |
| `Super + Alt + Scroll Wheel` | Bladeren tussen vensters in groepering |
| `Super + Alt + 1/2/3/4/5` | Springen naar specifiek venster in groepering |
| `Super + Alt + Arrow` | Venster in groepering verplaatsen in de richting van de pijl, inclusief een op de monitor aan die kant |
| `Super + Ctrl + Left/Right` | Bewegen tussen vensters binnen een tegelgroep |

## Systeembediening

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
| `Super + Ctrl + C` | Opnamemenu (schermafbeelding, opname, kleurkiezer) |
| `Super + Ctrl + O` | Menu in-/uitschakelen |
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
| `Alt + Brightness Up/Down` | Nauwkeurige helderheidsaanpassingen van 1% |
| `Alt + Volume Up/Down` | Nauwkeurige volumeaanpassingen van 1% |
| `Keyboard Brightness Up/Down` | Toetsenbordachtergrondverlichting feller/donkerder |
| `Keyboard Backlight` | Bladeren door de niveaus van de toetsenbordachtergrondverlichting |
| `Ctrl + Brightness Up/Down` | Toetsenbordachtergrondverlichting feller/donkerder, op toetsenborden zonder eigen toetsen daarvoor |
| `Mic Mute` | De microfoon dempen |
| `Shift + Mute` | Audio-uitvoer wisselen |
| `Touchpad Toggle` | Het touchpad in- of uitschakelen |
| `Display` key | Bladeren door de werkruimtelay-out |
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
| `Super + X`           | Knippen (niet in terminal)    |
| `Super + V`           | Plakken    |
| `Super + Ctrl + V`           | Klembordbeheerder    |

Deze werken overal, ook in de terminal. Zie [klembord](11-unified-clipboard-history.md).

## Opname

| Sneltoets              | Functie                       |
| ------------------- | ------------------------------ |
| `Print Screen`            | Schermafbeelding                      |
| `Super + Ctrl + Alt + C`            | Schermafbeelding (dezelfde opname, voor toetsenborden zonder Print Screen-toets) |
| `Super + Ctrl + C` | Opnamemenu |
| `Alt + Print Screen`            | Schermopname                     |
| `Super + Shift + Ctrl + Alt + C` | Schermopname zonder audio, het menu overslaan (druk opnieuw om te stoppen) |
| `Super + Print Screen` | Kleurkiezer |
| `Super + Ctrl + Print Screen` | Tekstextractie naar klembord |
| `Super + Alt + [` | Webcam-overlay kleiner maken tijdens het opnemen |
| `Super + Alt + ]` | Webcam-overlay groter maken tijdens het opnemen |
| `Alt + Shift + L` | Huidige URL kopiëren uit webapp of browser |
| `Alt + Shift + D` | De video op de huidige pagina downloaden naar `~/Videos` |
| `Alt + Space` | Dicteren starten/stoppen (vereist _Setup > Defaults > Dictation_) |
| `Right Alt` | Ingedrukt houden om te dicteren (vereist _Setup > Defaults > Dictation_) |

Bij schermopnames vraagt de sneltoets eerst welke audio je wilt, en begint dan met opnemen. Druk er opnieuw op om te stoppen. Zie [schermafbeeldingen en opname](14-screenshots-recording.md) voor de details.

Alle opnameopties zijn ook toegankelijk onder _Trigger > Capture_ in het Omarchy-menu (`Super + Space`).

## Meldingen

| Sneltoets                  | Functie              |
| ----------------------- | --------------------- |
| `Super + ,` | Actie uitvoeren op laatste melding: open hem of druk op zijn enige knop, kies uit zijn opties, of sluit hem als hij er geen heeft  |
| `Super + Shift + ,` | Alle meldingen sluiten |
| `Super + Ctrl + ,` | Meldingen bedienen met het toetsenbord  |
| `Super + Alt + ,` | Laatste melding sluiten  |
| `Super + Shift + Alt + ,` | Meldingsgeschiedenis openen  |
| `Super + Ctrl + Alt + ,` | Meldingen dempen in-/uitschakelen  |

## Stijl

| Sneltoets                  | Functie              |
| ----------------------- | --------------------- |
| `Super + Ctrl + T` | Een nieuw thema kiezen (ook `Super + Ctrl + Shift + Space`) |
| `Super + Ctrl + W` | Achtergrond van thema kiezen (ook `Super + Ctrl + Space`) |
| `Super + Backspace` | Transparantie op een venster in-/uitschakelen |
| `Super + Ctrl + Backspace` | Vierkante verhouding voor één venster in-/uitschakelen |

Voeg je eigen achtergrondafbeeldingen toe met _Install > Style > Background_ in het Omarchy-menu.

Alle stijlopties zijn ook toegankelijk onder _Appearance_ in het Omarchy-menu (`Super + Space`).

## Schakelopties

| Sneltoets                  | Functie              |
| ----------------------- | --------------------- |
| `Super + Ctrl + I` | Vergrendeling bij inactiviteit in-/uitschakelen |
| `Super + Ctrl + Delete` | Laptopscherm in-/uitschakelen |
| `Super + Ctrl + Alt + Delete` | Spiegelen van laptopscherm in-/uitschakelen |
| `Super + Shift + Space` | De bovenbalk in-/uitschakelen  |
| `Shift + Play` | Overschakelen naar volgende mediabron |
| `Super + Shift + Backspace` | Venstertussenruimten in-/uitschakelen |
| `Super + Ctrl + Alt + F` | Volledig scherm-bureaublad in-/uitschakelen (bovenbalk + venstertussenruimten) |

## Herinneringen

| Sneltoets                  | Functie              |
| ----------------------- | --------------------- |
| `Super + Ctrl + R` | Een herinnering instellen  |
| `Super + Ctrl + Alt + R` | Alle herinneringen bekijken  |
| `Super + Ctrl + Shift + R` | Alle herinneringen wissen  |

## Mededelingen

| Sneltoets                  | Functie              |
| ----------------------- | --------------------- |
| `Super + Ctrl + Alt + T` | Tijd weergeven als melding  |
| `Super + Ctrl + Alt + B` | Batterij weergeven als melding  |
| `Super + Ctrl + Alt + W` | Weer als melding in-/uitschakelen  |

## Tmux

De meeste Tmux-sneltoetsen beginnen met de prefix-toets: druk erop, laat los en druk dan op de volgende toets. De prefix is `Ctrl + Space` (`Ctrl + B` werkt ook). Je kunt deze sneltoetsen wijzigen in `~/.config/tmux/tmux.conf`. Zie [terminal](25-terminal.md#tmux) voor wat Tmux is.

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
| `Ctrl + Alt + Shift + Arrows` | Panelen van grootte veranderen |

### Vensters

| Sneltoets                  | Functie              |
| ----------------------- | --------------------- |
| `Prefix + c` | Nieuw venster |
| `Prefix + k` | Venster beëindigen |
| `Prefix + r` | Venster hernoemen |
| `Alt + 1-9` | Naar specifiek venster gaan |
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
| `Prefix + d` | Loskoppelen van sessie |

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

### Tmux-lay-outfuncties

Deze functies moeten binnen een Tmux-sessie worden uitgevoerd. Zie [Tmux-lay-outfuncties](25-terminal.md#tmux-layout-functions) voor hoe elk eruitziet.

| Opdracht | Functie |
| ------- | -------- |
| `tdl <ai> [<second_ai>]` | Dev-lay-out maken met editor, AI en terminal |
| `tdlm <ai> [<second_ai>]` | Dev-lay-out maken per submap |
| `tds` | Dev-vierkant maken met editor, diff-watcher, terminal en opencode |
| `tsl <count> <command>` | Swarm-lay-out met meerdere panelen maken |

## Ghostty Terminal

Ghostty is een van de [terminals](25-terminal.md) die je kunt installeren via _Install > Terminal_ in het Omarchy-menu.

| Sneltoets                  | Functie              |
| ----------------------- | --------------------- |
| `Ctrl + Shift + E` | Nieuwe splitsing eronder |
| `Ctrl + Shift + O` | Nieuwe splitsing ernaast |
| `Ctrl + Alt + Arrows` | Bewegen tussen splitsingen |
| `Super + Ctrl + Shift + Arrows` | Splitsing met 10 regels van grootte veranderen |
| `Super + Ctrl + Shift + Alt + Arrows` | Splitsing met 100 regels van grootte veranderen |
| `Ctrl + Shift + T` | Nieuw tabblad  |
| `Ctrl + Shift + Arrows` | Bewegen tussen tabbladen |
| `Alt + Numbers` | Naar specifiek tabblad gaan |
| `Shift + Pg Up/Down` | Door de geschiedenis scrollen |
| `Ctrl + Left mouse` | Link openen in browser |

## Bestandsbeheerder

| Sneltoets              | Functie                       |
| ------------------- | ------------------------------ |
| `Ctrl + L`            | Naar pad gaan                     |
| `Space`               | Bestand voorvertonen (pijlen navigeren) |
| `Alt + Up`       | Omhoog naar bovenliggende map gaan        |

## Neovim (met lazyvim)

### Navigatie

| Sneltoets                   | Functie                        |
| ------------------------ | ------------------------------- |
| `Space`                    | Opdrachtopties weergeven            |
| `Space Space`              | Bestand openen via fuzzy zoeken      |
| `Space E`                  | Zijbalk in-/uitschakelen                  |
| `Space G G`                | Git-bediening weergeven               |
| `Space S G`                | Bestandsinhoud zoeken             |
| `Ctrl + W W`               | Springen tussen zijbalk en editor |
| `Ctrl + Left/right arrow`  | Grootte van zijbalk aanpassen          |
| `Shift + H`                      | Naar linkse bestandstab gaan             |
| `Shift + L`                      | Naar rechtse bestandstab gaan            |
| `Space B D`                | Bestandstab sluiten                  |

### In de zijbalk

| Sneltoets                   | Functie                        |
| ------------------------ | ------------------------------- |
| `A`                        | Nieuw bestand toevoegen in bovenliggende map      |
| `Shift + A`                | Nieuwe submap toevoegen in bovenliggende map    |
| `D`                        | Gemarkeerde bestand/map verwijderen     |
| `M`                        | Gemarkeerde bestand/map verplaatsen       |
| `R`                        | Gemarkeerde bestand/map hernoemen     |
| `?`                        | Help voor alle opdrachten weergeven      |

[Zie alle Neovim-sneltoetsen die door LazyVim zijn geconfigureerd](https://www.lazyvim.org/keymaps).

## Snelle emoji's

Je kunt `Super + Ctrl + E` gebruiken om een complete emoji-kiezer te tonen die je keuze rechtstreeks typt in de app waarin je zit, of je kunt deze snelle toegangsopties gebruiken. Druk op `Shift + CapsLock`, laat los en typ dan de twee toetsen die volgen.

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
| `Shift + CapsLock M G` |👋 | begroeting |
| `Shift + CapsLock M A` |💪 | arm |
| `Shift + CapsLock M B` |🤯 | blowing |

## Snelle aanvullingen

| Sneltoets       | Aanvulling       |
| ------------ |  ---------- |
| `Shift + CapsLock Space Space` | — (mdash)   |
| `Shift + CapsLock Space N` | Je naam (zoals ingevoerd bij installatie)  |
| `Shift + CapsLock Space E` | Je e-mail (zoals ingevoerd bij installatie)  |

Je kunt er zelf meer toevoegen door `~/.XCompose` te bewerken en vervolgens `omarchy restart xcompose` in de terminal uit te voeren om de wijzigingen te laten overnemen.
