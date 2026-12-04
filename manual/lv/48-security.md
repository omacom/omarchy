# Drošība

Omarchy drošību uztver ārkārtīgi nopietni. Šai ir jābūt operētājsistēmai, ar kuru var darīt _Īstu Darbu_ _Īstajā Pasaulē_. Kur klēpjdatora pazaudēšana nevar izvērsties drošības ārkārtas situācijā. Lūk, ko mēs darām:

1. *Pilna diska šifrēšana vienmēr ir ieslēgta*: Tas ir svarīgākais solis jūsu datu fiziskajai aizsardzībai. Ja jūsu dators tiek pazaudēts vai nozagts, dati ir pilnībā šifrēti, izmantojot standarta LUKS (Linux Unified Key Setup).
2. *Ugunsmūris pēc noklusējuma ir ieslēgts*: Visa ienākošā datplūsma pēc noklusējuma ir bloķēta, ar dažiem izņēmumiem: 53317. ports [LocalSend](https://localsend.org/) vajadzībām; DNS vaicājumi datora paša atrisinātājam Docker tilta adresē (172.17.0.1), kas tiek pieņemti no privāto adrešu diapazoniem, ko Docker piešķir saviem konteineriem; un multiraides DNS (5353. ports), kas ļauj printeriem un citām ierīcēm jūsu tīklā atrast vienai otru un arī paziņo tur jūsu datora nosaukumu. Papildus tiem ugunsmūris saglabā UFW standarta atļaujas ping, adreses saņemšanai no jūsu maršrutētāja (DHCP) un UPnP atklāšanai. Pat ssh ir izslēgts, līdz to ieslēdzat sadaļā _Iestatīšana > Drošība > SSHD_, kas autorizē jūsu SSH atslēgu, izslēdz pieteikšanos ar paroli un tikai tad atver 22. portu (ar ātruma ierobežojumu pret brutāla spēka uzbrukumiem). Mēs pat ierobežojam Docker piekļuvi, izmantojot [ufw-docker](https://github.com/chaifeng/ufw-docker) iestatījumu, lai jūsu konteineri nejauši netiktu atklāti pasaulei.
3. *Arch vienmēr ir jaunākie atjauninājumi*: Arch, pamatā esošais distributīvs, uz kura balstīta Omarchy, ir ritošs distributīvs. Tas nozīmē, ka jebkura atklāta un izlabota drošības ievainojamība jebkurā pakotnē ātri kļūst pieejama instalēšanai, izmantojot `omarchy-update`. Tā jūs vienmēr darbināt visu jaunākās, visdrošākās versijas.
4. *Omarchy uztur savas pakotnes un spoguli*: Omarchy pēc noklusējuma paļaujas tikai uz pakotnēm no Arch paša core/extra/multilib repozitorijiem (ARM datoros — Arch Linux ARM) un sava Omarchy pakotņu repozitorija. Programmatūru varat instalēt tieši no AUR, bet bāzes instalācija to nedara — tikai dažas papildu instalācijas, piemēram, trešo pušu pārlūkprogrammas, izmanto AUR.
5. *Cloudflare mūs aizsargā pret DDoS*: Omarchy izplatīšanas infrastruktūra — ISO, Omarchy pakotnes, Arch spogulis — ir aizsargāta aiz Cloudflare iespaidīgā DDoS vairoga un mitināta viņu CDN. Tas nodrošina lielisku pieejamību.

## Paroļu maiņa

Šifrētā instalācijā jums ir divas paroles: viena, kas sāknēšanas laikā atbloķē disku, un otra, ar kuru piesakāties un lietojat `sudo`. Iestatīšana tās padara vienādas. Omarchy izvēlnes sadaļa _Atjaunināšana > Parole_ maina abas vienlaikus, lai tās paliktu vienādas: tā prasa pašreizējo diska paroli, pēc tam jauno, nomaina diska paroli un pēc tam iestata jūsu pieteikšanās paroli tādu pašu. Bez diska šifrēšanas tā maina tikai jūsu pieteikšanās paroli. Ja maiņa tiek pārtraukta, palaidiet _Atjaunināšana > Parole_ vēlreiz: tā prasīs paroli, kas tagad atbloķē disku, pabeigs maiņu un iestatīs jūsu pieteikšanās paroli uz to. Lai mainītu cita šifrēta diska paroli, terminālī palaidiet `omarchy-drive-password`.

## Jau lietota datora nodošana citam

Ja nododat savu datoru kādam citam, jums tas nav jāpārinstalē. Omarchy izvēlnē palaidiet _Noņemšana > Rūpnīcas atiestatīšana_, ierakstiet `reset`, lai apstiprinātu, ievadiet diska šifrēšanas paroli, ja tiek prasīts, un pārstartējiet. Tas izdzēš katru lietotāja kontu un visu, kas atrodas `/home`, atmet visas pakotnes un sistēmas izmaiņas, ko esat veicis kopš instalēšanas, un notīra datora identitāti — tīkla savienojumus, resursdatora atslēgas un visu pārējo. Pēc tam atkal parādās iestatīšanas vednis no pirmās sāknēšanas, gatavs, lai jaunais īpašnieks ievadītu savu vārdu un paroli, kas arī atbloķē disku, ja tas ir šifrēts.

Tas darbojas, atjaunojot bāzes momentuzņēmumu, ko uzņem instalētājs, tāpēc tas ir pieejams tikai datoros, kas instalēti no Omarchy ISO. Un diskā, kas instalēts bez šifrēšanas, kā to atļāva vecāki instalētāji, atiestatīšana ir dzēšana, nevis droša izdzēšana, tāpēc, ja dati bija sensitīvi, tā vietā veiciet svaigu instalēšanu.

## Sudo bez paroles

Dažreiz vēlaties, lai `sudo` pārstātu prasīt, visbiežāk tad, kad AI aģents jūsu vietā veic garu sistēmas darba posmu. _Iestatīšana > Drošība > Sudo bez paroles_ prasa, cik ilgi atļaut piekļuvi: **15 minūtes**, **1 stunda**, **1 diena** vai **Pastāvīgi**. Sarkanā brīdinājuma ikona parādās blakus citiem izvēlnes joslas indikatoriem, kamēr piekļuve ir aktīva. Noklikšķiniet uz tās vai palaidiet komandu vēlreiz, lai piekļuvi izslēgtu. Varat arī norādīt savu minūšu skaitu (no 1 līdz 1440) ar `omarchy-sudo-passwordless 30` vai izmantot `omarchy-sudo-passwordless permanent`.

Piekļuve ar laika ierobežojumu automātiski beidzas, tostarp tūlīt pēc atsākšanas no apturēšanas, kas šķērsoja termiņu. Datora restartēšana to izbeidz priekšlaicīgi. Pastāvīga piekļuve saglabājas pēc pārstartēšanas un paliek iespējota, līdz to atspējojat.

Omarchy iestatījumu pakotnes atjaunināšana vai noņemšana izbeidz jebkuru pagaidu piešķiršanu, pirms mainās tās termiņa beigu atbalsts. Ja komanda ziņo par autorizācijas vai tīrīšanas kļūdu, novērsiet to, pirms mēģināt iespējot citu piešķiršanu; kļūda nenozīmē, ka piekļuve bez paroles ir neaktīva.

Skatieties uz šo bez ilūzijām: kamēr tas ir ieslēgts, jebkas, kas darbojas ar jūsu lietotāju, var darīt jebko kā root, neko neprasot. Tā ir visa būtība, un tas ir arī viss risks.

## Pieteikšanās bez paroles

Dažiem datoriem jāstartē, kad tur nav neviena, kas ievadītu diska paroli: attālam datoram, mājas serverim vai tādam, ko esat nodevis aģentam. _Iestatīšana > Drošība > Pieteikšanās bez paroles_ ievieto atslēgu, kas atbloķē disku, sāknēšanas attēlā, lai dators sāknētos tieši uz jūsu darbvirsmu, **Nākamajai sāknēšanai**, **Nākamajām 3 sāknēšanām** vai **Vienmēr**. Arī pamodināšana no miega pārstāj prasīt jūsu paroli. Palaidiet to vēlreiz, lai to izslēgtu, kas noņem atslēgu no diska.

Kamēr tas ir ieslēgts, šifrēšana vairs neaizsargā datoru pret kādu, kas to paņem: atslēga ceļo kopā ar to. Ieslēdziet to tikai tik ilgi, cik jums to vajag.

## Secure Boot

Secure Boot liek jūsu datoram pārbaudīt, vai sāknēšanas ielādētājs un kodols ir parakstīti, pirms tos startē. Dažām spēlēm tas ir nepieciešams, piemēram, [Fortnite](26-gaming.md#fortnite). Tas darbojas lielākajā daļā Intel un AMD datoru. Mac datori, Steam Deck un HP ZBook Ultra G3a 16 ir izslēgti. ZBook ir nepieciešams miega režīma apiešanas risinājums, kas konfliktē ar Secure Boot.

### Pirms sākat

- Ja arī izmantojat Windows ar BitLocker, [apturiet BitLocker](#windows-and-bitlocker), pirms maināt jebko savos UEFI iestatījumos.
- Palaidiet `omarchy update` un pārstartējiet, ja tas tiek prasīts.
- Savos UEFI iestatījumos ieslēdziet **TPM 2.0** (bieži sauktu par Intel PTT vai AMD fTPM) un **IOMMU** (Intel VT-d vai AMD-Vi).
- Palaidiet `omarchy-boot-backend`. Ja tas rāda `limine`, vispirms pārslēdzieties uz systemd-boot ar Omarchy izvēlnes sadaļu _Atjaunināšana > Secure Bootloader_ (`Super + Space`) un pārstartējiet divreiz, kad tiek prasīts. Pārslēgšana izdzēš jūsu vecākos momentuzņēmumus, un Windows var pazust no sāknēšanas izvēlnes (to joprojām varat startēt no datora paša sāknēšanas izvēlnes). Ja šīs izvēlnes vienības tur nav, Secure Boot šajā instalācijā nav pieejams.
- Jūsu UEFI iestatījumiem jāļauj notīrīt Secure Boot atslēgas. Daži klēpjdatori, piemēram, daudzi Razer Blades, to neļauj un pagaidām nevar izmantot Secure Boot.
- Hibernācija nedarbojas, kamēr Secure Boot ir ieslēgts, un dažus vecākus momentuzņēmumus nevar atjaunot.

### Secure Boot ieslēgšana

1. Pārbaudiet, vai jūsu dators ir gatavs.

   ```bash
   sudo omarchy boot secure --check
   ```

   Ja tas neko neizdrukā, esat gatavs. Ja tas ziņo par problēmu, novērsiet to (skatiet [Problēmu novēršana](#troubleshooting)) un palaidiet pārbaudi vēlreiz.

2. Ja jau esat iestatījis Omarchy Secure Boot un saglabājis tā atslēgas vai pārvaldāt savas atslēgas ar `sbctl`, pārejiet uz 3. soli. Ja paļaujaties uz citām pielāgotām Secure Boot atslēgām, apstājieties šeit un sazinieties ar to, kas pārvalda šīs atslēgas. To notīrīšana var neļaut sāknēties citai operētājsistēmai. Pretējā gadījumā pārstartējiet savos UEFI iestatījumos ar `systemctl reboot --firmware-setup`, notīriet visas Secure Boot atslēgas, kā parādīts tabulā zemāk, pēc tam saglabājiet un izejiet.

3. Atpakaļ Omarchy ieslēdziet Secure Boot un pārstartējiet:

   ```bash
   sudo omarchy boot secure enable
   ```

4. Lielākā daļa datoru pēc tam Secure Boot ieslēdz paši. Ja jūsu dators to nedara, ieslēdziet to savos UEFI iestatījumos. ASUS platēs arī iestatiet **OS Type** uz **Windows UEFI Mode**.

5. Pārbaudiet, vai tas darbojas. Katrai rindai jārāda `PASS`:

   ```bash
   sudo omarchy boot secure status
   ```

6. Ja apturējāt BitLocker, sāknējiet Windows un [ieslēdziet to atpakaļ](#windows-and-bitlocker).

### Secure Boot atslēgu notīrīšana

Izvēlieties opciju, kas notīra **visas** atslēgas. Neizvēlieties **Restore Factory Keys**, **Reset All Keys** vai **Reset BIOS Defaults**. Izvēlņu nosaukumi dažādos modeļos atšķiras, tāpēc pārbaudiet sava datora rokasgrāmatu, ja nevarat to atrast.

| Zīmols | Kur to atrast |
|---|---|
| **Dell / Alienware** | _Boot Configuration > Secure Boot > Expert Key Management_: iespējojiet **Custom Mode**, pēc tam **Delete All Keys**. Atstājiet Custom Mode ieslēgtu. Ja pēc tam startēšanas laikā ekrāns paliek melns galddatorā ar grafikas karti, tā vietā pievienojiet monitoru mātesplatei. |
| **Lenovo / ThinkPad** | _Security > Secure Boot_: **Clear All Secure Boot Keys**. Dažos modeļos **Reset to Setup Mode** tās visas nenotīra. |
| **ASUS** | _Boot > Secure Boot_: iestatiet **Secure Boot Mode** uz **Custom**, pēc tam _Key Management > Clear Secure Boot Keys_. |
| **MSI** | _Settings > Security > Secure Boot_: iestatiet **Secure Boot Mode** uz **Custom**, izslēdziet **Provision Factory Default Keys**, pēc tam _Key Management > Delete All Secure Boot Variables_. |
| **Gigabyte / AORUS** | _Boot > Secure Boot_: iestatiet **Secure Boot Mode** uz **Custom**, pēc tam _Key Management > Reset to Setup Mode_. Atbildiet ar nē, ja tas piedāvā **Reset without saving**. |
| **ASRock** | _Security > Secure Boot_: iestatiet **Secure Boot Mode** uz **Custom**, pēc tam _Key Management > Clear Secure Boot Keys_. |
| **HP / OMEN** | _Security > Secure Boot Configuration_: **Clear All Secure Boot Keys**, pēc tam apstipriniet, kad pārstartējat. |
| **Framework** | _Security > Secure Boot > Erase all Secure Boot Settings_. Atstājiet **Enforce Secure Boot** ieslēgtu. |

### Windows un BitLocker

Ja arī izmantojat Windows ar BitLocker, saglabājiet savu 48 ciparu atkopšanas atslēgu kaut kur citur, nevis šajā datorā. Pirms maināt jebkādus UEFI iestatījumus, atveriet termināli kā administrators sistēmā Windows un palaidiet:

```powershell
manage-bde -protectors -disable C: -RebootCount 0
```

Kad esat gatavs atkal ieslēgt BitLocker, startējiet Windows no datora paša sāknēšanas izvēlnes un palaidiet šo administratora terminālī.

```powershell
manage-bde -protectors -enable C:
```

### Secure Boot izslēgšana

1. Ja izmantojat Windows ar BitLocker, vispirms [apturiet to](#windows-and-bitlocker).
2. Pārstartējiet savos UEFI iestatījumos ar `systemctl reboot --firmware-setup` un iestatiet **Secure Boot** uz **Disabled**.
3. Atpakaļ Omarchy palaidiet:

   ```bash
   sudo omarchy boot secure disable
   ```

4. Ja apturējāt BitLocker, sāknējiet Windows un [ieslēdziet to atpakaļ](#windows-and-bitlocker).

### Problēmu novēršana

| Problēma | Risinājums |
|---|---|
| Pārbaude piemin DKMS moduļus | Secure Boot nevar ielādēt draiverus, ko jūsu dators izveidojis pats. Noņemiet `-dkms` pakotni, ko tā nosauc, un tās atlikušo mapi `/var/lib/dkms`, vai aizstājiet to ar Omarchy parakstīto versiju, piemēram, `linux-omarchy-nvidia-open` priekš `nvidia-open-dkms`. Xbox kontrolieriem palaidiet `omarchy install gaming xbox-controllers`. Parakstītiem draiveriem `linux-omarchy` jābūt jūsu vienīgajam kodolam, un tas nedrīkst būt aizturēts no atjauninājumiem. |
| Trūkst TPM 2.0 | Ieslēdziet **TPM 2.0** (Intel PTT vai AMD fTPM) savos UEFI iestatījumos. Ja ir PCR bankas iestatījums, izvēlieties **SHA-256**. |
| IOMMU nav pieejams | Ieslēdziet **Intel VT-d** vai **AMD-Vi** savos UEFI iestatījumos. |
| `iommu.passthrough=0 missing or overridden` | Palaidiet `sudo omarchy-boot-rebuild` un pārstartējiet. |
| `immutable` atslēgas kļūda reģistrēšanas laikā | Jūsu aparātprogrammatūra, iespējams, notīrījusi tikai vienu atslēgu. Ja iestatāt ar jaunām atslēgām, izmantojiet opciju, kas notīra **visas** Secure Boot atslēgas. |
| `SecureBoot=0` pēc pārstartēšanas | Ieslēdziet **Secure Boot** savos UEFI iestatījumos. ASUS platēs arī iestatiet **OS Type** uz **Windows UEFI Mode**. |
| `extra signature` kļūda | Cits rīks, piemēram, `sbctl sign`, atkārtoti parakstījis Omarchy sāknēšanas failus. Palaidiet `sudo omarchy boot secure status` un izmantojiet `sudo sbctl remove-file <path>` katram ceļam, kas uzskaitīts `sbctl tracking` rindā. Ja kļūda nosauc kodolu, pārinstalējiet to ar `sudo pacman -S linux-omarchy`. Ja tā nosauc ielādētāju, palaidiet `sudo pacman -S systemd-boot-omarchy-signed`. Pēc tam palaidiet `sudo omarchy-boot-rebuild`. Neizmantojiet `sbctl sign` Omarchy failiem. |
| Rūpnīcas atiestatīšana vai momentuzņēmuma atjaunošana atsakās darboties | Vispirms [izslēdziet Secure Boot](#turn-off-secure-boot). |

## Parakstīšanas atslēgas

Publiskā atslēga visiem ISO parakstiem un Omarchy repo pakotnei ir `40DFB630FF42BCFFB047046CF0134EE680CAC571` ([pārbaudīt vietnē openpgp.org](https://keys.openpgp.org/search?q=pkgs%40omarchy.org)). `omarchy/omarchy-keyring` pakotnē arī ir šī atslēga, un tā tiks izmantota, lai nemanāmi izplatītu jebkādus iespējamos atjauninājumus.

Jebkura ISO laidiena parakstu varat atrast, pievienojot tā URL `.sig`, piemēram, `https://iso.omarchy.org/omarchy-x.x.x-x86.iso.sig` vai `https://iso.omarchy.org/omarchy-x.x.x-aarch64.iso.sig`.
