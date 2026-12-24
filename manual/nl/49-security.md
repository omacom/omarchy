# Beveiliging

Omarchy neemt beveiliging extreem serieus. Dit moet een besturingssysteem zijn dat je kunt gebruiken om _Echt Werk_ te doen in de _Echte Wereld_, waar het kwijtraken van een laptop niet tot een beveiligingsnoodgeval kan leiden. Standaard, zonder dat je iets hoeft in te stellen:

- **De huidige Omarchy ISO versleutelt je systeem en bestanden.** Het gebruikt LUKS, de standaard Linux-schijfversleuteling. Je schijfwachtwoord beschermt je bestanden als je computer kwijtraakt of wordt gestolen. Oudere installaties zijn mogelijk zonder versleuteling opgezet.
- **De firewall staat aan.** Al het inkomende verkeer wordt geblokkeerd, behalve het beetje dat een thuisnetwerk nodig heeft. Zie [de firewall](#the-firewall).
- **Beveiligingsfixes zijn snel beschikbaar.** Arch, de distributie waarop Omarchy is gebouwd, is een rolling distributie, dus een fix voor elke kwetsbaarheid is beschikbaar zodra die is verpakt. Voer `omarchy update` uit en je hebt hem.
- **Je software komt van een korte lijst met bronnen.** Zie [waar je software vandaan komt](#where-your-software-comes-from).

De rest van dit hoofdstuk gaat over wat je kunt veranderen: je wachtwoorden, wanneer de machine erom vraagt, hoe je een machine doorgeeft, en Secure Boot. Voor vingerafdruk- en FIDO2-login, zie [hardware-authenticatie](38-hardware-authentication.md).

## Je wachtwoorden wijzigen

Een versleutelde installatie heeft twee wachtwoorden: het ene ontgrendelt het station bij het opstarten, het andere is voor inloggen en `sudo`. Bij de installatie worden ze hetzelfde gemaakt, en _Update > Password_ in het Omarchy-menu (`Super + Space`) wijzigt beide samen, zodat ze hetzelfde blijven. Het vraagt om het huidige stationswachtwoord, dan om het nieuwe, wijzigt dat van het station, en stelt vervolgens je inlogwachtwoord in zodat het daarmee overeenkomt.

- Op een machine zonder stationsversleuteling wijzigt het alleen je inlogwachtwoord.
- Als een wijziging wordt onderbroken, voer _Update > Password_ dan opnieuw uit. Het vraagt om het wachtwoord dat het station nu ontgrendelt, voltooit de wijziging en stelt je inlogwachtwoord daarop in.
- Om het wachtwoord van een ander versleuteld station te wijzigen, voer je `omarchy drive password` uit in een terminal.

## Wachtwoordloos sudo

Soms wil je dat `sudo` stopt met vragen, meestal wanneer een AI-agent een lange reeks systeemwerk voor je doet. _Setup > Security > Passwordless Sudo_ zet dat aan, en het blijft aan, ook na opnieuw opstarten, totdat je het uitzet. Er staat de hele tijd een rood waarschuwingspictogram naast de andere indicatoren in de bovenbalk. Klik erop, of voer de opdracht opnieuw uit, om wachtwoordloos sudo uit te zetten. Vanuit een terminal is het `omarchy security passwordless sudo`.

Als de opdracht een autorisatie- of opruimfout meldt, los die dan op voordat je het opnieuw probeert: een fout betekent niet dat wachtwoordloos sudo uit staat.

Kijk hier nuchter naar: terwijl het aan staat, kan alles wat als jouw gebruiker draait, alles als root doen zonder dat erom wordt gevraagd. Dat is precies de bedoeling, en het is ook precies het risico.

## Wachtwoordloos inloggen

Sommige machines moeten opstarten zonder dat er iemand is om het schijfwachtwoord te typen: een machine op afstand, een thuisserver, of een machine die je aan een agent hebt gegeven. _Setup > Security > Passwordless Login_ plaatst een sleutel die de schijf ontgrendelt in de opstartimage, zodat de machine rechtstreeks naar je bureaublad opstart. Wakker worden uit de slaapstand stopt ook met naar je wachtwoord te vragen. Het blijft aan, met een rood waarschuwingspictogram in de bovenbalk, totdat je op dat pictogram klikt of het opnieuw uitvoert om het uit te zetten, waardoor de sleutel van de schijf wordt verwijderd.

Terwijl het aan staat, beschermt de versleuteling de machine niet langer tegen iemand die hem meeneemt: de sleutel reist met hem mee. Zet het alleen aan zolang je het nodig hebt. (Voor installaties van zulke machines zonder toezicht, zie [installaties zonder toezicht](06-unattended-installs.md).)

## SSH-sleutels

Elke computer met een TPM, de beveiligingschip die sinds 2016 in de meeste laptops is ingebouwd, kan een eigen SSH-sleutel hebben, gebonden aan die chip. Er wordt nooit iets geheims tussen je computers gekopieerd, en een laptop kwijtraken betekent dat je één sleutel verwijdert. Voer `omarchy security ssh key` uit om de openbare sleutel van deze computer te zien. De eerste keer maakt hij er een aan.

De sleutel werkt zonder wachtwoordzin of prompt, en het bestand ervan is nutteloos op elke andere machine, dus hij kan niet worden weggekopieerd en elders worden gebruikt. Een programma dat als jou op deze computer draait, kan hem nog steeds gebruiken terwijl het draait. TPM-sleutels zijn ECDSA, geen Ed25519, wat GitHub en OpenSSH beide accepteren.

Een computer zonder TPM, zoals een Apple Silicon Mac, krijgt geen sleutel van Omarchy. Neem je eigen mee, met een wachtwoordzin.

Om de sleutel tussen je computers te gebruiken, log je in met `gh auth login` om Publish en Revoke in het SSH-menu te tonen.

1. Kies _Setup > Security > SSH > Publish SSH Key to GitHub_ op elke computer, of voer `omarchy security ssh publish` uit. Het maakt de sleutel aan als er nog geen is, kopieert hem en opent de GitHub-pagina om hem toe te voegen. Geef hem als titel de naam van de computer, zodat je ze uit elkaar kunt houden. Dat is ook wat je in staat stelt om met `git push` via SSH te pushen.
2. Kies op een computer waarop je wilt inloggen _Setup > Security > SSH > Allow SSH Logins_ en kies ervoor om je sleutels van GitHub te halen.
3. Wanneer je een computer toevoegt of buiten gebruik stelt, kies je _Setup > Security > SSH > Sync SSH Keys from GitHub_ (of voer je `omarchy security ssh sync` uit) op de computers waarop je inlogt. Het voegt de sindsdien gepubliceerde sleutels toe en verwijdert de sleutels die je van GitHub hebt verwijderd. Sleutels die je handmatig hebt toegevoegd, worden met rust gelaten. Elk account wordt vastgepind aan zijn GitHub-account-ID, dus als iemand anders ooit je gebruikersnaam overneemt, weigert sync in plaats van hun sleutels binnen te laten. Na het hernoemen van je eigen account synchroniseer je de nieuwe naam.

Om een computer buiten gebruik te stellen, of een kwijtgeraakte computer af te sluiten, kies je _Setup > Security > SSH > Revoke SSH Key on GitHub_ (of voer je `omarchy security ssh revoke` uit). Het opent de GitHub-pagina met je sleutels en toont de vingerafdruk van deze computer, zodat je de juiste kunt verwijderen, en synchroniseer je vervolgens zoals in stap 3. Als je de laatste sleutel op je GitHub-account verwijdert, weigert sync in plaats van je buiten te sluiten, dus verwijder de `github:`-regel handmatig uit `~/.ssh/authorized_keys`.

Als elke sleutel op een gesynchroniseerd account al lokale SSH-beperkingen heeft, noteert sync zijn GitHub-account-ID in een `# omarchy-ssh-sync`-opmerking in `~/.ssh/authorized_keys`. Verwijder die opmerking om te stoppen met synchroniseren terwijl je je beperkte sleutels behoudt.

GitHub verwijdert sleutels die een jaar lang niet bij GitHub zijn gebruikt. Een computer die alleen ooit inlogt op je andere computers, valt op die manier weg, en de volgende synchronisatie verwijdert zijn toegang.

## SSH-agent

Op een computer met een TPM draait Omarchy standaard een SSH-agent: de TPM-agent, die de sleutel van deze computer bewaart. Andere sleutels die je met `ssh-add` toevoegt, gaan naar OpenSSH's eigen agent erachter, zodat één agent beide bedient en je de wachtwoordzin van een sleutel eenmaal per login typt.

Als je eerder de oudere gcr-agent hebt ingesteld, heeft Omarchy die met rust gelaten. Kies _Setup > Security > SSH > Switch SSH to TPM_ om over te stappen, log vervolgens uit en weer in. Het maakt de sleutel van deze computer aan, en als `~/.ssh/config` ssh naar gcr stuurt, wijst het die regel naar de TPM-agent en bewaart het het oude bestand als `~/.ssh/config.bak`. Voer na elke login `ssh-add path/to/private-key` uit om een sleutel te ontgrendelen die gcr vroeger vanuit je sleutelring ontgrendelde.

Als je 1Password voor SSH gebruikt, stuurt de `IdentityAgent`-regel in `~/.ssh/config` ssh voorbij de sleutel van deze computer, en `omarchy security ssh key` zegt dat ook. Verwijder die regel om de TPM-sleutel te gebruiken, of behoud beide: `~/.config/systemd/user/ssh-tpm-agent.service.d/10-omarchy.conf` laat zien hoe je de TPM-agent ook de sleutels van 1Password kunt laten bereiken.

## De firewall

De firewall staat standaard aan en blokkeert al het inkomende verkeer, met een paar uitzonderingen:

| Toegestaan inkomend | Waarom |
| --- | --- |
| Poort 53317 | [LocalSend](https://localsend.org/) bestanden delen |
| Multicast DNS (poort 5353) | Laat printers en andere apparaten op je netwerk elkaar vinden. Het kondigt daar ook de naam van je computer aan. |
| Ping, DHCP en UPnP-discovery | De standaardtoestemmingen van UFW, inclusief het krijgen van een adres van je router |
| DNS-query's van Docker-containers | Alleen geaccepteerd op het Docker-bridgeadres (172.17.0.1), de eigen resolver van de computer, vanaf de privéadresbereiken die Docker aan zijn containers geeft |

Nog twee dingen zijn afgesloten waarvan je misschien zou verwachten dat ze openstaan:

- **SSH staat uit** totdat je het aanzet via _Setup > Security > SSH > Allow SSH Logins_, wat je SSH-sleutel autoriseert, wachtwoordinloggen uitzet en pas dan poort 22 opent (met snelheidsbeperking tegen brute force). _Stop SSH Logins_ in hetzelfde menu zet het weer uit.
- **Docker kan niet per ongeluk poorten naar de wereld openen.** Omarchy gebruikt de [ufw-docker](https://github.com/chaifeng/ufw-docker)-opzet om te voorkomen dat je containers worden blootgesteld.

## Waar je software vandaan komt

Standaard vertrouwt Omarchy alleen op pakketten uit Arch' eigen core/extra/multilib-repositories (die van Arch Linux ARM op ARM-machines) en zijn eigen Omarchy Package Repository. Je kunt software uit de AUR installeren, maar de basisinstallatie doet dat niet. Slechts een paar optionele installaties, zoals de browsers van derden, halen uit de AUR.

De distributie-infrastructuur van Omarchy (de ISO's, de Omarchy-pakketten, de Arch-mirror) wordt gehost op de CDN van Cloudflare, achter zijn DDoS-bescherming, waardoor hij beschikbaar blijft. Alles is ondertekend, zie [ondertekeningssleutels](#signing-keys).

## Een machine doorgeven die je al hebt gebruikt

Als je je machine aan iemand anders overdraagt, hoef je hem niet opnieuw te installeren. Voer _Remove > Factory Reset_ uit in het Omarchy-menu, typ `reset` ter bevestiging, voer indien gevraagd je wachtwoord voor schijfversleuteling in en start opnieuw op.

Dat wist elk gebruikersaccount en alles in `/home`, gooit alle pakketten en systeemwijzigingen weg die je sinds de installatie hebt aangebracht, en wist de identiteit van de machine: netwerkverbindingen, hostsleutels en alles. Wat terug opstart, is de installatiewizard van de eerste opstart, klaar voor de nieuwe eigenaar om zijn eigen naam en een wachtwoord in te voeren, waarmee ook het station wordt ontgrendeld als het versleuteld is.

Drie dingen die je eerst moet weten:

- Het werkt door de baseline-[snapshot](48-system-snapshots.md) te herstellen die het installatieprogramma maakt, dus het is alleen beschikbaar op machines die vanaf de Omarchy ISO zijn geïnstalleerd.
- Fabrieksreset is geen beveiligd wissen. Op een onversleuteld station verwijdert het je bestanden, en op een versleuteld station wijzigt het het wachtwoord zonder opnieuw te versleutelen wat er was. Als de gegevens gevoelig waren, gebruik dan de procedure voor beveiligd wissen van de fabrikant van het station voordat je opnieuw installeert en de machine overdraagt.
- Als je Secure Boot hebt aangezet, [zet het dan uit](#turn-off-secure-boot) voordat je reset. Een machine die voor Secure Boot naar systemd-boot is overgeschakeld, gaat terug naar zijn oorspronkelijke bootloader, zodat de volgende eigenaar Secure Boot vanaf het begin instelt.

## Ondertekeningssleutels

Elke Omarchy ISO en elk pakket is ondertekend, zodat je kunt controleren dat wat je hebt gedownload, is wat Omarchy heeft gepubliceerd. De openbare sleutel voor alle ISO-handtekeningen en pakketten uit de Omarchy-repo is `40DFB630FF42BCFFB047046CF0134EE680CAC571` ([verifieer op openpgp.org](https://keys.openpgp.org/search?q=pkgs%40omarchy.org)). Het `omarchy/omarchy-keyring`-pakket bevat hem ook, en is de manier waarop een eventuele toekomstige sleutelwijziging je machine bereikt.

Je vindt de handtekening voor elke ISO-release door `.sig` aan zijn URL toe te voegen, zoals `https://iso.omarchy.org/omarchy-x.x.x-x86.iso.sig`, `https://iso.omarchy.org/omarchy-x.x.x-aarch64.iso.sig` of `https://iso.omarchy.org/omarchy-x.x.x-snapdragon.iso.sig`. De ISO's van de China-editie beginnen in plaats daarvan met `omarchy-cn`, zoals `https://iso.omarchy.cn/omarchy-cn-x.x.x-x86.iso.sig`.

## Secure Boot

Secure Boot zorgt ervoor dat je computer controleert dat de bootloader (het kleine programma dat Omarchy start) en de kernel zijn ondertekend voordat hij ze start, zodat niets waarmee is geknoeid bij het opstarten kan laden. Je hebt het niet nodig voor alledaags gebruik, maar sommige games wel, zoals [Fortnite](23-gaming.md#fortnite).

Het werkt op de meeste Intel- en AMD-pc's, en op UEFI ARM64-machines met TPM 2.0, ARM SMMU en de ondertekende ARM64-kernel (`linux-omarchy-efi-signed`, zoals ondersteunde Snapdragon-laptops). Het is niet beschikbaar op Macs, de Raspberry Pi, de Steam Deck, de HP ZBook Ultra G3a 16, of ARM-machines zonder TPM 2.0 of UEFI Secure Boot-sleutelbeheer. De ZBook heeft een workaround voor de slaapstand nodig die conflicteert met Secure Boot.

De makkelijkste manier om het in te stellen is _Setup > Security > Secure Boot_ in het Omarchy-menu (`Super + Space`), dat je door de installatie leidt en na elke herstart opnieuw opent. Als dat menu-item er niet is, is Secure Boot op deze installatie niet beschikbaar. De onderstaande stappen zijn hetzelfde, handmatig gedaan. Controleer op MSI-borden ook het firmware-preset in stap 4 van [Secure Boot aanzetten](#turn-on-secure-boot).

Verschillende stappen gebeuren in je UEFI-instellingen, het firmware-installatiescherm dat vroeger BIOS werd genoemd. `systemctl reboot --firmware-setup` start rechtstreeks daarin opnieuw op.

### Voordat je begint

Weet wat je opgeeft:

- Sluimerstand werkt niet terwijl Secure Boot aan staat.
- Sommige oudere snapshots kunnen niet worden hersteld.

Controleer vervolgens elk van deze punten:

- **Windows met BitLocker?** [Schort BitLocker op](#windows-and-bitlocker) voordat je iets in je UEFI-instellingen wijzigt.
- **Up-to-date?** Voer `omarchy update` uit en start opnieuw op als het je dat vraagt.
- **TPM 2.0 en IOMMU aan?** Zet in je UEFI-instellingen **TPM 2.0** aan, de beveiligingschip in je computer (vaak Intel PTT of AMD fTPM genoemd), en **IOMMU**, dat afschermt wat apparaten in het geheugen kunnen bereiken (Intel VT-d of AMD-Vi).
- **Kun je de Secure Boot-sleutels wissen?** Je UEFI-instellingen moeten je dat laten doen. Sommige laptops, zoals veel Razer Blades, doen dat niet en kunnen Secure Boot nog niet gebruiken.
- **Nog op Limine met een MBR-schijf?** Voordat Omarchy voor Secure Boot naar systemd-boot kan overschakelen, moet de schijf met je EFI-systeempartitie GPT gebruiken. De overschakeling stopt voordat er wijzigingen worden aangebracht als hij MBR (`dos`) vindt.
- **Welke bootloader?** Voer `omarchy boot backend` uit. Als het `limine` zegt, moet je het menu gebruiken in plaats van de onderstaande stappen, omdat het je computer eerst naar systemd-boot verplaatst, de bootloader die Secure Boot nodig heeft. Dat vergt twee herstarts en kan niet ongedaan worden gemaakt. De verplaatsing verwijdert je oudere snapshots, en Windows kan uit het opstartmenu verdwijnen, dus zorg ervoor dat het eigen opstartmenu van je computer Windows kan starten voordat je begint.

### Secure Boot aanzetten

1. Controleer of je computer klaar is.

   ```bash
   sudo omarchy boot secure --check
   ```

   Als het niets afdrukt, ben je klaar. Als het een probleem meldt, los het dan op (zie [Problemen oplossen](#troubleshooting)) en voer de controle opnieuw uit.

2. Als je Omarchy Secure Boot al hebt ingesteld en zijn sleutels hebt bewaard, of je je sleutels beheert met `sbctl`, sla dan over naar stap 3. Als je vertrouwt op andere aangepaste Secure Boot-sleutels, stop dan hier en overleg met degene die die sleutels beheert. Ze wissen kan verhinderen dat een ander besturingssysteem opstart. Start anders opnieuw op in je UEFI-instellingen met `systemctl reboot --firmware-setup`, wis alle Secure Boot-sleutels zoals in de onderstaande tabel, sla vervolgens op en sluit af.

3. Schrijf terug in Omarchy de Secure Boot-sleutels in:

   ```bash
   sudo omarchy boot secure enable
   ```

   Start op de Snapdragon X2 HP OmniBook Ultra 14 rechtstreeks opnieuw op in de UEFI-instellingen met `systemctl reboot --firmware-setup` en stel **Secure Boot** in op **Enabled** voordat je Omarchy opstart. Bij de eerste opstart onmiddellijk na **Clear All Secure Boot Keys** kan HP-firmware nieuw ingeschreven sleutels eenmalig wissen (zelfs wanneer je UEFI rechtstreeks binnengaat); als UEFI nog steeds **Platform Key: Not Enrolled** toont, sluit dan af zonder op te slaan, schrijf je nog eenmaal in en schakel vervolgens **Secure Boot** in UEFI in. Start op andere modellen normaal opnieuw op.

4. De meeste computers schakelen Secure Boot hierna vanzelf aan. Als de jouwe dat niet doet, zet het dan aan in je UEFI-instellingen. Stel op ASUS-borden ook **OS Type** in op **Windows UEFI Mode**.

   Zorg er op MSI-borden voor dat, als je UEFI-instellingen een optie **Secure Boot Preset** hebben, deze is ingesteld op **Maximum Security**, zelfs als Secure Boot automatisch is aangezet. Doe dit voordat je BitLocker hervat als je het hebt opgeschort. De preset **Hardware/OS Compatibility** kan opstartcomponenten toestaan die niet slagen voor handtekeningcontroles.

5. Controleer dat het werkt. Elke regel moet `PASS` zeggen:

   ```bash
   sudo omarchy boot secure status
   ```

6. Als je BitLocker hebt opgeschort, start dan op in Windows en [zet het weer aan](#windows-and-bitlocker).

### Secure Boot-sleutels wissen

Kies de optie die **alle** sleutels wist. Kies niet **Restore Factory Keys**, **Reset All Keys** of **Reset BIOS Defaults**. Menunamen verschillen per model, dus raadpleeg de handleiding van je computer als je het niet kunt vinden.

| Merk | Waar je het vindt |
|---|---|
| **Dell / Alienware** | _Boot Configuration > Secure Boot > Expert Key Management_: schakel **Custom Mode** in, vervolgens **Delete All Keys**. Laat Custom Mode aan staan. Stel op modellen met een InsydeH2O _Security_-menu (zoals de XPS 13 DX13260) **Secure Boot** in op **Enabled**, **Select Secure Mode** op **Audit Mode**, schakel vervolgens onder _Expert Key Management_ **Custom Mode** in en stel **Delete all Keys** in op **YES**; accepteer elke bevestigingscode die bij het opnieuw opstarten wordt getoond. Zie [Problemen oplossen](#troubleshooting). Als het scherm daarna bij het opstarten zwart blijft op een desktop met een grafische kaart, steek de monitor dan in plaats daarvan in het moederbord. |
| **Lenovo / ThinkPad** | _Security > Secure Boot_: **Clear All Secure Boot Keys**. Op sommige modellen wist **Reset to Setup Mode** ze niet allemaal. |
| **ASUS** | _Boot > Secure Boot_: stel **Secure Boot Mode** in op **Custom**, vervolgens _Key Management > Clear Secure Boot Keys_. |
| **MSI** | _Settings > Security > Secure Boot_: stel **Secure Boot Mode** in op **Custom**, zet **Provision Factory Default Keys** uit, vervolgens _Key Management > Delete All Secure Boot Variables_. |
| **Gigabyte / AORUS** | _Boot > Secure Boot_: stel **Secure Boot Mode** in op **Custom**, vervolgens _Key Management > Reset to Setup Mode_. Antwoord nee als het aanbiedt om **Reset without saving** te doen. |
| **ASRock** | _Security > Secure Boot_: stel **Secure Boot Mode** in op **Custom**, vervolgens _Key Management > Clear Secure Boot Keys_. |
| **HP / OMEN** | _Security > Secure Boot Configuration_ (of _Boot Options_ op OmniBook): **Clear All Secure Boot Keys**, bevestig vervolgens wanneer je opnieuw opstart. |
| **Framework** | _Security > Secure Boot > Erase all Secure Boot Settings_. Laat **Enforce Secure Boot** aan staan. |

### Windows en BitLocker

BitLocker is de schijfversleuteling van Windows, en het kan om zijn herstelsleutel vragen wanneer de opstartconfiguratie verandert. Dus als je ook Windows met BitLocker gebruikt, schort het dan op terwijl je Secure Boot instelt. (Opschorten is hier voldoende. Omarchy naast Windows installeren is anders: daarvoor moet BitLocker [volledig worden uitgezet](04-dual-boot-install.md#bitlocker).)

Bewaar eerst je 48-cijferige herstelsleutel ergens anders dan op deze computer. Open vervolgens, voordat je UEFI-instellingen wijzigt, een terminal als administrator in Windows en voer uit:

```powershell
manage-bde -protectors -disable C: -RebootCount 0
```

Wanneer je klaar bent om BitLocker weer aan te zetten, start je Windows vanuit het eigen opstartmenu van je computer en voer je dit uit in een administratorterminal.

```powershell
manage-bde -protectors -enable C:
```

### Secure Boot uitzetten

1. Als je Windows met BitLocker gebruikt, [schort het dan eerst op](#windows-and-bitlocker).
2. Start opnieuw op in je UEFI-instellingen met `systemctl reboot --firmware-setup` en stel **Secure Boot** in op **Disabled**.
3. Voer terug in Omarchy uit:

   ```bash
   sudo omarchy boot secure disable
   ```

4. Als je BitLocker hebt opgeschort, start dan op in Windows en [zet het weer aan](#windows-and-bitlocker).

### Problemen oplossen

| Probleem | Oplossing |
|---|---|
| De controle vermeldt DKMS-modules | DKMS-modules zijn stuurprogramma's die je computer zelf heeft gebouwd, en Secure Boot kan die niet laden. Verwijder het `-dkms`-pakket dat hij noemt en de resterende map ervan in `/var/lib/dkms`, of vervang het door de ondertekende versie van Omarchy, zoals `linux-omarchy-nvidia-open` voor `nvidia-open-dkms`. Voer voor Xbox-controllers `omarchy install gaming xbox-controllers` uit. Ondertekende stuurprogramma's vereisen dat `linux-omarchy` je enige kernel is, en dat hij niet wordt tegengehouden voor updates. |
| TPM 2.0 ontbreekt | Zet **TPM 2.0** (Intel PTT of AMD fTPM) aan in je UEFI-instellingen. Als er een PCR-bankinstelling is, kies dan **SHA-256**. |
| IOMMU is niet beschikbaar | Zet **Intel VT-d** of **AMD-Vi** aan in je UEFI-instellingen. |
| `iommu.passthrough=0 missing or overridden` | Voer `sudo omarchy boot rebuild` uit en start opnieuw op. |
| Een `immutable`-sleutelfout tijdens inschrijving | Je firmware heeft mogelijk slechts één sleutel gewist. Als je met nieuwe sleutels instelt, gebruik dan de optie die **alle** Secure Boot-sleutels wist. |
| Setup blijft vragen om de sleutels te wissen, of de UEFI biedt alleen **Audit Mode** aan | Wis op getroffen Dell-firmware alle Secure Boot-sleutels en selecteer **Audit Mode** in UEFI. Stel op XPS 13 DX13260 InsydeH2O-firmware (tabblad _Security_) **Secure Boot** in op **Enabled**, **Select Secure Mode** op **Audit Mode**, stel vervolgens onder _Expert Key Management_ **Custom Mode** in op **Enabled** en **Delete all Keys** op **YES**, en accepteer de bevestigingscode die bij het opnieuw opstarten wordt getoond. De handhaving van Secure Boot blijft uit terwijl de firmware in Audit Mode staat. Start Omarchy op en open _Setup > Security > Secure Boot_. Kies **Re-enroll Secure Boot keys** als dat wordt aangeboden, bevestig vervolgens **Enable Secure Boot now?** en volg de herstartinstructies van de wizard. |
| `SecureBoot=0` na opnieuw opstarten | Zet **Secure Boot** aan in je UEFI-instellingen. Stel op ASUS-borden ook **OS Type** in op **Windows UEFI Mode**. |
| Een `extra signature`-fout | Een ander hulpmiddel, zoals `sbctl sign`, heeft de opstartbestanden van Omarchy opnieuw ondertekend. Voer `sudo omarchy boot secure status` uit en gebruik `sudo sbctl remove-file <path>` voor elk pad dat op de `sbctl tracking`-regel staat. Als de fout de kernel noemt, installeer hem dan opnieuw met `sudo pacman -S linux-omarchy`. Als hij de loader noemt, voer dan `sudo pacman -S systemd-boot-omarchy-signed` uit. Voer vervolgens `sudo omarchy boot rebuild` uit. Gebruik `sbctl sign` niet op bestanden van Omarchy. |
| Fabrieksreset of snapshot-herstel weigert uit te voeren | [Zet Secure Boot eerst uit](#turn-off-secure-boot). |
