# Vensters & Werkruimtes

Omarchy is een tiling-desktop: vensters rangschikken zichzelf om het scherm te vullen in plaats van elkaar te overlappen, en je beweegt ertussen, en tussen werkruimtes (virtuele bureaubladen), vanaf het toetsenbord. Alles in Omarchy gebeurt via het toetsenbord. _ALLES!_

Als het systeem voor het eerst start, krijg je een lege werkruimte met de bovenbalk en het dock, en kun je op een app in het dock klikken of op het Omarchy-logo in de bovenbalk. Maar de snelle manier is om op `Super + Space` te drukken om het Omarchy-menu te tonen, en vanaf hier kun je zo'n beetje alles doen.

![Een lege werkruimte met de bovenbalk boven en het dock met vastgezette apps onder](images/navigation-dock.webp)

Maar het Omarchy-menu is niet eens bedoeld als de belangrijkste manier om het systeem meestal te bedienen. Je kunt nog sneller! Alle belangrijkste apps zijn direct gebonden aan individuele sneltoetsen. Je start de terminal met `Super + Return` en een browser met `Super + Shift + Return`. Probeer het een na het ander te doen, en je zult de magie van de tiling van Hyprland in actie zien:

![Een browser en een terminal naast elkaar getegeld](images/navigation-browser-terminal.webp)

Je kunt dan op `Super + J` drukken om ze op elkaar te stapelen in plaats van naast elkaar:

![De browser gestapeld boven op de terminal](images/navigation-stacked.webp)

Druk opnieuw op `Super + J` om ze terug te zetten naar hun posities naast elkaar. Probeer dan `Super + Shift + Arrow Right` terwijl je in de browser bent om de vensters te wisselen.

Probeer nu `Super + Shift + T` om de Activity Monitor te starten. Die verschijnt als een zwevend venster, met een titelbalk om hem aan te slepen en knoppen om hem te minimaliseren, maximaliseren, tegelen en sluiten. Elk zwevend venster krijgt er een, waar het ook is. Je kunt hem tegelen met zijn tegelknop of `Super + T` (en druk daar opnieuw op om hem weer zwevend te maken, omdat een getegeld venster geen titelbalk heeft). Druk nu op `Super + Shift + F` om de bestandsbeheerder te openen. Je hebt een nette opstelling in vier richtingen:

![Vier getegelde vensters: browser, terminal, Activity Monitor en bestandsbeheerder](images/navigation-fourway-tiling.webp)

### Rondbewegen

Dit zijn de sneltoetsen die je de hele dag zult gebruiken. De volledige lijst staat in [sneltoetsen](10-hotkeys.md), en `Super + K` toont hem op het scherm.

| Sneltoets | Functie |
| --- | --- |
| `Super + Arrow` | Verplaats de focus naar het venster in die richting. De cursor beweegt naar het midden ervan, en aan de rand van een scherm gaat de focus verder naar de monitor aan die kant |
| `Super + Shift + Arrow` | Wissel het venster met het venster in die richting |
| `Super + 2` | Ga naar de tweede werkruimte |
| `Super + Shift + 2` | Verplaats het gefocuste venster naar de tweede werkruimte (`Super + Shift + 1` verplaatst het terug) |
| `Super + Shift + Alt + 2` | Verplaats het gefocuste venster naar de tweede werkruimte zonder ernaartoe te schakelen |
| `Super + W` of `Super + Q` | Sluit het venster |
| `Ctrl + Alt + Delete` | Sluit alle vensters |
| `Super + F` | Volledig scherm |
| `Super + Alt + F` | Volledige breedte, met behoud van de bovenbalk |
| `Super + Ctrl + F` | Volledig scherm binnen het venster (handig voor YouTube!) |

Als je `Super` ingedrukt houdt en met de muis op een venster klikt, kun je herschikken waar het zit. Als je `Super` ingedrukt houdt en de rechtermuisknop gebruikt, kun je het venster vrij vergroten of verkleinen.

### Meer dan één monitor

Met meer dan één monitor heeft elke monitor zijn eigen werkruimtes 1 tot en met 10, en de bovenbalk van elke monitor toont zijn eigen werkruimtes en degene die hij weergeeft.

- `Super + 2` gaat naar de tweede werkruimte van de monitor waarop je je bevindt.
- `Super + Tab` doorloopt de werkruimtes op de monitor waarop je je bevindt.
- `Super + Shift + Ctrl + Arrows` verplaatst het venster waarop je je bevindt naar de monitor in die richting, naar de werkruimte die deze weergeeft.
- `Super + Shift + Alt + Arrows` verplaatst de werkruimte waarop je je bevindt naar de monitor in die richting, waar deze hetzelfde nummer krijgt als het vrij is.

Een monitor behoudt zijn werkruimtes wanneer je hem loskoppelt: ze voegen zich bij een ander scherm, genummerd na degene die het al heeft, en gaan terug onder hun oude nummers wanneer de monitor terugkeert.

### Dwindle vs scrolling-indeling

