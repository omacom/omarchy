# Beveiliging

Omarchy neemt beveiliging extreem serieus. Dit moet een besturingssysteem zijn waarmee je _Echt Werk_ kunt doen in de _Echte Wereld_. Waar het verliezen van een laptop niet tot een beveiligingsnoodgeval kan leiden. Dit is wat we doen:

1. *Volledige schijfversleuteling is altijd ingeschakeld*: Dit is de belangrijkste stap om je gegevens fysiek te beveiligen. Als je computer verloren raakt of wordt gestolen, zijn de gegevens volledig versleuteld met standaard LUKS (Linux Unified Key Setup).
2. *Firewall is standaard ingeschakeld*: Al het inkomende verkeer wordt standaard geblokkeerd, met een paar uitzonderingen: poort 53317 voor [LocalSend](https://localsend.org/); DNS-query's naar de eigen resolver van de computer op het Docker bridge-adres (172.17.0.1), geaccepteerd vanuit de privé-adresbereiken die Docker aan zijn containers geeft; en multicast DNS (poort 5353), waarmee printers en andere apparaten op je netwerk elkaar kunnen vinden en waarmee ook de naam van je computer daar wordt aangekondigd. Daarnaast behoudt de firewall de standaardtoestemmingen van UFW voor ping, het verkrijgen van een adres van je router (DHCP) en UPnP-detectie. Zelfs ssh staat uit totdat je het inschakelt via _Setup > Security > SSHD_, waarmee je SSH-sleutel wordt geautoriseerd, wachtwoordaanmeldingen worden uitgeschakeld en pas daarna poort 22 wordt geopend (met snelheidsbeperking tegen brute force). We sluiten zelfs Docker-toegang af met de [ufw-docker](https://github.com/chaifeng/ufw-docker)-opzet om te voorkomen dat je containers per ongeluk aan de wereld worden blootgesteld.
3. *Arch heeft altijd de nieuwste updates*: Arch, de onderliggende distro waarop Omarchy is gebouwd, is een rolling distribution. Dat betekent dat elke beveiligingskwetsbaarheid die in een pakket wordt ontdekt en verholpen, snel beschikbaar is om te installeren met `omarchy-update`. Zo draai je altijd de nieuwste, veiligste versies van alles.
4. *Omarchy onderhoudt zijn eigen pakketten en mirror*: Omarchy vertrouwt standaard alleen op pakketten uit Arch's eigen core/extra/multilib-repositories (die van Arch Linux ARM op ARM-machines) en zijn eigen Omarchy Package Repository. Je kunt software rechtstreeks uit de AUR installeren, maar de basisinstallatie doet dat niet — slechts een paar optionele installaties, zoals de browsers van derden, halen iets uit de AUR.
5. *Cloudflare beschermt ons tegen DDoS*: De distributie-infrastructuur van Omarchy — de ISO's, de Omarchy-pakketten, de Arch-mirror — wordt beschermd achter het formidabele DDoS-schild van Cloudflare en gehost op hun CDN. Dat zorgt voor uitstekende beschikbaarheid.

## Je wachtwoorden wijzigen

Je hebt twee wachtwoorden bij een versleutelde installatie: het wachtwoord waarmee de schijf bij het opstarten wordt ontgrendeld, en het wachtwoord waarmee je inlogt en `sudo` gebruikt. Setup maakt ze hetzelfde. _Update > Password_ in het Omarchy-menu wijzigt beide tegelijk, zodat ze hetzelfde blijven: het vraagt om het huidige schijfwachtwoord, daarna om het nieuwe, wijzigt dat van de schijf en stelt vervolgens je inlogwachtwoord in zodat het overeenkomt. Zonder schijfversleuteling wijzigt het alleen je inlogwachtwoord. Als een wijziging wordt onderbroken, voer _Update > Password_ dan opnieuw uit: het vraagt om het wachtwoord waarmee de schijf nu wordt ontgrendeld, voltooit de wijziging en stelt je inlogwachtwoord daarop in. Om het wachtwoord van een andere versleutelde schijf te wijzigen, voer je `omarchy-drive-password` uit in een terminal.

## Een machine doorgeven die je al hebt gebruikt

Als je je machine aan iemand anders overdraagt, hoef je haar niet opnieuw te installeren. Voer _Remove > Factory Reset_ uit in het Omarchy-menu, typ `reset` om te bevestigen, voer je schijfversleutelingswachtwoord in als daarom wordt gevraagd en start opnieuw op. Dat wist elk gebruikersaccount en alles in `/home`, gooit alle pakketten en systeemwijzigingen weg die je sinds de installatie hebt aangebracht en wist de identiteit van de machine — netwerkverbindingen, host keys en alles. Wat er weer opstart, is de setup-wizard van de eerste opstart, klaar voor de nieuwe eigenaar om een eigen naam en een wachtwoord in te voeren, waarmee ook de schijf wordt ontgrendeld als die versleuteld is.

Het werkt door de basissnapshot te herstellen die het installatieprogramma maakt, dus het is alleen beschikbaar op machines die vanaf de Omarchy ISO zijn geïnstalleerd. En op een schijf die zonder versleuteling is geïnstalleerd, zoals oudere installatieprogramma's toestonden, is een reset een verwijdering in plaats van een veilige wissing, dus doe in plaats daarvan een verse installatie als de gegevens gevoelig waren.

## sudo zonder wachtwoord

Soms wil je dat `sudo` stopt met vragen, meestal wanneer een AI agent voor jou een lange reeks systeemwerk doet. _Setup > Security > Passwordless Sudo_ vraagt hoe lang toegang wordt toegestaan: **15 minuten**, **1 uur**, **1 dag** of **Permanent**. Er verschijnt een rood waarschuwings pictogram naast de andere indicatoren op de menubalk zolang de toegang actief is. Klik erop of voer de opdracht opnieuw uit om de toegang uit te schakelen. Je kunt ook je eigen aantal minuten (van 1 tot 1440) doorgeven met `omarchy-sudo-passwordless 30`, of `omarchy-sudo-passwordless permanent` gebruiken.

Toegang met een tijdslimiet verloopt automatisch, ook onmiddellijk na het hervatten uit een slaapstand die de deadline is gepasseerd. De computer opnieuw opstarten beëindigt haar vroegtijdig. Permanente toegang overleeft herstarts en blijft ingeschakeld totdat je haar uitschakelt.

Het bijwerken of verwijderen van het instellingenpakket van Omarchy beëindigt elke tijdelijke toekenning voordat de ondersteuning voor het verlopen ervan verandert. Als de opdracht een autorisatie- of opruimfout meldt, los die dan op voordat je probeert een andere toekenning in te schakelen; een fout betekent niet dat toegang zonder wachtwoord inactief is.

Wees hier nuchter over: zolang het aanstaat, kan alles wat als jouw gebruiker draait alles als root doen zonder dat erom wordt gevraagd. Dat is precies de bedoeling, en ook precies het risico.

## Inloggen zonder wachtwoord

Sommige machines moeten opstarten zonder dat er iemand is om het schijfwachtwoord te typen: een machine op afstand, een thuisserver of een machine die je aan een agent hebt overgedragen. _Setup > Security > Passwordless Login_ plaatst een sleutel waarmee de schijf wordt ontgrendeld in de opstartimage, zodat de machine rechtstreeks naar je bureaublad opstart, voor de **Volgende opstart**, de **Volgende 3 opstarten** of **Altijd**. Ont waken uit slaapstand stopt ook met naar je wachtwoord te vragen. Voer het opnieuw uit om het uit te schakelen, waarmee de sleutel van de schijf wordt verwijderd.

Zolang het aanstaat, beschermt de versleuteling de machine niet langer tegen iemand die haar meeneemt: de sleutel reist met haar mee. Schakel het alleen in zolang je het nodig hebt.

## Secure Boot

Secure Boot zorgt ervoor dat je computer controleert of de bootloader en kernel zijn ondertekend voordat hij ze start. Sommige games hebben het nodig, zoals [Fortnite](26-gaming.md#fortnite). Het werkt op de meeste Intel- en AMD-PC's. Macs, de Steam Deck en de HP ZBook Ultra G3a 16 zijn uitgesloten. De ZBook heeft een workaround voor slaapstand nodig die botst met Secure Boot.

### Voordat je begint

- Als je Windows ook met BitLocker gebruikt, [schort BitLocker dan op](#windows-and-bitlocker) voordat je iets in je UEFI-instellingen wijzigt.
- Voer `omarchy update` uit en start opnieuw op als daarom wordt gevraagd.
- Schakel in je UEFI-instellingen **TPM 2.0** in (vaak Intel PTT of AMD fTPM genoemd) en **IOMMU** (Intel VT-d of AMD-Vi).
- Je UEFI-instellingen moeten je toestaan de Secure Boot-sleutels te wissen. Sommige laptops, zoals veel Razer Blades, doen dat niet en kunnen Secure Boot nog niet gebruiken.
- Voer `omarchy-boot-backend` uit. Als er `limine` staat, gebruik dan _Setup > Security > Secure Boot_ in het Omarchy-menu (`Super + Space`) in plaats van de onderstaande stappen. Het verplaatst je computer eerst naar systemd-boot, de boot loader die Secure Boot nodig heeft, wat twee herstarts kost en niet ongedaan kan worden gemaakt, en begeleidt je vervolgens bij het inschakelen van Secure Boot. De verplaatsing verwijdert je oudere snapshots, en Windows kan uit het opstartmenu verdwijnen, dus zorg ervoor dat het eigen opstartmenu van je computer Windows kan starten voordat je begint. Als dat menu-item er niet is, is Secure Boot op deze installatie niet beschikbaar.
- Slaapstand werkt niet zolang Secure Boot aanstaat, en sommige oudere snapshots kunnen niet worden hersteld.

### Secure Boot inschakelen

1. Controleer of je computer er klaar voor is.

   ```bash
   sudo omarchy boot secure --check
   ```

   Als er niets wordt afgedrukt, ben je er klaar voor. Als er een probleem wordt gemeld, los het dan op (zie [Probleemoplossing](#troubleshooting)) en voer de controle opnieuw uit.

2. Als je Omarchy Secure Boot al hebt ingesteld en zijn sleutels hebt behouden, of je je sleutels beheert met `sbctl`, sla dan over naar stap 3. Als je op andere aangepaste Secure Boot-sleutels vertrouwt, stop dan hier en overleg met degene die die sleutels beheert. Het wissen ervan kan voorkomen dat een ander besturingssysteem opstart. Start anders opnieuw op in je UEFI-instellingen met `systemctl reboot --firmware-setup`, wis alle Secure Boot-sleutels zoals in de onderstaande tabel wordt getoond, en sla daarna op en sluit af.

3. Schakel terug in Omarchy Secure Boot in en start opnieuw op:

   ```bash
   sudo omarchy boot secure enable
   ```

4. De meeste computers schakelen Secure Boot hierna vanzelf in. Als die van jou dat niet doet, schakel het dan in je UEFI-instellingen in. Stel op ASUS-moederborden ook **OS Type** in op **Windows UEFI Mode**.

5. Controleer of het werkt. Elke regel moet `PASS` zeggen:

   ```bash
   sudo omarchy boot secure status
   ```

6. Als je BitLocker hebt opgeschort, start dan op in Windows en [schakel het weer in](#windows-and-bitlocker).

### Secure Boot-sleutels wissen

Kies de optie die **alle** sleutels wist. Kies niet **Restore Factory Keys**, **Reset All Keys** of **Reset BIOS Defaults**. Menunamen verschillen per model, dus raadpleeg de handleiding van je computer als je het niet kunt vinden.

| Merk | Waar je het vindt |
|---|---|
| **Dell / Alienware** | _Boot Configuration > Secure Boot > Expert Key Management_: schakel **Custom Mode** in en daarna **Delete All Keys**. Laat Custom Mode aanstaan. Als het scherm daarna bij het opstarten zwart blijft op een desktop met een grafische kaart, sluit de monitor dan in plaats daarvan aan op het moederbord. |
| **Lenovo / ThinkPad** | _Security > Secure Boot_: **Clear All Secure Boot Keys**. Op sommige modellen wist **Reset to Setup Mode** ze niet allemaal. |
| **ASUS** | _Boot > Secure Boot_: stel **Secure Boot Mode** in op **Custom** en daarna _Key Management > Clear Secure Boot Keys_. |
| **MSI** | _Settings > Security > Secure Boot_: stel **Secure Boot Mode** in op **Custom**, schakel **Provision Factory Default Keys** uit en daarna _Key Management > Delete All Secure Boot Variables_. |
| **Gigabyte / AORUS** | _Boot > Secure Boot_: stel **Secure Boot Mode** in op **Custom** en daarna _Key Management > Reset to Setup Mode_. Antwoord nee als er wordt aangeboden om te **Reset without saving**. |
| **ASRock** | _Security > Secure Boot_: stel **Secure Boot Mode** in op **Custom** en daarna _Key Management > Clear Secure Boot Keys_. |
| **HP / OMEN** | _Security > Secure Boot Configuration_: **Clear All Secure Boot Keys**, en bevestig daarna wanneer je opnieuw opstart. |
| **Framework** | _Security > Secure Boot > Erase all Secure Boot Settings_. Laat **Enforce Secure Boot** aanstaan. |

### Windows en BitLocker

Als je Windows ook met BitLocker gebruikt, bewaar je herstelsleutel van 48 cijfers dan ergens anders dan op deze computer. Open voordat je UEFI-instellingen wijzigt een terminal als administrator in Windows en voer uit:

```powershell
manage-bde -protectors -disable C: -RebootCount 0
```

Wanneer je klaar bent om BitLocker weer in te schakelen, start Windows dan vanuit het eigen opstartmenu van je computer en voer dit uit in een administratorterminal.

```powershell
manage-bde -protectors -enable C:
```

### Secure Boot uitschakelen

1. Als je Windows met BitLocker gebruikt, [schort het dan eerst op](#windows-and-bitlocker).
2. Start opnieuw op in je UEFI-instellingen met `systemctl reboot --firmware-setup` en stel **Secure Boot** in op **Disabled**.
3. Voer terug in Omarchy uit:

   ```bash
   sudo omarchy boot secure disable
   ```

4. Als je BitLocker hebt opgeschort, start dan op in Windows en [schakel het weer in](#windows-and-bitlocker).

### Probleemoplossing

| Probleem | Oplossing |
|---|---|
| De controle vermeldt DKMS-modules | Secure Boot kan geen drivers laden die je computer zelf heeft gebouwd. Verwijder het `-dkms`-pakket dat wordt genoemd en de overgebleven map ervan in `/var/lib/dkms`, of vervang het door de ondertekende versie van Omarchy, zoals `linux-omarchy-nvidia-open` voor `nvidia-open-dkms`. Voer voor Xbox-controllers `omarchy install gaming xbox-controllers` uit. Ondertekende drivers hebben `linux-omarchy` nodig als je enige kernel, die niet van updates wordt weerhouden. |
| TPM 2.0 ontbreekt | Schakel **TPM 2.0** (Intel PTT of AMD fTPM) in je UEFI-instellingen in. Als er een PCR bank-instelling is, kies dan **SHA-256**. |
| IOMMU is niet beschikbaar | Schakel **Intel VT-d** of **AMD-Vi** in je UEFI-instellingen in. |
| `iommu.passthrough=0 missing or overridden` | Voer `sudo omarchy-boot-rebuild` uit en start opnieuw op. |
| Een `immutable`-sleutelfout tijdens de inschrijving | Je firmware heeft mogelijk slechts één sleutel gewist. Als je instelt met nieuwe sleutels, gebruik dan de optie die **alle** Secure Boot-sleutels wist. |
| `SecureBoot=0` na opnieuw opstarten | Schakel **Secure Boot** in je UEFI-instellingen in. Stel op ASUS-moederborden ook **OS Type** in op **Windows UEFI Mode**. |
| Een `extra signature`-fout | Een andere tool, zoals `sbctl sign`, heeft de opstartbestanden van Omarchy opnieuw ondertekend. Voer `sudo omarchy boot secure status` uit en gebruik `sudo sbctl remove-file <path>` voor elk pad dat op de `sbctl tracking`-regel wordt vermeld. Als de fout de kernel noemt, installeer hem dan opnieuw met `sudo pacman -S linux-omarchy`. Als de loader wordt genoemd, voer dan `sudo pacman -S systemd-boot-omarchy-signed` uit. Voer daarna `sudo omarchy-boot-rebuild` uit. Gebruik `sbctl sign` niet op de bestanden van Omarchy. |
| Fabrieksreset of snapshot-herstel weigert te draaien | [Schakel eerst Secure Boot uit](#turn-off-secure-boot). |

## Ondertekeningssleutels

De openbare sleutel voor alle ISO-handtekeningen en het Omarchy-repo-pakket is `40DFB630FF42BCFFB047046CF0134EE680CAC571` ([verifieer op openpgp.org](https://keys.openpgp.org/search?q=pkgs%40omarchy.org)). Het pakket `omarchy/omarchy-keyring` bevat deze ook en zal worden gebruikt om eventuele updates naadloos uit te rollen.

Je vindt de handtekening voor elke ISO-release door `.sig` aan de URL ervan toe te voegen, zoals `https://iso.omarchy.org/omarchy-x.x.x-x86.iso.sig` of `https://iso.omarchy.org/omarchy-x.x.x-aarch64.iso.sig`.
