# Beveiliging

Omarchy neemt beveiliging extreem serieus. Dit is bedoeld als een besturingssysteem dat je kunt gebruiken om _Echt Werk_ te doen in de _Echte Wereld_, waar een laptop verliezen niet tot een beveiligingsnoodgeval kan leiden. Standaard, zonder dat je iets hoeft in te stellen:

- **De huidige Omarchy ISO versleutelt je systeem en bestanden.** Hij gebruikt LUKS, de standaard Linux-schijfversleuteling. Je schijfwachtwoord beschermt je bestanden als je computer verloren raakt of wordt gestolen. Oudere installaties zijn mogelijk ingesteld zonder versleuteling.
- **De firewall staat aan.** Al het inkomende verkeer wordt geblokkeerd, behalve het beetje dat een thuisnetwerk nodig heeft. Zie [de firewall](#the-firewall).
- **Beveiligingsoplossingen zijn snel beschikbaar.** Arch, de distributie waarop Omarchy is gebouwd, is een rolling distribution, dus een oplossing voor elke kwetsbaarheid is beschikbaar zodra hij is verpakt. Voer `omarchy update` uit en je hebt hem.
- **Je software komt van een korte lijst met bronnen.** Zie [waar je software vandaan komt](#where-your-software-comes-from).

De rest van dit hoofdstuk gaat over wat je kunt wijzigen: je wachtwoorden, wanneer de machine erom vraagt, hoe je een machine doorgeeft, en Secure Boot. Zie voor inloggen met vingerafdruk en FIDO2 [hardware-verificatie](38-hardware-authentication.md).

## Je wachtwoorden wijzigen

Een versleutelde installatie heeft twee wachtwoorden: het ene ontgrendelt de schijf bij het opstarten, het andere is voor inloggen en `sudo`. De installatie maakt ze hetzelfde, en _Bijwerken > Wachtwoord_ in het Omarchy-menu (`Super + Space`) wijzigt ze allebei samen, zodat ze hetzelfde blijven. Het vraagt om het huidige schijfwachtwoord, daarna om het nieuwe, wijzigt dat van de schijf, en stelt daarna je inlogwachtwoord zo in dat het overeenkomt.

- Op een machine zonder schijfversleuteling wijzigt het alleen je inlogwachtwoord.
- Als een wijziging wordt onderbroken, voer _Bijwerken > Wachtwoord_ dan opnieuw uit. Het vraagt om het wachtwoord dat de schijf nu ontgrendelt, voltooit de wijziging, en stelt je inlogwachtwoord daarop in.
- Voer `omarchy drive password` uit in een terminal om het wachtwoord van een andere versleutelde schijf te wijzigen.

## Sudo zonder wachtwoord

Soms wil je dat `sudo` stopt met vragen, meestal wanneer een AI-agent een lang stuk systeemwerk voor je doet. _Instellen > Beveiliging > Sudo zonder wachtwoord_ schakelt dat in, en het blijft ingeschakeld, ook na opnieuw opstarten, totdat je het uitschakelt. Er staat de hele tijd een waarschuwingsicoon, rood in de meeste thema's, naast de andere indicatoren in de bovenbalk. Klik erop, of voer de opdracht opnieuw uit, om sudo zonder wachtwoord uit te schakelen. Vanuit een terminal is het `omarchy security passwordless sudo`.

Als de opdracht een autorisatie- of opruimfout meldt, los die dan op voordat je het opnieuw probeert: een fout betekent niet dat sudo zonder wachtwoord uitstaat.

Wees hier nuchter over: zolang het aanstaat, kan alles wat als jouw gebruiker draait alles als root doen zonder dat erom wordt gevraagd. Dat is precies de bedoeling, en het is ook precies het risico.

## Schijfvergrendeling

Op een computer met een TPM 2.0-beveiligingschip koppelt _Instellen > Beveiliging > Schijfvergrendeling_ je versleutelde schijf aan deze computer. Je typt nog steeds hetzelfde schijfwachtwoord bij het opstarten, maar het werkt alleen samen met de chip, dus iemand die de schijf eruit haalt, of hem kopieert, kan hem niet openen met alleen het wachtwoord. Een nieuwe installatie schakelt dit normaal gesproken vanzelf in wanneer de computer het ondersteunt, maar laat het uitstaan op een versleutelde schijf die je zelf hebt voorbereid.

Het inschakelen geeft je een herstelsleutel, tenzij de schijf er al een heeft. Bewaar hem in je wachtwoordbeheerder: hij opent de schijf als de chip ooit wordt gereset of vervangen. Kies Schijfvergrendeling opnieuw om het uit te schakelen, wat je moet doen voordat je de schijf naar een andere computer verplaatst of het moederbord vervangt. In een terminal doet `omarchy security tpm` hetzelfde.

## Inloggen zonder wachtwoord

Sommige machines moeten opstarten zonder dat er iemand is om het schijfwachtwoord te typen: een machine op afstand, een thuisserver, of een machine die je aan een agent hebt overhandigd. _Instellen > Beveiliging > Inloggen zonder wachtwoord_ plaatst een sleutel die de schijf ontgrendelt in de opstartimage, zodat de machine rechtstreeks naar je bureaublad opstart. Ontwaken uit de slaapstand of vanaf een inactief scherm stopt ook met naar je wachtwoord vragen, dus je wordt alleen gevraagd wanneer je het scherm zelf hebt vergrendeld. Het blijft aanstaan, met een waarschuwingsicoon in de bovenbalk, totdat je op dat icoon klikt of het opnieuw uitvoert om het uit te schakelen, wat de sleutel van de schijf verwijdert.

Zolang het aanstaat, beschermt de versleuteling de machine niet langer tegen iemand die hem meeneemt: de sleutel reist met hem mee. Schakel het alleen in zolang je het nodig hebt. (Zie voor installaties van zulke machines zonder handen [installaties zonder toezicht](06-unattended-installs.md).)

## SSH-sleutels

Elke computer met een TPM, de beveiligingschip die sinds 2016 in de meeste laptops is ingebouwd, kan een eigen SSH-sleutel hebben, gebonden aan die chip. Er wordt nooit iets geheims tussen je computers gekopieerd, en een laptop verliezen betekent één sleutel verwijderen. Voer `omarchy security ssh key` uit om de openbare sleutel van deze computer te zien. De eerste keer maakt hij er een aan.

De sleutel werkt zonder wachtwoordzin of prompt, en het bestand ervan is nutteloos op elke andere machine, dus hij kan niet worden weggekopieerd en elders worden gebruikt. Een programma dat als jou op deze computer draait, kan hem nog steeds gebruiken terwijl het draait. TPM-sleutels zijn ECDSA, geen Ed25519, wat GitHub en OpenSSH allebei accepteren.

Een computer zonder TPM, zoals een Apple Silicon Mac, krijgt geen sleutel van Omarchy. Neem je eigen mee, met een wachtwoordzin.

Om de sleutel tussen je computers te gebruiken, log je in met `gh auth login` om Publiceren en Intrekken in het SSH-menu te tonen.

1. Kies _Instellen > Beveiliging > SSH > Sleutel publiceren naar GitHub_ op elke computer, of voer `omarchy security ssh publish` uit. Het maakt de sleutel aan als er nog geen is, kopieert hem, en opent GitHub's pagina om hem toe te voegen. Geef hem als titel de naam van de computer, zodat je ze uit elkaar kunt houden. Dat is ook wat je `git push` via SSH laat doen.
2. Kies op een computer waarop je wilt inloggen _Instellen > Beveiliging > SSH > Inloggen toestaan_ en kies ervoor om je sleutels van GitHub te halen.
3. Wanneer je een computer toevoegt of buiten gebruik stelt, kies je _Instellen > Beveiliging > SSH > Sleutels synchroniseren vanaf GitHub_ (of voer je `omarchy security ssh sync` uit) op de computers waarop je inlogt. Het voegt de sleutels toe die sindsdien zijn gepubliceerd en verwijdert de sleutels die je van GitHub hebt verwijderd. Sleutels die je met de hand hebt toegevoegd, worden met rust gelaten. Elk account is vastgepind aan zijn GitHub-account-ID, dus als iemand anders ooit je gebruikersnaam overneemt, weigert de synchronisatie in plaats van hun sleutels binnen te laten. Synchroniseer na het hernoemen van je eigen account de nieuwe naam.

Om een computer buiten gebruik te stellen, of een verloren computer af te snijden, kies je _Instellen > Beveiliging > SSH > Sleutel intrekken op GitHub_ (of voer je `omarchy security ssh revoke` uit). Het opent GitHub's pagina met je sleutels en toont de vingerafdruk van deze computer, zodat je de juiste kunt verwijderen, en synchroniseer daarna zoals in stap 3. Als je de laatste sleutel op je GitHub-account verwijdert, weigert de synchronisatie in plaats van je buiten te sluiten, dus verwijder de `github:`-regel ervan met de hand uit `~/.ssh/authorized_keys`.

Als elke sleutel op een gesynchroniseerd account al lokale SSH-beperkingen heeft, legt de synchronisatie zijn GitHub-account-ID vast in een `# omarchy-ssh-sync`-opmerking in `~/.ssh/authorized_keys`. Verwijder die opmerking om te stoppen met synchroniseren terwijl je je beperkte sleutels behoudt.

GitHub verwijdert sleutels die een jaar lang niet met GitHub zijn gebruikt. Een computer die alleen ooit op je andere computers inlogt, valt op die manier weg, en de volgende synchronisatie verwijdert zijn toegang.

## SSH-agent

Op een computer met een TPM draait Omarchy standaard een SSH-agent: de TPM-agent, die de sleutel van deze computer bewaart. Andere sleutels die je met `ssh-add` toevoegt, gaan door naar OpenSSH's eigen agent daarachter, dus één agent bedient beide, en je typt de wachtwoordzin van een sleutel één keer per login.

Als je eerder de oudere gcr-agent hebt ingesteld, heeft Omarchy die met rust gelaten. Kies _Instellen > Beveiliging > SSH > Overstappen naar TPM_ om over te stappen, en log daarna uit en weer in. Het maakt de sleutel van deze computer aan, en als `~/.ssh/config` ssh naar gcr stuurt, wijst het die regel naar de TPM-agent en bewaart het het oude bestand als `~/.ssh/config.bak`. Voer na elke login `ssh-add path/to/private-key` uit om een sleutel te ontgrendelen die gcr vroeger ontgrendelde vanuit je sleutelring.

Als je 1Password voor SSH gebruikt, stuurt zijn `IdentityAgent`-regel in `~/.ssh/config` ssh voorbij de sleutel van deze computer, en `omarchy security ssh key` zegt dat. Verwijder die regel om de TPM-sleutel te gebruiken, of behoud beide: `~/.config/systemd/user/ssh-tpm-agent.service.d/10-omarchy.conf` laat zien hoe je de TPM-agent ook 1Password's sleutels laat bereiken.

## De firewall

De firewall staat standaard aan en blokkeert al het inkomende verkeer, met een paar uitzonderingen:

| Toegestaan inkomend | Waarom |
| --- | --- |
| Poort 53317 | Bestanden delen met [LocalSend](https://localsend.org/) |
| Multicast DNS (poort 5353) | Laat printers en andere apparaten op je netwerk elkaar vinden. Het kondigt daar ook de naam van je computer aan. |
| Ping, DHCP, en UPnP discovery | UFW's standaardtoelatingen, inclusief een adres krijgen van je router |
| DNS-query's van Docker-containers | Alleen geaccepteerd op het Docker bridge-adres (172.17.0.1), de eigen resolver van de computer, vanuit de privé-adresbereiken die Docker aan zijn containers geeft |

Er zijn nog twee dingen afgesloten waarvan je misschien verwacht dat ze openstaan:

- **SSH staat uit** totdat je het inschakelt via _Instellen > Beveiliging > SSH > Inloggen toestaan_, wat je SSH-sleutel autoriseert, inloggen met wachtwoord uitschakelt, en pas dan poort 22 opent (met snelheidsbeperking tegen brute force). _Inloggen stoppen_ in hetzelfde menu schakelt het weer uit.
- **Docker kan niet per ongeluk poorten naar de wereld openen.** Omarchy gebruikt de [ufw-docker](https://github.com/chaifeng/ufw-docker)-instelling om te voorkomen dat je containers worden blootgesteld.

## Waar je software vandaan komt

Standaard vertrouwt Omarchy alleen op pakketten uit Arch's eigen core/extra/multilib-repositories (die van Arch Linux ARM op ARM-machines) en zijn eigen Omarchy Package Repository. De ingebouwde browser- en editor-installatieprogramma's gebruiken deze repositories ook. Je kunt nog steeds software uit de AUR installeren met _Installeren > AUR_.

Omarchy's distributie-infrastructuur (de ISO's, de Omarchy-pakketten, de Arch-mirror) wordt gehost op Cloudflare's CDN, achter zijn DDoS-bescherming, wat hem beschikbaar houdt. Alles is ondertekend, zie [ondertekeningssleutels](#signing-keys).

## Een machine doorgeven die je al hebt gebruikt

Als je je machine aan iemand anders overhandigt, hoef je hem niet opnieuw te installeren. Voer _Verwijderen > Fabrieksreset_ uit in het Omarchy-menu, typ `reset` om te bevestigen, voer je schijfversleutelingswachtwoord in als erom wordt gevraagd, en start opnieuw op.

Dat wist elk gebruikersaccount en alles in `/home`, gooit alle pakketten en systeemwijzigingen weg die je sinds de installatie hebt aangebracht, en wist de identiteit van de machine: netwerkverbindingen, host keys, en alles. Wat terug opstart is de installatiewizard van de eerste keer opstarten, klaar voor zijn nieuwe eigenaar om hun eigen naam en een wachtwoord in te voeren, wat ook de schijf ontgrendelt als hij versleuteld is.

Drie dingen om eerst te weten:

- Het werkt door de basislijn-[snapshot](48-system-snapshots.md) te herstellen die het installatieprogramma maakt, dus het is alleen beschikbaar op machines die vanaf de Omarchy ISO zijn geïnstalleerd.
- Een fabrieksreset is geen veilige wissing. Op een onversleutelde schijf verwijdert hij je bestanden, en op een versleutelde schijf wijzigt hij het wachtwoord zonder opnieuw te versleutelen wat er was. Als de gegevens gevoelig waren, gebruik dan de veilige wisprocedure van de schijffabrikant voordat je opnieuw installeert en de machine overhandigt.
- Als je Secure Boot hebt ingeschakeld, [schakel het dan uit](#turn-off-secure-boot) vóór de reset. Een machine die voor Secure Boot naar systemd-boot is verplaatst, gaat terug naar zijn oorspronkelijke bootloader, dus zijn volgende eigenaar stelt Secure Boot vanaf het begin in.

## Ondertekeningssleutels

Elke Omarchy ISO en elk pakket is ondertekend, zodat je kunt controleren dat wat je hebt gedownload is wat Omarchy heeft gepubliceerd. De openbare sleutel voor alle ISO-handtekeningen en Omarchy repo-pakketten is `40DFB630FF42BCFFB047046CF0134EE680CAC571` ([verifieer op openpgp.org](https://keys.openpgp.org/search?q=pkgs%40omarchy.org)). Het `omarchy/omarchy-keyring`-pakket bevat hem ook, en is hoe elke toekomstige sleutelwijziging je machine bereikt.

Je kunt de handtekening voor elke ISO-release vinden door `.sig` aan zijn URL toe te voegen, zoals `https://iso.omarchy.org/omarchy-x.x.x-x86.iso.sig`, `https://iso.omarchy.org/omarchy-x.x.x-aarch64.iso.sig`, of `https://iso.omarchy.org/omarchy-x.x.x-snapdragon.iso.sig`. De ISO's van de China-editie beginnen in plaats daarvan met `omarchy-cn`, zoals `https://iso.omarchy.cn/omarchy-cn-x.x.x-x86.iso.sig`.

## Secure Boot

Secure Boot laat je computer controleren dat de bootloader (het kleine programma dat Omarchy start) en de kernel zijn ondertekend voordat hij ze start, zodat niets waarmee is geknoeid bij het opstarten kan laden. Je hebt het niet nodig voor alledaags gebruik, maar sommige games wel, zoals [Fortnite](23-gaming.md#fortnite).

Het werkt op de meeste Intel- en AMD-PC's, en op UEFI ARM64-machines met TPM 2.0, ARM SMMU, en de ondertekende ARM64-kernel (`linux-omarchy-efi-signed`, zoals ondersteunde Snapdragon-laptops). Het is niet beschikbaar op Macs, de Raspberry Pi, de Steam Deck, of ARM-machines zonder TPM 2.0 of UEFI Secure Boot-sleutelbeheer.

De makkelijkste manier om het in te stellen is _Instellen > Beveiliging > Secure Boot_ in het Omarchy-menu (`Super + Space`), wat je door de installatie leidt en na elke herstart opnieuw opent. Als dat menu-item er niet is, is Secure Boot niet beschikbaar op deze installatie. De onderstaande stappen zijn hetzelfde, maar dan met de hand gedaan. Controleer op MSI-borden ook de firmware-preset in stap 4 van [Secure Boot inschakelen](#turn-on-secure-boot).

Verschillende stappen gebeuren in je UEFI-instellingen, het firmware-instellingenscherm dat vroeger de BIOS werd genoemd. `systemctl reboot --firmware-setup` start er rechtstreeks naartoe opnieuw op.

### Voordat je begint

Weet wat je opgeeft:

- Hibernatie werkt niet zolang Secure Boot aanstaat.
- Sommige oudere snapshots kunnen niet worden hersteld.

Controleer daarna elk van deze:

- **Windows met BitLocker?** [Pauzeer BitLocker](#windows-and-bitlocker) voordat je iets wijzigt in je UEFI-instellingen.
- **Up-to-date?** Voer `omarchy update` uit en start opnieuw op als het je dat vraagt.
- **TPM 2.0 en IOMMU aan?** Schakel in je UEFI-instellingen **TPM 2.0** in, de beveiligingschip in je computer (vaak Intel PTT of AMD fTPM genoemd), en **IOMMU**, wat afschermt wat apparaten in het geheugen kunnen bereiken (Intel VT-d of AMD-Vi).
- **Kun je de Secure Boot-sleutels wissen?** Je UEFI-instellingen moeten je dat laten doen. Sommige laptops, zoals veel Razer Blades, doen dat niet, en kunnen Secure Boot nog niet gebruiken.
- **Nog steeds op Limine met een MBR-schijf?** Voordat Omarchy voor Secure Boot naar systemd-boot kan overschakelen, moet de schijf met je EFI-systeempartitie GPT gebruiken. De overschakeling stopt voordat hij wijzigingen aanbrengt als hij MBR (`dos`) vindt.
- **Welke bootloader?** Voer `omarchy boot backend` uit. Als het `limine` zegt, moet je het menu gebruiken in plaats van de onderstaande stappen, omdat het je computer eerst verplaatst naar systemd-boot, de bootloader die Secure Boot nodig heeft. Dat kost twee herstarts en kan niet ongedaan worden gemaakt. De verplaatsing verwijdert je oudere snapshots, en Windows kan uit het opstartmenu vallen, dus zorg ervoor dat het eigen opstartmenu van je computer Windows kan starten voordat je begint.

### Secure Boot inschakelen

1. Controleer of je computer er klaar voor is.

   ```bash
   sudo omarchy boot secure --check
   ```

   Als het niets afdrukt, ben je er klaar voor. Als het een probleem meldt, los het dan op (zie [Probleemoplossing](#troubleshooting)) en voer de controle opnieuw uit.

2. Als je Omarchy Secure Boot al hebt ingesteld en zijn sleutels hebt behouden, of als je je sleutels beheert met `sbctl`, sla dan over naar stap 3. Als je vertrouwt op andere aangepaste Secure Boot-sleutels, stop dan hier en overleg met degene die die sleutels beheert. Ze wijzigen kan een ander besturingssysteem stoppen met opstarten. Start anders opnieuw op naar je UEFI-instellingen met `systemctl reboot --firmware-setup` en volg de onderstaande stappen voor je firmware om Setup Mode te openen. Bewaar je laatste wijzigingen en start Omarchy op.

3. Schrijf terug in Omarchy de Secure Boot-sleutels in:

   ```bash
   sudo omarchy boot secure enable
   ```

   Start op de Snapdragon X2 HP OmniBook Ultra 14 rechtstreeks opnieuw op naar de UEFI-instellingen met `systemctl reboot --firmware-setup` en stel **Secure Boot** in op **Enabled** voordat je Omarchy opstart. Bij de eerste keer opstarten onmiddellijk na **Clear All Secure Boot Keys** kan HP-firmware nieuw ingeschreven sleutels eenmaal wissen (zelfs wanneer je UEFI rechtstreeks opent); als UEFI nog steeds **Platform Key: Not Enrolled** toont, sluit dan af zonder op te slaan, schrijf nog eenmaal in, en schakel daarna **Secure Boot** in UEFI in. Start op andere modellen normaal opnieuw op.

4. De meeste computers schakelen Secure Boot hierna vanzelf in. Als die van jou dat niet doet, schakel het dan in in je UEFI-instellingen. Stel op ASUS-borden ook **OS Type** in op **Windows UEFI Mode**.

   Als je UEFI-instellingen op MSI-borden een **Secure Boot Preset**-optie hebben, zorg er dan voor dat hij is ingesteld op **Maximum Security**, zelfs als Secure Boot automatisch is ingeschakeld. Doe dit voordat je BitLocker hervat als je het hebt gepauzeerd. De **Hardware/OS Compatibility**-preset kan opstartcomponenten toestaan die niet slagen voor handtekeningcontroles.

5. Controleer dat het werkt. Elke regel moet `PASS` zeggen:

   ```bash
   sudo omarchy boot secure status
   ```

6. Als je BitLocker hebt gepauzeerd, start dan op naar Windows en [schakel het weer in](#windows-and-bitlocker).

### Secure Boot-sleutels wissen

Gebruik de stappen voor je firmware om Setup Mode te openen. Kies op andere merken de optie die **alle** Secure Boot-sleutels wist. Kies **Restore Factory Keys** alleen wanneer die stappen daarom vragen. Vermijd **Reset All Keys** en **Reset BIOS Defaults**. Menunamen verschillen per model, dus raadpleeg de handleiding van je computer als je de optie niet kunt vinden.

| Merk | Waar je het vindt |
|---|---|
| **Dell / Alienware** | _Boot Configuration > Secure Boot > Expert Key Management_: schakel **Custom Mode** in, daarna **Delete All Keys**. Laat Custom Mode aanstaan. Stel op modellen met een InsydeH2O _Security_-menu (zoals de XPS 13 DX13260) **Secure Boot** in op **Enabled**, **Select Secure Mode** op **Audit Mode**, schakel daarna onder _Expert Key Management_ **Custom Mode** in en stel **Delete all Keys** in op **YES**; accepteer elke bevestigingscode die bij het opnieuw opstarten wordt getoond. Zie [Probleemoplossing](#troubleshooting). Als het scherm daarna zwart blijft bij het opstarten op een desktop met een grafische kaart, steek de monitor dan in het moederbord. |
| **Lenovo / ThinkPad** | _Security > Secure Boot_: **Clear All Secure Boot Keys**. Op sommige modellen wist **Reset to Setup Mode** ze niet allemaal. |
| **ASUS** | _Boot > Secure Boot_: stel **Secure Boot Mode** in op **Custom**, daarna _Key Management > Clear Secure Boot Keys_. |
| **MSI** | _Settings > Security > Secure Boot_: stel **Secure Boot Mode** in op **Custom**, schakel **Provision Factory Default Keys** uit, daarna _Key Management > Delete All Secure Boot Variables_. |
| **Gigabyte / AORUS** | _Boot > Secure Boot_: stel **Secure Boot Mode** in op **Custom**, daarna _Key Management > Reset to Setup Mode_. Antwoord nee als het aanbiedt om te **Reset without saving**. |
| **ASRock** | _Security > Secure Boot_: stel **Secure Boot Mode** in op **Custom**, daarna _Key Management > Clear Secure Boot Keys_. |
| **HP / OMEN** | _Security > Secure Boot Configuration_ (of _Boot Options_ op OmniBook): **Clear All Secure Boot Keys**, bevestig daarna wanneer je opnieuw opstart. |
| **Framework** | _Security > Secure Boot > PK Options_: verwijder alleen de **Platform Key (PK)**. Laat **Enforce Secure Boot** zoals het is terwijl je de PK verwijdert. Vermijd **Erase all Secure Boot Settings**, wat de Secure Boot-status voor Linux kan verbergen op getroffen firmware. Als je de sleutels al hebt gewist, schakel **Enforce Secure Boot** dan uit, kies **Restore Secure Boot to Factory Settings**, bewaar daarna en start Omarchy eenmaal op. Ga terug naar de firmware om de PK te verwijderen en laat **Enforce Secure Boot** uitstaan totdat Omarchy zijn sleutels inschrijft. Schakel na het inschrijven en opnieuw opstarten **Enforce Secure Boot** weer in in UEFI als Secure Boot uit blijft staan. |

### Windows en BitLocker

BitLocker is Windows' schijfversleuteling, en het kan zijn herstelsleutel eisen wanneer de opstartinstelling verandert. Dus als je ook Windows met BitLocker gebruikt, pauzeer het dan terwijl je Secure Boot instelt. (Pauzeren is hier genoeg. Omarchy naast Windows installeren is anders: daarvoor moet BitLocker [volledig worden uitgeschakeld](04-dual-boot-install.md#bitlocker).)

Bewaar eerst je 48-cijferige herstelsleutel ergens anders dan op deze computer. Open daarna, voordat je UEFI-instellingen wijzigt, een terminal als administrator in Windows en voer uit:

```powershell
manage-bde -protectors -disable C: -RebootCount 0
```

Wanneer je er klaar voor bent om BitLocker weer in te schakelen, start Windows dan vanuit het eigen opstartmenu van je computer en voer dit uit in een administratorterminal.

```powershell
manage-bde -protectors -enable C:
```

### Secure Boot uitschakelen

1. Als je Windows met BitLocker gebruikt, [pauzeer het dan](#windows-and-bitlocker) eerst.
2. Start opnieuw op naar je UEFI-instellingen met `systemctl reboot --firmware-setup` en stel **Secure Boot** in op **Disabled**.
3. Voer terug in Omarchy uit:

   ```bash
   sudo omarchy boot secure disable
   ```

4. Als je BitLocker hebt gepauzeerd, start dan op naar Windows en [schakel het weer in](#windows-and-bitlocker).

### Probleemoplossing

| Probleem | Oplossing |
|---|---|
| De controle noemt DKMS-modules | DKMS-modules zijn drivers die je computer zelf heeft gebouwd, en Secure Boot kan die niet laden. Verwijder het `-dkms`-pakket dat hij noemt en zijn achtergebleven map in `/var/lib/dkms`, of vervang het door Omarchy's ondertekende versie, zoals `linux-omarchy-nvidia-open` voor `nvidia-open-dkms`. Voer voor Xbox-controllers `omarchy install gaming xbox-controllers` uit. Ondertekende drivers hebben `linux-omarchy` nodig als je enige kernel, en dat hij niet wordt tegengehouden van updates. |
| TPM 2.0 ontbreekt | Schakel **TPM 2.0** (Intel PTT of AMD fTPM) in in je UEFI-instellingen. Als er een PCR bank-instelling is, kies dan **SHA-256**. |
| IOMMU is niet beschikbaar | Schakel **Intel VT-d** of **AMD-Vi** in in je UEFI-instellingen. |
| `iommu.passthrough=0 missing or overridden` | Voer `sudo omarchy boot rebuild` uit en start opnieuw op. |
| Een `immutable` sleutelfout tijdens het inschrijven | Een bestaande firmware-sleutel kan het inschrijven blokkeren. Als je instelt met nieuwe sleutels, volg dan de [instructies voor je firmware](#clearing-secure-boot-keys) om Setup Mode te openen. |
| De installatie blijft je vragen om de sleutels te wissen, of de UEFI biedt alleen **Audit Mode** aan | Wis op getroffen Dell-firmware alle Secure Boot-sleutels en selecteer **Audit Mode** in UEFI. Stel op XPS 13 DX13260 InsydeH2O-firmware (tabblad _Security_) **Secure Boot** in op **Enabled**, **Select Secure Mode** op **Audit Mode**, stel daarna onder _Expert Key Management_ **Custom Mode** in op **Enabled** en **Delete all Keys** op **YES**, en accepteer de bevestigingscode die bij het opnieuw opstarten wordt getoond. Secure Boot-handhaving blijft uitstaan zolang de firmware in Audit Mode staat. Start Omarchy op en open _Instellen > Beveiliging > Secure Boot_. Kies **Secure Boot-sleutels opnieuw inschrijven** als dat wordt aangeboden, bevestig daarna **Secure Boot nu inschakelen?** en volg de herstartinstructies van de wizard. |
| `SecureBoot=0` na opnieuw opstarten | Schakel **Secure Boot** in in je UEFI-instellingen. Stel op ASUS-borden ook **OS Type** in op **Windows UEFI Mode**. |
| Een `extra signature`-fout | Een ander hulpmiddel, zoals `sbctl sign`, heeft Omarchy's opstartbestanden opnieuw ondertekend. Voer `sudo omarchy boot secure status` uit en gebruik `sudo sbctl remove-file <path>` voor elk pad dat op de `sbctl tracking`-regel staat. Als de fout de kernel noemt, installeer hem dan opnieuw met `sudo pacman -S linux-omarchy`. Als hij de loader noemt, voer dan `sudo pacman -S systemd-boot-omarchy-signed` uit. Voer daarna `sudo omarchy boot rebuild` uit. Gebruik `sbctl sign` niet op Omarchy's bestanden. |
| Fabrieksreset of snapshot-herstel weigert uit te voeren | [Schakel Secure Boot uit](#turn-off-secure-boot) eerst. |
