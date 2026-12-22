# Vensters & werkruimtes

Omarchy is een tegelende desktop: vensters schikken zichzelf om het scherm te vullen in plaats van elkaar te overlappen, en je beweegt ertussen, en tussen werkruimtes (virtuele desktops), vanaf het toetsenbord. Alles in Omarchy gebeurt via het toetsenbord. _ALLES!_

Wanneer het systeem voor het eerst start, krijg je een lege werkruimte met de bovenbalk en het dock, en je kunt op een app in het dock of op het Omarchy-logo in de bovenbalk klikken. Maar de snelle manier is om `Super + Space` in te drukken om het Omarchy-menu tevoorschijn te halen, en van hieruit kun je zo ongeveer alles doen.

![Een lege werkruimte met de bovenbalk erboven en het dock met vastgezette apps eronder](images/navigation-dock.webp)

Maar het Omarchy-menu is niet eens bedoeld als de belangrijkste manier om het systeem meestal te bedienen. Je kunt nog sneller worden dan dat! Alle belangrijkste apps zijn rechtstreeks gebonden aan afzonderlijke sneltoetsen. Je start de terminal met `Super + Return` en een browser met `Super + Shift + Return`. Probeer het een na het ander te doen, en je ziet de magie van het tegelen van Hyprland in actie:

![Een browser en een terminal naast elkaar getegeld](images/navigation-browser-terminal.webp)

Je kunt vervolgens op `Super + J` drukken om ze boven op elkaar te stapelen in plaats van naast elkaar:

![De browser gestapeld boven op de terminal](images/navigation-stacked.webp)

Druk opnieuw op `Super + J` om ze terug te zetten in hun posities naast elkaar. Probeer vervolgens `Super + Shift + Arrow Right` terwijl je in de browser bent om de vensters te wisselen.

Probeer nu `Super + Shift + T` om Activity Monitor te starten. Die verschijnt als een zwevend venster, met een titelbalk om hem aan te slepen en knoppen om hem te minimaliseren, maximaliseren, tegelen en sluiten. Elk zwevend venster krijgt er een, waar het ook is. Je kunt het tegelen met zijn tegelknop of `Super + T` (en druk daar opnieuw op om het weer zwevend te maken, omdat een getegeld venster geen titelbalk heeft). Druk nu op `Super + Shift + F` om het bestandsbeheer te openen. Je krijgt een nette opstelling in vieren:

![Vier getegelde vensters: browser, terminal, Activity Monitor en bestandsbeheer](images/navigation-fourway-tiling.webp)

### Je verplaatsen

Dit zijn de sneltoetsen die je de hele dag gebruikt. De volledige lijst staat in [sneltoetsen](10-hotkeys.md), en `Super + K` toont hem op het scherm.

| Sneltoets | Functie |
| --- | --- |
| `Super + Arrow` | Verplaats de focus naar het venster in die richting. De cursor beweegt naar het midden ervan, en aan de rand van een scherm gaat de focus verder naar de monitor aan die kant |
| `Super + Shift + Arrow` | Wissel het venster met het venster in die richting |
| `Super + 2` | Ga naar de tweede werkruimte |
| `Super + Shift + 2` | Verplaats het venster met focus naar de tweede werkruimte (`Super + Shift + 1` verplaatst het terug) |
| `Super + Shift + Alt + 2` | Verplaats het venster met focus naar de tweede werkruimte zonder ernaartoe te schakelen |
| `Super + W` of `Super + Q` | Sluit het venster |
| `Ctrl + Alt + Delete` | Sluit alle vensters |
| `Super + F` | Volledig scherm |
| `Super + Alt + F` | Volledige breedte, met behoud van de bovenbalk |
| `Super + Ctrl + F` | Volledig scherm binnen het venster (goed voor YouTube!) |

Als je `Super` ingedrukt houdt en met de muis op een venster klikt, kun je herschikken waar het staat. Als je `Super` ingedrukt houdt en de rechtermuisknop gebruikt, kun je het venster vrij van grootte veranderen.

### Meer dan één monitor

Met meer dan één monitor heeft elke monitor zijn eigen werkruimtes 1 tot en met 10, en de bovenbalk van elke monitor toont zijn eigen werkruimtes en degene die hij weergeeft.

- `Super + 2` gaat naar de tweede werkruimte van de monitor waarop je je bevindt.
- `Super + Tab` doorloopt de werkruimtes op de monitor waarop je je bevindt.
- `Super + Shift + Ctrl + Arrows` verplaatst het venster waarin je je bevindt naar de monitor in die richting, naar de werkruimte die deze weergeeft.
- `Super + Shift + Alt + Arrows` verplaatst de werkruimte waarin je je bevindt naar de monitor in die richting, waar deze hetzelfde nummer krijgt als het vrij is.

Een monitor behoudt zijn werkruimtes wanneer je hem loskoppelt: ze sluiten aan bij die van een ander scherm, genummerd na degene die dat al heeft, en gaan terug onder hun oude nummers wanneer de monitor terugkeert.

