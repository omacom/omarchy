# Drošība

Omarchy drošību uztver ārkārtīgi nopietni. Šī ir operētājsistēma, kas paredzēta, lai jūs ar to varētu veikt _Īstu Darbu_ _Īstajā Pasaulē_, kur klēpjdatora pazaudēšana nedrīkst pārvērsties drošības ārkārtas situācijā. Uzreiz pēc instalēšanas, jums neko neiestatot:

- **Pašreizējais Omarchy ISO šifrē jūsu sistēmu un failus.** Tas izmanto LUKS, standarta Linux disku šifrēšanu. Jūsu diska parole aizsargā jūsu failus, ja dators tiek pazaudēts vai nozagts. Vecākas instalācijas, iespējams, tika izveidotas bez šifrēšanas.
- **Ugunsmūris ir ieslēgts.** Visa ienākošā datplūsma ir bloķēta, izņemot to nedaudz, kas nepieciešams mājas tīklam. Skatiet [ugunsmūri](#the-firewall).
- **Drošības labojumi pienāk ātri.** Arch, distribūcija, uz kuras būvēts Omarchy, ir ritinoša distribūcija, tāpēc jebkuras ievainojamības labojums ir pieejams, tiklīdz tas ir sapakots. Palaidiet `omarchy update`, un tas jums ir.
- **Jūsu programmatūra nāk no īsa avotu saraksta.** Skatiet [no kurienes nāk jūsu programmatūra](#where-your-software-comes-from).

Pārējā šīs nodaļas daļa ir par to, ko varat mainīt: savas paroles, to, kad dators tās prasa, kā nodot datoru tālāk, un Secure Boot. Par pieteikšanos ar pirksta nospiedumu un FIDO2 skatiet [aparatūras autentifikāciju](38-hardware-authentication.md).

## Paroļu maiņa

Šifrētai instalācijai ir divas paroles: viena atbloķē disku palaišanas laikā, otra ir paredzēta pieteikšanai un `sudo`. Iestatīšana padara tās vienādas, un _Update > Password_ Omarchy izvēlnē (`Super + Space`) maina abas kopā, tāpēc tās paliek vienādas. Tā prasa pašreizējo diska paroli, pēc tam jauno, nomaina diska paroli un pēc tam iestata tai atbilstošu jūsu pieteikšanās paroli.

- Datorā bez diska šifrēšanas tā nomaina tikai jūsu pieteikšanās paroli.
- Ja maiņa tiek pārtraukta, palaidiet _Update > Password_ vēlreiz. Tā prasīs paroli, kas tagad atbloķē disku, pabeigs maiņu un iestatīs to kā jūsu pieteikšanās paroli.
- Lai mainītu cita šifrēta diska paroli, terminālī palaidiet `omarchy drive password`.

## Sudo bez paroles

Dažreiz vēlaties, lai `sudo` pārstātu prasīt, visbiežāk tad, kad MI aģents jūsu vietā veic ilgu sistēmas darba posmu. _Setup > Security > Passwordless Sudo_ prasa, cik ilgi atļaut piekļuvi: **15 minūtes**, **1 stunda**, **1 diena** vai **Pastāvīgi**. Kamēr piekļuve ir aktīva, augšējā joslā blakus pārējiem indikatoriem parādās sarkana brīdinājuma ikona. Noklikšķiniet uz tās vai palaidiet komandu vēlreiz, lai piekļuvi izslēgtu. Varat arī norādīt savu minūšu skaitu (no 1 līdz 1440) ar `omarchy security passwordless sudo 30` vai izmantot `omarchy security passwordless sudo permanent`.

Piekļuve ar laika ierobežojumu automātiski beidzas, tostarp tūlīt pēc atgriešanās no miega režīma, kas šķērsojis termiņu. Datora restartēšana to beidz priekšlaicīgi. Pastāvīga piekļuve saglabājas pēc pārstartēšanas un paliek ieslēgta, līdz to atspējojat.

Omarchy atjauninājums var priekšlaicīgi izbeigt piekļuvi ar laika ierobežojumu. Un, ja komanda ziņo par autorizācijas vai attīrīšanas kļūdu, novērsiet to pirms mēģināt vēlreiz: kļūda nenozīmē, ka piekļuve bez paroles ir izslēgta.

Esiet par šo pilnīgi skaidrībā: kamēr tā ir ieslēgta, jebkas, kas darbojas ar jūsu lietotāju, var bez prasīšanas darīt jebko kā root. Tā ir visa jēga, un tas ir arī viss risks.

## Pieteikšanās bez paroles

Dažiem datoriem ir jāstartē, kad klāt nav neviena, kas ievadītu diska paroli: attālināts dators, mājas serveris vai dators, kuru esat nodevis aģentam. _Setup > Security > Passwordless Login_ ievieto atslēgu, kas atbloķē disku, palaišanas attēlā, tāpēc dators palaižas tieši līdz jūsu darbvirsmai — **Nākamajai palaišanai**, **Nākamajām 3 palaišanām** vai **Vienmēr**. Arī pamodināšana no miega režīma pārstāj prasīt jūsu paroli. Palaidiet to vēlreiz, lai to izslēgtu, kas izņem atslēgu no diska.

Kamēr tā ir ieslēgta, šifrēšana vairs neaizsargā datoru pret kādu, kas to paņem: atslēga ceļo tam līdzi. Ieslēdziet to tikai uz tik ilgu laiku, cik jums to vajag. (Par šādu datoru instalēšanu bez tiešas piekļuves skatiet [neuzraudzītas instalācijas](06-unattended-installs.md).)

## SSH aģents

Ja jūsu SSH atslēgai ir ieejas frāze, tā jums tiek prasīta katru reizi, kad izmantojat `ssh` vai `git push`. SSH aģents glabā jums atbloķēto atslēgu, tāpēc ieejas frāzi ievadāt tikai vienu reizi. Omarchy tādu pēc noklusējuma nedarbina, taču to ieslēgt ir viens solis:

1. Omarchy izvēlnē izvēlieties _Setup > Security > SSH Agent_.
2. Izrakstieties un pierakstieties atpakaļ, lai katra lietotne par to zinātu.

Pirmo reizi, kad izmantojat atslēgu ar ieejas frāzi, dialogs to prasa, ar iespēju atcerēties to jūsu atslēgu piekariņā, lai jums vairs neprasītu.

Lai to izslēgtu, izvēlieties _Remove > Services > SSH Agent_ un izrakstieties un pierakstieties atpakaļ.

Ja savām SSH atslēgām izmantojat 1Password, jums tas nav vajadzīgs. 1Password ir savs aģents.

## Ugunsmūris

Ugunsmūris pēc noklusējuma ir ieslēgts un bloķē visu ienākošo datplūsmu, ar dažiem izņēmumiem:

| Atļauts ienākošais | Kāpēc |
| --- | --- |
| Ports 53317 | [LocalSend](https://localsend.org/) failu koplietošana |
| Multiraides DNS (ports 5353) | Ļauj printeriem un citām ierīcēm jūsu tīklā atrast vienai otru. Tas tur arī paziņo jūsu datora nosaukumu. |
| Ping, DHCP un UPnP atklāšana | UFW standarta atļaujas, tostarp adreses iegūšana no jūsu maršrutētāja |
| DNS pieprasījumi no Docker konteineriem | Pieņemti tikai Docker tilta adresē (172.17.0.1), datora paša atrisinātājā, no privātajiem adrešu diapazoniem, ko Docker piešķir saviem konteineriem |

Vēl divas lietas ir noslēgtas, kuras jūs varētu sagaidīt atvērtas:

- **SSH ir izslēgts**, līdz to ieslēdzat ar _Setup > Security > SSHD_, kas autorizē jūsu SSH atslēgu, izslēdz pieteikšanos ar paroli un tikai pēc tam atver portu 22 (ar ātruma ierobežojumu pret brutāla spēka uzbrukumiem).
- **Docker nevar nejauši atvērt portus pasaulei.** Omarchy izmanto [ufw-docker](https://github.com/chaifeng/ufw-docker) iestatījumu, lai jūsu konteineri netiktu atklāti.

## No kurienes nāk jūsu programmatūra

Pēc noklusējuma Omarchy paļaujas tikai uz pakotnēm no Arch paša core/extra/multilib repozitorijiem (ARM datoros — Arch Linux ARM) un sava Omarchy Package Repository. Jūs varat instalēt programmatūru no AUR, taču pamata instalācija to nedara. Tikai dažas izvēles instalācijas, piemēram, trešo pušu pārlūkprogrammas, velk no AUR.

Omarchy izplatīšanas infrastruktūra (ISO faili, Omarchy pakotnes, Arch spogulis) ir mitināta Cloudflare CDN, aiz tā DDoS aizsardzības, kas nodrošina tās pieejamību. Viss ir parakstīts, skatiet [parakstīšanas atslēgas](#signing-keys).

## Jau lietota datora nodošana tālāk

Ja nododat savu datoru kādam citam, jums tas nav jāpārinstalē. Palaidiet _Remove > Factory Reset_ Omarchy izvēlnē, ierakstiet `reset`, lai apstiprinātu, ievadiet sava diska šifrēšanas paroli, ja tā tiek prasīta, un pārstartējiet.

Tas izdzēš katru lietotāja kontu un visu, kas atrodas `/home`, izmet visas pakotnes un sistēmas izmaiņas, ko esat veicis kopš instalēšanas, un notīra datora identitāti: tīkla savienojumus, resursdatora atslēgas un visu. Tas, kas palaižas pēc tam, ir iestatīšanas vednis no pirmās palaišanas, gatavs, lai tā jaunais īpašnieks ievadītu savu vārdu un paroli, kas arī atbloķē disku, ja tas ir šifrēts.

Trīs lietas, kas jāzina vispirms:

- Tas darbojas, atjaunojot bāzes [momentuzņēmumu](48-system-snapshots.md), ko izveido instalētājs, tāpēc tas ir pieejams tikai datoros, kas instalēti no Omarchy ISO.
- Rūpnīcas atiestatīšana nav droša dzēšana. Nešifrētā diskā tā izdzēš jūsu failus, un šifrētā tā nomaina paroli, atkārtoti nešifrējot to, kas tur bija. Ja dati bija sensitīvi, pirms pārinstalēšanas un datora nodošanas izmantojiet diska ražotāja drošās dzēšanas procedūru.
- Ja ieslēdzāt Secure Boot, pirms atiestatīšanas [izslēdziet to](#turn-off-secure-boot). Dators, kas Secure Boot vajadzībām tika pārvietots uz systemd-boot, atgriežas pie sava sākotnējā sāknēšanas ielādētāja, tāpēc tā nākamais īpašnieks iestata Secure Boot no sākuma.

## Parakstīšanas atslēgas

Katrs Omarchy ISO un pakotne ir parakstīta, tāpēc varat pārbaudīt, vai lejupielādētais ir tas, ko Omarchy publicēja. Publiskā atslēga visiem ISO parakstiem un Omarchy repozitorija pakotnēm ir `40DFB630FF42BCFFB047046CF0134EE680CAC571` ([pārbaudīt vietnē openpgp.org](https://keys.openpgp.org/search?q=pkgs%40omarchy.org)). Pakotne `omarchy/omarchy-keyring` to arī satur, un tā ir veids, kā jebkuras turpmākas atslēgas maiņas nonāk jūsu datorā.

Jebkuras ISO laidiena parakstu varat atrast, pievienojot tā URL `.sig`, piemēram, `https://iso.omarchy.org/omarchy-x.x.x-x86.iso.sig`, `https://iso.omarchy.org/omarchy-x.x.x-aarch64.iso.sig` vai `https://iso.omarchy.org/omarchy-x.x.x-snapdragon.iso.sig`. Ķīnas izdevuma ISO tā vietā sākas ar `omarchy-cn`, piemēram, `https://iso.omarchy.cn/omarchy-cn-x.x.x-x86.iso.sig`.

## Secure Boot

Secure Boot liek jūsu datoram pirms palaišanas pārbaudīt, vai sāknēšanas ielādētājs (mazā programma, kas palaiž Omarchy) un kodols ir parakstīti, tāpēc palaišanas laikā nevar ielādēties nekas viltots. Ikdienas lietošanai tas jums nav vajadzīgs, bet dažām spēlēm gan, piemēram, [Fortnite](23-gaming.md#fortnite).

Tas darbojas lielākajā daļā Intel un AMD PC, kā arī UEFI ARM64 datoros ar TPM 2.0, ARM SMMU un parakstītu ARM64 kodolu (`linux-omarchy-efi-signed`, piemēram, atbalstītos Snapdragon klēpjdatoros). Tas nav pieejams Mac datoros, Raspberry Pi, Steam Deck, HP ZBook Ultra G3a 16 vai ARM datoros bez TPM 2.0 vai UEFI Secure Boot atslēgu pārvaldības. ZBook nepieciešams miega režīma apiešanas risinājums, kas konfliktē ar Secure Boot.

Vienkāršākais veids, kā to iestatīt, ir _Setup > Security > Secure Boot_ Omarchy izvēlnē (`Super + Space`), kas jūs izved cauri visam tālākajam un pēc katras pārstartēšanas atveras no jauna. Ja šī izvēlnes vienuma tur nav, Secure Boot šajā instalācijā nav pieejams. Tālākās darbības ir tas pats, darīts manuāli.

Vairākas darbības notiek jūsu UEFI iestatījumos, programmaparatūras iestatīšanas ekrānā, ko agrāk sauca par BIOS. `systemctl reboot --firmware-setup` pārstartē tieši tajā.

### Pirms sākat

Ziniet, no kā atsakāties:

- Hibernācija nedarbojas, kamēr Secure Boot ir ieslēgts.
- Dažus vecākus momentuzņēmumus nevar atjaunot.

Pēc tam pārbaudiet katru no šiem:

- **Windows ar BitLocker?** Pirms jebkādu izmaiņu veikšanas UEFI iestatījumos [apturiet BitLocker](#windows-and-bitlocker).
- **Viss atjaunināts?** Palaidiet `omarchy update` un pārstartējiet, ja tas tiek prasīts.
- **TPM 2.0 un IOMMU ieslēgti?** Savos UEFI iestatījumos ieslēdziet **TPM 2.0**, drošības mikroshēmu jūsu datorā (bieži sauktu par Intel PTT vai AMD fTPM), un **IOMMU**, kas norobežo, kam ierīces var piekļūt atmiņā (Intel VT-d vai AMD-Vi).
- **Vai varat notīrīt Secure Boot atslēgas?** Jūsu UEFI iestatījumiem tas ir jāatļauj. Daži klēpjdatori, piemēram, daudzi Razer Blades, to neatļauj un pagaidām nevar izmantot Secure Boot.
- **Joprojām izmantojat Limine ar MBR disku?** Pirms Omarchy var pārslēgties uz systemd-boot Secure Boot vajadzībām, diskam, kurā atrodas jūsu EFI sistēmas nodalījums, jāizmanto GPT. Pārslēgšanās apstājas pirms izmaiņu veikšanas, ja tā atrod MBR (`dos`).
- **Kurš sāknēšanas ielādētājs?** Palaidiet `omarchy boot backend`. Ja tas saka `limine`, jums jāizmanto izvēlne, nevis tālākās darbības, jo tā vispirms pārvieto jūsu datoru uz systemd-boot, sāknēšanas ielādētāju, kas nepieciešams Secure Boot. Tam nepieciešamas divas pārstartēšanas, un to nevar atsaukt. Pārvietošana izdzēš jūsu vecākos momentuzņēmumus, un Windows var pazust no palaišanas izvēlnes, tāpēc pirms sākat pārliecinieties, ka jūsu datora paša palaišanas izvēlne var palaist Windows.

### Secure Boot ieslēgšana

1. Pārbaudiet, vai jūsu dators ir gatavs.

   ```bash
   sudo omarchy boot secure --check
   ```

   Ja tas neko neizdrukā, esat gatavs. Ja tas ziņo par problēmu, novērsiet to (skatiet [problēmu novēršanu](#troubleshooting)) un palaidiet pārbaudi vēlreiz.

2. Ja jau esat iestatījis Omarchy Secure Boot un saglabājis tā atslēgas vai pārvaldāt savas atslēgas ar `sbctl`, pārejiet uz 3. soli. Ja paļaujaties uz citām pielāgotām Secure Boot atslēgām, apstājieties šeit un sazinieties ar to, kas pārvalda šīs atslēgas. To notīrīšana var neļaut citai operētājsistēmai palaisties. Pretējā gadījumā pārstartējiet savos UEFI iestatījumos ar `systemctl reboot --firmware-setup`, notīriet visas Secure Boot atslēgas, kā parādīts tabulā tālāk, pēc tam saglabājiet un izejiet.

3. Atpakaļ Omarchy reģistrējiet Secure Boot atslēgas:

   ```bash
   sudo omarchy boot secure enable
   ```

   Snapdragon X2 HP OmniBook Ultra 14 datorā pārstartējiet tieši UEFI iestatījumos ar `systemctl reboot --firmware-setup` un pirms Omarchy palaišanas iestatiet **Secure Boot** uz **Enabled**. Pirmajā palaišanā tūlīt pēc **Clear All Secure Boot Keys** HP programmaparatūra var vienu reizi izdzēst tikko reģistrētās atslēgas (pat ieejot UEFI tieši); ja UEFI joprojām rāda **Platform Key: Not Enrolled**, izejiet nesaglabājot, reģistrējiet vēl vienu reizi un pēc tam UEFI ieslēdziet **Secure Boot**. Citos modeļos pārstartējiet kā parasti.

4. Lielākā daļa datoru pēc tam Secure Boot ieslēdz paši. Ja jūsu dators to nedara, ieslēdziet to savos UEFI iestatījumos. ASUS platēs iestatiet arī **OS Type** uz **Windows UEFI Mode**.

5. Pārbaudiet, vai tas darbojas. Katrā rindā jāsaka `PASS`:

   ```bash
   sudo omarchy boot secure status
   ```

6. Ja apturējāt BitLocker, palaižiet Windows un [ieslēdziet to atpakaļ](#windows-and-bitlocker).

### Secure Boot atslēgu notīrīšana

Izvēlieties opciju, kas notīra **visas** atslēgas. Neizvēlieties **Restore Factory Keys**, **Reset All Keys** vai **Reset BIOS Defaults**. Izvēlņu nosaukumi dažādos modeļos atšķiras, tāpēc pārbaudiet sava datora rokasgrāmatu, ja nevarat to atrast.

| Zīmols | Kur to atrast |
|---|---|
| **Dell / Alienware** | _Boot Configuration > Secure Boot > Expert Key Management_: iespējojiet **Custom Mode**, pēc tam **Delete All Keys**. Atstājiet Custom Mode ieslēgtu. Ja pēc tam galddatorā ar grafikas karti ekrāns palaišanas laikā paliek melns, pievienojiet monitoru mātesplatei. |
| **Lenovo / ThinkPad** | _Security > Secure Boot_: **Clear All Secure Boot Keys**. Dažos modeļos **Reset to Setup Mode** tās visas nenotīra. |
| **ASUS** | _Boot > Secure Boot_: iestatiet **Secure Boot Mode** uz **Custom**, pēc tam _Key Management > Clear Secure Boot Keys_. |
| **MSI** | _Settings > Security > Secure Boot_: iestatiet **Secure Boot Mode** uz **Custom**, izslēdziet **Provision Factory Default Keys**, pēc tam _Key Management > Delete All Secure Boot Variables_. |
| **Gigabyte / AORUS** | _Boot > Secure Boot_: iestatiet **Secure Boot Mode** uz **Custom**, pēc tam _Key Management > Reset to Setup Mode_. Atbildiet nē, ja tas piedāvā **Reset without saving**. |
| **ASRock** | _Security > Secure Boot_: iestatiet **Secure Boot Mode** uz **Custom**, pēc tam _Key Management > Clear Secure Boot Keys_. |
| **HP / OMEN** | _Security > Secure Boot Configuration_ (vai _Boot Options_ OmniBook datorā): **Clear All Secure Boot Keys**, pēc tam apstipriniet, kad pārstartējat. |
| **Framework** | _Security > Secure Boot > Erase all Secure Boot Settings_. Atstājiet **Enforce Secure Boot** ieslēgtu. |

### Windows un BitLocker

BitLocker ir Windows disku šifrēšana, un tā var pieprasīt savu atkopšanas atslēgu, kad mainās palaišanas iestatījums. Tāpēc, ja izmantojat arī Windows ar BitLocker, apturiet to, kamēr iestatāt Secure Boot. (Apturēšana šeit ir pietiekama. Omarchy instalēšana blakus Windows ir citādi: tam BitLocker ir jābūt [pilnībā izslēgtam](04-dual-boot-install.md#bitlocker).)

Vispirms saglabājiet savu 48 ciparu atkopšanas atslēgu kaut kur citur, nevis šajā datorā. Pēc tam, pirms maināt jebkādus UEFI iestatījumus, atveriet termināli kā administrators Windows un palaidiet:

```powershell
manage-bde -protectors -disable C: -RebootCount 0
```

Kad esat gatavs ieslēgt BitLocker atpakaļ, palaidiet Windows no sava datora paša palaišanas izvēlnes un palaidiet šo administratora terminālī.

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

4. Ja apturējāt BitLocker, palaižiet Windows un [ieslēdziet to atpakaļ](#windows-and-bitlocker).

### Problēmu novēršana

| Problēma | Labojums |
|---|---|
| Pārbaude piemin DKMS moduļus | DKMS moduļi ir draiveri, ko jūsu dators izveidoja pats, un Secure Boot tos nevar ielādēt. Noņemiet tās nosaukto `-dkms` pakotni un tās atlikušo mapi `/var/lib/dkms` vai aizstājiet to ar Omarchy parakstīto versiju, piemēram, `linux-omarchy-nvidia-open` priekš `nvidia-open-dkms`. Xbox kontrolieriem palaidiet `omarchy install gaming xbox-controllers`. Parakstītiem draiveriem nepieciešams, lai `linux-omarchy` būtu jūsu vienīgais kodols un netiktu atturēts no atjauninājumiem. |
| Trūkst TPM 2.0 | Ieslēdziet **TPM 2.0** (Intel PTT vai AMD fTPM) savos UEFI iestatījumos. Ja ir PCR bankas iestatījums, izvēlieties **SHA-256**. |
| IOMMU nav pieejams | Ieslēdziet **Intel VT-d** vai **AMD-Vi** savos UEFI iestatījumos. |
| `iommu.passthrough=0 missing or overridden` | Palaidiet `sudo omarchy boot rebuild` un pārstartējiet. |
| `immutable` atslēgas kļūda reģistrēšanas laikā | Jūsu programmaparatūra, iespējams, notīrīja tikai vienu atslēgu. Ja iestatāt ar jaunām atslēgām, izmantojiet opciju, kas notīra **visas** Secure Boot atslēgas. |
| `SecureBoot=0` pēc pārstartēšanas | Ieslēdziet **Secure Boot** savos UEFI iestatījumos. ASUS platēs iestatiet arī **OS Type** uz **Windows UEFI Mode**. |
| `extra signature` kļūda | Cits rīks, piemēram, `sbctl sign`, atkārtoti parakstīja Omarchy palaišanas failus. Palaidiet `sudo omarchy boot secure status` un izmantojiet `sudo sbctl remove-file <path>` katram ceļam, kas norādīts `sbctl tracking` rindā. Ja kļūda nosauc kodolu, pārinstalējiet to ar `sudo pacman -S linux-omarchy`. Ja tā nosauc ielādētāju, palaidiet `sudo pacman -S systemd-boot-omarchy-signed`. Pēc tam palaidiet `sudo omarchy boot rebuild`. Neizmantojiet `sbctl sign` Omarchy failiem. |
| Rūpnīcas atiestatīšana vai momentuzņēmuma atjaunošana atsakās darboties | Vispirms [izslēdziet Secure Boot](#turn-off-secure-boot). |
