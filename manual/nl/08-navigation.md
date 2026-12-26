# Vensters & werkruimten

Omarchy is een tegelbureaublad: vensters schikken zichzelf om het scherm te vullen in plaats van elkaar te overlappen, en je beweegt ertussen, en tussen werkruimten (virtuele bureaubladen), vanaf het toetsenbord. Alles in Omarchy gebeurt via het toetsenbord. _ALLES!_

Als het systeem voor het eerst start, krijg je een lege werkruimte met de bovenbalk en het dock, en je kunt klikken op een app in het dock of op het Omarchy-logo in de bovenbalk. Maar de snelle manier is om `Super + Space` in te drukken om het Omarchy-menu te tonen, en van hieruit kun je bijna alles doen.

![Een lege werkruimte met de bovenbalk erboven en het dock met vastgezette apps eronder](images/navigation-dock.webp)

Maar het Omarchy-menu is niet eens bedoeld als de belangrijkste manier om het systeem meestal te bedienen. Je kunt sneller dan dat! Alle belangrijkste apps zijn rechtstreeks gebonden aan afzonderlijke sneltoetsen. Je start de terminal met `Super + Return` en een browser met `Super + Shift + Return`. Probeer het een na het ander te doen, en je ziet de magie van Hyprland's tegelwerk in actie:

![Een browser en een terminal naast elkaar betegeld](images/navigation-browser-terminal.webp)

Je kunt dan op `Super + J` drukken om ze op elkaar te stapelen in plaats van naast elkaar:

![De browser op de terminal gestapeld](images/navigation-stacked.webp)

Druk nogmaals op `Super + J` om ze terug te brengen naar hun posities naast elkaar. Probeer vervolgens `Super + Shift + Arrow Right` terwijl je in de browser bent om de vensters te wisselen.

Probeer nu `Super + Shift + T` om de Activity Monitor te starten. Die verschijnt als een zwevend venster, met een titelbalk om hem aan te slepen en knoppen om hem te minimaliseren, maximaliseren, tegelen en sluiten. Elk zwevend venster krijgt er een, waar het ook is. Je kunt het tegelen met de tegelknop of `Super + T` (en druk daar nogmaals op om het weer zwevend te maken, aangezien een betegeld venster geen titelbalk heeft). Druk nu op `Super + Shift + F` om de bestandsbeheerder te openen. Je hebt dan een nette opstelling in vieren:

![Vier betegelde vensters: browser, terminal, activity monitor en bestandsbeheerder](images/navigation-fourway-tiling.webp)

### Rondbewegen

Dit zijn de sneltoetsen die je de hele dag zult gebruiken. De volledige lijst staat in [sneltoetsen](10-hotkeys.md), en `Super + K` toont hem op het scherm.

| Sneltoets | Functie |
| --- | --- |
| `Super + Arrow` | Verplaats de focus naar het venster in die richting. De cursor beweegt naar het midden ervan, en aan de rand van een scherm gaat de focus door naar de monitor aan die kant |
| `Super + Shift + Arrow` | Wissel het venster met het venster in die richting |
| `Super + 2` | Ga naar de tweede werkruimte |
| `Super + Shift + 2` | Verplaats het gefocuste venster naar de tweede werkruimte (`Super + Shift + 1` verplaatst het terug) |
| `Super + Shift + Alt + 2` | Verplaats het gefocuste venster naar de tweede werkruimte zonder ernaartoe te schakelen |
| `Super + W` or `Super + Q` | Sluit het venster |
| `Ctrl + Alt + Delete` | Sluit alle vensters |
| `Super + F` | Volledig scherm |
| `Super + Alt + F` | Volledige breedte, met behoud van de bovenbalk |
| `Super + Ctrl + F` | Volledig scherm binnen het venster (goed voor YouTube!) |

Als je `Super` ingedrukt houdt en met de muis op een venster klikt, kun je het herpositioneren waar het zit. Als je `Super` ingedrukt houdt en de rechtermuisknop gebruikt, kun je het venster vrij van formaat veranderen.

### Meer dan één monitor

Bij meer dan één monitor heeft elke monitor zijn eigen werkruimten 1 tot en met 10, en de bovenbalk van elke monitor toont zijn eigen werkruimten en degene die hij weergeeft.

- `Super + 2` gaat naar de tweede werkruimte van de monitor waarop je je bevindt.
- `Super + Tab` doorloopt de werkruimten op de monitor waarop je je bevindt.
- `Super + Shift + Ctrl + Arrows` verplaatst het venster waarop je je bevindt naar de monitor in die richting, naar de werkruimte die deze weergeeft.
- `Super + Shift + Alt + Arrows` verplaatst de werkruimte waarop je je bevindt naar de monitor in die richting, waar deze hetzelfde nummer krijgt als het vrij is.

Een monitor behoudt zijn werkruimten wanneer je hem loskoppelt: ze sluiten zich aan bij die van een ander scherm, genummerd na de werkruimten die dat al heeft, en gaan terug naar hun oude nummers wanneer de monitor terugkeert.

