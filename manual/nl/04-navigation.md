# Navigatie

Alles in Omarchy gebeurt via het toetsenbord — ALLES! Wanneer het systeem voor het eerst start, kun je letterlijk niets doen met alleen de muis. Maar je kunt op `Super + Space` drukken om het Omarchy Menu tevoorschijn te halen en van daaruit kun je zo ongeveer alles doen.

Maar het Omarchy-menu is niet eens bedoeld als de belangrijkste manier om het systeem te bedienen, meestal niet. We kunnen sneller dan dat! Alle belangrijkste applicaties zijn direct gebonden aan afzonderlijke sneltoetsen. Je start de terminal met `Super + Return` en een browser met `Super + Shift + Return`. Probeer het een na het ander te doen en je ziet de magie van Hyprlands tiling in actie:

 ![navigation-browser-terminal](images/navigation-browser-terminal.webp)

Vervolgens kun je op `Super + J` drukken om ze op elkaar te stapelen in plaats van naast elkaar:

 ![navigation-stacked](images/navigation-stacked.webp)

Druk opnieuw op `Super + J` om ze terug te zetten in hun posities naast elkaar. Probeer vervolgens `Super + Shift + Arrow Right` terwijl je in de browser bent om de vensters om te wisselen.

Probeer nu `Super + Shift + T` om de Activity-monitor te starten. Die verschijnt als een zwevend venster, met een titelbalk waaraan je het kunt slepen en knoppen om het te minimaliseren, maximaliseren, te tegelen en te sluiten. Elk zwevend venster krijgt er een, waar het ook is. Je kunt het tegelen met de tegelknop of met `Super + T` (en druk daar opnieuw op om het weer zwevend te maken, want een getegeld venster heeft geen titelbalk). Druk nu op `Super + Shift + F` om de bestandsbeheerder te openen. Je hebt dan een nette opstelling met vier vensters:

 ![navigation-fourway-tiling](images/navigation-fourway-tiling.webp)

Je navigeert tussen het venster dat je actief wilt maken met `Super + Arrow`. Daarmee wissel je de focus en verplaats je de cursor naar het midden van de nieuwe applicatie. Aan de rand van een scherm gaat het verder naar de monitor aan die kant.

Als je op `Super + Shift + 2` drukt, verplaats je de applicatie met de huidige focus naar de tweede werkruimte. `Super + Shift + 1` verplaatst hem terug. (En `Super + Shift + Alt + 2` verplaatst de applicatie met de huidige focus naar de tweede werkruimte zonder ernaartoe te wisselen).

Met meer dan één monitor heeft elke monitor zijn eigen werkruimten 1 tot en met 10. `Super + 2` gaat naar de tweede werkruimte van de monitor waarop je bent, en de bovenbalk van elke monitor toont zijn eigen werkruimten en de werkruimte die hij weergeeft. `Super + Tab` bladert door de werkruimten op de monitor waarop je bent. `Super + Shift + Ctrl + Arrows` verplaatst het venster waarop je bent naar de monitor in die richting, naar de werkruimte die die weergeeft, en `Super + Shift + Alt + Arrows` verplaatst de werkruimte waarop je bent naar de monitor in die richting, waar hij hetzelfde nummer krijgt als dat vrij is. Een monitor behoudt zijn werkruimten wanneer je hem loskoppelt: ze sluiten aan bij die van een ander scherm, genummerd na de werkruimten die dat scherm al heeft, en gaan terug naar hun oude nummers wanneer de monitor terugkeert.

Als je `Super` ingedrukt houdt en met de muis op een venster klikt, kun je veranderen waar het staat. Als je `Super` ingedrukt houdt en de rechtermuisknop gebruikt, kun je het venster vrij van grootte veranderen.

Je sluit een venster met `Super + W` of `Super + Q` (en sluit alle vensters met `Ctrl + Alt + Delete`).

Je kunt ook naar volledig scherm gaan met `Super + F` of zelfs alleen naar volledige breedte (met behoud van de bovenbalk) met `Super + Alt + F` of naar volledig scherm binnen een venster met `Super + Ctrl + F` (handig voor YouTube!).

