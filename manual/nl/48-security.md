# Beveiliging

Omarchy neemt beveiliging extreem serieus. Dit is bedoeld als een besturingssysteem waarmee je _Echt Werk_ kunt doen in de _Echte Wereld_. Waarbij het kwijtraken van een laptop niet tot een beveiligingsnoodgeval kan leiden. Dus dit is wat we doen:

1. *Volledige schijfversleuteling staat standaard aan*: Dit is de belangrijkste stap om je gegevens fysiek te beveiligen. Als je computer kwijt of gestolen is, zijn de gegevens volledig versleuteld met standaard LUKS (Linux Unified Key Setup). Met het installatieprogramma kun je dit uitschakelen voor wegwerpmachines (zie [Aan de slag](02-getting-started.md)); een installatie zonder versleuteling heeft niets van deze bescherming, en iedereen die de schijf in handen heeft, kan hem uitlezen.
2. *Firewall staat standaard aan*: Al het inkomende verkeer wordt standaard geblokkeerd, met een paar uitzonderingen: poort 53317 voor [LocalSend](https://localsend.org/); DNS-query's naar de eigen resolver van de computer op het Docker-bridgeadres (172.17.0.1), geaccepteerd vanaf de privéadresbereiken die Docker aan zijn containers geeft; en multicast DNS (poort 5353), waarmee printers en andere apparaten in je netwerk elkaar kunnen vinden en waarmee ook de naam van je computer daar wordt aangekondigd. Daarbovenop behoudt de firewall de standaardtoestemmingen van UFW voor ping, het verkrijgen van een adres van je router (DHCP) en UPnP-discovery. Zelfs ssh staat uit totdat je het inschakelt via _Instellen > Beveiliging > SSHD_; dat autoriseert je SSH-sleutel, schakelt inloggen met wachtwoord uit en opent pas daarna poort 22 (met snelheidsbeperking tegen brute force). We vergrendelen zelfs de Docker-toegang met de [ufw-docker](https://github.com/chaifeng/ufw-docker)-configuratie om te voorkomen dat je containers per ongeluk aan de wereld worden blootgesteld.
3. *Arch heeft altijd de nieuwste updates*: Arch, de onderliggende distro waarop Omarchy is gebouwd, is een rolling distribution. Dat betekent dat elke beveiligingskwetsbaarheid die in een pakket wordt ontdekt en verholpen, snel beschikbaar is om te installeren met `omarchy-update`. Zo draai je altijd de nieuwste, veiligste versies van alles.
4. *Omarchy onderhoudt zijn eigen pakketten en mirror*: Omarchy vertrouwt standaard alleen op pakketten uit Arch' eigen core/extra/multilib-repositories (die van Arch Linux ARM op ARM-machines, plus Asahi ALARM op Apple Silicon) en zijn eigen Omarchy Package Repository. Je kunt software rechtstreeks uit de AUR installeren, maar de basisinstallatie doet dat niet — slechts een paar optionele installaties, zoals de browsers van derden, halen iets uit de AUR.
5. *Cloudflare beschermt ons tegen DDoS*: De distributie-infrastructuur van Omarchy — de ISO's, de Omarchy-pakketten, de Arch-mirror — wordt beschermd achter het formidabele DDoS-schild van Cloudflare en gehost op hun CDN. Dat zorgt voor uitstekende beschikbaarheid.

## Je wachtwoorden wijzigen

Je hebt twee wachtwoorden bij een versleutelde installatie: het wachtwoord dat de schijf ontgrendelt bij het opstarten, en het wachtwoord waarmee je inlogt en `sudo` gebruikt. Bij de installatie worden ze hetzelfde gemaakt. _Bijwerken > Wachtwoord_ in het Omarchy-menu wijzigt ze allebei tegelijk, zodat ze hetzelfde blijven: het vraagt om het huidige schijfwachtwoord, dan om het nieuwe, wijzigt dat van de schijf en stelt vervolgens je inlogwachtwoord daarop in. Zonder schijfversleuteling wijzigt het alleen je inlogwachtwoord. Als een wijziging wordt onderbroken, voer dan opnieuw _Bijwerken > Wachtwoord_ uit: het vraagt om het wachtwoord dat de schijf nu ontgrendelt, voltooit de wijziging en stelt je inlogwachtwoord daarop in. Om het wachtwoord van een andere versleutelde schijf te wijzigen, voer je `omarchy-drive-password` uit in een terminal.

## Een machine doorgeven die je al hebt gebruikt

Als je je machine aan iemand anders overdraagt, hoef je hem niet opnieuw te installeren. Voer _Verwijderen > Fabrieksreset_ uit in het Omarchy-menu, typ `reset` om te bevestigen, voer indien gevraagd je wachtwoord voor schijfversleuteling in en start opnieuw op. Dat wist elk gebruikersaccount en alles in `/home`, gooit alle pakketten en systeemwijzigingen weg die je sinds de installatie hebt aangebracht en wist de identiteit van de machine — netwerkverbindingen, host keys en alles. Wat daarna opstart, is de installatiewizard van de eerste opstart, klaar voor de nieuwe eigenaar om zijn eigen naam, wachtwoord en versleutelingswachtwoord in te voeren.

Het werkt door de basissnapshot te herstellen die het installatieprogramma maakt, dus het is alleen beschikbaar op machines die vanaf de Omarchy ISO zijn geïnstalleerd. En op een schijf zonder versleuteling is een reset verwijdering in plaats van veilig wissen, dus als de gegevens gevoelig waren, doe dan in plaats daarvan een schone installatie.

## Sudo zonder wachtwoord

Soms wil je dat `sudo` stopt met vragen, meestal wanneer een AI-agent een lange reeks systeemwerk voor je doet. _Instellen > Beveiliging > Sudo zonder wachtwoord_ vraagt hoe lang je toegang wilt toestaan: **15 minuten**, **1 uur**, **1 dag** of **Permanent**. Er verschijnt een rood waarschuwingsicoon naast de andere indicatoren in de menubalk zolang de toegang actief is. Klik erop of voer de opdracht opnieuw uit om de toegang uit te schakelen. Je kunt ook je eigen aantal minuten (van 1 tot 1440) doorgeven met `omarchy-sudo-passwordless 30`, of `omarchy-sudo-passwordless permanent` gebruiken.

Toegang met een tijdslimiet verloopt automatisch, ook onmiddellijk na het hervatten uit een slaapstand die de deadline heeft overschreden. De computer opnieuw opstarten beëindigt de toegang eerder. Permanente toegang overleeft herstarts en blijft ingeschakeld totdat je hem uitschakelt.

Het bijwerken of verwijderen van het instellingenpakket van Omarchy beëindigt elke tijdelijke toestemming voordat de ondersteuning voor het verlopen ervan verandert. Als de opdracht een autorisatie- of opruimfout meldt, los die dan op voordat je probeert een andere toestemming in te schakelen; een fout betekent niet dat toegang zonder wachtwoord inactief is.

Wees hier nuchter over: zolang dit aanstaat, kan alles wat als jouw gebruiker draait alles als root doen zonder dat erom wordt gevraagd. Dat is precies de bedoeling, en ook precies het risico.

## Ondertekeningsleutels

De openbare sleutel voor alle ISO-handtekeningen en Omarchy repo-pakketten is `40DFB630FF42BCFFB047046CF0134EE680CAC571` ([verifieer op openpgp.org](https://keys.openpgp.org/search?q=pkgs%40omarchy.org)). Het pakket `omarchy/omarchy-keyring` bevat deze ook en zal worden gebruikt om eventuele updates naadloos uit te rollen.

Je kunt de handtekening voor elke ISO-release vinden door `.sig` aan de URL toe te voegen, zoals `https://iso.omarchy.org/omarchy-x.x.x-x86.iso.sig` of `https://iso.omarchy.org/omarchy-x.x.x-aarch64.iso.sig`.
