# Aan de slag

Omarchy wordt geïnstalleerd met een ISO. Je kunt kiezen tussen een installatie op de volledige schijf, waarbij de hele schijf wordt overgenomen, of een installatie in de vrije ruimte, waarbij Omarchy in de niet-toegewezen ruimte op een schijf wordt geplaatst — zo dual-boot je naast Windows of een ander OS (zie [dual-boot-installatie](50-dual-boot-install.md) — let op: je moet eerst BitLocker in Windows uitschakelen). Hoe dan ook is de installatie standaard volledig versleuteld, en de optie voor de volledige schijf wist de geselecteerde schijf, dus zorg dat je een back-up maakt voordat je een bestaande schijf gebruikt!

Op een Apple Silicon Mac installeer je in plaats daarvan vanuit macOS, zonder ISO of USB-stick. Zie [Omarchy voor Apple Silicon](44-mac-support.md#omarchy-for-apple-silicon).

[Download eerst de Omarchy-ISO](https://omarchy.org/), zet hem op een USB-stick (gebruik [Rufus](https://rufus.ie/) op Windows, [balenaEtcher](https://etcher.balena.io/) op Mac, of [caligula](https://github.com/ifd3f/caligula) op Linux), en start op vanaf de stick.

_Je moet Secure Boot en/of TPM in het BIOS uitschakelen. Je moet deze uitschakelen om Omarchy te kunnen installeren. Het zijn beveiligingsschema's van Microsoft, bedoeld voor Windows en aan Microsoft gelieerde Linux-distributies._

Beantwoord vervolgens de configuratievragen en bevestig ze, zoals hier:

 ![install-config](images/install-config.webp)

Selecteer vervolgens een schijf voor je installatie, leun achterover en kijk hoe de installatieshow zich ontvouwt. Op de snelste moderne machines kan het in minder dan een minuut klaar zijn, maar zelfs op een oudere computer zou het niet meer dan 5 minuten moeten duren.

 ![install-done](images/install-done.webp)

Nu ben je klaar voor Omarchy!

### Gebruik een bedraad of 2.4ghz-toetsenbord!

Door de versleuteling van de volledige schijf kun je het wachtwoord bij het opstarten niet invoeren vanaf een Bluetooth-toetsenbord. Net zoals je geen Bluetooth-toetsenbord kunt gebruiken om het BIOS op een pc te openen. Je hebt een toetsenbord nodig dat ofwel een 2.4ghz-dongle gebruikt, ofwel een kabel (wat voor de latentie sowieso veel fijner is!). Persoonlijk ben ik dol op de [Lofree Flow84](https://www.lofree.co/products/lofree-flow-the-smoothest-mechanical-keyboard)!

### Installeren voor een andere eigenaar

Als je een machine instelt voor iemand anders — een familielid, een nieuwe medewerker, een koper — moet je de persoonlijke vragen niet namens hen beantwoorden. Druk op `Ctrl + C` in het allereerste scherm van het installatieprogramma (de toetsenbordselectie), en Omarchy biedt aan om de machine in plaats daarvan voor te bereiden voor een andere eigenaar. Het systeem installeert meteen, maar alle persoonlijke instellingen — toetsenbordindeling, gebruikersnaam, wachtwoord — worden uitgesteld tot de machine voor de eerste keer opstart. De schijf is nog steeds standaard versleuteld, en het wachtwoord dat de nieuwe eigenaar bij dat eerste opstarten kiest, wordt ook het versleutelingswachtwoord. (Een machine die je al hebt gebruikt, kan ook zonder herinstallatie worden overgedragen — zie [de computer resetten](48-security.md).)

### Onbeheerde installaties

De ISO kan ook volledig zelfstandig installeren — geen toetsenbord, geen wizard — wanneer de configuratie op een tweede schijf wordt aangeleverd. Dat is de manier om Omarchy te behandelen als een basisimage voor VM's en machineparken. Zie [onbeheerde installaties](51-unattended-installs.md).

### Versleuteling

Omarchy wordt altijd geïnstalleerd met versleuteling. Dat is de veilige, verantwoorde keuze voor elke computer die mogelijk verloren kan raken of gestolen kan worden. Je wilt niet dat iemand met toegang tot je hardware bij je gegevens kan!

Voor een machine die moet opstarten zonder dat er iemand is om het schijfwachtwoord in te typen, zoals een machine op afstand of een machine die je aan een agent hebt overhandigd, schakel je in plaats daarvan [Inloggen zonder wachtwoord](48-security.md#passwordless-login) in.

### Taal

Omarchy spreekt 50 talen — dezelfde set als omarchy.org — en Engels is de standaardtaal. Om over te schakelen open je het Omarchy-menu en ga je naar _Instellingen > Regio > Taal_, of voer je `omarchy language <code>` uit in een terminal (`omarchy language list` toont de codes). Het menu, de desktop en Omarchy's eigen meldingen veranderen onmiddellijk van taal, en elke applicatie die je daarna opent, volgt ook. Apps die al open waren, schakelen over zodra je ze opnieuw opstart.

Om de taal te behouden maar datums, tijden, getallen, geld, eenheden en papierformaten te schrijven zoals een andere regio dat doet (Engels met Europese datums en een 24-uursklok, bijvoorbeeld), kies je een regio onder _Instellingen > Regio > Indelingen_, waar elke keuze een voorbeeld toont, of voer je `omarchy region formats <code>` uit (`omarchy region formats list` toont de codes). _Zelfde als taal_ gaat terug naar de eigen indelingen van de taal. Net als bij het wisselen van taal bereikt het de apps die je daarna opent.

### Hulp als je vastloopt

Als je vastloopt, vind je meestal wel iemand die wil helpen in het _#omarchy-help_-kanaal op [de community-Discord](https://omarchy.org/discord).
