# Vensters en werkruimten

Omarchy is een tiling-bureaublad: vensters schikken zich zo dat ze het scherm vullen in plaats van elkaar te overlappen, en je beweegt ertussen, en tussen werkruimten (virtuele bureaubladen), vanaf het toetsenbord. Alles in Omarchy gebeurt via het toetsenbord. _ALLES!_

De snelste manier om het te leren is Omi het je te laten tonen: kies _Leren > Rondleiding met Omi_ in het Omarchy-menu, of klik op de melding die je krijgt bij een nieuwe installatie. Ze opent een paar apps, verplaatst ze, en laat je daarna zelf de sneltoetsen proberen. Het duurt een paar minuten, zet je geluid aan als het gedempt is, en stopt met `Super + D`.

Wanneer het systeem voor het eerst start, krijg je een lege werkruimte met de bovenbalk en het dock, en kun je op een app in het dock klikken of op het Omarchy-logo in de bovenbalk. Maar de snelle manier is om op `Super + Space` te drukken om het Omarchy-menu te tonen, en van hieruit kun je zo ongeveer alles doen.

![Een lege werkruimte met de bovenbalk erboven en het dock met vastgezette apps eronder](images/navigation-dock.webp)

Maar het Omarchy-menu is niet eens bedoeld als de belangrijkste manier om het systeem meestal te bedienen. Je kunt nog sneller! Alle belangrijkste apps zijn direct aan afzonderlijke sneltoetsen gekoppeld. Je start de terminal met `Super + Return` en een browser met `Super + Shift + Return`. Probeer ze na elkaar te doen, en je ziet de magie van de tiling van Hyprland in actie:

![Een browser en een terminal naast elkaar getegeld](images/navigation-browser-terminal.webp)

Je kunt daarna op `Super + J` drukken om ze op elkaar te stapelen in plaats van naast elkaar:

![De browser gestapeld bovenop de terminal](images/navigation-stacked.webp)

Druk opnieuw op `Super + J` om ze terug te zetten naar hun posities naast elkaar. Probeer daarna `Super + Shift + Arrow Right` terwijl je in de browser bent om de vensters te verwisselen.

Probeer nu `Super + Shift + T` om de Activity Monitor te starten. Die verschijnt als een zwevend venster, met een titelbalk om hem aan te slepen en knoppen om hem te minimaliseren, maximaliseren, tegelen en sluiten. Elk zwevend venster krijgt er een, waar het ook is. Je kunt hem tegelen met zijn tegelknop of met `Super + T` (en druk daar opnieuw op om hem weer zwevend te maken, want een getegeld venster heeft geen titelbalk). Druk nu op `Super + Shift + F` om de bestandsbeheerder te openen. Je krijgt een nette opstelling in vieren:

![Vier getegelde vensters: browser, terminal, Activity Monitor en bestandsbeheerder](images/navigation-fourway-tiling.webp)

### Je verplaatsen

Dit zijn de sneltoetsen die je de hele dag zult gebruiken. De volledige lijst staat in [sneltoetsen](10-hotkeys.md), en `Super + K` toont hem op het scherm.

| Sneltoets | Functie |
| --- | --- |
| `Super + Arrow` | Verplaats de focus naar het venster in die richting. De cursor beweegt naar het midden ervan, en aan de rand van een scherm gaat de focus verder naar de monitor aan die kant |
| `Super + Shift + Arrow` | Verwissel het venster met het venster in die richting |
| `Super + 2` | Ga naar de tweede werkruimte |
| `Super + Shift + 2` | Verplaats het gefocuste venster naar de tweede werkruimte (`Super + Shift + 1` verplaatst het terug) |
| `Super + Shift + Alt + 2` | Verplaats het gefocuste venster naar de tweede werkruimte zonder ernaartoe over te schakelen |
| `Super + W` of `Super + Q` | Sluit het venster |
| `Ctrl + Alt + Delete` | Sluit alle vensters |
| `Super + F` | Volledig scherm |
| `Super + Alt + F` | Volledige breedte, met behoud van de bovenbalk |
| `Super + Ctrl + F` | Volledig scherm binnen het venster (handig voor YouTube!) |

