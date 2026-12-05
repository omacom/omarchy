# Monitoren

Omarchy komt het best tot zijn recht op een scherm van retina-klasse dat 2x aankan. Dat heb je nodig voor die mooie, scherpe programmeerlettertypen. Daar zijn bijna alle nieuwe premium laptops met hogeresolutieschermen voor geoptimaliseerd. Dat wil je draaien op een 27" 5K [Apple Studio Display](https://www.apple.com/studio-display/)/[ProArt PA27JCV](https://www.asus.com/us/displays-desktops/monitors/proart/proart-display-5k-pa27jcv/)/[Samsung S9](https://www.samsung.com/us/computing/monitors/5k/27-viewfinity-s9-5k-monitor-with-thunderbolt-4-matte-display-and-smart-features-ls27c900panxza/)/[Kuycon G27P](https://kuycon.us/monitors/G27P/) of een 32" 6K [Apple XDR](https://www.apple.com/pro-display-xdr/)/[ProArt PA32QCV](https://www.asus.com/displays-desktops/monitors/proart/proart-display-6k-pa32qcv/)/[Kuycon G32P](https://kuycon.us/monitors/G32P/).

Omarchy laat Hyprland voor elke monitor een schaal kiezen, zodat een scherm met een lagere dichtheid niet tot 2x wordt gedwongen. Als die keuze niet naar je smaak is, bijvoorbeeld op een 27" of 32" 4K, kies dan een fractionele schaal in het schermpaneel in de bovenbalk (`Super + Ctrl + D`), of stel de standaard voor elke monitor in door `~/.config/hypr/monitors.lua` te openen en over te schakelen op de aanbeveling voor die combinatie:

```lua
hl.monitor({ output = "", mode = "preferred", position = "auto", scale = 1.6 })
```

GTK- en X11-apps zijn de uitzondering: ze worden aanvankelijk getekend voor een 2x-scherm, totdat je een schaal kiest in het schermpaneel. Als je een 1080p- of 1440p-scherm gebruikt en ze te groot uitvallen, kies dan 1x in het paneel, of stel het zelf in:

```lua
hl.monitor({ output = "", mode = "preferred", position = "auto", scale = 1 })
hl.env("GDK_SCALE", "1")
```

Wijzigingen in `GDK_SCALE` gelden voor toepassingen die na de wijziging worden gestart (en GTK accepteert alleen hele getallen, dus houd het op het dichtstbijzijnde gehele getal van je monitorschaal). Zorg er dus voor dat je de vensters die je hebt en die te groot zijn, afsluit na de wijziging (of sluit alle vensters met `Ctrl + Alt + Del`!).

Je kunt ook snel langs de belangrijkste schaalverhoudingen voor monitors stappen (1x, 1.25x, 1.6x, 2x, 3x, 4x) met `Super + /` om hoger te gaan en `Super + Alt + /` om lager te gaan, of er een kiezen in het schermpaneel in de bovenbalk. Deze wijzigen alleen de monitor waarop je gefocust bent, zodat een laptopscherm en een extern scherm elk hun eigen schaal kunnen hebben. Het paneel stelt ook de helderheid, resolutie, vernieuwingsfrequentie en rotatie van elke monitor in, en heeft de hieronder beschreven schuifregelaar voor tekstgrootte. Je keuzes worden voor die fysieke monitor opgeslagen in `~/.local/state/omarchy/monitors/settings`, zodat ze een herstart overleven en de monitor volgen naar welke poort of dock hij de volgende keer ook wordt aangesloten. Ze hebben voorrang op elke regel voor dezelfde monitor in `~/.config/hypr/monitors.lua`, die Omarchy nooit bewerkt. Als je je monitors liever helemaal in dat bestand instelt, voeg er dan `omarchy_monitor_panel_settings = false` aan toe, en de wijzigingen van het paneel blijven dan alleen van kracht totdat Hyprland opnieuw wordt geladen. Omdat `GDK_SCALE` één waarde voor alle schermen is, stelt een gekozen schaal deze in op basis van de monitor met de laagste schaal, zodat X11-apps op het scherm met de hogere dichtheid een beetje klein uitvallen in plaats van te groot op het andere.

### Tekst groter of kleiner maken

Monitorschaling verandert de grootte van alles. Als je alleen grotere of kleinere _tekst_ wilt, is daar één enkele knop voor:

```
omarchy display text size 14
```

Dat neemt een pixelgrootte tussen 9 en 20, en laat de Omarchy-shell, GTK-toepassingen en je terminal samen meebewegen, zodat het hele bureaublad in verhouding blijft. Voer het uit zonder argument om te zien waar je nu staat, en `omarchy display text size reset` om terug te gaan naar de standaard. Foot is de enige achterblijver: het heeft geen manier om zijn configuratie opnieuw te laden, dus draaiende terminals behouden hun oude grootte totdat je een nieuwe opent.

### Laptopschermen uitbreiden en spiegelen

Wanneer je een extern scherm op je laptop aansluit, wordt het beeld automatisch uitgebreid. Maar je kunt dat in plaats daarvan wijzigen in spiegelen met _Extend_ | _Mirror_ in het schermpaneel in de bovenbalk, _Trigger > Hardware_ in het Omarchy-menu, of `Super + Ctrl + Alt + Delete`. Dit is vooral handig als dat externe scherm een projector is en je iets wilt laten zien terwijl je werkt.

Wanneer je uitbreidt, schakelt het sluiten van de klep van de laptop het interne scherm automatisch uit. Het openen van de klep schakelt het weer in. Je kunt dit ook handmatig regelen via _Trigger > Hardware_ in het Omarchy-menu of `Super + Ctrl + Delete`.

Terwijl de laptop is aangesloten, brengt het sluiten van de klep hem nooit in slaapstand, zodat een gedockte laptop wakker blijft, zelfs als het externe scherm even de verbinding verliest. Als er geen extern scherm is aangesloten, vergrendelt het sluiten van de klep op netstroom hem alleen. Op batterij schort het sluiten van de klep zoals gebruikelijk op.

### Meerdere schermen ordenen

Hyprland werkt uitstekend met meerdere schermen. Het schermpaneel in de bovenbalk tekent ze waar ze staan: sleep er een tegen de zijkant van een andere om hem daarheen te verplaatsen, en de ordening wordt opgeslagen samen met de andere instellingen van elke monitor. Voor alles wat het paneel niet dekt, lees je meer over hoe je ze indeelt in [de Hyprland-documentatie over monitors](https://wiki.hypr.land/Configuring/Basics/Monitors/). In Omarchy komen deze in `~/.config/hypr/monitors.lua` als `hl.monitor`-vermeldingen — het bestand wordt geleverd met uitcommentarieerde voorbeelden voor het uitgeschakeld houden van een monitor, modi die het paneel niet biedt, 10-bits kleur en variabele vernieuwingsfrequentie.

Elke monitor heeft zijn eigen werkruimtes 1 tot en met 10, zodat `Super + 1` altijd de eerste werkruimte betekent van de monitor waarop je je bevindt. Achter de schermen nummerd Hyprland werkruimtes nog steeds over alle monitors heen: je laptopscherm (of eerste monitor) krijgt 1–10, de volgende monitor 11–20, enzovoort, en elke monitor behoudt zijn blok elke keer dat je hem aansluit. Gebruik die nummers als je [werkruimteregels](https://wiki.hypr.land/Configuring/Basics/Workspace-Rules/) of vensterregels voor een specifieke monitor schrijft, zodat werkruimte 12 de tweede werkruimte van je tweede monitor is. `~/.local/state/omarchy/monitors/workspaces` vermeldt welk blok elke monitor heeft.

De pijltjestoetsen werken over monitors heen die een rand delen in je indeling. Schermen die elkaar alleen in een hoek raken, of waartussen een opening zit, zijn geen buren, dus gebruik `Ctrl + Alt + Tab` om ertussen te komen.

| Sneltoets | Tussen monitors |
| --- | --- |
| `Super + Arrow` | Verplaatst de focus naar de monitor aan die kant zodra er in die richting geen venster meer over is |
| `Super + Shift + Arrow` | Wisselt met een venster op de monitor aan die kant |
| `Super + Alt + Arrow` | Verplaatst het venster naar een groep op de monitor aan die kant |
| `Super + Shift + Ctrl + Arrow` | Verplaatst het venster naar de monitor aan die kant, naar de werkruimte die deze toont |
| `Super + Shift + Alt + Arrow` | Verplaatst de werkruimte naar de monitor aan die kant, met behoud van het nummer als dat vrij is |
| `Ctrl + Alt + Tab` / `Ctrl + Alt + Shift + Tab` | Verplaatst de focus naar de volgende of vorige monitor, ongeacht de indeling |
| `Super + 1-0`, `Super + Tab`, `Super + Scroll Wheel` | Blijven op de monitor waarop je je bevindt |

Je kunt ook [Hyprmon](https://github.com/erans/hyprmon/) bekijken, als je een TUI wilt om je te helpen met de positionering van meerdere schermen.

### Helderheid regelen

De monitorhelderheid wordt geregeld met de speciale functietoetsen voor helderheid omhoog/omlaag. Als je Shift ingedrukt houdt terwijl je deze indrukt, ga je naar maximale of minimale helderheid. De toetsen regelen het scherm waarop je gefocust bent, zodat externe monitors die DDC/CI spreken op dezelfde manier worden aangepast als het laptopscherm.

### Apple-schermen

Als je een Apple-scherm gebruikt, werken de gewone helderheidstoetsen op het toetsenbord ook automatisch, als je gefocust bent op het Apple-scherm. Dit gebeurt via het commando `asdcontrol`.

Let op: als je een Apple 6K XDR-scherm gebruikt, zie je mogelijk een fantoomscherm in je `hyprctl monitors`-lijst. Je kunt dit uitschakelen met iets als `hl.monitor({ output = "DP-2", disabled = true })` in `~/.config/hypr/monitors.lua`.

Op Intel-machines moet je verbinding maken met Apple-schermen met een gewone Thunderbolt-kabel. Op andere machines zonder Thunderbolt moet je doorgaans een [DP + USB-A -> USB-C-kabel](https://www.amazon.com/dp/B0BNX7MS6N) gebruiken om het aan de praat te krijgen.
