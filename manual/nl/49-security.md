# Beveiliging

Omarchy neemt beveiliging extreem serieus. Dit is bedoeld als een besturingssysteem dat je kunt gebruiken om _Real Work_ te doen in de _Real World_, waar een laptop verliezen niet tot een beveiligingsnoodgeval mag leiden. Standaard, zonder dat je iets hoeft in te stellen:

- **De huidige Omarchy ISO versleutelt je systeem en bestanden.** Het gebruikt LUKS, de standaard Linux-schijfversleuteling. Je schijfwachtwoord beschermt je bestanden als je computer verloren raakt of wordt gestolen. Oudere installaties zijn mogelijk zonder versleuteling ingesteld.
- **De firewall staat aan.** Al het inkomende verkeer wordt geblokkeerd, behalve het beetje dat een thuisnetwerk nodig heeft. Zie [de firewall](#the-firewall).
- **Beveiligingsfixes komen snel beschikbaar.** Arch, de distributie waarop Omarchy is gebouwd, is een rolling distributie, dus een fix voor elke kwetsbaarheid is beschikbaar zodra die is verpakt. Voer `omarchy update` uit en je hebt hem.
- **Je software komt van een korte lijst met bronnen.** Zie [waar je software vandaan komt](#where-your-software-comes-from).

De rest van dit hoofdstuk gaat over wat je kunt veranderen: je wachtwoorden, wanneer de machine erom vraagt, hoe je een machine doorgeeft, en Secure Boot. Voor inloggen met vingerafdruk en FIDO2, zie [hardware-authenticatie](38-hardware-authentication.md).

## Je wachtwoorden wijzigen

Een versleutelde installatie heeft twee wachtwoorden: één ontgrendelt de schijf bij het opstarten, het andere is voor inloggen en `sudo`. Bij de installatie worden ze hetzelfde gemaakt, en _Update > Password_ in het Omarchy-menu (`Super + Space`) wijzigt beide samen, zodat ze hetzelfde blijven. Het vraagt om het huidige schijfwachtwoord, daarna het nieuwe, wijzigt dat van de schijf, en stelt vervolgens je inlogwachtwoord zo in dat het overeenkomt.

- Op een machine zonder schijfversleuteling wijzigt het alleen je inlogwachtwoord.
- Als een wijziging wordt onderbroken, voer _Update > Password_ opnieuw uit. Het vraagt om het wachtwoord dat de schijf nu ontgrendelt, voltooit de wijziging, en stelt je inlogwachtwoord daarop in.
- Om het wachtwoord van een andere versleutelde schijf te wijzigen, voer je `omarchy drive password` uit in een terminal.

## Wachtwoordloos sudo

Soms wil je dat `sudo` stopt met vragen, meestal wanneer een AI-agent een lange reeks systeemwerk voor je doet. _Setup > Security > Passwordless Sudo_ zet dat aan, en het blijft aan, ook na opnieuw opstarten, tot je het uitzet. Een waarschuwingsicoon, rood in de meeste thema's, staat de hele tijd naast de andere indicatoren in de bovenbalk. Klik erop, of voer de opdracht opnieuw uit, om wachtwoordloos sudo uit te zetten. Vanuit een terminal is het `omarchy security passwordless sudo`.

Als de opdracht een autorisatie- of opruimfout meldt, los die dan op voordat je het opnieuw probeert: een fout betekent niet dat wachtwoordloos sudo uit staat.

Wees hier nuchter over: zolang het aan staat, kan alles dat als jouw gebruiker draait alles als root doen zonder dat erom wordt gevraagd. Dat is precies de bedoeling, en ook precies het risico.

## Schijfvergrendeling

Op een computer met een TPM 2.0-beveiligingschip koppelt _Setup > Security > Disk Lock_ je versleutelde schijf aan deze computer. Je typt nog steeds hetzelfde schijfwachtwoord bij het opstarten, maar het werkt alleen samen met de chip, zodat iemand die de schijf eruit haalt, of hem kopieert, hem niet kan openen met alleen het wachtwoord. Een nieuwe installatie zet dit normaal vanzelf aan wanneer de computer het ondersteunt, maar laat het uit op een versleutelde schijf die je zelf hebt voorbereid.

Als je het aanzet, krijg je een herstelsleutel, tenzij de schijf er al een heeft. Bewaar hem in je wachtwoordmanager: hij opent de schijf als de chip ooit wordt gereset of vervangen. Kies Disk Lock opnieuw om het uit te zetten, wat je moet doen voordat je de schijf naar een andere computer verplaatst of het moederbord vervangt. In een terminal doet `omarchy security tpm` hetzelfde.

## Wachtwoordloos inloggen

Sommige machines moeten opstarten zonder dat er iemand is om het schijfwachtwoord te typen: een machine op afstand, een thuisserver, of een die je aan een agent hebt gegeven. _Setup > Security > Passwordless Login_ plaatst een sleutel die de schijf ontgrendelt in het opstartimage, zodat de machine rechtstreeks naar je bureaublad opstart. Ontwaken uit de slaapstand stopt ook met vragen om je wachtwoord. Het blijft aan, met een waarschuwingsicoon in de bovenbalk, tot je op dat icoon klikt of het opnieuw uitvoert om het uit te zetten, wat de sleutel van de schijf verwijdert.

Zolang het aan staat, beschermt de versleuteling de machine niet langer tegen iemand die hem meeneemt: de sleutel reist met hem mee. Zet het alleen aan zolang je het nodig hebt. (Voor installaties van zulke machines zonder toezicht, zie [installaties zonder toezicht](06-unattended-installs.md).)

## SSH-sleutels

Elke computer met een TPM, de beveiligingschip die sinds 2016 in de meeste laptops is ingebouwd, kan een eigen SSH-sleutel hebben, gebonden aan die chip. Er wordt nooit iets geheims tussen je computers gekopieerd, en een laptop verliezen betekent één sleutel verwijderen. Voer `omarchy security ssh key` uit om de openbare sleutel van deze computer te zien. De eerste keer maakt het er een aan.

De sleutel werkt zonder wachtwoordzin of prompt, en zijn bestand is nutteloos op elke andere machine, zodat hij niet kan worden gekopieerd en elders kan worden gebruikt. Een programma dat als jou op deze computer draait, kan hem nog steeds gebruiken zolang het draait. TPM-sleutels zijn ECDSA, niet Ed25519, wat GitHub en OpenSSH beide accepteren.

Een computer zonder TPM, zoals een Apple Silicon Mac, krijgt geen sleutel van Omarchy. Neem je eigen mee, met een wachtwoordzin.

Om de sleutel tussen je computers te gebruiken, log je in met `gh auth login` om Publish en Revoke in het SSH-menu te tonen.

1. Kies _Setup > Security > SSH > Publish Key to GitHub_ op elke computer, of voer `omarchy security ssh publish` uit. Het maakt de sleutel aan als er nog geen is, kopieert hem, en opent de pagina van GitHub om hem toe te voegen. Geef hem als titel de naam van de computer, zodat je ze uit elkaar kunt houden. Dat is ook wat je in staat stelt om `git push` via SSH te doen.
2. Op een computer waarop je wilt inloggen, kies je _Setup > Security > SSH > Allow Logins_ en kies je ervoor om je sleutels van GitHub te halen.
3. Wanneer je een computer toevoegt of buiten gebruik stelt, kies je _Setup > Security > SSH > Sync Keys from GitHub_ (of voer je `omarchy security ssh sync` uit) op de computers waarop je inlogt. Het voegt de sleutels toe die sindsdien zijn gepubliceerd en verwijdert de sleutels die je van GitHub hebt verwijderd. Sleutels die je handmatig hebt toegevoegd, worden met rust gelaten. Elk account is vastgepind aan zijn GitHub-account-ID, zodat als iemand anders ooit je gebruikersnaam overneemt, sync weigert in plaats van hun sleutels binnen te laten. Na het hernoemen van je eigen account, synchroniseer je de nieuwe naam.

Om een computer buiten gebruik te stellen, of een computer die je kwijt bent af te snijden, kies je _Setup > Security > SSH > Revoke Key on GitHub_ (of voer je `omarchy security ssh revoke` uit). Het opent de pagina van GitHub met je sleutels en toont de vingerafdruk van deze computer, zodat je de juiste kunt verwijderen, en synchroniseer daarna zoals in stap 3. Als je de laatste sleutel op je GitHub-account verwijdert, weigert sync in plaats van je buiten te sluiten, dus verwijder zijn `github:`-regel handmatig uit `~/.ssh/authorized_keys`.

Als elke sleutel op een gesynchroniseerd account al lokale SSH-beperkingen heeft, legt sync zijn GitHub-account-ID vast in een `# omarchy-ssh-sync`-commentaar in `~/.ssh/authorized_keys`. Verwijder dat commentaar om te stoppen met synchroniseren terwijl je je beperkte sleutels behoudt.

GitHub verwijdert sleutels die een jaar lang niet met GitHub zijn gebruikt. Een computer die alleen ooit inlogt op je andere computers valt op die manier af, en de volgende sync verwijdert zijn toegang.

## SSH-agent

Op een computer met een TPM draait Omarchy standaard een SSH-agent: de TPM-agent, die de sleutel van deze computer bewaart. Andere sleutels die je met `ssh-add` toevoegt, gaan verder naar de eigen agent van OpenSSH erachter, zodat één agent beide bedient, en je de wachtwoordzin van een sleutel eenmaal per login typt.

Als je eerder de oudere gcr-agent hebt ingesteld, liet Omarchy die met rust. Kies _Setup > Security > SSH > Switch to TPM_ om over te stappen, log daarna uit en weer in. Het maakt de sleutel van deze computer aan, en als `~/.ssh/config` ssh naar gcr stuurt, verwijst het die regel naar de TPM-agent en bewaart het het oude bestand als `~/.ssh/config.bak`. Voer `ssh-add path/to/private-key` uit na elke login om een sleutel te ontgrendelen die gcr vroeger ontgrendelde vanuit je keyring.

Als je 1Password voor SSH gebruikt, stuurt zijn `IdentityAgent`-regel in `~/.ssh/config` ssh voorbij de sleutel van deze computer, en `omarchy security ssh key` zegt dat. Verwijder die regel om de TPM-sleutel te gebruiken, of behoud beide: `~/.config/systemd/user/ssh-tpm-agent.service.d/10-omarchy.conf` laat zien hoe je de TPM-agent ook de sleutels van 1Password laat bereiken.

## De firewall

De firewall staat standaard aan en blokkeert al het inkomende verkeer, met een paar uitzonderingen:

| Toegestaan inkomend | Waarom |
| --- | --- |
| Poort 53317 | [LocalSend](https://localsend.org/) bestanden delen |
| Multicast DNS (poort 5353) | Laat printers en andere apparaten op je netwerk elkaar vinden. Het kondigt daar ook de naam van je computer aan. |
| Ping, DHCP en UPnP-discovery | De standaardtoelatingen van UFW, inclusief een adres krijgen van je router |
| DNS-query's van Docker-containers | Alleen geaccepteerd op het Docker bridge-adres (172.17.0.1), de eigen resolver van de computer, vanuit de privé-adresbereiken die Docker aan zijn containers geeft |

Twee andere dingen zijn afgesloten waarvan je misschien verwacht dat ze open zijn:

- **SSH staat uit** tot je het aanzet via _Setup > Security > SSH > Allow Logins_, wat je SSH-sleutel autoriseert, wachtwoordlogins uitschakelt, en pas daarna poort 22 opent (met snelheidsbeperking tegen brute force). _Stop Logins_ in hetzelfde menu zet het weer uit.
- **Docker kan niet per ongeluk poorten naar de wereld openen.** Omarchy gebruikt de [ufw-docker](https://github.com/chaifeng/ufw-docker)-opzet om te voorkomen dat je containers worden blootgesteld.

## Waar je software vandaan komt

Standaard vertrouwt Omarchy alleen op pakketten uit de eigen core/extra/multilib-repositories van Arch (die van Arch Linux ARM op ARM-machines) en zijn eigen Omarchy Package Repository. De ingebouwde installatieprogramma's voor browser en editor gebruiken deze repositories ook. Je kunt nog steeds software uit de AUR installeren via _Install > AUR_.

De distributie-infrastructuur van Omarchy (de ISO's, de Omarchy-pakketten, de Arch-mirror) wordt gehost op de CDN van Cloudflare, achter zijn DDoS-bescherming, wat het beschikbaar houdt. Alles is ondertekend, zie [ondertekeningssleutels](#signing-keys).

## Een machine doorgeven die je al hebt gebruikt

Als je je machine aan iemand anders overdraagt, hoef je hem niet opnieuw te installeren. Voer _Remove > Factory Reset_ uit in het Omarchy-menu, typ `reset` om te bevestigen, voer je schijfversleutelingswachtwoord in als daarom wordt gevraagd, en start opnieuw op.

Dat wist elk gebruikersaccount en alles in `/home`, gooit alle pakketten en systeemwijzigingen weg die je sinds de installatie hebt gemaakt, en wist de identiteit van de machine: netwerkverbindingen, host keys, en alles. Wat terug opstart, is de installatiewizard van de eerste opstart, klaar voor zijn nieuwe eigenaar om hun eigen naam en een wachtwoord in te voeren, wat ook de schijf ontgrendelt als die versleuteld is.

Drie dingen om eerst te weten:

- Het werkt door de baseline [snapshot](48-system-snapshots.md) te herstellen die het installatieprogramma maakt, dus het is alleen beschikbaar op machines die vanaf de Omarchy ISO zijn geïnstalleerd.
- Een fabrieksreset is geen veilig wissen. Op een onversleutelde schijf verwijdert het je bestanden, en op een versleutelde schijf wijzigt het het wachtwoord zonder opnieuw te versleutelen wat er was. Als de gegevens gevoelig waren, gebruik je de secure erase-procedure van de schijffabrikant voordat je opnieuw installeert en de machine overdraagt.
- Als je Secure Boot hebt aangezet, [zet je het uit](#turn-off-secure-boot) vóór de reset. Een machine die voor Secure Boot naar systemd-boot is verplaatst, gaat terug naar zijn oorspronkelijke bootloader, zodat zijn volgende eigenaar Secure Boot vanaf het begin instelt.

## Ondertekeningssleutels

Elke Omarchy ISO en elk pakket is ondertekend, zodat je kunt controleren dat wat je hebt gedownload is wat Omarchy heeft gepubliceerd. De openbare sleutel voor alle ISO-handtekeningen en Omarchy repo-pakketten is `40DFB630FF42BCFFB047046CF0134EE680CAC571` ([verifieer op openpgp.org](https://keys.openpgp.org/search?q=pkgs%40omarchy.org)). Het pakket `omarchy/omarchy-keyring` bevat hem ook, en is hoe elke toekomstige sleutelwijziging je machine bereikt.

Je kunt de handtekening voor elke ISO-release vinden door `.sig` aan zijn URL toe te voegen, zoals `https://iso.omarchy.org/omarchy-x.x.x-x86.iso.sig`, `https://iso.omarchy.org/omarchy-x.x.x-aarch64.iso.sig`, of `https://iso.omarchy.org/omarchy-x.x.x-snapdragon.iso.sig`. De ISO's van de China-editie beginnen in plaats daarvan met `omarchy-cn`, zoals `https://iso.omarchy.cn/omarchy-cn-x.x.x-x86.iso.sig`.

## Secure Boot

Secure Boot laat je computer controleren dat de bootloader (het kleine programma dat Omarchy start) en de kernel zijn ondertekend voordat hij ze start, zodat niets waarmee is geknoeid kan laden bij het opstarten. Je hebt het niet nodig voor alledaags gebruik, maar sommige games wel, zoals [Fortnite](23-gaming.md#fortnite).

Het werkt op de meeste Intel- en AMD-pc's, en op UEFI ARM64-machines met TPM 2.0, ARM SMMU, en de ondertekende ARM64-kernel (`linux-omarchy-efi-signed`, zoals ondersteunde Snapdragon-laptops). Het is niet beschikbaar op Macs, de Raspberry Pi, de Steam Deck, of ARM-machines zonder TPM 2.0 of UEFI Secure Boot-sleutelbeheer.

De gemakkelijkste manier om het in te stellen is _Setup > Security > Secure Boot_ in het Omarchy-menu (`Super + Space`), wat je door de installatie leidt en na elke herstart opnieuw opent. Als dat menu-item er niet is, is Secure Boot niet beschikbaar op deze installatie. De onderstaande stappen zijn hetzelfde, handmatig gedaan. Op MSI-borden controleer je ook de firmware-preset in stap 4 van [Secure Boot aanzetten](#turn-on-secure-boot).

Verscheidene stappen gebeuren in je UEFI-instellingen, het firmware-installatiescherm dat vroeger de BIOS werd genoemd. `systemctl reboot --firmware-setup` start rechtstreeks daarin opnieuw op.

### Voordat je begint

Weet wat je opgeeft:

- Hibernatie werkt niet zolang Secure Boot aan is.
- Sommige oudere snapshots kunnen niet worden hersteld.

Controleer dan elk van deze:

- **Windows met BitLocker?** [Onderbreek BitLocker](#windows-and-bitlocker) voordat je iets wijzigt in je UEFI-instellingen.
- **Up-to-date?** Voer `omarchy update` uit en start opnieuw op als het je daarom vraagt.
- **TPM 2.0 en IOMMU aan?** Zet in je UEFI-instellingen **TPM 2.0** aan, de beveiligingschip in je computer (vaak Intel PTT of AMD fTPM genoemd), en **IOMMU**, wat afschermt wat apparaten in het geheugen kunnen bereiken (Intel VT-d of AMD-Vi).
- **Kun je de Secure Boot-sleutels wissen?** Je UEFI-instellingen moeten je dat laten doen. Sommige laptops, zoals veel Razer Blades, doen dat niet, en kunnen Secure Boot nog niet gebruiken.
- **Nog op Limine met een MBR-schijf?** Voordat Omarchy kan overschakelen naar systemd-boot voor Secure Boot, moet de schijf met je EFI-systeempartitie GPT gebruiken. De overschakeling stopt voordat er wijzigingen worden gemaakt als het MBR (`dos`) vindt.
- **Welke bootloader?** Voer `omarchy boot backend` uit. Als het `limine` zegt, moet je het menu gebruiken in plaats van de onderstaande stappen, omdat het je computer eerst verplaatst naar systemd-boot, de bootloader die Secure Boot nodig heeft. Dat kost twee herstarts en kan niet ongedaan worden gemaakt. De verplaatsing verwijdert je oudere snapshots, en Windows kan uit het bootmenu vallen, dus zorg ervoor dat het eigen bootmenu van je computer Windows kan starten voordat je begint.

### Secure Boot aanzetten

1. Controleer of je computer er klaar voor is.

   ```bash
   sudo omarchy boot secure --check
   ```

   Als het niets afdrukt, ben je klaar. Als het een probleem meldt, los je het op (zie [Problemen oplossen](#troubleshooting)) en voer je de controle opnieuw uit.

2. Als je Omarchy Secure Boot al hebt ingesteld en zijn sleutels hebt bewaard, of als je je sleutels beheert met `sbctl`, ga je naar stap 3. Als je vertrouwt op andere aangepaste Secure Boot-sleutels, stop je hier en overleg je met wie die sleutels beheert. Ze wijzigen kan een ander besturingssysteem ervan weerhouden op te starten. Herstart anders in je UEFI-instellingen met `systemctl reboot --firmware-setup` en volg de onderstaande stappen voor je firmware om Setup Mode te betreden. Bewaar je laatste wijzigingen en start Omarchy.

3. Terug in Omarchy registreer je de Secure Boot-sleutels:

   ```bash
   sudo omarchy boot secure enable
   ```

   Op de Snapdragon X2 HP OmniBook Ultra 14 herstart je rechtstreeks in de UEFI-instellingen met `systemctl reboot --firmware-setup` en stel je **Secure Boot** in op **Enabled** voordat je Omarchy start. Bij de eerste opstart onmiddellijk na **Clear All Secure Boot Keys** kan HP-firmware nieuw geregistreerde sleutels eenmaal wissen (zelfs wanneer je UEFI rechtstreeks betreedt); als UEFI nog steeds **Platform Key: Not Enrolled** toont, sluit je af zonder op te slaan, registreer je nog een keer, en zet je daarna **Secure Boot** aan in UEFI. Op andere modellen start je normaal opnieuw op.

4. De meeste computers zetten Secure Boot hierna vanzelf aan. Als die van jou dat niet doet, zet je het aan in je UEFI-instellingen. Stel op ASUS-borden ook **OS Type** in op **Windows UEFI Mode**.

   Op MSI-borden zorg je ervoor, als je UEFI-instellingen een **Secure Boot Preset**-optie hebben, dat die is ingesteld op **Maximum Security**, zelfs als Secure Boot automatisch aanging. Doe dit voordat je BitLocker hervat als je het hebt onderbroken. De preset **Hardware/OS Compatibility** kan bootcomponenten toestaan die handtekeningcontroles niet doorstaan.

5. Controleer dat het werkt. Elke regel moet `PASS` zeggen:

   ```bash
   sudo omarchy boot secure status
   ```

6. Als je BitLocker hebt onderbroken, start je Windows en [zet je het weer aan](#windows-and-bitlocker).

### Secure Boot-sleutels wissen

Gebruik de stappen voor je firmware om Setup Mode te betreden. Kies op andere merken de optie die **alle** Secure Boot-sleutels wist. Kies **Restore Factory Keys** alleen wanneer die stappen daarom vragen. Vermijd **Reset All Keys** en **Reset BIOS Defaults**. Menunamen variëren tussen modellen, dus raadpleeg de handleiding van je computer als je de optie niet kunt vinden.

| Merk | Waar je het vindt |
|---|---|
| **Dell / Alienware** | _Boot Configuration > Secure Boot > Expert Key Management_: schakel **Custom Mode** in, daarna **Delete All Keys**. Laat Custom Mode aan. Op modellen met een InsydeH2O _Security_-menu (zoals de XPS 13 DX13260) stel je **Secure Boot** in op **Enabled**, **Select Secure Mode** op **Audit Mode**, schakel je daarna onder _Expert Key Management_ **Custom Mode** in en stel je **Delete all Keys** in op **YES**; accepteer elke bevestigingscode die bij herstart wordt getoond. Zie [Problemen oplossen](#troubleshooting). Als het scherm daarna bij het opstarten zwart blijft op een desktop met een grafische kaart, steek je de monitor in het moederbord in plaats daarvan. |
| **Lenovo / ThinkPad** | _Security > Secure Boot_: **Clear All Secure Boot Keys**. Op sommige modellen wist **Reset to Setup Mode** ze niet allemaal. |
| **ASUS** | _Boot > Secure Boot_: stel **Secure Boot Mode** in op **Custom**, daarna _Key Management > Clear Secure Boot Keys_. |
| **MSI** | _Settings > Security > Secure Boot_: stel **Secure Boot Mode** in op **Custom**, zet **Provision Factory Default Keys** uit, daarna _Key Management > Delete All Secure Boot Variables_. |
| **Gigabyte / AORUS** | _Boot > Secure Boot_: stel **Secure Boot Mode** in op **Custom**, daarna _Key Management > Reset to Setup Mode_. Antwoord nee als het aanbiedt om **Reset without saving** te doen. |
| **ASRock** | _Security > Secure Boot_: stel **Secure Boot Mode** in op **Custom**, daarna _Key Management > Clear Secure Boot Keys_. |
| **HP / OMEN** | _Security > Secure Boot Configuration_ (of _Boot Options_ op OmniBook): **Clear All Secure Boot Keys**, bevestig daarna wanneer je opnieuw opstart. |
| **Framework** | _Security > Secure Boot > PK Options_: verwijder alleen de **Platform Key (PK)**. Laat **Enforce Secure Boot** zoals het is terwijl je de PK verwijdert. Vermijd **Erase all Secure Boot Settings**, wat de Secure Boot-status voor Linux kan verbergen op getroffen firmware. Als je de sleutels al hebt gewist, zet je **Enforce Secure Boot** uit, kies je **Restore Secure Boot to Factory Settings**, sla je daarna op en start je Omarchy eenmaal. Keer terug naar firmware om de PK te verwijderen en laat **Enforce Secure Boot** uit tot Omarchy zijn sleutels registreert. Zet na het registreren en opnieuw opstarten **Enforce Secure Boot** weer aan in UEFI als Secure Boot uit blijft. |

### Windows en BitLocker

BitLocker is de schijfversleuteling van Windows, en het kan om zijn herstelsleutel vragen wanneer de bootopzet verandert. Dus als je ook Windows met BitLocker gebruikt, onderbreek je het terwijl je Secure Boot instelt. (Onderbreken is hier genoeg. Omarchy naast Windows installeren is anders: daarvoor moet BitLocker [volledig worden uitgezet](04-dual-boot-install.md#bitlocker).)

Bewaar eerst je 48-cijferige herstelsleutel ergens anders dan deze computer. Open daarna, voordat je UEFI-instellingen wijzigt, een terminal als administrator in Windows en voer je uit:

```powershell
manage-bde -protectors -disable C: -RebootCount 0
```

Wanneer je klaar bent om BitLocker weer aan te zetten, start je Windows vanuit het eigen bootmenu van je computer en voer je dit uit in een administratorterminal.

```powershell
manage-bde -protectors -enable C:
```

### Secure Boot uitzetten

1. Als je Windows met BitLocker gebruikt, [onderbreek je het](#windows-and-bitlocker) eerst.
2. Herstart in je UEFI-instellingen met `systemctl reboot --firmware-setup` en stel **Secure Boot** in op **Disabled**.
3. Terug in Omarchy voer je uit:

   ```bash
   sudo omarchy boot secure disable
   ```

4. Als je BitLocker hebt onderbroken, start je Windows en [zet je het weer aan](#windows-and-bitlocker).

### Problemen oplossen

| Probleem | Oplossing |
|---|---|
| De controle vermeldt DKMS-modules | DKMS-modules zijn drivers die je computer zelf heeft gebouwd, en Secure Boot kan die niet laden. Verwijder het `-dkms`-pakket dat het noemt en zijn overgebleven map in `/var/lib/dkms`, of vervang het door de ondertekende versie van Omarchy, zoals `linux-omarchy-nvidia-open` voor `nvidia-open-dkms`. Voor Xbox-controllers voer je `omarchy install gaming xbox-controllers` uit. Ondertekende drivers vereisen dat `linux-omarchy` je enige kernel is, en niet wordt weerhouden van updates. |
| TPM 2.0 ontbreekt | Zet **TPM 2.0** (Intel PTT of AMD fTPM) aan in je UEFI-instellingen. Als er een PCR bank-instelling is, kies je **SHA-256**. |
| IOMMU is niet beschikbaar | Zet **Intel VT-d** of **AMD-Vi** aan in je UEFI-instellingen. |
| `iommu.passthrough=0 missing or overridden` | Voer `sudo omarchy boot rebuild` uit en start opnieuw op. |
| Een `immutable` key-fout tijdens registratie | Een bestaande firmware-sleutel kan registratie blokkeren. Als je instelt met nieuwe sleutels, volg je de [instructies voor je firmware](#clearing-secure-boot-keys) om Setup Mode te betreden. |
| Setup blijft je vragen om de sleutels te wissen, of de UEFI biedt alleen **Audit Mode** | Wis op getroffen Dell-firmware alle Secure Boot-sleutels en selecteer **Audit Mode** in UEFI. Op XPS 13 DX13260 InsydeH2O-firmware (_Security_-tab) stel je **Secure Boot** in op **Enabled**, **Select Secure Mode** op **Audit Mode**, stel je daarna onder _Expert Key Management_ **Custom Mode** in op **Enabled** en **Delete all Keys** op **YES**, en accepteer je de bevestigingscode die bij herstart wordt getoond. Secure Boot-handhaving blijft uit terwijl de firmware in Audit Mode is. Start Omarchy en open _Setup > Security > Secure Boot_. Kies **Re-enroll Secure Boot keys** als dat wordt aangeboden, bevestig daarna **Enable Secure Boot now?** en volg de herstartinstructies van de wizard. |
| `SecureBoot=0` na opnieuw opstarten | Zet **Secure Boot** aan in je UEFI-instellingen. Stel op ASUS-borden ook **OS Type** in op **Windows UEFI Mode**. |
| Een `extra signature`-fout | Een ander hulpmiddel, zoals `sbctl sign`, heeft de bootbestanden van Omarchy opnieuw ondertekend. Voer `sudo omarchy boot secure status` uit en gebruik `sudo sbctl remove-file <path>` voor elk pad dat op de `sbctl tracking`-regel wordt vermeld. Als de fout de kernel noemt, herinstalleer je hem met `sudo pacman -S linux-omarchy`. Als het de loader noemt, voer je `sudo pacman -S systemd-boot-omarchy-signed` uit. Voer daarna `sudo omarchy boot rebuild` uit. Gebruik `sbctl sign` niet op de bestanden van Omarchy. |
| Fabrieksreset of snapshot-herstel weigert uit te voeren | [Zet Secure Boot uit](#turn-off-secure-boot) eerst. |
