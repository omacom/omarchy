# Beveiliging

Omarchy neemt beveiliging uiterst serieus. Dit is bedoeld als een besturingssysteem waarmee je _Echt Werk_ kunt doen in de _Echte Wereld_. Waarbij het verliezen van een laptop geen beveiligingsnoodgeval kan worden. Dus dit is wat we doen:

1. *Volledige schijfversleuteling is altijd ingeschakeld*: Dit is de belangrijkste stap om je gegevens fysiek te beveiligen. Als je computer verloren raakt of wordt gestolen, zijn de gegevens volledig versleuteld met standaard LUKS (Linux Unified Key Setup).
2. *Firewall is standaard ingeschakeld*: Al het inkomende verkeer wordt standaard geblokkeerd, met een paar uitzonderingen: poort 53317 voor [LocalSend](https://localsend.org/); DNS-query's naar de eigen resolver van de computer op het Docker bridge-adres (172.17.0.1), geaccepteerd vanuit de privé-adresbereiken die Docker aan zijn containers geeft; en multicast DNS (poort 5353), waarmee printers en andere apparaten in je netwerk elkaar kunnen vinden en waarmee ook de naam van je computer daar wordt aangekondigd. Daarbovenop behoudt de firewall de standaardtoelatingen van UFW voor ping, het verkrijgen van een adres van je router (DHCP) en UPnP-discovery. Zelfs ssh staat uit totdat je het inschakelt via _Setup > Security > SSHD_, wat je SSH-sleutel autoriseert, wachtwoordaanmeldingen uitschakelt en pas daarna poort 22 opent (in frequentie beperkt tegen brute force). We beveiligen zelfs de toegang tot Docker met de [ufw-docker](https://github.com/chaifeng/ufw-docker)-configuratie om te voorkomen dat je containers per ongeluk aan de wereld worden blootgesteld.
3. *Arch heeft altijd de nieuwste updates*: Arch, de onderliggende distro waarop Omarchy is gebouwd, is een rolling distribution. Dit betekent dat elke beveiligingskwetsbaarheid die wordt ontdekt en verholpen in een willekeurig pakket, snel beschikbaar is om te installeren met `omarchy-update`. Zo draai je altijd de nieuwste, veiligste versies van alles.
4. *Omarchy onderhoudt zijn eigen pakketten en mirror*: Omarchy vertrouwt standaard alleen op pakketten uit Arch zijn eigen core/extra/multilib-repositories (die van Arch Linux ARM op ARM-machines) en zijn eigen Omarchy Package Repository. Je kunt software rechtstreeks uit de AUR installeren, maar de basisinstallatie doet dat niet — slechts een paar optionele installaties, zoals de browsers van derden, halen uit de AUR.
5. *Cloudflare beschermt ons tegen DDoS*: De distributie-infrastructuur van Omarchy — de ISO's, de Omarchy-pakketten, de Arch-mirror — wordt beschermd achter het formidabele DDoS-schild van Cloudflare en gehost op hun CDN. Dit zorgt voor uitstekende beschikbaarheid.

## Je wachtwoorden wijzigen

Je hebt twee wachtwoorden op een versleutelde installatie: het wachtwoord waarmee de schijf bij het opstarten wordt ontgrendeld, en het wachtwoord waarmee je je aanmeldt en `sudo` gebruikt. Setup maakt ze hetzelfde. _Update > Password_ in het Omarchy-menu wijzigt beide tegelijk, zodat ze hetzelfde blijven: het vraagt om het huidige schijfwachtwoord, vervolgens om het nieuwe, wijzigt dat van de schijf en stelt vervolgens je aanmeldwachtwoord in zodat het overeenkomt. Zonder schijfversleuteling wijzigt het alleen je aanmeldwachtwoord. Als een wijziging wordt onderbroken, voer _Update > Password_ dan opnieuw uit: het vraagt om het wachtwoord waarmee de schijf nu wordt ontgrendeld, voltooit de wijziging en stelt je aanmeldwachtwoord daarop in. Om het wachtwoord van een andere versleutelde schijf te wijzigen, voer je `omarchy-drive-password` uit in een terminal.

## Een machine doorgeven die je al hebt gebruikt

Als je je machine aan iemand anders overdraagt, hoef je haar niet opnieuw te installeren. Voer _Remove > Factory Reset_ uit in het Omarchy-menu, typ `reset` om te bevestigen, voer indien gevraagd je schijfversleutelingwachtwoord in en herstart. Dat wist elk gebruikersaccount en alles in `/home`, gooit alle pakketten en systeemwijzigingen weg die je sinds de installatie hebt aangebracht, en wist de identiteit van de machine — netwerkverbindingen, host keys en alles. Wat er terug opstart, is de installatiewizard van de eerste opstart, klaar voor de nieuwe eigenaar om de eigen naam en een wachtwoord in te voeren, waarmee ook de schijf wordt ontgrendeld als die versleuteld is.

Het werkt door de basissnapshot te herstellen die het installatieprogramma maakt, dus het is alleen beschikbaar op machines die vanaf de Omarchy ISO zijn geïnstalleerd. En op een schijf die zonder versleuteling is geïnstalleerd, zoals oudere installatieprogramma's toestonden, is een reset een verwijdering in plaats van een veilig wissen, dus als de gegevens gevoelig waren, doe dan in plaats daarvan een nieuwe installatie.

## Wachtwoordloze sudo

Soms wil je dat `sudo` stopt met vragen, meestal wanneer een AI agent een lange reeks systeemwerk voor je doet. _Setup > Security > Passwordless Sudo_ vraagt hoe lang toegang moet worden toegestaan: **15 minuten**, **1 uur**, **1 dag**, of **Permanent**. Er verschijnt een rood waarschuwingsicoon naast de andere indicatoren in de menubalk zolang de toegang actief is. Klik erop of voer de opdracht opnieuw uit om de toegang uit te schakelen. Je kunt ook je eigen aantal minuten (van 1 tot 1440) doorgeven met `omarchy-sudo-passwordless 30`, of `omarchy-sudo-passwordless permanent` gebruiken.

Toegang met een tijdslimiet verloopt automatisch, ook onmiddellijk na het hervatten uit een slaapstand die de deadline heeft overschreden. De computer herstarten beëindigt het vroegtijdig. Permanente toegang blijft behouden na herstarts en blijft ingeschakeld totdat je hem uitschakelt.

Het bijwerken of verwijderen van het instellingenpakket van Omarchy beëindigt elke tijdelijke toekenning voordat de ondersteuning voor het verlopen ervan verandert. Als de opdracht een autorisatie- of opruimfout meldt, los die dan op voordat je probeert een andere toekenning in te schakelen; een fout betekent niet dat wachtwoordloze toegang inactief is.

Wees hier nuchter over: zolang het aanstaat, kan alles wat als jouw gebruiker draait alles als root doen zonder dat erom wordt gevraagd. Dat is precies de bedoeling, en het is ook precies het risico.

## Wachtwoordloos aanmelden

Sommige machines moeten opstarten zonder dat er iemand is om het schijfwachtwoord te typen: een machine op afstand, een thuisserver, of een die je aan een agent hebt overhandigd. _Setup > Security > Passwordless Login_ plaatst een sleutel die de schijf ontgrendelt in de boot image, zodat de machine rechtstreeks naar je desktop opstart, voor de **Volgende opstart**, de **Volgende 3 opstarts**, of **Altijd**. Ontwaken uit de slaapstand stopt ook met om je wachtwoord te vragen. Voer het opnieuw uit om het uit te schakelen, wat de sleutel van de schijf verwijdert.

Zolang het aanstaat, beschermt de versleuteling de machine niet langer tegen iemand die haar meeneemt: de sleutel reist met haar mee. Schakel het alleen in zolang je het nodig hebt.

## Secure Boot

Omarchy biedt opt-in UEFI Secure Boot op x86_64 met door Omarchy ondertekende bootloaders en kernels. Je genereert, bewaart of roteert geen kernel-ondertekeningssleutels op je machine: Omarchy ondertekent de bootloader en kernel centraal, en `omarchy-boot-secure` registreert de openbare Root CA van Omarchy naast de sleutels van Microsoft.

Voordat je Secure Boot inschakelt, controleer je of je machine aan deze vereisten voldoet:

- **x86_64 UEFI-firmware** met **TPM 2.0** en **hardware IOMMU** (Intel VT-d of AMD-Vi) ingeschakeld in de UEFI-instellingen. BIOS/legacy boot, Intel- en T2-Macs, Steam Deck, HP ZBook Ultra G3a 16 en ARM (`aarch64`) worden vandaag niet ondersteund.
- **`systemd-boot` actief:** controleer met `omarchy-boot-backend`. Als je machine Limine gebruikt, schakel dan eerst over met _Update > Secure Bootloader_ (`omarchy-update-secure-bootloader`), wat twee succesvolle opstarts vereist om te voltooien, en bevestig `Switch: active` met `omarchy-boot-switch status`. Overschakelen verwijdert Limine snapshots en kan andere OS-vermeldingen uit het opstartmenu laten vallen.
- **Geen actieve DKMS-modules:** onder kernel lockdown kunnen lokaal gebouwde, niet-ondertekende DKMS-modules niet worden geladen. Verwijder alle `*-dkms`-pakketten en achtergebleven directorystructuren onder `/var/lib/dkms`, of schakel over naar vooraf gebouwde Omarchy-driverpakketten (`linux-omarchy-nvidia-open`, `linux-omarchy-nvidia-580xx`, `linux-omarchy-ipu7`, `linux-omarchy-v4l2loopback`, `linux-omarchy-openrazer`).
- **UEFI Setup Mode (of bestaande `sbctl`-sleutels):** je firmware moet je in staat stellen Secure Boot-sleutels te wissen naar Setup Mode, zodat `omarchy-boot-secure` de Root CA van Omarchy kan registreren. Laptops waarvan de firmware het beheer van Secure Boot-sleutels verbergt (zoals veel Razer Blade-modellen) kunnen geen aangepaste CA's registreren totdat Omarchy een door Microsoft ondertekende shim levert.
- **Afweging voor hibernatie:** kernel lockdown blokkeert het hervatten van niet-geverifieerde hibernatie-images, dus hibernatie is niet beschikbaar zolang Secure Boot is ingeschakeld.

### Secure Boot inschakelen

1. Voer `omarchy update` uit en herstart als er een nieuwe kernel is geïnstalleerd.

2. Installeer de setuptool en controleer je machine voordat je UEFI-instellingen aanraakt:

   ```bash
   omarchy-pkg-add omarchy-boot-secure
   sudo omarchy-boot-secure --check
   ```

3. Als je Windows dual-boot met **BitLocker**, schort BitLocker dan op in een Windows PowerShell met verhoogde rechten **voordat** je Secure Boot-sleutels of -instellingen wijzigt (inclusief sleutelupdates in User Mode), en houd je 48-cijferige BitLocker-herstelsleutel bij de hand:

   ```powershell
   Suspend-BitLocker -MountPoint C: -RebootCount 0
   ```

4. **Ga naar UEFI Setup Mode (eenmalige BIOS-stap).** Sla deze stap over als je al sleutels beheert met `sbctl` in User Mode of als de Root CA van Omarchy al is geregistreerd. Maak een back-up van alle aangepaste sleutels die je wilt behouden, herstart naar de UEFI-instellingen met `systemctl reboot --firmware-setup`, en wis **alle** Secure Boot-sleutels (kies niet _Restore Factory Keys_, Dells _Reset All Keys_, of _Reset BIOS Defaults_):

   | Firmware / Vendor | Waar je Setup Mode opent |
   |---|---|
   | **Framework (InsydeH2O)** | _Security > Secure Boot > Erase all Secure Boot Settings_ (houd _Enforce Secure Boot_ ingeschakeld). |
   | **Dell** | _Boot Configuration > Secure Boot > Expert Key Management > Enable Custom Mode > Delete All Keys_. Laat _Custom Mode_ ingeschakeld en vermijd _Reset All Keys_. Op Dell XPS-desktops met discrete GPU's (zoals XPS 8950/8960), schakel je de monitor over naar de geïntegreerde beeldschermuitgang als POST leeg wordt na het verwijderen van sleutels. |
   | **ThinkPad / Lenovo** | Gebruik de modelspecifieke optie onder _Security > Secure Boot_ die **alle** Secure Boot-sleutels wist. Alleen `PK` wissen kan `KEK` en `db` onveranderbaar laten. |
   | **AMI Aptio (ASUS, MSI, Gigabyte, desktops)** | _Security_ of _Boot > Secure Boot > Secure Boot Mode: Custom > Key Management > Clear Secure Boot Keys_ (of _Delete all Secure Boot variables_). |

5. Start terug op in Omarchy en schakel Secure Boot in:

   ```bash
   sudo omarchy-boot-secure enable
   ```

6. Herstart. Veel moederborden schakelen Secure Boot automatisch in na registratie; als die van jou hem uit laat staan, open dan de UEFI-instellingen en stel **Secure Boot** in op **Enabled**. Controleer na het terug opstarten in Omarchy of alle 14 controles slagen:

   ```bash
   sudo omarchy-boot-secure status
   ```

7. Als je Windows dual-boot, start Windows dan via je firmware-opstartmenu om te bevestigen dat het schoon start. Als BitLocker in stap 3 is opgeschort, controleer dan of `Confirm-SecureBootUEFI` `True` retourneert in een PowerShell met verhoogde rechten en hervat BitLocker zodat het opnieuw verzegelt tegen de bijgewerkte Secure Boot-database:

   ```powershell
   Resume-BitLocker -MountPoint C:
   ```

Voer nooit `sbctl sign` uit op de kernel van Omarchy of op `systemd-boot` — beide arriveren vooraf ondertekend door Omarchy, en `omarchy-boot-secure` wijst lokaal opnieuw ondertekende kopieën af.

### Secure Boot uitschakelen

1. Als je Windows dual-boot met BitLocker, schort BitLocker dan op (`Suspend-BitLocker -MountPoint C: -RebootCount 0`) voordat je UEFI Secure Boot-instellingen wijzigt of fabriekssleutels herstelt.
2. Herstart naar de UEFI-firmware-instellingen en stel **Secure Boot** in op **Disabled**.
3. Start terug op in Omarchy en voer uit:

   ```bash
   sudo omarchy-boot-secure disable
   ```

`omarchy-boot-secure disable` weigert zolang de firmware nog meldt dat Secure Boot is ingeschakeld, zodat je je machine niet per ongeluk onopstartbaar kunt achterlaten. Eenmaal uitgeschakeld kun je optioneel fabriekssleutels herstellen in BIOS en vervolgens Windows opstarten om BitLocker te hervatten.

### Probleemoplossing

- **`Active DKMS modules (...) cannot load under lockdown=integrity`:** Verwijder het vermelde `*-dkms`-pakket en de achtergebleven map onder `/var/lib/dkms`, of schakel over naar een vooraf gebouwd ondertekend pakket zoals `linux-omarchy-nvidia-open` of `linux-omarchy-nvidia-580xx`, en voer vervolgens opnieuw `sudo omarchy-boot-secure --check` uit.
- **`File is immutable: .../KEK-...` of `db-...`:** Alleen `PK` is gewist. Gebruik de firmwareoptie die **alle** Secure Boot-sleutels wist, herstart en probeer `sudo omarchy-boot-secure enable` opnieuw.
- **`Stored kernel image has an extra signature` of `Signed systemd-boot loader has an extra signature`:** Haal het gemelde pad uit de tracking met `sudo sbctl remove-file <path>`, herinstalleer `linux-omarchy` of `systemd-boot-omarchy-signed`, voer `sudo omarchy-boot-rebuild` uit en probeer het opnieuw.
- **`Omarchy Secure Boot is enabled` tijdens fabrieksreset of herstel van een oude snapshot:** Schakel Secure Boot uit in de firmware en voer eerst `sudo omarchy-boot-secure disable` uit.

## Ondertekeningssleutels

De openbare sleutel voor alle ISO-handtekeningen en het Omarchy repo-pakket is `40DFB630FF42BCFFB047046CF0134EE680CAC571` ([verifieer op openpgp.org](https://keys.openpgp.org/search?q=pkgs%40omarchy.org)). Het `omarchy/omarchy-keyring`-pakket bevat deze ook en zal worden gebruikt om eventuele updates naadloos uit te rollen.

Je kunt de handtekening voor elke ISO-release vinden door `.sig` aan de URL ervan toe te voegen, zoals `https://iso.omarchy.org/omarchy-x.x.x-x86.iso.sig` of `https://iso.omarchy.org/omarchy-x.x.x-aarch64.iso.sig`.