Als je `Super` ingedrukt houdt en met de muis op een venster klikt, kun je herschikken waar het staat. Als je `Super` ingedrukt houdt en de rechtermuisknop gebruikt, kun je het venster vrij van grootte veranderen.

### Meer dan één monitor

Bij meer dan één monitor heeft elke monitor zijn eigen werkruimten 1 tot en met 10, en de bovenbalk van elke monitor toont zijn eigen werkruimten en degene die hij weergeeft.

- `Super + 2` gaat naar de tweede werkruimte van de monitor waarop je je bevindt.
- `Super + Tab` doorloopt de werkruimten op de monitor waarop je je bevindt.
- `Super + Shift + Ctrl + Arrows` verplaatst het venster waarin je je bevindt naar de monitor in die richting, naar de werkruimte die die weergeeft.
- `Super + Shift + Alt + Arrows` verplaatst de werkruimte waarin je je bevindt naar de monitor in die richting, waar ze hetzelfde nummer krijgt als dat vrij is.

Een monitor behoudt zijn werkruimten wanneer je hem loskoppelt: ze voegen zich bij die van een ander scherm, genummerd na degene die dat al heeft, en keren terug onder hun oude nummers wanneer de monitor terugkomt.

### Dwindle-layout versus scrollende layout

De standaardlayout van Omarchy heet dwindle. Die houdt alle vensters die je op één werkruimte opent te allen tijde zichtbaar, zelfs als hij ze daarvoor moet verkleinen.

![De dwindle-layout met drie vensters die één werkruimte delen](images/navigation-dwindle-layout.webp)

Maar je kunt er ook voor kiezen om van een werkruimte de scrollende layout te maken, waarbij vensters naast elkaar worden opgelijnd, voorbij de zichtbare rand van het scherm. Of je kunt er een zwevende van maken, waarbij vensters vrij overlappen en je ze zelf plaatst.

![De scrollende layout met twee vensters over de volle hoogte en een melding dat de layout van de werkruimte is ingesteld op scrollend](images/navigation-scrolling-layout.webp)

Met `Super + L` maak je één werkruimte zwevend, nogmaals drukken maakt hem scrollend, en een derde keer drukken brengt hem terug naar dwindle. `Super + Alt + L` doorloopt ze in de andere richting.

De bovenbalk markeert de werkruimte waarop je je bevindt met haar layout: een vierkant voor dwindle, een driehoek voor zwevend en een cirkel voor scrollend. Klikken op die markering doorloopt de layout ook, en de schermtoets op laptops die er een hebben doet hetzelfde.

De keuze geldt per werkruimte, en ze blijft behouden. Zo kun je werkruimte 1 op dwindle houden om te browsen en werkruimte 2 op scrollend voor code, en ze komen na een herstart zo terug.

Een venster dat toch al zweeft (een dat je met `Super + T` hebt losgemaakt, of een app die altijd zwevend opent) blijft zweven wanneer de werkruimte teruggaat naar tegelen.

### De standaardlayout

Nieuwe werkruimten, en alle waaraan je met `Super + L` geen eigen layout hebt gegeven, gebruiken de standaardlayout. Kies hem onder _Uiterlijk > Layout van werkruimte_: Tegelen, Zwevend of Scrollend. `omarchy hyprland workspace layout default scrolling` stelt hem in vanuit een terminal.

Het wijzigen van de standaard stelt elke werkruimte zonder vensters daarop in, terwijl een werkruimte met vensters erop de layout behoudt die ze heeft. Een venster dat naar het dock is geminimaliseerd, telt nog steeds als een venster op de werkruimte die het verliet.

### Zwevende werkruimten

Een zwevende werkruimte werkt als een traditioneel bureaublad: vensters overlappen, en je verplaatst en schaalt ze zelf. Elk venster krijgt een titelbalk in de kleuren van je thema, met knoppen om te minimaliseren, maximaliseren, tegelen en sluiten.

