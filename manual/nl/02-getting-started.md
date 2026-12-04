# Aan de slag

Omarchy wordt geïnstalleerd met een ISO. Je kunt kiezen tussen een installatie op de volledige schijf, waarbij de hele schijf wordt overgenomen, of een installatie in vrije ruimte, waarbij Omarchy in de niet-toegewezen ruimte op een schijf wordt geplaatst — zo dualboot je naast Windows of een ander OS (zie [dual-boot-installatie](50-dual-boot-install.md) — let op dat je eerst BitLocker in Windows moet uitschakelen). Hoe dan ook is de installatie altijd volledig versleuteld, en de optie voor de volledige schijf wist de geselecteerde schijf, dus zorg dat je een back-up maakt voordat je een bestaande schijf gebruikt!

Op een Apple Silicon Mac installeer je in plaats daarvan vanuit macOS, zonder ISO of USB-stick. Zie [Omarchy voor Apple Silicon](44-mac-support.md#omarchy-for-apple-silicon).

[Download eerst de Omarchy-ISO](https://omarchy.org/), zet hem op een USB-stick (gebruik [Rufus](https://rufus.ie/) op Windows, [balenaEtcher](https://etcher.balena.io/) op Mac, of [caligula](https://github.com/ifd3f/caligula) op Linux), en start op vanaf de stick.

Er zijn drie ISO's, dus kies degene voor jouw machine:

- **x86** voor pc's met een Intel- of AMD-processor.
- **ARM** voor de NVIDIA DGX Spark, RTX Spark-laptops van ASUS en Dell, en de Raspberry Pi 4.
- **Snapdragon** voor laptops met een Qualcomm Snapdragon-processor.

Download op het vasteland van China in plaats daarvan de ISO's van de China-editie van [omarchy.cn](https://omarchy.cn/).

Omarchy ondersteunt Secure Boot, en je [stelt het in](48-security.md#secure-boot) zodra Omarchy is geïnstalleerd. De USB-stick zelf kan er nog niet mee opstarten, dus schakel **Secure Boot** uit in je UEFI-instellingen voordat je vanaf de stick opstart, maar laat **TPM 2.0** aanstaan.

Nog niet klaar om te installeren? Druk op `Space` op het welkomstscherm van het installatieprogramma om het volledige Omarchy-bureaublad uit te proberen zonder je schijven aan te raken. De hardware en drivers van je machine worden voor de sessie ingesteld, zodat je Wi-Fi, geluid, thema's en apps echt kunt testen.

Beantwoord daarna de configuratievragen, en bevestig ze zoals hier:

 ![install-config](images/install-config.webp)

Selecteer daarna een schijf voor je installatie, en leun achterover en geniet van de installatieshow. Op de snelste moderne machines kan het in minder dan een minuut klaar zijn, maar zelfs op een oudere computer zou het niet meer dan 5 minuten moeten duren.

 ![install-done](images/install-done.webp)

Nu ben je klaar voor Omarchy!

### Gebruik een bekabeld of 2.4ghz-toetsenbord!

Met de volledige schijfversleuteling kun je het wachtwoord bij het opstarten niet invoeren vanaf een Bluetooth-toetsenbord. Net zoals je geen Bluetooth-toetsenbord kunt gebruiken om het BIOS op een pc te openen. Je hebt een toetsenbord nodig dat ofwel een 2.4ghz-dongle gebruikt of een kabel (wat sowieso veel fijner is voor de latency!). Persoonlijk ben ik dol op de [Lofree Flow84](https://www.lofree.co/products/lofree-flow-the-smoothest-mechanical-keyboard)!

### Installeren voor een andere eigenaar

Als je een machine instelt voor iemand anders — een familielid, een nieuwe medewerker, een koper — moet je de persoonlijke vragen niet namens hen beantwoorden. Druk op `Ctrl + C` op het allereerste scherm van het installatieprogramma (de toetsenbordselectie), en Omarchy zal aanbieden om de machine in plaats daarvan voor te bereiden voor een andere eigenaar. Het systeem wordt meteen geïnstalleerd, maar alle persoonlijke instellingen — toetsenbordindeling, gebruikersnaam, wachtwoord — worden uitgesteld tot de machine voor het eerst opstart. De schijf is nog steeds versleuteld, en het wachtwoord dat de nieuwe eigenaar bij die eerste start kiest, wordt ook het versleutelingswachtwoord. (Een machine die je al hebt gebruikt, kan ook zonder herinstallatie worden overgedragen — zie [de computer resetten](48-security.md).)

### Installaties zonder toezicht

De ISO kan ook volledig zelfstandig installeren — geen toetsenbord, geen wizard — wanneer hij zijn configuratie krijgt aangereikt op een tweede schijf. Dat is de manier om Omarchy te behandelen als een basisimage voor VM's en machineparken. Zie [installaties zonder toezicht](51-unattended-installs.md).

### Versleuteling

Omarchy wordt altijd met versleuteling geïnstalleerd. Dat is de veilige, verantwoorde keuze voor elke computer die mogelijk verloren kan raken of gestolen kan worden. Je wilt niet dat iemand met toegang tot je hardware bij je gegevens kan!

Voor een machine die moet opstarten zonder dat er iemand is om het schijfwachtwoord te typen, zoals een machine op afstand of een machine die je aan een agent hebt overhandigd, schakel je in plaats daarvan [Inloggen zonder wachtwoord](48-security.md#passwordless-login) in.

### Taal

Omarchy spreekt 50 talen — dezelfde set als omarchy.org — en Engels is de standaard. Om te wisselen, open je het Omarchy-menu en ga je naar _Setup > Region > Language_, of voer je `omarchy language <code>` uit in een terminal (`omarchy language list` toont de codes). Het menu, het bureaublad en Omarchy's eigen meldingen veranderen onmiddellijk van taal, en elke applicatie die je daarna opent, doet ook mee. Apps die al open waren, wisselen zodra je ze opnieuw start.

Om de taal te behouden maar datums, tijden, getallen, geld, eenheden en papierformaten te schrijven zoals een andere regio dat doet (Engels met Europese datums en een 24-uursklok, bijvoorbeeld), kies je een regio onder _Setup > Region > Formats_, waar elke keuze een voorbeeld toont, of voer je `omarchy region formats <code>` uit (`omarchy region formats list` toont de codes). _Same as language_ gaat terug naar de eigen opmaak van de taal. Net als een taalwisseling bereikt het de apps die je daarna opent.

Omarchy bestaat in twee edities. De China-editie heeft Omarchy's China-mirrors, en apps die werken op het vasteland van China in plaats van geblokkeerde apps, met hun sneltoetsen; de wereldwijde editie is al het andere. Het installatieprogramma kiest de China-editie op basis van een tijdzone op het vasteland van China. Om te wisselen, kies je _China_ of _Global_ onder _Setup > Region > Edition_, of voer je `omarchy region set cn` of `omarchy region set global` uit. Het voegt meteen de apps en sneltoetsen van de editie toe en werkt het systeem bij vanaf zijn mirrors; ontwikkeltools zoals npm, pip en Go volgen na je volgende herstart.

### Hulp als je vastloopt

Als je vastloopt, kun je meestal wel iemand vinden die wil helpen in het _#omarchy-help_-kanaal op [de community-Discord](https://omarchy.org/discord).
