# Beveiliging

Omarchy neemt beveiliging extreem serieus. Dit is bedoeld als een besturingssysteem waarmee je _Real Work_ kunt doen in de _Real World_, waar het verliezen van een laptop geen beveiligingsnoodgeval mag worden. Direct uit de doos, zonder dat je iets hoeft in te stellen:

- **De huidige Omarchy ISO versleutelt je systeem en bestanden.** Het gebruikt LUKS, de standaard Linux-schijfversleuteling. Je schijfwachtwoord beschermt je bestanden als je computer verloren raakt of wordt gestolen. Oudere installaties zijn mogelijk zonder versleuteling opgezet.
- **De firewall staat aan.** Al het inkomende verkeer wordt geblokkeerd, behalve het beetje dat een thuisnetwerk nodig heeft. Zie [de firewall](#the-firewall).
- **Beveiligingsfixes komen snel binnen.** Arch, de distributie waarop Omarchy is gebouwd, is een rolling distribution, dus een fix voor een kwetsbaarheid is beschikbaar zodra deze is verpakt. Voer `omarchy update` uit en je hebt hem.
- **Je software komt van een korte lijst met bronnen.** Zie [waar je software vandaan komt](#where-your-software-comes-from).

De rest van dit hoofdstuk gaat over wat je kunt veranderen: je wachtwoorden, wanneer de machine erom vraagt, hoe je een machine doorgeeft en Secure Boot. Voor inloggen met vingerafdruk en FIDO2, zie [hardware-authenticatie](38-hardware-authentication.md).

## Je wachtwoorden wijzigen

Een versleutelde installatie heeft twee wachtwoorden: het ene ontgrendelt de schijf bij het opstarten, het andere is voor inloggen en `sudo`. De setup maakt ze hetzelfde, en _Update > Password_ in het Omarchy-menu (`Super + Space`) wijzigt beide tegelijk, zodat ze hetzelfde blijven. Het vraagt om het huidige schijfwachtwoord, dan om het nieuwe, wijzigt dat van de schijf en stelt vervolgens je inlogwachtwoord in zodat het overeenkomt.

- Op een machine zonder schijfversleuteling wijzigt het alleen je inlogwachtwoord.
- Als een wijziging wordt onderbroken, voer _Update > Password_ opnieuw uit. Het vraagt om het wachtwoord dat de schijf nu ontgrendelt, voltooit de wijziging en stelt je inlogwachtwoord daarop in.
- Om het wachtwoord van een andere versleutelde schijf te wijzigen, voer `omarchy drive password` uit in een terminal.

## Sudo zonder wachtwoord

Soms wil je dat `sudo` stopt met vragen, meestal wanneer een AI-agent een lange reeks systeemwerk voor je doet. _Setup > Security > Passwordless Sudo_ vraagt hoe lang je toegang wilt toestaan: **15 minuten**, **1 uur**, **1 dag** of **Permanent**. Er verschijnt een rood waarschuwingsicoon naast de andere indicatoren in de bovenste balk zolang de toegang actief is. Klik erop of voer de opdracht opnieuw uit om de toegang uit te schakelen. Je kunt ook je eigen aantal minuten (van 1 tot 1440) doorgeven met `omarchy security passwordless sudo 30`, of `omarchy security passwordless sudo permanent` gebruiken.

Getimede toegang verloopt automatisch, ook onmiddellijk na het hervatten uit een slaapstand die de deadline is gepasseerd. De computer opnieuw opstarten beëindigt het vroegtijdig. Permanente toegang overleeft herstarts en blijft ingeschakeld totdat je hem uitschakelt.

Een Omarchy-update kan getimede toegang vroegtijdig beëindigen. En als de opdracht een autorisatie- of opruimfout meldt, los deze dan op voordat je het opnieuw probeert: een fout betekent niet dat toegang zonder wachtwoord uit staat.

Wees hier nuchter over: zolang het aan staat, kan alles wat als jouw gebruiker draait alles als root doen zonder dat erom wordt gevraagd. Dat is precies de bedoeling, en ook precies het risico.

## Inloggen zonder wachtwoord

Sommige machines moeten opstarten zonder dat er iemand is om het schijfwachtwoord te typen: een machine op afstand, een thuisserver of een die je aan een agent hebt overhandigd. _Setup > Security > Passwordless Login_ plaatst een sleutel die de schijf ontgrendelt in het opstartimage, zodat de machine direct naar je bureaublad opstart, voor de **Volgende opstart**, de **Volgende 3 opstarten** of **Altijd**. Ontwaakt hij uit de slaapstand, dan stopt hij ook met vragen om je wachtwoord. Voer het opnieuw uit om het uit te schakelen, wat de sleutel van de schijf verwijdert.

Zolang het aan staat, beschermt de versleuteling de machine niet langer tegen iemand die hem meeneemt: de sleutel reist met hem mee. Schakel het alleen in zolang je het nodig hebt. (Voor installaties van zulke machines zonder toezicht, zie [installaties zonder toezicht](06-unattended-installs.md).)

## SSH-sleutels

Elke computer met een TPM, de beveiligingschip die sinds 2016 in de meeste laptops is ingebouwd, kan een eigen SSH-sleutel hebben, gebonden aan die chip. Er wordt nooit iets geheims tussen je computers gekopieerd, en een laptop verliezen betekent één sleutel verwijderen. Voer `omarchy security ssh key` uit om de openbare sleutel van deze computer te zien. De eerste keer maakt hij er een aan.

De sleutel werkt zonder wachtwoordzin of prompt, en het bestand ervan is nutteloos op elke andere machine, dus hij kan niet worden weggekopieerd en elders worden gebruikt. Een programma dat als jou op deze computer draait, kan hem nog steeds gebruiken zolang het draait. TPM-sleutels zijn ECDSA, geen Ed25519, wat zowel GitHub als OpenSSH accepteert.

Een computer zonder TPM, zoals een Apple Silicon Mac, krijgt geen sleutel van Omarchy. Neem je eigen mee, met een wachtwoordzin.

Om de sleutel tussen je computers te gebruiken, log je in met `gh auth login` om Publish en Revoke in het SSH-menu te tonen.

1. Kies _Setup > Security > SSH > Publish SSH Key to GitHub_ op elke computer, of voer `omarchy security ssh publish` uit. Het maakt de sleutel aan als er nog geen is, kopieert hem en opent de pagina van GitHub om hem toe te voegen. Geef hem als titel de naam van de computer, zodat je ze uit elkaar kunt houden. Dat is ook wat je in staat stelt om `git push` via SSH uit te voeren.
2. Op een computer waarop je wilt inloggen, kies _Setup > Security > SSH > Allow SSH Logins_ en kies ervoor om je sleutels van GitHub te halen.
3. Wanneer je een computer toevoegt of buiten gebruik stelt, kies _Setup > Security > SSH > Sync SSH Keys from GitHub_ (of voer `omarchy security ssh sync` uit) op de computers waarop je inlogt. Het voegt de sleutels toe die sindsdien zijn gepubliceerd en verwijdert de sleutels die je van GitHub hebt verwijderd. Sleutels die je met de hand hebt toegevoegd, blijven met rust gelaten. Elk account is vastgepind aan het GitHub-account-ID, dus als iemand anders ooit je gebruikersnaam overneemt, weigert de synchronisatie in plaats van hun sleutels binnen te laten. Synchroniseer na het hernoemen van je eigen account de nieuwe naam.

Om een computer buiten gebruik te stellen, of een die je bent kwijtgeraakt af te sluiten, kies _Setup > Security > SSH > Revoke SSH Key on GitHub_ (of voer `omarchy security ssh revoke` uit). Het opent de pagina van GitHub met je sleutels en toont de vingerafdruk van deze computer, zodat je de juiste kunt verwijderen, en synchroniseer vervolgens zoals in stap 3. Als je de laatste sleutel op je GitHub-account verwijdert, weigert de synchronisatie in plaats van je buiten te sluiten, dus verwijder de `github:`-regel ervan met de hand uit `~/.ssh/authorized_keys`.

Als elke sleutel op een gesynchroniseerd account al lokale SSH-beperkingen heeft, registreert de synchronisatie het GitHub-account-ID ervan in een `# omarchy-ssh-sync`-opmerking in `~/.ssh/authorized_keys`. Verwijder die opmerking om te stoppen met synchroniseren terwijl je je beperkte sleutels behoudt.

GitHub verwijdert sleutels die een jaar lang niet bij hem zijn gebruikt. Een computer die alleen ooit inlogt op je andere computers, valt op die manier af, en de volgende synchronisatie verwijdert zijn toegang.

## SSH-agent

Op een computer met een TPM draait Omarchy direct uit de doos een SSH-agent: de TPM-agent, die de sleutel van deze computer vasthoudt. Andere sleutels die je toevoegt met `ssh-add` gaan naar de eigen agent van OpenSSH erachter, zodat één agent beide bedient en je de wachtwoordzin van een sleutel één keer per login typt.

Als je eerder de oudere gcr-agent hebt opgezet, heeft Omarchy die met rust gelaten. Kies _Setup > Security > SSH > Switch SSH to TPM_ om over te stappen, en log dan uit en weer in. Het maakt de sleutel van deze computer aan, en als `~/.ssh/config` ssh naar gcr stuurt, wijst het die regel naar de TPM-agent en bewaart het het oude bestand als `~/.ssh/config.bak`. Voer `ssh-add path/to/private-key` uit na elke login om een sleutel te ontgrendelen die gcr vroeger vanuit je sleutelring ontgrendelde.

Als je 1Password gebruikt voor SSH, stuurt de `IdentityAgent`-regel ervan in `~/.ssh/config` ssh langs de sleutel van deze computer, en `omarchy security ssh key` zegt dat. Verwijder die regel om de TPM-sleutel te gebruiken, of behoud beide: `~/.config/systemd/user/ssh-tpm-agent.service.d/10-omarchy.conf` laat zien hoe je de TPM-agent ook de sleutels van 1Password kunt laten bereiken.

## De firewall

De firewall staat standaard aan en blokkeert al het inkomende verkeer, met een paar uitzonderingen:

| Toegestaan inkomend | Waarom |
| --- | --- |
| Port 53317 | [LocalSend](https://localsend.org/) bestanden delen |
| Multicast DNS (port 5353) | Laat printers en andere apparaten op je netwerk elkaar vinden. Het kondigt daar ook de naam van je computer aan. |
| Ping, DHCP, and UPnP discovery | De standaardtoestemmingen van UFW, inclusief het krijgen van een adres van je router |
| DNS queries from Docker containers | Alleen geaccepteerd op het Docker bridge address (172.17.0.1), de eigen resolver van de computer, vanuit de private address ranges die Docker aan zijn containers geeft |

Nog twee dingen zijn afgesloten waarvan je misschien zou verwachten dat ze open staan:

- **SSH staat uit** totdat je het inschakelt via _Setup > Security > SSH > Allow SSH Logins_, wat je SSH-sleutel autoriseert, inloggen met wachtwoord uitschakelt en pas dan port 22 opent (snelheidsbeperkt tegen brute force). _Stop SSH Logins_ in hetzelfde menu schakelt het weer uit.
- **Docker kan niet per ongeluk poorten naar de wereld openen.** Omarchy gebruikt de [ufw-docker](https://github.com/chaifeng/ufw-docker)-setup om te voorkomen dat je containers worden blootgesteld.

## Waar je software vandaan komt

Standaard vertrouwt Omarchy alleen op pakketten uit de eigen core/extra/multilib repositories van Arch (die van Arch Linux ARM op ARM-machines) en zijn eigen Omarchy Package Repository. Je kunt software uit de AUR installeren, maar de basisinstallatie doet dat niet. Slechts een paar optionele installaties, zoals de browsers van derden, halen uit de AUR.

De distributie-infrastructuur van Omarchy (de ISOs, de Omarchy-pakketten, de Arch-mirror) wordt gehost op het CDN van Cloudflare, achter zijn DDoS-bescherming, die het beschikbaar houdt. Alles is ondertekend, zie [ondertekeningssleutels](#signing-keys).

## Een machine doorgeven die je al hebt gebruikt

Als je je machine aan iemand anders overhandigt, hoef je hem niet opnieuw te installeren. Voer _Remove > Factory Reset_ uit in het Omarchy-menu, typ `reset` om te bevestigen, voer je schijfversleutelingswachtwoord in als erom wordt gevraagd en start opnieuw op.

Dat wist elk gebruikersaccount en alles in `/home`, gooit alle pakketten en systeemwijzigingen weg die je sinds de installatie hebt aangebracht en wist de identiteit van de machine: netwerkverbindingen, host keys en alles. Wat terugkomt is de setup wizard van de eerste opstart, klaar voor de nieuwe eigenaar om de eigen naam en een wachtwoord in te voeren, wat ook de schijf ontgrendelt als deze is versleuteld.

Drie dingen om eerst te weten:

- Het werkt door de baseline [snapshot](48-system-snapshots.md) te herstellen die het installatieprogramma maakt, dus het is alleen beschikbaar op machines die zijn geïnstalleerd vanaf de Omarchy ISO.
- Factory reset is geen veilige verwijdering. Op een onversleutelde schijf verwijdert het je bestanden, en op een versleutelde wijzigt het het wachtwoord zonder opnieuw te versleutelen wat er was. Als de gegevens gevoelig waren, gebruik dan de secure erase procedure van de fabrikant van de schijf voordat je opnieuw installeert en de machine overhandigt.
- Als je Secure Boot hebt ingeschakeld, [schakel dat dan uit](#turn-off-secure-boot) vóór de reset. Een machine die voor Secure Boot is verplaatst naar systemd-boot gaat terug naar zijn oorspronkelijke bootloader, zodat de volgende eigenaar Secure Boot vanaf het begin instelt.

## Ondertekeningssleutels

Elke Omarchy ISO en elk pakket is ondertekend, zodat je kunt controleren dat wat je hebt gedownload is wat Omarchy heeft gepubliceerd. De openbare sleutel voor alle ISO-handtekeningen en pakketten uit de Omarchy repo is `40DFB630FF42BCFFB047046CF0134EE680CAC571` ([verifieer bij openpgp.org](https://keys.openpgp.org/search?q=pkgs%40omarchy.org)). Het `omarchy/omarchy-keyring`-pakket bevat hem ook, en is hoe een eventuele toekomstige sleutelwijziging je machine bereikt.

Je kunt de handtekening voor elke ISO-release vinden door `.sig` aan zijn URL toe te voegen, zoals `https://iso.omarchy.org/omarchy-x.x.x-x86.iso.sig`, `https://iso.omarchy.org/omarchy-x.x.x-aarch64.iso.sig` of `https://iso.omarchy.org/omarchy-x.x.x-snapdragon.iso.sig`. De ISOs van de China edition beginnen in plaats daarvan met `omarchy-cn`, zoals `https://iso.omarchy.cn/omarchy-cn-x.x.x-x86.iso.sig`.

## Secure Boot

Secure Boot zorgt ervoor dat je computer controleert of de bootloader (het kleine programma dat Omarchy start) en de kernel zijn ondertekend voordat hij ze start, zodat niets waarmee is geknoeid bij het opstarten kan laden. Je hebt het niet nodig voor alledaags gebruik, maar sommige games wel, zoals [Fortnite](23-gaming.md#fortnite).

Het werkt op de meeste Intel en AMD PCs, en op UEFI ARM64-machines met TPM 2.0, ARM SMMU en de ondertekende ARM64-kernel (`linux-omarchy-efi-signed`, zoals ondersteunde Snapdragon-laptops). Het is niet beschikbaar op Macs, de Raspberry Pi, de Steam Deck, de HP ZBook Ultra G3a 16 of ARM-machines zonder TPM 2.0 of UEFI Secure Boot key management. De ZBook heeft een sleep workaround nodig die botst met Secure Boot.

De eenvoudigste manier om het in te stellen is _Setup > Security > Secure Boot_ in het Omarchy-menu (`Super + Space`), dat je door alles hieronder loodst en na elke herstart opnieuw opent. Als dat menu-item er niet is, is Secure Boot niet beschikbaar op deze installatie. De onderstaande stappen zijn hetzelfde, maar dan met de hand gedaan.

Verschillende stappen vinden plaats in je UEFI settings, het firmware setup screen dat vroeger de BIOS werd genoemd. `systemctl reboot --firmware-setup` start er direct in op.

### Voordat je begint

Weet wat je opgeeft:

- Hibernatie werkt niet zolang Secure Boot aan staat.
- Sommige oudere snapshots kunnen niet worden hersteld.

Controleer vervolgens elk van deze:

- **Windows met BitLocker?** [BitLocker onderbreken](#windows-and-bitlocker) voordat je iets in je UEFI settings wijzigt.
- **Up-to-date?** Voer `omarchy update` uit en start opnieuw op als hij je dat vraagt.
- **TPM 2.0 en IOMMU aan?** Schakel in je UEFI settings **TPM 2.0** in, de beveiligingschip in je computer (vaak Intel PTT of AMD fTPM genoemd), en **IOMMU**, dat afschermt wat apparaten in het geheugen kunnen bereiken (Intel VT-d of AMD-Vi).
- **Kun je de Secure Boot-sleutels wissen?** Je UEFI settings moeten je dat toestaan. Sommige laptops, zoals veel Razer Blades, doen dat niet en kunnen Secure Boot nog niet gebruiken.
- **Nog steeds op Limine met een MBR-disk?** Voordat Omarchy voor Secure Boot kan overschakelen naar systemd-boot, moet de schijf die je EFI system partition bevat GPT gebruiken. De overschakeling stopt voordat er wijzigingen worden aangebracht als hij MBR (`dos`) vindt.
- **Welke bootloader?** Voer `omarchy boot backend` uit. Als hij `limine` zegt, moet je het menu gebruiken in plaats van de onderstaande stappen, omdat hij je computer eerst verplaatst naar systemd-boot, de bootloader die Secure Boot nodig heeft. Dat vergt twee herstarts en kan niet ongedaan worden gemaakt. De verplaatsing verwijdert je oudere snapshots, en Windows kan uit het opstartmenu vallen, dus zorg ervoor dat het eigen opstartmenu van je computer Windows kan starten voordat je begint.

### Secure Boot inschakelen

1. Controleer of je computer er klaar voor is.

   ```bash
   sudo omarchy boot secure --check
   ```

   Als hij niets afdrukt, ben je er klaar voor. Als hij een probleem meldt, los het op (zie [Probleemoplossing](#troubleshooting)) en voer de controle opnieuw uit.

2. Als je Omarchy Secure Boot al hebt ingesteld en zijn sleutels hebt behouden, of als je je sleutels beheert met `sbctl`, sla dan over naar stap 3. Als je vertrouwt op andere aangepaste Secure Boot-sleutels, stop hier en overleg met wie die sleutels beheert. Ze wissen kan verhinderen dat een ander besturingssysteem opstart. Start anders opnieuw op in je UEFI settings met `systemctl reboot --firmware-setup`, wis alle Secure Boot-sleutels zoals in de tabel hieronder wordt getoond, en sla vervolgens op en sluit af.

3. Terug in Omarchy, registreer de Secure Boot-sleutels:

   ```bash
   sudo omarchy boot secure enable
   ```

   Op de Snapdragon X2 HP OmniBook Ultra 14, start direct opnieuw op in de UEFI settings met `systemctl reboot --firmware-setup` en stel **Secure Boot** in op **Enabled** voordat je Omarchy opstart. Bij de eerste opstart onmiddellijk na **Clear All Secure Boot Keys** kan HP firmware nieuw geregistreerde sleutels één keer wissen (zelfs wanneer je UEFI direct binnengaat); als UEFI nog steeds **Platform Key: Not Enrolled** toont, sluit dan af zonder op te slaan, registreer nog een keer en schakel vervolgens **Secure Boot** in UEFI in. Op andere modellen, start normaal opnieuw op.

4. De meeste computers schakelen Secure Boot hierna vanzelf in. Als die van jou dat niet doet, schakel het in in je UEFI settings. Stel op ASUS boards ook **OS Type** in op **Windows UEFI Mode**.

5. Controleer of het werkt. Elke regel moet `PASS` zeggen:

   ```bash
   sudo omarchy boot secure status
   ```

6. Als je BitLocker hebt onderbroken, start op in Windows en [schakel het weer in](#windows-and-bitlocker).

### Secure Boot-sleutels wissen

Kies de optie die **alle** sleutels wist. Kies niet **Restore Factory Keys**, **Reset All Keys** of **Reset BIOS Defaults**. Menunamen verschillen per model, dus raadpleeg de handleiding van je computer als je het niet kunt vinden.

| Brand | Where to find it |
|---|---|
| **Dell / Alienware** | _Boot Configuration > Secure Boot > Expert Key Management_: schakel **Custom Mode** in, vervolgens **Delete All Keys**. Laat Custom Mode aan. Als het scherm daarna zwart blijft bij het opstarten op een desktop met een graphics card, sluit de monitor dan in plaats daarvan aan op het motherboard. |
| **Lenovo / ThinkPad** | _Security > Secure Boot_: **Clear All Secure Boot Keys**. Op sommige modellen wist **Reset to Setup Mode** ze niet allemaal. |
| **ASUS** | _Boot > Secure Boot_: stel **Secure Boot Mode** in op **Custom**, vervolgens _Key Management > Clear Secure Boot Keys_. |
| **MSI** | _Settings > Security > Secure Boot_: stel **Secure Boot Mode** in op **Custom**, schakel **Provision Factory Default Keys** uit, vervolgens _Key Management > Delete All Secure Boot Variables_. |
| **Gigabyte / AORUS** | _Boot > Secure Boot_: stel **Secure Boot Mode** in op **Custom**, vervolgens _Key Management > Reset to Setup Mode_. Antwoord nee als hij aanbiedt om **Reset without saving** te doen. |
| **ASRock** | _Security > Secure Boot_: stel **Secure Boot Mode** in op **Custom**, vervolgens _Key Management > Clear Secure Boot Keys_. |
| **HP / OMEN** | _Security > Secure Boot Configuration_ (of _Boot Options_ op OmniBook): **Clear All Secure Boot Keys**, en bevestig vervolgens wanneer je opnieuw opstart. |
| **Framework** | _Security > Secure Boot > Erase all Secure Boot Settings_. Laat **Enforce Secure Boot** aan. |

### Windows en BitLocker

BitLocker is de schijfversleuteling van Windows, en hij kan om zijn recovery key vragen wanneer de opstartsetup verandert. Dus als je ook Windows met BitLocker gebruikt, onderbreek hem dan terwijl je Secure Boot instelt. (Onderbreken is hier voldoende. Omarchy naast Windows installeren is anders: daarvoor moet BitLocker [volledig worden uitgeschakeld](04-dual-boot-install.md#bitlocker).)

Bewaar eerst je 48-cijferige recovery key ergens anders dan op deze computer. Open vervolgens, voordat je UEFI settings wijzigt, een terminal als administrator in Windows en voer uit:

```powershell
manage-bde -protectors -disable C: -RebootCount 0
```

Wanneer je klaar bent om BitLocker weer in te schakelen, start Windows vanuit het eigen opstartmenu van je computer en voer dit uit in een administrator terminal.

```powershell
manage-bde -protectors -enable C:
```

### Secure Boot uitschakelen

1. Als je Windows met BitLocker gebruikt, [onderbreek hem dan](#windows-and-bitlocker) eerst.
2. Start opnieuw op in je UEFI settings met `systemctl reboot --firmware-setup` en stel **Secure Boot** in op **Disabled**.
3. Terug in Omarchy, voer uit:

   ```bash
   sudo omarchy boot secure disable
   ```

4. Als je BitLocker hebt onderbroken, start op in Windows en [schakel het weer in](#windows-and-bitlocker).

### Probleemoplossing

| Probleem | Oplossing |
|---|---|
| The check mentions DKMS modules | DKMS modules zijn drivers die je computer zelf heeft gebouwd, en Secure Boot kan die niet laden. Verwijder het `-dkms`-pakket dat hij noemt en de overgebleven map ervan in `/var/lib/dkms`, of vervang het door de ondertekende versie van Omarchy, zoals `linux-omarchy-nvidia-open` voor `nvidia-open-dkms`. Voor Xbox controllers, voer `omarchy install gaming xbox-controllers` uit. Ondertekende drivers hebben nodig dat `linux-omarchy` je enige kernel is, en niet wordt tegengehouden van updates. |
| TPM 2.0 is missing | Schakel **TPM 2.0** (Intel PTT of AMD fTPM) in in je UEFI settings. Als er een PCR bank setting is, kies **SHA-256**. |
| IOMMU is unavailable | Schakel **Intel VT-d** of **AMD-Vi** in in je UEFI settings. |
| `iommu.passthrough=0 missing or overridden` | Voer `sudo omarchy boot rebuild` uit en start opnieuw op. |
| An `immutable` key error during enrollment | Je firmware heeft mogelijk slechts één sleutel gewist. Als je instelt met nieuwe sleutels, gebruik de optie die **alle** Secure Boot-sleutels wist. |
| `SecureBoot=0` after rebooting | Schakel **Secure Boot** in in je UEFI settings. Stel op ASUS boards ook **OS Type** in op **Windows UEFI Mode**. |
| An `extra signature` error | Een ander programma, zoals `sbctl sign`, heeft de opstartbestanden van Omarchy opnieuw ondertekend. Voer `sudo omarchy boot secure status` uit en gebruik `sudo sbctl remove-file <path>` voor elk pad dat wordt vermeld op de `sbctl tracking`-regel. Als de fout de kernel noemt, herinstalleer hem met `sudo pacman -S linux-omarchy`. Als hij de loader noemt, voer `sudo pacman -S systemd-boot-omarchy-signed` uit. Voer vervolgens `sudo omarchy boot rebuild` uit. Gebruik `sbctl sign` niet op de bestanden van Omarchy. |
| Factory reset or snapshot restore refuses to run | [Secure Boot uitschakelen](#turn-off-secure-boot) eerst. |