### Dwindle- versus scrolling-layout

De standaardlayout van Omarchy heet dwindle. Die houdt alle vensters die je op een enkele werkruimte opent te allen tijde zichtbaar, ook als hij ze daarvoor moet verkleinen.

 ![navigation-dwindle-layout](images/navigation-dwindle-layout.webp)

Maar je kunt er ook voor kiezen om van een werkruimte de scrolling-layout te maken, waarbij vensters naast elkaar staan, voorbij de zichtbare rand van het scherm. Of je kunt er een zwevende werkruimte van maken, waarbij vensters elkaar vrij overlappen en je ze zelf plaatst.

Door op `Super + L` te drukken wordt een enkele werkruimte zwevend, door er opnieuw op te drukken wordt hij scrolling, en met een derde druk keer je terug naar dwindle. `Super + Alt + L` doorloopt ze in de andere richting. Een venster dat toch al zweeft — een dat je hebt losgemaakt met `Super + T`, of een app die altijd zwevend opent — blijft zweven wanneer de werkruimte teruggaat naar tiling. De bovenbalk markeert de werkruimte waarop je bent met zijn layout: een vierkant voor dwindle, een driehoek voor zwevend en een cirkel voor scrolling. Als je op dat teken klikt, wisselt de layout ook, en dat doet de schermtoets op laptops die er een hebben ook.

 ![navigation-scrolling-layout](images/navigation-scrolling-layout.webp)

De keuze geldt per werkruimte en blijft behouden. Je kunt werkruimte 1 dus op dwindle houden om te browsen en werkruimte 2 op scrolling voor code, en ze komen na een herstart op die manier terug.

Als je de scrolling-layout als standaard wilt gebruiken, kun je dat instellen in `~/.config/hypr/looknfeel.lua`:

```lua
hl.config({
  general = {
    layout = "scrolling",
  },
})
```

### Zwevende werkruimten

Een zwevende werkruimte werkt als een traditioneel bureaublad: vensters overlappen elkaar en je verplaatst en vergroot of verkleint ze zelf. Elk venster krijgt een titelbalk in de kleuren van je thema, met knoppen om te minimaliseren, maximaliseren, tegelen en sluiten. `Super + M` minimaliseert het venster met de focus ook. Een geminimaliseerd venster wacht in het dock; klik op zijn app om het terug te halen. Klik op een venster om het naar voren te halen. Verander de grootte vanaf elke rand of hoek. Dubbelklik op een titelbalk om het venster te maximaliseren terwijl de bovenbalk zichtbaar blijft, en opnieuw om de oude grootte terug te krijgen. Chrome en andere op Chromium gebaseerde browsers, Disks en Document Viewer slaan de titelbalk over en gebruiken in plaats daarvan hun eigen kopbalk; `Super + Alt + F` maximaliseert ze en `Super + M` minimaliseert ze.

Elke werkruimte heeft een dock, met je vastgezette apps, alles wat draait, en een raster met elke app achter de apps-knop, die `Super + Alt + Space` en _Apps_ in het Omarchy-menu ook openen. Klik met rechts op een app in het raster, of druk op `Delete`, om hem te verwijderen. Klik op een app om hem te openen, of om zijn venster naar voren te halen; klik opnieuw om door zijn vensters te bladeren. Files haalt alleen een venster terug van de werkruimte waarop je bent en opent anders een nieuw venster, en Terminal en Agent starten altijd een nieuw exemplaar, hoewel een geminimaliseerd venster eerst terugkomt. Met een klik met de middelste muisknop open je een nieuw venster. Sleep een pictogram langs het dock om het te verplaatsen; als je een draaiende app tussen de andere sleept, blijft hij daar. Klik met rechts om een app in het dock te houden, hem eruit te halen of hem af te sluiten. Het dock blijft in beeld zolang een werkruimte leeg is, en zodra de werkruimte een venster heeft, verbergt het zich totdat de aanwijzer zijn rand bereikt. Een venster op volledig scherm verbergt het helemaal. Sleep de apps-knop naar een andere rand van het scherm om het dock daarheen te verplaatsen. Klik er met rechts op voor _Position_, om een rand te kiezen, _Layout_, om de standaardlayout in te stellen zoals _Appearance > Workspace Layout_ dat doet, en _Visibility_, om het dock altijd aan te houden, het door de eerste app te laten verbergen, of het altijd verborgen te houden. `omarchy dock visibility always` stelt dat in vanaf een terminal. De pictogrammen staan los op wat er achter ze zit; _Backdrop_ in hetzelfde menu plaatst een vervaagde plank onder ze, zoals _Appearance > Dock > Dock Backdrop_ en `omarchy dock backdrop on` dat doen. De positie staat ook onder _Appearance > Dock > Dock Position_, en `omarchy dock position left` stelt hem in vanaf een terminal. Apps die je in het dock houdt, zijn vervaagd zolang ze niet draaien. Om het dock uit te zetten, gebruik je _Appearance > Dock > Dock Visibility > Disable Dock_ of `omarchy dock visibility off`.

