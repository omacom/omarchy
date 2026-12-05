# Updates

Omarchy en je pakketten worden up-to-date gehouden via _Update > Omarchy_ in het Omarchy-menu (`Super + Space`).

Omarchy zelf wordt geïnstalleerd als gewone pacman-pakketten uit de [Omarchy-pakketrepository](https://github.com/omacom-io/omarchy-pkgs), dus een update installeert [de nieuwste Omarchy-release](https://github.com/omacom/omarchy/releases), voert alle openstaande migraties uit om je systeem in overeenstemming te brengen met de nieuwste versie, en werkt alle systeempakketten bij uit de [Omarchy Arch Mirror](https://github.com/omacom-io/omarchy-mirror) en [AUR](https://aur.archlinux.org/) (als je AUR-pakketten hebt geïnstalleerd).

Wanneer er nieuwe releases verschijnen, verschijnt er een pictogram met een cirkelpijl rechts van je klok. Klik erop en het updateproces start.

![update-available](images/update-available.webp)

### Vier kanalen

Omarchy wordt bijgewerkt via vier kanalen: stable, RC, edge en dev. Nieuwe installaties beginnen op het stable-kanaal (edge op Apple Silicon, waar je stable kunt kiezen onder _Update > Channel_), dat de [officiële releases](https://github.com/omacom/omarchy/releases/) volgt, evenals de [stabiele Omarchy Arch-mirror](https://github.com/omacom-io/omarchy-mirror) die een maand achterloopt op de nieuwste, zodat we nieuwe incompatibiliteiten die configuratiewijzigingen vereisen kunnen opvangen voordat ze problemen veroorzaken voor mensen.

Maar als je wilt helpen om die potentiële problemen op te sporen, kun je op het edge-kanaal draaien. Dan blijven je Omarchy-pakketten de nieuwste ontwikkelbuilds volgen en kun je bijwerken naar de nieuwste Arch-pakketten zodra ze beschikbaar zijn. Doe dit alleen als je ervaring hebt met Linux en weet hoe je een systeem met problemen kunt herstellen.

Voor elke nieuwe grote release doen we de laatste validatie via het RC-kanaal. Als je wilt helpen met de laatste afwerking, kom dan langs in #omarchy-release-candidates op Discord.

Tot slot is er het dev-kanaal, dat Omarchy rechtstreeks koppelt aan een git-checkout van de broncode in `~/omarchy`, in combinatie met de edge-pakketten. Gebruik dit kanaal alleen als je een ervaren Linux-gebruiker bent, rechtstreeks aan Omarchy werkt en bereid bent te accepteren dat er dingen stukgaan.

Je kunt tussen kanalen wisselen via _Update > Channel_ in het Omarchy-menu (of `omarchy channel set <stable|rc|edge|dev>` in de terminal, met `omarchy channel current` om te zien waar je zit).

### Van kernel wisselen

Omarchy start met zijn eigen `linux-omarchy`-kernel, maar je kunt er andere naast geïnstalleerd houden, zoals de standaard Arch `linux`-kernel of een experimentele build die je test. Als er meer dan één is, zet _Update > Kernel_ in het Omarchy-menu ze op een rij met een vinkje naast degene die standaard opstart. Kies een andere, voer één keer je wachtwoord in en die start dan na de volgende herstart. De andere kernels blijven in het opstartmenu staan, dus je kunt er nog steeds handmatig een kiezen als de nieuwe standaard je problemen geeft. In de terminal gebruik je `omarchy kernel` om de huidige standaard te zien, `omarchy kernel list` voor wat er geïnstalleerd is en `omarchy kernel set <kernel>` om te wisselen.

### Firmware-updates

Je pakketten zijn niet het enige dat veroudert. Veel laptops en randapparaten leveren BIOS-, SSD- en dockfirmware via de Linux Vendor Firmware Service, en _Update > Firmware_ in het Omarchy-menu haalt alles op en installeert het wat je hardware voor je klaar heeft staan. Het installeert `fwupd` de eerste keer dat je het uitvoert. Veel firmware kan alleen tijdens een herstart worden weggeschreven, dus wees niet verrast als je om een herstart wordt gevraagd.

Wanneer je een instelling in de BIOS zelf moet wijzigen, houd je `Alt` ingedrukt in het systeemmenu (`Super + Escape`) en verandert _Reboot_ in _Reboot to BIOS_, waarmee je rechtstreeks herstart naar de firmware-instellingen zonder bij het opstarten op het juiste moment de juiste toets te hoeven indrukken. Vanuit de terminal is dat `omarchy system firmware`.

### Waarschuwing over rechtstreekse pacman/yay-updates

Als je Arch al kent, kom je misschien in de verleiding om gewoon zelf `pacman -Syu` of `yay -Syu` uit te voeren, maar als je dat doet, mis je de snapshot, migraties en configuratie-updates die Omarchy samen met nieuwe pakketten uitvoert. Daarom stopt Omarchy een rechtstreekse systeemupgrade daadwerkelijk en verwijst je in plaats daarvan naar `omarchy update`. (Als je echt weet wat je doet, vertelt deze beveiliging je hoe je die voor één transactie kunt omzeilen.)

### Slechte updates terugdraaien

Als je ooit een probleem hebt na een update, kun je je systeem terugzetten naar de snapshot die vóór de update is gemaakt. Kies op nieuwe installaties _System > Snapshots_ in het Omarchy-menu, of houd `Space` ingedrukt terwijl de machine opstart, en kies de snapshot van vóór de update. Druk op oudere installaties die met Limine opstarten op een willekeurige toets zodra Limine start en kies daar de snapshot. Zie [systeemsnapshots](47-system-snapshots.md) om van een snapshot weer je systeem te maken.

![bootloader](images/bootloader.webp)

Als je configuratiebestanden op de een of andere manier beschadigd zijn geraakt, kun je ook een Omarchy-herinstallatie uitvoeren met `omarchy reinstall` in de terminal. Hiermee worden alle standaard Omarchy-pakketten opnieuw geïnstalleerd, word je op stable gezet (edge op Apple Silicon) en worden alle pakketten die te nieuw zijn gedowngraded, en worden alle configuratiebestanden gereset. Let op: al je eigen configuratiewijzigingen op de Omarchy-standaarden worden hierbij overschreven!
