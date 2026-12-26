# Vensters & werkruimtes

Omarchy is een tegelend bureaublad: vensters rangschikken zichzelf om het scherm te vullen in plaats van elkaar te overlappen, en je beweegt ertussen, en tussen werkruimtes (virtuele bureaubladen), vanaf het toetsenbord. Alles in Omarchy gebeurt via het toetsenbord. _ALLES!_

Wanneer het systeem voor het eerst start, krijg je een lege werkruimte met de bovenbalk en de dock, en kun je op een app in de dock klikken of op het Omarchy-logo in de bovenbalk. Maar de snelle manier is om op `Super + Space` te drukken om het Omarchy-menu tevoorschijn te halen, en vanaf hier kun je zo'n beetje alles doen.

![Een lege werkruimte met de bovenbalk erboven en de dock met vastgezette apps eronder](images/navigation-dock.webp)

Maar het Omarchy-menu is niet eens bedoeld als de belangrijkste manier om het systeem meestal te bedienen. Je kunt nog sneller! Alle belangrijkste apps zijn rechtstreeks gebonden aan afzonderlijke sneltoetsen. Je start de terminal met `Super + Return` en een browser met `Super + Shift + Return`. Probeer het een na het ander te doen, en je ziet de magie van Hyprland's tegelen in actie:

![Een browser en een terminal naast elkaar getegeld](images/navigation-browser-terminal.webp)

Druk daarna op `Super + J` om ze op elkaar te stapelen in plaats van naast elkaar:

![De browser op de terminal gestapeld](images/navigation-stacked.webp)

Druk nogmaals op `Super + J` om ze terug te zetten naar hun posities naast elkaar. Probeer dan `Super + Shift + Arrow Right` terwijl je in de browser zit om de vensters te wisselen.

Probeer nu `Super + Shift + T` om de Activity Monitor te starten. Die verschijnt als een zwevend venster, met een titelbalk om hem aan te slepen en knoppen om hem te minimaliseren, maximaliseren, tegelen en sluiten. Elk zwevend venster krijgt er een, waar het ook is. Je kunt hem tegelen met zijn tegelknop of `Super + T` (en druk daar nogmaals op om hem weer zwevend te maken, omdat een getegeld venster geen titelbalk heeft). Druk nu op `Super + Shift + F` om de bestandsbeheerder te openen. Je hebt dan een nette opstelling in vieren:

![Vier getegelde vensters: browser, terminal, activity monitor en bestandsbeheerder](images/navigation-fourway-tiling.webp)

### Rondbewegen

Dit zijn de sneltoetsen die je de hele dag gebruikt. De volledige lijst staat in [sneltoetsen](10-hotkeys.md), en `Super + K` toont hem op het scherm.

| Sneltoets | Functie |
| --- | --- |
| `Super + Arrow` | Verplaats de focus naar het venster in die richting. De cursor beweegt naar het midden ervan, en aan de rand van een scherm gaat de focus door naar de monitor aan die kant |
| `Super + Shift + Arrow` | Wissel het venster met het venster in die richting |
| `Super + 2` | Ga naar de tweede werkruimte |
| `Super + Shift + 2` | Verplaats het venster met focus naar de tweede werkruimte (`Super + Shift + 1` verplaatst het terug) |
| `Super + Shift + Alt + 2` | Verplaats het venster met focus naar de tweede werkruimte zonder ernaartoe te schakelen |
| `Super + W` of `Super + Q` | Sluit het venster |
| `Ctrl + Alt + Delete` | Sluit alle vensters |
| `Super + F` | Volledig scherm |
| `Super + Alt + F` | Volledige breedte, met behoud van de bovenbalk |
| `Super + Ctrl + F` | Volledig scherm binnen het venster (handig voor YouTube!) |

Als je `Super` ingedrukt houdt en met de muis op een venster klikt, kun je herschikken waar het staat. Als je `Super` ingedrukt houdt en de rechtermuisknop gebruikt, kun je het venster vrij van grootte veranderen.

### Meer dan één monitor

Bij meer dan één monitor heeft elke monitor zijn eigen werkruimtes 1 tot en met 10, en de bovenbalk van elke monitor toont zijn eigen werkruimtes en degene die hij weergeeft.

- `Super + 2` gaat naar de tweede werkruimte van de monitor waarop je zit.
- `Super + Tab` doorloopt de werkruimtes op de monitor waarop je zit.
- `Super + Shift + Ctrl + Arrows` verplaatst het venster waarop je zit naar de monitor in die richting, naar de werkruimte die deze weergeeft.
- `Super + Shift + Alt + Arrows` verplaatst de werkruimte waarop je zit naar de monitor in die richting, waar deze hetzelfde nummer krijgt als het vrij is.

Een monitor behoudt zijn werkruimtes wanneer je hem loskoppelt: ze voegen zich bij die van een ander scherm, genummerd na de werkruimtes die dat al heeft, en gaan terug naar hun oude nummers wanneer de monitor terugkeert.

