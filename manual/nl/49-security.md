# Beveiliging

Omarchy neemt beveiliging extreem serieus. Dit is bedoeld als een besturingssysteem waarmee je _Echt Werk_ in de _Echte Wereld_ kunt doen, waarbij het verliezen van een laptop niet tot een beveiligingsnoodgeval kan leiden. Direct uit de doos, zonder dat je iets hoeft in te stellen:

- **De huidige Omarchy ISO versleutelt je systeem en bestanden.** Het gebruikt LUKS, de standaard Linux-schijfversleuteling. Je schijfwachtwoord beschermt je bestanden als je computer verloren raakt of wordt gestolen. Oudere installaties zijn mogelijk zonder versleuteling ingesteld.
- **De firewall staat aan.** Al het inkomende verkeer wordt geblokkeerd, behalve het beetje dat een thuisnetwerk nodig heeft. Zie [de firewall](#the-firewall).
- **Beveiligingsfixes komen snel binnen.** Arch, de distributie waarop Omarchy is gebouwd, is een rolling-distributie, dus een fix voor een kwetsbaarheid is beschikbaar zodra deze is verpakt. Voer `omarchy update` uit en je hebt hem.
- **Je software komt van een korte lijst met bronnen.** Zie [waar je software vandaan komt](#where-your-software-comes-from).

De rest van dit hoofdstuk gaat over wat je kunt veranderen: je wachtwoorden, wanneer de machine erom vraagt, hoe je een machine doorgeeft, en Secure Boot. Zie [hardware-authenticatie](38-hardware-authentication.md) voor vingerafdruk- en FIDO2-login.

## Je wachtwoorden wijzigen

Een versleutelde installatie heeft twee wachtwoorden: één ontgrendelt de schijf bij het opstarten, het andere is voor login en `sudo`. Setup maakt ze hetzelfde, en _Update > Password_ in het Omarchy-menu (`Super + Space`) wijzigt beide samen, zodat ze hetzelfde blijven. Het vraagt om het huidige schijfwachtwoord, vervolgens om het nieuwe, wijzigt dat van de schijf, en stelt vervolgens je loginwachtwoord in zodat het overeenkomt.

- Op een machine zonder schijfversleuteling wijzigt het alleen je loginwachtwoord.
- Als een wijziging wordt onderbroken, voer _Update > Password_ opnieuw uit. Het vraagt om het wachtwoord dat de schijf nu ontgrendelt, voltooit de wijziging en stelt je loginwachtwoord daarop in.
- Om het wachtwoord van een andere versleutelde schijf te wijzigen, voer `omarchy drive password` uit in een terminal.

## Sudo zonder wachtwoord

Soms wil je dat `sudo` stopt met vragen, meestal wanneer een AI-agent een lang stuk systeemwerk voor je doet. _Setup > Security > Passwordless Sudo_ vraagt hoe lang toegang wordt toegestaan: **15 minuten**, **1 uur**, **1 dag**, of **Permanent**. Er verschijnt een rood waarschuwingsicoon naast de andere indicatoren in de bovenbalk zolang de toegang actief is. Klik erop of voer de opdracht opnieuw uit om de toegang uit te schakelen. Je kunt ook je eigen aantal minuten (van 1 tot 1440) doorgeven met `omarchy security passwordless sudo 30`, of `omarchy security passwordless sudo permanent` gebruiken.

Getimede toegang verloopt automatisch, ook onmiddellijk na het hervatten uit een slaapstand die de deadline overschreed. Het herstarten van de computer beëindigt het vroegtijdig. Permanente toegang overleeft herstarts en blijft ingeschakeld totdat je hem uitschakelt.

Een Omarchy-update kan getimede toegang vroegtijdig beëindigen. En als de opdracht een autorisatie- of opruimfout meldt, los die dan op voordat je het opnieuw probeert: een fout betekent niet dat toegang zonder wachtwoord uit staat.

Wees hier nuchter over: zolang het aan staat, kan alles dat als jouw gebruiker draait, alles als root doen zonder dat erom wordt gevraagd. Dat is precies de bedoeling, en het is ook precies het risico.

## Login zonder wachtwoord

Sommige machines moeten opstarten zonder dat er iemand is om het schijfwachtwoord te typen: een machine op afstand, een thuisserver, of een machine die je aan een agent hebt gegeven. _Setup > Security > Passwordless Login_ plaatst een sleutel die de schijf ontgrendelt in de boot image, zodat de machine rechtstreeks naar je desktop opstart, voor de **volgende opstart**, de **volgende 3 opstarts**, of **altijd**. Wakker worden uit de slaapstand stopt ook met naar je wachtwoord vragen. Voer het opnieuw uit om het uit te schakelen, wat de sleutel van de schijf verwijdert.

Zolang het aan staat, beschermt de versleuteling de machine niet langer tegen iemand die hem meeneemt: de sleutel reist met hem mee. Schakel het alleen in zolang je het nodig hebt. (Zie [installaties zonder toezicht](06-unattended-installs.md) voor het zonder toezicht installeren van zulke machines.)

## SSH-agent

Als je SSH-sleutel een wachtwoordzin heeft, wordt je er elke keer om gevraagd wanneer je `ssh` of `git push` gebruikt. Een SSH-agent houdt de ontgrendelde sleutel voor je vast, zodat je de wachtwoordzin één keer typt. Omarchy draait er standaard geen, maar het is één stap om hem in te schakelen:

1. Kies _Setup > Security > SSH Agent_ in het Omarchy-menu.
2. Log uit en weer in, zodat elke app ervan weet.

De eerste keer dat je een sleutel met een wachtwoordzin gebruikt, vraagt een dialoogvenster erom, met de optie om het te onthouden in je keyring zodat je er niet opnieuw om wordt gevraagd.

Om hem uit te schakelen, kies _Remove > Services > SSH Agent_, en log uit en weer in.

Als je 1Password gebruikt voor je SSH-sleutels, heb je dit niet nodig. 1Password heeft zijn eigen agent.

## De firewall

De firewall staat standaard aan en blokkeert al het inkomende verkeer, met een paar uitzonderingen:

| Toegestaan binnenkomend | Waarom |
| --- | --- |
| Poort 53317 | Bestanden delen met [LocalSend](https://localsend.org/) |
| Multicast DNS (poort 5353) | Laat printers en andere apparaten op je netwerk elkaar vinden. Het kondigt daar ook de naam van je computer aan. |
| Ping, DHCP en UPnP-discovery | De standaardtoestemmingen van UFW, waaronder het krijgen van een adres van je router |
| DNS-query's van Docker-containers | Alleen geaccepteerd op het Docker bridge-adres (172.17.0.1), de eigen resolver van de computer, vanuit de privé-adresbereiken die Docker aan zijn containers geeft |

Nog twee dingen zijn dichtgezet die je misschien open zou verwachten:

- **SSH staat uit** totdat je het inschakelt via _Setup > Security > SSHD_, wat je SSH-sleutel autoriseert, wachtwoordlogins uitschakelt en pas dan poort 22 opent (met snelheidsbeperking tegen brute force).
- **Docker kan niet per ongeluk poorten naar de wereld openen.** Omarchy gebruikt de [ufw-docker](https://github.com/chaifeng/ufw-docker)-configuratie om te voorkomen dat je containers worden blootgesteld.

## Waar je software vandaan komt

Standaard vertrouwt Omarchy alleen op pakketten uit Arch's eigen core/extra/multilib repositories (die van Arch Linux ARM op ARM-machines) en zijn eigen Omarchy Package Repository. Je kunt software uit de AUR installeren, maar de basisinstallatie doet dat niet. Slechts een paar optionele installaties, zoals de browsers van derden, halen uit de AUR.

De distributie-infrastructuur van Omarchy (de ISO's, de Omarchy-pakketten, de Arch-mirror) wordt gehost op Cloudflare's CDN, achter zijn DDoS-bescherming, wat het beschikbaar houdt. Alles is ondertekend, zie [ondertekeningssleutels](#signing-keys).

## Een machine doorgeven die je al hebt gebruikt

Als je je machine aan iemand anders overdraagt, hoef je hem niet opnieuw te installeren. Voer _Remove > Factory Reset_ uit in het Omarchy-menu, typ `reset` om te bevestigen, voer je schijfversleutelingswachtwoord in als erom wordt gevraagd, en herstart.

Dat wist elk gebruikersaccount en alles in `/home`, gooit alle pakketten en systeemwijzigingen weg die je sinds de installatie hebt gemaakt, en wist de identiteit van de machine: netwerkverbindingen, host keys en alles. Wat terug opstart is de setupwizard van de eerste opstart, klaar voor de nieuwe eigenaar om hun eigen naam en een wachtwoord in te voeren, wat ook de schijf ontgrendelt als deze is versleuteld.

Drie dingen die je eerst moet weten:

- Het werkt door de baseline [snapshot](48-system-snapshots.md) te herstellen die het installatieprogramma maakt, dus het is alleen beschikbaar op machines die vanaf de Omarchy ISO zijn geïnstalleerd.
- Factory reset is geen secure erase. Op een onversleutelde schijf verwijdert het je bestanden, en op een versleutelde schijf wijzigt het het wachtwoord zonder opnieuw te versleutelen wat er was. Als de gegevens gevoelig waren, gebruik dan de secure erase-procedure van de schijffabrikant voordat je opnieuw installeert en de machine overdraagt.
- Als je Secure Boot hebt ingeschakeld, [schakel het uit](#turn-off-secure-boot) vóór de reset. Een machine die voor Secure Boot naar systemd-boot is verplaatst, gaat terug naar zijn originele bootloader, dus de volgende eigenaar stelt Secure Boot vanaf het begin in.

## Ondertekeningssleutels

Elke Omarchy ISO en elk pakket is ondertekend, zodat je kunt controleren dat wat je hebt gedownload, is wat Omarchy heeft gepubliceerd. De openbare sleutel voor alle ISO-handtekeningen en pakketten in de Omarchy-repo is `40DFB630FF42BCFFB047046CF0134EE680CAC571` ([verifieer op openpgp.org](https://keys.openpgp.org/search?q=pkgs%40omarchy.org)). Het `omarchy/omarchy-keyring` pakket bevat hem ook, en is de manier waarop een toekomstige sleutelwijziging je machine bereikt.

Je kunt de handtekening voor elke ISO-release vinden door `.sig` toe te voegen aan zijn URL, zoals `https://iso.omarchy.org/omarchy-x.x.x-x86.iso.sig`, `https://iso.omarchy.org/omarchy-x.x.x-aarch64.iso.sig`, of `https://iso.omarchy.org/omarchy-x.x.x-snapdragon.iso.sig`. De ISO's van de China-editie beginnen in plaats daarvan met `omarchy-cn`, zoals `https://iso.omarchy.cn/omarchy-cn-x.x.x-x86.iso.sig`.

## Secure Boot

Secure Boot zorgt ervoor dat je computer controleert dat de bootloader (het kleine programma dat Omarchy start) en de kernel zijn ondertekend voordat hij ze start, zodat niets waarmee is geknoeid bij het opstarten kan laden. Je hebt het niet nodig voor dagelijks gebruik, maar sommige games wel, zoals [Fortnite](23-gaming.md#fortnite).

Het werkt op de meeste Intel- en AMD-pc's, en op UEFI ARM64-machines met TPM 2.0, ARM SMMU en de ondertekende ARM64-kernel (`linux-omarchy-efi-signed`, zoals ondersteunde Snapdragon-laptops). Het is niet beschikbaar op Macs, de Raspberry Pi, de Steam Deck, de HP ZBook Ultra G3a 16, of ARM-machines zonder TPM 2.0 of UEFI Secure Boot-sleutelbeheer. De ZBook heeft een workaround voor de slaapstand nodig die conflicteert met Secure Boot.

De makkelijkste manier om het in te stellen is _Setup > Security > Secure Boot_ in het Omarchy-menu (`Super + Space`), dat je door alles hieronder heen leidt en na elke herstart opnieuw opent. Als dat menu-item er niet is, is Secure Boot niet beschikbaar op deze installatie. De stappen hieronder zijn hetzelfde, met de hand gedaan.

Verschillende stappen gebeuren in je UEFI-instellingen, het firmware-setupscherm dat vroeger de BIOS werd genoemd. `systemctl reboot --firmware-setup` herstart er rechtstreeks naartoe.

### Voordat je begint

Weet wat je opgeeft:

- Hibernatie werkt niet terwijl Secure Boot aan staat.
- Sommige oudere snapshots kunnen niet worden hersteld.

Controleer vervolgens elk van deze:

- **Windows met BitLocker?** [Schort BitLocker op](#windows-and-bitlocker) voordat je iets wijzigt in je UEFI-instellingen.
- **Up-to-date?** Voer `omarchy update` uit en herstart als het je daarom vraagt.
- **TPM 2.0 en IOMMU aan?** Schakel in je UEFI-instellingen **TPM 2.0** in, de beveiligingschip in je computer (vaak Intel PTT of AMD fTPM genoemd), en **IOMMU**, die afschermt wat apparaten in het geheugen kunnen bereiken (Intel VT-d of AMD-Vi).
- **Kun je de Secure Boot-sleutels wissen?** Je UEFI-instellingen moeten je dat laten doen. Sommige laptops, zoals veel Razer Blades, doen dat niet, en kunnen Secure Boot nog niet gebruiken.
- **Nog op Limine met een MBR-schijf?** Voordat Omarchy voor Secure Boot naar systemd-boot kan overschakelen, moet de schijf met je EFI-systeempartitie GPT gebruiken. De overschakeling stopt voordat er wijzigingen worden gemaakt als hij MBR (`dos`) vindt.
- **Welke bootloader?** Voer `omarchy boot backend` uit. Als er `limine` staat, moet je het menu gebruiken in plaats van de stappen hieronder, omdat het je computer eerst verplaatst naar systemd-boot, de bootloader die Secure Boot nodig heeft. Dat kost twee herstarts en kan niet ongedaan worden gemaakt. De verplaatsing verwijdert je oudere snapshots, en Windows kan uit het bootmenu verdwijnen, dus zorg ervoor dat het eigen bootmenu van je computer Windows kan starten voordat je begint.

### Secure Boot inschakelen

1. Controleer of je computer er klaar voor is.

   ```bash
   sudo omarchy boot secure --check
   ```

   Als het niets afdrukt, ben je er klaar voor. Als het een probleem meldt, los het op (zie [Problemen oplossen](#troubleshooting)) en voer de controle opnieuw uit.

2. Als je Omarchy Secure Boot al hebt ingesteld en zijn sleutels hebt behouden, of je je sleutels met `sbctl` beheert, ga dan naar stap 3. Als je vertrouwt op andere aangepaste Secure Boot-sleutels, stop dan hier en overleg met degene die die sleutels beheert. Het wissen ervan kan voorkomen dat een ander besturingssysteem opstart. Herstart anders naar je UEFI-instellingen met `systemctl reboot --firmware-setup`, wis alle Secure Boot-sleutels zoals in de tabel hieronder wordt getoond, sla vervolgens op en sluit af.

3. Terug in Omarchy, registreer de Secure Boot-sleutels:

   ```bash
   sudo omarchy boot secure enable
   ```

   Op de Snapdragon X2 HP OmniBook Ultra 14, herstart rechtstreeks naar de UEFI-instellingen met `systemctl reboot --firmware-setup` en stel **Secure Boot** in op **Enabled** voordat je Omarchy opstart. Bij de eerste opstart direct na **Clear All Secure Boot Keys** kan HP-firmware nieuw geregistreerde sleutels eenmaal wissen (zelfs wanneer je UEFI rechtstreeks opent); als UEFI nog steeds **Platform Key: Not Enrolled** toont, sluit dan af zonder op te slaan, registreer nog een keer, en schakel vervolgens **Secure Boot** in UEFI in. Op andere modellen, herstart normaal.

4. De meeste computers schakelen Secure Boot hierna vanzelf in. Als die van jou dat niet doet, schakel het in in je UEFI-instellingen. Op ASUS-moederborden, stel ook **OS Type** in op **Windows UEFI Mode**.

5. Controleer dat het werkt. Elke regel moet `PASS` zeggen:

   ```bash
   sudo omarchy boot secure status
   ```

6. Als je BitLocker hebt opgeschort, start op in Windows en [schakel het weer in](#windows-and-bitlocker).

### Secure Boot-sleutels wissen

Kies de optie die **alle** sleutels wist. Kies niet **Restore Factory Keys**, **Reset All Keys**, of **Reset BIOS Defaults**. Menunamen variëren per model, dus raadpleeg de handleiding van je computer als je het niet kunt vinden.

| Merk | Waar je het vindt |
|---|---|
| **Dell / Alienware** | _Boot Configuration > Secure Boot > Expert Key Management_: schakel **Custom Mode** in, vervolgens **Delete All Keys**. Laat Custom Mode aan staan. Als het scherm daarna bij het opstarten zwart blijft op een desktop met een grafische kaart, sluit de monitor dan in plaats daarvan aan op het moederbord. |
| **Lenovo / ThinkPad** | _Security > Secure Boot_: **Clear All Secure Boot Keys**. Op sommige modellen wist **Reset to Setup Mode** ze niet allemaal. |
| **ASUS** | _Boot > Secure Boot_: stel **Secure Boot Mode** in op **Custom**, vervolgens _Key Management > Clear Secure Boot Keys_. |
| **MSI** | _Settings > Security > Secure Boot_: stel **Secure Boot Mode** in op **Custom**, schakel **Provision Factory Default Keys** uit, vervolgens _Key Management > Delete All Secure Boot Variables_. |
| **Gigabyte / AORUS** | _Boot > Secure Boot_: stel **Secure Boot Mode** in op **Custom**, vervolgens _Key Management > Reset to Setup Mode_. Antwoord nee als het voorstelt **Reset without saving**. |
| **ASRock** | _Security > Secure Boot_: stel **Secure Boot Mode** in op **Custom**, vervolgens _Key Management > Clear Secure Boot Keys_. |
| **HP / OMEN** | _Security > Secure Boot Configuration_ (of _Boot Options_ op OmniBook): **Clear All Secure Boot Keys**, bevestig vervolgens wanneer je herstart. |
| **Framework** | _Security > Secure Boot > Erase all Secure Boot Settings_. Laat **Enforce Secure Boot** aan staan. |

### Windows en BitLocker

BitLocker is de schijfversleuteling van Windows, en het kan om zijn herstelsleutel vragen wanneer de bootconfiguratie verandert. Dus als je ook Windows met BitLocker gebruikt, schort het op terwijl je Secure Boot instelt. (Opschorten is hier genoeg. Omarchy naast Windows installeren is anders: daarvoor moet BitLocker [volledig worden uitgeschakeld](04-dual-boot-install.md#bitlocker).)

Bewaar eerst je 48-cijferige herstelsleutel ergens anders dan op deze computer. Voordat je UEFI-instellingen wijzigt, open vervolgens een terminal als administrator in Windows en voer uit:

```powershell
manage-bde -protectors -disable C: -RebootCount 0
```

Wanneer je klaar bent om BitLocker weer in te schakelen, start Windows vanuit het eigen bootmenu van je computer en voer dit uit in een terminal als administrator.

```powershell
manage-bde -protectors -enable C:
```

### Secure Boot uitschakelen

1. Als je Windows met BitLocker gebruikt, [schort het eerst op](#windows-and-bitlocker).
2. Herstart naar je UEFI-instellingen met `systemctl reboot --firmware-setup` en stel **Secure Boot** in op **Disabled**.
3. Terug in Omarchy, voer uit:

   ```bash
   sudo omarchy boot secure disable
   ```

4. Als je BitLocker hebt opgeschort, start op in Windows en [schakel het weer in](#windows-and-bitlocker).

### Problemen oplossen

| Probleem | Oplossing |
|---|---|
| De controle vermeldt DKMS-modules | DKMS-modules zijn drivers die je computer zelf heeft gebouwd, en Secure Boot kan die niet laden. Verwijder het `-dkms`-pakket dat het noemt en de overgebleven map in `/var/lib/dkms`, of vervang het door de ondertekende versie van Omarchy, zoals `linux-omarchy-nvidia-open` voor `nvidia-open-dkms`. Voor Xbox-controllers, voer `omarchy install gaming xbox-controllers` uit. Ondertekende drivers vereisen dat `linux-omarchy` je enige kernel is, en niet wordt tegengehouden van updates. |
| TPM 2.0 ontbreekt | Schakel **TPM 2.0** (Intel PTT of AMD fTPM) in in je UEFI-instellingen. Als er een PCR-bankinstelling is, kies **SHA-256**. |
| IOMMU is niet beschikbaar | Schakel **Intel VT-d** of **AMD-Vi** in in je UEFI-instellingen. |
| `iommu.passthrough=0 missing or overridden` | Voer `sudo omarchy boot rebuild` uit en herstart. |
| Een `immutable` sleutelfout tijdens registratie | Je firmware heeft mogelijk slechts één sleutel gewist. Als je instelt met nieuwe sleutels, gebruik de optie die **alle** Secure Boot-sleutels wist. |
| `SecureBoot=0` na herstarten | Schakel **Secure Boot** in in je UEFI-instellingen. Op ASUS-moederborden, stel ook **OS Type** in op **Windows UEFI Mode**. |
| Een `extra signature`-fout | Een ander programma, zoals `sbctl sign`, heeft de bootbestanden van Omarchy opnieuw ondertekend. Voer `sudo omarchy boot secure status` uit en gebruik `sudo sbctl remove-file <path>` voor elk pad dat wordt vermeld op de `sbctl tracking`-regel. Als de fout de kernel noemt, installeer hem opnieuw met `sudo pacman -S linux-omarchy`. Als hij de loader noemt, voer `sudo pacman -S systemd-boot-omarchy-signed` uit. Voer vervolgens `sudo omarchy boot rebuild` uit. Gebruik `sbctl sign` niet op bestanden van Omarchy. |
| Factory reset of snapshot-herstel weigert uit te voeren | [Schakel Secure Boot uit](#turn-off-secure-boot) eerst. |
