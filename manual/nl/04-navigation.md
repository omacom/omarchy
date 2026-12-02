# Navigatie

Alles in Omarchy gebeurt via het toetsenbord — _ALLES!_ Wanneer het systeem voor het eerst start, kun je letterlijk niets met alleen de muis. Maar je kunt op `Super + Space` drukken om het Omarchy Menu te onthullen en van hieruit kun je zo ongeveer alles doen.

Maar het Omarchy-menu is niet eens bedoeld als de belangrijkste manier om het systeem meestal te bedienen. We kunnen sneller dan dat! Alle belangrijkste toepassingen zijn rechtstreeks gebonden aan individuele sneltoetsen. Je start de terminal met `Super + Return` en een browser met `Super + Shift + Return`. Probeer het een na het ander te doen, en je zult de magie van Hyprland's tiling in actie zien:

 ![navigation-browser-terminal](images/navigation-browser-terminal.webp)

Je kunt dan op `Super + J` drukken om ze op elkaar te stapelen in plaats van naast elkaar:

 ![navigation-stacked](images/navigation-stacked.webp)

Druk opnieuw op `Super + J` om ze terug te zetten naar hun posities naast elkaar. Probeer dan `Super + Shift + Arrow Right` terwijl je in de browser bent om de vensters te verwisselen.

Probeer nu `Super + Shift + T` om de Activity-monitor te starten. Die verschijnt als een zwevend venster, met een titelbalk om het aan te slepen en knoppen om het te minimaliseren, maximaliseren, tegelen en sluiten. Elk zwevend venster krijgt er een, waar het ook is. Je kunt het tegelen met zijn tegelknop of `Super + T` (en druk daar opnieuw op om het weer zwevend te maken, omdat een getegeld venster geen titelbalk heeft). Druk nu op `Super + Shift + F` om de bestandsbeheerder te openen. Je hebt een nette opstelling in vier richtingen:

 ![navigation-fourway-tiling](images/navigation-fourway-tiling.webp)

Je navigeert tussen het venster dat je actief wilt hebben met `Super + Arrow`. Dit wisselt de focus en verplaatst de cursor naar het midden van de nieuwe toepassing. Aan de rand van een scherm gaat het door naar de monitor aan die kant.

Als je op `Super + Shift + 2` drukt, verplaats je de huidige gefocuste toepassing naar de tweede werkruimte. `Super + Shift + 1` verplaatst hem terug. (En `Super + Shift + Alt + 2` verplaatst de huidige gefocuste toepassing naar de tweede werkruimte zonder ernaartoe te schakelen).

Bij meer dan één monitor heeft elke monitor zijn eigen werkruimtes 1 tot en met 10. `Super + 2` gaat naar de tweede werkruimte van de monitor waarop je je bevindt, en de bovenbalk van elke monitor toont zijn eigen werkruimtes en degene die hij weergeeft. `Super + Tab` doorloopt de werkruimtes op de monitor waarop je je bevindt. `Super + Shift + Ctrl + Arrows` verplaatst het venster waarop je je bevindt naar de monitor in die richting, naar de werkruimte die deze weergeeft, en `Super + Shift + Alt + Arrows` verplaatst de werkruimte waarop je je bevindt naar de monitor in die richting, waar deze hetzelfde nummer krijgt als dat vrij is. Een monitor behoudt zijn werkruimtes wanneer je hem loskoppelt: ze sluiten zich aan bij die van een ander scherm, genummerd na degene die dat al heeft, en gaan terug onder hun oude nummers wanneer de monitor terugkeert.

Als je `Super` ingedrukt houdt en met de muis op een venster klikt, kun je herschikken waar het staat. Als je `Super` ingedrukt houdt en de rechtermuisknop gebruikt, kun je het venster vrij van grootte veranderen.

Je sluit een venster met `Super + W` of `Super + Q` (en sluit alle vensters met `Ctrl + Alt + Delete`).

Je kunt ook volledig scherm gaan met `Super + F` of zelfs alleen volledige breedte (met behoud van de bovenbalk) met `Super + Alt + F` of volledig scherm binnen een venster met `Super + Ctrl + F` (goed voor YouTube!).

