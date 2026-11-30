# Aan de slag

Omarchy wordt geïnstalleerd met een ISO. Je kunt kiezen tussen een installatie op de volledige schijf, die de hele schijf overneemt, of een installatie in vrije ruimte, die Omarchy in de niet-toegewezen ruimte op een schijf plaatst — zo dual boot je naast Windows of een ander OS (zie [dual-boot-installatie](50-dual-boot-install.md) — let op: je moet eerst BitLocker in Windows uitschakelen). In beide gevallen is volledige versleuteling standaard ingeschakeld, en de optie voor de volledige schijf wist de geselecteerde schijf, dus zorg dat je een back-up maakt voordat je een bestaande schijf gebruikt!

Op een Apple Silicon Mac installeer je in plaats daarvan vanuit macOS, zonder ISO of USB-stick. Zie [Omarchy voor Apple Silicon](44-mac-support.md#omarchy-for-apple-silicon).

[Download de Omarchy ISO](https://omarchy.org/) eerst, zet hem op een USB-stick (gebruik [Rufus](https://rufus.ie/) op Windows, [balenaEtcher](https://etcher.balena.io/) op Mac, of [caligula](https://github.com/ifd3f/caligula) op Linux), en start op vanaf de stick.

_Je moet Secure Boot en/of TPM uitschakelen in de BIOS. Je moet deze uitschakelen om Omarchy te kunnen installeren. Het zijn beveiligingsschema's van Microsoft, bedoeld voor Windows en aan Microsoft gelieerde Linux-distributies._

Beantwoord daarna de configuratievragen en bevestig ze zoals hier:

 ![install-config](images/install-config.webp)

Selecteer daarna een schijf voor je installatie, leun achterover en kijk hoe de installatieshow voorbijtrekt. Op de snelste moderne machines kan het in minder dan een minuut klaar zijn, maar zelfs op een oudere computer zou het niet meer dan 5 minuten mogen duren.

 ![install-done](images/install-done.webp)

Nu ben je klaar voor Omarchy!

### Gebruik een bedraad toetsenbord of een toetsenbord met 2.4ghz!

Met volledige schijfversleuteling kun je bij het opstarten het wachtwoord niet invoeren vanaf een Bluetooth-toetsenbord. Net zoals je geen Bluetooth-toetsenbord kunt gebruiken om de BIOS op een PC te openen. Je hebt een toetsenbord nodig dat een 2.4ghz-dongle gebruikt of een kabel (wat voor latency sowieso veel fijner is!). Persoonlijk ben ik dol op de [Lofree Flow84](https://www.lofree.co/products/lofree-flow-the-smoothest-mechanical-keyboard)!

### Installeren voor een andere eigenaar

Als je een machine instelt voor iemand anders — een familielid, een nieuwe medewerker, een koper — moet je de persoonlijke vragen niet namens hen beantwoorden. Druk op `Ctrl + C` in het allereerste scherm van het installatieprogramma (de toetsenbordselectie), en Omarchy biedt aan om de machine in plaats daarvan voor te bereiden voor een andere eigenaar. Het systeem wordt meteen geïnstalleerd, maar alle persoonlijke instellingen — toetsenbordindeling, gebruikersnaam, wachtwoord — worden uitgesteld tot de machine voor het eerst opstart. De schijf is nog steeds standaard versleuteld, en het wachtwoord dat de nieuwe eigenaar bij die eerste start kiest, wordt ook het versleutelingswachtwoord. (Een machine die je al hebt gebruikt, kun je ook zonder herinstallatie overdragen — zie [de computer resetten](48-security.md).)

### Installaties zonder toezicht

De ISO kan ook helemaal zelfstandig installeren — geen toetsenbord, geen wizard — wanneer de configuratie op een tweede schijf wordt aangeleverd. Zo behandel je Omarchy als basisimage voor VM's en machineparken. Zie [installaties zonder toezicht](51-unattended-installs.md).

### Versleuteling

Omarchy wordt altijd met versleuteling geïnstalleerd. Dat is de veilige, verantwoorde keuze voor elke computer die mogelijk verloren kan raken of gestolen kan worden. Je wilt niet dat iemand met toegang tot je hardware bij je gegevens kan!

Voor een machine die moet opstarten zonder dat er iemand is om het schijfwachtwoord in te typen, zoals een machine op afstand of een die je aan een agent hebt overgedragen, schakel je in plaats daarvan [Inloggen zonder wachtwoord](48-security.md#passwordless-login) in.

### Taal

Omarchy spreekt 50 talen — dezelfde set als omarchy.org — en Engels is de standaardtaal. Om te wisselen open je het Omarchy-menu en ga je naar _Setup > Region > Language_, of voer je `omarchy language <code>` uit in een terminal (`omarchy language list` toont de codes). Het menu, de desktop en Omarchy's eigen meldingen wisselen meteen van taal, en elke applicatie die je daarna opent, volgt ook. Apps die al open waren, wisselen zodra je ze opnieuw opstart.

Om de taal te behouden maar datums, tijden, getallen, geld, eenheden en papierformaten te schrijven zoals een andere regio dat doet (bijvoorbeeld Engels met Europese datums en een 24-uursklok), kies je een regio onder _Setup > Region > Formats_, waar elke keuze een voorbeeld toont, of voer je `omarchy region formats <code>` uit (`omarchy region formats list` toont de codes). _Same as language_ gaat terug naar de notaties van de taal zelf. Net als bij het wisselen van taal geldt dit voor de apps die je daarna opent.

Omarchy is er in twee edities. De China-editie heeft Omarchy's China-mirrors en apps die op het vasteland van China werken in plaats van geblokkeerde apps, met hun sneltoetsen; de globale editie is al het andere. Het installatieprogramma kiest de China-editie op basis van een tijdzone op het vasteland van China. Om te wisselen kies je _China_ of _Global_ onder _Setup > Region > Edition_, of voer je `omarchy region set cn` of `omarchy region set global` uit. Het voegt meteen de apps en sneltoetsen van de editie toe en werkt het systeem bij vanaf de mirrors ervan; ontwikkelaarstools zoals npm, pip en Go volgen na je volgende herstart. Op ARM-machines blijven systeempakketten van de globale mirrors komen, omdat die van China tot nu toe alleen x86-pakketten bevatten.

### Hulp als je vastloopt

Als je vastloopt, vind je meestal wel iemand die wil helpen in het _#omarchy-help_-kanaal op [de community-Discord](https://omarchy.org/discord).
