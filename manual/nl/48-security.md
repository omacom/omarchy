# Beveiliging

Omarchy neemt beveiliging extreem serieus. Dit is bedoeld als een besturingssysteem dat je kunt gebruiken om _Echt Werk_ te doen in de _Echte Wereld_. Waar het kwijtraken van een laptop niet tot een beveiligingsnoodgeval kan leiden. Dus dit is wat we doen:

1. *Versleuteling van de volledige schijf is altijd ingeschakeld*: Dit is de belangrijkste stap om je gegevens fysiek te beveiligen. Als je computer kwijtraakt of wordt gestolen, zijn de gegevens volledig versleuteld met de standaard LUKS (Linux Unified Key Setup).
2. *Firewall is standaard ingeschakeld*: Al het inkomende verkeer wordt standaard geblokkeerd, met een paar uitzonderingen: poort 53317 voor [LocalSend](https://localsend.org/); DNS-query's naar de eigen resolver van de computer op het Docker-bridgeadres (172.17.0.1), geaccepteerd vanaf de privé-adresbereiken die Docker aan zijn containers geeft; en multicast DNS (poort 5353), waarmee printers en andere apparaten op je netwerk elkaar kunnen vinden en waarmee ook de naam van je computer daar wordt aangekondigd. Daarbovenop behoudt de firewall de standaardtoestemmingen van UFW voor ping, het verkrijgen van een adres van je router (DHCP) en UPnP-detectie. Zelfs ssh staat uit totdat je het inschakelt via _Setup > Security > SSHD_, wat je SSH-sleutel autoriseert, inloggen met een wachtwoord uitschakelt en pas dan poort 22 opent (met snelheidsbeperking tegen brute force). We sluiten zelfs de toegang tot Docker af met de [ufw-docker](https://github.com/chaifeng/ufw-docker)-opzet om te voorkomen dat je containers per ongeluk aan de wereld worden blootgesteld.
3. *Arch heeft altijd de nieuwste updates*: Arch, de onderliggende distro waarop Omarchy is gebouwd, is een rolling distribution. Dat betekent dat elke beveiligingskwetsbaarheid die in een pakket wordt ontdekt en verholpen, snel beschikbaar is om te installeren met `omarchy-update`. Zo draai je altijd de nieuwste, veiligste versies van alles.
4. *Omarchy onderhoudt zijn eigen pakketten en mirror*: Omarchy vertrouwt standaard alleen op pakketten uit Arch's eigen core/extra/multilib-repositories (die van Arch Linux ARM op ARM-machines) en zijn eigen Omarchy Package Repository. Je kunt software rechtstreeks uit de AUR installeren, maar de basisinstallatie doet dat niet — slechts een paar optionele installaties, zoals de browsers van derden, halen iets uit de AUR.
5. *Cloudflare beschermt ons tegen DDoS*: De distributie-infrastructuur van Omarchy — de ISO's, de Omarchy-pakketten, de Arch-mirror — wordt beschermd achter het formidabele DDoS-schild van Cloudflare en gehost op hun CDN. Dat zorgt voor uitstekende beschikbaarheid.

## Je wachtwoorden wijzigen

Je hebt twee wachtwoorden op een versleutelde installatie: het wachtwoord waarmee je de schijf bij het opstarten ontgrendelt, en het wachtwoord waarmee je inlogt en `sudo` gebruikt. De setup maakt ze hetzelfde. _Update > Password_ in het Omarchy-menu wijzigt ze beide tegelijk, zodat ze hetzelfde blijven: het vraagt om het huidige schijfwachtwoord, daarna om het nieuwe, wijzigt dat van de schijf en stelt vervolgens je inlogwachtwoord in zodat het overeenkomt. Zonder schijfversleuteling wijzigt het alleen je inlogwachtwoord. Als een wijziging wordt onderbroken, voer _Update > Password_ dan opnieuw uit: het vraagt om het wachtwoord waarmee de schijf nu wordt ontgrendeld, voltooit de wijziging en stelt je inlogwachtwoord daarop in. Om het wachtwoord van een andere versleutelde schijf te wijzigen, voer je `omarchy-drive-password` uit in een terminal.

## Een machine doorgeven die je al hebt gebruikt

Als je je machine aan iemand anders overdraagt, hoef je haar niet opnieuw te installeren. Voer _Remove > Factory Reset_ uit in het Omarchy-menu, typ `reset` om te bevestigen, voer indien gevraagd je wachtwoord voor schijfversleuteling in en start opnieuw op. Dat wist elk gebruikersaccount en alles in `/home`, gooit alle pakketten en systeemwijzigingen weg die je sinds de installatie hebt aangebracht, en wist de identiteit van de machine — netwerkverbindingen, hostsleutels, alles. Wat terug opstart is de setupwizard van de eerste keer opstarten, klaar voor de nieuwe eigenaar om zijn eigen naam en een wachtwoord in te voeren, waarmee ook de schijf wordt ontgrendeld als die versleuteld is.

Het werkt door de basissnapshot te herstellen die het installatieprogramma maakt, dus het is alleen beschikbaar op machines die vanaf de Omarchy-ISO zijn geïnstalleerd. En op een schijf die zonder versleuteling is geïnstalleerd, zoals oudere installatieprogramma's toestonden, is een reset een verwijdering in plaats van een veilige wissing, dus als de gegevens gevoelig waren, doe dan in plaats daarvan een verse installatie. Als je Secure Boot hebt ingeschakeld, [schakel het dan uit](#turn-off-secure-boot) vóór de reset. Een machine die voor Secure Boot naar systemd-boot is verplaatst, gaat terug naar zijn oorspronkelijke bootloader, dus de volgende eigenaar stelt Secure Boot vanaf het begin in.

## sudo zonder wachtwoord

Soms wil je dat `sudo` stopt met vragen, meestal wanneer een AI-agent een lang stuk systeemwerk voor je doet. _Setup > Security > Passwordless Sudo_ vraagt hoe lang je toegang wilt toestaan: **15 minutes**, **1 Hour**, **1 Day**, of **Permanently**. Er verschijnt een rood waarschuwingspictogram naast de andere indicatoren in de menubalk zolang de toegang actief is. Klik erop of voer de opdracht opnieuw uit om de toegang uit te schakelen. Je kunt ook je eigen aantal minuten (van 1 tot 1440) doorgeven met `omarchy-sudo-passwordless 30`, of `omarchy-sudo-passwordless permanent` gebruiken.

Getimede toegang verloopt automatisch, ook onmiddellijk na het hervatten uit een suspend die de deadline heeft overschreden. Het herstarten van de computer beëindigt het vroegtijdig. Permanente toegang overleeft herstarts en blijft ingeschakeld totdat je hem uitschakelt.

Het bijwerken of verwijderen van Omarchy's instellingenpakket beëindigt elke tijdelijke toekenning voordat de ondersteuning voor het verlopen ervan verandert. Als de opdracht een autorisatie- of opruimfout meldt, los die dan op voordat je probeert een andere toekenning in te schakelen; een fout betekent niet dat toegang zonder wachtwoord inactief is.

Wees hier nuchter over: zolang het aan staat, kan alles wat als jouw gebruiker draait, alles als root doen zonder dat erom wordt gevraagd. Dat is precies de bedoeling, en het is ook precies het risico.

## Inloggen zonder wachtwoord

Sommige machines moeten opstarten zonder dat er iemand is om het schijfwachtwoord te typen: een machine op afstand, een thuisserver, of een die je aan een agent hebt overhandigd. _Setup > Security > Passwordless Login_ plaatst een sleutel die de schijf ontgrendelt in de boot image, zodat de machine rechtstreeks naar je desktop opstart, voor de **Next boot**, de **Next 3 boots**, of **Always**. Ook het ontwaken uit slaap stopt met om je wachtwoord vragen. Voer het opnieuw uit om het uit te schakelen, wat de sleutel van de schijf verwijdert.

Zolang het aan staat, beschermt de versleuteling de machine niet langer tegen iemand die hem meeneemt: de sleutel reist met hem mee. Schakel het alleen in zolang je het nodig hebt.

## Secure Boot

Secure Boot zorgt ervoor dat je computer controleert of de bootloader en kernel zijn ondertekend voordat hij ze start. Sommige games hebben het nodig, zoals [Fortnite](26-gaming.md#fortnite). Het werkt op de meeste Intel- en AMD-pc's. Het is niet beschikbaar op ARM-machines (RTX Spark-laptops, de DGX Spark, Snapdragon-laptops, de Raspberry Pi), Macs, de Steam Deck, of de HP ZBook Ultra G3a 16. De ZBook heeft een slaap-workaround nodig die botst met Secure Boot.

### Voordat je begint

- Als je ook Windows met BitLocker gebruikt, [schort BitLocker dan op](#windows-and-bitlocker) voordat je iets in je UEFI-instellingen wijzigt.
- Voer `omarchy update` uit en start opnieuw op als het je daarom vraagt.
- Schakel in je UEFI-instellingen **TPM 2.0** (vaak Intel PTT of AMD fTPM genoemd) en **IOMMU** (Intel VT-d of AMD-Vi) in.
- Je UEFI-instellingen moeten je in staat stellen de Secure Boot-sleutels te wissen. Sommige laptops, zoals veel Razer Blades, kunnen dat niet en kunnen Secure Boot nog niet gebruiken.
- De eenvoudigste manier is _Setup > Security > Secure Boot_ in het Omarchy-menu (`Super + Space`), dat je door alles hieronder loodst en na elke herstart opnieuw opent. Als dat menu-item er niet is, is Secure Boot op deze installatie niet beschikbaar.
- Voer eerst `omarchy-boot-backend` uit. Als het `limine` zegt, moet je het menu gebruiken, omdat het je computer eerst verplaatst naar systemd-boot, de bootloader die Secure Boot nodig heeft. Dat kost twee herstarts en kan niet ongedaan worden gemaakt. De verplaatsing verwijdert je oudere snapshots, en Windows kan uit het boot menu verdwijnen, dus zorg ervoor dat het eigen boot menu van je computer Windows kan starten voordat je begint.
- Hibernation werkt niet zolang Secure Boot aan staat, en sommige oudere snapshots kunnen niet worden hersteld.

### Secure Boot inschakelen

1. Controleer of je computer er klaar voor is.

   ```bash
   sudo omarchy boot secure --check
   ```

   Als het niets afdrukt, ben je er klaar voor. Als het een probleem meldt, los het dan op (zie [Problemen oplossen](#troubleshooting)) en voer de controle opnieuw uit.

2. Als je Omarchy Secure Boot al hebt ingesteld en zijn sleutels hebt bewaard, of je je sleutels beheert met `sbctl`, sla dan over naar stap 3. Als je op andere aangepaste Secure Boot-sleutels vertrouwt, stop dan hier en overleg met degene die die sleutels beheert. Het wissen ervan kan voorkomen dat een ander besturingssysteem opstart. Start anders opnieuw op naar je UEFI-instellingen met `systemctl reboot --firmware-setup`, wis alle Secure Boot-sleutels zoals in de tabel hieronder wordt getoond, sla daarna op en sluit af.

3. Terug in Omarchy, schakel Secure Boot in en start opnieuw op:

   ```bash
   sudo omarchy boot secure enable
   ```

4. De meeste computers schakelen Secure Boot hierna vanzelf in. Als die van jou dat niet doet, schakel het dan in in je UEFI-instellingen. Stel op ASUS-borden ook **OS Type** in op **Windows UEFI Mode**.

5. Controleer of het werkt. Elke regel moet `PASS` zeggen:

   ```bash
   sudo omarchy boot secure status
   ```

6. Als je BitLocker hebt opgeschort, start dan op in Windows en [schakel het weer in](#windows-and-bitlocker).

### Secure Boot-sleutels wissen

Kies de optie die **alle** sleutels wist. Kies niet **Restore Factory Keys**, **Reset All Keys**, of **Reset BIOS Defaults**. Menunamen verschillen per model, dus raadpleeg de handleiding van je computer als je het niet kunt vinden.

| Merk | Waar je het kunt vinden |
|---|---|
| **Dell / Alienware** | _Boot Configuration > Secure Boot > Expert Key Management_: schakel **Custom Mode** in, daarna **Delete All Keys**. Laat Custom Mode aan staan. Als het scherm daarna zwart blijft bij het opstarten op een desktop met een grafische kaart, sluit de monitor dan in plaats daarvan aan op het moederbord. |
| **Lenovo / ThinkPad** | _Security > Secure Boot_: **Clear All Secure Boot Keys**. Op sommige modellen wist **Reset to Setup Mode** ze niet allemaal. |
| **ASUS** | _Boot > Secure Boot_: stel **Secure Boot Mode** in op **Custom**, daarna _Key Management > Clear Secure Boot Keys_. |
| **MSI** | _Settings > Security > Secure Boot_: stel **Secure Boot Mode** in op **Custom**, schakel **Provision Factory Default Keys** uit, daarna _Key Management > Delete All Secure Boot Variables_. |
| **Gigabyte / AORUS** | _Boot > Secure Boot_: stel **Secure Boot Mode** in op **Custom**, daarna _Key Management > Reset to Setup Mode_. Antwoord nee als het aanbiedt om te **Reset without saving**. |
| **ASRock** | _Security > Secure Boot_: stel **Secure Boot Mode** in op **Custom**, daarna _Key Management > Clear Secure Boot Keys_. |
| **HP / OMEN** | _Security > Secure Boot Configuration_: **Clear All Secure Boot Keys**, bevestig daarna wanneer je opnieuw opstart. |
| **Framework** | _Security > Secure Boot > Erase all Secure Boot Settings_. Laat **Enforce Secure Boot** aan staan. |

### Windows en BitLocker

Als je ook Windows met BitLocker gebruikt, bewaar je herstelsleutel van 48 cijfers dan ergens anders dan op deze computer. Open voordat je UEFI-instellingen wijzigt een terminal als administrator in Windows en voer uit:

```powershell
manage-bde -protectors -disable C: -RebootCount 0
```

Wanneer je er klaar voor bent om BitLocker weer in te schakelen, start Windows dan vanuit het eigen boot menu van je computer en voer dit uit in een administratorterminal.

```powershell
manage-bde -protectors -enable C:
```

### Secure Boot uitschakelen

1. Als je Windows met BitLocker gebruikt, [schort het dan eerst op](#windows-and-bitlocker).
2. Start opnieuw op naar je UEFI-instellingen met `systemctl reboot --firmware-setup` en stel **Secure Boot** in op **Disabled**.
3. Terug in Omarchy, voer uit:

   ```bash
   sudo omarchy boot secure disable
   ```

4. Als je BitLocker hebt opgeschort, start dan op in Windows en [schakel het weer in](#windows-and-bitlocker).

### Problemen oplossen

| Probleem | Oplossing |
|---|---|
| De controle vermeldt DKMS-modules | Secure Boot kan geen drivers laden die je computer zelf heeft gebouwd. Verwijder het `-dkms`-pakket dat het noemt en de overgebleven map ervan in `/var/lib/dkms`, of vervang het door Omarchy's ondertekende versie, zoals `linux-omarchy-nvidia-open` voor `nvidia-open-dkms`. Voer voor Xbox-controllers `omarchy install gaming xbox-controllers` uit. Ondertekende drivers vereisen dat `linux-omarchy` je enige kernel is, en dat die niet wordt tegengehouden van updates. |
| TPM 2.0 ontbreekt | Schakel **TPM 2.0** (Intel PTT of AMD fTPM) in in je UEFI-instellingen. Als er een PCR-bankinstelling is, kies dan **SHA-256**. |
| IOMMU is niet beschikbaar | Schakel **Intel VT-d** of **AMD-Vi** in in je UEFI-instellingen. |
| `iommu.passthrough=0 missing or overridden` | Voer `sudo omarchy-boot-rebuild` uit en start opnieuw op. |
| Een `immutable`-sleutelfout tijdens enrollment | Je firmware heeft mogelijk slechts één sleutel gewist. Als je instelt met nieuwe sleutels, gebruik dan de optie die **alle** Secure Boot-sleutels wist. |
| `SecureBoot=0` na opnieuw opstarten | Schakel **Secure Boot** in in je UEFI-instellingen. Stel op ASUS-borden ook **OS Type** in op **Windows UEFI Mode**. |
| Een `extra signature`-fout | Een ander hulpmiddel, zoals `sbctl sign`, heeft Omarchy's bootbestanden opnieuw ondertekend. Voer `sudo omarchy boot secure status` uit en gebruik `sudo sbctl remove-file <path>` voor elk pad dat op de `sbctl tracking`-regel wordt vermeld. Als de fout de kernel noemt, herinstalleer die dan met `sudo pacman -S linux-omarchy`. Als hij de loader noemt, voer dan `sudo pacman -S systemd-boot-omarchy-signed` uit. Voer daarna `sudo omarchy-boot-rebuild` uit. Gebruik geen `sbctl sign` op Omarchy's bestanden. |
| Fabrieksreset of herstellen van een snapshot weigert uit te voeren | [Schakel Secure Boot eerst uit](#turn-off-secure-boot). |

## Ondertekeningssleutels

De publieke sleutel voor alle ISO-handtekeningen en het Omarchy-repo-pakket is `40DFB630FF42BCFFB047046CF0134EE680CAC571` ([verifieer op openpgp.org](https://keys.openpgp.org/search?q=pkgs%40omarchy.org)). Het `omarchy/omarchy-keyring`-pakket bevat deze ook en zal worden gebruikt om eventuele updates naadloos uit te rollen.

Je kunt de handtekening voor elke ISO-release vinden door `.sig` aan de URL toe te voegen, zoals `https://iso.omarchy.org/omarchy-x.x.x-x86.iso.sig`, `https://iso.omarchy.org/omarchy-x.x.x-aarch64.iso.sig`, of `https://iso.omarchy.org/omarchy-x.x.x-snapdragon.iso.sig`. De ISO's van de China-editie beginnen in plaats daarvan met `omarchy-cn`, zoals `https://iso.omarchy.cn/omarchy-cn-x.x.x-x86.iso.sig`.
