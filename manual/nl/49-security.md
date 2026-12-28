# Beveiliging

Omarchy neemt beveiliging extreem serieus. Dit is bedoeld als een besturingssysteem waarmee je _Echt Werk_ kunt doen in de _Echte Wereld_, waar het kwijtraken van een laptop geen beveiligingsnoodgeval mag veroorzaken. Direct uit de doos, zonder dat je iets hoeft in te stellen:

- **De huidige Omarchy ISO versleutelt je systeem en bestanden.** Hij gebruikt LUKS, de standaard Linux-schijfversleuteling. Je schijfwachtwoord beschermt je bestanden als je computer kwijtraakt of wordt gestolen. Oudere installaties zijn mogelijk zonder versleuteling ingesteld.
- **De firewall staat aan.** Al het binnenkomende verkeer wordt geblokkeerd, behalve het beetje dat een thuisnetwerk nodig heeft. Zie [de firewall](#the-firewall).
- **Beveiligingsfixes komen snel beschikbaar.** Arch, de distributie waarop Omarchy is gebouwd, is een rolling distributie, dus een fix voor elke kwetsbaarheid is beschikbaar zodra hij is ingepakt. Voer `omarchy update` uit en je hebt hem.
- **Je software komt van een korte lijst met bronnen.** Zie [waar je software vandaan komt](#where-your-software-comes-from).

In de rest van dit hoofdstuk staat wat je kunt veranderen: je wachtwoorden, wanneer de machine erom vraagt, hoe je een machine doorgeeft, en Secure Boot. Zie [hardwareverificatie](38-hardware-authentication.md) voor inloggen met vingerafdruk en FIDO2.

## Je wachtwoorden wijzigen

Een versleutelde installatie heeft twee wachtwoorden: één ontgrendelt de schijf bij het opstarten, het andere is voor inloggen en `sudo`. Setup maakt ze hetzelfde, en _Update > Password_ in het Omarchy-menu (`Super + Space`) wijzigt ze allebei tegelijk, zodat ze hetzelfde blijven. Het vraagt om het huidige schijfwachtwoord, daarna om het nieuwe, wijzigt dat van de schijf, en stelt vervolgens je inlogwachtwoord daarop in.

- Op een machine zonder schijfversleuteling wijzigt het alleen je inlogwachtwoord.
- Als een wijziging wordt onderbroken, voer je _Update > Password_ opnieuw uit. Het vraagt om het wachtwoord dat de schijf nu ontgrendelt, voltooit de wijziging en stelt je inlogwachtwoord daarop in.
- Om het wachtwoord van een andere versleutelde schijf te wijzigen, voer je `omarchy drive password` uit in een terminal.

## sudo zonder wachtwoord

Soms wil je dat `sudo` stopt met vragen, meestal wanneer een AI-agent een lang stuk systeemwerk voor je doet. _Setup > Security > Passwordless Sudo_ zet dat aan, en het blijft aanstaan, ook na opnieuw opstarten, totdat je het uitzet. Er staat de hele tijd een waarschuwingsicoon, rood in de meeste thema's, naast de andere indicatoren in de bovenbalk. Klik erop, of voer het commando opnieuw uit, om sudo zonder wachtwoord uit te zetten. Vanuit een terminal is het `omarchy security passwordless sudo`.

Als het commando een autorisatie- of opruimfout meldt, los die dan op voordat je het opnieuw probeert: een fout betekent niet dat sudo zonder wachtwoord uitstaat.

Wees hier nuchter over: zolang het aanstaat, kan alles wat als jouw gebruiker draait, alles als root doen zonder dat erom wordt gevraagd. Dat is precies de bedoeling, en ook precies het risico.

## Schijfvergrendeling

Op een computer met een TPM 2.0-beveiligingschip koppelt _Setup > Security > Disk Lock_ je versleutelde schijf aan deze computer. Je typt bij het opstarten nog steeds hetzelfde schijfwachtwoord, maar het werkt alleen samen met de chip, zodat iemand die de schijf eruit haalt, of kopieert, hem niet kan openen met alleen het wachtwoord. Een nieuwe installatie zet dit normaal gesproken vanzelf aan wanneer de computer het ondersteunt, maar laat het uitstaan op een versleutelde schijf die je zelf hebt voorbereid.

Het aanzetten geeft je een herstelsleutel, tenzij de schijf er al een heeft. Bewaar hem in je wachtwoordbeheerder: hij opent de schijf als de chip ooit wordt gereset of vervangen. Kies Disk Lock opnieuw om het uit te zetten, wat je moet doen voordat je de schijf naar een andere computer verplaatst of het moederbord vervangt. In een terminal doet `omarchy security tpm` hetzelfde.

## Inloggen zonder wachtwoord

Sommige machines moeten opstarten zonder dat er iemand is om het schijfwachtwoord te typen: een machine op afstand, een thuisserver, of een die je aan een agent hebt gegeven. _Setup > Security > Passwordless Login_ zet een sleutel die de schijf ontgrendelt in de boot image, zodat de machine direct naar je bureaublad opstart. Ook het ontwaken uit de slaapstand stopt met vragen om je wachtwoord. Het blijft aanstaan, met een waarschuwingsicoon in de bovenbalk, totdat je op dat icoon klikt of het opnieuw uitvoert om het uit te zetten, waarmee de sleutel van de schijf wordt verwijderd.

Zolang het aanstaat, beschermt de versleuteling de machine niet langer tegen iemand die hem meeneemt: de sleutel reist met hem mee. Zet het alleen aan zolang je het nodig hebt. (Zie voor installaties zonder handen aan dergelijke machines [installaties zonder toezicht](06-unattended-installs.md).)

## SSH-sleutels

Elke computer met een TPM, de beveiligingschip die sinds 2016 in de meeste laptops zit, kan een eigen SSH-sleutel hebben, gebonden aan die chip. Er wordt nooit iets geheims tussen je computers gekopieerd, en een laptop kwijtraken betekent één sleutel verwijderen. Voer `omarchy security ssh key` uit om de publieke sleutel van deze computer te zien. De eerste keer maakt hij er een aan.

De sleutel werkt zonder wachtwoordzin of prompt, en zijn bestand is nutteloos op elke andere machine, zodat hij niet kan worden weggekopieerd en elders gebruikt. Een programma dat als jij op deze computer draait, kan hem nog steeds gebruiken zolang het draait. TPM-sleutels zijn ECDSA, geen Ed25519, wat GitHub en OpenSSH allebei accepteren.

Een computer zonder TPM, zoals een Apple Silicon Mac, krijgt geen sleutel van Omarchy. Neem je eigen mee, met een wachtwoordzin.

Om de sleutel tussen je computers te gebruiken, log je in met `gh auth login` om Publish en Revoke in het SSH-menu te tonen.

1. Kies _Setup > Security > SSH > Publish Key to GitHub_ op elke computer, of voer `omarchy security ssh publish` uit. Het maakt de sleutel aan als er nog geen is, kopieert hem en opent GitHub's pagina om hem toe te voegen. Geef hem als titel de naam van de computer, zodat je ze uit elkaar kunt houden. Dat is ook wat je `git push` over SSH laat doen.
2. Kies op een computer waarop je wilt inloggen _Setup > Security > SSH > Allow Logins_ en kies ervoor je sleutels van GitHub te halen.
3. Wanneer je een computer toevoegt of buiten gebruik stelt, kies je _Setup > Security > SSH > Sync Keys from GitHub_ (of voer je `omarchy security ssh sync` uit) op de computers waarop je inlogt. Het voegt de sleutels toe die sindsdien zijn gepubliceerd en verwijdert de sleutels die je van GitHub hebt verwijderd. Sleutels die je met de hand hebt toegevoegd, blijven met rust gelaten. Elk account is vastgepind aan zijn GitHub-account-ID, zodat als iemand anders ooit je gebruikersnaam overneemt, de synchronisatie weigert in plaats van hun sleutels binnen te laten. Synchroniseer na het hernoemen van je eigen account de nieuwe naam.

Om een computer buiten gebruik te stellen, of een die je kwijt bent af te snijden, kies je _Setup > Security > SSH > Revoke Key on GitHub_ (of voer je `omarchy security ssh revoke` uit). Het opent GitHub's pagina met je sleutels en toont de vingerafdruk van deze computer, zodat je de juiste kunt verwijderen, en synchroniseer daarna zoals in stap 3. Als je de laatste sleutel op je GitHub-account verwijdert, weigert de synchronisatie in plaats van je buiten te sluiten, dus verwijder de `github:`-regel ervan met de hand uit `~/.ssh/authorized_keys`.

Als elke sleutel op een gesynchroniseerd account al lokale SSH-beperkingen heeft, noteert de synchronisatie zijn GitHub-account-ID in een `# omarchy-ssh-sync`-opmerking in `~/.ssh/authorized_keys`. Verwijder die opmerking om te stoppen met synchroniseren terwijl je je beperkte sleutels behoudt.

GitHub verwijdert sleutels die een jaar lang niet met hem zijn gebruikt. Een computer die alleen ooit inlogt op je andere computers, valt op die manier af, en de volgende synchronisatie verwijdert zijn toegang.

## SSH-agent

Op een computer met een TPM draait Omarchy direct uit de doos een SSH-agent: de TPM-agent, die de sleutel van deze computer bewaart. Andere sleutels die je met `ssh-add` toevoegt, gaan door naar OpenSSH's eigen agent daarachter, zodat één agent beide bedient, en je eenmaal per inlog de wachtwoordzin van een sleutel typt.

Als je eerder de oudere gcr-agent hebt ingesteld, heeft Omarchy die met rust gelaten. Kies _Setup > Security > SSH > Switch to TPM_ om over te stappen, log daarna uit en weer in. Het maakt de sleutel van deze computer aan, en als `~/.ssh/config` ssh naar gcr stuurt, wijst het die regel naar de TPM-agent en bewaart het het oude bestand als `~/.ssh/config.bak`. Voer na elke inlog `ssh-add path/to/private-key` uit om een sleutel te ontgrendelen die gcr vroeger vanuit je sleutelring ontgrendelde.

Als je 1Password voor SSH gebruikt, stuurt zijn `IdentityAgent`-regel in `~/.ssh/config` ssh voorbij de sleutel van deze computer, en `omarchy security ssh key` zegt dat ook. Verwijder die regel om de TPM-sleutel te gebruiken, of behoud beide: `~/.config/systemd/user/ssh-tpm-agent.service.d/10-omarchy.conf` laat zien hoe je de TPM-agent ook bij de sleutels van 1Password laat komen.

## De firewall

De firewall staat standaard aan en blokkeert al het binnenkomende verkeer, met een paar uitzonderingen:

| Toegestaan inkomend | Waarom |
| --- | --- |
| Port 53317 | [LocalSend](https://localsend.org/) bestanden delen |
| Multicast DNS (port 5353) | Laat printers en andere apparaten op je netwerk elkaar vinden. Het kondigt daar ook de naam van je computer aan. |
| Ping, DHCP, and UPnP discovery | UFW's standaardtoestemmingen, inclusief het krijgen van een adres van je router |
| DNS queries from Docker containers | Alleen geaccepteerd op het Docker-bridgeadres (172.17.0.1), de eigen resolver van de computer, vanuit de privéadresbereiken die Docker aan zijn containers geeft |

Nog twee dingen zijn afgesloten waarvan je misschien verwacht dat ze openstaan:

- **SSH staat uit** totdat je het aanzet via _Setup > Security > SSH > Allow Logins_, wat je SSH-sleutel autoriseert, wachtwoordinlogs uitzet, en pas daarna poort 22 opent (met snelheidsbeperking tegen brute force). _Stop Logins_ in hetzelfde menu zet het weer uit.
- **Docker kan niet per ongeluk poorten naar de wereld openen.** Omarchy gebruikt de [ufw-docker](https://github.com/chaifeng/ufw-docker)-setup om te voorkomen dat je containers worden blootgesteld.

## Waar je software vandaan komt

Standaard vertrouwt Omarchy alleen op pakketten van Arch's eigen core/extra/multilib-repositories (die van Arch Linux ARM op ARM-machines) en zijn eigen Omarchy Package Repository. Je kunt software uit de AUR installeren, maar de basisinstallatie doet dat niet. Slechts een paar optionele installaties, zoals de browsers van derden, halen uit de AUR.

De distributie-infrastructuur van Omarchy (de ISO's, de Omarchy-pakketten, de Arch-mirror) wordt gehost op Cloudflare's CDN, achter zijn DDoS-bescherming, wat hem beschikbaar houdt. Alles is ondertekend, zie [ondertekeningssleutels](#signing-keys).

## Een machine doorgeven die je al hebt gebruikt

Als je je machine aan iemand anders overdraagt, hoef je hem niet opnieuw te installeren. Voer _Remove > Factory Reset_ uit in het Omarchy-menu, typ `reset` om te bevestigen, voer indien gevraagd je schijfversleutelingswachtwoord in, en start opnieuw op.

Dat wist elk gebruikersaccount en alles in `/home`, gooit alle pakketten en systeemwijzigingen weg die je sinds de installatie hebt aangebracht, en wist de identiteit van de machine: netwerkverbindingen, hostsleutels, en alles. Wat er terug opstart is de setup wizard van de eerste opstart, klaar voor zijn nieuwe eigenaar om zijn eigen naam en een wachtwoord in te voeren, wat ook de schijf ontgrendelt als hij versleuteld is.

Drie dingen om eerst te weten:

- Het werkt door de baseline [snapshot](48-system-snapshots.md) te herstellen die het installatieprogramma maakt, dus het is alleen beschikbaar op machines die vanaf de Omarchy ISO zijn geïnstalleerd.
- Factory reset is geen veilige wissing. Op een onversleutelde schijf verwijdert het je bestanden, en op een versleutelde schijf wijzigt het het wachtwoord zonder opnieuw te versleutelen wat er was. Als de gegevens gevoelig waren, gebruik dan de veilige wisprocedure van de schijffabrikant voordat je opnieuw installeert en de machine overdraagt.
- Als je Secure Boot hebt aangezet, [zet het dan uit](#turn-off-secure-boot) vóór de reset. Een machine die voor Secure Boot naar systemd-boot is verplaatst, gaat terug naar zijn oorspronkelijke bootloader, zodat zijn volgende eigenaar Secure Boot vanaf het begin instelt.

## Ondertekeningssleutels

Elke Omarchy ISO en elk pakket is ondertekend, zodat je kunt controleren dat wat je hebt gedownload, is wat Omarchy heeft gepubliceerd. De publieke sleutel voor alle ISO-handtekeningen en pakketten uit de Omarchy-repo is `40DFB630FF42BCFFB047046CF0134EE680CAC571` ([verifieer op openpgp.org](https://keys.openpgp.org/search?q=pkgs%40omarchy.org)). Het `omarchy/omarchy-keyring`-pakket bevat hem ook, en is hoe een toekomstige sleutelwijziging je machine bereikt.

Je kunt de handtekening voor elke ISO-release vinden door `.sig` aan zijn URL toe te voegen, zoals `https://iso.omarchy.org/omarchy-x.x.x-x86.iso.sig`, `https://iso.omarchy.org/omarchy-x.x.x-aarch64.iso.sig`, of `https://iso.omarchy.org/omarchy-x.x.x-snapdragon.iso.sig`. De ISO's van de China-editie beginnen in plaats daarvan met `omarchy-cn`, zoals `https://iso.omarchy.cn/omarchy-cn-x.x.x-x86.iso.sig`.

## Secure Boot

Secure Boot laat je computer controleren dat de bootloader (het kleine programma dat Omarchy start) en de kernel zijn ondertekend voordat hij ze start, zodat niets waarmee is geknoeid, bij het opstarten kan laden. Je hebt het niet nodig voor alledaags gebruik, maar sommige games wel, zoals [Fortnite](23-gaming.md#fortnite).

Het werkt op de meeste Intel- en AMD-PC's, en op UEFI ARM64-machines met TPM 2.0, ARM SMMU, en de ondertekende ARM64-kernel (`linux-omarchy-efi-signed`, zoals ondersteunde Snapdragon-laptops). Het is niet beschikbaar op Macs, de Raspberry Pi, de Steam Deck, of ARM-machines zonder TPM 2.0 of UEFI Secure Boot-sleutelbeheer.

De makkelijkste manier om het in te stellen is _Setup > Security > Secure Boot_ in het Omarchy-menu (`Super + Space`), wat je door de setup leidt en na elke herstart opnieuw opent. Als dat menu-item er niet is, is Secure Boot niet beschikbaar op deze installatie. De onderstaande stappen zijn hetzelfde, met de hand gedaan. Controleer op MSI-borden ook het firmware-preset in stap 4 van [Secure Boot inschakelen](#turn-on-secure-boot).

Verschillende stappen gebeuren in je UEFI-instellingen, het firmware-setupscherm dat vroeger de BIOS heette. `systemctl reboot --firmware-setup` start er direct in opnieuw op.

### Voordat je begint

Weet wat je opgeeft:

- Slaapstand werkt niet zolang Secure Boot aanstaat.
- Sommige oudere snapshots kunnen niet worden hersteld.

Controleer daarna elk van deze:

- **Windows met BitLocker?** [BitLocker onderbreken](#windows-and-bitlocker) voordat je iets in je UEFI-instellingen wijzigt.
- **Bijgewerkt?** Voer `omarchy update` uit en start opnieuw op als het je dat vraagt.
- **TPM 2.0 en IOMMU aan?** Zet in je UEFI-instellingen **TPM 2.0** aan, de beveiligingschip in je computer (vaak Intel PTT of AMD fTPM genoemd), en **IOMMU**, wat afschermt wat apparaten in het geheugen kunnen bereiken (Intel VT-d of AMD-Vi).
- **Kun je de Secure Boot-sleutels wissen?** Je UEFI-instellingen moeten je dat laten doen. Sommige laptops, zoals veel Razer Blades, doen dat niet, en kunnen Secure Boot nog niet gebruiken.
- **Nog op Limine met een MBR-schijf?** Voordat Omarchy voor Secure Boot naar systemd-boot kan overschakelen, moet de schijf met je EFI-systeempartitie GPT gebruiken. De overschakeling stopt voordat hij wijzigingen aanbrengt als hij MBR (`dos`) vindt.
- **Welke bootloader?** Voer `omarchy boot backend` uit. Als het `limine` zegt, moet je het menu gebruiken in plaats van de onderstaande stappen, omdat het je computer eerst naar systemd-boot verplaatst, de bootloader die Secure Boot nodig heeft. Dat kost twee herstarts en kan niet ongedaan worden gemaakt. De verplaatsing verwijdert je oudere snapshots, en Windows kan van het bootmenu vallen, dus zorg ervoor dat het eigen bootmenu van je computer Windows kan starten voordat je begint.

### Secure Boot inschakelen

1. Controleer of je computer er klaar voor is.

   ```bash
   sudo omarchy boot secure --check
   ```

   Als het niets afdrukt, ben je er klaar voor. Als het een probleem meldt, los het dan op (zie [Probleemoplossing](#troubleshooting)) en voer de controle opnieuw uit.

2. Als je Omarchy Secure Boot al hebt ingesteld en zijn sleutels hebt bewaard, of je je sleutels beheert met `sbctl`, sla dan over naar stap 3. Als je vertrouwt op andere aangepaste Secure Boot-sleutels, stop hier en overleg met wie die sleutels beheert. Het wissen ervan kan een ander besturingssysteem verhinderen op te starten. Start anders opnieuw op in je UEFI-instellingen met `systemctl reboot --firmware-setup`, wis alle Secure Boot-sleutels zoals in de onderstaande tabel, en bewaar en sluit daarna af.

3. Schrijf terug in Omarchy de Secure Boot-sleutels in:

   ```bash
   sudo omarchy boot secure enable
   ```

   Start op de Snapdragon X2 HP OmniBook Ultra 14 direct opnieuw op in de UEFI-instellingen met `systemctl reboot --firmware-setup` en zet **Secure Boot** op **Enabled** voordat je Omarchy opstart. Bij de eerste opstart direct na **Clear All Secure Boot Keys** kan HP-firmware nieuw ingeschreven sleutels eenmaal wissen (zelfs wanneer je direct de UEFI binnengaat); als de UEFI nog steeds **Platform Key: Not Enrolled** toont, sluit dan af zonder te bewaren, schrijf nog eenmaal in, en schakel daarna **Secure Boot** in de UEFI in. Start op andere modellen normaal opnieuw op.

4. De meeste computers zetten Secure Boot hierna vanzelf aan. Als de jouwe dat niet doet, zet het dan aan in je UEFI-instellingen. Zet op ASUS-borden ook **OS Type** op **Windows UEFI Mode**.

   Zorg op MSI-borden, als je UEFI-instellingen een **Secure Boot Preset**-optie hebben, dat hij op **Maximum Security** staat, zelfs als Secure Boot automatisch aan ging. Doe dit voordat je BitLocker hervat als je het hebt onderbroken. Het **Hardware/OS Compatibility**-preset kan bootcomponenten toestaan die handtekeningcontroles niet doorstaan.

5. Controleer dat het werkt. Elke regel moet `PASS` zeggen:

   ```bash
   sudo omarchy boot secure status
   ```

6. Als je BitLocker hebt onderbroken, start dan op in Windows en [zet het weer aan](#windows-and-bitlocker).

### Secure Boot-sleutels wissen

Kies de optie die **alle** sleutels wist. Kies niet **Restore Factory Keys**, **Reset All Keys**, of **Reset BIOS Defaults**. Menunamen verschillen per model, dus raadpleeg de handleiding van je computer als je het niet kunt vinden.

| Merk | Waar je het vindt |
|---|---|
| **Dell / Alienware** | _Boot Configuration > Secure Boot > Expert Key Management_: schakel **Custom Mode** in, daarna **Delete All Keys**. Laat Custom Mode aanstaan. Zet op modellen met een InsydeH2O _Security_-menu (zoals de XPS 13 DX13260) **Secure Boot** op **Enabled**, **Select Secure Mode** op **Audit Mode**, schakel daarna onder _Expert Key Management_ **Custom Mode** in en zet **Delete all Keys** op **YES**; accepteer een eventuele bevestigingscode die bij het opnieuw opstarten wordt getoond. Zie [Probleemoplossing](#troubleshooting). Als het scherm daarna bij het opstarten zwart blijft op een desktop met een grafische kaart, steek de monitor dan in het moederbord. |
| **Lenovo / ThinkPad** | _Security > Secure Boot_: **Clear All Secure Boot Keys**. Op sommige modellen wist **Reset to Setup Mode** ze niet allemaal. |
| **ASUS** | _Boot > Secure Boot_: zet **Secure Boot Mode** op **Custom**, daarna _Key Management > Clear Secure Boot Keys_. |
| **MSI** | _Settings > Security > Secure Boot_: zet **Secure Boot Mode** op **Custom**, zet **Provision Factory Default Keys** uit, daarna _Key Management > Delete All Secure Boot Variables_. |
| **Gigabyte / AORUS** | _Boot > Secure Boot_: zet **Secure Boot Mode** op **Custom**, daarna _Key Management > Reset to Setup Mode_. Antwoord nee als het aanbiedt om te **Reset without saving**. |
| **ASRock** | _Security > Secure Boot_: zet **Secure Boot Mode** op **Custom**, daarna _Key Management > Clear Secure Boot Keys_. |
| **HP / OMEN** | _Security > Secure Boot Configuration_ (of _Boot Options_ op OmniBook): **Clear All Secure Boot Keys**, en bevestig daarna wanneer je opnieuw opstart. |
| **Framework** | _Security > Secure Boot > Erase all Secure Boot Settings_. Laat **Enforce Secure Boot** aanstaan. |

### Windows en BitLocker

BitLocker is Windows' schijfversleuteling, en het kan om zijn herstelsleutel vragen wanneer de bootsetup verandert. Dus als je ook Windows met BitLocker gebruikt, onderbreek het dan terwijl je Secure Boot instelt. (Onderbreken is hier genoeg. Omarchy naast Windows installeren is anders: daarvoor moet BitLocker [volledig worden uitgezet](04-dual-boot-install.md#bitlocker).)

Bewaar eerst je 48-cijferige herstelsleutel ergens anders dan op deze computer. Open daarna, voordat je UEFI-instellingen wijzigt, een terminal als administrator in Windows en voer uit:

```powershell
manage-bde -protectors -disable C: -RebootCount 0
```

Wanneer je klaar bent om BitLocker weer aan te zetten, start je Windows vanuit het eigen bootmenu van je computer en voer je dit uit in een administratorterminal.

```powershell
manage-bde -protectors -enable C:
```

### Secure Boot uitschakelen

1. Als je Windows met BitLocker gebruikt, [onderbreek het dan eerst](#windows-and-bitlocker).
2. Start opnieuw op in je UEFI-instellingen met `systemctl reboot --firmware-setup` en zet **Secure Boot** op **Disabled**.
3. Voer terug in Omarchy uit:

   ```bash
   sudo omarchy boot secure disable
   ```

4. Als je BitLocker hebt onderbroken, start dan op in Windows en [zet het weer aan](#windows-and-bitlocker).

### Probleemoplossing

| Probleem | Oplossing |
|---|---|
| De controle noemt DKMS-modules | DKMS-modules zijn drivers die je computer zelf heeft gebouwd, en Secure Boot kan die niet laden. Verwijder het `-dkms`-pakket dat hij noemt en zijn achtergebleven map in `/var/lib/dkms`, of vervang het door Omarchy's ondertekende versie, zoals `linux-omarchy-nvidia-open` voor `nvidia-open-dkms`. Voer voor Xbox-controllers `omarchy install gaming xbox-controllers` uit. Ondertekende drivers hebben `linux-omarchy` nodig als je enige kernel, en dat hij niet wordt tegengehouden van updates. |
| TPM 2.0 ontbreekt | Zet **TPM 2.0** (Intel PTT of AMD fTPM) aan in je UEFI-instellingen. Als er een PCR-bankinstelling is, kies **SHA-256**. |
| IOMMU is niet beschikbaar | Zet **Intel VT-d** of **AMD-Vi** aan in je UEFI-instellingen. |
| `iommu.passthrough=0 missing or overridden` | Voer `sudo omarchy boot rebuild` uit en start opnieuw op. |
| Een `immutable`-sleutelfout tijdens het inschrijven | Je firmware heeft mogelijk slechts één sleutel gewist. Als je instelt met nieuwe sleutels, gebruik dan de optie die **alle** Secure Boot-sleutels wist. |
| Setup blijft je vragen de sleutels te wissen, of de UEFI biedt alleen **Audit Mode** | Wis op getroffen Dell-firmware alle Secure Boot-sleutels en selecteer **Audit Mode** in de UEFI. Zet op XPS 13 DX13260 InsydeH2O-firmware (tabblad _Security_) **Secure Boot** op **Enabled**, **Select Secure Mode** op **Audit Mode**, zet daarna onder _Expert Key Management_ **Custom Mode** op **Enabled** en **Delete all Keys** op **YES**, en accepteer de bevestigingscode die bij het opnieuw opstarten wordt getoond. Secure Boot-handhaving blijft uit zolang de firmware in Audit Mode staat. Start Omarchy op en open _Setup > Security > Secure Boot_. Kies **Re-enroll Secure Boot keys** als dat wordt aangeboden, bevestig daarna **Enable Secure Boot now?** en volg de herstartinstructies van de wizard. |
| `SecureBoot=0` na opnieuw opstarten | Zet **Secure Boot** aan in je UEFI-instellingen. Zet op ASUS-borden ook **OS Type** op **Windows UEFI Mode**. |
| Een `extra signature`-fout | Een ander hulpmiddel, zoals `sbctl sign`, heeft Omarchy's bootbestanden opnieuw ondertekend. Voer `sudo omarchy boot secure status` uit en gebruik `sudo sbctl remove-file <path>` voor elk pad dat op de `sbctl tracking`-regel staat. Als de fout de kernel noemt, installeer hem opnieuw met `sudo pacman -S linux-omarchy`. Als hij de loader noemt, voer `sudo pacman -S systemd-boot-omarchy-signed` uit. Voer daarna `sudo omarchy boot rebuild` uit. Gebruik geen `sbctl sign` op Omarchy's bestanden. |
| Factory reset of snapshot-herstel weigert te draaien | [Schakel Secure Boot eerst uit](#turn-off-secure-boot). |
