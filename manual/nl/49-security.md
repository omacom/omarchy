# Beveiliging

Omarchy neemt beveiliging extreem serieus. Dit is bedoeld als een besturingssysteem dat je kunt gebruiken om _Echt Werk_ te doen in de _Echte Wereld_, waar het verliezen van een laptop niet tot een beveiligingsnoodgeval kan leiden. Direct uit de doos, zonder dat je iets hoeft in te stellen:

- **De huidige Omarchy ISO versleutelt je systeem en bestanden.** Het gebruikt LUKS, de standaard Linux-schijfversleuteling. Je schijfwachtwoord beschermt je bestanden als je computer verloren raakt of wordt gestolen. Oudere installaties kunnen zonder versleuteling zijn ingesteld.
- **De firewall staat aan.** Alle inkomende verkeer wordt geblokkeerd, behalve het beetje dat een thuisnetwerk nodig heeft. Zie [de firewall](#the-firewall).
- **Beveiligingsfixes arriveren snel.** Arch, de distributie waarop Omarchy is gebouwd, is een rolling distribution, dus een fix voor elke kwetsbaarheid is beschikbaar zodra hij is verpakt. Voer `omarchy update` uit en je hebt hem.
- **Je software komt van een korte lijst met bronnen.** Zie [waar je software vandaan komt](#where-your-software-comes-from).

De rest van dit hoofdstuk is wat je kunt veranderen: je wachtwoorden, wanneer de machine erom vraagt, hoe je een machine doorgeeft, en Secure Boot. Voor vingerafdruk- en FIDO2-login, zie [hardware-authenticatie](38-hardware-authentication.md).

## Je wachtwoorden veranderen

Een versleutelde installatie heeft twee wachtwoorden: één ontgrendelt de schijf bij het opstarten, het andere is voor login en `sudo`. Bij de installatie worden ze hetzelfde gemaakt, en _Update > Wachtwoord_ in het Omarchy-menu (`Super + Space`) verandert beide samen, zodat ze hetzelfde blijven. Het vraagt om het huidige schijfwachtwoord, dan het nieuwe, verandert dat van de schijf, en stelt vervolgens je loginwachtwoord in zodat het overeenkomt.

- Op een machine zonder schijfversleuteling verandert het alleen je loginwachtwoord.
- Als een verandering wordt onderbroken, voer _Update > Wachtwoord_ opnieuw uit. Het vraagt om het wachtwoord dat de schijf nu ontgrendelt, voltooit de verandering, en stelt je loginwachtwoord daarop in.
- Om het wachtwoord van een andere versleutelde schijf te veranderen, voer `omarchy drive password` uit in een terminal.

## Wachtwoordloze sudo

Soms wil je dat `sudo` stopt met vragen, meestal wanneer een AI-agent een lang stuk systeemwerk voor je doet. _Instellen > Beveiliging > Wachtwoordloze Sudo_ vraagt hoe lang toegang wordt toegestaan: **15 minuten**, **1 uur**, **1 dag**, of **Permanent**. Een rood waarschuwingsicoon verschijnt naast de andere indicatoren in de bovenbalk terwijl toegang actief is. Klik erop of voer de opdracht opnieuw uit om toegang uit te zetten. Je kunt ook je eigen aantal minuten (van 1 tot 1440) doorgeven met `omarchy security passwordless sudo 30`, of `omarchy security passwordless sudo permanent` gebruiken.

Getimede toegang verloopt automatisch, ook direct na het hervatten uit een slaapstand die de deadline heeft overschreden. Het herstarten van de computer beëindigt het vroeg. Permanente toegang overleeft herstarts en blijft ingeschakeld totdat je hem uitschakelt.

Een Omarchy-update kan getimede toegang vroeg beëindigen. En als de opdracht een autorisatie- of opruimfout meldt, los die op voordat je het opnieuw probeert: een fout betekent niet dat wachtwoordloze toegang uitstaat.

Wees hier nuchter over: terwijl het aanstaat, kan alles wat als jouw gebruiker draait alles als root doen zonder dat erom wordt gevraagd. Dat is precies de bedoeling, en het is ook precies het risico.

## Inloggen zonder wachtwoord

Sommige machines moeten opstarten zonder dat er iemand is om het schijfwachtwoord te typen: een machine op afstand, een thuisserver, of een die je aan een agent hebt gegeven. _Instellen > Beveiliging > Inloggen zonder wachtwoord_ plaatst een sleutel die de schijf ontgrendelt in de bootimage, zodat de machine rechtstreeks naar je desktop opstart, voor de **Volgende opstart**, de **Volgende 3 opstarts**, of **Altijd**. Ook bij het ontwaken uit slaapstand stopt het vragen om je wachtwoord. Voer het opnieuw uit om het uit te zetten, wat de sleutel van de schijf verwijdert.

Terwijl het aanstaat, beschermt de versleuteling de machine niet langer tegen iemand die hem meeneemt: de sleutel reist ermee mee. Zet het alleen aan zolang je het nodig hebt. (Voor hands-off installaties van zulke machines, zie [onbeheerde installaties](06-unattended-installs.md).)

## SSH-sleutels

Elke computer met een TPM, de beveiligingschip die sinds 2016 in de meeste laptops is ingebouwd, kan een eigen SSH-sleutel hebben, gebonden aan die chip. Er wordt nooit iets geheims tussen je computers gekopieerd, en een laptop verliezen betekent één sleutel verwijderen. Voer `omarchy security ssh key` uit om de openbare sleutel van deze computer te zien. De eerste keer maakt hij er een aan.

De sleutel werkt zonder wachtwoordzin of prompt, en zijn bestand is nutteloos op elke andere machine, dus hij kan niet worden gekopieerd en elders worden gebruikt. Een programma dat als jou op deze computer draait, kan hem nog steeds gebruiken terwijl het draait. TPM-sleutels zijn ECDSA, niet Ed25519, wat GitHub en OpenSSH beide accepteren.

Een computer zonder TPM, zoals een Apple Silicon Mac, krijgt geen sleutel van Omarchy. Neem je eigen mee, met een wachtwoordzin.

Om de sleutel tussen je computers te gebruiken, log in met `gh auth login` om Publish en Revoke in het SSH-menu te tonen.

1. Kies _Instellen > Beveiliging > SSH > SSH-sleutel publiceren naar GitHub_ op elke computer, of voer `omarchy security ssh publish` uit. Het maakt de sleutel aan als er nog geen is, kopieert hem, en opent GitHub's pagina om hem toe te voegen. Geef hem als titel de naam van de computer, zodat je ze uit elkaar kunt houden. Dat is ook wat je in staat stelt om `git push` via SSH te doen.
2. Op een computer waarop je wilt inloggen, kies _Instellen > Beveiliging > SSH > SSH-logins toestaan_ en kies ervoor om je sleutels van GitHub te halen.
3. Wanneer je een computer toevoegt of buiten gebruik stelt, kies _Instellen > Beveiliging > SSH > SSH-sleutels synchroniseren vanaf GitHub_ (of voer `omarchy security ssh sync` uit) op de computers waarop je inlogt. Het voegt de sleutels toe die sindsdien zijn gepubliceerd en verwijdert de sleutels die je van GitHub hebt verwijderd. Sleutels die je met de hand hebt toegevoegd, blijven met rust gelaten. Elk account is vastgepind aan zijn GitHub-account-ID, dus als iemand anders ooit je gebruikersnaam overneemt, weigert sync in plaats van hun sleutels binnen te laten. Na het hernoemen van je eigen account, synchroniseer de nieuwe naam.

Om een computer buiten gebruik te stellen, of een die je bent kwijtgeraakt af te snijden, kies _Instellen > Beveiliging > SSH > SSH-sleutel intrekken op GitHub_ (of voer `omarchy security ssh revoke` uit). Het opent GitHub's pagina met je sleutels en toont de vingerafdruk van deze computer, zodat je de juiste kunt verwijderen, en synchroniseer vervolgens zoals in stap 3. Als je de laatste sleutel op je GitHub-account verwijdert, weigert sync in plaats van je buiten te sluiten, dus verwijder zijn `github:`-regel met de hand uit `~/.ssh/authorized_keys`.

Als elke sleutel op een gesynchroniseerd account al lokale SSH-beperkingen heeft, legt sync zijn GitHub-account-ID vast in een `# omarchy-ssh-sync`-commentaar in `~/.ssh/authorized_keys`. Verwijder dat commentaar om te stoppen met synchroniseren terwijl je je beperkte sleutels behoudt.

GitHub verwijdert sleutels die een jaar lang niet bij hem zijn gebruikt. Een computer die alleen ooit inlogt op je andere computers zal op die manier afvallen, en de volgende sync verwijdert zijn toegang.

## SSH-agent

Op een computer met een TPM draait Omarchy standaard een SSH-agent: de TPM-agent, die de sleutel van deze computer bewaart. Andere sleutels die je toevoegt met `ssh-add` gaan verder naar OpenSSH's eigen agent erachter, zodat één agent beide bedient, en je eenmaal per login de wachtwoordzin van een sleutel typt.

Als je eerder de oudere gcr-agent hebt ingesteld, liet Omarchy die met rust. Kies _Instellen > Beveiliging > SSH > SSH overschakelen naar TPM_ om over te stappen, log dan uit en weer in. Het maakt de sleutel van deze computer aan, en als `~/.ssh/config` ssh naar gcr stuurt, richt het die regel op de TPM-agent en bewaart het het oude bestand als `~/.ssh/config.bak`. Voer `ssh-add path/to/private-key` uit na elke login om een sleutel te ontgrendelen die gcr vroeger ontgrendelde vanuit je sleutelring.

Als je 1Password gebruikt voor SSH, stuurt zijn `IdentityAgent`-regel in `~/.ssh/config` ssh voorbij de sleutel van deze computer, en `omarchy security ssh key` zegt dat ook. Verwijder die regel om de TPM-sleutel te gebruiken, of behoud beide: `~/.config/systemd/user/ssh-tpm-agent.service.d/10-omarchy.conf` laat zien hoe je de TPM-agent ook 1Password's sleutels laat bereiken.

## De firewall

De firewall staat standaard aan en blokkeert alle inkomende verkeer, met een paar uitzonderingen:

| Toegestaan inkomend | Waarom |
| --- | --- |
| Poort 53317 | [LocalSend](https://localsend.org/) bestandsdeling |
| Multicast DNS (poort 5353) | Laat printers en andere apparaten op je netwerk elkaar vinden. Het kondigt daar ook de naam van je computer aan. |
| Ping, DHCP en UPnP-discovery | UFW's standaardtoelatingen, inclusief het krijgen van een adres van je router |
| DNS-query's van Docker-containers | Alleen geaccepteerd op het Docker bridge-adres (172.17.0.1), de eigen resolver van de computer, vanaf de privé-adresbereiken die Docker aan zijn containers geeft |

Nog twee dingen zijn afgesloten die je misschien open zou verwachten:

- **SSH staat uit** totdat je het aanzet via _Instellen > Beveiliging > SSH > SSH-logins toestaan_, wat je SSH-sleutel autoriseert, wachtwoordlogins uitzet, en pas dan poort 22 opent (snelheidsbeperkt tegen brute force). _SSH-logins stoppen_ in hetzelfde menu zet het weer uit.
- **Docker kan niet per ongeluk poorten naar de wereld openen.** Omarchy gebruikt de [ufw-docker](https://github.com/chaifeng/ufw-docker) setup om te voorkomen dat je containers worden blootgesteld.

## Waar je software vandaan komt

Standaard vertrouwt Omarchy alleen op pakketten uit Arch's eigen core/extra/multilib-repositories (die van Arch Linux ARM op ARM-machines) en zijn eigen Omarchy Package Repository. Je kunt software uit de AUR installeren, maar de basisinstallatie doet dat niet. Slechts een paar optionele installaties, zoals de browsers van derden, halen uit de AUR.

Omarchy's distributie-infrastructuur (de ISO's, de Omarchy-pakketten, de Arch-mirror) wordt gehost op Cloudflare's CDN, achter zijn DDoS-bescherming, wat hem beschikbaar houdt. Alles is ondertekend, zie [ondertekeningssleutels](#signing-keys).

## Een machine doorgeven die je al hebt gebruikt

Als je je machine aan iemand anders overdraagt, hoef je hem niet opnieuw te installeren. Voer _Verwijderen > Fabrieksreset_ uit in het Omarchy-menu, typ `reset` om te bevestigen, voer je schijfversleutelingswachtwoord in als erom wordt gevraagd, en herstart.

Dat wist elk gebruikersaccount en alles in `/home`, gooit alle pakketten en systeemwijzigingen weg die je sinds de installatie hebt gemaakt, en wist de identiteit van de machine: netwerkverbindingen, hostsleutels en alles. Wat terug opstart is de setupwizard van de eerste opstart, klaar voor zijn nieuwe eigenaar om hun eigen naam en een wachtwoord in te voeren, wat ook de schijf ontgrendelt als hij versleuteld is.

Drie dingen om eerst te weten:

- Het werkt door de baseline-[snapshot](48-system-snapshots.md) te herstellen die het installatieprogramma maakt, dus het is alleen beschikbaar op machines die vanaf de Omarchy ISO zijn geïnstalleerd.
- Fabrieksreset is geen veilige wissing. Op een onversleutelde schijf verwijdert het je bestanden, en op een versleutelde verandert het het wachtwoord zonder opnieuw te versleutelen wat er was. Als de gegevens gevoelig waren, gebruik de veilige wisprocedure van de schijffabrikant voordat je opnieuw installeert en de machine overdraagt.
- Als je Secure Boot hebt aangezet, [zet het uit](#turn-off-secure-boot) voor de reset. Een machine die voor Secure Boot naar systemd-boot is verplaatst, gaat terug naar zijn oorspronkelijke bootloader, dus zijn volgende eigenaar stelt Secure Boot vanaf het begin in.

## Ondertekeningssleutels

Elke Omarchy ISO en elk pakket is ondertekend, zodat je kunt controleren dat wat je hebt gedownload is wat Omarchy heeft gepubliceerd. De openbare sleutel voor alle ISO-handtekeningen en Omarchy-repo-pakketten is `40DFB630FF42BCFFB047046CF0134EE680CAC571` ([verifiëren op openpgp.org](https://keys.openpgp.org/search?q=pkgs%40omarchy.org)). Het `omarchy/omarchy-keyring`-pakket bevat hem ook, en is hoe een toekomstige sleutelwijziging je machine bereikt.

Je kunt de handtekening voor elke ISO-release vinden door `.sig` aan zijn URL toe te voegen, zoals `https://iso.omarchy.org/omarchy-x.x.x-x86.iso.sig`, `https://iso.omarchy.org/omarchy-x.x.x-aarch64.iso.sig`, of `https://iso.omarchy.org/omarchy-x.x.x-snapdragon.iso.sig`. De ISO's van de China-editie beginnen in plaats daarvan met `omarchy-cn`, zoals `https://iso.omarchy.cn/omarchy-cn-x.x.x-x86.iso.sig`.

## Secure Boot

Secure Boot laat je computer controleren dat de bootloader (het kleine programma dat Omarchy start) en de kernel zijn ondertekend voordat hij ze start, zodat niets waarmee is geknoeid bij het opstarten kan laden. Je hebt het niet nodig voor alledaags gebruik, maar sommige games wel, zoals [Fortnite](23-gaming.md#fortnite).

Het werkt op de meeste Intel- en AMD-pc's, en op UEFI ARM64-machines met TPM 2.0, ARM SMMU, en de ondertekende ARM64-kernel (`linux-omarchy-efi-signed`, zoals ondersteunde Snapdragon-laptops). Het is niet beschikbaar op Macs, de Raspberry Pi, de Steam Deck, de HP ZBook Ultra G3a 16, of ARM-machines zonder TPM 2.0 of UEFI Secure Boot-sleutelbeheer. De ZBook heeft een slaap-workaround nodig die conflicteert met Secure Boot.

De gemakkelijkste manier om het in te stellen is _Instellen > Beveiliging > Secure Boot_ in het Omarchy-menu (`Super + Space`), wat je door de setup begeleidt en na elke herstart opnieuw opent. Als dat menu-item er niet is, is Secure Boot niet beschikbaar op deze installatie. De onderstaande stappen zijn hetzelfde, met de hand gedaan. Op MSI-borden, controleer ook de firmware-preset in stap 4 van [Secure Boot aanzetten](#turn-on-secure-boot).

Verschillende stappen gebeuren in je UEFI-instellingen, het firmware-setupscherm dat vroeger de BIOS werd genoemd. `systemctl reboot --firmware-setup` herstart er rechtstreeks in.

### Voordat je begint

Weet wat je opgeeft:

- Hibernatie werkt niet terwijl Secure Boot aanstaat.
- Sommige oudere snapshots kunnen niet worden hersteld.

Controleer vervolgens elk van deze:

- **Windows met BitLocker?** [Schort BitLocker op](#windows-and-bitlocker) voordat je iets verandert in je UEFI-instellingen.
- **Up-to-date?** Voer `omarchy update` uit en herstart als het je daarom vraagt.
- **TPM 2.0 en IOMMU aan?** Zet in je UEFI-instellingen **TPM 2.0** aan, de beveiligingschip in je computer (vaak Intel PTT of AMD fTPM genoemd), en **IOMMU**, wat afschermt wat apparaten in het geheugen kunnen bereiken (Intel VT-d of AMD-Vi).
- **Kun je de Secure Boot-sleutels wissen?** Je UEFI-instellingen moeten je dat laten doen. Sommige laptops, zoals veel Razer Blades, doen dat niet, en kunnen Secure Boot nog niet gebruiken.
- **Nog op Limine met een MBR-schijf?** Voordat Omarchy voor Secure Boot kan overschakelen naar systemd-boot, moet de schijf met je EFI-systeempartitie GPT gebruiken. De overschakeling stopt voordat er wijzigingen worden gemaakt als hij MBR (`dos`) vindt.
- **Welke bootloader?** Voer `omarchy boot backend` uit. Als het `limine` zegt, moet je het menu gebruiken in plaats van de onderstaande stappen, omdat het je computer eerst verplaatst naar systemd-boot, de bootloader die Secure Boot nodig heeft. Dat kost twee herstarts en kan niet ongedaan worden gemaakt. De verplaatsing verwijdert je oudere snapshots, en Windows kan uit het bootmenu vallen, dus zorg ervoor dat het eigen bootmenu van je computer Windows kan starten voordat je begint.

### Secure Boot aanzetten

1. Controleer of je computer er klaar voor is.

   ```bash
   sudo omarchy boot secure --check
   ```

   Als het niets afdrukt, ben je er klaar voor. Als het een probleem meldt, los het op (zie [Problemen oplossen](#troubleshooting)) en voer de controle opnieuw uit.

2. Als je Omarchy Secure Boot al hebt ingesteld en zijn sleutels hebt behouden, of je je sleutels beheert met `sbctl`, sla over naar stap 3. Als je vertrouwt op andere aangepaste Secure Boot-sleutels, stop hier en overleg met wie die sleutels beheert. Ze wissen kan een ander besturingssysteem ervan weerhouden op te starten. Herstart anders in je UEFI-instellingen met `systemctl reboot --firmware-setup`, wis alle Secure Boot-sleutels zoals in de onderstaande tabel wordt getoond, sla dan op en sluit af.

3. Terug in Omarchy, registreer de Secure Boot-sleutels:

   ```bash
   sudo omarchy boot secure enable
   ```

   Op de Snapdragon X2 HP OmniBook Ultra 14, herstart rechtstreeks in de UEFI-instellingen met `systemctl reboot --firmware-setup` en stel **Secure Boot** in op **Enabled** voordat je Omarchy opstart. Bij de eerste opstart direct na **Clear All Secure Boot Keys** kan HP-firmware nieuw geregistreerde sleutels eenmaal wissen (zelfs wanneer je UEFI rechtstreeks binnengaat); als UEFI nog steeds **Platform Key: Not Enrolled** toont, sluit af zonder op te slaan, registreer nog eenmaal, en schakel dan **Secure Boot** in UEFI in. Op andere modellen, herstart normaal.

4. De meeste computers schakelen Secure Boot hierna vanzelf in. Als die van jou dat niet doet, zet het aan in je UEFI-instellingen. Op ASUS-borden, stel ook **OS Type** in op **Windows UEFI Mode**.

   Op MSI-borden, als je UEFI-instellingen een **Secure Boot Preset**-optie hebben, zorg ervoor dat hij is ingesteld op **Maximum Security**, zelfs als Secure Boot automatisch is ingeschakeld. Doe dit voordat je BitLocker hervat als je het hebt opgeschort. De **Hardware/OS Compatibility**-preset kan bootcomponenten toestaan die handtekeningcontroles niet doorstaan.

5. Controleer dat het werkt. Elke regel moet `PASS` zeggen:

   ```bash
   sudo omarchy boot secure status
   ```

6. Als je BitLocker hebt opgeschort, start op in Windows en [zet het weer aan](#windows-and-bitlocker).

### Secure Boot-sleutels wissen

Kies de optie die **alle** sleutels wist. Kies niet **Restore Factory Keys**, **Reset All Keys**, of **Reset BIOS Defaults**. Menunamen variëren tussen modellen, dus raadpleeg de handleiding van je computer als je het niet kunt vinden.

| Merk | Waar je het vindt |
|---|---|
| **Dell / Alienware** | _Boot Configuration > Secure Boot > Expert Key Management_: schakel **Custom Mode** in, dan **Delete All Keys**. Laat Custom Mode aanstaan. Op modellen met een InsydeH2O _Security_-menu (zoals de XPS 13 DX13260), stel **Secure Boot** in op **Enabled**, **Select Secure Mode** op **Audit Mode**, schakel vervolgens onder _Expert Key Management_ **Custom Mode** in en stel **Delete all Keys** in op **YES**; accepteer een eventuele bevestigingscode die bij herstart wordt getoond. Zie [Problemen oplossen](#troubleshooting). Als het scherm daarna zwart blijft bij het opstarten op een desktop met een grafische kaart, sluit de monitor in plaats daarvan aan op het moederbord. |
| **Lenovo / ThinkPad** | _Security > Secure Boot_: **Clear All Secure Boot Keys**. Op sommige modellen wist **Reset to Setup Mode** ze niet allemaal. |
| **ASUS** | _Boot > Secure Boot_: stel **Secure Boot Mode** in op **Custom**, dan _Key Management > Clear Secure Boot Keys_. |
| **MSI** | _Settings > Security > Secure Boot_: stel **Secure Boot Mode** in op **Custom**, zet **Provision Factory Default Keys** uit, dan _Key Management > Delete All Secure Boot Variables_. |
| **Gigabyte / AORUS** | _Boot > Secure Boot_: stel **Secure Boot Mode** in op **Custom**, dan _Key Management > Reset to Setup Mode_. Antwoord nee als het aanbiedt **Reset without saving**. |
| **ASRock** | _Security > Secure Boot_: stel **Secure Boot Mode** in op **Custom**, dan _Key Management > Clear Secure Boot Keys_. |
| **HP / OMEN** | _Security > Secure Boot Configuration_ (of _Boot Options_ op OmniBook): **Clear All Secure Boot Keys**, bevestig dan wanneer je herstart. |
| **Framework** | _Security > Secure Boot > Erase all Secure Boot Settings_. Laat **Enforce Secure Boot** aanstaan. |

### Windows en BitLocker

BitLocker is Windows' schijfversleuteling, en het kan zijn herstelsleutel eisen wanneer de bootsetup verandert. Dus als je ook Windows met BitLocker gebruikt, schort het op terwijl je Secure Boot instelt. (Opschorten is hier genoeg. Omarchy naast Windows installeren is anders: daarvoor moet BitLocker [volledig worden uitgezet](04-dual-boot-install.md#bitlocker).)

Bewaar eerst je 48-cijferige herstelsleutel ergens anders dan op deze computer. Open vervolgens, voordat je UEFI-instellingen verandert, een terminal als administrator in Windows en voer uit:

```powershell
manage-bde -protectors -disable C: -RebootCount 0
```

Wanneer je er klaar voor bent om BitLocker weer aan te zetten, start Windows vanuit het eigen bootmenu van je computer en voer dit uit in een administratorterminal.

```powershell
manage-bde -protectors -enable C:
```

### Secure Boot uitzetten

1. Als je Windows met BitLocker gebruikt, [schort het eerst op](#windows-and-bitlocker).
2. Herstart in je UEFI-instellingen met `systemctl reboot --firmware-setup` en stel **Secure Boot** in op **Disabled**.
3. Terug in Omarchy, voer uit:

   ```bash
   sudo omarchy boot secure disable
   ```

4. Als je BitLocker hebt opgeschort, start op in Windows en [zet het weer aan](#windows-and-bitlocker).

### Problemen oplossen

| Probleem | Oplossing |
|---|---|
| De controle vermeldt DKMS-modules | DKMS-modules zijn drivers die je computer zelf heeft gebouwd, en Secure Boot kan die niet laden. Verwijder het `-dkms`-pakket dat het noemt en zijn overgebleven map in `/var/lib/dkms`, of vervang het door Omarchy's ondertekende versie, zoals `linux-omarchy-nvidia-open` voor `nvidia-open-dkms`. Voor Xbox-controllers, voer `omarchy install gaming xbox-controllers` uit. Ondertekende drivers vereisen dat `linux-omarchy` je enige kernel is, en niet wordt tegengehouden van updates. |
| TPM 2.0 ontbreekt | Zet **TPM 2.0** (Intel PTT of AMD fTPM) aan in je UEFI-instellingen. Als er een PCR-bankinstelling is, kies **SHA-256**. |
| IOMMU is niet beschikbaar | Zet **Intel VT-d** of **AMD-Vi** aan in je UEFI-instellingen. |
| `iommu.passthrough=0 missing or overridden` | Voer `sudo omarchy boot rebuild` uit en herstart. |
| Een `immutable`-sleutelfout tijdens registratie | Je firmware heeft misschien slechts één sleutel gewist. Als je instelt met nieuwe sleutels, gebruik de optie die **alle** Secure Boot-sleutels wist. |
| Setup blijft je vragen de sleutels te wissen, of de UEFI biedt alleen **Audit Mode** aan | Wis op getroffen Dell-firmware alle Secure Boot-sleutels en selecteer **Audit Mode** in UEFI. Op XPS 13 DX13260 InsydeH2O-firmware (_Security_-tabblad), stel **Secure Boot** in op **Enabled**, **Select Secure Mode** op **Audit Mode**, stel vervolgens onder _Expert Key Management_ **Custom Mode** in op **Enabled** en **Delete all Keys** op **YES**, en accepteer de bevestigingscode die bij herstart wordt getoond. Secure Boot-handhaving blijft uit terwijl de firmware in Audit Mode staat. Start Omarchy op en open _Instellen > Beveiliging > Secure Boot_. Kies **Re-enroll Secure Boot keys** als dat wordt aangeboden, bevestig vervolgens **Enable Secure Boot now?** en volg de herstartinstructies van de wizard. |
| `SecureBoot=0` na herstarten | Zet **Secure Boot** aan in je UEFI-instellingen. Op ASUS-borden, stel ook **OS Type** in op **Windows UEFI Mode**. |
| Een `extra signature`-fout | Een ander hulpmiddel, zoals `sbctl sign`, heeft Omarchy's bootbestanden opnieuw ondertekend. Voer `sudo omarchy boot secure status` uit en gebruik `sudo sbctl remove-file <path>` voor elk pad dat op de `sbctl tracking`-regel staat. Als de fout de kernel noemt, herinstalleer hem met `sudo pacman -S linux-omarchy`. Als hij de loader noemt, voer `sudo pacman -S systemd-boot-omarchy-signed` uit. Voer vervolgens `sudo omarchy boot rebuild` uit. Gebruik `sbctl sign` niet op Omarchy's bestanden. |
| Fabrieksreset of snapshot-herstel weigert te draaien | [Zet Secure Boot eerst uit](#turn-off-secure-boot). |