### Dwindle vs scrollende indeling

De standaardindeling van Omarchy heet dwindle. Deze houdt alle vensters die je op een enkele werkruimte opent te allen tijde zichtbaar, zelfs als ze daarvoor moeten worden verkleind.

![De dwindle-indeling met drie vensters die één werkruimte delen](images/navigation-dwindle-layout.webp)

Maar je kunt er ook voor kiezen om een werkruimte te veranderen in de scrollende indeling, waarbij vensters naast elkaar worden opgesteld, voorbij de zichtbare rand van het scherm. Of je kunt er een zwevende van maken, waarbij vensters vrij overlappen en je ze zelf plaatst.

![De scrollende indeling met twee vensters over de volledige hoogte en een melding dat de indeling van de werkruimte is ingesteld op scrollend](images/navigation-scrolling-layout.webp)

Door op `Super + L` te drukken wordt een enkele werkruimte zwevend, door er opnieuw op te drukken wordt hij scrollend, en een derde druk brengt hem terug naar dwindle. `Super + Alt + L` doorloopt ze de andere kant op.

De bovenbalk markeert de werkruimte waarop je je bevindt met zijn indeling: een vierkant voor dwindle, een driehoek voor zwevend, en een cirkel voor scrollend. Klikken op dat teken doorloopt de indeling ook, en dat geldt ook voor de schermtoets op laptops die er een hebben.

De keuze geldt per werkruimte, en hij blijft. Dus je kunt werkruimte 1 op dwindle houden om te browsen en werkruimte 2 op scrollend voor code, en ze komen na een herstart zo terug.

Een venster dat toch al zweeft (een dat je met `Super + T` hebt laten zweven, of een app die altijd zwevend opent) blijft zwevend wanneer de werkruimte teruggaat naar tegelen.

### De standaardindeling

Nieuwe werkruimtes, en elke waaraan je geen eigen indeling hebt gegeven met `Super + L`, gebruiken de standaardindeling. Kies hem onder _Uiterlijk > Indeling werkruimte_: Tegelend, Zwevend of Scrollend. `omarchy hyprland workspace layout default scrolling` stelt hem in vanuit een terminal.

Het veranderen van de standaard stelt elke werkruimte zonder vensters daarop terug in, terwijl een met vensters erop de indeling behoudt die hij heeft. Een venster dat naar het dock is geminimaliseerd, telt nog steeds als een venster op de werkruimte die het verliet.

### Zwevende werkruimtes

Een zwevende werkruimte werkt als een traditionele desktop: vensters overlappen, en je verplaatst en schaalt ze zelf. Elk venster krijgt een titelbalk in de kleuren van je thema, met knoppen om te minimaliseren, maximaliseren, tegelen en sluiten.

![Een zwevende werkruimte met overlappende vensters, elk met een titelbalk en knoppen om te minimaliseren, maximaliseren, tegelen en sluiten](images/navigation-floating-workspace.webp)

- Klik op een venster om het naar voren te brengen.
- Verander de grootte vanaf elke rand of hoek.
- Dubbelklik op een titelbalk om het venster te maximaliseren terwijl de bovenbalk in beeld blijft, en opnieuw om zijn oude grootte terug te krijgen.
- `Super + M` minimaliseert ook het venster met focus. Een geminimaliseerd venster wacht in het dock; klik op zijn app om het terug te brengen.

Chrome en andere op Chromium gebaseerde browsers krijgen dezelfde titelbalk, omdat Omarchy ze zo instelt dat ze de systeemtitelbalk gebruiken. Een browser die je terug hebt geschakeld naar zijn eigen frame slaat de titelbalk over en gebruikt in plaats daarvan zijn eigen kop; `Super + Alt + F` maximaliseert hem, en `Super + M` minimaliseert hem.

### Het dock

Elke werkruimte heeft een dock, met je vastgezette apps, alles wat draait, en een apps-knop die een rooster van elke app opent. `Super + Alt + Space` en _Apps_ in het Omarchy-menu openen dat rooster ook. Het dock blijft weg zolang een werkruimte leeg is, en zodra de werkruimte een venster heeft, verbergt het zich totdat de aanwijzer zijn rand bereikt. Een venster op volledig scherm verbergt het helemaal.

![Het dock weergegeven over twee getegelde vensters, het bestandsbeheer en Neovim](images/navigation-dock-windows.webp)

![Het apps-rooster met een zoekveld en een pictogram voor elke geïnstalleerde app](images/navigation-apps-grid.webp)