### Dwindle- versus scrollende indeling

De standaardindeling van Omarchy heet dwindle. Deze houdt alle vensters die je op een enkele werkruimte opent te allen tijde zichtbaar, zelfs als ze daarvoor moeten krimpen.

![De dwindle-indeling met drie vensters die één werkruimte delen](images/navigation-dwindle-layout.webp)

Maar je kunt er ook voor kiezen om een werkruimte te veranderen in de scrollende indeling, waarbij vensters naast elkaar op een rij staan, voorbij de zichtbare rand van het scherm. Of je kunt hem zwevend maken, waarbij vensters vrij overlappen en je ze zelf plaatst.

![De scrollende indeling met twee vensters op volledige hoogte en een melding dat de werkruimte-indeling is ingesteld op scrollend](images/navigation-scrolling-layout.webp)

Met `Super + L` maak je een enkele werkruimte zwevend, nogmaals drukken maakt hem scrollend, en een derde keer drukken brengt hem terug naar dwindle. `Super + Alt + L` gaat er de andere kant op doorheen.

De bovenbalk markeert de werkruimte waarop je zit met haar indeling: een vierkant voor dwindle, een driehoek voor zwevend en een cirkel voor scrollend. Klikken op dat teken doorloopt de indeling ook, en hetzelfde doet de schermtoets op laptops die er een hebben.

De keuze geldt per werkruimte, en blijft behouden. Je kunt dus werkruimte 1 op dwindle houden om te browsen en werkruimte 2 op scrollend voor code, en ze komen na een herstart zo terug.

Een venster dat toch al zweeft (een venster dat je met `Super + T` hebt losgemaakt, of een app die altijd zwevend opent) blijft zweven wanneer de werkruimte teruggaat naar tegelen.

### De standaardindeling

Nieuwe werkruimtes, en elke werkruimte waaraan je geen eigen indeling hebt gegeven met `Super + L`, gebruiken de standaardindeling. Kies hem onder _Uiterlijk > Werkruimte-indeling_: Tegelen, Zwevend, of Scrollend. `omarchy hyprland workspace layout default scrolling` stelt hem in vanuit een terminal.

Het wijzigen van de standaardindeling zet elke werkruimte zonder vensters terug naar deze indeling, terwijl een werkruimte met vensters erop de indeling behoudt die ze heeft. Een venster dat naar de dock is geminimaliseerd, telt nog steeds als een venster op de werkruimte die het verliet.

### Zwevende werkruimtes

Een zwevende werkruimte werkt als een traditioneel bureaublad: vensters overlappen, en je verplaatst en schaalt ze zelf. Elk venster krijgt een titelbalk in de kleuren van je thema, met knoppen om te minimaliseren, maximaliseren, tegelen en sluiten.

![Een zwevende werkruimte met overlappende vensters, elk met een titelbalk en knoppen voor minimaliseren, maximaliseren, tegelen en sluiten](images/navigation-floating-workspace.webp)

- Klik op een venster om het naar voren te brengen.
- Verander de grootte vanaf elke rand of hoek.
- Dubbelklik op een titelbalk om het venster te maximaliseren terwijl de bovenbalk in beeld blijft, en nogmaals om zijn oude grootte terug te krijgen.
- `Super + M` minimaliseert ook het venster met focus. Een geminimaliseerd venster wacht in de dock; klik op zijn app om het terug te brengen.

Chrome en andere op Chromium gebaseerde browsers krijgen dezelfde titelbalk, omdat Omarchy ze instelt om de systeemtitelbalk te gebruiken. Een browser die je hebt teruggezet naar zijn eigen frame slaat de titelbalk over en gebruikt in plaats daarvan zijn eigen kop; `Super + Alt + F` maximaliseert hem, en `Super + M` minimaliseert hem.

### De dock

Elke werkruimte heeft een dock, met je vastgezette apps, alles wat draait, en een apps-knop die een raster van elke app opent. `Super + Alt + Space` en _Apps_ in het Omarchy-menu openen dat raster ook. De dock blijft zichtbaar zolang een werkruimte leeg is, en zodra de werkruimte een venster heeft, verbergt hij zich totdat de aanwijzer zijn rand bereikt. Een venster op volledig scherm verbergt hem helemaal.

![De dock weergegeven over twee getegelde vensters, de bestandsbeheerder en Neovim](images/navigation-dock-windows.webp)

![Het apps-raster met een zoekveld en een pictogram voor elke geïnstalleerde app](images/navigation-apps-grid.webp)

