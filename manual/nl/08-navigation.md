# Vensters en werkruimten

Omarchy is een tegelend bureaublad: vensters schikken zichzelf om het scherm te vullen in plaats van elkaar te overlappen, en je beweegt tussen hen, en tussen werkruimten (virtuele bureaubladen), vanaf het toetsenbord. Alles in Omarchy gebeurt via het toetsenbord. _ALLES!_

Wanneer het systeem voor het eerst start, krijg je een lege werkruimte met de bovenbalk en het dock, en kun je op een app in het dock klikken of op het Omarchy-logo in de bovenbalk. Maar de snelle manier is om `Super + Space` in te drukken om het Omarchy-menu te tonen, en van hieruit kun je zo'n beetje alles doen.

![Een lege werkruimte met de bovenbalk erboven en het dock met vastgezette apps eronder](images/navigation-dock.webp)

Maar het Omarchy-menu is niet eens bedoeld als de belangrijkste manier om het systeem meestal te bedienen. Je kunt nog sneller worden dan dat! Alle belangrijkste apps zijn rechtstreeks gebonden aan afzonderlijke sneltoetsen. Je start de terminal met `Super + Return` en een browser met `Super + Shift + Return`. Probeer het een na het ander te doen, en je ziet de magie van Hyprlands tegelen in actie:

![Een browser en een terminal naast elkaar getegeld](images/navigation-browser-terminal.webp)

Je kunt dan op `Super + J` drukken om ze op elkaar te stapelen in plaats van naast elkaar:

![De browser gestapeld boven op de terminal](images/navigation-stacked.webp)

Druk nogmaals op `Super + J` om ze terug te zetten in hun posities naast elkaar. Probeer dan `Super + Shift + Arrow Right` terwijl je in de browser bent om de vensters te verwisselen.

Probeer nu `Super + Shift + T` om de Activity Monitor te starten. Die verschijnt als een zwevend venster, met een titelbalk om hem aan te slepen en knoppen om hem te minimaliseren, maximaliseren, tegelen en sluiten. Elk zwevend venster krijgt er een, waar het ook is. Je kunt hem tegelen met zijn tegelknop of met `Super + T` (en druk daar nogmaals op om hem weer zwevend te maken, want een getegeld venster heeft geen titelbalk). Druk nu op `Super + Shift + F` om de bestandsbeheerder te openen. Je hebt een nette opstelling in vier richtingen:

![Vier getegelde vensters: browser, terminal, activity monitor en bestandsbeheerder](images/navigation-fourway-tiling.webp)

### Je verplaatsen

Dit zijn de sneltoetsen die je de hele dag gebruikt. De volledige lijst staat in [hotkeys](10-hotkeys.md), en `Super + K` toont hem op het scherm.

| Hotkey | Function |
| --- | --- |
| `Super + Arrow` | Verplaats de focus naar het venster in die richting. De cursor beweegt naar het midden ervan, en aan de rand van een scherm gaat de focus verder naar de monitor aan die kant |
| `Super + Shift + Arrow` | Verwissel het venster met het venster in die richting |
| `Super + 2` | Ga naar de tweede werkruimte |
| `Super + Shift + 2` | Verplaats het gefocuste venster naar de tweede werkruimte (`Super + Shift + 1` verplaatst het terug) |
| `Super + Shift + Alt + 2` | Verplaats het gefocuste venster naar de tweede werkruimte zonder ernaartoe te schakelen |
| `Super + W` or `Super + Q` | Sluit het venster |
| `Ctrl + Alt + Delete` | Sluit alle vensters |
| `Super + F` | Volledig scherm |
| `Super + Alt + F` | Volledige breedte, met behoud van de bovenbalk |
| `Super + Ctrl + F` | Volledig scherm binnen het venster (handig voor YouTube!) |

Als je `Super` ingedrukt houdt en met de muis op een venster klikt, kun je herschikken waar het staat. Als je `Super` ingedrukt houdt en de rechtermuisknop gebruikt, kun je het venster vrij vergroten of verkleinen.

### Meer dan één monitor

Met meer dan één monitor heeft elke monitor zijn eigen werkruimten 1 tot en met 10, en de bovenbalk van elke monitor toont zijn eigen werkruimten en de werkruimte die hij weergeeft.

- `Super + 2` gaat naar de tweede werkruimte van de monitor waarop je bent.
- `Super + Tab` doorloopt de werkruimten op de monitor waarop je bent.
- `Super + Shift + Ctrl + Arrows` verplaatst het venster waarop je bent naar de monitor in die richting, naar de werkruimte die die monitor weergeeft.
- `Super + Shift + Alt + Arrows` verplaatst de werkruimte waarop je bent naar de monitor in die richting, waar hij hetzelfde nummer krijgt als dat vrij is.

Een monitor behoudt zijn werkruimten wanneer je hem loskoppelt: ze voegen zich bij die van een ander scherm, genummerd na de werkruimten die dat scherm al heeft, en keren terug onder hun oude nummers wanneer de monitor terugkomt.

