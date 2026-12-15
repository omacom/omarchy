# Beveiliging

Omarchy neemt beveiliging uiterst serieus. Dit moet een besturingssysteem zijn dat je kunt gebruiken om _Echt Werk_ te doen in de _Echte Wereld_, waar een laptop verliezen niet tot een beveiligingsnoodgeval kan leiden. Standaard, zonder dat je iets hoeft op te zetten:

- **De huidige Omarchy ISO versleutelt je systeem en bestanden.** Het gebruikt LUKS, de standaard Linux-schijfversleuteling. Je schijfwachtwoord beschermt je bestanden als je computer verloren raakt of wordt gestolen. Oudere installaties zijn mogelijk zonder versleuteling opgezet.
- **De firewall staat aan.** Al het binnenkomende verkeer wordt geblokkeerd behalve het beetje dat een thuisnetwerk nodig heeft. Zie [de firewall](#the-firewall).
- **Beveiligingsfixes komen snel binnen.** Arch, de distributie waarop Omarchy is gebouwd, is een rolling distribution, dus een fix voor elke kwetsbaarheid is beschikbaar zodra deze is verpakt. Voer `omarchy update` uit en je hebt hem.
- **Je software komt van een korte lijst met bronnen.** Zie [waar je software vandaan komt](#where-your-software-comes-from).

De rest van dit hoofdstuk gaat over wat je kunt veranderen: je wachtwoorden, wanneer de machine erom vraagt, hoe je een machine doorgeeft, en Secure Boot. Voor inloggen met vingerafdruk en FIDO2, zie [hardware-authenticatie](38-hardware-authentication.md).

## Je wachtwoorden wijzigen

Een versleutelde installatie heeft twee wachtwoorden: één ontgrendelt de schijf bij het opstarten, het andere is voor inloggen en `sudo`. De setup maakt ze gelijk, en _Update > Password_ in het Omarchy-menu (`Super + Space`) wijzigt beide samen, zodat ze gelijk blijven. Het vraagt om het huidige schijfwachtwoord, daarna om het nieuwe, wijzigt dat van de schijf, en stelt daarna je inlogwachtwoord in zodat het overeenkomt.

- Op een machine zonder schijfversleuteling wijzigt het alleen je inlogwachtwoord.
- Als een wijziging wordt onderbroken, voer _Update > Password_ dan opnieuw uit. Het vraagt om het wachtwoord dat de schijf nu ontgrendelt, voltooit de wijziging, en stelt je inlogwachtwoord daarop in.
- Voer `omarchy drive password` uit in een terminal om het wachtwoord van een andere versleutelde schijf te wijzigen.

## sudo zonder wachtwoord

Soms wil je dat `sudo` stopt met vragen, meestal wanneer een AI agent een lange reeks systeemwerk voor je doet. _Setup > Security > Passwordless Sudo_ vraagt hoe lang je toegang wilt toestaan: **15 minuten**, **1 Hour**, **1 Day**, of **Permanently**. Een rood waarschuwingsicoon verschijnt naast de andere indicatoren in de bovenbalk zolang de toegang actief is. Klik erop of voer de opdracht opnieuw uit om de toegang uit te schakelen. Je kunt ook je eigen aantal minuten (van 1 tot 1440) doorgeven met `omarchy security passwordless sudo 30`, of `omarchy security passwordless sudo permanent` gebruiken.

Toegang met een tijdslimiet verloopt automatisch, ook direct na het hervatten uit een slaapstand die over de deadline heen ging. De computer opnieuw opstarten beëindigt deze eerder. Permanente toegang blijft behouden na opnieuw opstarten en blijft ingeschakeld totdat je deze uitschakelt.

Een Omarchy-update kan toegang met een tijdslimiet eerder beëindigen. En als de opdracht een autorisatie- of opruimfout meldt, los die dan op voordat je het opnieuw probeert: een fout betekent niet dat toegang zonder wachtwoord uit staat.

Wees hier nuchter over: zolang dit aan staat, kan alles wat als jouw gebruiker draait alles als root doen zonder dat erom wordt gevraagd. Dat is precies de bedoeling, en het is ook precies het risico.

## Inloggen zonder wachtwoord

Sommige machines moeten opstarten zonder dat er iemand is om het schijfwachtwoord te typen: een machine op afstand, een thuisserver, of een die je aan een agent hebt gegeven. _Setup > Security > Passwordless Login_ plaatst een sleutel die de schijf ontgrendelt in de boot image, zodat de machine direct naar je desktop opstart, voor de **Next boot**, de **Next 3 boots**, of **Always**. Ont waken uit slaapstand stopt ook met vragen om je wachtwoord. Voer het opnieuw uit om het uit te schakelen, wat de sleutel van de schijf verwijdert.

Zolang het aan staat, beschermt de versleuteling de machine niet langer tegen iemand die hem meeneemt: de sleutel reist met hem mee. Zet het alleen aan zolang je het nodig hebt. (Voor installaties zonder toezicht van zulke machines, zie [installaties zonder toezicht](06-unattended-installs.md).)

## SSH-sleutels

Elke computer met een TPM, de beveiligingschip die sinds 2016 in de meeste laptops is ingebouwd, kan een eigen SSH-sleutel hebben, gebonden aan die chip. Er wordt nooit iets geheims tussen je computers gekopieerd, en een laptop verliezen betekent één sleutel verwijderen. Voer `omarchy security ssh key` uit om de openbare sleutel van deze computer te zien. De eerste keer maakt hij er een aan.

De sleutel werkt zonder wachtwoordzin of prompt, en zijn bestand is nutteloos op elke andere machine, dus hij kan niet worden weggekopieerd en elders worden gebruikt. Een programma dat als jou op deze computer draait, kan hem nog steeds gebruiken zolang het draait. TPM-sleutels zijn ECDSA, geen Ed25519, wat GitHub en OpenSSH beide accepteren.

Een computer zonder een TPM, zoals een Apple Silicon Mac, krijgt geen sleutel van Omarchy. Neem je eigen mee, met een wachtwoordzin.

Om de sleutel tussen je computers te gebruiken, log je in met `gh auth login` om Publish en Revoke in het SSH-menu te tonen.

1. Kies _Setup > Security > SSH > Publish SSH Key to GitHub_ op elke computer, of voer `omarchy security ssh publish` uit. Het maakt de sleutel aan als er nog geen is, kopieert hem, en opent de GitHub-pagina om hem toe te voegen. Geef hem de naam van de computer als titel, zodat je ze uit elkaar kunt houden. Dat is ook wat je in staat stelt om `git push` via SSH te doen.
2. Kies op een computer waarop je wilt inloggen _Setup > Security > SSH > Allow SSH Logins_ en kies ervoor om je sleutels van GitHub te halen.
3. Wanneer je een computer toevoegt of buiten gebruik stelt, kies je _Setup > Security > SSH > Sync SSH Keys from GitHub_ (of voer `omarchy security ssh sync` uit) op de computers waarop je inlogt. Het voegt de sindsdien gepubliceerde sleutels toe en verwijdert de sleutels die je van GitHub hebt verwijderd. Sleutels die je met de hand hebt toegevoegd, blijven met rust gelaten. Elk account is vastgepind aan zijn GitHub account ID, dus als iemand anders ooit je gebruikersnaam overneemt, weigert de synchronisatie in plaats van hun sleutels binnen te laten. Synchroniseer na het hernoemen van je eigen account de nieuwe naam.

Om een computer buiten gebruik te stellen, of een die je bent verloren af te sluiten, kies je _Setup > Security > SSH > Revoke SSH Key on GitHub_ (of voer `omarchy security ssh revoke` uit). Het opent de GitHub-pagina met je sleutels en toont de vingerafdruk van deze computer, zodat je de juiste kunt verwijderen, en synchroniseer daarna zoals in stap 3. Als je de laatste sleutel op je GitHub-account verwijdert, weigert de synchronisatie in plaats van je buiten te sluiten, dus verwijder de `github:`-regel ervan met de hand uit `~/.ssh/authorized_keys`.

Als elke sleutel op een gesynchroniseerd account al lokale SSH-beperkingen heeft, legt de synchronisatie zijn GitHub account ID vast in een `# omarchy-ssh-sync`-opmerking in `~/.ssh/authorized_keys`. Verwijder die opmerking om te stoppen met synchroniseren terwijl je je beperkte sleutels behoudt.

GitHub verwijdert sleutels die een jaar lang niet bij hem zijn gebruikt. Een computer die alleen ooit inlogt op je andere computers valt op die manier weg, en de volgende synchronisatie verwijdert zijn toegang.

## SSH agent

Op een computer met een TPM draait Omarchy standaard een SSH agent: de TPM agent, die de sleutel van deze computer bewaart. Andere sleutels die je met `ssh-add` toevoegt, gaan door naar OpenSSH's eigen agent erachter, dus één agent bedient beide, en je typt de wachtwoordzin van een sleutel één keer per login.

Als je eerder de oudere gcr agent hebt opgezet, heeft Omarchy die met rust gelaten. Kies _Setup > Security > SSH > Switch SSH to TPM_ om over te stappen, log daarna uit en weer in. Het maakt de sleutel van deze computer aan, en als `~/.ssh/config` ssh naar gcr stuurt, wijst het die regel naar de TPM agent en bewaart het het oude bestand als `~/.ssh/config.bak`. Voer na elke login `ssh-add path/to/private-key` uit om een sleutel te ontgrendelen die gcr vroeger uit je sleutelring ontgrendelde.

Als je 1Password voor SSH gebruikt, stuurt zijn `IdentityAgent`-regel in `~/.ssh/config` ssh langs de sleutel van deze computer, en `omarchy security ssh key` zegt dat ook. Verwijder die regel om de TPM-sleutel te gebruiken, of behoud beide: `~/.config/systemd/user/ssh-tpm-agent.service.d/10-omarchy.conf` laat zien hoe je de TPM agent ook bij de sleutels van 1Password laat komen.

## De firewall

De firewall staat standaard aan en blokkeert al het binnenkomende verkeer, met een paar uitzonderingen:

| Toegestaan binnenkomend | Waarom |
| --- | --- |
| Port 53317 | [LocalSend](https://localsend.org/) bestanden delen |
| Multicast DNS (port 5353) | Laat printers en andere apparaten op je netwerk elkaar vinden. Het kondigt daar ook de naam van je computer aan. |
| Ping, DHCP, and UPnP discovery | De standaardtoestemmingen van UFW, inclusief het krijgen van een adres van je router |
| DNS queries from Docker containers | Alleen geaccepteerd op het Docker bridge-adres (172.17.0.1), de eigen resolver van de computer, vanuit de private adresbereiken die Docker aan zijn containers geeft |

Nog twee dingen zijn dichtgezet die je misschien open zou verwachten:

- **SSH staat uit** totdat je het aanzet via _Setup > Security > SSH > Allow SSH Logins_, wat je SSH-sleutel autoriseert, inloggen met wachtwoord uitschakelt, en pas daarna poort 22 opent (met snelheidsbeperking tegen brute force). _Stop SSH Logins_ in hetzelfde menu schakelt het weer uit.
- **Docker kan niet per ongeluk poorten naar de wereld openen.** Omarchy gebruikt de [ufw-docker](https://github.com/chaifeng/ufw-docker)-opzet om te voorkomen dat je containers worden blootgesteld.

## Waar je software vandaan komt

Standaard vertrouwt Omarchy alleen op pakketten uit Arch's eigen core/extra/multilib-repositories (die van Arch Linux ARM op ARM-machines) en zijn eigen Omarchy Package Repository. Je kunt software uit de AUR installeren, maar de basisinstallatie doet dat niet. Slechts een paar optionele installaties, zoals de browsers van derden, halen uit de AUR.

De distributie-infrastructuur van Omarchy (de ISO's, de Omarchy-pakketten, de Arch-mirror) wordt gehost op Cloudflare's CDN, achter zijn DDoS-bescherming, wat hem beschikbaar houdt. Alles is ondertekend, zie [ondertekeningssleutels](#signing-keys).

## Een machine doorgeven die je al hebt gebruikt

Als je je machine aan iemand anders overdraagt, hoef je hem niet opnieuw te installeren. Voer _Remove > Factory Reset_ uit in het Omarchy-menu, typ `reset` om te bevestigen, voer je schijfversleutelingswachtwoord in als erom wordt gevraagd, en start opnieuw op.

Dat wist elk gebruikersaccount en alles in `/home`, gooit alle pakketten en systeemwijzigingen weg die je sinds de installatie hebt aangebracht, en wist de identiteit van de machine: netwerkverbindingen, host keys, en alles. Wat terug opstart is de setup wizard van de eerste opstart, klaar voor zijn nieuwe eigenaar om hun eigen naam en een wachtwoord in te voeren, wat ook de schijf ontgrendelt als die versleuteld is.

Drie dingen die je eerst moet weten:

- Het werkt door de baseline [snapshot](48-system-snapshots.md) te herstellen die het installatieprogramma maakt, dus het is alleen beschikbaar op machines die vanaf de Omarchy ISO zijn geïnstalleerd.
- Een factory reset is geen veilige wissing. Op een onversleutelde schijf verwijdert het je bestanden, en op een versleutelde wijzigt het het wachtwoord zonder opnieuw te versleutelen wat er was. Als de gegevens gevoelig waren, gebruik dan de secure erase-procedure van de schijffabrikant voordat je opnieuw installeert en de machine overdraagt.
- Als je Secure Boot hebt aangezet, [zet het dan uit](#turn-off-secure-boot) vóór de reset. Een machine die voor Secure Boot naar systemd-boot is verplaatst, gaat terug naar zijn oorspronkelijke bootloader, dus zijn volgende eigenaar zet Secure Boot vanaf het begin op.

## Ondertekeningssleutels

Elke Omarchy ISO en elk pakket is ondertekend, zodat je kunt controleren dat wat je hebt gedownload is wat Omarchy heeft gepubliceerd. De openbare sleutel voor alle ISO-ondertekeningen en Omarchy repo-pakketten is `40DFB630FF42BCFFB047046CF0134EE680CAC571` ([verifieer op openpgp.org](https://keys.openpgp.org/search?q=pkgs%40omarchy.org)). Het `omarchy/omarchy-keyring`-pakket bevat hem ook, en is de manier waarop een toekomstige sleutelwijziging je machine bereikt.

Je kunt de ondertekening voor elke ISO-release vinden door `.sig` aan zijn URL toe te voegen, zoals `https://iso.omarchy.org/omarchy-x.x.x-x86.iso.sig`, `https://iso.omarchy.org/omarchy-x.x.x-aarch64.iso.sig`, of `https://iso.omarchy.org/omarchy-x.x.x-snapdragon.iso.sig`. De ISO's van de China-editie beginnen in plaats daarvan met `omarchy-cn`, zoals `https://iso.omarchy.cn/omarchy-cn-x.x.x-x86.iso.sig`.

## Secure Boot

Secure Boot laat je computer controleren dat de bootloader (het kleine programma dat Omarchy start) en de kernel ondertekend zijn voordat hij ze start, zodat niets waarmee is geknoeid kan laden bij het opstarten. Je hebt het niet nodig voor alledaags gebruik, maar sommige games wel, zoals [Fortnite](23-gaming.md#fortnite).

Het werkt op de meeste Intel- en AMD-PC's, en op UEFI ARM64-machines met TPM 2.0, ARM SMMU, en de ondertekende ARM64-kernel (`linux-omarchy-efi-signed`, zoals ondersteunde Snapdragon-laptops). Het is niet beschikbaar op Macs, de Raspberry Pi, de Steam Deck, de HP ZBook Ultra G3a 16, of ARM-machines zonder TPM 2.0 of UEFI Secure Boot key management. De ZBook heeft een sleep-workaround nodig die botst met Secure Boot.

De makkelijkste manier om het op te zetten is _Setup > Security > Secure Boot_ in het Omarchy-menu (`Super + Space`), wat je door alles hieronder leidt en na elke herstart opnieuw opent. Als dat menu-item er niet is, is Secure Boot niet beschikbaar op deze installatie. De stappen hieronder zijn hetzelfde, maar dan met de hand gedaan.

Verschillende stappen gebeuren in je UEFI settings, het firmware setup-scherm dat vroeger de BIOS heette. `systemctl reboot --firmware-setup` start er direct opnieuw in op.

### Voordat je begint

Weet wat je opgeeft:

- Sluimerstand werkt niet zolang Secure Boot aan staat.
- Sommige oudere snapshots kunnen niet worden hersteld.

Controleer daarna elk van deze punten:

- **Windows met BitLocker?** [BitLocker onderbreken](#windows-and-bitlocker) voordat je iets in je UEFI settings wijzigt.
- **Up-to-date?** Voer `omarchy update` uit en start opnieuw op als het je daarom vraagt.
- **TPM 2.0 en IOMMU aan?** Zet in je UEFI settings **TPM 2.0** aan, de beveiligingschip in je computer (vaak Intel PTT of AMD fTPM genoemd), en **IOMMU**, wat afschermt wat apparaten in het geheugen kunnen bereiken (Intel VT-d of AMD-Vi).
- **Kun je de Secure Boot keys wissen?** Je UEFI settings moeten je dat laten doen. Sommige laptops, zoals veel Razer Blades, doen dat niet, en kunnen Secure Boot nog niet gebruiken.
- **Nog op Limine met een MBR-schijf?** Voordat Omarchy naar systemd-boot kan overschakelen voor Secure Boot, moet de schijf met je EFI system partition GPT gebruiken. De overschakeling stopt voordat hij wijzigingen aanbrengt als hij MBR (`dos`) vindt.
- **Welke bootloader?** Voer `omarchy boot backend` uit. Als het `limine` zegt, moet je het menu gebruiken in plaats van de stappen hieronder, omdat het je computer eerst naar systemd-boot verplaatst, de bootloader die Secure Boot nodig heeft. Dat kost twee herstarts en kan niet ongedaan worden gemaakt. De verplaatsing verwijdert je oudere snapshots, en Windows kan van het boot menu verdwijnen, dus zorg ervoor dat het eigen boot menu van je computer Windows kan starten voordat je begint.

### Secure Boot aanzetten

1. Controleer of je computer er klaar voor is.

   ```bash
   sudo omarchy boot secure --check
   ```

   Als het niets print, ben je er klaar voor. Als het een probleem meldt, los het dan op (zie [Probleemoplossing](#troubleshooting)) en voer de controle opnieuw uit.

2. Als je Omarchy Secure Boot al hebt opgezet en zijn sleutels hebt behouden, of je je sleutels met `sbctl` beheert, sla dan over naar stap 3. Als je op andere aangepaste Secure Boot keys vertrouwt, stop hier dan en overleg met degene die die sleutels beheert. Ze wissen kan verhinderen dat een ander besturingssysteem opstart. Start anders opnieuw op in je UEFI settings met `systemctl reboot --firmware-setup`, wis alle Secure Boot keys zoals in de tabel hieronder getoond, sla daarna op en sluit af.

3. Schrijf terug in Omarchy de Secure Boot keys in:

   ```bash
   sudo omarchy boot secure enable
   ```

   Op de Snapdragon X2 HP OmniBook Ultra 14 start je direct opnieuw op in de UEFI settings met `systemctl reboot --firmware-setup` en stel je **Secure Boot** in op **Enabled** voordat je Omarchy opstart. Bij de eerste opstart direct na **Clear All Secure Boot Keys** kan HP firmware nieuw ingeschreven sleutels eenmaal wissen (zelfs wanneer je UEFI direct binnengaat); als UEFI nog steeds **Platform Key: Not Enrolled** toont, sluit dan af zonder op te slaan, schrijf je nog een keer in, en schakel daarna **Secure Boot** in UEFI in. Start op andere modellen normaal opnieuw op.

4. De meeste computers schakelen Secure Boot hierna vanzelf in. Als die van jou dat niet doet, zet hem dan aan in je UEFI settings. Stel op ASUS-moederborden ook **OS Type** in op **Windows UEFI Mode**.

5. Controleer dat het werkt. Elke regel moet `PASS` zeggen:

   ```bash
   sudo omarchy boot secure status
   ```

6. Als je BitLocker hebt onderbroken, start dan op in Windows en [zet het weer aan](#windows-and-bitlocker).

### Secure Boot keys wissen

Kies de optie die **alle** sleutels wist. Kies niet **Restore Factory Keys**, **Reset All Keys**, of **Reset BIOS Defaults**. Menunamen verschillen per model, dus raadpleeg de handleiding van je computer als je het niet kunt vinden.

| Merk | Waar je het vindt |
|---|---|
| **Dell / Alienware** | _Boot Configuration > Secure Boot > Expert Key Management_: schakel **Custom Mode** in, daarna **Delete All Keys**. Laat Custom Mode aan staan. Op modellen met een InsydeH2O _Security_-menu (zoals de XPS 13 DX13260), stel **Secure Boot** in op **Enabled**, **Select Secure Mode** op **Audit Mode**, schakel daarna onder _Expert Key Management_ **Custom Mode** in en stel **Delete all Keys** in op **YES**; accepteer elke bevestigingscode die bij het opnieuw opstarten wordt getoond. Zie [Probleemoplossing](#troubleshooting). Als het scherm daarna bij het opstarten zwart blijft op een desktop met een grafische kaart, steek de monitor dan in plaats daarvan in het moederbord. |
| **Lenovo / ThinkPad** | _Security > Secure Boot_: **Clear All Secure Boot Keys**. Op sommige modellen wist **Reset to Setup Mode** ze niet allemaal. |
| **ASUS** | _Boot > Secure Boot_: stel **Secure Boot Mode** in op **Custom**, daarna _Key Management > Clear Secure Boot Keys_. |
| **MSI** | _Settings > Security > Secure Boot_: stel **Secure Boot Mode** in op **Custom**, schakel **Provision Factory Default Keys** uit, daarna _Key Management > Delete All Secure Boot Variables_. |
| **Gigabyte / AORUS** | _Boot > Secure Boot_: stel **Secure Boot Mode** in op **Custom**, daarna _Key Management > Reset to Setup Mode_. Antwoord nee als het aanbiedt om te **Reset without saving**. |
| **ASRock** | _Security > Secure Boot_: stel **Secure Boot Mode** in op **Custom**, daarna _Key Management > Clear Secure Boot Keys_. |
| **HP / OMEN** | _Security > Secure Boot Configuration_ (of _Boot Options_ op OmniBook): **Clear All Secure Boot Keys**, bevestig daarna wanneer je opnieuw opstart. |
| **Framework** | _Security > Secure Boot > Erase all Secure Boot Settings_. Laat **Enforce Secure Boot** aan staan. |

### Windows en BitLocker

BitLocker is de schijfversleuteling van Windows, en het kan om zijn herstelsleutel vragen wanneer de opstartopzet verandert. Dus als je ook Windows met BitLocker gebruikt, onderbreek het dan terwijl je Secure Boot opzet. (Onderbreken is hier genoeg. Omarchy naast Windows installeren is anders: daarvoor moet BitLocker [volledig worden uitgeschakeld](04-dual-boot-install.md#bitlocker).)

Bewaar eerst je 48-cijferige herstelsleutel ergens anders dan op deze computer. Open daarna, voordat je UEFI settings wijzigt, een terminal als administrator in Windows en voer uit:

```powershell
manage-bde -protectors -disable C: -RebootCount 0
```

Wanneer je er klaar voor bent om BitLocker weer aan te zetten, start Windows dan vanuit het eigen boot menu van je computer en voer dit uit in een administratorterminal.

```powershell
manage-bde -protectors -enable C:
```

### Secure Boot uitzetten

1. Als je Windows met BitLocker gebruikt, [onderbreek het](#windows-and-bitlocker) dan eerst.
2. Start opnieuw op in je UEFI settings met `systemctl reboot --firmware-setup` en stel **Secure Boot** in op **Disabled**.
3. Voer terug in Omarchy uit:

   ```bash
   sudo omarchy boot secure disable
   ```

4. Als je BitLocker hebt onderbroken, start dan op in Windows en [zet het weer aan](#windows-and-bitlocker).

### Probleemoplossing

| Probleem | Oplossing |
|---|---|
| De controle vermeldt DKMS modules | DKMS modules zijn drivers die je computer zelf heeft gebouwd, en Secure Boot kan die niet laden. Verwijder het `-dkms`-pakket dat het noemt en zijn achtergebleven map in `/var/lib/dkms`, of vervang het door de ondertekende versie van Omarchy, zoals `linux-omarchy-nvidia-open` voor `nvidia-open-dkms`. Voer voor Xbox-controllers `omarchy install gaming xbox-controllers` uit. Ondertekende drivers vereisen dat `linux-omarchy` je enige kernel is, en niet wordt tegengehouden van updates. |
| TPM 2.0 ontbreekt | Zet **TPM 2.0** (Intel PTT of AMD fTPM) aan in je UEFI settings. Als er een PCR bank-instelling is, kies dan **SHA-256**. |
| IOMMU is niet beschikbaar | Zet **Intel VT-d** of **AMD-Vi** aan in je UEFI settings. |
| `iommu.passthrough=0 missing or overridden` | Voer `sudo omarchy boot rebuild` uit en start opnieuw op. |
| Een `immutable` key-fout tijdens het inschrijven | Je firmware heeft mogelijk slechts één sleutel gewist. Als je met nieuwe sleutels opzet, gebruik dan de optie die **alle** Secure Boot keys wist. |
| De setup blijft je vragen om de sleutels te wissen, of de UEFI biedt alleen **Audit Mode** | Wis op getroffen Dell firmware alle Secure Boot keys en selecteer **Audit Mode** in UEFI. Op XPS 13 DX13260 InsydeH2O firmware (tabblad _Security_), stel **Secure Boot** in op **Enabled**, **Select Secure Mode** op **Audit Mode**, stel daarna onder _Expert Key Management_ **Custom Mode** in op **Enabled** en **Delete all Keys** op **YES**, en accepteer de bevestigingscode die bij het opnieuw opstarten wordt getoond. De handhaving van Secure Boot blijft uit zolang de firmware in Audit Mode staat. Start Omarchy op en open _Setup > Security > Secure Boot_. Kies **Re-enroll Secure Boot keys** als dat wordt aangeboden, bevestig daarna **Enable Secure Boot now?** en volg de herstartinstructies van de wizard. |
| `SecureBoot=0` na opnieuw opstarten | Zet **Secure Boot** aan in je UEFI settings. Stel op ASUS-moederborden ook **OS Type** in op **Windows UEFI Mode**. |
| Een `extra signature`-fout | Een ander hulpmiddel, zoals `sbctl sign`, heeft de bootbestanden van Omarchy opnieuw ondertekend. Voer `sudo omarchy boot secure status` uit en gebruik `sudo sbctl remove-file <path>` voor elk pad dat op de `sbctl tracking`-regel staat. Als de fout de kernel noemt, installeer hem dan opnieuw met `sudo pacman -S linux-omarchy`. Als hij de loader noemt, voer dan `sudo pacman -S systemd-boot-omarchy-signed` uit. Voer daarna `sudo omarchy boot rebuild` uit. Gebruik `sbctl sign` niet op de bestanden van Omarchy. |
| Factory reset of snapshot restore weigert te draaien | [Zet Secure Boot uit](#turn-off-secure-boot) eerst. |
