# Beveiliging

Omarchy neemt beveiliging extreem serieus. Dit is bedoeld als een besturingssysteem dat je kunt gebruiken om _Echt Werk_ te doen in de _Echte Wereld_, waar het kwijtraken van een laptop niet tot een beveiligingsnoodgeval kan leiden. Standaard, zonder dat je iets hoeft in te stellen:

- **De huidige Omarchy ISO versleutelt je systeem en bestanden.** Het gebruikt LUKS, de standaard Linux-schijfversleuteling. Je schijfwachtwoord beschermt je bestanden als je computer kwijt of gestolen is. Oudere installaties zijn mogelijk zonder versleuteling opgezet.
- **De firewall staat aan.** Alle binnenkomende verkeer wordt geblokkeerd, behalve het beetje dat een thuisnetwerk nodig heeft. Zie [de firewall](#the-firewall).
- **Beveiligingsoplossingen komen snel.** Arch, de distributie waarop Omarchy is gebouwd, is een rolling distribution, dus een oplossing voor een kwetsbaarheid is beschikbaar zodra deze is verpakt. Voer `omarchy update` uit en je hebt hem.
- **Je software komt van een korte lijst met bronnen.** Zie [waar je software vandaan komt](#where-your-software-comes-from).

De rest van dit hoofdstuk gaat over wat je kunt veranderen: je wachtwoorden, wanneer de machine erom vraagt, hoe je een machine doorgeeft, en Secure Boot. Voor inloggen met vingerafdruk en FIDO2, zie [hardware-authenticatie](38-hardware-authentication.md).

## Je wachtwoorden wijzigen

Een versleutelde installatie heeft twee wachtwoorden: het ene ontgrendelt de schijf bij het opstarten, het andere is voor inloggen en `sudo`. De setup maakt ze hetzelfde, en _Update > Password_ in het Omarchy-menu (`Super + Space`) wijzigt beide samen, zodat ze hetzelfde blijven. Het vraagt om het huidige schijfwachtwoord, dan om het nieuwe, wijzigt dat van de schijf, en stelt vervolgens je inlogwachtwoord daarop in.

- Op een machine zonder schijfversleuteling wijzigt het alleen je inlogwachtwoord.
- Als een wijziging wordt onderbroken, voer _Update > Password_ dan opnieuw uit. Het vraagt om het wachtwoord dat de schijf nu ontgrendelt, voltooit de wijziging, en stelt je inlogwachtwoord daarop in.
- Om het wachtwoord van een andere versleutelde schijf te wijzigen, voer je `omarchy drive password` uit in een terminal.

## Wachtwoordloze sudo

Soms wil je dat `sudo` stopt met vragen, meestal wanneer een AI-agent een lang stuk systeemwerk voor je doet. _Setup > Security > Passwordless Sudo_ vraagt hoe lang je toegang wilt toestaan: **15 minuten**, **1 uur**, **1 dag**, of **Permanent**. Er verschijnt een rood waarschuwingsicoon naast de andere indicatoren in de bovenbalk terwijl de toegang actief is. Klik erop of voer de opdracht opnieuw uit om de toegang uit te zetten. Je kunt ook je eigen aantal minuten (van 1 tot 1440) doorgeven met `omarchy sudo passwordless 30`, of `omarchy sudo passwordless permanent` gebruiken.

Getimede toegang verloopt automatisch, ook onmiddellijk na het hervatten uit een slaapstand die de deadline is gepasseerd. Het herstarten van de computer beëindigt deze vroegtijdig. Permanente toegang overleeft herstarts en blijft ingeschakeld totdat je deze uitschakelt.

Een Omarchy-update kan getimede toegang vroegtijdig beëindigen. En als de opdracht een autorisatie- of opruimfout meldt, los deze dan op voordat je het opnieuw probeert: een fout betekent niet dat wachtwoordloze toegang uit staat.

Wees hier nuchter over: terwijl het aan staat, kan alles wat als jouw gebruiker draait, alles als root doen zonder dat erom wordt gevraagd. Dat is het hele punt, en het is ook het hele risico.

## Wachtwoordloos inloggen

Sommige machines moeten starten zonder dat er iemand is om het schijfwachtwoord te typen: een machine op afstand, een thuisserver, of een machine die je aan een agent hebt gegeven. _Setup > Security > Passwordless Login_ plaatst een sleutel die de schijf ontgrendelt in de boot image, zodat de machine direct naar je desktop opstart, voor de **Volgende opstart**, de **Volgende 3 opstarten**, of **Altijd**. Wakker worden uit slaapstand stopt ook met vragen om je wachtwoord. Voer het opnieuw uit om het uit te zetten, wat de sleutel van de schijf verwijdert.

Terwijl het aan staat, beschermt de versleuteling de machine niet langer tegen iemand die hem meeneemt: de sleutel reist met hem mee. Zet het alleen aan zolang je het nodig hebt. (Voor hands-off installaties van zulke machines, zie [installaties zonder toezicht](06-unattended-installs.md).)

## SSH-agent

Als je SSH-sleutel een wachtwoordzin heeft, word je er elke keer om gevraagd wanneer je `ssh` of `git push` gebruikt. Een SSH-agent houdt de ontgrendelde sleutel voor je vast, zodat je de wachtwoordzin eenmaal typt. Omarchy draait er standaard geen, maar het aanzetten is één stap:

1. Kies _Setup > Security > SSH Agent_ in het Omarchy-menu.
2. Log uit en weer in, zodat elke app ervan weet.

De eerste keer dat je een sleutel met een wachtwoordzin gebruikt, vraagt een dialoogvenster erom, met de optie om deze te onthouden in je sleutelring, zodat je er niet opnieuw om wordt gevraagd.

Om het uit te zetten, kies je _Remove > Services > SSH Agent_, en log je uit en weer in.

Als je 1Password gebruikt voor je SSH-sleutels, heb je dit niet nodig. 1Password heeft zijn eigen agent.

## De firewall

De firewall staat standaard aan en blokkeert alle binnenkomende verkeer, met een paar uitzonderingen:

| Toegestaan binnen | Waarom |
| --- | --- |
| Port 53317 | [LocalSend](https://localsend.org/) bestanden delen |
| Multicast DNS (port 5353) | Laat printers en andere apparaten op je netwerk elkaar vinden. Het kondigt daar ook de naam van je computer aan. |
| Ping, DHCP, en UPnP discovery | De standaardtoelatingen van UFW, inclusief het krijgen van een adres van je router |
| DNS-queries van Docker-containers | Alleen geaccepteerd op het Docker bridge address (172.17.0.1), de eigen resolver van de computer, vanuit de private address ranges die Docker aan zijn containers geeft |

Nog twee dingen zijn dichtgezet die je misschien open zou verwachten:

- **SSH staat uit** totdat je het aanzet via _Setup > Security > SSHD_, wat je SSH-sleutel autoriseert, inloggen met wachtwoord uitzet, en pas dan port 22 opent (met snelheidsbeperking tegen brute force).
- **Docker kan niet per ongeluk poorten naar de wereld openen.** Omarchy gebruikt de [ufw-docker](https://github.com/chaifeng/ufw-docker) setup om te voorkomen dat je containers worden blootgesteld.

## Waar je software vandaan komt

Standaard vertrouwt Omarchy alleen op packages uit de eigen core/extra/multilib repositories van Arch (die van Arch Linux ARM op ARM-machines) en zijn eigen Omarchy Package Repository. Je kunt software uit de AUR installeren, maar de basisinstallatie doet dat niet. Slechts een paar optionele installaties, zoals de browsers van derden, halen uit de AUR.

De distributie-infrastructuur van Omarchy (de ISO's, de Omarchy-packages, de Arch mirror) wordt gehost op het CDN van Cloudflare, achter zijn DDoS-bescherming, wat het beschikbaar houdt. Alles is ondertekend, zie [ondertekeningssleutels](#signing-keys).

## Een machine doorgeven die je al hebt gebruikt

Als je je machine aan iemand anders overdraagt, hoef je hem niet opnieuw te installeren. Voer _Remove > Factory Reset_ uit in het Omarchy-menu, typ `reset` om te bevestigen, voer je schijfversleutelingwachtwoord in als daarom wordt gevraagd, en herstart.

Dat wist elk gebruikersaccount en alles in `/home`, gooit alle packages en systeemwijzigingen weg die je sinds de installatie hebt gemaakt, en wist de identiteit van de machine: netwerkverbindingen, host keys, en alles. Wat terug opstart, is de setup wizard van de eerste opstart, klaar voor de nieuwe eigenaar om hun eigen naam en een wachtwoord in te voeren, wat ook de schijf ontgrendelt als deze versleuteld is.

Drie dingen die je eerst moet weten:

- Het werkt door de baseline [snapshot](48-system-snapshots.md) te herstellen die de installer maakt, dus het is alleen beschikbaar op machines die vanaf de Omarchy ISO zijn geïnstalleerd.
- Factory reset is geen veilige wissing. Op een onversleutelde schijf verwijdert het je bestanden, en op een versleutelde verandert het het wachtwoord zonder opnieuw te versleutelen wat er was. Als de gegevens gevoelig waren, gebruik dan de veilige wisprocedure van de schijffabrikant voordat je opnieuw installeert en de machine overdraagt.
- Als je Secure Boot hebt aangezet, [zet het dan uit](#turn-off-secure-boot) voor de reset. Een machine die voor Secure Boot naar systemd-boot is verplaatst, gaat terug naar zijn oorspronkelijke bootloader, dus de volgende eigenaar zet Secure Boot vanaf het begin op.

## Ondertekeningssleutels

Elke Omarchy ISO en elk package is ondertekend, zodat je kunt controleren dat wat je hebt gedownload, is wat Omarchy heeft gepubliceerd. De publieke sleutel voor alle ISO-handtekeningen en Omarchy repo packages is `40DFB630FF42BCFFB047046CF0134EE680CAC571` ([verifieer op openpgp.org](https://keys.openpgp.org/search?q=pkgs%40omarchy.org)). Het `omarchy/omarchy-keyring` package bevat deze ook, en is hoe een eventuele toekomstige sleutelwijziging je machine bereikt.

Je vindt de handtekening voor elke ISO-release door `.sig` aan de URL ervan toe te voegen, zoals `https://iso.omarchy.org/omarchy-x.x.x-x86.iso.sig`, `https://iso.omarchy.org/omarchy-x.x.x-aarch64.iso.sig`, of `https://iso.omarchy.org/omarchy-x.x.x-snapdragon.iso.sig`. De ISO's van de China-editie beginnen in plaats daarvan met `omarchy-cn`, zoals `https://iso.omarchy.cn/omarchy-cn-x.x.x-x86.iso.sig`.

## Secure Boot

Secure Boot laat je computer controleren dat de bootloader (het kleine programma dat Omarchy start) en de kernel zijn ondertekend voordat hij ze start, zodat niets waarmee is geknoeid, bij het opstarten kan laden. Je hebt het niet nodig voor alledaags gebruik, maar sommige games wel, zoals [Fortnite](23-gaming.md#fortnite).

Het werkt op de meeste Intel en AMD PC's, en op UEFI ARM64-machines met TPM 2.0, ARM SMMU, en de ondertekende ARM64-kernel (`linux-omarchy-efi-signed`, zoals ondersteunde Snapdragon-laptops). Het is niet beschikbaar op Macs, de Raspberry Pi, de Steam Deck, de HP ZBook Ultra G3a 16, of ARM-machines zonder TPM 2.0 of UEFI Secure Boot key management. De ZBook heeft een slaap-workaround nodig die botst met Secure Boot.

De makkelijkste manier om het op te zetten is _Setup > Security > Secure Boot_ in het Omarchy-menu (`Super + Space`), wat je door alles hieronder heen leidt en na elke herstart opnieuw opent. Als dat menu-item er niet is, is Secure Boot niet beschikbaar op deze installatie. De stappen hieronder zijn hetzelfde, maar dan met de hand gedaan.

Verschillende stappen gebeuren in je UEFI-instellingen, het firmware setup-scherm dat vroeger de BIOS heette. `systemctl reboot --firmware-setup` herstart er direct in.

### Voordat je begint

Weet wat je opgeeft:

- Hibernatie werkt niet terwijl Secure Boot aan staat.
- Sommige oudere snapshots kunnen niet worden hersteld.

Controleer vervolgens elk van deze punten:

- **Windows met BitLocker?** [Onderbreek BitLocker](#windows-and-bitlocker) voordat je iets in je UEFI-instellingen wijzigt.
- **Up-to-date?** Voer `omarchy update` uit en herstart als het je daarom vraagt.
- **TPM 2.0 en IOMMU aan?** Zet in je UEFI-instellingen **TPM 2.0** aan, de beveiligingschip in je computer (vaak Intel PTT of AMD fTPM genoemd), en **IOMMU**, wat afschermt wat apparaten in het geheugen kunnen bereiken (Intel VT-d of AMD-Vi).
- **Kun je de Secure Boot-sleutels wissen?** Je UEFI-instellingen moeten je dat laten doen. Sommige laptops, zoals veel Razer Blades, doen dat niet, en kunnen Secure Boot nog niet gebruiken.
- **Welke bootloader?** Voer `omarchy boot backend` uit. Als het `limine` zegt, moet je het menu gebruiken in plaats van de stappen hieronder, omdat het je computer eerst verplaatst naar systemd-boot, de bootloader die Secure Boot nodig heeft. Dat kost twee herstarts en kan niet ongedaan worden gemaakt. De verplaatsing verwijdert je oudere snapshots, en Windows kan uit het bootmenu vallen, dus zorg ervoor dat het eigen bootmenu van je computer Windows kan starten voordat je begint.

### Secure Boot aanzetten

1. Controleer of je computer klaar is.

   ```bash
   sudo omarchy boot secure --check
   ```

   Als het niets afdrukt, ben je klaar. Als het een probleem meldt, los het dan op (zie [Probleemoplossing](#troubleshooting)) en voer de controle opnieuw uit.

2. Als je Omarchy Secure Boot al hebt opgezet en zijn sleutels hebt bewaard, of als je je sleutels beheert met `sbctl`, sla dan over naar stap 3. Als je vertrouwt op andere aangepaste Secure Boot-sleutels, stop dan hier en overleg met wie die sleutels beheert. Het wissen ervan kan voorkomen dat een ander besturingssysteem opstart. Herstart anders in je UEFI-instellingen met `systemctl reboot --firmware-setup`, wis alle Secure Boot-sleutels zoals getoond in de tabel hieronder, sla dan op en sluit af.

3. Schrijf, terug in Omarchy, de Secure Boot-sleutels in:

   ```bash
   sudo omarchy boot secure enable
   ```

   Herstart op de Snapdragon X2 HP OmniBook Ultra 14 direct in de UEFI-instellingen met `systemctl reboot --firmware-setup` en stel **Secure Boot** in op **Enabled** voordat je Omarchy opstart. Bij de eerste opstart onmiddellijk na **Clear All Secure Boot Keys** kan HP-firmware nieuw ingeschreven sleutels eenmaal wissen (zelfs wanneer je UEFI direct binnengaat); als UEFI nog steeds **Platform Key: Not Enrolled** toont, sluit dan af zonder op te slaan, schrijf je nog eenmaal in, en schakel vervolgens **Secure Boot** in UEFI in. Herstart op andere modellen normaal.

4. De meeste computers schakelen Secure Boot hierna vanzelf in. Als die van jou dat niet doet, zet het dan aan in je UEFI-instellingen. Stel op ASUS-moederborden ook **OS Type** in op **Windows UEFI Mode**.

5. Controleer dat het werkt. Elke regel zou `PASS` moeten zeggen:

   ```bash
   sudo omarchy boot secure status
   ```

6. Als je BitLocker hebt onderbroken, start dan op in Windows en [zet het weer aan](#windows-and-bitlocker).

### Secure Boot-sleutels wissen

Kies de optie die **alle** sleutels wist. Kies niet **Restore Factory Keys**, **Reset All Keys**, of **Reset BIOS Defaults**. Menunamen variëren tussen modellen, dus raadpleeg de handleiding van je computer als je het niet kunt vinden.

| Merk | Waar je het vindt |
|---|---|
| **Dell / Alienware** | _Boot Configuration > Secure Boot > Expert Key Management_: schakel **Custom Mode** in, dan **Delete All Keys**. Laat Custom Mode aan. Als het scherm daarna bij het opstarten zwart blijft op een desktop met een grafische kaart, sluit de monitor dan in plaats daarvan aan op het moederbord. |
| **Lenovo / ThinkPad** | _Security > Secure Boot_: **Clear All Secure Boot Keys**. Op sommige modellen wist **Reset to Setup Mode** ze niet allemaal. |
| **ASUS** | _Boot > Secure Boot_: stel **Secure Boot Mode** in op **Custom**, dan _Key Management > Clear Secure Boot Keys_. |
| **MSI** | _Settings > Security > Secure Boot_: stel **Secure Boot Mode** in op **Custom**, zet **Provision Factory Default Keys** uit, dan _Key Management > Delete All Secure Boot Variables_. |
| **Gigabyte / AORUS** | _Boot > Secure Boot_: stel **Secure Boot Mode** in op **Custom**, dan _Key Management > Reset to Setup Mode_. Antwoord nee als het aanbiedt om te **Reset without saving**. |
| **ASRock** | _Security > Secure Boot_: stel **Secure Boot Mode** in op **Custom**, dan _Key Management > Clear Secure Boot Keys_. |
| **HP / OMEN** | _Security > Secure Boot Configuration_ (of _Boot Options_ op OmniBook): **Clear All Secure Boot Keys**, bevestig dan wanneer je herstart. |
| **Framework** | _Security > Secure Boot > Erase all Secure Boot Settings_. Laat **Enforce Secure Boot** aan. |

### Windows en BitLocker

BitLocker is de schijfversleuteling van Windows, en het kan om zijn recovery key vragen wanneer de boot-setup verandert. Dus als je ook Windows met BitLocker gebruikt, onderbreek het dan terwijl je Secure Boot opzet. (Onderbreken is hier genoeg. Omarchy naast Windows installeren is anders: daarvoor moet BitLocker [volledig worden uitgezet](04-dual-boot-install.md#bitlocker).)

Bewaar eerst je 48-cijferige recovery key ergens anders dan op deze computer. Open vervolgens, voordat je UEFI-instellingen wijzigt, een terminal als administrator in Windows en voer uit:

```powershell
manage-bde -protectors -disable C: -RebootCount 0
```

Wanneer je klaar bent om BitLocker weer aan te zetten, start Windows dan vanuit het eigen bootmenu van je computer en voer dit uit in een terminal als administrator.

```powershell
manage-bde -protectors -enable C:
```

### Secure Boot uitzetten

1. Als je Windows met BitLocker gebruikt, [onderbreek het dan eerst](#windows-and-bitlocker).
2. Herstart in je UEFI-instellingen met `systemctl reboot --firmware-setup` en stel **Secure Boot** in op **Disabled**.
3. Voer, terug in Omarchy, uit:

   ```bash
   sudo omarchy boot secure disable
   ```

4. Als je BitLocker hebt onderbroken, start dan op in Windows en [zet het weer aan](#windows-and-bitlocker).

### Probleemoplossing

| Probleem | Oplossing |
|---|---|
| De controle noemt DKMS-modules | DKMS-modules zijn drivers die je computer zelf heeft gebouwd, en Secure Boot kan die niet laden. Verwijder het `-dkms` package dat het noemt en de overgebleven map ervan in `/var/lib/dkms`, of vervang het door de ondertekende versie van Omarchy, zoals `linux-omarchy-nvidia-open` voor `nvidia-open-dkms`. Voer voor Xbox-controllers `omarchy install gaming xbox-controllers` uit. Ondertekende drivers vereisen dat `linux-omarchy` je enige kernel is, en dat deze niet wordt tegengehouden van updates. |
| TPM 2.0 ontbreekt | Zet **TPM 2.0** (Intel PTT of AMD fTPM) aan in je UEFI-instellingen. Als er een PCR bank-instelling is, kies dan **SHA-256**. |
| IOMMU is niet beschikbaar | Zet **Intel VT-d** of **AMD-Vi** aan in je UEFI-instellingen. |
| `iommu.passthrough=0 missing or overridden` | Voer `sudo omarchy boot rebuild` uit en herstart. |
| Een `immutable` sleutelfout tijdens inschrijving | Je firmware heeft mogelijk slechts één sleutel gewist. Als je opzet met nieuwe sleutels, gebruik dan de optie die **alle** Secure Boot-sleutels wist. |
| `SecureBoot=0` na herstarten | Zet **Secure Boot** aan in je UEFI-instellingen. Stel op ASUS-moederborden ook **OS Type** in op **Windows UEFI Mode**. |
| Een `extra signature`-fout | Een andere tool, zoals `sbctl sign`, heeft de bootbestanden van Omarchy opnieuw ondertekend. Voer `sudo omarchy boot secure status` uit en gebruik `sudo sbctl remove-file <path>` voor elk pad dat op de `sbctl tracking`-regel staat. Als de fout de kernel noemt, herinstalleer deze dan met `sudo pacman -S linux-omarchy`. Als deze de loader noemt, voer dan `sudo pacman -S systemd-boot-omarchy-signed` uit. Voer vervolgens `sudo omarchy boot rebuild` uit. Gebruik `sbctl sign` niet op de bestanden van Omarchy. |
| Factory reset of snapshot-herstel weigert te draaien | [Zet Secure Boot eerst uit](#turn-off-secure-boot). |