### Dwindle vs. schuivende indeling

Omarchy's standaardindeling heet dwindle. Die houdt alle vensters die je op een enkele werkruimte opent te allen tijde zichtbaar, zelfs als hij ze daarvoor moet verkleinen.

![De dwindle-indeling met drie vensters die één werkruimte delen](images/navigation-dwindle-layout.webp)

Maar je kunt er ook voor kiezen om van een werkruimte de schuivende indeling te maken, waar vensters naast elkaar worden opgelijnd, voorbij de zichtbare rand van het scherm. Of je kunt er een zwevende van maken, waar vensters vrij overlappen en je ze zelf plaatst.

![De schuivende indeling met twee vensters van volledige hoogte en een melding dat de indeling van de werkruimte is ingesteld op schuivend](images/navigation-scrolling-layout.webp)

Door op `Super + L` te drukken wordt een enkele werkruimte zwevend, nogmaals drukken maakt hem schuivend, en een derde keer drukken brengt hem terug naar dwindle. `Super + Alt + L` doorloopt ze de andere kant op.

De bovenbalk markeert de werkruimte waarop je je bevindt met zijn indeling: een vierkant voor dwindle, een driehoek voor zwevend, en een cirkel voor schuivend. Klikken op dat teken doorloopt de indeling ook, en zo doet de weergavetoets dat ook op laptops die er een hebben.

De keuze geldt per werkruimte, en hij blijft behouden. Dus kun je werkruimte 1 op dwindle houden om te browsen en werkruimte 2 op schuivend voor code, en ze komen na een herstart zo terug.

Een venster dat toch al zweeft (een dat je hebt uitgeklapt met `Super + T`, of een app die altijd zwevend opent) blijft zweven wanneer de werkruimte teruggaat naar tegelen.

### De standaardindeling

Nieuwe werkruimten, en alle waaraan je geen eigen indeling hebt gegeven met `Super + L`, gebruiken de standaardindeling. Kies hem onder _Appearance > Workspace Layout_: Tiling, Floating, or Scrolling. `omarchy hyprland workspace layout default scrolling` stelt hem in vanaf een terminal.

Het wijzigen van de standaard stelt elke werkruimte zonder vensters opnieuw daarop in, terwijl een werkruimte met vensters erop de indeling behoudt die hij heeft. Een venster dat naar het dock is geminimaliseerd telt nog steeds als een venster op de werkruimte die het verliet.

### Zwevende werkruimten

Een zwevende werkruimte werkt als een traditioneel bureaublad: vensters overlappen, en je verplaatst en schaalt ze zelf. Elk venster krijgt een titelbalk in de kleuren van je thema, met knoppen om te minimaliseren, maximaliseren, tegelen en sluiten.

![Een zwevende werkruimte met overlappende vensters, elk met een titelbalk en knoppen om te minimaliseren, maximaliseren, tegelen en sluiten](images/navigation-floating-workspace.webp)

- Klik op een venster om het naar voren te brengen.
- Wijzig het formaat vanaf elke rand of hoek.
- Dubbelklik op een titelbalk om het venster te maximaliseren terwijl de bovenbalk in zicht blijft, en nogmaals om het oude formaat terug te krijgen.
- `Super + M` minimaliseert het gefocuste venster ook. Een geminimaliseerd venster wacht in het dock; klik op zijn app om het terug te brengen.

Chrome en andere op Chromium gebaseerde browsers krijgen dezelfde titelbalk, omdat Omarchy ze instelt om de systeemtitelbalk te gebruiken. Een browser die je hebt teruggezet naar zijn eigen frame slaat de titelbalk over en gebruikt in plaats daarvan zijn eigen kop; `Super + Alt + F` maximaliseert hem, en `Super + M` minimaliseert hem.

### Het dock

Elke werkruimte heeft een dock, met je vastgezette apps, alles wat draait, en een apps-knop die een raster van elke app opent. `Super + Alt + Space` en _Apps_ in het Omarchy-menu openen dat raster ook. Het dock blijft zichtbaar terwijl een werkruimte leeg is, en zodra de werkruimte een venster heeft, verbergt het zich totdat de aanwijzer zijn rand bereikt. Een venster op volledig scherm verbergt het helemaal.

![Het dock weergegeven over twee betegelde vensters, de bestandsbeheerder en Neovim](images/navigation-dock-windows.webp)

![Het apps-raster met een zoekveld en een pictogram voor elke geïnstalleerde app](images/navigation-apps-grid.webp)

| Doe dit | Om te |
| --- | --- |
| Klik op een app | Open hem, of breng zijn venster naar voren. Klik nogmaals om door zijn vensters te bladeren |
| Klik met de middelste muisknop op een app | Open een nieuw venster |
| Klik met de rechtermuisknop op een app | Houd hem in het dock, haal hem eruit, of sluit hem af |
| Sleep een pictogram over het dock | Verplaats het. Een draaiende app tussen de andere slepen houdt hem daar |
| Sleep de apps-knop naar een andere rand van het scherm | Verplaats het dock daarheen |
| Klik met de rechtermuisknop op de apps-knop | Stel _Position_, _Layout_, _Visibility_ en _Background_ in |
| Klik met de rechtermuisknop op een app in het raster, of druk op `Delete` | Verwijder hem |

