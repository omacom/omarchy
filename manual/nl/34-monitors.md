# Monitoren

Bijna alles over je schermen stel je op één plek in: het weergavepaneel in de bovenbalk, dat je opent door op het weergavepictogram te klikken of op `Super + Ctrl + D` te drukken. Daar stel je voor elke monitor de schaal, helderheid, resolutie, vernieuwingsfrequentie, rotatie en positie in, plus de tekstgrootte voor het hele bureaublad. Dit hoofdstuk behandelt het paneel, de sneltoetsen die erbij horen en het configuratiebestand voor de paar dingen die het paneel niet dekt.

![Het weergavepaneel met een schuifregelaar voor tekstgrootte, schaalknoppen van 1x tot 4x en een indeling van twee monitoren](images/monitors-display-panel.webp)

### Schalen

Schaal is hoe groot alles wordt getekend. Omarchy laat Hyprland voor elke monitor een schaal kiezen, zodat een scherm met een lagere dichtheid niet tot 2x wordt gedwongen. Als die keuze je niet bevalt, bijvoorbeeld op een 27" of 32" 4K, wijzig je hem:

- Kies een schaal in het weergavepaneel (`Super + Ctrl + D`), of
- Loop door de belangrijkste heen (1x, 1.25x, 1.5x, 2x, 3x, 4x) met `Super + /` om hoger te gaan en `Super + Alt + /` om lager te gaan.

In beide gevallen geldt de wijziging alleen voor de monitor waarop je gefocust bent, zodat een laptopscherm en een extern scherm elk hun eigen schaal kunnen hebben.

Je keuzes in het paneel worden per fysieke monitor opgeslagen in `~/.local/state/omarchy/monitors/settings`, zodat ze een herstart overleven en met de monitor meeverhuizen naar welke poort of dock je hem de volgende keer ook aansluit.

#### Wanneer sommige apps te groot uitvallen

GTK- en X11-apps delen één schaal voor alle schermen. Omarchy stelt `GDK_SCALE` in op basis van de laagste schaal van de aangesloten monitoren, afgerond op een geheel getal, nog voordat je het weergavepaneel opent. Op twee verschillende schermen kunnen die apps er op het scherm met de hogere dichtheid een beetje klein uitzien.

Als de automatische schaal voor jouw scherm verkeerd is, kies je een schaal in het paneel en herstart je de apps die er verkeerd uitzien. Als apps die je vanuit de launcher opent nog steeds de eerdere schaal gebruiken, meld je dan af en weer aan. Je kunt `GDK_SCALE` ook instellen met een regel als `hl.env("GDK_SCALE", "1")` in `~/.config/hypr/monitors.lua`. Een schaal die in het paneel is opgeslagen voor een aangesloten monitor krijgt voorrang.

### Tekst groter of kleiner maken

Met monitorschaling verandert de grootte van alles. Als je alleen grotere of kleinere _tekst_ wilt, gebruik je de schuifregelaar voor tekstgrootte in het weergavepaneel, of het commando erachter:

```
omarchy display text size 14
```

Dat neemt een pixelgrootte tussen 9 en 20, en laat de Omarchy-shell, GTK-applicaties en je terminal samen meebewegen, zodat het hele bureaublad in verhouding blijft. Voer het zonder argument uit om te zien waar je zit, en `omarchy display text size reset` om terug te gaan naar de standaard. Foot is de enige achterblijver: het heeft geen manier om zijn configuratie opnieuw te laden, dus draaiende terminals behouden hun oude grootte totdat je een nieuwe opent.

### Helderheid regelen

De helderheid van de monitor regel je met de speciale functietoetsen voor helderheid omhoog/omlaag. Hou `Shift` ingedrukt terwijl je erop drukt om naar de maximale of minimale helderheid te gaan. De toetsen regelen het scherm waarop je gefocust bent, dus externe monitoren stel je op dezelfde manier bij als het laptopscherm, hetzij via een kernel-backlight die de monitor aanbiedt, hetzij via DDC/CI (de standaard om een monitor via zijn kabel aan te sturen).

### Laptopschermen uitbreiden en spiegelen

Wanneer je een extern scherm op je laptop aansluit, wordt het beeld automatisch uitgebreid. Je kunt dat in plaats daarvan veranderen in spiegelen met _Extend_ | _Mirror_ in het weergavepaneel, _Trigger > Hardware_ in het Omarchy-menu, of `Super + Ctrl + Alt + Delete`. Dit is vooral handig als dat externe scherm een projector is en je iets wilt laten zien terwijl je werkt.

Wanneer je uitbreidt, schakelt het dichtklappen van de laptop automatisch het interne scherm uit, en het openklappen schakelt het weer in. Je kunt dit ook handmatig regelen via _Trigger > Hardware_ in het Omarchy-menu of `Super + Ctrl + Delete`.

Wat het dichtklappen doet, hangt af van stroom en schermen:

| Situatie | Dichtklappen |
| --- | --- |
| Aangesloten op netstroom, extern scherm aangesloten | De laptop blijft wakker, ook als het externe scherm even de verbinding verliest |
| Aangesloten op netstroom, geen extern scherm | De laptop wordt vergrendeld, maar gaat niet in slaapstand |
| Op accu | De laptop gaat zoals gewoonlijk in sluimerstand |

### Meerdere schermen rangschikken

Het weergavepaneel tekent je schermen waar ze staan: sleep er een tegen de zijkant van een andere om hem daarheen te verplaatsen, en de rangschikking wordt samen met de andere instellingen van elke monitor opgeslagen.