De standaardindeling van Omarchy heet dwindle. Die houdt alle vensters die je op een enkele werkruimte opent te allen tijde zichtbaar, ook al moet hij ze verkleinen.

![De dwindle-indeling met drie vensters die één werkruimte delen](images/navigation-dwindle-layout.webp)

Maar je kunt er ook voor kiezen om een werkruimte te veranderen in de scrolling-indeling waarbij vensters naast elkaar worden opgesteld, voorbij de zichtbare rand van het scherm. Of je kunt hem zwevend maken, waarbij vensters vrij overlappen en je ze zelf plaatst.

![De scrolling-indeling met twee vensters op volledige hoogte en een melding dat de werkruimte-indeling is ingesteld op scrolling](images/navigation-scrolling-layout.webp)

`Super + L` indrukken maakt een enkele werkruimte zwevend, opnieuw indrukken maakt hem scrolling, en een derde keer indrukken brengt hem terug naar dwindle. `Super + Alt + L` doorloopt ze in de andere richting.

De bovenbalk markeert de werkruimte waarop je je bevindt met zijn indeling: een vierkant voor dwindle, een driehoek voor zwevend en een cirkel voor scrolling. Op dat merkteken klikken doorloopt de indeling ook, en de display-toets op laptops die er een hebben doet dat ook.

De keuze is per werkruimte, en hij blijft. Dus je kunt werkruimte 1 op dwindle houden voor browsen en werkruimte 2 op scrolling voor code, en ze komen na een herstart zo terug.

Een venster dat toch al zweeft (een dat je met `Super + T` hebt losgemaakt, of een app die altijd zwevend opent) blijft zwevend wanneer de werkruimte teruggaat naar tegelen.

### De standaardindeling

Nieuwe werkruimtes, en elke waaraan je geen eigen indeling hebt gegeven met `Super + L`, gebruiken de standaardindeling. Kies hem onder _Appearance > Workspace Layout_: Tiling, Floating of Scrolling. `omarchy hyprland workspace layout default scrolling` stelt hem in vanaf een terminal.

Het wijzigen van de standaard stelt elke werkruimte zonder vensters opnieuw in op hem, terwijl een werkruimte met vensters erop de indeling behoudt die hij heeft. Een venster dat naar het dock is geminimaliseerd telt nog steeds als een venster op de werkruimte die het verliet.

### Zwevende werkruimtes

Een zwevende werkruimte werkt als een traditioneel bureaublad: vensters overlappen, en je verplaatst en schaalt ze zelf. Elk venster krijgt een titelbalk in de kleuren van je thema, met knoppen om te minimaliseren, maximaliseren, tegelen en sluiten.

![Een zwevende werkruimte met overlappende vensters, elk met een titelbalk en knoppen om te minimaliseren, maximaliseren, tegelen en sluiten](images/navigation-floating-workspace.webp)

- Klik op een venster om het naar voren te brengen.
- Wijzig het formaat vanaf elke rand of hoek.
- Dubbelklik op een titelbalk om het venster te maximaliseren terwijl de bovenbalk in beeld blijft, en opnieuw om zijn oude grootte terug te krijgen.
- `Super + M` minimaliseert het gefocuste venster ook. Een geminimaliseerd venster wacht in het dock; klik op zijn app om het terug te brengen.

Chrome en andere op Chromium gebaseerde browsers krijgen dezelfde titelbalk, omdat Omarchy ze instelt om de systeemtitelbalk te gebruiken. Een browser die je hebt teruggeschakeld naar zijn eigen frame slaat de titelbalk over en gebruikt in plaats daarvan zijn eigen kop; `Super + Alt + F` maximaliseert hem, en `Super + M` minimaliseert hem.

### Het dock

Elke werkruimte heeft een dock, met je vastgezette apps, alles wat draait, en een apps-knop die een raster van elke app opent. `Super + Alt + Space` en _Apps_ in het Omarchy-menu openen dat raster ook. Het dock blijft weg terwijl een werkruimte leeg is, en zodra de werkruimte een venster heeft verbergt het zich totdat de aanwijzer zijn rand bereikt. Een venster op volledig scherm verbergt het helemaal.

![Het dock weergegeven over twee getegelde vensters, de bestandsbeheerder en Neovim](images/navigation-dock-windows.webp)

![Het apps-raster met een zoekveld en een pictogram voor elke geïnstalleerde app](images/navigation-apps-grid.webp)

| Doe dit | Om |
| --- | --- |
| Klik op een app | Open hem, of breng zijn venster naar voren. Klik opnieuw om door zijn vensters te bladeren |
| Middenklik op een app | Open een nieuw venster |
| Rechtsklik op een app | Houd hem in het dock, haal hem eruit, of sluit hem af |
| Sleep een pictogram langs het dock | Verplaats hem. Een draaiende app tussen de anderen slepen houdt hem daar |
| Sleep de apps-knop naar een andere rand van het scherm | Verplaats het dock daarheen |
| Rechtsklik op de apps-knop | Stel _Position_, _Layout_, _Visibility_ en _Background_ in |
| Rechtsklik op een app in het raster, of druk op `Delete` | Verwijder hem |

