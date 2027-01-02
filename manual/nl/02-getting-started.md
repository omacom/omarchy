# Omarchy installeren

Op een Apple Silicon Mac installeer je in plaats daarvan vanuit macOS, zonder ISO of USB-stick. Zie [Omarchy voor Apple Silicon](05-mac-support.md#omarchy-for-apple-silicon).

Op andere ondersteunde machines installeert Omarchy vanaf een USB-stick in slechts een paar seconden op de snelste moderne machines en in niet meer dan 30 seconden, zelfs op een oudere computer. De installatie is altijd volledig versleuteld, en een installatie op de volledige schijf wist de geselecteerde schijf, dus zorg ervoor dat je een back-up maakt voordat je een bestaande schijf gebruikt!

1. [Download de Omarchy ISO](https://omarchy.org/) voor je machine (zie [welke ISO](#which-iso) hieronder).
2. Zet hem op een USB-stick. Gebruik [Rufus](https://rufus.ie/) op Windows, [balenaEtcher](https://etcher.balena.io/) op Mac, of [caligula](https://github.com/ifd3f/caligula) op Linux.
3. Schakel **Secure Boot** uit in je UEFI-instellingen (het firmwarescherm dat oudere pc's de BIOS noemen), maar laat **TPM 2.0** aanstaan. Omarchy ondersteunt Secure Boot, maar de USB-stick zelf kan er nog niet mee opstarten, dus je [stelt het in](49-security.md#secure-boot) zodra Omarchy is geïnstalleerd.
4. Start op vanaf de stick.
5. Beantwoord de configuratievragen en bevestig ze zo:

   ![De overzichtstabel van het installatieprogramma met je antwoorden, met Yes en "No, change it" eronder](images/install-config.webp)

6. Selecteer een schijf voor je installatie, leun achterover en kijk hoe de installatieshow voorbij raast.

   ![Het installatieprogramma dat meldt dat Omarchy in 2.51 seconden is geïnstalleerd, met een Reboot Now-knop](images/install-done.webp)

Nu ben je klaar om te Omarchy'en!

Nog niet klaar om te installeren? Druk op `Space` op het welkomstscherm van het installatieprogramma om het volledige Omarchy-bureaublad uit te proberen zonder je schijven aan te raken. De hardware en stuurprogramma's van je machine worden voor de sessie ingesteld, zodat je Wi-Fi, geluid, thema's en apps echt kunt testen.

### Welke ISO

Er zijn drie ISO's, dus kies degene voor je machine:

- **x86** voor pc's met een Intel- of AMD-processor.
- **ARM** voor de NVIDIA DGX Spark, RTX Spark-laptops van ASUS en Dell, en de Raspberry Pi 4.
- **Snapdragon** voor laptops met een Qualcomm Snapdragon-processor.

Op het vasteland van China download je in plaats daarvan de ISO's van de China-editie van [omarchy.cn](https://omarchy.cn/).

### Volledige schijf of dual boot

Het installatieprogramma biedt twee soorten installaties:

- Een **installatie op de volledige schijf** neemt de hele schijf over en wist hem.
- Een **installatie in vrije ruimte** plaatst Omarchy in de niet-toegewezen ruimte op een schijf. Zo dualboot je naast Windows of een ander OS. Je moet eerst BitLocker in Windows uitschakelen. Zie [dual-boot installatie](04-dual-boot-install.md).

### Gebruik een bekabeld of 2.4ghz-toetsenbord!

De versleuteling van de volledige schijf staat je niet toe om het wachtwoord bij het opstarten in te voeren vanaf een Bluetooth-toetsenbord, net zoals je geen Bluetooth-toetsenbord kunt gebruiken om de BIOS op een pc te openen. Je hebt een toetsenbord nodig dat ofwel een 2.4ghz-dongle gebruikt of een kabel (wat sowieso veel fijner is voor de latency!). Ik ben zelf dol op de [Lofree Flow84](https://www.lofree.co/products/lofree-flow-the-smoothest-mechanical-keyboard)!

### Installeren voor een andere eigenaar

Als je een machine instelt voor iemand anders (een familielid, een nieuwe medewerker, een koper), moet je de persoonlijke vragen niet namens hen beantwoorden. Druk op `Ctrl + C` op het allereerste scherm van het installatieprogramma (de toetsenbordselectie), en Omarchy zal aanbieden om de machine in plaats daarvan voor te bereiden voor een andere eigenaar.

Het systeem installeert meteen, maar alle persoonlijke instellingen (toetsenbordindeling, gebruikersnaam, wachtwoord) worden uitgesteld tot de machine voor de eerste keer opstart. De schijf is nog steeds versleuteld, en het wachtwoord dat de nieuwe eigenaar bij die eerste opstart kiest, wordt ook het versleutelingswachtwoord.

Een machine die je al hebt gebruikt, kan ook zonder herinstallatie worden overgedragen. Zie [de computer resetten](49-security.md).

### Installaties zonder toezicht

De ISO kan ook volledig zelfstandig installeren, zonder toetsenbord en zonder wizard, wanneer hij zijn configuratie op een tweede schijf krijgt aangeleverd. Dat is de manier om Omarchy te behandelen als basisimage voor VMs en machineparken. Zie [installaties zonder toezicht](06-unattended-installs.md).

### Versleuteling

Er is geen optie om zonder versleuteling te installeren. Het is de veilige, verantwoorde keuze voor elke computer die mogelijk verloren kan gaan of gestolen kan worden. Je wilt niet dat iemand met toegang tot je hardware bij je gegevens kan!

Voor een machine die moet opstarten zonder dat er iemand is om het schijfwachtwoord in te typen, zoals een machine op afstand of een die je aan een agent hebt overgedragen, schakel je in plaats daarvan [Wachtwoordloos inloggen](49-security.md#passwordless-login) in.

### Hulp als je vastloopt

Als je vastloopt, vind je meestal wel iemand die wil helpen in het _#omarchy-help_-kanaal op [de community-Discord](https://omarchy.org/discord).
