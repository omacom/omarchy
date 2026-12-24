# Beveiliging

Omarchy neemt beveiliging extreem serieus. Dit moet een besturingssysteem zijn dat je kunt gebruiken om _Echt Werk_ te doen in de _Echte Wereld_, waar het verliezen van een laptop niet tot een beveiligingsnoodgeval kan leiden. Standaard, zonder dat je iets hoeft in te stellen:

- **De huidige Omarchy ISO versleutelt je systeem en bestanden.** Het gebruikt LUKS, de standaard Linux-schijfversleuteling. Je schijfwachtwoord beschermt je bestanden als je computer kwijtraakt of wordt gestolen. Oudere installaties zijn mogelijk zonder versleuteling opgezet.
- **De firewall staat aan.** Al het inkomende verkeer wordt geblokkeerd, behalve het beetje dat een thuisnetwerk nodig heeft. Zie [de firewall](#the-firewall).
- **Beveiligingsfixes komen snel binnen.** Arch, de distributie waarop Omarchy is gebouwd, is een rolling distribution, dus een fix voor een kwetsbaarheid is beschikbaar zodra die is verpakt. Voer `omarchy update` uit en je hebt hem.
- **Je software komt van een korte lijst met bronnen.** Zie [waar je software vandaan komt](#where-your-software-comes-from).

De rest van dit hoofdstuk gaat over wat je kunt veranderen: je wachtwoorden, wanneer de machine erom vraagt, hoe je een machine doorgeeft en Secure Boot. Voor inloggen met vingerafdruk en FIDO2, zie [hardware-authenticatie](38-hardware-authentication.md).

## Je wachtwoorden wijzigen

Een versleutelde installatie heeft twee wachtwoorden: het ene ontgrendelt de schijf bij het opstarten, het andere is voor inloggen en `sudo`. Tijdens de installatie worden ze hetzelfde gemaakt, en _Update > Password_ in het Omarchy-menu (`Super + Space`) wijzigt beide samen, zodat ze hetzelfde blijven. Het vraagt om het huidige schijfwachtwoord, daarna om het nieuwe, wijzigt dat van de schijf en stelt vervolgens je inlogwachtwoord daarop in.

- Op een machine zonder schijfversleuteling wijzigt het alleen je inlogwachtwoord.
- Als een wijziging wordt onderbroken, voer _Update > Password_ opnieuw uit. Het vraagt om het wachtwoord dat de schijf nu ontgrendelt, voltooit de wijziging en stelt je inlogwachtwoord daarop in.
- Om het wachtwoord van een andere versleutelde schijf te wijzigen, voer je `omarchy drive password` uit in een terminal.

## Wachtwoordloze sudo

Soms wil je dat `sudo` stopt met vragen, meestal wanneer een AI-agent een lang stuk systeemwerk voor je doet. _Setup > Security > Passwordless Sudo_ zet dat aan, en het blijft aan, ook na herstarts, tot je het uitzet. De hele tijd staat er een rood waarschuwingsicoon naast de andere indicatoren in de bovenbalk. Klik erop, of voer het commando opnieuw uit, om wachtwoordloze sudo uit te zetten. Vanuit een terminal is het `omarchy security passwordless sudo`.

Als het commando een autorisatie- of opruimfout meldt, los die dan op voordat je het opnieuw probeert: een fout betekent niet dat wachtwoordloze sudo uit staat.

Wees hier nuchter over: zolang het aan staat, kan alles dat als jouw gebruiker draait alles als root doen zonder dat erom wordt gevraagd. Dat is precies de bedoeling, en het is ook precies het risico.

## Schijfvergrendeling

Op een computer met een TPM 2.0-beveiligingschip koppelt _Setup > Security > Disk Lock_ je versleutelde schijf aan deze computer. Je typt nog steeds hetzelfde schijfwachtwoord bij het opstarten, maar het werkt alleen samen met de chip, dus iemand die de schijf eruit haalt of kopieert, kan hem niet openen met alleen het wachtwoord. Een nieuwe installatie zet dit normaal gesproken vanzelf aan wanneer de computer het ondersteunt, maar laat het uit op een versleutelde schijf die je zelf hebt voorbereid.

Als je het aanzet, krijg je een herstelsleutel, tenzij de schijf er al een heeft. Bewaar hem in je wachtwoordmanager: hij opent de schijf als de chip ooit wordt gereset of vervangen. Kies Disk Lock opnieuw om het uit te zetten, wat je moet doen voordat je de schijf naar een andere computer verplaatst of het moederbord vervangt. In een terminal doet `omarchy security tpm` hetzelfde.

## Inloggen zonder wachtwoord

Sommige machines moeten opstarten zonder dat er iemand is om het schijfwachtwoord te typen: een machine op afstand, een thuisserver of een die je aan een agent hebt gegeven. _Setup > Security > Passwordless Login_ plaatst een sleutel die de schijf ontgrendelt in de opstartimage, zodat de machine rechtstreeks naar je desktop opstart. Wakker worden uit slaapstand stopt ook met om je wachtwoord te vragen. Het blijft aan, met een rood waarschuwingsicoon in de bovenbalk, tot je op dat icoon klikt of het opnieuw uitvoert om het uit te zetten, waardoor de sleutel van de schijf wordt verwijderd.

Zolang het aan staat, beschermt de versleuteling de machine niet langer tegen iemand die hem meeneemt: de sleutel reist met hem mee. Zet het alleen aan zolang je het nodig hebt. (Voor installaties zonder toezicht van zulke machines, zie [installaties zonder toezicht](06-unattended-installs.md).)

## SSH-sleutels

Elke computer met een TPM, de beveiligingschip die sinds 2016 in de meeste laptops is ingebouwd, kan een eigen SSH-sleutel hebben, gebonden aan die chip. Er wordt nooit iets geheims tussen je computers gekopieerd, en een laptop verliezen betekent één sleutel verwijderen. Voer `omarchy security ssh key` uit om de publieke sleutel van deze computer te zien. De eerste keer maakt hij er een aan.

De sleutel werkt zonder wachtwoordzin of prompt, en het bestand ervan is nutteloos op elke andere machine, dus hij kan niet worden weggekopieerd en elders worden gebruikt. Een programma dat als jou op deze computer draait, kan hem nog steeds gebruiken zolang het draait. TPM-sleutels zijn ECDSA, geen Ed25519, wat GitHub en OpenSSH beide accepteren.

Een computer zonder TPM, zoals een Apple Silicon Mac, krijgt geen sleutel van Omarchy. Neem je eigen mee, met een wachtwoordzin.

Om de sleutel tussen je computers te gebruiken, log je in met `gh auth login` om Publish en Revoke in het SSH-menu te tonen.

1. Kies _Setup > Security > SSH > Publish SSH Key to GitHub_ op elke computer, of voer `omarchy security ssh publish` uit. Het maakt de sleutel aan als er nog geen is, kopieert hem en opent GitHubs pagina om hem toe te voegen. Geef hem als titel de naam van de computer, zodat je ze uit elkaar kunt houden. Dat is ook wat je in staat stelt om met `git push` via SSH te pushen.
2. Kies op een computer waarop je wilt inloggen _Setup > Security > SSH > Allow SSH Logins_ en kies ervoor om je sleutels van GitHub te halen.
3. Wanneer je een computer toevoegt of buiten gebruik stelt, kies je _Setup > Security > SSH > Sync SSH Keys from GitHub_ (of voer `omarchy security ssh sync` uit) op de computers waarop je inlogt. Het voegt de sindsdien gepubliceerde sleutels toe en verwijdert de sleutels die je van GitHub hebt verwijderd. Sleutels die je met de hand hebt toegevoegd, blijven met rust gelaten. Elk account is vastgepind aan zijn GitHub-account-ID, dus als iemand anders ooit je gebruikersnaam overneemt, weigert sync in plaats van hun sleutels binnen te laten. Na het hernoemen van je eigen account synchroniseer je de nieuwe naam.

Om een computer buiten gebruik te stellen, of een die je bent kwijtgeraakt af te sluiten, kies je _Setup > Security > SSH > Revoke SSH Key on GitHub_ (of voer `omarchy security ssh revoke` uit). Het opent GitHubs pagina met je sleutels en toont de vingerafdruk van deze computer, zodat je de juiste kunt verwijderen, en synchroniseer daarna zoals in stap 3. Als je de laatste sleutel op je GitHub-account verwijdert, weigert sync in plaats van je buiten te sluiten, dus verwijder de `github:`-regel ervan met de hand uit `~/.ssh/authorized_keys`.

Als elke sleutel op een gesynchroniseerd account al lokale SSH-beperkingen heeft, noteert sync zijn GitHub-account-ID in een `# omarchy-ssh-sync`-commentaar in `~/.ssh/authorized_keys`. Verwijder dat commentaar om te stoppen met synchroniseren terwijl je je beperkte sleutels behoudt.

GitHub verwijdert sleutels die een jaar lang niet met GitHub zijn gebruikt. Een computer die alleen ooit inlogt op je andere computers, valt op die manier weg, en de volgende sync verwijdert zijn toegang.

## SSH-agent

Op een computer met een TPM draait Omarchy standaard een SSH-agent: de TPM-agent, die de sleutel van deze computer bewaart. Andere sleutels die je toevoegt met `ssh-add` gaan verder naar OpenSSHs eigen agent erachter, dus één agent bedient beide, en je typt de wachtwoordzin van een sleutel één keer per login.

Als je eerder de oudere gcr-agent hebt ingesteld, heeft Omarchy die met rust gelaten. Kies _Setup > Security > SSH > Switch SSH to TPM_ om over te stappen, log daarna uit en weer in. Het maakt de sleutel van deze computer aan, en als `~/.ssh/config` ssh naar gcr stuurt, wijst het die regel naar de TPM-agent en bewaart het het oude bestand als `~/.ssh/config.bak`. Voer na elke login `ssh-add path/to/private-key` uit om een sleutel te ontgrendelen die gcr vroeger vanuit je sleutelring ontgrendelde.

Als je 1Password voor SSH gebruikt, stuurt de `IdentityAgent`-regel ervan in `~/.ssh/config` ssh voorbij de sleutel van deze computer, en `omarchy security ssh key` zegt dat ook. Verwijder die regel om de TPM-sleutel te gebruiken, of behoud beide: `~/.config/systemd/user/ssh-tpm-agent.service.d/10-omarchy.conf` laat zien hoe je de TPM-agent ook 1Passwords sleutels laat bereiken.

## De firewall

De firewall staat standaard aan en blokkeert al het inkomende verkeer, met een paar uitzonderingen:

| Toegestaan naar binnen | Waarom |
| --- | --- |
| Poort 53317 | [LocalSend](https://localsend.org/) bestanden delen |
| Multicast DNS (poort 5353) | Laat printers en andere apparaten op je netwerk elkaar vinden. Het kondigt daar ook de naam van je computer aan. |
| Ping, DHCP en UPnP-discovery | UFWs standaardtoestaan, inclusief een adres krijgen van je router |
| DNS-queries van Docker-containers | Alleen geaccepteerd op het Docker bridge-adres (172.17.0.1), de eigen resolver van de computer, vanuit de privé-adresbereiken die Docker aan zijn containers geeft |

Twee dingen meer zijn afgesloten die je misschien open zou verwachten:

- **SSH staat uit** tot je het aanzet via _Setup > Security > SSH > Allow SSH Logins_, wat je SSH-sleutel autoriseert, wachtwoordlogins uitzet en pas daarna poort 22 opent (met een limiet op het aantal pogingen tegen brute force). _Stop SSH Logins_ in hetzelfde menu zet het weer uit.
- **Docker kan niet per ongeluk poorten naar de wereld openen.** Omarchy gebruikt de [ufw-docker](https://github.com/chaifeng/ufw-docker)-opzet om te voorkomen dat je containers worden blootgesteld.

## Waar je software vandaan komt

Standaard vertrouwt Omarchy alleen op pakketten uit Archs eigen core/extra/multilib-repositories (die van Arch Linux ARM op ARM-machines) en zijn eigen Omarchy Package Repository. Je kunt software uit de AUR installeren, maar de basisinstallatie doet dat niet. Slechts een paar optionele installaties, zoals de browsers van derden, halen uit de AUR.

Omarchys distributie-infrastructuur (de ISOs, de Omarchy-pakketten, de Arch-mirror) wordt gehost op Cloudflares CDN, achter zijn DDoS-bescherming, wat het beschikbaar houdt. Alles is ondertekend, zie [ondertekeningssleutels](#signing-keys).

## Een machine doorgeven die je al hebt gebruikt

Als je je machine aan iemand anders overdraagt, hoef je hem niet opnieuw te installeren. Voer _Remove > Factory Reset_ uit in het Omarchy-menu, typ `reset` om te bevestigen, voer je schijfversleutelingwachtwoord in als daarom wordt gevraagd en herstart.

Dat wist elk gebruikersaccount en alles in `/home`, gooit alle pakketten en systeemwijzigingen weg die je sinds de installatie hebt gemaakt en wist de identiteit van de machine: netwerkverbindingen, hostsleutels en alles. Wat terug opstart is de installatiewizard van de eerste opstart, klaar voor de nieuwe eigenaar om zijn eigen naam en een wachtwoord in te voeren, wat ook de schijf ontgrendelt als die versleuteld is.

Drie dingen om vooraf te weten:

- Het werkt door de baseline-[snapshot](48-system-snapshots.md) te herstellen die het installatieprogramma maakt, dus het is alleen beschikbaar op machines die vanaf de Omarchy ISO zijn geïnstalleerd.
- Factory reset is geen veilige wissing. Op een onversleutelde schijf verwijdert het je bestanden, en op een versleutelde verandert het het wachtwoord zonder opnieuw te versleutelen wat er was. Als de gegevens gevoelig waren, gebruik dan de veilige wisprocedure van de schijffabrikant voordat je opnieuw installeert en de machine overdraagt.
- Als je Secure Boot hebt aangezet, [zet het uit](#turn-off-secure-boot) vóór de reset. Een machine die voor Secure Boot naar systemd-boot is verplaatst, gaat terug naar zijn oorspronkelijke bootloader, dus de volgende eigenaar stelt Secure Boot vanaf het begin in.

## Ondertekeningssleutels

Elke Omarchy ISO en elk pakket is ondertekend, zodat je kunt controleren dat wat je hebt gedownload is wat Omarchy heeft gepubliceerd. De publieke sleutel voor alle ISO-handtekeningen en Omarchy-repo-pakketten is `40DFB630FF42BCFFB047046CF0134EE680CAC571` ([verifieer op openpgp.org](https://keys.openpgp.org/search?q=pkgs%40omarchy.org)). Het `omarchy/omarchy-keyring`-pakket bevat hem ook, en is hoe een toekomstige sleutelwijziging je machine bereikt.

Je vindt de handtekening voor elke ISO-release door `.sig` aan zijn URL toe te voegen, zoals `https://iso.omarchy.org/omarchy-x.x.x-x86.iso.sig`, `https://iso.omarchy.org/omarchy-x.x.x-aarch64.iso.sig` of `https://iso.omarchy.org/omarchy-x.x.x-snapdragon.iso.sig`. De ISOs van de China-editie beginnen in plaats daarvan met `omarchy-cn`, zoals `https://iso.omarchy.cn/omarchy-cn-x.x.x-x86.iso.sig`.

## Secure Boot

Secure Boot laat je computer controleren dat de bootloader (het kleine programma dat Omarchy start) en de kernel ondertekend zijn voordat hij ze start, zodat niets waarmee is geknoeid bij het opstarten kan laden. Je hebt het niet nodig voor alledaags gebruik, maar sommige games wel, zoals [Fortnite](23-gaming.md#fortnite).

Het werkt op de meeste Intel- en AMD-PCs, en op UEFI ARM64-machines met TPM 2.0, ARM SMMU en de ondertekende ARM64-kernel (`linux-omarchy-efi-signed`, zoals ondersteunde Snapdragon-laptops). Het is niet beschikbaar op Macs, de Raspberry Pi, de Steam Deck, de HP ZBook Ultra G3a 16 of ARM-machines zonder TPM 2.0 of UEFI Secure Boot-sleutelbeheer. De ZBook heeft een slaap-workaround nodig die botst met Secure Boot.

De makkelijkste manier om het in te stellen is _Setup > Security > Secure Boot_ in het Omarchy-menu (`Super + Space`), dat je door de installatie leidt en na elke herstart opnieuw opent. Als dat menu-item er niet is, is Secure Boot op deze installatie niet beschikbaar. De onderstaande stappen zijn hetzelfde, met de hand gedaan. Controleer op MSI-borden ook het firmware-preset in stap 4 van [Secure Boot inschakelen](#turn-on-secure-boot).

Verschillende stappen gebeuren in je UEFI-instellingen, het firmware-installatiescherm dat vroeger BIOS heette. `systemctl reboot --firmware-setup` herstart rechtstreeks daarin.

### Voordat je begint

Weet wat je opgeeft:

- Hibernatie werkt niet zolang Secure Boot aan staat.
- Sommige oudere snapshots kunnen niet worden hersteld.

Controleer daarna elk van deze:

- **Windows met BitLocker?** [Onderbreek BitLocker](#windows-and-bitlocker) voordat je iets in je UEFI-instellingen verandert.
- **Up-to-date?** Voer `omarchy update` uit en herstart als het je daarom vraagt.
- **TPM 2.0 en IOMMU aan?** Zet in je UEFI-instellingen **TPM 2.0** aan, de beveiligingschip in je computer (vaak Intel PTT of AMD fTPM genoemd), en **IOMMU**, wat afschermt wat apparaten in het geheugen kunnen bereiken (Intel VT-d of AMD-Vi).
- **Kun je de Secure Boot-sleutels wissen?** Je UEFI-instellingen moeten je dat laten doen. Sommige laptops, zoals veel Razer Blades, doen dat niet en kunnen Secure Boot nog niet gebruiken.
- **Nog op Limine met een MBR-schijf?** Voordat Omarchy voor Secure Boot naar systemd-boot kan overschakelen, moet de schijf met je EFI-systeempartitie GPT gebruiken. De overstap stopt voordat er wijzigingen worden gemaakt als hij MBR (`dos`) vindt.
- **Welke bootloader?** Voer `omarchy boot backend` uit. Als het `limine` zegt, moet je het menu gebruiken in plaats van de onderstaande stappen, omdat het je computer eerst naar systemd-boot verplaatst, de bootloader die Secure Boot nodig heeft. Dat kost twee herstarts en kan niet ongedaan worden gemaakt. De verplaatsing verwijdert je oudere snapshots, en Windows kan uit het opstartmenu vallen, dus zorg ervoor dat het eigen opstartmenu van je computer Windows kan starten voordat je begint.

### Secure Boot inschakelen

1. Controleer of je computer er klaar voor is.

   ```bash
   sudo omarchy boot secure --check
   ```

   Als het niets afdrukt, ben je er klaar voor. Als het een probleem meldt, los het op (zie [Problemen oplossen](#troubleshooting)) en voer de controle opnieuw uit.

2. Als je Omarchy Secure Boot al hebt ingesteld en zijn sleutels hebt bewaard, of je je sleutels beheert met `sbctl`, sla dan over naar stap 3. Als je vertrouwt op andere aangepaste Secure Boot-sleutels, stop hier en overleg met degene die die sleutels beheert. Ze wissen kan een ander besturingssysteem verhinderen op te starten. Herstart anders in je UEFI-instellingen met `systemctl reboot --firmware-setup`, wis alle Secure Boot-sleutels zoals in de onderstaande tabel, sla daarna op en sluit af.

3. Schrijf terug in Omarchy de Secure Boot-sleutels in:

   ```bash
   sudo omarchy boot secure enable
   ```

   Op de Snapdragon X2 HP OmniBook Ultra 14 herstart je rechtstreeks in de UEFI-instellingen met `systemctl reboot --firmware-setup` en stel je **Secure Boot** in op **Enabled** voordat je Omarchy opstart. Bij de eerste opstart onmiddellijk na **Clear All Secure Boot Keys** kan HP-firmware nieuw ingeschreven sleutels één keer wissen (zelfs wanneer je UEFI rechtstreeks binnenkomt); als UEFI nog steeds **Platform Key: Not Enrolled** toont, sluit dan af zonder op te slaan, schrijf je nog een keer in en schakel daarna **Secure Boot** in UEFI in. Op andere modellen herstart je normaal.

4. De meeste computers zetten Secure Boot hierna vanzelf aan. Als de jouwe dat niet doet, zet het aan in je UEFI-instellingen. Stel op ASUS-borden ook **OS Type** in op **Windows UEFI Mode**.

   Op MSI-borden, als je UEFI-instellingen een **Secure Boot Preset**-optie hebben, zorg er dan voor dat die is ingesteld op **Maximum Security**, zelfs als Secure Boot automatisch aanging. Doe dit voordat je BitLocker hervat als je het hebt onderbroken. De **Hardware/OS Compatibility**-preset kan opstartcomponenten toestaan die handtekeningcontroles niet doorstaan.

5. Controleer dat het werkt. Elke regel moet `PASS` zeggen:

   ```bash
   sudo omarchy boot secure status
   ```

6. Als je BitLocker hebt onderbroken, start je op in Windows en [zet je het weer aan](#windows-and-bitlocker).

### Secure Boot-sleutels wissen

Kies de optie die **alle** sleutels wist. Kies niet **Restore Factory Keys**, **Reset All Keys** of **Reset BIOS Defaults**. Menunamen verschillen per model, dus raadpleeg de handleiding van je computer als je het niet kunt vinden.

| Merk | Waar je het vindt |
|---|---|
| **Dell / Alienware** | _Boot Configuration > Secure Boot > Expert Key Management_: schakel **Custom Mode** in, daarna **Delete All Keys**. Laat Custom Mode aan. Op modellen met een InsydeH2O _Security_-menu (zoals de XPS 13 DX13260), stel **Secure Boot** in op **Enabled**, **Select Secure Mode** op **Audit Mode**, daarna onder _Expert Key Management_ schakel je **Custom Mode** in en stel je **Delete all Keys** in op **YES**; accepteer een eventuele bevestigingscode die bij herstart wordt getoond. Zie [Problemen oplossen](#troubleshooting). Als het scherm daarna bij het opstarten zwart blijft op een desktop met een grafische kaart, sluit de monitor dan in plaats daarvan aan op het moederbord. |
| **Lenovo / ThinkPad** | _Security > Secure Boot_: **Clear All Secure Boot Keys**. Op sommige modellen wist **Reset to Setup Mode** ze niet allemaal. |
| **ASUS** | _Boot > Secure Boot_: stel **Secure Boot Mode** in op **Custom**, daarna _Key Management > Clear Secure Boot Keys_. |
| **MSI** | _Settings > Security > Secure Boot_: stel **Secure Boot Mode** in op **Custom**, zet **Provision Factory Default Keys** uit, daarna _Key Management > Delete All Secure Boot Variables_. |
| **Gigabyte / AORUS** | _Boot > Secure Boot_: stel **Secure Boot Mode** in op **Custom**, daarna _Key Management > Reset to Setup Mode_. Antwoord nee als het aanbiedt om te **Reset without saving**. |
| **ASRock** | _Security > Secure Boot_: stel **Secure Boot Mode** in op **Custom**, daarna _Key Management > Clear Secure Boot Keys_. |
| **HP / OMEN** | _Security > Secure Boot Configuration_ (of _Boot Options_ op OmniBook): **Clear All Secure Boot Keys**, bevestig daarna wanneer je herstart. |
| **Framework** | _Security > Secure Boot > Erase all Secure Boot Settings_. Laat **Enforce Secure Boot** aan. |

### Windows en BitLocker

BitLocker is Windows schijfversleuteling, en het kan om zijn herstelsleutel vragen wanneer de opstartconfiguratie verandert. Dus als je ook Windows met BitLocker gebruikt, onderbreek het terwijl je Secure Boot instelt. (Onderbreken is hier voldoende. Omarchy naast Windows installeren is anders: daarvoor moet BitLocker [volledig worden uitgeschakeld](04-dual-boot-install.md#bitlocker).)

Bewaar eerst je 48-cijferige herstelsleutel ergens anders dan op deze computer. Open daarna, voordat je UEFI-instellingen verandert, een terminal als administrator in Windows en voer uit:

```powershell
manage-bde -protectors -disable C: -RebootCount 0
```

Wanneer je er klaar voor bent om BitLocker weer aan te zetten, start Windows dan vanuit het eigen opstartmenu van je computer en voer dit uit in een administratorterminal.

```powershell
manage-bde -protectors -enable C:
```

### Secure Boot uitzetten

1. Als je Windows met BitLocker gebruikt, [onderbreek het](#windows-and-bitlocker) eerst.
2. Herstart in je UEFI-instellingen met `systemctl reboot --firmware-setup` en stel **Secure Boot** in op **Disabled**.
3. Voer terug in Omarchy uit:

   ```bash
   sudo omarchy boot secure disable
   ```

4. Als je BitLocker hebt onderbroken, start je op in Windows en [zet je het weer aan](#windows-and-bitlocker).

### Problemen oplossen

| Probleem | Oplossing |
|---|---|
| De controle noemt DKMS-modules | DKMS-modules zijn drivers die je computer zelf heeft gebouwd, en Secure Boot kan die niet laden. Verwijder het `-dkms`-pakket dat het noemt en de overgebleven map ervan in `/var/lib/dkms`, of vervang het door Omarchys ondertekende versie, zoals `linux-omarchy-nvidia-open` voor `nvidia-open-dkms`. Voer voor Xbox-controllers `omarchy install gaming xbox-controllers` uit. Ondertekende drivers vereisen dat `linux-omarchy` je enige kernel is, en dat die niet wordt uitgesloten van updates. |
| TPM 2.0 ontbreekt | Zet **TPM 2.0** (Intel PTT of AMD fTPM) aan in je UEFI-instellingen. Als er een PCR-bankinstelling is, kies **SHA-256**. |
| IOMMU is niet beschikbaar | Zet **Intel VT-d** of **AMD-Vi** aan in je UEFI-instellingen. |
| `iommu.passthrough=0 missing or overridden` | Voer `sudo omarchy boot rebuild` uit en herstart. |
| Een `immutable`-sleutelfout tijdens inschrijving | Je firmware heeft mogelijk slechts één sleutel gewist. Als je instelt met nieuwe sleutels, gebruik dan de optie die **alle** Secure Boot-sleutels wist. |
| Installatie blijft vragen om de sleutels te wissen, of UEFI biedt alleen **Audit Mode** | Op getroffen Dell-firmware wis je alle Secure Boot-sleutels en selecteer je **Audit Mode** in UEFI. Op XPS 13 DX13260 InsydeH2O-firmware (tabblad _Security_) stel je **Secure Boot** in op **Enabled**, **Select Secure Mode** op **Audit Mode**, daarna onder _Expert Key Management_ stel je **Custom Mode** in op **Enabled** en **Delete all Keys** op **YES**, en accepteer je de bevestigingscode die bij herstart wordt getoond. Handhaving van Secure Boot blijft uit zolang de firmware in Audit Mode staat. Start Omarchy en open _Setup > Security > Secure Boot_. Kies **Re-enroll Secure Boot keys** als dat wordt aangeboden, bevestig daarna **Enable Secure Boot now?** en volg de herstartinstructies van de wizard. |
| `SecureBoot=0` na herstarten | Zet **Secure Boot** aan in je UEFI-instellingen. Stel op ASUS-borden ook **OS Type** in op **Windows UEFI Mode**. |
| Een `extra signature`-fout | Een andere tool, zoals `sbctl sign`, heeft Omarchys opstartbestanden opnieuw ondertekend. Voer `sudo omarchy boot secure status` uit en gebruik `sudo sbctl remove-file <path>` voor elk pad dat op de `sbctl tracking`-regel staat. Als de fout de kernel noemt, installeer hem opnieuw met `sudo pacman -S linux-omarchy`. Als hij de loader noemt, voer `sudo pacman -S systemd-boot-omarchy-signed` uit. Voer daarna `sudo omarchy boot rebuild` uit. Gebruik geen `sbctl sign` op Omarchys bestanden. |
| Factory reset of snapshot-herstel weigert te draaien | [Zet Secure Boot uit](#turn-off-secure-boot) eerst. |