Enkele apps reageren anders op een klik. Files brengt alleen een venster terug van de werkruimte waarop je je bevindt en opent anders een nieuwe. Terminal en Agent starten altijd een ander venster, hoewel een geminimaliseerd venster eerst terugkomt. Apps die je in het dock houdt zijn vervaagd terwijl ze niet draaien.

Het menu van de apps-knop, _Appearance_ in het Omarchy-menu, en opdrachten in een terminal wijzigen allemaal dezelfde instellingen:

| Instelling | Wat het doet | In het Omarchy-menu | Vanuit een terminal |
| --- | --- | --- | --- |
| _Position_ | Bepaalt de rand van het scherm waar het dock zit | _Appearance > Dock > Position_ | `omarchy dock position left` |
| _Layout_ | Stelt [de standaardindeling](#the-default-layout) in | _Appearance > Workspace Layout_ | `omarchy hyprland workspace layout default scrolling` |
| _Visibility_ | Houdt het dock altijd aan, laat de eerste app het verbergen, of houdt het altijd verborgen | _Appearance > Dock > Visibility_ | `omarchy dock visibility always` |
| _Background_ | Houdt de pictogrammen altijd _Glassy_ of _Clear_ | _Appearance > Dock > Background_ | `omarchy dock background glassy` |

Tenzij je een achtergrond instelt, staan de pictogrammen kaal op een lege werkruimte, en op een glazen plank die vervaagt wat erachter zit zodra de werkruimte een venster heeft.

Om het dock uit te zetten, gebruik _Appearance > Dock > Visibility > Disable_ of `omarchy dock visibility off`.

### Bureaubladpictogrammen

Het bureaublad is kaal zoals het komt. _Appearance > Desktop Icons_ plaatst pictogrammen aan de linker- of rechterkant ervan, voor je computer, thuismap, documenten, schijf, netwerk, browser, terminal, instellingen en prullenbak. Dubbelklik er een om hem te openen.

Om er maar enkele van te hebben, noem je de gewenste, in volgorde:

```bash
omarchy desktop icons left home documents trash
omarchy desktop icons off
```

### Vensters groeperen

Een groep is meerdere vensters die één tegel delen, zoals tabbladen. Je groepeert vensters met `Super + G`. Zodra je in een groep zit, behoort elk venster dat je start terwijl die actief is tot de groep. Je kunt tussen deze gegroepeerde vensters bewegen met `Super + Ctrl + Arrow Left/Right` of `Super + Alt + 1/2/3/4` om rechtstreeks naar gegroepeerde vensters in volgorde te gaan.

Je kunt een venster uit de groepering halen met `Super + Alt + G` of de hele groep ontbinden door nogmaals op `Super + G` te drukken. Tot slot kun je vensters buiten de groep erin verplaatsen met `Super + Alt + Arrows`.

### Vensters uitklappen

Je kunt een venster uit zijn werkruimtetoewijzing klappen met `Super + O`. Dat zet het vast als een zwevend venster dat je volgt naar welke werkruimte je ook gaat. Geweldig voor videospelers en dergelijke.

![De activity monitor uitgeklapt en zwevend boven twee betegelde vensters](images/navigation-popped-window.webp)

### Scratchpad-werkruimte

Er is een speciale scratchpad-werkruimte op volledige grootte die over de werkruimte waar je je momenteel op bevindt heen legt. Je opent wat erop staat met `Super + S`, en je plaatst vensters daar met `Super + Alt + S`.

Hij werkt goed voor bedieningselementen of een terminal waarmee je snel wilt werken zonder de huidige werkruimte te verlaten.

### Quake-console

Tot slot is er een Quake-console van halve hoogte die naar beneden valt over de werkruimte waar je je momenteel op bevindt. Schakel hem met `Super + the key above Tab` (grave op Amerikaanse indelingen), en plaats een venster daar met `Super + Shift + the key above Tab`.

De eerste keer dat hij opent, start hij je standaard [agent](32-ai.md), of vraagt hij je er een te kiezen als je er nog geen hebt gekozen. Terwijl de console een enkel venster bevat, valt hij naar beneden als een gecentreerd paneel in plaats van het scherm te overspannen. Zet er een tweede app op en hij gaat terug naar de volledige breedte, zodat de twee ruimte hebben om naast elkaar te zitten.

Om een venster van de scratchpad of de console af te verplaatsen, stuur je het rechtstreeks naar een andere werkruimte met zoiets als `Super + Shift + 1`.

### Het vergt even wennen!

Het duurt even om te wennen aan het navigeren op je bureaublad als dit, maar zodra je dat doet, zal het moeilijk zijn om terug te gaan naar een traditionele muisgestuurde bureaubladervaring!
