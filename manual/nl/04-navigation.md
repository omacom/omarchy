# Navigatie

Alles in Omarchy gebeurt via het toetsenbord — _ALLES!_ Wanneer het systeem voor het eerst start, kun je letterlijk niets doen met alleen de muis. Maar je kunt op `Super + Space` drukken om het Omarchy-menu te tonen en van daaruit kun je vrijwel alles doen.

Maar het Omarchy-menu is niet eens bedoeld als de belangrijkste manier om het systeem meestal te bedienen. We kunnen sneller dan dat! Alle belangrijkste applicaties zijn direct gekoppeld aan afzonderlijke sneltoetsen. Je start de terminal met `Super + Return` en een browser met `Super + Shift + Return`. Probeer het een na het ander te doen, en je ziet de magie van Hyprland's tiling in actie:

 ![navigation-browser-terminal](images/navigation-browser-terminal.webp)

Je kunt dan op `Super + J` drukken om ze boven op elkaar te stapelen in plaats van naast elkaar:

 ![navigation-stacked](images/navigation-stacked.webp)

Druk opnieuw op `Super + J` om ze terug te zetten naar hun posities naast elkaar. Probeer dan `Super + Shift + Arrow Right` terwijl je in de browser bent om de vensters te verwisselen.

Probeer nu `Super + Shift + T` om de Activity monitor te starten. Die verschijnt als een zwevend venster, met een titelbalk waaraan je het kunt verslepen en knoppen om het te minimaliseren, maximaliseren en sluiten. Elk zwevend venster krijgt er een, waar het ook is. Je kunt het tegelen met `Super + T` (en druk daar opnieuw op om het weer zwevend te maken). Druk nu op `Super + Shift + F` om de bestandsbeheerder te openen. Je hebt dan een nette opstelling in vieren:

 ![navigation-fourway-tiling](images/navigation-fourway-tiling.webp)

Je navigeert tussen het venster dat je actief wilt hebben met `Super + Arrow`. Hiermee wissel je de focus en verplaats je de cursor naar het midden van de nieuwe applicatie. Aan de rand van een scherm gaat het verder naar de monitor aan die kant.

Als je op `Super + Shift + 2` drukt, verplaats je de applicatie met de huidige focus naar de tweede werkruimte. `Super + Shift + 1` verplaatst hem terug. (En `Super + Shift + Alt + 2` verplaatst de applicatie met de huidige focus naar de tweede werkruimte zonder ernaartoe te schakelen).

Met meer dan één monitor heeft elke monitor zijn eigen werkruimtes 1 tot en met 10. `Super + 2` gaat naar de tweede werkruimte van de monitor waarop je je bevindt, en de bovenbalk van elke monitor toont zijn eigen werkruimtes en de werkruimte die hij toont. `Super + Tab` doorloopt de werkruimtes van de monitor waarop je je bevindt. `Super + Shift + Ctrl + Arrows` verplaatst het venster waarin je je bevindt naar de monitor in die richting, naar de werkruimte die daar wordt getoond, en `Super + Shift + Alt + Arrows` verplaatst de werkruimte waarin je je bevindt naar de monitor in die richting, waar deze hetzelfde nummer krijgt als dat vrij is. Een monitor behoudt zijn werkruimtes wanneer je hem loskoppelt: ze sluiten zich aan bij die van een ander scherm, genummerd na de werkruimtes die dat al heeft, en keren terug onder hun oude nummers wanneer de monitor terugkeert.

Als je `Super` ingedrukt houdt en met de muis op een venster klikt, kun je veranderen waar het staat. Als je `Super` ingedrukt houdt en de rechter muisknop gebruikt, kun je het formaat van het venster vrij aanpassen.

Je sluit een venster met `Super + W` of `Super + Q` (en sluit alle vensters met `Ctrl + Alt + Delete`).

Je kunt ook volledig scherm gaan met `Super + F` of zelfs alleen volledige breedte (met behoud van de bovenbalk) met `Super + Alt + F` of volledig scherm binnen een venster met `Super + Ctrl + F` (handig voor YouTube!).