Nieuwe werkruimten, en alle werkruimten waaraan je geen eigen layout hebt gegeven met `Super + L`, gebruiken de standaardlayout. Als je de standaard verandert, wordt elke werkruimte zonder vensters daarop teruggezet, terwijl een werkruimte met vensters de layout behoudt die hij heeft. Een naar het dock geminimaliseerd venster telt nog steeds als een venster op de werkruimte die hij verliet. Kies hem onder _Appearance > Workspace Layout_: Tiling, Floating of Scrolling. `omarchy hyprland workspace layout default scrolling` stelt hem in vanaf een terminal.

### Vensters groeperen

Vensters kunnen worden gegroepeerd met `Super + G`. Zodra je in een groep bent, hoort elk venster dat je start terwijl die actief is bij de groep. Je kunt tussen deze gegroepeerde vensters bewegen met `Super + Ctrl + Arrow Left/Right` of met `Super + Alt + 1/2/3/4` om direct in volgorde naar gegroepeerde vensters te gaan.

Je kunt een venster uit de groepering halen met `Super + Alt + G` of de hele groep ontmantelen door opnieuw op `Super + G` te drukken. Tot slot kun je vensters buiten de groep erin verplaatsen met `Super + Alt + Arrows`.

### Vensters losmaken

Je kunt een venster losmaken uit zijn toewijzing aan een werkruimte met `Super + O`. Daarmee zet je het vast als een zwevend venster dat je volgt naar welke werkruimte je ook gaat. Geweldig voor videospelers en dergelijke.

 ![navigation-popped-window](images/navigation-popped-window.webp)

### Scratchpad-werkruimte

Er is een speciale scratchpad-werkruimte op volledige grootte die over de werkruimte waar je op dat moment bent heen ligt. Je krijgt toegang tot wat erop staat met `Super + S`, en je plaatst er vensters met `Super + Alt + S`.

Het werkt goed voor bedieningselementen of een terminal waarmee je snel wilt werken zonder de huidige werkruimte te verlaten.

### Quake-console

Tot slot is er een Quake-console van halve hoogte die naar beneden komt over de werkruimte waar je op dat moment bent. Schakel hem in en uit met `Super + the key above Tab` (accent grave op Amerikaanse lay-outs), en plaats er een venster met `Super + Shift + the key above Tab`.

De eerste keer dat hij opent, start hij je standaardagent, of vraagt hij je er een te kiezen als je er nog geen hebt gekozen. Zolang de console één enkel venster bevat, komt hij naar beneden als een gecentreerd paneel in plaats van het scherm te overspannen. Zet er een tweede app op en hij gaat terug naar de volledige breedte, zodat de twee de ruimte hebben om naast elkaar te staan.

Om een venster van het scratchpad of van de console af te halen, stuur je het direct naar een andere werkruimte met bijvoorbeeld `Super + Shift + 1`.

### Het is even wennen!

Het duurt even om te wennen aan het op deze manier navigeren op je bureaublad, maar zodra je dat doet, wordt het moeilijk om terug te gaan naar een traditionele, muisgestuurde bureaubladervaring!
