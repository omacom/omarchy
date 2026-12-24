# Monitoren

Bijna alles aan je schermen stel je op één plek in: het weergavepaneel in de bovenbalk, dat je opent door op het weergavepictogram te klikken of op `Super + Ctrl + D` te drukken. Hier stel je per monitor de schaal, helderheid, resolutie, verversingsfrequentie, rotatie en positie in, plus de tekstgrootte voor het hele bureaublad. Dit hoofdstuk behandelt het paneel, de bijbehorende sneltoetsen en het configuratiebestand voor de paar dingen die het paneel niet kan.

![Het weergavepaneel met een schuifregelaar voor tekstgrootte, schaalknoppen van 1x tot 4x en een indeling van twee monitoren](images/monitors-display-panel.webp)

### Schalen

Schaal bepaalt hoe groot alles wordt getekend. Omarchy laat Hyprland voor elke monitor een schaal kiezen, zodat een scherm met een lagere dichtheid niet tot 2x wordt gedwongen. Als de keuze je niet bevalt, bijvoorbeeld op een 27" of 32" 4K, wijzig die dan:

- Kies een schaal in het weergavepaneel (`Super + Ctrl + D`), of
- Doorloop de belangrijkste (1x, 1.25x, 1.5x, 2x, 3x, 4x) met `Super + /` om hoger te gaan en `Super + Alt + /` om lager te gaan.

Hoe dan ook geldt de wijziging alleen voor de monitor waarop je gefocust bent, zodat een laptopscherm en een extern scherm elk hun eigen schaal kunnen hebben.

Je keuzes in het paneel worden per fysieke monitor opgeslagen in `~/.local/state/omarchy/monitors/settings`, dus ze blijven bestaan na een herstart en volgen de monitor naar welke poort of dock je hem de volgende keer ook aansluit.

#### Wanneer sommige apps te groot uitvallen

GTK- en X11-apps vormen de uitzondering op schalen per monitor. Ze delen één schaal voor alle schermen, ingesteld door een omgevingsvariabele genaamd `GDK_SCALE`, en ze worden aanvankelijk getekend voor een 2x-scherm totdat je een schaal kiest in het weergavepaneel. Op een 1080p- of 1440p-scherm kunnen ze dus te groot uitvallen.

De oplossing is om in het paneel 1x te kiezen voor die monitor en vervolgens de te grote apps af te sluiten en opnieuw te openen, omdat de wijziging alleen apps bereikt die daarna worden gestart. (Je kunt alle vensters in één keer sluiten met `Ctrl + Alt + Del`!)

Zodra je een schaal hebt gekozen, volgt `GDK_SCALE` de monitor met de laagste schaal, dus met twee verschillende schermen vallen deze apps op het scherm met de hogere dichtheid iets te klein uit in plaats van te groot op het andere.

### Tekst groter of kleiner maken

Monitor schalen verandert de grootte van alles. Als je alleen grotere of kleinere _tekst_ wilt, gebruik dan de schuifregelaar voor tekstgrootte in het weergavepaneel, of het commando erachter:

```
omarchy display text size 14
```

Dat accepteert een pixelgrootte tussen 9 en 20 en past de Omarchy-shell, GTK-applicaties en je terminal tegelijk aan, zodat het hele bureaublad in verhouding blijft. Voer het uit zonder argument om te zien waar je nu zit, en `omarchy display text size reset` om terug te gaan naar de standaardinstelling. Foot is de enige achterblijver: het heeft geen manier om zijn configuratie opnieuw te laden, dus actieve terminals behouden hun oude grootte totdat je een nieuwe opent.

### Helderheid regelen

De helderheid van de monitor regel je met de speciale functietoetsen voor helderheid omhoog/omlaag. Houd `Shift` ingedrukt terwijl je erop drukt om naar maximale of minimale helderheid te gaan. De toetsen bedienen het scherm waarop je gefocust bent, dus externe monitoren pas je op dezelfde manier aan als het laptopscherm, ofwel via een kernel-backlight die de monitor blootstelt of via DDC/CI (de standaard om een monitor via zijn kabel te bedienen).

### Laptopschermen uitbreiden en spiegelen

Wanneer je een extern scherm aansluit op je laptop, wordt het beeld automatisch uitgebreid. Je kunt dat in plaats daarvan veranderen naar spiegelen met _Extend_ | _Mirror_ in het weergavepaneel, _Trigger > Hardware_ in het Omarchy-menu, of `Super + Ctrl + Alt + Delete`. Dit is vooral handig als dat externe scherm een projector is en je iets wilt tonen terwijl je werkt.

Wanneer je uitbreidt, schakelt het sluiten van de laptopklep automatisch het interne scherm uit, en het openen van de klep schakelt het weer in. Je kunt dit ook handmatig bedienen via _Trigger > Hardware_ in het Omarchy-menu of `Super + Ctrl + Delete`.

Wat het sluiten van de klep doet, hangt af van stroom en schermen:

| Situatie | Deksel sluiten |
| --- | --- |
| Aangesloten op netstroom, extern scherm aangesloten | De laptop blijft wakker, zelfs als het externe scherm kortstondig loskoppelt |
| Aangesloten op netstroom, geen extern scherm | De laptop vergrendelt, maar slaapt niet |
| Op accu | De laptop suspendt zoals gebruikelijk |

### Meerdere schermen rangschikken

