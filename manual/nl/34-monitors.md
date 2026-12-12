# Monitoren

Vrijwel alles over je beeldschermen stel je op één plek in: het beeldschermpaneel in de bovenbalk, dat je opent door op het beeldschermpictogram te klikken of op `Super + Ctrl + D` te drukken. Daar stel je voor elke monitor de schaal, helderheid, resolutie, vernieuwingsfrequentie, rotatie en positie in, plus de tekstgrootte voor het hele bureaublad. Dit hoofdstuk behandelt het paneel, de bijbehorende sneltoetsen en het configuratiebestand voor de paar dingen die het paneel niet bereikt.

![Het beeldschermpaneel met een schuifregelaar voor tekstgrootte, schaalknoppen van 1x tot 4x en een indeling van twee monitoren](images/monitors-display-panel.webp)

### Schalen

Schaal is hoe groot alles wordt getekend. Omarchy laat Hyprland voor elke monitor een schaal kiezen, zodat een beeldscherm met een lagere dichtheid niet tot 2x wordt gedwongen. Als die keuze niet naar je smaak is, bijvoorbeeld op een 27" of 32" 4K, wijzig je hem:

- Kies een schaal in het beeldschermpaneel (`Super + Ctrl + D`), of
- Doorloop de belangrijkste (1x, 1.25x, 1.6x, 2x, 3x, 4x) met `Super + /` om hoger te gaan en `Super + Alt + /` om lager te gaan.

Hoe dan ook geldt de wijziging alleen voor de monitor waarop je bent gefocust, zodat een laptopscherm en een extern beeldscherm elk hun eigen schaal kunnen hebben.

Je keuzes in het paneel worden per fysieke monitor opgeslagen in `~/.local/state/omarchy/monitors/settings`, zodat ze een herstart overleven en de monitor volgen naar welke poort of welk dock hij de volgende keer ook wordt aangesloten.

#### Wanneer sommige apps te groot uitvallen

GTK- en X11-apps zijn de uitzondering op schaling per monitor. Ze delen één schaal voor alle beeldschermen, ingesteld door een omgevingsvariabele genaamd `GDK_SCALE`, en ze worden aanvankelijk getekend voor een 2x-beeldscherm totdat je een schaal kiest in het beeldschermpaneel. Op een 1080p- of 1440p-beeldscherm kunnen ze dus te groot uitvallen.

De oplossing is om in het paneel 1x voor die monitor te kiezen en vervolgens de te grote apps af te sluiten en opnieuw te openen, omdat de wijziging alleen toepassingen bereikt die erna worden gestart. (Je kunt alle vensters in één keer sluiten met `Ctrl + Alt + Del`!)

Zodra je een schaal hebt gekozen, volgt `GDK_SCALE` de monitor met de laagste schaal, zodat deze apps met twee verschillende beeldschermen een beetje klein uitvallen op het beeldscherm met de hogere dichtheid in plaats van te groot op het andere.

### Tekst groter of kleiner maken

Schaling van de monitor verandert de grootte van alles. Als je alleen grotere of kleinere _tekst_ wilt, gebruik je de schuifregelaar voor tekstgrootte in het beeldschermpaneel, of de opdracht erachter:

```
omarchy display text size 14
```

Die neemt een pixelgrootte tussen 9 en 20 en laat de Omarchy-shell, GTK-toepassingen en je terminal samen meebewegen, zodat het hele bureaublad in verhouding blijft. Voer hem zonder argument uit om te zien waar je zit, en `omarchy display text size reset` om terug te gaan naar de standaardwaarde. Foot is de enige achterblijver: die heeft geen manier om zijn configuratie opnieuw te laden, dus draaiende terminals behouden hun oude grootte totdat je een nieuwe opent.

### Helderheid regelen

De helderheid van de monitor regel je met de speciale functietoetsen voor helderheid omhoog/omlaag. Houd `Shift` ingedrukt terwijl je erop drukt om naar maximale of minimale helderheid te gaan. De toetsen regelen het beeldscherm waarop je bent gefocust, zodat externe monitoren die DDC/CI spreken (de standaard om een monitor via zijn kabel aan te sturen) op dezelfde manier worden aangepast als het laptopscherm.

### Laptopbeeldschermen uitbreiden en spiegelen

Wanneer je een extern beeldscherm op je laptop aansluit, wordt het beeld automatisch uitgebreid. Je kunt dat in plaats daarvan wijzigen naar spiegelen met _Extend_ | _Mirror_ in het beeldschermpaneel, _Trigger > Hardware_ in het Omarchy-menu, of `Super + Ctrl + Alt + Delete`. Dit is vooral handig als dat externe beeldscherm een projector is en je iets wilt laten zien terwijl je werkt.

Wanneer je uitbreidt, schakelt het sluiten van het laptopdeksel automatisch het interne scherm uit, en het openen van het deksel schakelt het weer in. Je kunt dit ook handmatig regelen via _Trigger > Hardware_ in het Omarchy-menu of `Super + Ctrl + Delete`.

Wat het sluiten van het deksel doet, hangt af van stroom en beeldschermen:

| Situatie | Deksel sluiten |
| --- | --- |
| Op netstroom aangesloten, extern beeldscherm aangesloten | De laptop blijft wakker, zelfs als het externe beeldscherm kort loskoppelt |
| Op netstroom aangesloten, geen extern beeldscherm | De laptop vergrendelt, maar gaat niet slapen |
| Op accu | De laptop gaat zoals gebruikelijk in slaapstand |

### Meerdere beeldschermen rangschikken

