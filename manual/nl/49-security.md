# Beveiliging

Omarchy neemt beveiliging uiterst serieus. Dit is bedoeld als een besturingssysteem dat je kunt gebruiken om _Echt Werk_ in de _Echte Wereld_ te doen, waarbij het verliezen van een laptop niet tot een beveiligingsnoodgeval kan leiden. Direct uit de doos, zonder dat je iets hoeft in te stellen:

- **De huidige Omarchy ISO versleutelt je systeem en bestanden.** Het gebruikt LUKS, de standaard Linux-schijfversleuteling. Je schijfwachtwoord beschermt je bestanden als je computer verloren raakt of wordt gestolen. Oudere installaties zijn mogelijk zonder versleuteling opgezet.
- **De firewall staat aan.** Al het inkomende verkeer wordt geblokkeerd, behalve het beetje dat een thuisnetwerk nodig heeft. Zie [de firewall](#the-firewall).
- **Beveiligingsfixes arriveren snel.** Arch, de distributie waarop Omarchy is gebouwd, is een rolling distribution, dus een fix voor elke kwetsbaarheid is beschikbaar zodra deze is verpakt. Voer `omarchy update` uit en je hebt hem.
- **Je software komt van een korte lijst met bronnen.** Zie [waar je software vandaan komt](#where-your-software-comes-from).

De rest van dit hoofdstuk gaat over wat je kunt veranderen: je wachtwoorden, wanneer de machine erom vraagt, hoe je een machine doorgeeft, en Secure Boot. Zie voor vingerafdruk- en FIDO2-login [hardware-authenticatie](38-hardware-authentication.md).

## Je wachtwoorden wijzigen

Een versleutelde installatie heeft twee wachtwoorden: één ontgrendelt de schijf bij het opstarten, het andere is voor inloggen en `sudo`. Setup maakt ze hetzelfde, en _Update > Password_ in het Omarchy-menu (`Super + Space`) wijzigt beide samen, zodat ze hetzelfde blijven. Het vraagt om het huidige schijfwachtwoord, dan het nieuwe, wijzigt dat van de schijf, en stelt vervolgens je inlogwachtwoord in zodat het overeenkomt.

- Op een machine zonder schijfversleuteling wijzigt het alleen je inlogwachtwoord.
- Als een wijziging wordt onderbroken, voer _Update > Password_ opnieuw uit. Het vraagt om het wachtwoord dat de schijf nu ontgrendelt, voltooit de wijziging en stelt je inlogwachtwoord daarop in.
- Om het wachtwoord van een andere versleutelde schijf te wijzigen, voer je `omarchy drive password` uit in een terminal.

## Wachtwoordloos sudo

Soms wil je dat `sudo` stopt met vragen, meestal wanneer een AI-agent een lang stuk systeemwerk voor je doet. _Setup > Security > Passwordless Sudo_ vraagt hoe lang toegang wordt toegestaan: **15 minutes**, **1 Hour**, **1 Day**, of **Permanently**. Een rood waarschuwingsicoon verschijnt naast de andere indicatoren in de bovenbalk zolang toegang actief is. Klik erop of voer de opdracht opnieuw uit om toegang uit te schakelen. Je kunt ook je eigen aantal minuten (van 1 tot 1440) doorgeven met `omarchy sudo passwordless 30`, of `omarchy sudo passwordless permanent` gebruiken.

Toegang met een tijdslimiet verloopt automatisch, ook direct na het hervatten uit een suspend die de deadline heeft overschreden. De computer opnieuw opstarten beëindigt het vroegtijdig. Permanente toegang overleeft herstarts en blijft ingeschakeld totdat je het uitschakelt.

Een Omarchy-update kan toegang met een tijdslimiet vroegtijdig beëindigen. En als de opdracht een autorisatie- of opruimfout meldt, los die dan op voordat je het opnieuw probeert: een fout betekent niet dat wachtwoordloze toegang uit staat.

Wees hier nuchter over: zolang het aan staat, kan alles wat als jouw gebruiker draait alles als root doen zonder te worden gevraagd. Dat is precies de bedoeling, en het is ook precies het risico.

## Wachtwoordloos inloggen

Sommige machines moeten opstarten zonder dat er iemand is om het schijfwachtwoord in te typen: een machine op afstand, een thuisserver, of een die je aan een agent hebt overhandigd. _Setup > Security > Passwordless Login_ plaatst een sleutel die de schijf ontgrendelt in de opstartimage, zodat de machine direct naar je desktop opstart, voor de **Next boot**, de **Next 3 boots**, of **Always**. Wakker worden uit slaap stopt ook met naar je wachtwoord vragen. Voer het opnieuw uit om het uit te schakelen, wat de sleutel van de schijf verwijdert.

Zolang het aan staat, beschermt de versleuteling de machine niet langer tegen iemand die hem meeneemt: de sleutel reist ermee mee. Zet het alleen aan zolang je het nodig hebt. (Zie voor installaties zonder toezicht van zulke machines [installaties zonder toezicht](06-unattended-installs.md).)

## SSH-agent

Als je SSH-sleutel een passphrase heeft, wordt je er elke keer om gevraagd wanneer je `ssh` of `git push` gebruikt. Een SSH-agent houdt de ontgrendelde sleutel voor je vast, zodat je de passphrase één keer typt. Omarchy draait er standaard geen, maar het is in één stap aan te zetten:

1. Kies _Setup > Security > SSH Agent_ in het Omarchy-menu.
2. Log uit en weer in, zodat elke app ervan weet.

De eerste keer dat je een sleutel met een passphrase gebruikt, vraagt een dialoogvenster erom, met de optie om deze te onthouden in je keyring zodat je niet opnieuw wordt gevraagd.

Om het uit te schakelen, kies _Remove > Services > SSH Agent_, en log uit en weer in.

Als je 1Password gebruikt voor je SSH-sleutels, heb je dit niet nodig. 1Password heeft zijn eigen agent.

## De firewall

De firewall staat standaard aan en blokkeert al het inkomende verkeer, met een paar uitzonderingen:

| Toegestaan inkomend | Waarom |
| --- | --- |
| Poort 53317 | [LocalSend](https://localsend.org/) bestandsdeling |
| Multicast DNS (poort 5353) | Laat printers en andere apparaten op je netwerk elkaar vinden. Het kondigt daar ook de naam van je computer aan. |
| Ping, DHCP, en UPnP-discovery | De standaardtoestemmingen van UFW, inclusief het krijgen van een adres van je router |
| DNS-query's van Docker-containers | Alleen geaccepteerd op het Docker bridge-adres (172.17.0.1), de eigen resolver van de computer, vanuit de private adresbereiken die Docker aan zijn containers geeft |

Nog twee dingen zijn afgesloten waarvan je misschien verwacht dat ze open staan:

- **SSH staat uit** totdat je het aanzet via _Setup > Security > SSHD_, wat je SSH-sleutel autoriseert, wachtwoordlogins uitschakelt, en pas dan poort 22 opent (met snelheidsbeperking tegen brute force).
- **Docker kan niet per ongeluk poorten naar de wereld openen.** Omarchy gebruikt de [ufw-docker](https://github.com/chaifeng/ufw-docker) setup om te voorkomen dat je containers worden blootgesteld.

## Waar je software vandaan komt

Standaard vertrouwt Omarchy alleen op pakketten uit Arch's eigen core/extra/multilib repositories (die van Arch Linux ARM op ARM-machines) en zijn eigen Omarchy Package Repository. Je kunt software uit de AUR installeren, maar de basisinstallatie doet dat niet. Slechts een paar optionele installaties, zoals de browsers van derden, halen uit de AUR.

Omarchy's distributie-infrastructuur (de ISO's, de Omarchy-pakketten, de Arch-mirror) wordt gehost op Cloudflare's CDN, achter zijn DDoS-bescherming, wat het beschikbaar houdt. Alles is ondertekend, zie [ondertekeningssleutels](#signing-keys).

## Een machine doorgeven die je al hebt gebruikt

Als je je machine aan iemand anders overhandigt, hoef je deze niet opnieuw te installeren. Voer _Remove > Factory Reset_ uit in het Omarchy-menu, typ `reset` om te bevestigen, voer je schijfversleutelingswachtwoord in als daarom wordt gevraagd, en herstart.

Dat wist elk gebruikersaccount en alles in `/home`, gooit alle pakketten en systeemwijzigingen weg die je sinds de installatie hebt gemaakt, en wist de identiteit van de machine: netwerkverbindingen, host keys, en alles. Wat terug opstart is de setup-wizard van de eerste keer opstarten, klaar voor zijn nieuwe eigenaar om hun eigen naam en een wachtwoord in te voeren, wat ook de schijf ontgrendelt als deze versleuteld is.

Drie dingen om eerst te weten:

- Het werkt door de baseline [snapshot](48-system-snapshots.md) te herstellen die het installatieprogramma maakt, dus het is alleen beschikbaar op machines die vanaf de Omarchy ISO zijn geïnstalleerd.
- Een factory reset is geen veilige verwijdering. Op een onversleutelde schijf verwijdert het je bestanden, en op een versleutelde schijf wijzigt het het wachtwoord zonder opnieuw te versleutelen wat er was. Als de gegevens gevoelig waren, gebruik dan de secure erase-procedure van de schijffabrikant voordat je opnieuw installeert en de machine overhandigt.
- Als je Secure Boot hebt aangezet, [zet het uit](#turn-off-secure-boot) vóór de reset. Een machine die voor Secure Boot naar systemd-boot is verplaatst, gaat terug naar zijn oorspronkelijke bootloader, zodat zijn volgende eigenaar Secure Boot vanaf het begin instelt.

## Ondertekeningssleutels

Elke Omarchy ISO en elk pakket is ondertekend, zodat je kunt controleren dat wat je hebt gedownload is wat Omarchy heeft gepubliceerd. De publieke sleutel voor alle ISO-handtekeningen en Omarchy repo-pakketten is `40DFB630FF42BCFFB047046CF0134EE680CAC571` ([verifieer op openpgp.org](https://keys.openpgp.org/search?q=pkgs%40omarchy.org)). Het `omarchy/omarchy-keyring` pakket bevat het ook, en is hoe een toekomstige sleutelwijziging je machine bereikt.

Je kunt de handtekening voor elke ISO-release vinden door `.sig` aan zijn URL toe te voegen, zoals `https://iso.omarchy.org/omarchy-x.x.x-x86.iso.sig`, `https://iso.omarchy.org/omarchy-x.x.x-aarch64.iso.sig`, of `https://iso.omarchy.org/omarchy-x.x.x-snapdragon.iso.sig`. De ISO's van de China-editie beginnen in plaats daarvan met `omarchy-cn`, zoals `https://iso.omarchy.cn/omarchy-cn-x.x.x-x86.iso.sig`.

## Secure Boot

Secure Boot laat je computer controleren dat de bootloader (het kleine programma dat Omarchy start) en de kernel zijn ondertekend voordat het ze start, zodat niets waarmee is geknoeid bij het opstarten kan laden. Je hebt het niet nodig voor alledaags gebruik, maar sommige games wel, zoals [Fortnite](23-gaming.md#fortnite).

Het werkt op de meeste Intel- en AMD-pc's. Het is niet beschikbaar op ARM-machines (RTX Spark-laptops, de DGX Spark, Snapdragon-laptops, de Raspberry Pi), Macs, de Steam Deck, of de HP ZBook Ultra G3a 16. De ZBook heeft een slaap-workaround nodig die botst met Secure Boot.

De makkelijkste manier om het in te stellen is _Setup > Security > Secure Boot_ in het Omarchy-menu (`Super + Space`), wat je door alles hieronder loodst en na elke herstart opnieuw opent. Als dat menu-item er niet is, is Secure Boot niet beschikbaar op deze installatie. De stappen hieronder zijn hetzelfde, met de hand gedaan.

Verschillende stappen gebeuren in je UEFI-instellingen, het firmware-setupscherm dat vroeger de BIOS heette. `systemctl reboot --firmware-setup` herstart er direct in.

### Voordat je begint

Weet wat je opgeeft:

- Hibernation werkt niet zolang Secure Boot aan staat.
- Sommige oudere snapshots kunnen niet worden hersteld.

Controleer dan elk van deze:

- **Windows met BitLocker?** [Schort BitLocker op](#windows-and-bitlocker) voordat je iets in je UEFI-instellingen wijzigt.
- **Up-to-date?** Voer `omarchy update` uit en herstart als het je daarom vraagt.
- **TPM 2.0 en IOMMU aan?** Zet in je UEFI-instellingen **TPM 2.0** aan, de beveiligingschip in je computer (vaak Intel PTT of AMD fTPM genoemd), en **IOMMU**, wat afschermt wat apparaten in het geheugen kunnen bereiken (Intel VT-d of AMD-Vi).
- **Kun je de Secure Boot-sleutels wissen?** Je UEFI-instellingen moeten je dat laten doen. Sommige laptops, zoals veel Razer Blades, kunnen dat niet, en kunnen Secure Boot nog niet gebruiken.
- **Welke bootloader?** Voer `omarchy boot backend` uit. Als het `limine` zegt, moet je het menu gebruiken in plaats van de stappen hieronder, omdat het je computer eerst naar systemd-boot verplaatst, de bootloader die Secure Boot nodig heeft. Dat kost twee herstarts en kan niet ongedaan worden gemaakt. De verplaatsing verwijdert je oudere snapshots, en Windows kan uit het opstartmenu verdwijnen, dus zorg ervoor dat het eigen opstartmenu van je computer Windows kan starten voordat je begint.

### Secure Boot aanzetten

1. Controleer of je computer klaar is.

   ```bash
   sudo omarchy boot secure --check
   ```

   Als het niets print, ben je klaar. Als het een probleem meldt, los het op (zie [Probleemoplossing](#troubleshooting)) en voer de controle opnieuw uit.

2. Als je Omarchy Secure Boot al hebt ingesteld en zijn sleutels hebt bewaard, of je beheert je sleutels met `sbctl`, sla over naar stap 3. Als je vertrouwt op andere aangepaste Secure Boot-sleutels, stop hier en overleg met degene die die sleutels beheert. Ze wissen kan een ander besturingssysteem ervan weerhouden op te starten. Herstart anders in je UEFI-instellingen met `systemctl reboot --firmware-setup`, wis alle Secure Boot-sleutels zoals in de tabel hieronder weergegeven, sla dan op en sluit af.

3. Terug in Omarchy, zet Secure Boot aan en herstart:

   ```bash
   sudo omarchy boot secure enable
   ```

4. De meeste computers schakelen Secure Boot hierna vanzelf in. Als de jouwe dat niet doet, zet het aan in je UEFI-instellingen. Zet op ASUS-moederborden ook **OS Type** op **Windows UEFI Mode**.

5. Controleer dat het werkt. Elke regel moet `PASS` zeggen:

   ```bash
   sudo omarchy boot secure status
   ```

6. Als je BitLocker hebt opgeschort, start op in Windows en [zet het weer aan](#windows-and-bitlocker).

### Secure Boot-sleutels wissen

Kies de optie die **alle** sleutels wist. Kies niet **Restore Factory Keys**, **Reset All Keys**, of **Reset BIOS Defaults**. Menunamen variëren tussen modellen, dus raadpleeg de handleiding van je computer als je het niet kunt vinden.

| Merk | Waar je het vindt |
|---|---|
| **Dell / Alienware** | _Boot Configuration > Secure Boot > Expert Key Management_: schakel **Custom Mode** in, dan **Delete All Keys**. Laat Custom Mode aan. Als het scherm daarna bij het opstarten zwart blijft op een desktop met een grafische kaart, sluit de monitor dan in plaats daarvan aan op het moederbord. |
| **Lenovo / ThinkPad** | _Security > Secure Boot_: **Clear All Secure Boot Keys**. Op sommige modellen wist **Reset to Setup Mode** ze niet allemaal. |
| **ASUS** | _Boot > Secure Boot_: zet **Secure Boot Mode** op **Custom**, dan _Key Management > Clear Secure Boot Keys_. |
| **MSI** | _Settings > Security > Secure Boot_: zet **Secure Boot Mode** op **Custom**, schakel **Provision Factory Default Keys** uit, dan _Key Management > Delete All Secure Boot Variables_. |
| **Gigabyte / AORUS** | _Boot > Secure Boot_: zet **Secure Boot Mode** op **Custom**, dan _Key Management > Reset to Setup Mode_. Antwoord nee als het een **Reset without saving** aanbiedt. |
| **ASRock** | _Security > Secure Boot_: zet **Secure Boot Mode** op **Custom**, dan _Key Management > Clear Secure Boot Keys_. |
| **HP / OMEN** | _Security > Secure Boot Configuration_: **Clear All Secure Boot Keys**, bevestig dan wanneer je herstart. |
| **Framework** | _Security > Secure Boot > Erase all Secure Boot Settings_. Laat **Enforce Secure Boot** aan. |

### Windows en BitLocker

BitLocker is Windows' schijfversleuteling, en het kan om zijn herstelsleutel vragen wanneer de opstartconfiguratie verandert. Dus als je ook Windows met BitLocker gebruikt, schort het op terwijl je Secure Boot instelt. (Opschorten is hier genoeg. Omarchy naast Windows installeren is anders: daarvoor moet BitLocker [volledig worden uitgeschakeld](04-dual-boot-install.md#bitlocker).)

Bewaar eerst je 48-cijferige herstelsleutel ergens anders dan op deze computer. Open dan, voordat je UEFI-instellingen wijzigt, een terminal als administrator in Windows en voer uit:

```powershell
manage-bde -protectors -disable C: -RebootCount 0
```

Wanneer je klaar bent om BitLocker weer aan te zetten, start Windows vanuit het eigen opstartmenu van je computer en voer dit uit in een administratorterminal.

```powershell
manage-bde -protectors -enable C:
```

### Secure Boot uitzetten

1. Als je Windows met BitLocker gebruikt, [schort het eerst op](#windows-and-bitlocker).
2. Herstart in je UEFI-instellingen met `systemctl reboot --firmware-setup` en zet **Secure Boot** op **Disabled**.
3. Terug in Omarchy, voer uit:

   ```bash
   sudo omarchy boot secure disable
   ```

4. Als je BitLocker hebt opgeschort, start op in Windows en [zet het weer aan](#windows-and-bitlocker).

### Probleemoplossing

| Probleem | Oplossing |
|---|---|
| De controle noemt DKMS-modules | DKMS-modules zijn drivers die je computer zelf heeft gebouwd, en Secure Boot kan die niet laden. Verwijder het `-dkms`-pakket dat het noemt en de overgebleven map ervan in `/var/lib/dkms`, of vervang het door Omarchy's ondertekende versie, zoals `linux-omarchy-nvidia-open` voor `nvidia-open-dkms`. Voer voor Xbox-controllers `omarchy install gaming xbox-controllers` uit. Ondertekende drivers vereisen dat `linux-omarchy` je enige kernel is, en niet wordt tegengehouden van updates. |
| TPM 2.0 ontbreekt | Zet **TPM 2.0** (Intel PTT of AMD fTPM) aan in je UEFI-instellingen. Als er een PCR bank-instelling is, kies **SHA-256**. |
| IOMMU is niet beschikbaar | Zet **Intel VT-d** of **AMD-Vi** aan in je UEFI-instellingen. |
| `iommu.passthrough=0 missing or overridden` | Voer `sudo omarchy boot rebuild` uit en herstart. |
| Een `immutable` sleutelfout tijdens enrollment | Je firmware heeft mogelijk slechts één sleutel gewist. Als je instelt met nieuwe sleutels, gebruik de optie die **alle** Secure Boot-sleutels wist. |
| `SecureBoot=0` na herstarten | Zet **Secure Boot** aan in je UEFI-instellingen. Zet op ASUS-moederborden ook **OS Type** op **Windows UEFI Mode**. |
| Een `extra signature`-fout | Een andere tool, zoals `sbctl sign`, heeft Omarchy's opstartbestanden opnieuw ondertekend. Voer `sudo omarchy boot secure status` uit en gebruik `sudo sbctl remove-file <path>` voor elk pad dat op de `sbctl tracking`-regel staat vermeld. Als de fout de kernel noemt, installeer deze opnieuw met `sudo pacman -S linux-omarchy`. Als het de loader noemt, voer `sudo pacman -S systemd-boot-omarchy-signed` uit. Voer dan `sudo omarchy boot rebuild` uit. Gebruik `sbctl sign` niet op Omarchy's bestanden. |
| Factory reset of snapshot-herstel weigert te draaien | [Zet eerst Secure Boot uit](#turn-off-secure-boot). |