Enkele apps reageren anders op een klik. Files brengt alleen een venster terug van de werkruimte waarop je je bevindt en opent anders een nieuwe. Terminal en Agent starten altijd een ander venster, hoewel een geminimaliseerd venster eerst terugkomt. Apps die je in het dock houdt zijn vervaagd terwijl ze niet draaien.

Het menu van de apps-knop, _Appearance_ in het Omarchy-menu, en commando's in een terminal wijzigen allemaal dezelfde instellingen:

| Instelling | Wat het doet | In het Omarchy-menu | Vanaf een terminal |
| --- | --- | --- | --- |
| _Position_ | Kiest de rand van het scherm waarop het dock zit | _Appearance > Dock > Position_ | `omarchy dock position left` |
| _Layout_ | Stelt [de standaardindeling](#the-default-layout) in | _Appearance > Workspace Layout_ | `omarchy hyprland workspace layout default scrolling` |
| _Visibility_ | Houdt het dock altijd aan, laat de eerste app het verbergen, of houdt het altijd verborgen | _Appearance > Dock > Visibility_ | `omarchy dock visibility always` |
| _Background_ | Houdt de pictogrammen altijd _Glassy_ of _Clear_ | _Appearance > Dock > Background_ | `omarchy dock background glassy` |

Tenzij je een achtergrond instelt, staan de pictogrammen kaal op een lege werkruimte, en op een glazige plank die vervaagt wat erachter ligt zodra de werkruimte een venster heeft.

Om het dock uit te schakelen, gebruik je _Appearance > Dock > Visibility > Disable_ of `omarchy dock visibility off`. Het komt dan alleen tevoorschijn terwijl een venster is geminimaliseerd, zodat je dat venster terug kunt krijgen, tenzij de balk een [vensterlijst of menubalk](09-the-top-bar.md#a-taskbar-or-a-menu-bar) heeft.

### Bureaubladpictogrammen

Het bureaublad is kaal zoals het geleverd wordt. _Appearance > Desktop Icons_ plaatst pictogrammen aan de linker- of rechterkant ervan, voor je computer, thuismap, documenten, schijf, netwerk, browser, terminal, instellingen en prullenbak. Dubbelklik op een om hem te openen.

Om er maar enkele te hebben, noem je degene die je wilt, in volgorde:

```bash
omarchy desktop icons left home documents trash
omarchy desktop icons off
```

### Vensters groeperen

Een groep is meerdere vensters die één tegel delen, zoals tabbladen. Je groepeert vensters met `Super + G`. Zodra je in een groep zit, behoort elk venster dat je start terwijl die actief is tot de groep. Je kunt tussen deze gegroepeerde vensters bewegen met `Super + Ctrl + Arrow Left/Right` of `Super + Alt + 1/2/3/4` om direct naar gegroepeerde vensters in volgorde te gaan.

Je kunt een venster uit de groepering halen met `Super + Alt + G` of de hele groep ontmantelen door opnieuw op `Super + G` te drukken. Ten slotte kun je vensters buiten de groep erin verplaatsen met `Super + Alt + Arrows`.

### Vensters losmaken

Je kunt een venster met `Super + O` losmaken uit zijn toewijzing aan een werkruimte. Dat zet hem vast als een zwevend venster dat je volgt naar welke werkruimte je ook gaat. Perfect voor videospelers en dergelijke.

![De Activity Monitor losgemaakt en zwevend boven twee getegelde vensters](images/navigation-popped-window.webp)

### Scratchpad-werkruimte

Er is een speciale scratchpad-werkruimte op volledige grootte die over de werkruimte heen ligt waarop je je momenteel bevindt. Je opent wat erop staat met `Super + S`, en je plaatst vensters daar met `Super + Alt + S`.

Het werkt goed voor bedieningselementen of een terminal waarmee je snel wilt werken zonder de huidige werkruimte te verlaten.

### Quake-console

Ten slotte is er een Quake-console van halve hoogte die naar beneden valt over welke werkruimte je je ook bevindt. Schakel hem met `Super + the key above Tab` (grave bij US-indelingen), en plaats een venster daar met `Super + Shift + the key above Tab`.

De eerste keer dat hij opent, start hij een terminal. Als je daar liever je standaard [agent](32-ai.md) hebt, kies hem dan onder _Setup > Keyboard > Qconsole_. Machines die zijn geïnstalleerd voordat deze instelling bestond blijven op de agent totdat je hem wijzigt.

Terwijl de console een enkel venster bevat, valt hij naar beneden als een gecentreerd paneel in plaats van het scherm te overspannen. Zet er een tweede app op en hij gaat terug naar de volledige breedte, zodat de twee ruimte hebben om naast elkaar te zitten.

Om een venster van hetzij de scratchpad hetzij de console te verplaatsen, stuur je hem direct naar een andere werkruimte met iets als `Super + Shift + 1`.

### Het vergt even wennen!

Het duurt even om te wennen aan het navigeren op je bureaublad op deze manier, maar zodra je dat doet, zal het moeilijk zijn om terug te gaan naar een traditionele muisgestuurde bureaubladervaring!