Het beeldschermpaneel tekent je beeldschermen waar ze staan: sleep er een tegen de zijkant van een andere om hem daarheen te verplaatsen, en de rangschikking wordt samen met de andere instellingen van elke monitor opgeslagen.

Voor alles wat het paneel niet dekt, voeg je `hl.monitor`-vermeldingen toe aan `~/.config/hypr/monitors.lua`. Het bestand wordt geleverd met voorbeelden in commentaar om een monitor uit te houden, modi die het paneel niet biedt, 10-bits kleur en variabele vernieuwingsfrequentie, en [de Hyprland-documentatie over monitoren](https://wiki.hypr.land/Configuring/Basics/Monitors/) heeft de rest. Je kunt ook [Hyprmon](https://github.com/erans/hyprmon/) bekijken, als je een TUI wilt die je helpt bij het positioneren van meerdere beeldschermen.

Omarchy bewerkt `monitors.lua` nooit, en keuzes die in het paneel zijn gemaakt hebben voorrang op elke regel voor dezelfde monitor daarin. Als je je monitoren liever volledig in dat bestand instelt, voeg je `omarchy_monitor_panel_settings = false` eraan toe, en de wijzigingen van het paneel blijven dan alleen bestaan totdat Hyprland opnieuw laadt.

### Tussen beeldschermen bewegen

De pijltjestoetsen werken over monitoren die een rand delen in je indeling. Beeldschermen die elkaar alleen in een hoek raken, of waar een gat tussen zit, zijn geen buren, dus gebruik `Ctrl + Alt + Tab` om ertussen te komen.

| Sneltoets | Tussen beeldschermen |
| --- | --- |
| `Super + Arrow` | Verplaatst de focus naar de monitor aan die kant zodra er in die richting geen venster meer is |
| `Super + Shift + Arrow` | Wisselt met een venster op de monitor aan die kant |
| `Super + Alt + Arrow` | Verplaatst het venster naar een groep op de monitor aan die kant |
| `Super + Shift + Ctrl + Arrow` | Verplaatst het venster naar de monitor aan die kant, naar de werkruimte die deze toont |
| `Super + Shift + Alt + Arrow` | Verplaatst de werkruimte naar de monitor aan die kant, met behoud van het nummer als het vrij is |
| `Ctrl + Alt + Tab` / `Ctrl + Alt + Shift + Tab` | Verplaatst de focus naar de volgende of vorige monitor, ongeacht de indeling |
| `Super + 1-0`, `Super + Tab`, `Super + Scroll Wheel` | Blijven op de monitor waar je op zit |

### Werkruimten op elke monitor

Elke monitor heeft zijn eigen werkruimten 1 tot en met 10, dus `Super + 1` betekent altijd de eerste werkruimte van de monitor waar je op zit.

De rest hiervan heb je alleen nodig als je Hyprland-[werkruimteregels](https://wiki.hypr.land/Configuring/Basics/Workspace-Rules/) of vensterregels voor een specifieke monitor schrijft. Achter de schermen nummert Hyprland werkruimten nog steeds over alle monitoren heen: je laptopscherm (of eerste monitor) krijgt 1–10, de volgende monitor 11–20, enzovoort, en elke monitor behoudt zijn blok elke keer dat je hem aansluit. Gebruik die nummers in je regels, dus werkruimte 12 is de tweede werkruimte van je tweede monitor. `~/.local/state/omarchy/monitors/workspaces` vermeldt welk blok elke monitor heeft.

### Apple-beeldschermen

Als je een Apple-beeldscherm gebruikt, werken de gewone helderheidstoetsen van het toetsenbord ook automatisch wanneer je erop bent gefocust. Dit gebeurt via de opdracht `asdcontrol`.

Sluit Apple-beeldschermen op Intel-machines aan met een gewone Thunderbolt-kabel. Op andere machines zonder Thunderbolt moet je doorgaans een [DP + USB-A -> USB-C-kabel](https://www.amazon.com/dp/B0BNX7MS6N) gebruiken om het werkend te krijgen. Die kabel zorgt er ook voor dat de luidsprekers en webcam van een Studio Display betrouwbaar werken.

Als je een Apple 6K XDR-beeldscherm gebruikt, zie je mogelijk een fantoomscherm in je `hyprctl monitors`-overzicht. Je kunt dit uitschakelen met iets als `hl.monitor({ output = "DP-2", disabled = true })` in `~/.config/hypr/monitors.lua`.

### Welke monitor je moet kopen

Omarchy komt het best tot zijn recht op een beeldscherm van retina-klasse dat 2x aankan. Dit heb je nodig om die mooie, scherpe programmeurlettertypen te krijgen, en hiervoor zijn bijna alle nieuwe premium laptops met beeldschermen met hoge resolutie geoptimaliseerd. Op de desktop betekent dat een 27" 5K [Apple Studio Display](https://www.apple.com/studio-display/)/[ProArt PA27JCV](https://www.asus.com/us/displays-desktops/monitors/proart/proart-display-5k-pa27jcv/)/[Samsung S9](https://www.samsung.com/us/computing/monitors/5k/27-viewfinity-s9-5k-monitor-with-thunderbolt-4-matte-display-and-smart-features-ls27c900panxza/)/[Kuycon G27P](https://kuycon.us/monitors/G27P/) of een 32" 6K [Apple XDR](https://www.apple.com/pro-display-xdr/)/[ProArt PA32QCV](https://www.asus.com/displays-desktops/monitors/proart/proart-display-6k-pa32qcv/)/[Kuycon G32P](https://kuycon.us/monitors/G32P/).
