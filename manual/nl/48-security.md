# Beveiliging

Omarchy neemt beveiliging extreem serieus. Dit moet een besturingssysteem zijn dat je kunt gebruiken om _Echt Werk_ te doen in de _Echte Wereld_. Waarbij het verliezen van een laptop niet tot een beveiligingsnoodgeval kan leiden. Dit is dus wat we doen:

1. *Volledige schijfversleuteling is altijd ingeschakeld*: Dit is de belangrijkste stap om je gegevens fysiek te beschermen. Als je computer verloren raakt of wordt gestolen, zijn de gegevens volledig versleuteld met standaard LUKS (Linux Unified Key Setup).
2. *Firewall is standaard ingeschakeld*: Al het inkomende verkeer wordt standaard geblokkeerd, met een paar uitzonderingen: poort 53317 voor [LocalSend](https://localsend.org/); DNS-query's naar de eigen resolver van de computer op het Docker-bridgeadres (172.17.0.1), geaccepteerd vanuit de privé-adresbereiken die Docker aan zijn containers geeft; en multicast DNS (poort 5353), waarmee printers en andere apparaten op je netwerk elkaar kunnen vinden en waarmee ook de naam van je computer daar wordt aangekondigd. Daarbovenop behoudt de firewall de standaardtoestemmingen van UFW voor ping, het verkrijgen van een adres van je router (DHCP) en UPnP-discovery. Zelfs ssh staat uit totdat je het inschakelt via _Instellen > Beveiliging > SSHD_, waarmee je SSH-sleutel wordt geautoriseerd, aanmeldingen met een wachtwoord worden uitgeschakeld en pas daarna poort 22 wordt geopend (met snelheidsbeperking tegen brute force). We sluiten zelfs de toegang tot Docker af met de [ufw-docker](https://github.com/chaifeng/ufw-docker)-configuratie om te voorkomen dat je containers per ongeluk aan de wereld worden blootgesteld.
3. *Arch heeft altijd de nieuwste updates*: Arch, de onderliggende distro waarop Omarchy is gebouwd, is een rolling distribution. Dit betekent dat elke beveiligingskwetsbaarheid die in een pakket wordt ontdekt en verholpen, snel beschikbaar is om te installeren met `omarchy-update`. Zo draai je altijd de nieuwste, veiligste versies van alles.
4. *Omarchy onderhoudt zijn eigen pakketten en mirror*: Omarchy vertrouwt standaard alleen op pakketten uit Arch's eigen core/extra/multilib-repository's (die van Arch Linux ARM op ARM-machines) en zijn eigen Omarchy Package Repository. Je kunt software rechtstreeks uit de AUR installeren, maar de basisinstallatie doet dat niet — alleen een paar optionele installaties, zoals de browsers van derden, halen iets uit de AUR.
5. *Cloudflare beschermt ons tegen DDoS*: De distributie-infrastructuur van Omarchy — de ISO's, de Omarchy-pakketten, de Arch-mirror — wordt beschermd achter het formidabele DDoS-schild van Cloudflare en gehost op hun CDN. Dit zorgt voor uitstekende beschikbaarheid.

## Je wachtwoorden wijzigen

Je hebt twee wachtwoorden op een versleutelde installatie: het wachtwoord waarmee je de schijf bij het opstarten ontgrendelt, en het wachtwoord waarmee je je aanmeldt en `sudo` gebruikt. Setup stelt ze hetzelfde in. _Bijwerken > Wachtwoord_ in het Omarchy-menu wijzigt beide tegelijk, zodat ze hetzelfde blijven: het vraagt om het huidige schijfwachtwoord, daarna om het nieuwe, wijzigt dat van de schijf en stelt vervolgens je aanmeldwachtwoord zo in dat het daarmee overeenkomt. Zonder schijfversleuteling wijzigt het alleen je aanmeldwachtwoord. Als een wijziging wordt onderbroken, voer _Bijwerken > Wachtwoord_ dan opnieuw uit: het vraagt om het wachtwoord waarmee de schijf nu wordt ontgrendeld, voltooit de wijziging en stelt je aanmeldwachtwoord daarop in. Om het wachtwoord van een andere versleutelde schijf te wijzigen, voer je `omarchy-drive-password` uit in een terminal.

## Een machine doorgeven die je al hebt gebruikt

Als je je machine aan iemand anders overdraagt, hoef je deze niet opnieuw te installeren. Voer _Verwijderen > Fabrieksreset_ uit in het Omarchy-menu, typ `reset` om te bevestigen, voer indien gevraagd je wachtwoord voor schijfversleuteling in en start opnieuw op. Dat wist elk gebruikersaccount en alles in `/home`, gooit alle pakketten en systeemwijzigingen weg die je sinds de installatie hebt aangebracht, en wist de identiteit van de machine — netwerkverbindingen, host keys en alles. Wat er terug opstart, is de setup-wizard van de eerste opstart, klaar voor de nieuwe eigenaar om hun eigen naam, wachtwoord en versleutelingswachtwoord in te voeren.

Het werkt door de baseline-snapshot te herstellen die het installatieprogramma maakt, dus het is alleen beschikbaar op machines die vanaf de Omarchy ISO zijn geïnstalleerd. En op een schijf die zonder versleuteling is geïnstalleerd, zoals oudere installatieprogramma's toestonden, is een reset verwijdering in plaats van veilig wissen, dus als de gegevens gevoelig waren, doe dan in plaats daarvan een verse installatie.

## Sudo zonder wachtwoord

Soms wil je dat `sudo` stopt met vragen, meestal wanneer een AI agent een lange reeks systeemwerk voor je doet. _Instellen > Beveiliging > Sudo zonder wachtwoord_ vraagt hoe lang je toegang wilt toestaan: **15 minuten**, **1 uur**, **1 dag** of **Permanent**. Er verschijnt een rood waarschuwingsicoon naast de andere indicatoren in de menubalk terwijl de toegang actief is. Klik erop of voer het commando opnieuw uit om de toegang uit te schakelen. Je kunt ook je eigen aantal minuten (van 1 tot 1440) doorgeven met `omarchy-sudo-passwordless 30`, of `omarchy-sudo-passwordless permanent` gebruiken.

Getimede toegang verloopt automatisch, ook direct na het hervatten uit een suspend die de deadline heeft overschreden. Het opnieuw opstarten van de computer beëindigt deze vroegtijdig. Permanente toegang overleeft herstarts en blijft ingeschakeld totdat je deze uitschakelt.

Het bijwerken of verwijderen van het instellingenpakket van Omarchy beëindigt elke tijdelijke toekenning voordat de ondersteuning voor het verloop ervan verandert. Als het commando een autorisatie- of opruimfout meldt, los deze dan op voordat je probeert een andere toekenning in te schakelen; een fout betekent niet dat toegang zonder wachtwoord inactief is.

Wees hier nuchter over: terwijl het aanstaat, kan alles wat als jouw gebruiker draait alles als root doen zonder dat erom wordt gevraagd. Dat is precies de bedoeling, en het is ook precies het risico.

## Aanmelden zonder wachtwoord

Sommige machines moeten opstarten zonder dat er iemand aanwezig is om het schijfwachtwoord te typen: een machine op afstand, een thuisserver, of een die je aan een agent hebt overhandigd. _Instellen > Beveiliging > Aanmelden zonder wachtwoord_ plaatst een sleutel die de schijf ontgrendelt in de boot image, zodat de machine direct naar je desktop opstart, voor de **Volgende opstart**, de **Volgende 3 opstarts** of **Altijd**. Wakker worden uit de slaapstand stopt ook met naar je wachtwoord vragen. Voer het opnieuw uit om het uit te schakelen, waarmee de sleutel van de schijf wordt verwijderd.

Terwijl het aanstaat, beschermt de versleuteling de machine niet langer tegen iemand die hem meeneemt: de sleutel reist met hem mee. Schakel het alleen in voor zolang je het nodig hebt.

## Ondertekeningssleutels

De openbare sleutel voor alle ISO-handtekeningen en het Omarchy repo package is `40DFB630FF42BCFFB047046CF0134EE680CAC571` ([verifieer op openpgp.org](https://keys.openpgp.org/search?q=pkgs%40omarchy.org)). Het `omarchy/omarchy-keyring`-pakket bevat deze ook en zal worden gebruikt om eventuele updates naadloos uit te rollen.

Je kunt de handtekening voor elke ISO-release vinden door `.sig` aan de URL toe te voegen, zoals `https://iso.omarchy.org/omarchy-x.x.x-x86.iso.sig` of `https://iso.omarchy.org/omarchy-x.x.x-aarch64.iso.sig`.