### Dwindle vs scrolling-layout

De standaardlayout van Omarchy heet dwindle. Deze houdt alle vensters die je op een enkele werkruimte opent te allen tijde zichtbaar, zelfs als ze daarvoor moeten krimpen.

 ![navigation-dwindle-layout](images/navigation-dwindle-layout.webp)

Maar je kunt er ook voor kiezen om van een werkruimte de scrolling-layout te maken, waarbij vensters naast elkaar staan, voorbij de zichtbare rand van het scherm. Of je kunt hem floating maken, waarbij vensters vrij overlappen en je ze zelf plaatst.

Met `Super + L` maak je een enkele werkruimte floating, nogmaals drukken maakt hem scrolling, en een derde keer drukken brengt hem terug naar dwindle. `Super + Alt + L` doorloopt ze de andere kant op. Een venster dat toch al zweeft — een dat je met `Super + T` hebt uitgeklapt, of een app die altijd floating opent — blijft zweven wanneer de werkruimte teruggaat naar tiling. De bovenbalk markeert de werkruimte waarop je je bevindt met zijn layout: een vierkant voor dwindle, een driehoek voor floating en een cirkel voor scrolling. Klikken op die markering doorloopt de layout ook, en dat geldt ook voor de display-toets op laptops die er een hebben.

 ![navigation-scrolling-layout](images/navigation-scrolling-layout.webp)

De keuze geldt per werkruimte, en hij blijft. Zo kun je werkruimte 1 op dwindle houden om te browsen en werkruimte 2 op scrolling voor code, en komen ze na een herstart zo terug.

Als je de scrolling-layout als standaard wilt gebruiken, kun je dat instellen in `~/.config/hypr/looknfeel.lua`:

```lua
hl.config({
  general = {
    layout = "scrolling",
  },
})
```

### Floating werkruimtes

Een floating werkruimte werkt als een traditioneel bureaublad: vensters overlappen, en je verplaatst en schaalt ze zelf. Elk venster krijgt een titelbalk in de kleuren van je thema, met knoppen om te minimaliseren, maximaliseren en sluiten. `Super + M` minimaliseert het venster met de focus ook. Een geminimaliseerd venster wacht in het dock; klik op zijn app om het terug te halen. Klik op een venster om het naar voren te halen. Pas het formaat aan vanaf elke rand of hoek. Dubbelklik op een titelbalk om het venster te maximaliseren terwijl de bovenbalk in beeld blijft, en opnieuw om zijn oude formaat terug te krijgen. Chrome en andere op Chromium gebaseerde browsers, Disks en Document Viewer slaan de titelbalk over en gebruiken in plaats daarvan hun eigen kopbalk; `Super + Alt + F` maximaliseert ze, en `Super + M` minimaliseert ze.

Elke werkruimte heeft een dock, met je vastgezette apps, alles wat draait, en een raster met elke app achter de apps-knop, die `Super + Alt + Space` en _Apps_ in het Omarchy-menu ook openen. Klik met de rechtermuisknop op een app in het raster, of druk op `Delete`, om hem te deïnstalleren. Klik op een app om hem te openen, of om zijn venster naar voren te halen; klik opnieuw om door zijn vensters te bladeren. Files haalt alleen een venster terug van de werkruimte waarop je je bevindt en opent anders een nieuw venster, en Terminal en Agent starten altijd een nieuw exemplaar, hoewel een geminimaliseerd venster eerst terugkomt. Klikken met de middelste muisknop opent een nieuw venster. Sleep een pictogram langs het dock om het te verplaatsen; een draaiende app tussen de anderen slepen houdt hem daar. Klik met de rechtermuisknop om een app in het dock te houden, hem eruit te halen, of hem af te sluiten. Het dock blijft zichtbaar zolang een werkruimte leeg is, en zodra de werkruimte een venster heeft, verbergt het zich totdat de aanwijzer zijn rand bereikt. Een venster op volledig scherm verbergt het helemaal. Sleep de apps-knop naar een andere rand van het scherm om het dock daarheen te verplaatsen. Klik er met de rechtermuisknop op voor _Position_, om een rand te kiezen, _Layout_, om de standaardlayout in te stellen zoals _Appearance > Workspace Layout_ dat doet, en _Visibility_, om het dock altijd aan te houden, het door de eerste app te laten verbergen, of het altijd verborgen te houden. `omarchy dock visibility always` stelt dat in vanaf een terminal. De positie staat ook onder _Appearance > Dock > Dock Position_, en `omarchy dock position left` stelt die in vanaf een terminal. Apps die je in het dock houdt, zijn vervaagd zolang ze niet draaien. Om het dock te beperken tot floating werkruimtes, gebruik je _Appearance > Dock > Dock Only on Floating_ of `omarchy dock tiling off`.