### Dwindle versus scrolling layout

De standaardindeling van Omarchy heet dwindle. Die houdt alle vensters die je op één werkruimte opent te allen tijde zichtbaar, zelfs als hij ze daarvoor moet verkleinen.

![De dwindle-indeling met drie vensters die één werkruimte delen](images/navigation-dwindle-layout.webp)

Maar je kunt er ook voor kiezen om een werkruimte te veranderen in de scrolling-indeling, waarin vensters naast elkaar zijn opgelijnd, voorbij de zichtbare rand van het scherm. Of je kunt er een zwevende werkruimte van maken, waarin vensters vrij overlappen en je ze zelf plaatst.

![De scrolling-indeling met twee vensters over de volledige hoogte en een melding dat de indeling van de werkruimte is ingesteld op scrolling](images/navigation-scrolling-layout.webp)

Met `Super + L` wordt één werkruimte zwevend, nogmaals drukken maakt hem scrolling, en een derde keer drukken brengt hem terug naar dwindle. `Super + Alt + L` doorloopt ze de andere kant op.

De bovenbalk markeert de werkruimte waarop je bent met zijn indeling: een vierkant voor dwindle, een driehoek voor floating en een cirkel voor scrolling. Op dat merkteken klikken doorloopt de indeling ook, en dat doet de schermtoets op laptops die er een hebben ook.

De keuze geldt per werkruimte, en hij blijft behouden. Je kunt werkruimte 1 dus op dwindle houden om te browsen en werkruimte 2 op scrolling voor code, en ze komen na een herstart zo terug.

Een venster dat toch al zweeft (een dat je met `Super + T` hebt losgemaakt, of een app die altijd zwevend opent) blijft zweven wanneer de werkruimte teruggaat naar tegelen.

### De standaardindeling

Nieuwe werkruimten, en alle werkruimten waaraan je met `Super + L` geen eigen indeling hebt gegeven, gebruiken de standaardindeling. Kies hem onder _Appearance > Workspace Layout_: Tiling, Floating of Scrolling. `omarchy hyprland workspace layout default scrolling` stelt hem in vanaf een terminal.

De standaard wijzigen zet elke werkruimte zonder vensters terug naar die indeling, terwijl een werkruimte met vensters de indeling behoudt die hij heeft. Een venster dat naar het dock is geminimaliseerd, telt nog steeds als een venster op de werkruimte die het verliet.

### Zwevende werkruimten

Een zwevende werkruimte werkt als een traditioneel bureaublad: vensters overlappen, en je verplaatst en schaalt ze zelf. Elk venster krijgt een titelbalk in de kleuren van je thema, met knoppen om te minimaliseren, maximaliseren, tegelen en sluiten.

![Een zwevende werkruimte met overlappende vensters, elk met een titelbalk en knoppen om te minimaliseren, maximaliseren, tegelen en sluiten](images/navigation-floating-workspace.webp)

- Klik op een venster om het naar voren te brengen.
- Verander de grootte vanaf elke rand of hoek.
- Dubbelklik op een titelbalk om het venster te maximaliseren terwijl de bovenbalk in beeld blijft, en nogmaals om zijn oude grootte terug te krijgen.
- `Super + M` minimaliseert het gefocuste venster ook. Een geminimaliseerd venster wacht in het dock; klik op zijn app om het terug te brengen.

Chrome en andere op Chromium gebaseerde browsers krijgen dezelfde titelbalk, omdat Omarchy ze zo instelt dat ze de systeemtitelbalk gebruiken. Een browser die je hebt teruggezet naar zijn eigen frame slaat de titelbalk over en gebruikt in plaats daarvan zijn eigen kop; `Super + Alt + F` maximaliseert hem, en `Super + M` minimaliseert hem.

### Het dock

Elke werkruimte heeft een dock, met je vastgezette apps, alles wat draait, en een apps-knop die een raster van elke app opent. `Super + Alt + Space` en _Apps_ in het Omarchy-menu openen dat raster ook. Het dock blijft weg zolang een werkruimte leeg is, en zodra de werkruimte een venster heeft, verbergt het zich totdat de aanwijzer zijn rand bereikt. Een venster op volledig scherm verbergt het helemaal.

![Het dock weergegeven over twee getegelde vensters, de bestandsbeheerder en Neovim](images/navigation-dock-windows.webp)

![Het apps-raster met een zoekveld en een pictogram voor elke geïnstalleerde app](images/navigation-apps-grid.webp)

| Do this | To |
| --- | --- |
| Click an app | Open hem, of breng zijn venster naar voren. Klik nogmaals om door zijn vensters te bladeren |
| Middle-click an app | Open een nieuw venster |
| Right-click an app | Houd hem in het dock, haal hem eruit, of sluit hem af |
| Drag an icon along the dock | Verplaats hem. Een draaiende app tussen de andere slepen houdt hem daar |
| Drag the apps button toward another edge of the screen | Verplaats het dock daarheen |
| Right-click the apps button | Stel _Position_, _Layout_, _Visibility_ en _Background_ in |
| Right-click an app on the grid, or press `Delete` | Verwijder hem |