### Dwindle vs scrolling-layout

De standaardlayout van Omarchy heet dwindle. Deze houdt alle vensters die je op een enkele werkruimte opent te allen tijde zichtbaar, zelfs als hij ze daarvoor moet verkleinen.

 ![navigation-dwindle-layout](images/navigation-dwindle-layout.webp)

Maar je kunt er ook voor kiezen om een werkruimte in de scrolling-layout te veranderen, waar vensters naast elkaar worden opgelijnd, voorbij de zichtbare rand van het scherm. Of je kunt hem floating maken, waar vensters vrij overlappen en je ze zelf plaatst.

Op `Super + L` drukken maakt een enkele werkruimte floating, er nogmaals op drukken maakt hem scrolling, en een derde keer drukken brengt hem terug naar dwindle. `Super + Alt + L` doorloopt ze de andere kant op. Een venster dat toch al zweeft — een dat je eruit hebt laten springen met `Super + T`, of een app die altijd floating opent — blijft floating wanneer de werkruimte teruggaat naar tiling. De bovenbalk markeert de werkruimte waarop je je bevindt met zijn layout: een vierkant voor dwindle, een driehoek voor floating en een cirkel voor scrolling. Klikken op die markering doorloopt de layout ook, en dat doet de schermtoets op laptops die er een hebben ook.

 ![navigation-scrolling-layout](images/navigation-scrolling-layout.webp)

De keuze is per werkruimte, en hij blijft. Dus je kunt werkruimte 1 op dwindle houden om te browsen en werkruimte 2 op scrolling voor code, en ze komen na een herstart zo terug.

Als je de scrolling-layout als standaard wilt gebruiken, kun je dat instellen in `~/.config/hypr/looknfeel.lua`:

```lua
hl.config({
  general = {
    layout = "scrolling",
  },
})
```

### Zwevende werkruimtes

Een floating werkruimte werkt als een traditioneel bureaublad: vensters overlappen, en je verplaatst en schaalt ze zelf. Elk venster krijgt een titelbalk in de kleuren van je thema, met knoppen om te minimaliseren, maximaliseren, tegelen en sluiten. `Super + M` minimaliseert het gefocuste venster ook. Een geminimaliseerd venster wacht in het dock; klik op zijn app om het terug te brengen. Klik op een venster om het naar voren te brengen. Verander zijn grootte vanaf elke rand of hoek. Dubbelklik op een titelbalk om het venster te maximaliseren terwijl de bovenbalk in beeld blijft, en nogmaals om zijn oude grootte terug te krijgen. Chrome en andere op Chromium gebaseerde browsers, Disks en Document Viewer slaan de titelbalk over en gebruiken in plaats daarvan hun eigen kop; `Super + Alt + F` maximaliseert ze, en `Super + M` minimaliseert ze.

Elke werkruimte heeft een dock, met je vastgezette apps, alles wat draait, en een raster van elke app achter de apps-knop, die `Super + Alt + Space` en _Apps_ in het Omarchy-menu ook openen. Klik met rechts op een app in het raster, of druk op `Delete`, om hem te deïnstalleren. Klik op een app om hem te openen, of om zijn venster naar voren te brengen; klik nogmaals om door zijn vensters te bladeren. Files brengt alleen een venster terug van de werkruimte waarop je je bevindt en opent anders een nieuwe, en Terminal en Agent starten altijd een andere, hoewel een geminimaliseerd venster eerst terugkomt. Klikken met de middelste muisknop opent een nieuw venster. Sleep een pictogram langs het dock om het te verplaatsen; een draaiende app tussen de anderen in slepen houdt hem daar. Klik met rechts om een app in het dock te houden, hem eruit te halen of hem af te sluiten. Het dock blijft in beeld zolang een werkruimte leeg is, en zodra de werkruimte een venster heeft, verbergt het zich totdat de aanwijzer zijn rand bereikt. Een venster in volledig scherm verbergt het helemaal. Sleep de apps-knop naar een andere rand van het scherm om het dock daarheen te verplaatsen. Klik er met rechts op voor _Position_, om een rand te kiezen, _Layout_, om de standaardlayout in te stellen zoals _Appearance > Workspace Layout_ doet, en _Visibility_, om het dock altijd aan te houden, het door de eerste app te laten verbergen, of het altijd verborgen te houden. `omarchy dock visibility always` stelt dat in vanaf een terminal. De pictogrammen staan op een glazen plank die vervaagt wat erachter zit; _Background > Clear_ in hetzelfde menu laat ze in plaats daarvan kaal, net als _Appearance > Dock > Dock Background > Clear Dock_ en `omarchy dock background none` doen. De positie staat ook onder _Appearance > Dock > Dock Position_, en `omarchy dock position left` stelt hem in vanaf een terminal. Apps die je in het dock houdt zijn vervaagd zolang ze niet draaien. Om het dock uit te zetten, gebruik je _Appearance > Dock > Dock Visibility > Disable Dock_ of `omarchy dock visibility off`.

