# Updates

Eén menu-item houdt alles actueel: _Update > Omarchy_ in het Omarchy-menu (`Super + Space`), of `omarchy update` in de terminal. Het werkt Omarchy zelf en elk pakket op het systeem bij, en maakt eerst een [snapshot](48-system-snapshots.md), zodat je een slechte update altijd met één herstart ongedaan kunt maken.

Als er een nieuwe release uit is, verschijnt er een icoon met een cirkelpijl rechts van je klok. Klik erop en het updateproces start.

![Het update-icoon naast de klok in de bovenbalk](images/update-available.webp)

### Wat een update doet

Omarchy zelf wordt geïnstalleerd als gewone pacman-pakketten (pacman is de pakketbeheerder van Arch) uit de [Omarchy Package Repository](https://github.com/omacom-io/omarchy-pkgs). Een update:

1. Maakt een snapshot van het systeem zoals het nu is.
2. Installeert [de nieuwste Omarchy-release](https://github.com/omacom/omarchy/releases) en werkt alle systeempakketten bij vanaf de [Omarchy Arch Mirror](https://github.com/omacom-io/omarchy-mirror).
3. Voert alle openstaande migraties uit, de kleine scripts die je bestaande installatie in lijn brengen met de nieuwe release.
4. Werkt pakketten uit de [AUR](https://aur.archlinux.org/) bij, als je er hebt geïnstalleerd.

### Werk niet rechtstreeks bij met pacman of yay

Als je Arch al kent, kom je misschien in de verleiding om gewoon zelf `pacman -Syu` of `yay -Syu` uit te voeren. Maar dan mis je de snapshot, migraties en configuratie-updates die Omarchy samen met nieuwe pakketten uitvoert. Daarom stopt Omarchy een rechtstreekse systeemupgrade en wijst het je in plaats daarvan naar `omarchy update`. (Als je echt weet wat je doet, vertelt de beveiliging je hoe je die voor één transactie omzeilt.)

### Slechte updates terugdraaien

Als je na een update een probleem hebt, draai het systeem dan terug naar de snapshot die er vlak voor is gemaakt. Kies _System > Snapshots_ in het Omarchy-menu, of houd `Space` ingedrukt terwijl de machine opstart, en kies de snapshot van vóór de update. Op oudere installaties die met Limine opstarten, druk je op een willekeurige toets zodra Limine start en kies je daar de snapshot. Zie [systeemsnapshots](48-system-snapshots.md) voor de volledige procedure, inclusief wat je moet doen als de machine helemaal niet meer opstart.

Als het je configuratiebestanden zijn die kapot zijn in plaats van de update, zie [terugzetten naar de standaardinstellingen](44-dotfiles.md#resetting-to-the-defaults).

### Firmware-updates

Je pakketten zijn niet het enige dat veroudert. Veel laptops en randapparaten leveren BIOS-, SSD- en dockfirmware via de Linux Vendor Firmware Service, en _Update > Firmware_ in het Omarchy-menu haalt op en installeert wat er voor je hardware klaarstaat. Het installeert `fwupd` de eerste keer dat je het uitvoert. Veel firmware kan alleen tijdens een herstart worden geschreven, dus wees niet verrast als je om een herstart wordt gevraagd.

Als je een instelling in de BIOS zelf moet wijzigen, houd dan `Alt` ingedrukt in het systeemmenu (`Super + Escape`) en _Reboot_ verandert in _Reboot to BIOS_, waarmee je rechtstreeks herstart naar de firmware-instellingen zonder dat je bij het opstarten de juiste toets hoeft te raken. Vanuit de terminal is dat `omarchy system firmware`.

### Vier kanalen

Een kanaal bepaalt hoe vers je updates zijn. De meeste mensen kunnen het beste op stable blijven.

| Kanaal | Wat je krijgt | Voor wie het is |
| --- | --- | --- |
| stable | De [officiële releases](https://github.com/omacom/omarchy/releases/), plus de [stabiele Omarchy Arch-mirror](https://github.com/omacom-io/omarchy-mirror), die één maand achterloopt op de nieuwste Arch-pakketten zodat nieuwe incompatibiliteiten worden opgemerkt voordat ze je problemen bezorgen | Iedereen. Nieuwe installaties beginnen hier (edge op Apple Silicon, waar je stable kunt kiezen onder _Update > Channel_). |
| RC | De release candidate van de volgende grote release, voor de laatste validatie | Iedereen die wil helpen met de laatste afwerking. Kom gezellig langs in #omarchy-release-candidates op Discord. |
| edge | De nieuwste ontwikkelbuilds van Omarchy, en de nieuwste Arch-pakketten zodra ze beschikbaar zijn | Mensen met ervaring met Linux die weten hoe ze een systeem met problemen herstellen, en die problemen vroeg willen helpen opsporen. |
| dev | Omarchy direct gekoppeld aan een git-checkout van de broncode in `~/omarchy`, gecombineerd met de edge-pakketten | Ervaren Linux-gebruikers die rechtstreeks aan Omarchy werken en bereid zijn om te gaan met dingen die stukgaan. |

Wissel tussen kanalen via _Update > Channel_ in het Omarchy-menu, of `omarchy channel set <stable|rc|edge|dev>` in de terminal, met `omarchy channel current` om te zien waar je zit.

### Wisselen van kernel

De kernel is de kern van Linux, het deel dat met je hardware praat. Omarchy start met zijn eigen `linux-omarchy`-kernel, maar je kunt er andere naast geïnstalleerd houden, zoals de standaard Arch-kernel `linux` of een experimentele build die je aan het testen bent.

Als er meer dan één is, zet _Update > Kernel_ in het Omarchy-menu ze op een rij met een vinkje naast degene die standaard opstart. Kies een andere, voer eenmalig je wachtwoord in, en die start na de volgende herstart op. De andere kernels blijven in het opstartmenu staan, dus je kunt er nog steeds handmatig een kiezen als de nieuwe standaard problemen geeft.

In de terminal:

- `omarchy kernel` toont de huidige standaard.
- `omarchy kernel list` toont wat er geïnstalleerd is.
- `omarchy kernel set <kernel>` wisselt.
