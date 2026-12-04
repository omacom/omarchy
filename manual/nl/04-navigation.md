# Navigatie

Alles in Omarchy gebeurt via het toetsenbord — _ALLES!_ Als het systeem voor het eerst start, kun je letterlijk niets doen met alleen de muis. Maar je kunt op `Super + Space` drukken om het Omarchy Menu tevoorschijn te halen, en van hieruit kun je zo'n beetje alles doen.

Maar het Omarchy-menu is niet eens bedoeld als de belangrijkste manier om het systeem meestal te bedienen. We kunnen sneller dan dat! Alle belangrijkste applicaties zijn direct aan afzonderlijke sneltoetsen gebonden. Je start de terminal met `Super + Return` en een browser met `Super + Shift + Return`. Probeer het een na het ander te doen, en je ziet de magie van de tiling van Hyprland in actie:

 ![navigation-browser-terminal](images/navigation-browser-terminal.webp)

Vervolgens kun je op `Super + J` drukken om ze boven elkaar te stapelen in plaats van naast elkaar:

 ![navigation-stacked](images/navigation-stacked.webp)

Druk nogmaals op `Super + J` om ze terug te zetten op hun posities naast elkaar. Probeer dan `Super + Shift + Arrow Right` terwijl je in de browser bent om de vensters te verwisselen.

Probeer nu `Super + Shift + T` om de Activity monitor te starten. Die verschijnt als een zwevend venster, met een titelbalk om hem aan te verslepen en knoppen om hem te minimaliseren, te maximaliseren, te tegelen en te sluiten. Elk zwevend venster krijgt er een, waar het ook is. Je kunt hem tegelen met zijn tegelknop of met `Super + T` (en druk daar nogmaals op om hem weer zwevend te maken, want een getegeld venster heeft geen titelbalk). Druk nu op `Super + Shift + F` om de bestandsbeheerder te openen. Je krijgt een nette opstelling in vier delen:

 ![navigation-fourway-tiling](images/navigation-fourway-tiling.webp)

Je navigeert tussen de vensters waarvan je wilt dat het actief is met `Super + Arrow`. Daarmee wissel je de focus en verplaats je de cursor naar het midden van de nieuwe applicatie. Aan de rand van een scherm gaat het verder naar de monitor aan die kant.

Als je op `Super + Shift + 2` drukt, verplaats je de applicatie met de huidige focus naar de tweede werkruimte. `Super + Shift + 1` verplaatst hem terug. (En `Super + Shift + Alt + 2` verplaatst de applicatie met de huidige focus naar de tweede werkruimte zonder ernaartoe te wisselen).

Met meer dan één monitor heeft elke monitor zijn eigen werkruimtes 1 tot en met 10. `Super + 2` gaat naar de tweede werkruimte van de monitor waarop je je bevindt, en de bovenste balk van elke monitor toont zijn eigen werkruimtes en degene die hij weergeeft. `Super + Tab` doorloopt de werkruimtes op de monitor waarop je je bevindt. `Super + Shift + Ctrl + Arrows` verplaatst het venster waarop je je bevindt naar de monitor in die richting, naar de werkruimte die deze weergeeft, en `Super + Shift + Alt + Arrows` verplaatst de werkruimte waarop je je bevindt naar de monitor in die richting, waar deze hetzelfde nummer krijgt als dat vrij is. Een monitor behoudt zijn werkruimtes als je hem loskoppelt: ze sluiten aan bij die van een ander scherm, genummerd na de werkruimtes die dat al heeft, en gaan terug naar hun oude nummers als de monitor terugkeert.

Als je `Super` ingedrukt houdt en met de muis op een venster klikt, kun je de positie ervan opnieuw indelen. Als je `Super` ingedrukt houdt en de rechtermuisknop gebruikt, kun je het formaat van het venster vrij aanpassen.

Je sluit een venster met `Super + W` of `Super + Q` (en sluit alle vensters met `Ctrl + Alt + Delete`).

Je kunt ook naar volledig scherm gaan met `Super + F` of zelfs alleen naar volledige breedte (met behoud van de bovenste balk) met `Super + Alt + F` of naar volledig scherm binnen een venster met `Super + Ctrl + F` (handig voor YouTube!).