| Doe dit | Om te |
| --- | --- |
| Klik op een app | Hem openen, of zijn venster naar voren brengen. Klik nogmaals om door zijn vensters te bladeren |
| Klik met de middelste muisknop op een app | Een nieuw venster openen |
| Klik met de rechtermuisknop op een app | Hem in de dock houden, hem eruit halen, of hem afsluiten |
| Sleep een pictogram over de dock | Hem verplaatsen. Een draaiende app tussen de anderen slepen houdt hem daar |
| Sleep de apps-knop naar een andere rand van het scherm | De dock daarheen verplaatsen |
| Klik met de rechtermuisknop op de apps-knop | _Positie_, _Indeling_, _Zichtbaarheid_ en _Achtergrond_ instellen |
| Klik met de rechtermuisknop op een app in het raster, of druk op `Delete` | Hem verwijderen |

Enkele apps reageren anders op een klik. Files brengt alleen een venster terug van de werkruimte waarop je zit en opent anders een nieuw venster. Terminal en Agent starten altijd een ander venster, hoewel een geminimaliseerd venster eerst terugkomt. Apps die je in de dock houdt, zijn vervaagd zolang ze niet draaien.

Het menu van de apps-knop, _Uiterlijk_ in het Omarchy-menu en commando's in een terminal wijzigen allemaal dezelfde instellingen:

| Instelling | Wat het doet | In het Omarchy-menu | Vanuit een terminal |
| --- | --- | --- | --- |
| _Positie_ | Kiest de rand van het scherm waarop de dock zit | _Uiterlijk > Dock > Positie_ | `omarchy dock position left` |
| _Indeling_ | Stelt [de standaardindeling](#the-default-layout) in | _Uiterlijk > Werkruimte-indeling_ | `omarchy hyprland workspace layout default scrolling` |
| _Zichtbaarheid_ | Houdt de dock altijd aan, laat de eerste app hem verbergen, of houdt hem altijd verborgen | _Uiterlijk > Dock > Zichtbaarheid_ | `omarchy dock visibility always` |
| _Achtergrond_ | Houdt de pictogrammen altijd _Glassy_ of _Clear_ | _Uiterlijk > Dock > Achtergrond_ | `omarchy dock background glassy` |

Tenzij je een achtergrond instelt, staan de pictogrammen kaal op een lege werkruimte, en op een glazige plank die vervaagt wat erachter zit zodra de werkruimte een venster heeft.

Om de dock uit te zetten, gebruik je _Uiterlijk > Dock > Zichtbaarheid > Uitschakelen_ of `omarchy dock visibility off`.

### Vensters groeperen

Een groep is meerdere vensters die één tegel delen, zoals tabbladen. Je groepeert vensters met `Super + G`. Zodra je in een groep zit, behoort elk venster dat je start terwijl die actief is tot de groep. Je kunt tussen deze gegroepeerde vensters bewegen met `Super + Ctrl + Arrow Left/Right` of `Super + Alt + 1/2/3/4` om rechtstreeks in volgorde naar gegroepeerde vensters te gaan.

Je kunt een venster uit de groepering halen met `Super + Alt + G` of de hele groep ontbinden door nogmaals op `Super + G` te drukken. Ten slotte kun je vensters buiten de groep erin verplaatsen met `Super + Alt + Arrows`.

### Vensters losmaken

Je kunt een venster met `Super + O` losmaken uit zijn toewijzing aan de werkruimte. Dat zet het vast als een zwevend venster dat je volgt naar welke werkruimte je ook gaat. Geweldig voor videospelers en dergelijke.

![De activity monitor losgemaakt en zwevend boven twee getegelde vensters](images/navigation-popped-window.webp)

### Scratchpad-werkruimte

Er is een speciale scratchpad-werkruimte op volledige grootte die over de werkruimte heen ligt waarop je je momenteel bevindt. Je opent wat erop staat met `Super + S`, en je plaatst vensters daar met `Super + Alt + S`.

Het werkt goed voor bediening of een terminal waarmee je snel wilt werken zonder de huidige werkruimte te verlaten.

### Quake-console

Ten slotte is er een Quake-console van halve hoogte die naar beneden valt over de werkruimte waarop je je momenteel bevindt. Schakel hem met `Super + the key above Tab` (grave op Amerikaanse indelingen), en plaats een venster daar met `Super + Shift + the key above Tab`.

De eerste keer dat hij opent, start hij je standaard [agent](32-ai.md), of vraagt hij je er een te kiezen als je er nog geen hebt gekozen. Terwijl de console één venster bevat, valt hij naar beneden als een gecentreerd paneel in plaats van de hele schermbreedte te beslaan. Zet er een tweede app op en hij gaat terug naar de volle breedte, zodat de twee ruimte hebben om naast elkaar te zitten.

Om een venster van de scratchpad of de console af te halen, stuur je het rechtstreeks naar een andere werkruimte met bijvoorbeeld `Super + Shift + 1`.

### Het is even wennen!

Het duurt even om te wennen aan het op deze manier navigeren van je bureaublad, maar zodra je dat doet, wordt het moeilijk om terug te gaan naar een traditionele, met de muis bediende bureaubladervaring!