| Doe dit | Om |
| --- | --- |
| Klik op een app | Open hem, of breng zijn venster naar voren. Klik opnieuw om door zijn vensters te doorlopen |
| Klik met de middelste muisknop op een app | Open een nieuw venster |
| Klik met de rechtermuisknop op een app | Houd hem in het dock, haal hem eruit, of sluit hem af |
| Sleep een pictogram langs het dock | Verplaats het. Een draaiende app tussen de andere slepen houdt hem daar |
| Sleep de apps-knop naar een andere rand van het scherm | Verplaats het dock daarheen |
| Klik met de rechtermuisknop op de apps-knop | Stel _Positie_, _Indeling_, _Zichtbaarheid_ en _Achtergrond_ in |
| Klik met de rechtermuisknop op een app op het rooster, of druk op `Delete` | Verwijder hem |

Een paar apps reageren anders op een klik. Files brengt alleen een venster terug van de werkruimte waarop je je bevindt en opent anders een nieuw. Terminal en Agent starten altijd een ander venster, hoewel een geminimaliseerd venster eerst terugkomt. Apps die je in het dock houdt, zijn vervaagd zolang ze niet draaien.

Het menu van de apps-knop, _Uiterlijk_ in het Omarchy-menu, en opdrachten in een terminal veranderen allemaal dezelfde instellingen:

| Instelling | Wat het doet | In het Omarchy-menu | Vanuit een terminal |
| --- | --- | --- | --- |
| _Positie_ | Kiest de rand van het scherm waarop het dock staat | _Uiterlijk > Dock > Dockpositie_ | `omarchy dock position left` |
| _Indeling_ | Stelt [de standaardindeling](#the-default-layout) in | _Uiterlijk > Indeling werkruimte_ | `omarchy hyprland workspace layout default scrolling` |
| _Zichtbaarheid_ | Houdt het dock altijd aan, laat de eerste app het verbergen, of houdt het altijd verborgen | _Uiterlijk > Dock > Dockzichtbaarheid_ | `omarchy dock visibility always` |
| _Achtergrond_ | Houdt de pictogrammen altijd _Glazig_ of _Helder_ | _Uiterlijk > Dock > Dockachtergrond_ | `omarchy dock background glassy` |

Tenzij je een achtergrond instelt, staan de pictogrammen kaal op een lege werkruimte, en op een glazige plank die vervaagt wat erachter zit zodra de werkruimte een venster heeft.

Om het dock uit te schakelen, gebruik je _Uiterlijk > Dock > Dockzichtbaarheid > Dock uitschakelen_ of `omarchy dock visibility off`.

### Vensters groeperen

Een groep is meerdere vensters die één tegel delen, zoals tabbladen. Je groepeert vensters met `Super + G`. Zodra je in een groep zit, zal elk venster dat je start terwijl die actief is tot de groep behoren. Je kunt tussen deze gegroepeerde vensters bewegen met `Super + Ctrl + Arrow Left/Right` of `Super + Alt + 1/2/3/4` om rechtstreeks in volgorde naar gegroepeerde vensters te gaan.

Je kunt een venster uit de groepering halen met `Super + Alt + G` of de hele groep ontmantelen door opnieuw op `Super + G` te drukken. Ten slotte kun je vensters buiten de groep erin verplaatsen met `Super + Alt + Arrows`.

### Vensters laten uitspringen

Je kunt een venster uit zijn toewijzing aan een werkruimte laten springen met `Super + O`. Dat zet het vast als een zwevend venster dat je volgt naar welke werkruimte je ook gaat. Geweldig voor videospelers en dergelijke.

![Activity Monitor uitgesprongen en zwevend boven twee getegelde vensters](images/navigation-popped-window.webp)

### Scratchpad-werkruimte

Er is een speciale scratchpad-werkruimte op volledige grootte die over de werkruimte waar je je momenteel bevindt heen ligt. Je krijgt toegang tot wat erop staat met `Super + S`, en je plaatst vensters daar met `Super + Alt + S`.

Het werkt goed voor bedieningselementen of een terminal waarmee je snel wilt werken zonder de huidige werkruimte te verlaten.

### Quake-console

Ten slotte is er een Quake-console met halve hoogte die naar beneden valt over welke werkruimte je je momenteel ook bevindt. Schakel hem met `Super + the key above Tab` (accent grave op Amerikaanse indelingen), en plaats een venster daar met `Super + Shift + the key above Tab`.

De eerste keer dat hij opent, start hij je standaard [agent](32-ai.md), of vraagt hij je er een te kiezen als je er nog geen hebt gekozen. Terwijl de console een enkel venster bevat, valt hij naar beneden als een gecentreerd paneel in plaats van het scherm te overspannen. Zet er een tweede app op en hij gaat terug naar de volledige breedte, zodat de twee ruimte hebben om naast elkaar te zitten.

Om een venster van hetzij de scratchpad hetzij de console af te halen, stuur je het rechtstreeks naar een andere werkruimte met iets als `Super + Shift + 1`.

### Het is even wennen!

Het duurt even om te wennen aan het op deze manier navigeren op je desktop, maar als je het eenmaal doet, zal het moeilijk zijn om terug te gaan naar een traditionele, met de muis bestuurde desktopervaring!