![Een zwevende werkruimte met overlappende vensters, elk met een titelbalk en knoppen om te minimaliseren, maximaliseren, tegelen en sluiten](images/navigation-floating-workspace.webp)

- Klik op een venster om het naar voren te brengen.
- Verander de grootte vanaf elke rand of hoek.
- Dubbelklik op een titelbalk om het venster te maximaliseren terwijl de bovenbalk in beeld blijft, en nogmaals om de oude grootte terug te krijgen.
- `Super + M` minimaliseert het gefocuste venster ook. Een geminimaliseerd venster wacht in het dock; klik op zijn app om het terug te brengen.

Chrome en andere op Chromium gebaseerde browsers krijgen dezelfde titelbalk, omdat Omarchy ze instelt om de systeemtitelbalk te gebruiken. Een browser die je hebt teruggezet naar zijn eigen frame slaat de titelbalk over en gebruikt in plaats daarvan zijn eigen kop; `Super + Alt + F` maximaliseert hem, en `Super + M` minimaliseert hem.

### Het dock

Elke werkruimte heeft een dock, met je vastgezette apps, alles wat draait, en een apps-knop die een raster van elke app opent. `Super + Alt + Space` en _Apps_ in het Omarchy-menu openen dat raster ook. Het dock blijft in beeld terwijl een werkruimte leeg is, en zodra de werkruimte een venster heeft, verbergt het zich totdat de aanwijzer de rand ervan bereikt. Een venster op volledig scherm verbergt het helemaal.

![Het dock weergegeven over twee getegelde vensters, de bestandsbeheerder en Neovim](images/navigation-dock-windows.webp)

![Het apps-raster met een zoekveld en een pictogram voor elke geïnstalleerde app](images/navigation-apps-grid.webp)

| Doe dit | Om |
| --- | --- |
| Klik op een app | Open haar, of breng haar venster naar voren. Klik nogmaals om door haar vensters te bladeren |
| Middenklik op een app | Open een nieuw venster |
| Rechtsklik op een app | Houd haar in het dock, haal haar eruit, of sluit haar af |
| Sleep een pictogram langs het dock | Verplaats het. Een draaiende app tussen de andere slepen houdt haar daar |
| Sleep de apps-knop naar een andere rand van het scherm | Verplaats het dock daarnaartoe |
| Rechtsklik op de apps-knop | Stel _Positie_, _Layout_, _Zichtbaarheid_ en _Achtergrond_ in |
| Rechtsklik op een app in het raster, of druk op `Delete` | Haal haar van het systeem |

Een paar apps reageren anders op een klik. Files brengt alleen een venster terug van de werkruimte waarop je je bevindt en opent anders een nieuw venster. Terminal en Agent starten altijd een ander venster, al komt een geminimaliseerd venster eerst terug. Apps die je in het dock houdt, zijn vervaagd terwijl ze niet draaien.

Het menu van de apps-knop, _Uiterlijk_ in het Omarchy-menu en commando's in een terminal veranderen allemaal dezelfde instellingen:

| Instelling | Wat ze doet | In het Omarchy-menu | Vanuit een terminal |
| --- | --- | --- | --- |
| _Positie_ | Kiest de rand van het scherm waaraan het dock zit | _Uiterlijk > Dock > Positie_ | `omarchy dock position left` |
| _Layout_ | Stelt [de standaardlayout](#the-default-layout) in | _Uiterlijk > Layout van werkruimte_ | `omarchy hyprland workspace layout default scrolling` |
| _Zichtbaarheid_ | Houdt het dock altijd aan, laat de eerste app het verbergen, of houdt het altijd verborgen | _Uiterlijk > Dock > Zichtbaarheid_ | `omarchy dock visibility always` |
| _Achtergrond_ | Houdt de pictogrammen altijd _Glassy_ of _Clear_ | _Uiterlijk > Dock > Achtergrond_ | `omarchy dock background glassy` |

Tenzij je een achtergrond instelt, staan de pictogrammen kaal op een lege werkruimte, en op een glazige plank die vervaagt wat erachter zit zodra de werkruimte een venster heeft.

Om het dock uit te zetten, gebruik je _Uiterlijk > Dock > Zichtbaarheid > Uitschakelen_ of `omarchy dock visibility off`. Het komt dan alleen tevoorschijn terwijl een venster is geminimaliseerd, zodat je dat venster terug kunt halen, tenzij de balk een [vensterlijst of menubalk](09-the-top-bar.md#a-taskbar-or-a-menu-bar) heeft.

### Bureaubladpictogrammen

Het bureaublad is kaal zoals het wordt geleverd. _Uiterlijk > Bureaubladpictogrammen_ plaatst pictogrammen aan de linker- of rechterkant ervan, voor je computer, thuismap, documenten, schijf, netwerk, browser, terminal, instellingen en prullenbak. Dubbelklik op een om het te openen.

Om er slechts enkele te hebben, noem je degene die je wilt, in volgorde:

```bash
omarchy desktop icons left home documents trash
omarchy desktop icons off
```

### Vensters groeperen

Een groep bestaat uit meerdere vensters die één tegel delen, zoals tabbladen. Je groepeert vensters met `Super + G`. Zodra je in een groep zit, hoort elk venster dat je start terwijl die actief is bij de groep. Je kunt tussen deze gegroepeerde vensters bewegen met `Super + Ctrl + Arrow Left/Right` of `Super + Alt + 1/2/3/4` om direct naar gegroepeerde vensters in volgorde te gaan.

Je kunt een venster uit de groepering halen met `Super + Alt + G` of de hele groep ontbinden door opnieuw op `Super + G` te drukken. Ten slotte kun je vensters buiten de groep erin verplaatsen met `Super + Alt + Arrows`.

### Vensters losmaken

Je kunt een venster met `Super + O` uit zijn toewijzing aan een werkruimte losmaken. Dat zet het vast als een zwevend venster dat je volgt naar welke werkruimte je ook gaat. Handig voor videospelers en dergelijke.

![De Activity Monitor losgemaakt en zwevend boven twee getegelde vensters](images/navigation-popped-window.webp)

### Scratchpad-werkruimte

Er is een speciale scratchpad-werkruimte op volledige grootte die over de werkruimte heen ligt waarop je je momenteel bevindt. Je opent wat erop staat met `Super + S`, en je plaatst er vensters met `Super + Alt + S`.

Ze werkt goed voor bedieningselementen of een terminal waarmee je snel wilt werken zonder de huidige werkruimte te verlaten.

### Quake-console

Ten slotte is er een Quake-console van halve hoogte die over de werkruimte heen valt waarop je je momenteel bevindt. Schakel haar in en uit met `Super + the key above Tab` (grave op US-indelingen), en plaats er een venster met `Super + Shift + the key above Tab`.

De eerste keer dat ze opent, start ze een terminal. Als je daar liever je standaard [agent](32-ai.md) hebt, kies die dan onder _Instellingen > Toetsenbord > Qconsole_. Machines die zijn geïnstalleerd voordat deze instelling bestond, blijven op de agent staan totdat je het verandert.

Terwijl de console één venster bevat, valt ze naar beneden als een gecentreerd paneel in plaats van het scherm te overspannen. Zet er een tweede app op en ze gaat terug naar de volledige breedte, zodat de twee ruimte hebben om naast elkaar te zitten.

Om een venster van de scratchpad of de console af te halen, stuur je het rechtstreeks naar een andere werkruimte met bijvoorbeeld `Super + Shift + 1`.

### Het vergt even wennen!

Het duurt even om te wennen aan het op deze manier navigeren op je bureaublad, maar als je het eenmaal gewend bent, wordt het moeilijk om terug te gaan naar een traditionele, muisgestuurde bureaubladervaring!
