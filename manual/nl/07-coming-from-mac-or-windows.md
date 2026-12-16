# Kom je van Mac of Windows

Als je jaren op macOS of Windows hebt doorgebracht, kennen je vingers honderd dingen waarvan je brein is vergeten dat het ze ooit heeft geleerd. Dit hoofdstuk is de vertaallaag: waar die instincten terechtkomen in Omarchy. De functies zelf worden elders uitgebreid behandeld. Dit is alleen de kaart.

### Super is het middelpunt van alles

Al het spiergeheugen dat je rond Cmd of de Windows-toets hebt opgebouwd, gaat over op één toets: Super. Dat is de Windows-toets op een pc-toetsenbord, en het is het anker voor vrijwel elke sneltoets in Omarchy.

Je reflex voor Spotlight of Raycast of het Start-menu wordt `Super + Space`. Daarmee open je het Omarchy-menu, waarmee je apps start, instellingen wijzigt, software installeert, het scherm vastlegt en zo ongeveer alles verder doet. Begin te typen om te filteren. `Super + Alt + Space` toont elke app op één raster, zoals Launchpad dat doet. Zie [vensters & werkruimtes](08-navigation.md).

### Geen bureaubladpictogrammen, en het dock blijft uit de weg

Er zijn geen pictogrammen om op het bureaublad te rangschikken. Er is wel een dock, maar dat verbergt zich zodra een werkruimte een venster heeft, totdat je de aanwijzer naar de bijbehorende rand van het scherm duwt (de onderste, tenzij je het verplaatst). Zie [het dock](08-navigation.md#the-dock).

Apps starten vanaf een sneltoets of vanuit het menu: `Super + Return` voor de terminal, `Super + Shift + Return` voor de browser, en `Super + K` voor een lijst van alles wat is toegewezen.

Het enige permanente stukje UI is [de bovenbalk](09-the-top-bar.md), die alles dekt wat de menubalk, het systeemvak en het Notification Center vroeger voor je deden. Vrijwel elke widget daarop doet iets bij een klik met links, rechts of het midden.

### Vensters plaatsen zichzelf

De grootste omschakeling in denken: je sleept vensters niet rond en klikt ze niet vast op schermhelften. Open een venster en het neemt het hele scherm in beslag. Open een tweede en ze splitsen het. Je vist nooit een venster onder een ander vandaan, omdat vensters niet overlappen.

Als je echt een zwevend venster nodig hebt, haalt `Super + T` het actieve venster uit de tegelindeling (en zet het terug). Maar geef het tegelen eerst een echte kans. Het is het hart van het geheel. [Vensters & werkruimtes](08-navigation.md) loodst je erdoorheen.

Werkruimtes voelen vertrouwd aan: het zijn macOS Spaces of virtuele bureaubladen van Windows, behalve dat je ze ook echt zult gebruiken, omdat `Super + 1/2/3/4` rechtstreeks naar er een springt en `Super + Shift + 1/2/3/4` het actieve venster daarheen stuurt. Geen animatievertraging, gewoon onmiddellijk springen. Dat betekent dat je misschien niet eens meerdere monitoren nodig hebt, als je dat vroeger gewend was.

### Kopiëren en plakken werken gewoon

Op de Mac had je overal Cmd + C. Op Windows had je overal Ctrl + C, behalve in de terminal, waar het je programma beëindigt. Omarchy geeft je `Super + C`, `Super + X` en `Super + V`, en die werken overal, ook in de terminal. Geen aparte reflex om te leren voor de shell.

Windows-mensen: je klembordgeschiedenis van Win + V zit op `Super + Ctrl + V`, en die bewaart zowel afbeeldingen als tekst. Zie [klembord](11-unified-clipboard-history.md).

### De vertaaltabel

| Je grijpt naar | In Omarchy |
| ------------- | ---------- |
| Spotlight / Raycast / Start-menu | `Super + Space`, het Omarchy-menu |
| AirDrop | LocalSend, via `Super + Ctrl + S`. Zie [desktop-apps](20-guis.md#localsend) |
| Cmd + Shift + 4 / Win + Shift + S | `Super + Ctrl + Alt + C` of `Print Screen`. Zie [schermafbeeldingen & opnames](14-screenshots-recording.md) |
| Scherm delen in een gesprek | Start het vanuit het gesprek en kies dan een scherm, venster of gebied. Zie [scherm delen](14-screenshots-recording.md#sharing-your-screen-in-a-call) |
| Printers & scanners | _Print Settings_ in het app-raster (`Super + Alt + Space`). Zie [hoe voeg ik een printer toe?](51-faq.md#how-do-i-add-a-printer) |
| Notification Center | Meldingsgeschiedenis op `Super + Shift + Alt + ,` |
| Time Machine (voor het systeem) | Automatische [systeemsnapshots](48-system-snapshots.md) bij elke update |
| App Store / een installatieprogramma downloaden | _Install_ in het menu, of `omarchy pkg add`. Zie [andere pakketten](17-other-packages.md) |
| Systeeminstellingen / Configuratiescherm | _Setup_ in het menu, waarmee je gewone configuratiebestanden bewerkt. Zie [dotfiles](44-dotfiles.md) |
| Finder / Verkenner | Files, op `Super + Shift + F`. Zie [desktop-apps](20-guis.md#files) |
| Safari / Edge | Google Chrome op `Super + Shift + Return`; kies een andere onder _Setup > Defaults > Browser_. Zie [browsers](18-browsers.md) |
| Voorvertoning / Foto's | Omaview voor afbeeldingen, video en muziek, Document Viewer voor pdf's. Zie [desktop-apps](20-guis.md#omaview) |
| TextEdit / Kladblok | Plain, op `Super + Shift + N`; kies een andere onder _Setup > Defaults > Editor_ |

### Sommige dingen zijn echt anders

Veel instellingen staan in tekstbestanden die je bewerkt, niet in panelen waar je doorheen klikt. Dat klinkt primitief, totdat je beseft dat het betekent dat elke aanpassing kan worden bekeken, naar je volgende machine kan worden gekopieerd en in versiebeheer kan worden gezet. Het _Setup_-menu zet je rechtstreeks in het juiste bestand en herstart alles wat herstart moet worden als je klaar bent.

Updates komen via één commando, _Update > Omarchy_, dat Omarchy zelf en elk pakket op het systeem bijwerkt, nadat er eerst een snapshot is gemaakt. Geen updaters per app die je op willekeurige momenten lastigvallen. Zie [updates](47-updates.md).

Software komt van een pakketbeheerder, niet van gedownloade installatieprogramma's. Zie [andere pakketten](17-other-packages.md).

En als je een venster sluit, stopt de app ook echt. Er is geen macOS-limbo waarin het programma blijft draaien zonder vensters. `Super + W` (of `Super + Q`, als dat het vingergeheugen is waarmee je aankwam) betekent weg.

### Op Mac-hardware

Omarchy draait goed op Intel Macs, en op M1-, M2- en M3-Macs met Omarchy for Apple Silicon. Zie [Mac-ondersteuning](05-mac-support.md). En het toetsenbord is vriendelijk voor je: Omarchy wijst niets opnieuw toe, en Linux behandelt de Command-toets als Super, dus Super zit precies waar Cmd altijd zat. Je duim merkt de overstap niet.

### Geef het twee weken

De instincten gaan sneller over dan je zou denken. Blader één keer door het hoofdstuk [sneltoetsen](10-hotkeys.md), en druk telkens wanneer je een toewijzing niet meer weet op `Super + K`. Die toont je ze allemaal. Dat is de enige sneltoets die je echt uit je hoofd moet leren.