Het weergavepaneel tekent je schermen waar ze staan: sleep er een tegen de zijkant van een andere om hem daarheen te verplaatsen, en de rangschikking wordt opgeslagen samen met de andere instellingen van elke monitor.

Voor alles wat het paneel niet dekt, voeg je `hl.monitor`-vermeldingen toe aan `~/.config/hypr/monitors.lua`. Het bestand wordt geleverd met voorbeelden in commentaar voor het uit laten van een monitor, modi die het paneel niet biedt, 10-bit kleur en variabele verversingsfrequentie, en [de documentatie over monitoren van Hyprland](https://wiki.hypr.land/Configuring/Basics/Monitors/) heeft de rest. Je kunt ook [Hyprmon](https://github.com/erans/hyprmon/) bekijken, als je een TUI wilt die je helpt bij het positioneren van meerdere schermen.

Omarchy bewerkt `monitors.lua` nooit, en keuzes die in het paneel zijn gemaakt, hebben voorrang op elke regel voor dezelfde monitor daarin. Als je je monitoren liever volledig in dat bestand instelt, voeg dan `omarchy_monitor_panel_settings = false` daaraan toe, en de wijzigingen van het paneel blijven dan alleen bestaan totdat Hyprland opnieuw laadt.

### Tussen schermen bewegen

De pijltjestoetsen werken over monitoren die een rand delen in je indeling. Schermen die alleen in een hoek raken, of waar een gat tussen zit, zijn geen buren, dus gebruik `Ctrl + Alt + Tab` om ertussen te komen.

| Sneltoets | Over monitoren heen |
| --- | --- |
| `Super + Arrow` | Verplaatst de focus naar de monitor aan die kant zodra er in die richting geen venster meer over is |
| `Super + Shift + Arrow` | Wisselt met een venster op de monitor aan die kant |
| `Super + Alt + Arrow` | Verplaatst het venster naar een groep op de monitor aan die kant |
| `Super + Shift + Ctrl + Arrow` | Verplaatst het venster naar de monitor aan die kant, op de werkruimte die die toont |
| `Super + Shift + Alt + Arrow` | Verplaatst de werkruimte naar de monitor aan die kant, met behoud van het nummer als dat vrij is |
| `Ctrl + Alt + Tab` / `Ctrl + Alt + Shift + Tab` | Verplaatst de focus naar de volgende of vorige monitor, ongeacht de indeling |
| `Super + 1-0`, `Super + Tab`, `Super + Scroll Wheel` | Blijven op de monitor waar je op zit |

### Werkruimtes op elke monitor

Elke monitor heeft zijn eigen werkruimtes 1 tot en met 10, dus `Super + 1` betekent altijd de eerste werkruimte van de monitor waar je op zit.

De rest hiervan heb je alleen nodig als je Hyprland [werkruimteregels](https://wiki.hypr.land/Configuring/Basics/Workspace-Rules/) of vensterregels schrijft voor een specifieke monitor. Achter de schermen nummert Hyprland werkruimtes nog steeds over alle monitoren heen: je laptopscherm (of eerste monitor) krijgt 1–10, de volgende monitor 11–20, enzovoort, en elke monitor behoudt zijn blok telkens wanneer je hem aansluit. Gebruik die nummers in je regels, dus werkruimte 12 is de tweede werkruimte van je tweede monitor. `~/.local/state/omarchy/monitors/workspaces` vermeldt welk blok elke monitor heeft.

### Apple-schermen

Als je een Apple-scherm gebruikt, werken de gewone helderheidstoetsen op het toetsenbord ook automatisch wanneer je daarop gefocust bent. Dit gebeurt via de kernel-backlight wanneer het scherm er een blootstelt, en anders via het commando `asdcontrol`.

Op Intel-machines sluit je Apple-schermen aan met een gewone Thunderbolt-kabel. Op andere machines zonder Thunderbolt moet je doorgaans een [DP + USB-A -> USB-C-kabel](https://www.amazon.com/dp/B0BNX7MS6N) gebruiken om het te laten werken. Die kabel zorgt er ook voor dat de luidsprekers en webcam van een Studio Display betrouwbaar werken.

Als je een Apple 6K XDR-scherm gebruikt, zie je mogelijk een fantoomscherm in je `hyprctl monitors`-overzicht. Je kunt dit uitschakelen met iets als `hl.monitor({ output = "DP-2", disabled = true })` in `~/.config/hypr/monitors.lua`.

### Welke monitor je moet kopen

Omarchy is op zijn best op een scherm van retina-klasse dat 2x aankan. Dit is wat je nodig hebt voor die mooie, scherpe programmeurlettertypen, en het is waar bijna alle nieuwe premium laptops met hogeresolutieschermen voor geoptimaliseerd zijn. Op de desktop betekent dat een 27" 5K [Apple Studio Display](https://www.apple.com/studio-display/)/[ProArt PA27JCV](https://www.asus.com/us/displays-desktops/monitors/proart/proart-display-5k-pa27jcv/)/[Samsung S9](https://www.samsung.com/us/computing/monitors/5k/27-viewfinity-s9-5k-monitor-with-thunderbolt-4-matte-display-and-smart-features-ls27c900panxza/)/[Kuycon G27P](https://kuycon.us/monitors/G27P/) of een 32" 6K [Apple XDR](https://www.apple.com/pro-display-xdr/)/[ProArt PA32QCV](https://www.asus.com/displays-desktops/monitors/proart/proart-display-6k-pa32qcv/)/[Kuycon G32P](https://kuycon.us/monitors/G32P/).