### Dwindle versus scrolling-layout

De standaardlayout van Omarchy heet dwindle. Deze houdt alle vensters die je op één werkruimte opent te allen tijde zichtbaar, zelfs als hij ze daarvoor kleiner moet maken.

 ![navigation-dwindle-layout](images/navigation-dwindle-layout.webp)

Maar je kunt er ook voor kiezen om van een werkruimte de scrolling-layout te maken, waarbij vensters naast elkaar worden opgelijnd, voorbij de zichtbare rand van het beeldscherm. Of je kunt er een zwevende werkruimte van maken, waarbij vensters vrij overlappen en je ze zelf plaatst.

Met `Super + L` maak je één werkruimte zwevend, door nogmaals te drukken maak je hem scrolling, en met een derde keer drukken keer je terug naar dwindle. `Super + Alt + L` doorloopt ze in de andere richting. Een venster dat toch al zweeft — een dat je met `Super + T` hebt losgemaakt, of een app die altijd zwevend opent — blijft zweven als de werkruimte teruggaat naar tiling. De bovenste balk markeert de werkruimte waarop je je bevindt met zijn layout: een vierkant voor dwindle, een driehoek voor floating en een cirkel voor scrolling. Klikken op dat teken doorloopt de layout ook, en dat geldt ook voor de beeldschermtoets op laptops die er een hebben.

 ![navigation-scrolling-layout](images/navigation-scrolling-layout.webp)

De keuze is per werkruimte, en hij blijft behouden. Je kunt dus werkruimte 1 op dwindle houden om te browsen en werkruimte 2 op scrolling voor code, en na een herstart komen ze zo terug.

Als je de scrolling-layout als standaard wilt gebruiken, kun je dat instellen in `~/.config/hypr/looknfeel.lua`:

```lua
hl.config({
  general = {
    layout = "scrolling",
  },
})
```

### Zwevende werkruimtes

Een zwevende werkruimte werkt als een traditioneel bureaublad: vensters overlappen, en je verplaatst en schaalt ze zelf. Elk venster krijgt een titelbalk in de kleuren van je thema, met knoppen om te minimaliseren, te maximaliseren, te tegelen en te sluiten. `Super + M` minimaliseert het venster met de focus ook. Een geminimaliseerd venster wacht in het dock; klik op zijn app om het terug te halen. Klik op een venster om het naar voren te brengen. Pas het formaat aan vanaf elke rand of hoek. Dubbelklik op een titelbalk om het venster te maximaliseren terwijl de bovenste balk zichtbaar blijft, en nogmaals om zijn oude formaat terug te krijgen. Chrome en andere op Chromium gebaseerde browsers, Disks en Document Viewer slaan de titelbalk over en gebruiken in plaats daarvan hun eigen kopbalk; `Super + Alt + F` maximaliseert ze, en `Super + M` minimaliseert ze.

Elke werkruimte heeft een dock, met je vastgezette apps, alles wat draait, en een raster van elke app achter de apps-knop, die ook `Super + Alt + Space` en _Apps_ in het Omarchy-menu openen. Klik met rechts op een app in het raster, of druk op `Delete`, om hem te deïnstalleren. Klik op een app om hem te openen, of om zijn venster naar voren te brengen; klik nogmaals om zijn vensters te doorlopen. Files haalt alleen een venster terug van de werkruimte waarop je je bevindt en opent anders een nieuw venster, en Terminal en Agent starten altijd een nieuwe, al komt een geminimaliseerd venster eerst terug. Met middelklik open je een nieuw venster. Sleep een pictogram langs het dock om het te verplaatsen; een draaiende app tussen de andere slepen houdt hem daar. Klik met rechts om een app in het dock te houden, hem eruit te halen of hem af te sluiten. Het dock blijft zichtbaar zolang een werkruimte leeg is, en zodra de werkruimte een venster heeft, verbergt het zich totdat de aanwijzer zijn rand bereikt. Een venster op volledig scherm verbergt het helemaal. Sleep de apps-knop naar een andere rand van het scherm om het dock daarheen te verplaatsen. Klik er met rechts op voor _Position_, om een rand te kiezen, _Layout_, om de standaardlayout in te stellen zoals _Appearance > Workspace Layout_ dat doet, en _Visibility_, om het dock altijd aan te houden, het door de eerste app te laten verbergen, of het altijd verborgen te houden. `omarchy dock visibility always` stelt dat in vanaf een terminal. De pictogrammen staan los op een lege werkruimte, en op een glazen plank die wazig maakt wat er achter zit zodra de werkruimte een venster heeft; _Background_ in hetzelfde menu houdt ze in plaats daarvan altijd _Glassy_ of _Clear_, zoals _Appearance > Dock > Dock Background_ en `omarchy dock background glassy` dat doen. De positie staat ook onder _Appearance > Dock > Dock Position_, en `omarchy dock position left` stelt hem in vanaf een terminal. Apps die je in het dock houdt, zijn vervaagd zolang ze niet draaien. Om het dock uit te schakelen, gebruik je _Appearance > Dock > Dock Visibility > Disable Dock_ of `omarchy dock visibility off`.

