# Drošība

Omarchy drošību uztver ārkārtīgi nopietni. Šī ir domāta kā operētājsistēma, ar kuru jūs varat darīt _Īstu Darbu_ _Īstā Pasaulē_. Kur klēpjdatora pazaudēšana nevar pārvērsties drošības ārkārtas situācijā. Lūk, ko mēs darām:

1. *Pilna diska šifrēšana vienmēr ir ieslēgta*: Šis ir svarīgākais solis jūsu datu fiziskajai aizsardzībai. Ja jūsu dators tiek pazaudēts vai nozagts, dati ir pilnībā šifrēti, izmantojot standarta LUKS (Linux Unified Key Setup).
2. *Ugunsmūris pēc noklusējuma ir iespējots*: Visa ienākošā datplūsma pēc noklusējuma ir bloķēta, ar dažiem izņēmumiem: ports 53317 priekš [LocalSend](https://localsend.org/); DNS vaicājumi uz datora paša resolveri Docker tilta adresē (172.17.0.1), kas pieņemti no privāto adrešu diapazoniem, ko Docker piešķir saviem konteineriem; un multicast DNS (ports 5353), kas ļauj printeriem un citām ierīcēm jūsu tīklā atrast vienai otru un arī paziņo tur jūsu datora nosaukumu. Papildus tiem ugunsmūris saglabā UFW standarta atļaujas ping, adreses iegūšanai no jūsu maršrutētāja (DHCP) un UPnP atklāšanai. Pat ssh ir izslēgts, līdz jūs to ieslēdzat caur _Setup > Security > SSHD_, kas autorizē jūsu SSH atslēgu, izslēdz pieteikšanos ar paroli un tikai tad atver portu 22 (ar ātruma ierobežojumu pret brute force). Mēs pat ierobežojam Docker piekļuvi, izmantojot [ufw-docker](https://github.com/chaifeng/ufw-docker) iestatījumu, lai novērstu jūsu konteineru nejaušu atklāšanu pasaulei.
3. *Arch vienmēr ir jaunākie atjauninājumi*: Arch, pamatā esošā distribūcija, uz kuras ir balstīta Omarchy, ir rolling distribūcija. Tas nozīmē, ka jebkura drošības ievainojamība, kas tiek atklāta un izlabota jebkurā paketē, ātri kļūst pieejama instalēšanai, izmantojot `omarchy-update`. Tādējādi jūs vienmēr darbināt jaunākās, visdrošākās visa versijas.
4. *Omarchy uztur savas paketes un spoguli*: Omarchy pēc noklusējuma paļaujas tikai uz paketēm no paša Arch core/extra/multilib repozitorijiem (ARM iekārtās — Arch Linux ARM) un sava Omarchy Package Repository. Programmatūru varat instalēt tieši no AUR, bet bāzes instalācija to nedara — tikai dažas izvēles instalācijas, piemēram, trešo pušu pārlūkprogrammas, ņem no AUR.
5. *Cloudflare mūs aizsargā no DDoS*: Omarchy izplatīšanas infrastruktūra — ISO, Omarchy paketes, Arch spogulis — ir aizsargāta aiz Cloudflare iespaidīgā DDoS vairoga un viesota viņu CDN. Tas nodrošina izcilu pieejamību.

## Paroļu mainīšana

Šifrētā instalācijā jums ir divas paroles: viena, kas sāknēšanas laikā atbloķē disku, un viena, ar kuru jūs piesakāties un lietojat `sudo`. Iestatīšana padara tās vienādas. _Update > Password_ Omarchy izvēlnē maina abas vienlaikus, tāpēc tās paliek vienādas: tā prasa pašreizējo diska paroli, pēc tam jauno, maina diska paroli un pēc tam iestata jūsu pieteikšanās paroli tā, lai tā atbilstu. Bez diska šifrēšanas tā maina tikai jūsu pieteikšanās paroli. Ja maiņa tiek pārtraukta, palaidiet _Update > Password_ vēlreiz: tā prasīs paroli, kas tagad atbloķē disku, pabeigs maiņu un iestatīs jūsu pieteikšanās paroli uz to. Lai mainītu cita šifrēta diska paroli, terminālī palaidiet `omarchy-drive-password`.

## Jau lietotas iekārtas nodošana citam

Ja jūs nododat savu iekārtu kādam citam, jums tā nav jāpārinstalē. Palaidiet _Remove > Factory Reset_ Omarchy izvēlnē, ierakstiet `reset` apstiprināšanai, ievadiet diska šifrēšanas paroli, ja tiek prasīts, un pārstartējiet. Tas izdzēš katru lietotāja kontu un visu `/home`, atmet visas paketes un sistēmas izmaiņas, ko esat veicis kopš instalēšanas, un notīra iekārtas identitāti — tīkla savienojumus, host atslēgas, visu. Kas atsāk darboties, ir iestatīšanas vednis no pirmās sāknēšanas, gatavs jaunajam īpašniekam ievadīt savu vārdu un paroli, kas arī atbloķē disku, ja tas ir šifrēts.

Tas darbojas, atjaunojot bāzes momentuzņēmumu, ko izveido instalētājs, tāpēc tas ir pieejams tikai iekārtās, kas instalētas no Omarchy ISO. Un diskā, kas instalēts bez šifrēšanas, kā atļāva vecāki instalētāji, atiestatīšana ir dzēšana, nevis droša izdzēšana, tāpēc, ja dati bija sensitīvi, tā vietā veiciet svaigu instalēšanu. Ja jūs ieslēdzāt Secure Boot, [izslēdziet to](#turn-off-secure-boot) pirms atiestatīšanas. Iekārta, kas Secure Boot dēļ tika pārvietota uz systemd-boot, atgriežas pie sava sākotnējā sāknēšanas ielādētāja, tāpēc tās nākamais īpašnieks Secure Boot iestata no sākuma.

## Sudo bez paroles

Dažkārt jūs vēlaties, lai `sudo` pārstātu prasīt, visbiežāk tad, kad AI aģents jūsu vietā veic ilgu sistēmas darba posmu. _Setup > Security > Passwordless Sudo_ jautā, cik ilgi atļaut piekļuvi: **15 minūtes**, **1 stunda**, **1 diena** vai **Pastāvīgi**. Kamēr piekļuve ir aktīva, blakus citiem izvēlnes joslas indikatoriem parādās sarkana brīdinājuma ikona. Noklikšķiniet uz tās vai palaidiet komandu vēlreiz, lai piekļuvi izslēgtu. Varat arī norādīt savu minūšu skaitu (no 1 līdz 1440) ar `omarchy-sudo-passwordless 30` vai izmantot `omarchy-sudo-passwordless permanent`.

Laika ierobežojuma piekļuve automātiski beidzas, tostarp tūlīt pēc atsākšanas no apturēšanas, kas šķērsoja termiņu. Datora restartēšana to beidz ātrāk. Pastāvīga piekļuve saglabājas pēc pārstartēšanas un paliek iespējota, līdz jūs to atspējojat.

Omarchy iestatījumu paketes atjaunināšana vai noņemšana beidz jebkuru pagaidu piešķīrumu, pirms mainās tā termiņa beigu atbalsts. Ja komanda ziņo par autorizācijas vai sakopšanas kļūdu, novērsiet to, pirms mēģināt iespējot citu piešķīrumu; kļūda nenozīmē, ka piekļuve bez paroles ir neaktīva.

Esiet par šo pilnīgi skaidrā prātā: kamēr tas ir ieslēgts, jebkas, kas darbojas kā jūsu lietotājs, var darīt jebko kā root, neprasot. Tas ir viss mērķis, un tas ir arī viss risks.

## Pieteikšanās bez paroles

Dažām iekārtām jāsākas, kad klāt nav neviena, kas ierakstītu diska paroli: attālinātai iekārtai, mājas serverim vai tādai, ko esat nodevis aģentam. _Setup > Security > Passwordless Login_ ievieto atslēgu, kas atbloķē disku, sāknēšanas attēlā, tāpēc iekārta sāknējas tieši uz jūsu darbvirsmu — **Nākamajai sāknēšanai**, **Nākamajām 3 sāknēšanām** vai **Vienmēr**. Pamodināšana no miega arī pārstāj prasīt jūsu paroli. Palaidiet to vēlreiz, lai izslēgtu, kas noņem atslēgu no diska.

Kamēr tas ir ieslēgts, šifrēšana vairs neaizsargā iekārtu pret kādu, kas to paņem: atslēga ceļo tai līdzi. Ieslēdziet to tikai tik ilgi, cik jums to vajag.

## Secure Boot

Secure Boot liek jūsu datoram pirms sāknēšanas ielādētāja un kodola palaišanas pārbaudīt, vai tie ir parakstīti. Dažām spēlēm tas ir nepieciešams, piemēram, [Fortnite](26-gaming.md#fortnite). Tas darbojas lielākajā daļā Intel un AMD datoru. Tas nav pieejams ARM iekārtās (RTX Spark klēpjdatoros, DGX Spark, Snapdragon klēpjdatoros, Raspberry Pi), Mac datoros, Steam Deck vai HP ZBook Ultra G3a 16. ZBook nepieciešams miega režīma apvedrisinājums, kas konfliktē ar Secure Boot.

### Pirms sākat

- Ja izmantojat arī Windows ar BitLocker, [apturiet BitLocker](#windows-and-bitlocker), pirms maināt jebko savos UEFI iestatījumos.
- Palaidiet `omarchy update` un pārstartējiet, ja tas jums tiek prasīts.
- Savos UEFI iestatījumos ieslēdziet **TPM 2.0** (bieži sauktu par Intel PTT vai AMD fTPM) un **IOMMU** (Intel VT-d vai AMD-Vi).
- Jūsu UEFI iestatījumiem jāļauj notīrīt Secure Boot atslēgas. Daži klēpjdatori, piemēram, daudzi Razer Blades, to neļauj un pagaidām nevar izmantot Secure Boot.
- Vienkāršākais veids ir _Setup > Security > Secure Boot_ Omarchy izvēlnē (`Super + Space`), kas izved jūs cauri visam tālāk norādītajam un atveras no jauna pēc katras pārstartēšanas. Ja šīs izvēlnes vienības tur nav, Secure Boot šajā instalācijā nav pieejams.
- Vispirms palaidiet `omarchy-boot-backend`. Ja tas saka `limine`, jums jāizmanto izvēlne, jo tā vispirms pārvieto jūsu datoru uz systemd-boot, sāknēšanas ielādētāju, kas Secure Boot ir nepieciešams. Tam nepieciešamas divas pārstartēšanas, un to nevar atsaukt. Pārvietošana izdzēš jūsu vecākos momentuzņēmumus, un Windows var pazust no sāknēšanas izvēlnes, tāpēc pirms sākšanas pārliecinieties, ka datora paša sāknēšanas izvēlne var palaist Windows.
- Hibernācija nedarbojas, kamēr Secure Boot ir ieslēgts, un dažus vecākus momentuzņēmumus nevar atjaunot.

### Secure Boot ieslēgšana

1. Pārbaudiet, vai jūsu dators ir gatavs.

   ```bash
   sudo omarchy boot secure --check
   ```

   Ja tas neizdrukā neko, jūs esat gatavs. Ja tas ziņo par problēmu, novērsiet to (skatiet [Problēmu novēršana](#troubleshooting)) un palaidiet pārbaudi vēlreiz.

2. Ja jūs jau esat iestatījis Omarchy Secure Boot un saglabājis tā atslēgas vai pārvaldāt savas atslēgas ar `sbctl`, pārejiet uz 3. soli. Ja jūs paļaujaties uz citām pielāgotām Secure Boot atslēgām, apstājieties šeit un pārbaudiet pie tā, kas šīs atslēgas pārvalda. To notīrīšana var neļaut citai operētājsistēmai sāknēties. Citādi pārstartējiet UEFI iestatījumos ar `systemctl reboot --firmware-setup`, notīriet visas Secure Boot atslēgas, kā parādīts tabulā zemāk, pēc tam saglabājiet un izejiet.

3. Atpakaļ Omarchy ieslēdziet Secure Boot un pārstartējiet:

   ```bash
   sudo omarchy boot secure enable
   ```

4. Lielākā daļa datoru pēc tam paši ieslēdz Secure Boot. Ja jūsu dators to nedara, ieslēdziet to savos UEFI iestatījumos. ASUS platēm arī iestatiet **OS Type** uz **Windows UEFI Mode**.

5. Pārbaudiet, vai tas darbojas. Katrai rindai jāsaka `PASS`:

   ```bash
   sudo omarchy boot secure status
   ```

6. Ja jūs apturējāt BitLocker, sāknējiet Windows un [ieslēdziet to atpakaļ](#windows-and-bitlocker).

### Secure Boot atslēgu notīrīšana

Izvēlieties opciju, kas notīra **visas** atslēgas. Neizvēlieties **Restore Factory Keys**, **Reset All Keys** vai **Reset BIOS Defaults**. Izvēlņu nosaukumi dažādos modeļos atšķiras, tāpēc pārbaudiet sava datora rokasgrāmatu, ja nevarat to atrast.

| Zīmols | Kur to atrast |
|---|---|
| **Dell / Alienware** | _Boot Configuration > Secure Boot > Expert Key Management_: iespējojiet **Custom Mode**, pēc tam **Delete All Keys**. Atstājiet Custom Mode ieslēgtu. Ja pēc tam galddatoram ar grafikas karti ekrāns palaišanas laikā paliek melns, tā vietā pievienojiet monitoru mātesplatei. |
| **Lenovo / ThinkPad** | _Security > Secure Boot_: **Clear All Secure Boot Keys**. Dažos modeļos **Reset to Setup Mode** nenotīra tās visas. |
| **ASUS** | _Boot > Secure Boot_: iestatiet **Secure Boot Mode** uz **Custom**, pēc tam _Key Management > Clear Secure Boot Keys_. |
| **MSI** | _Settings > Security > Secure Boot_: iestatiet **Secure Boot Mode** uz **Custom**, izslēdziet **Provision Factory Default Keys**, pēc tam _Key Management > Delete All Secure Boot Variables_. |
| **Gigabyte / AORUS** | _Boot > Secure Boot_: iestatiet **Secure Boot Mode** uz **Custom**, pēc tam _Key Management > Reset to Setup Mode_. Atbildiet noliedzoši, ja tas piedāvā **Reset without saving**. |
| **ASRock** | _Security > Secure Boot_: iestatiet **Secure Boot Mode** uz **Custom**, pēc tam _Key Management > Clear Secure Boot Keys_. |
| **HP / OMEN** | _Security > Secure Boot Configuration_: **Clear All Secure Boot Keys**, pēc tam apstipriniet, kad pārstartējat. |
| **Framework** | _Security > Secure Boot > Erase all Secure Boot Settings_. Atstājiet **Enforce Secure Boot** ieslēgtu. |

### Windows un BitLocker

Ja izmantojat arī Windows ar BitLocker, saglabājiet savu 48 ciparu atkopšanas atslēgu kaut kur, kas nav šis dators. Pirms maināt jebkurus UEFI iestatījumus, atveriet termināli kā administrators Windows un palaidiet:

```powershell
manage-bde -protectors -disable C: -RebootCount 0
```

Kad esat gatavs BitLocker ieslēgt atpakaļ, palaidiet Windows no datora paša sāknēšanas izvēlnes un palaidiet šo administratora terminālī.

```powershell
manage-bde -protectors -enable C:
```

### Secure Boot izslēgšana

1. Ja izmantojat Windows ar BitLocker, vispirms [apturiet to](#windows-and-bitlocker).
2. Pārstartējiet UEFI iestatījumos ar `systemctl reboot --firmware-setup` un iestatiet **Secure Boot** uz **Disabled**.
3. Atpakaļ Omarchy palaidiet:

   ```bash
   sudo omarchy boot secure disable
   ```

4. Ja jūs apturējāt BitLocker, sāknējiet Windows un [ieslēdziet to atpakaļ](#windows-and-bitlocker).

### Problēmu novēršana

| Problēma | Labojums |
|---|---|
| Pārbaude piemin DKMS moduļus | Secure Boot nevar ielādēt draiverus, ko jūsu dators pats izveidoja. Noņemiet `-dkms` paketi, ko tas nosauc, un tās atlikušo mapi `/var/lib/dkms` vai aizstājiet to ar Omarchy parakstīto versiju, piemēram, `linux-omarchy-nvidia-open` priekš `nvidia-open-dkms`. Xbox kontrolieriem palaidiet `omarchy install gaming xbox-controllers`. Parakstītiem draiveriem vajadzīgs, lai `linux-omarchy` būtu jūsu vienīgais kodols un netiktu atturēts no atjauninājumiem. |
| Trūkst TPM 2.0 | Ieslēdziet **TPM 2.0** (Intel PTT vai AMD fTPM) savos UEFI iestatījumos. Ja ir PCR bankas iestatījums, izvēlieties **SHA-256**. |
| IOMMU nav pieejams | Ieslēdziet **Intel VT-d** vai **AMD-Vi** savos UEFI iestatījumos. |
| `iommu.passthrough=0 missing or overridden` | Palaidiet `sudo omarchy-boot-rebuild` un pārstartējiet. |
| `immutable` atslēgas kļūda reģistrācijas laikā | Jūsu aparātprogrammatūra, iespējams, notīrīja tikai vienu atslēgu. Ja jūs iestatāt ar jaunām atslēgām, izmantojiet opciju, kas notīra **visas** Secure Boot atslēgas. |
| `SecureBoot=0` pēc pārstartēšanas | Ieslēdziet **Secure Boot** savos UEFI iestatījumos. ASUS platēm arī iestatiet **OS Type** uz **Windows UEFI Mode**. |
| `extra signature` kļūda | Cits rīks, piemēram, `sbctl sign`, atkārtoti parakstīja Omarchy sāknēšanas failus. Palaidiet `sudo omarchy boot secure status` un izmantojiet `sudo sbctl remove-file <path>` katram ceļam, kas norādīts `sbctl tracking` rindā. Ja kļūda nosauc kodolu, pārinstalējiet to ar `sudo pacman -S linux-omarchy`. Ja tā nosauc ielādētāju, palaidiet `sudo pacman -S systemd-boot-omarchy-signed`. Pēc tam palaidiet `sudo omarchy-boot-rebuild`. Neizmantojiet `sbctl sign` Omarchy failiem. |
| Rūpnīcas atiestatīšana vai momentuzņēmuma atjaunošana atsakās darboties | Vispirms [izslēdziet Secure Boot](#turn-off-secure-boot). |

## Parakstīšanas atslēgas

Publiskā atslēga visiem ISO parakstiem un Omarchy repo paketei ir `40DFB630FF42BCFFB047046CF0134EE680CAC571` ([pārbaudiet openpgp.org](https://keys.openpgp.org/search?q=pkgs%40omarchy.org)). Pakete `omarchy/omarchy-keyring` arī to satur un tiks izmantota, lai nemanāmi ieviestu jebkurus iespējamos atjauninājumus.

Jebkuras ISO laidiena parakstu varat atrast, pievienojot tā URL `.sig`, piemēram, `https://iso.omarchy.org/omarchy-x.x.x-x86.iso.sig`, `https://iso.omarchy.org/omarchy-x.x.x-aarch64.iso.sig` vai `https://iso.omarchy.org/omarchy-x.x.x-snapdragon.iso.sig`. Ķīnas izdevuma ISO sākas ar `omarchy-cn` tā vietā, piemēram, `https://iso.omarchy.cn/omarchy-cn-x.x.x-x86.iso.sig`.