Nieuwe werkruimtes, en elke werkruimte waaraan je met `Super + L` geen eigen layout hebt gegeven, gebruiken de standaardlayout. Het wijzigen van de standaard zet elke werkruimte zonder vensters terug naar die layout, terwijl een werkruimte met vensters de layout behoudt die hij heeft. Een venster dat naar het dock is geminimaliseerd, telt nog steeds als een venster op de werkruimte die het verliet. Kies deze onder _Appearance > Workspace Layout_: Tiling, Floating of Scrolling. `omarchy hyprland workspace layout default scrolling` stelt dit in vanaf een terminal.

### Vensters groeperen

Vensters kunnen worden gegroepeerd met `Super + G`. Zodra je in een groep zit, behoort elk venster dat je start terwijl die actief is tot de groep. Je kunt tussen deze gegroepeerde vensters bewegen met `Super + Ctrl + Arrow Left/Right` of `Super + Alt + 1/2/3/4` om direct naar gegroepeerde vensters in volgorde te gaan.

Je kunt een venster uit de groepering halen met `Super + Alt + G` of de hele groep ontbinden door opnieuw op `Super + G` te drukken. Tot slot kun je vensters van buiten de groep erin verplaatsen met `Super + Alt + Arrows`.

### Vensters uitklappen

Je kunt een venster met `Super + O` uit zijn toegewezen werkruimte klappen. Dat zet het vast als een zwevend venster dat je volgt naar welke werkruimte je ook gaat. Geweldig voor videospelers en dergelijke.

 ![navigation-popped-window](images/navigation-popped-window.webp)

### Scratchpad-werkruimte

Er is een speciale scratchpad-werkruimte op volledige grootte die over de werkruimte heen ligt waarop je je momenteel bevindt. Je opent wat erop staat met `Super + S`, en je plaatst er vensters met `Super + Alt + S`.

Het werkt goed voor bedieningselementen of een terminal waarmee je snel wilt werken zonder de huidige werkruimte te verlaten.

### Quake-console

Tot slot is er een Quake-console van halve hoogte die naar beneden valt over de werkruimte waarop je je momenteel bevindt. Schakel hem in en uit met `Super + the key above Tab` (grave op Amerikaanse toetsenbordindelingen), en plaats er een venster met `Super + Shift + the key above Tab`.

De eerste keer dat hij opent, start hij je standaard-agent, of vraagt hij je er een te kiezen als je er nog geen hebt gekozen. Zolang de console een enkel venster bevat, valt hij naar beneden als een gecentreerd paneel in plaats van het scherm te overspannen. Zet er een tweede app op en hij gaat terug naar de volledige breedte, zodat de twee ruimte hebben om naast elkaar te staan.

Om een venster van de scratchpad of de console te verplaatsen, stuur je het direct naar een andere werkruimte met iets als `Super + Shift + 1`.

### Het is even wennen!

Het duurt even om te wennen aan het op deze manier navigeren op je bureaublad, maar als je dat eenmaal doet, wordt het moeilijk om terug te gaan naar een traditionele, muisgestuurde bureaubladervaring!
