# Omarchy installeren

Op een Apple Silicon Mac installeer je in plaats daarvan vanuit macOS, zonder ISO of USB-stick. Zie [Omarchy voor Apple Silicon](05-mac-support.md#omarchy-for-apple-silicon).

Op andere ondersteunde machines installeer je Omarchy vanaf een USB-stick in minder dan een minuut op de snelste moderne machines en in niet meer dan 5 minuten zelfs op een oudere computer. De installatie is altijd volledig versleuteld, en een installatie op de volledige schijf wist de gekozen schijf, dus zorg dat je een back-up maakt voordat je een bestaande schijf gebruikt!

1. [Download de Omarchy ISO](https://omarchy.org/) voor je machine (zie [welke ISO](#which-iso) hieronder).
2. Zet hem op een USB-stick. Gebruik [Rufus](https://rufus.ie/) op Windows, [balenaEtcher](https://etcher.balena.io/) op Mac, of [caligula](https://github.com/ifd3f/caligula) op Linux.
3. Schakel **Secure Boot** uit in je UEFI-instellingen (het firmwarescherm dat oudere pc's de BIOS noemen), maar laat **TPM 2.0** aan staan. Omarchy ondersteunt Secure Boot, maar de USB-stick zelf kan er nog niet mee opstarten, dus [stel je het in](49-security.md#secure-boot) zodra Omarchy is geïnstalleerd.
4. Start op vanaf de stick.
5. Beantwoord de configuratievragen en bevestig ze zo:

![De beoordelingstabel van het installatieprogramma met je antwoorden, met Yes en "No, change it" eronder](images/install-config.webp)

6. Kies een schijf voor je installatie, leun achterover en kijk toe hoe de installatieshow zich ontvouwt.

![Het installatieprogramma dat meldt dat Omarchy in 2.51 seconden is geïnstalleerd, met een knop Reboot Now](images/install-done.webp)

Nu ben je klaar om te Omarchy'en!

Niet klaar om te installeren? Druk op `Space` in het welkomstscherm van het installatieprogramma om de volledige Omarchy-desktop te proberen zonder je schijven aan te raken. De hardware en stuurprogramma's van je machine worden voor de sessie ingesteld, zodat je Wi-Fi, geluid, thema's en apps echt kunt testen.

### Welke ISO

Er zijn drie ISO's, dus kies de juiste voor je machine:

- **x86** voor pc's met een Intel- of AMD-processor.
- **ARM** voor de NVIDIA DGX Spark, RTX Spark-laptops van ASUS en Dell, en de Raspberry Pi 4.
- **Snapdragon** voor laptops met een Qualcomm Snapdragon-processor.

Download in het vasteland van China in plaats daarvan de ISO's van de China-editie van [omarchy.cn](https://omarchy.cn/).

### Volledige schijf of dual boot

Het installatieprogramma biedt twee soorten installaties:

- Een **installatie op de volledige schijf** neemt de hele schijf over en wist deze.
- Een **installatie in vrije ruimte** plaatst Omarchy in de niet-toegewezen ruimte op een schijf. Zo dual-boot je naast Windows of een ander OS. Je moet eerst BitLocker in Windows uitschakelen. Zie [dual-boot-installatie](04-dual-boot-install.md).

### Gebruik een bedraad of 2.4ghz-toetsenbord!

Met de versleuteling van de volledige schijf kun je het wachtwoord bij het opstarten niet invoeren vanaf een Bluetooth-toetsenbord, net zoals je geen Bluetooth-toetsenbord kunt gebruiken om de BIOS op een pc te openen. Je hebt een toetsenbord nodig dat een 2.4ghz-dongle gebruikt of een kabel (wat voor de latentie sowieso veel fijner is!). Zelf ben ik dol op de [Lofree Flow84](https://www.lofree.co/products/lofree-flow-the-smoothest-mechanical-keyboard)!

### Installeren voor een andere eigenaar

Als je een machine instelt voor iemand anders (een familielid, een nieuwe medewerker, een koper), moet je de persoonlijke vragen niet namens hen beantwoorden. Druk op `Ctrl + C` in het allereerste scherm van het installatieprogramma (de toetsenbordselectie), en Omarchy biedt aan om de machine in plaats daarvan voor te bereiden voor een andere eigenaar.

Het systeem installeert meteen, maar alle persoonlijke instellingen (toetsenbordindeling, gebruikersnaam, wachtwoord) worden uitgesteld tot de machine voor het eerst opstart. De schijf is nog steeds versleuteld, en het wachtwoord dat de nieuwe eigenaar bij die eerste start kiest, wordt ook het versleutelingswachtwoord.

Een machine die je al hebt gebruikt, kun je ook zonder herinstallatie overdragen. Zie [de computer resetten](49-security.md).

### Installaties zonder toezicht

De ISO kan ook volledig zelfstandig installeren, zonder toetsenbord en zonder wizard, wanneer de configuratie op een tweede schijf wordt aangeleverd. Dat is de manier om Omarchy te behandelen als basisimage voor VM's en machineparken. Zie [installaties zonder toezicht](06-unattended-installs.md).

### Versleuteling

Er is geen optie om zonder versleuteling te installeren. Het is de veilige, verantwoorde keuze voor elke computer die mogelijk verloren kan gaan of gestolen kan worden. Je wilt niet dat iemand met toegang tot je hardware bij je gegevens kan!

Voor een machine die moet opstarten zonder dat er iemand is om het schijfwachtwoord in te typen, zoals een machine op afstand of een machine die je aan een agent hebt overhandigd, schakel je in plaats daarvan [Passwordless login](49-security.md#passwordless-login) in.

### Taal

Omarchy spreekt 50 talen, dezelfde set als omarchy.org, en Engels is de standaard. Om te wisselen open je het Omarchy-menu en ga je naar _Setup > Region > Language_, of voer je `omarchy language <code>` uit in een terminal (`omarchy language list` toont de codes). Het menu, de desktop en Omarchy's eigen meldingen wisselen onmiddellijk van taal, en elke app die je daarna opent volgt ook. Apps die al open waren, wisselen zodra je ze herstart.

![Het Omarchy-menu dat wisselt tussen Engels, Catalaans, Grieks, Pools en Singalees](images/language-menu.webp)

Om de taal te behouden maar datums, tijden, getallen, geld, eenheden en papierformaten te schrijven zoals een andere regio dat doet (bijvoorbeeld Engels met Europese datums en een 24-uurs klok), kies je een regio onder _Setup > Region > Formats_, waar elke keuze een voorbeeld toont, of voer je `omarchy region formats <code>` uit (`omarchy region formats list` toont de codes). _Same as language_ gaat terug naar de indelingen van de taal zelf. Net als een taalwisseling bereikt het de apps die je daarna opent.

Omarchy bestaat in twee edities. De China-editie heeft Omarchy's China-mirrors (de servers waar updates van worden gedownload) en apps die werken op het vasteland van China in plaats van geblokkeerde apps, met hun sneltoetsen. De globale editie is al het andere. Het installatieprogramma kiest de China-editie op basis van een tijdzone op het vasteland van China.

Om te wisselen kies je _China_ of _Global_ onder _Setup > Region > Edition_, of voer je `omarchy region set cn` of `omarchy region set global` uit. Het voegt de apps en sneltoetsen van de editie toe en werkt het systeem meteen bij vanaf de bijbehorende mirrors; ontwikkelaarstools zoals npm, pip en Go volgen na je volgende herstart.

### Hulp als je vastloopt

Als je vastloopt, vind je meestal wel iemand die wil helpen in het kanaal _#omarchy-help_ op [de community-Discord](https://omarchy.org/discord).