Een paar apps reageren anders op een klik. Files brengt alleen een venster terug van de werkruimte waarop je bent en opent anders een nieuw venster. Terminal en Agent starten altijd een ander venster, hoewel een geminimaliseerd venster eerst terugkomt. Apps die je in het dock houdt, zijn vervaagd zolang ze niet draaien.

Het menu van de apps-knop, _Appearance_ in het Omarchy-menu en commando's in een terminal veranderen allemaal dezelfde instellingen:

| Setting | What it does | In the Omarchy menu | From a terminal |
| --- | --- | --- | --- |
| _Position_ | Kiest de rand van het scherm waarop het dock staat | _Appearance > Dock > Position_ | `omarchy dock position left` |
| _Layout_ | Stelt [de standaardindeling](#the-default-layout) in | _Appearance > Workspace Layout_ | `omarchy hyprland workspace layout default scrolling` |
| _Visibility_ | Houdt het dock altijd aan, laat de eerste app het verbergen, of houdt het altijd verborgen | _Appearance > Dock > Visibility_ | `omarchy dock visibility always` |
| _Background_ | Houdt de pictogrammen altijd _Glassy_ of _Clear_ | _Appearance > Dock > Background_ | `omarchy dock background glassy` |

Tenzij je een achtergrond instelt, staan de pictogrammen kaal op een lege werkruimte, en op een glazen plank die vervaagt wat erachter zit zodra de werkruimte een venster heeft.

Om het dock uit te zetten, gebruik je _Appearance > Dock > Visibility > Disable_ of `omarchy dock visibility off`.

### Bureaubladpictogrammen

Het bureaublad is kaal zoals het wordt geleverd. _Appearance > Desktop Icons_ plaatst pictogrammen aan de linker- of rechterkant ervan, voor je computer, thuismap, documenten, schijf, netwerk, browser, terminal, instellingen en prullenbak. Dubbelklik op een pictogram om het te openen.

Om er maar een paar te hebben, noem je degene die je wilt, in volgorde:

```bash
omarchy desktop icons left home documents trash
omarchy desktop icons off
```

### Vensters groeperen

Een groep is meerdere vensters die één tegel delen, zoals tabbladen. Je groepeert vensters met `Super + G`. Zodra je in een groep zit, behoort elk venster dat je start terwijl die actief is tot de groep. Je kunt tussen deze gegroepeerde vensters bewegen met `Super + Ctrl + Arrow Left/Right` of met `Super + Alt + 1/2/3/4` om rechtstreeks naar gegroepeerde vensters in volgorde te gaan.

Je kunt een venster uit de groepering halen met `Super + Alt + G` of de hele groep ontbinden door nogmaals op `Super + G` te drukken. Ten slotte kun je vensters buiten de groep erin verplaatsen met `Super + Alt + Arrows`.

### Vensters losmaken

Je kunt een venster met `Super + O` losmaken uit zijn toewijzing aan een werkruimte. Dat zet het vast als een zwevend venster dat je volgt naar welke werkruimte je ook gaat. Geweldig voor videospelers en dergelijke.

![De activity monitor losgemaakt en zwevend boven twee getegelde vensters](images/navigation-popped-window.webp)

### Scratchpad-werkruimte

Er is een speciale scratchpad-werkruimte op volledige grootte die alles overlapt wat op de werkruimte staat waarop je momenteel bent. Je opent wat erop staat met `Super + S`, en je plaatst vensters daar met `Super + Alt + S`.

Het werkt goed voor bedieningselementen of een terminal waarmee je snel wilt werken zonder de huidige werkruimte te verlaten.

### Quake-console

Ten slotte is er een Quake-console van halve hoogte die naar beneden valt over de werkruimte waarop je momenteel bent. Schakel hem met `Super + the key above Tab` (grave op US-indelingen), en plaats een venster daar met `Super + Shift + the key above Tab`.

De eerste keer dat hij opent, start hij een terminal. Als je daar liever je standaard [agent](32-ai.md) hebt, kies je hem onder _Setup > Keyboard > Qconsole_. Machines die zijn geïnstalleerd voordat deze instelling bestond, blijven op de agent staan totdat je hem wijzigt.

Zolang de console één venster bevat, valt hij naar beneden als een gecentreerd paneel in plaats van het scherm te overspannen. Zet er een tweede app op en hij gaat terug naar de volledige breedte, zodat de twee ruimte hebben om naast elkaar te zitten.

Om een venster van het scratchpad of de console af te halen, stuur je het rechtstreeks naar een andere werkruimte met iets als `Super + Shift + 1`.

### Het is even wennen!

Het duurt even om te wennen aan het op deze manier navigeren op je bureaublad, maar zodra je dat doet, wordt het moeilijk om terug te gaan naar een traditionele, muisgestuurde bureaubladervaring!