Nieuwe werkruimtes, en elke werkruimte waaraan je met `Super + L` geen eigen layout hebt gegeven, gebruiken de standaardlayout. Als je de standaard verandert, wordt elke werkruimte zonder vensters daarop teruggezet, terwijl een werkruimte met vensters de layout behoudt die hij heeft. Een venster dat naar het dock is geminimaliseerd, telt nog steeds als een venster op de werkruimte die het heeft verlaten. Kies hem onder _Appearance > Workspace Layout_: Tiling, Floating of Scrolling. `omarchy hyprland workspace layout default scrolling` stelt hem in vanaf een terminal.

### Vensters groeperen

Vensters kunnen worden gegroepeerd met `Super + G`. Zodra je in een groep zit, zal elk venster dat je start terwijl die actief is tot de groep behoren. Je kunt tussen deze gegroepeerde vensters bewegen met `Super + Ctrl + Arrow Left/Right` of `Super + Alt + 1/2/3/4` om direct in volgorde naar gegroepeerde vensters te gaan.

Je kunt een venster uit de groepering halen met `Super + Alt + G` of de hele groep ontbinden door nogmaals op `Super + G` te drukken. Tot slot kun je vensters van buiten de groep erin verplaatsen met `Super + Alt + Arrows`.

### Vensters losmaken

Je kunt een venster met `Super + O` uit zijn toewijzing aan een werkruimte losmaken. Dan wordt het vastgezet als een zwevend venster dat je volgt naar welke werkruimte je ook gaat. Geweldig voor videospelers en dergelijke.

 ![navigation-popped-window](images/navigation-popped-window.webp)

### Scratchpad-werkruimte

Er is een speciale scratchpad-werkruimte op volledige grootte die alles overlapt wat op de werkruimte staat waarop je je momenteel bevindt. Je opent wat erop staat met `Super + S`, en je plaatst er vensters met `Super + Alt + S`.

Het werkt goed voor bedieningselementen of een terminal waarmee je snel wilt werken zonder de huidige werkruimte te verlaten.

### Quake-console

Tot slot is er een Quake-console van halve hoogte die naar beneden valt over de werkruimte waarop je je momenteel bevindt. Schakel hem met `Super + the key above Tab` (accent grave op Amerikaanse indelingen), en plaats er een venster met `Super + Shift + the key above Tab`.

De eerste keer dat hij opent, start hij je standaardagent, of vraagt hij je er een te kiezen als je er nog geen hebt gekozen. Zolang de console één venster bevat, valt hij naar beneden als een gecentreerd paneel in plaats van de breedte van het scherm te beslaan. Plaats er een tweede app op en hij gaat terug naar de volledige breedte, zodat de twee ruimte hebben om naast elkaar te staan.

Om een venster van het scratchpad of de console af te verplaatsen, stuur je het direct naar een andere werkruimte met iets als `Super + Shift + 1`.

### Het vergt even wennen!

Het duurt even om eraan te wennen je bureaublad zo te navigeren, maar als je dat eenmaal doet, zal het moeilijk zijn om terug te gaan naar een traditionele, met de muis bestuurde bureaubladervaring!
