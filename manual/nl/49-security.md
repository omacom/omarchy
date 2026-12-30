# Beveiliging

Omarchy neemt beveiliging extreem serieus. Dit is bedoeld als een besturingssysteem waarmee je _Echt Werk_ kunt doen in de _Echte Wereld_, waar het verliezen van een laptop niet tot een beveiligingsnoodgeval mag leiden. Direct uit de doos, zonder dat je iets hoeft in te stellen:

- **De huidige Omarchy ISO versleutelt je systeem en bestanden.** Het gebruikt LUKS, de standaard Linux-schijfversleuteling. Je schijfwachtwoord beschermt je bestanden als je computer verloren raakt of wordt gestolen. Oudere installaties zijn mogelijk zonder versleuteling ingesteld.
- **De firewall staat aan.** Al het inkomende verkeer wordt geblokkeerd, behalve het beetje dat een thuisnetwerk nodig heeft. Zie [de firewall](#the-firewall).
- **Beveiligingsfixes komen snel binnen.** Arch, de distributie waarop Omarchy is gebouwd, is een rolling distribution, dus een fix voor een kwetsbaarheid is beschikbaar zodra deze is verpakt. Voer `omarchy update` uit en je hebt hem.
- **Je software komt van een korte lijst met bronnen.** Zie [waar je software vandaan komt](#where-your-software-comes-from).

De rest van dit hoofdstuk gaat over wat je kunt veranderen: je wachtwoorden, wanneer de machine erom vraagt, hoe je een machine doorgeeft en Secure Boot. Zie [hardware authentication](38-hardware-authentication.md) voor inloggen met vingerafdruk en FIDO2.

## Je wachtwoorden wijzigen

Een versleutelde installatie heeft twee wachtwoorden: het ene ontgrendelt de schijf bij het opstarten, het andere is voor inloggen en `sudo`. Setup maakt ze hetzelfde, en _Update > Password_ in het Omarchy-menu (`Super + Space`) wijzigt beide samen, zodat ze hetzelfde blijven. Het vraagt om het huidige schijfwachtwoord, vervolgens om het nieuwe, wijzigt dat van de schijf en stelt daarna je inlogwachtwoord in zodat het overeenkomt.

- Op een machine zonder schijfversleuteling wijzigt het alleen je inlogwachtwoord.
- Als een wijziging wordt onderbroken, voer _Update > Password_ opnieuw uit. Het vraagt om het wachtwoord dat de schijf nu ontgrendelt, voltooit de wijziging en stelt je inlogwachtwoord daarop in.
- Voer `omarchy drive password` uit in een terminal om het wachtwoord van een andere versleutelde schijf te wijzigen.

## Sudo zonder wachtwoord

Soms wil je dat `sudo` stopt met vragen, meestal wanneer een AI agent een lange reeks systeemwerk voor je doet. _Setup > Security > Passwordless Sudo_ zet dat aan, en het blijft aan, ook na opnieuw opstarten, totdat je het uitzet. Er staat de hele tijd een waarschuwingspictogram, rood in de meeste thema's, naast de andere indicatoren in de bovenbalk. Klik erop, of voer de opdracht opnieuw uit, om sudo zonder wachtwoord uit te zetten. Vanuit een terminal is het `omarchy security passwordless sudo`.

Als de opdracht een autorisatie- of opruimfout meldt, los die dan op voordat je het opnieuw probeert: een fout betekent niet dat sudo zonder wachtwoord uitstaat.

Wees hier nuchter over: terwijl het aanstaat, kan alles wat als jouw gebruiker draait alles als root doen zonder dat erom wordt gevraagd. Dat is precies de bedoeling, en het is ook precies het risico.

## Schijfvergrendeling

Op een computer met een TPM 2.0-beveiligingschip koppelt _Setup > Security > Disk Lock_ je versleutelde schijf aan deze computer. Je typt nog steeds hetzelfde schijfwachtwoord bij het opstarten, maar het werkt alleen samen met de chip, dus iemand die de schijf eruit haalt of kopieert, kan hem niet openen met alleen het wachtwoord. Een nieuwe installatie zet dit normaal gesproken vanzelf aan wanneer de computer het ondersteunt, maar laat het uit op een versleutelde schijf die je zelf hebt voorbereid.

Als je het aanzet, krijg je een herstelsleutel, tenzij de schijf er al een heeft. Bewaar hem in je wachtwoordmanager: hij opent de schijf als de chip ooit wordt gereset of vervangen. Kies Disk Lock opnieuw om het uit te zetten, wat je moet doen voordat je de schijf naar een andere computer verplaatst of het moederbord vervangt. In een terminal doet `omarchy security tpm` hetzelfde.

## Inloggen zonder wachtwoord

Sommige machines moeten opstarten zonder dat er iemand is om het schijfwachtwoord te typen: een machine op afstand, een thuisserver of een machine die je aan een agent hebt gegeven. _Setup > Security > Passwordless Login_ plaatst een sleutel die de schijf ontgrendelt in het boot image, zodat de machine rechtstreeks naar je bureaublad opstart. Bij het ontwaken uit de slaapstand stopt het ook met vragen om je wachtwoord. Het blijft aan, met een waarschuwingspictogram in de bovenbalk, totdat je op dat pictogram klikt of het opnieuw uitvoert om het uit te zetten, waardoor de sleutel van de schijf wordt verwijderd.

Terwijl het aanstaat, beschermt de versleuteling de machine niet langer tegen iemand die hem meeneemt: de sleutel reist met hem mee. Zet het alleen aan zolang je het nodig hebt. (Zie [unattended installs](06-unattended-installs.md) voor hands-off installaties van dergelijke machines.)

## SSH-sleutels

Elke computer met een TPM, de beveiligingschip die sinds 2016 in de meeste laptops is ingebouwd, kan een eigen SSH-sleutel hebben, gebonden aan die chip. Er wordt nooit iets geheims tussen je computers gekopieerd, en het verliezen van een laptop betekent dat je één sleutel verwijdert. Voer `omarchy security ssh key` uit om de openbare sleutel van deze computer te zien. De eerste keer maakt het er een aan.

De sleutel werkt zonder een wachtwoordzin of een prompt, en het bestand ervan is nutteloos op elke andere machine, dus hij kan niet worden weggekopieerd en elders worden gebruikt. Een programma dat als jou op deze computer draait, kan hem nog steeds gebruiken terwijl het draait. TPM-sleutels zijn ECDSA, niet Ed25519, wat zowel GitHub als OpenSSH accepteert.

Een computer zonder TPM, zoals een Apple Silicon Mac, krijgt geen sleutel van Omarchy. Neem je eigen mee, met een wachtwoordzin.

Om de sleutel tussen je computers te gebruiken, log je in met `gh auth login` om Publish en Revoke in het SSH-menu te tonen.

1. Kies _Setup > Security > SSH > Publish Key to GitHub_ op elke computer, of voer `omarchy security ssh publish` uit. Het maakt de sleutel aan als er nog geen is, kopieert hem en opent de GitHub-pagina om hem toe te voegen. Geef hem de naam van de computer als titel, zodat je ze uit elkaar kunt houden. Dat is ook wat je in staat stelt om met `git push` via SSH te werken.
2. Kies op een computer waarop je wilt inloggen _Setup > Security > SSH > Allow Logins_ en kies ervoor om je sleutels van GitHub te halen.
3. Wanneer je een computer toevoegt of buiten gebruik stelt, kies je _Setup > Security > SSH > Sync Keys from GitHub_ (of voer je `omarchy security ssh sync` uit) op de computers waarop je inlogt. Het voegt de sindsdien gepubliceerde sleutels toe en verwijdert de sleutels die je van GitHub hebt verwijderd. Sleutels die je met de hand hebt toegevoegd, blijven met rust gelaten. Elk account wordt vastgepind aan zijn GitHub account ID, dus als iemand anders ooit je gebruikersnaam overneemt, weigert sync in plaats van hun sleutels binnen te laten. Synchroniseer na het hernoemen van je eigen account de nieuwe naam.

Om een computer buiten gebruik te stellen of een verloren computer af te sluiten, kies je _Setup > Security > SSH > Revoke Key on GitHub_ (of voer je `omarchy security ssh revoke` uit). Het opent de GitHub-pagina met je sleutels en toont de vingerafdruk van deze computer, zodat je de juiste kunt verwijderen, en synchroniseer daarna zoals in stap 3. Als je de laatste sleutel op je GitHub-account verwijdert, weigert sync in plaats van je buiten te sluiten, dus verwijder de `github:`-regel ervan met de hand uit `~/.ssh/authorized_keys`.

Als elke sleutel op een gesynchroniseerd account al lokale SSH-beperkingen heeft, noteert sync zijn GitHub account ID in een `# omarchy-ssh-sync`-opmerking in `~/.ssh/authorized_keys`. Verwijder die opmerking om te stoppen met synchroniseren terwijl je je beperkte sleutels behoudt.

GitHub verwijdert sleutels die een jaar lang niet bij GitHub zijn gebruikt. Een computer die alleen ooit inlogt op je andere computers valt op die manier af, en de volgende sync verwijdert zijn toegang.

## SSH-agent

Op een computer met een TPM draait Omarchy direct een SSH-agent: de TPM-agent, die de sleutel van deze computer bewaart. Andere sleutels die je met `ssh-add` toevoegt, gaan naar de eigen agent van OpenSSH erachter, dus één agent bedient beide, en je typt de wachtwoordzin van een sleutel één keer per login.

Als je eerder de oudere gcr-agent hebt ingesteld, heeft Omarchy die met rust gelaten. Kies _Setup > Security > SSH > Switch to TPM_ om over te stappen, log daarna uit en weer in. Het maakt de sleutel van deze computer aan, en als `~/.ssh/config` ssh naar gcr stuurt, wijst het die regel naar de TPM-agent en bewaart het het oude bestand als `~/.ssh/config.bak`. Voer `ssh-add path/to/private-key` uit na elke login om een sleutel te ontgrendelen die gcr vroeger vanuit je sleutelring ontgrendelde.

Als je 1Password voor SSH gebruikt, stuurt de `IdentityAgent`-regel ervan in `~/.ssh/config` ssh voorbij de sleutel van deze computer, en `omarchy security ssh key` zegt dat ook. Verwijder die regel om de TPM-sleutel te gebruiken, of behoud beide: `~/.config/systemd/user/ssh-tpm-agent.service.d/10-omarchy.conf` laat zien hoe je de TPM-agent ook de sleutels van 1Password kunt laten bereiken.

## De firewall

De firewall staat standaard aan en blokkeert al het inkomende verkeer, met een paar uitzonderingen:

| Toegestaan inkomend | Waarom |
| --- | --- |
| Poort 53317 | Bestanden delen met [LocalSend](https://localsend.org/) |
| Multicast DNS (poort 5353) | Laat printers en andere apparaten op je netwerk elkaar vinden. Het kondigt daar ook de naam van je computer aan. |
| Ping, DHCP en UPnP-detectie | De standaardtoelatingen van UFW, waaronder het krijgen van een adres van je router |
| DNS-query's van Docker-containers | Alleen geaccepteerd op het Docker bridge-adres (172.17.0.1), de eigen resolver van de computer, vanuit de privé-adresbereiken die Docker aan zijn containers geeft |

Twee andere dingen zijn afgesloten waarvan je misschien zou verwachten dat ze openstaan:

- **SSH staat uit** totdat je het aanzet via _Setup > Security > SSH > Allow Logins_, wat je SSH-sleutel autoriseert, wachtwoordlogins uitzet en pas daarna poort 22 opent (rate limited tegen brute force). _Stop Logins_ in hetzelfde menu zet het weer uit.
- **Docker kan niet per ongeluk poorten naar de wereld openen.** Omarchy gebruikt de [ufw-docker](https://github.com/chaifeng/ufw-docker)-setup om te voorkomen dat je containers worden blootgesteld.

## Waar je software vandaan komt

Standaard vertrouwt Omarchy alleen op pakketten uit Arch's eigen core/extra/multilib repositories (die van Arch Linux ARM op ARM-machines) en zijn eigen Omarchy Package Repository. Je kunt software uit de AUR installeren, maar de basisinstallatie doet dat niet. Slechts een paar optionele installaties, zoals de browsers van derden, halen uit de AUR.

De distributie-infrastructuur van Omarchy (de ISO's, de Omarchy-pakketten, de Arch mirror) wordt gehost op de CDN van Cloudflare, achter de DDoS-bescherming ervan, wat hem beschikbaar houdt. Alles is ondertekend, zie [signing keys](#signing-keys).

## Een machine doorgeven die je al hebt gebruikt

Als je je machine aan iemand anders overdraagt, hoef je hem niet opnieuw te installeren. Voer _Remove > Factory Reset_ uit in het Omarchy-menu, typ `reset` om te bevestigen, voer indien gevraagd je schijfversleutelingswachtwoord in en start opnieuw op.

Dat wist elk gebruikersaccount en alles in `/home`, gooit alle pakketten en systeemwijzigingen weg die je sinds de installatie hebt gemaakt, en wist de identiteit van de machine: netwerkverbindingen, host keys en alles. Wat terug opstart is de setup wizard van de eerste keer opstarten, klaar voor de nieuwe eigenaar om zijn eigen naam en een wachtwoord in te voeren, wat ook de schijf ontgrendelt als die versleuteld is.

Drie dingen om vooraf te weten:

- Het werkt door de baseline [snapshot](48-system-snapshots.md) te herstellen die het installatieprogramma maakt, dus het is alleen beschikbaar op machines die vanaf de Omarchy ISO zijn geïnstalleerd.
- Factory reset is geen secure erase. Op een onversleutelde schijf verwijdert het je bestanden, en op een versleutelde schijf wijzigt het het wachtwoord zonder opnieuw te versleutelen wat er was. Als de gegevens gevoelig waren, gebruik dan de secure erase-procedure van de schijffabrikant voordat je opnieuw installeert en de machine overdraagt.
- Als je Secure Boot hebt aangezet, [zet het dan uit](#turn-off-secure-boot) vóór de reset. Een machine die voor Secure Boot naar systemd-boot is verplaatst, gaat terug naar zijn oorspronkelijke bootloader, dus de volgende eigenaar stelt Secure Boot vanaf het begin in.

## Ondertekeningssleutels

Elke Omarchy ISO en elk pakket is ondertekend, zodat je kunt controleren dat wat je hebt gedownload is wat Omarchy heeft gepubliceerd. De openbare sleutel voor alle ISO-handtekeningen en pakketten uit de Omarchy repo is `40DFB630FF42BCFFB047046CF0134EE680CAC571` ([verify at openpgp.org](https://keys.openpgp.org/search?q=pkgs%40omarchy.org)). Het `omarchy/omarchy-keyring`-pakket bevat hem ook, en is de manier waarop een toekomstige sleutelwijziging je machine bereikt.

Je kunt de handtekening voor elke ISO-release vinden door `.sig` aan de URL ervan toe te voegen, zoals `https://iso.omarchy.org/omarchy-x.x.x-x86.iso.sig`, `https://iso.omarchy.org/omarchy-x.x.x-aarch64.iso.sig` of `https://iso.omarchy.org/omarchy-x.x.x-snapdragon.iso.sig`. De ISO's van de China edition beginnen in plaats daarvan met `omarchy-cn`, zoals `https://iso.omarchy.cn/omarchy-cn-x.x.x-x86.iso.sig`.

## Secure Boot

Secure Boot laat je computer controleren of de bootloader (het kleine programma dat Omarchy start) en de kernel zijn ondertekend voordat hij ze start, zodat niets waarmee is geknoeid bij het opstarten kan laden. Je hebt het niet nodig voor dagelijks gebruik, maar sommige games wel, zoals [Fortnite](23-gaming.md#fortnite).

Het werkt op de meeste Intel- en AMD-pc's, en op UEFI ARM64-machines met TPM 2.0, ARM SMMU en de ondertekende ARM64-kernel (`linux-omarchy-efi-signed`, zoals ondersteunde Snapdragon-laptops). Het is niet beschikbaar op Macs, de Raspberry Pi, de Steam Deck of ARM-machines zonder TPM 2.0 of UEFI Secure Boot key management.

De gemakkelijkste manier om het in te stellen is _Setup > Security > Secure Boot_ in het Omarchy-menu (`Super + Space`), wat je door de setup leidt en na elke herstart opnieuw opent. Als dat menu-item er niet is, is Secure Boot op deze installatie niet beschikbaar. De onderstaande stappen zijn hetzelfde, maar dan met de hand gedaan. Controleer op MSI-borden ook de firmware preset in stap 4 van [Turn on Secure Boot](#turn-on-secure-boot).

Verschillende stappen vinden plaats in je UEFI-instellingen, het firmware setup-scherm dat vroeger de BIOS werd genoemd. `systemctl reboot --firmware-setup` start er rechtstreeks in opnieuw op.

### Voordat je begint

Weet wat je opgeeft:

- Slaapstand werkt niet terwijl Secure Boot aanstaat.
- Sommige oudere snapshots kunnen niet worden hersteld.

Controleer vervolgens elk van deze punten:

- **Windows met BitLocker?** [Suspend BitLocker](#windows-and-bitlocker) voordat je iets in je UEFI-instellingen verandert.
- **Up-to-date?** Voer `omarchy update` uit en start opnieuw op als het je dat vraagt.
- **TPM 2.0 en IOMMU aan?** Zet in je UEFI-instellingen **TPM 2.0** aan, de beveiligingschip in je computer (vaak Intel PTT of AMD fTPM genoemd), en **IOMMU**, wat afschermt wat apparaten in het geheugen kunnen bereiken (Intel VT-d of AMD-Vi).
- **Kun je de Secure Boot-sleutels wissen?** Je UEFI-instellingen moeten je dat laten doen. Sommige laptops, zoals veel Razer Blades, doen dat niet en kunnen Secure Boot nog niet gebruiken.
- **Nog steeds op Limine met een MBR-schijf?** Voordat Omarchy voor Secure Boot naar systemd-boot kan overschakelen, moet de schijf die je EFI system partition bevat GPT gebruiken. De overschakeling stopt voordat er wijzigingen worden gemaakt als hij MBR (`dos`) vindt.
- **Welke bootloader?** Voer `omarchy boot backend` uit. Als er `limine` staat, moet je het menu gebruiken in plaats van de onderstaande stappen, omdat het je computer eerst naar systemd-boot verplaatst, de bootloader die Secure Boot nodig heeft. Dat vergt twee herstarts en kan niet ongedaan worden gemaakt. De verplaatsing verwijdert je oudere snapshots, en Windows kan uit het opstartmenu vallen, dus zorg ervoor dat het eigen opstartmenu van je computer Windows kan starten voordat je begint.

### Secure Boot aanzetten

1. Controleer of je computer er klaar voor is.

   ```bash
   sudo omarchy boot secure --check
   ```

   Als het niets afdrukt, ben je er klaar voor. Als het een probleem meldt, los het dan op (zie [Troubleshooting](#troubleshooting)) en voer de controle opnieuw uit.

2. Als je Omarchy Secure Boot al hebt ingesteld en de sleutels ervan hebt behouden, of als je je sleutels beheert met `sbctl`, ga dan naar stap 3. Als je vertrouwt op andere aangepaste Secure Boot-sleutels, stop dan hier en overleg met degene die die sleutels beheert. Het wijzigen ervan kan voorkomen dat een ander besturingssysteem opstart. Start anders opnieuw op in je UEFI-instellingen met `systemctl reboot --firmware-setup` en volg de onderstaande stappen voor je firmware om Setup Mode te openen. Sla je laatste wijzigingen op en start Omarchy.

3. Schrijf terug in Omarchy de Secure Boot-sleutels in:

   ```bash
   sudo omarchy boot secure enable
   ```

   Start op de Snapdragon X2 HP OmniBook Ultra 14 rechtstreeks opnieuw op in de UEFI-instellingen met `systemctl reboot --firmware-setup` en stel **Secure Boot** in op **Enabled** voordat je Omarchy opstart. Bij de eerste keer opstarten onmiddellijk na **Clear All Secure Boot Keys** kan HP-firmware nieuw ingeschreven sleutels eenmaal wissen (zelfs wanneer je UEFI rechtstreeks opent); als UEFI nog steeds **Platform Key: Not Enrolled** toont, sluit dan af zonder op te slaan, schrijf je nog een keer in en zet daarna **Secure Boot** aan in UEFI. Start op andere modellen normaal opnieuw op.

4. De meeste computers zetten Secure Boot hierna vanzelf aan. Als die van jou dat niet doet, zet het dan aan in je UEFI-instellingen. Stel op ASUS-borden ook **OS Type** in op **Windows UEFI Mode**.

   Zorg er op MSI-borden voor dat, als je UEFI-instellingen een **Secure Boot Preset**-optie hebben, deze is ingesteld op **Maximum Security**, zelfs als Secure Boot automatisch aanging. Doe dit voordat je BitLocker hervat als je het had onderbroken. De **Hardware/OS Compatibility** preset kan opstartcomponenten toestaan die niet slagen voor handtekeningcontroles.

5. Controleer of het werkt. Elke regel moet `PASS` zeggen:

   ```bash
   sudo omarchy boot secure status
   ```

6. Als je BitLocker hebt onderbroken, start dan op in Windows en [zet het weer aan](#windows-and-bitlocker).

### Secure Boot-sleutels wissen

Gebruik de stappen voor je firmware om Setup Mode te openen. Kies op andere merken de optie die **alle** Secure Boot-sleutels wist. Kies **Restore Factory Keys** alleen wanneer die stappen daarom vragen. Vermijd **Reset All Keys** en **Reset BIOS Defaults**. Menunamen verschillen per model, dus raadpleeg de handleiding van je computer als je de optie niet kunt vinden.

| Merk | Waar je het vindt |
|---|---|
| **Dell / Alienware** | _Boot Configuration > Secure Boot > Expert Key Management_: schakel **Custom Mode** in en daarna **Delete All Keys**. Laat Custom Mode aanstaan. Stel op modellen met een InsydeH2O _Security_-menu (zoals de XPS 13 DX13260) **Secure Boot** in op **Enabled**, **Select Secure Mode** op **Audit Mode**, schakel daarna onder _Expert Key Management_ **Custom Mode** in en stel **Delete all Keys** in op **YES**; accepteer een eventuele bevestigingscode die bij het opnieuw opstarten wordt getoond. Zie [Troubleshooting](#troubleshooting). Als het scherm daarna bij het opstarten zwart blijft op een desktop met een grafische kaart, sluit de monitor dan in plaats daarvan aan op het moederbord. |
| **Lenovo / ThinkPad** | _Security > Secure Boot_: **Clear All Secure Boot Keys**. Op sommige modellen wist **Reset to Setup Mode** ze niet allemaal. |
| **ASUS** | _Boot > Secure Boot_: stel **Secure Boot Mode** in op **Custom**, daarna _Key Management > Clear Secure Boot Keys_. |
| **MSI** | _Settings > Security > Secure Boot_: stel **Secure Boot Mode** in op **Custom**, zet **Provision Factory Default Keys** uit, daarna _Key Management > Delete All Secure Boot Variables_. |
| **Gigabyte / AORUS** | _Boot > Secure Boot_: stel **Secure Boot Mode** in op **Custom**, daarna _Key Management > Reset to Setup Mode_. Antwoord nee als het aanbiedt om **Reset without saving** te doen. |
| **ASRock** | _Security > Secure Boot_: stel **Secure Boot Mode** in op **Custom**, daarna _Key Management > Clear Secure Boot Keys_. |
| **HP / OMEN** | _Security > Secure Boot Configuration_ (of _Boot Options_ op OmniBook): **Clear All Secure Boot Keys**, bevestig daarna wanneer je opnieuw opstart. |
| **Framework** | _Security > Secure Boot > PK Options_: verwijder alleen de **Platform Key (PK)**. Laat **Enforce Secure Boot** zoals het is terwijl je de PK verwijdert. Vermijd **Erase all Secure Boot Settings**, wat de Secure Boot-status op getroffen firmware voor Linux kan verbergen. Als je de sleutels al hebt gewist, zet **Enforce Secure Boot** dan uit, kies **Restore Secure Boot to Factory Settings**, sla daarna op en start Omarchy eenmaal. Ga terug naar de firmware om de PK te verwijderen en laat **Enforce Secure Boot** uit totdat Omarchy zijn sleutels inschrijft. Zet na het inschrijven en opnieuw opstarten **Enforce Secure Boot** weer aan in UEFI als Secure Boot uit blijft. |

### Windows en BitLocker

BitLocker is de schijfversleuteling van Windows en kan om zijn herstelsleutel vragen wanneer de opstartsetup verandert. Dus als je ook Windows met BitLocker gebruikt, onderbreek het dan terwijl je Secure Boot instelt. (Onderbreken is hier voldoende. Omarchy naast Windows installeren is anders: daarvoor moet BitLocker [volledig worden uitgezet](04-dual-boot-install.md#bitlocker).)

Bewaar eerst je 48-cijferige herstelsleutel ergens anders dan op deze computer. Open daarna, voordat je UEFI-instellingen wijzigt, een terminal als administrator in Windows en voer uit:

```powershell
manage-bde -protectors -disable C: -RebootCount 0
```

Wanneer je er klaar voor bent om BitLocker weer aan te zetten, start Windows dan vanuit het eigen opstartmenu van je computer en voer dit uit in een administrator-terminal.

```powershell
manage-bde -protectors -enable C:
```

### Secure Boot uitzetten

1. Als je Windows met BitLocker gebruikt, [onderbreek het dan eerst](#windows-and-bitlocker).
2. Start opnieuw op in je UEFI-instellingen met `systemctl reboot --firmware-setup` en stel **Secure Boot** in op **Disabled**.
3. Voer terug in Omarchy uit:

   ```bash
   sudo omarchy boot secure disable
   ```

4. Als je BitLocker hebt onderbroken, start dan op in Windows en [zet het weer aan](#windows-and-bitlocker).

### Problemen oplossen

| Probleem | Oplossing |
|---|---|
| De controle vermeldt DKMS modules | DKMS modules zijn drivers die je computer zelf heeft gebouwd, en Secure Boot kan die niet laden. Verwijder het `-dkms`-pakket dat het noemt en de overgebleven map ervan in `/var/lib/dkms`, of vervang het door de ondertekende versie van Omarchy, zoals `linux-omarchy-nvidia-open` voor `nvidia-open-dkms`. Voer voor Xbox-controllers `omarchy install gaming xbox-controllers` uit. Ondertekende drivers vereisen dat `linux-omarchy` je enige kernel is, en dat deze niet wordt tegengehouden van updates. |
| TPM 2.0 ontbreekt | Zet **TPM 2.0** (Intel PTT of AMD fTPM) aan in je UEFI-instellingen. Als er een PCR bank-instelling is, kies dan **SHA-256**. |
| IOMMU is niet beschikbaar | Zet **Intel VT-d** of **AMD-Vi** aan in je UEFI-instellingen. |
| `iommu.passthrough=0 missing or overridden` | Voer `sudo omarchy boot rebuild` uit en start opnieuw op. |
| Een `immutable` key error tijdens het inschrijven | Een bestaande firmware key blokkeert mogelijk het inschrijven. Als je instelt met nieuwe sleutels, volg dan de [instructions for your firmware](#clearing-secure-boot-keys) om Setup Mode te openen. |
| Setup blijft je vragen de sleutels te wissen, of de UEFI biedt alleen **Audit Mode** | Wis op getroffen Dell-firmware alle Secure Boot-sleutels en selecteer **Audit Mode** in UEFI. Stel op XPS 13 DX13260 InsydeH2O-firmware (tabblad _Security_) **Secure Boot** in op **Enabled**, **Select Secure Mode** op **Audit Mode**, stel daarna onder _Expert Key Management_ **Custom Mode** in op **Enabled** en **Delete all Keys** op **YES**, en accepteer de bevestigingscode die bij het opnieuw opstarten wordt getoond. Secure Boot-handhaving blijft uit terwijl de firmware in Audit Mode staat. Start Omarchy en open _Setup > Security > Secure Boot_. Kies **Re-enroll Secure Boot keys** als dat wordt aangeboden, bevestig daarna **Enable Secure Boot now?** en volg de herstartinstructies van de wizard. |
| `SecureBoot=0` na opnieuw opstarten | Zet **Secure Boot** aan in je UEFI-instellingen. Stel op ASUS-borden ook **OS Type** in op **Windows UEFI Mode**. |
| Een `extra signature` error | Een andere tool, zoals `sbctl sign`, heeft de opstartbestanden van Omarchy opnieuw ondertekend. Voer `sudo omarchy boot secure status` uit en gebruik `sudo sbctl remove-file <path>` voor elk pad dat op de `sbctl tracking`-regel staat. Als de fout de kernel noemt, installeer hem dan opnieuw met `sudo pacman -S linux-omarchy`. Als hij de loader noemt, voer dan `sudo pacman -S systemd-boot-omarchy-signed` uit. Voer daarna `sudo omarchy boot rebuild` uit. Gebruik `sbctl sign` niet op de bestanden van Omarchy. |
| Factory reset of snapshot restore weigert te draaien | [Zet Secure Boot eerst uit](#turn-off-secure-boot). |