Voor alles wat het paneel niet dekt, voeg je `hl.monitor`-vermeldingen toe aan `~/.config/hypr/monitors.lua`. Het bestand wordt geleverd met voorbeelden in commentaar om een monitor uit te houden, modi die het paneel niet aanbiedt, 10-bits kleur en variabele vernieuwingsfrequentie, en [de documentatie van Hyprland over monitoren](https://wiki.hypr.land/Configuring/Basics/Monitors/) heeft de rest. Je kunt ook [Hyprmon](https://github.com/erans/hyprmon/) bekijken, als je graag een TUI wilt die je helpt bij het positioneren van meerdere schermen.

Omarchy bewerkt `monitors.lua` nooit, en keuzes die je in het paneel maakt krijgen voorrang op elke regel voor dezelfde monitor daarin. Als je je monitoren liever helemaal in dat bestand instelt, voeg je `omarchy_monitor_panel_settings = false` daaraan toe, en dan blijven de wijzigingen van het paneel alleen van kracht tot Hyprland herlaadt.

### Tussen schermen bewegen

De pijltjestoetsen werken over monitoren die in je indeling een rand delen. Schermen die elkaar alleen in een hoek raken, of waar een gat tussen zit, zijn geen buren, dus gebruik `Ctrl + Alt + Tab` om ertussen te komen.

| Sneltoets | Over monitoren |
| --- | --- |
| `Super + Arrow` | Verplaatst de focus naar de monitor aan die kant zodra er in die richting geen venster meer is |
| `Super + Shift + Arrow` | Ruilt met een venster op de monitor aan die kant |
| `Super + Alt + Arrow` | Verplaatst het venster naar een groep op de monitor aan die kant |
| `Super + Shift + Ctrl + Arrow` | Verplaatst het venster naar de monitor aan die kant, naar de werkruimte die deze toont |
| `Super + Shift + Alt + Arrow` | Verplaatst de werkruimte naar de monitor aan die kant, met behoud van haar nummer als het vrij is |
| `Ctrl + Alt + Tab` / `Ctrl + Alt + Shift + Tab` | Verplaatst de focus naar de volgende of vorige monitor, ongeacht de indeling |
| `Super + 1-0`, `Super + Tab`, `Super + Scroll Wheel` | Blijven op de monitor waar je op zit |

### Werkruimtes op elke monitor

Elke monitor heeft zijn eigen werkruimtes 1 tot en met 10, dus `Super + 1` betekent altijd de eerste werkruimte van de monitor waar je op zit.

De rest hiervan heb je alleen nodig als je Hyprland-[werkruimteregels](https://wiki.hypr.land/Configuring/Basics/Workspace-Rules/) of vensterregels voor een specifieke monitor schrijft. Achter de schermen nummert Hyprland werkruimtes nog steeds over alle monitoren heen: je laptopscherm (of eerste monitor) krijgt 1–10, de volgende monitor 11–20, enzovoort, en elke monitor houdt zijn blok elke keer dat je hem aansluit. Gebruik die nummers in je regels, zodat werkruimte 12 de tweede werkruimte van je tweede monitor is. `~/.local/state/omarchy/monitors/workspaces` vermeldt welk blok elke monitor heeft.

### Apple-schermen

Als je een Apple-scherm gebruikt, werken de gewone helderheidstoetsen van het toetsenbord ook automatisch wanneer je erop gefocust bent. Dit gebeurt via de kernel-backlight wanneer het scherm er een aanbiedt, en anders via het commando `asdcontrol`.

Op Intel-machines sluit je Apple-schermen aan met een gewone Thunderbolt-kabel. Op andere machines zonder Thunderbolt moet je doorgaans een [DP + USB-A -> USB-C-kabel](https://www.amazon.com/dp/B0BNX7MS6N) gebruiken om het te laten werken. Die kabel zorgt er ook voor dat de luidsprekers en webcam van een Studio Display betrouwbaar werken.

Als je een Apple 6K XDR-scherm gebruikt, zie je mogelijk een fantoomscherm in je `hyprctl monitors`-overzicht. Je kunt dit uitschakelen met iets als `hl.monitor({ output = "DP-2", disabled = true })` in `~/.config/hypr/monitors.lua`.

### Welke monitor je moet kopen

Omarchy is op zijn best op een retina-klasse scherm dat 2x aankan. Dit is wat je nodig hebt om die mooie, scherpe lettertypen voor programmeurs te krijgen, en het is waar bijna alle nieuwe premium laptops met hogeresolutieschermen voor geoptimaliseerd zijn. Op de desktop betekent dat een 27" 5K [Apple Studio Display](https://www.apple.com/studio-display/)/[ProArt PA27JCV](https://www.asus.com/us/displays-desktops/monitors/proart/proart-display-5k-pa27jcv/)/[Samsung S9](https://www.samsung.com/us/computing/monitors/5k/27-viewfinity-s9-5k-monitor-with-thunderbolt-4-matte-display-and-smart-features-ls27c900panxza/)/[Kuycon G27P](https://kuycon.us/monitors/G27P/) of een 32" 6K [Apple XDR](https://www.apple.com/pro-display-xdr/)/[ProArt PA32QCV](https://www.asus.com/displays-desktops/monitors/proart/proart-display-6k-pa32qcv/)/[Kuycon G32P](https://kuycon.us/monitors/G32P/).