Nieuwe werkruimtes, en elke waaraan je geen eigen layout hebt gegeven met `Super + L`, gebruiken de standaardlayout. Het wijzigen van de standaard zet elke werkruimte zonder vensters terug naar deze, terwijl een met vensters erop de layout behoudt die hij heeft. Een venster dat naar het dock is geminimaliseerd telt nog steeds als een venster op de werkruimte die het verliet. Kies hem onder _Appearance > Workspace Layout_: Tiling, Floating of Scrolling. `omarchy hyprland workspace layout default scrolling` stelt hem in vanaf een terminal.

### Vensters groeperen

Vensters kunnen worden gegroepeerd met `Super + G`. Zodra je in een groep zit, behoort elk venster dat je start terwijl die actief is tot de groep. Je kunt tussen deze gegroepeerde vensters bewegen met `Super + Ctrl + Arrow Left/Right` of `Super + Alt + 1/2/3/4` om rechtstreeks naar gegroepeerde vensters in volgorde te gaan.

Je kunt een venster uit de groepering halen met `Super + Alt + G` of de hele groep ontbinden door nogmaals op `Super + G` te drukken. Ten slotte kun je vensters buiten de groep erin verplaatsen met `Super + Alt + Arrows`.

### Vensters laten uitspringen

Je kunt een venster uit zijn werkruimtetoewijzing laten springen met `Super + O`. Dat zet het vast als een zwevend venster dat je volgt naar welke werkruimte je ook gaat. Geweldig voor videospelers en dergelijke.

 ![navigation-popped-window](images/navigation-popped-window.webp)

### Scratchpad-werkruimte

Er is een speciale scratchpad-werkruimte op volledige grootte die over de werkruimte heen ligt waarop je je momenteel bevindt. Je opent wat erop staat met `Super + S`, en je plaatst vensters daar met `Super + Alt + S`.

Het werkt goed voor bedieningselementen of een terminal waarmee je snel wilt werken zonder de huidige werkruimte te verlaten.

### Quake-console

Ten slotte is er een Quake-console van halve hoogte die naar beneden valt over de werkruimte waarop je je momenteel bevindt. Schakel hem in en uit met `Super + the key above Tab` (grave op US-layouts), en plaats een venster daar met `Super + Shift + the key above Tab`.

De eerste keer dat hij opent, start hij je standaardagent, of vraagt hij je er een te kiezen als je er nog geen hebt gekozen. Zolang de console één enkel venster bevat, valt hij naar beneden als een gecentreerd paneel in plaats van het scherm te overspannen. Zet er een tweede app op en hij gaat terug naar de volledige breedte, zodat de twee ruimte hebben om naast elkaar te staan.

Om een venster van de scratchpad of de console af te halen, stuur je het rechtstreeks naar een andere werkruimte met iets als `Super + Shift + 1`.

### Het is even wennen!

Het duurt even om te wennen aan het op deze manier navigeren op je bureaublad, maar zodra je dat doet, wordt het moeilijk om terug te gaan naar een traditionele muisgestuurde bureaubladervaring!
