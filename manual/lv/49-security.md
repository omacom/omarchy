# Drošība

Omarchy drošību uztver ārkārtīgi nopietni. Šī ir domāta kā operētājsistēma, ko varat izmantot, lai darītu _Īstu Darbu_ _Īstajā Pasaulē_, kur klēpjdatora pazaudēšana nedrīkst pārvērsties par drošības ārkārtas situāciju. Uzreiz pēc instalēšanas, jums neko neiestatot:

- **Pašreizējais Omarchy ISO šifrē jūsu sistēmu un failus.** Tas izmanto LUKS, standarta Linux diska šifrēšanu. Jūsu diska parole aizsargā jūsu failus, ja dators tiek pazaudēts vai nozagts. Vecākas instalācijas, iespējams, tika izveidotas bez šifrēšanas.
- **Ugunsmūris ir ieslēgts.** Visa ienākošā datplūsma tiek bloķēta, izņemot to nedaudz, kas nepieciešams mājas tīklam. Skatiet [ugunsmūri](#the-firewall).
- **Drošības labojumi pienāk ātri.** Arch, distributīvs, uz kura būvēts Omarchy, ir ritinošs distributīvs, tāpēc jebkuras ievainojamības labojums ir pieejams, tiklīdz tas ir sapakots. Palaidiet `omarchy update`, un tas jums ir.
- **Jūsu programmatūra nāk no īsa avotu saraksta.** Skatiet [no kurienes nāk jūsu programmatūra](#where-your-software-comes-from).

Šīs nodaļas pārējā daļa ir par to, ko varat mainīt: jūsu paroles, kad iekārta tās prasa, kā nodot iekārtu tālāk un Secure Boot. Par pirksta nospieduma un FIDO2 pieteikšanos skatiet [aparatūras autentifikāciju](38-hardware-authentication.md).

## Paroļu mainīšana

Šifrētai instalācijai ir divas paroles: viena atbloķē disku sāknēšanas laikā, otra ir paredzēta pieteikšanai un `sudo`. Iestatīšana padara tās vienādas, un _Update > Password_ Omarchy izvēlnē (`Super + Space`) maina abas kopā, tāpēc tās paliek vienādas. Tā prasa pašreizējo diska paroli, pēc tam jauno, nomaina diska paroli un pēc tam iestata jūsu pieteikšanās paroli, lai tā sakristu.

- Iekārtā bez diska šifrēšanas tā maina tikai jūsu pieteikšanās paroli.
- Ja maiņa tiek pārtraukta, palaidiet _Update > Password_ vēlreiz. Tā prasa paroli, kas tagad atbloķē disku, pabeidz maiņu un iestata jūsu pieteikšanās paroli uz to.
- Lai mainītu cita šifrēta diska paroli, terminālī palaidiet `omarchy drive password`.

## Sudo bez paroles

Dažreiz vēlaties, lai `sudo` pārstātu prasīt paroli, visbiežāk tad, kad AI aģents jūsu vietā veic garu sistēmas darbu posmu. _Setup > Security > Passwordless Sudo_ jautā, cik ilgi atļaut piekļuvi: **15 minūtes**, **1 stunda**, **1 diena** vai **Pastāvīgi**. Kamēr piekļuve ir aktīva, augšējā joslā blakus pārējiem indikatoriem parādās sarkana brīdinājuma ikona. Noklikšķiniet uz tās vai palaidiet komandu vēlreiz, lai piekļuvi izslēgtu. Varat arī norādīt savu minūšu skaitu (no 1 līdz 1440) ar `omarchy sudo passwordless 30` vai izmantot `omarchy sudo passwordless permanent`.

Laikā ierobežotā piekļuve beidzas automātiski, tostarp tūlīt pēc atsākšanas no miega režīma, kas šķērsoja termiņu. Datora restartēšana to beidz ātrāk. Pastāvīga piekļuve saglabājas pēc pārstartēšanas un paliek ieslēgta, līdz to atspējojat.

Omarchy atjauninājums var beigt laikā ierobežoto piekļuvi ātrāk. Un, ja komanda ziņo par autorizācijas vai tīrīšanas kļūdu, novērsiet to pirms mēģināt vēlreiz: kļūda nenozīmē, ka piekļuve bez paroles ir izslēgta.

Esiet par šo skaidrībā: kamēr tā ir ieslēgta, jebkas, kas darbojas kā jūsu lietotājs, var darīt jebko kā root, netiekot prasīts. Tas ir viss mērķis, un tas ir arī viss risks.

## Pieteikšanās bez paroles

Dažām iekārtām jāsākas, kad klāt nav neviena, kas ievadītu diska paroli: attālinātai iekārtai, mājas serverim vai tādai, ko esat nodevuši aģentam. _Setup > Security > Passwordless Login_ ievieto atslēgu, kas atbloķē disku, sāknēšanas attēlā, tāpēc iekārta sāknējas tieši uz jūsu darbvirsmu — **Nākamajai sāknēšanai**, **Nākamajām 3 sāknēšanām** vai **Vienmēr**. Arī pamodināšana no miega pārstāj prasīt jūsu paroli. Palaidiet to vēlreiz, lai to izslēgtu, kas izņem atslēgu no diska.

Kamēr tā ir ieslēgta, šifrēšana vairs neaizsargā iekārtu pret kādu, kurš to paņem: atslēga ceļo tai līdzi. Ieslēdziet to tikai uz tik ilgu laiku, cik jums tas nepieciešams. (Par šādu iekārtu instalēšanu bez uzraudzības skatiet [instalēšanu bez uzraudzības](06-unattended-installs.md).)

## SSH aģents

Ja jūsu SSH atslēgai ir ieejas frāze, tā tiek prasīta katru reizi, kad izmantojat `ssh` vai `git push`. SSH aģents tur atbloķēto atslēgu jūsu vietā, tāpēc ieejas frāzi ievadāt vienu reizi. Omarchy pēc noklusējuma tādu nedarbina, bet to ieslēgt ir viens solis:

1. Omarchy izvēlnē izvēlieties _Setup > Security > SSH Agent_.
2. Izrakstieties un ielogojieties atpakaļ, lai katra lietotne par to zinātu.

Pirmo reizi, kad izmantojat atslēgu ar ieejas frāzi, dialoglodziņš to prasa, ar iespēju atcerēties to jūsu atslēgu piekariņā, lai jums to vairs neprasītu.

Lai to izslēgtu, izvēlieties _Remove > Services > SSH Agent_ un izrakstieties un ielogojieties atpakaļ.

Ja savām SSH atslēgām izmantojat 1Password, jums tas nav nepieciešams. 1Password ir savs aģents.

## Ugunsmūris

Ugunsmūris pēc noklusējuma ir ieslēgts un bloķē visu ienākošo datplūsmu, ar dažiem izņēmumiem:

| Atļauts ienākošais | Kāpēc |
| --- | --- |
| Ports 53317 | [LocalSend](https://localsend.org/) failu kopīgošana |
| Multiraides DNS (ports 5353) | Ļauj printeriem un citām ierīcēm jūsu tīklā atrast vienai otru. Tas tur arī paziņo jūsu datora nosaukumu. |
| Ping, DHCP un UPnP atklāšana | UFW standarta atļaujas, tostarp adreses iegūšana no jūsu maršrutētāja |
| DNS vaicājumi no Docker konteineriem | Pieņemti tikai Docker tilta adresē (172.17.0.1), datora paša resolverī, no privāto adrešu diapazoniem, ko Docker piešķir saviem konteineriem |

Vēl divas lietas ir noslēgtas, kuras, iespējams, gaidījāt atvērtas:

- **SSH ir izslēgts**, līdz to ieslēdzat ar _Setup > Security > SSHD_, kas autorizē jūsu SSH atslēgu, izslēdz pieteikšanos ar paroli un tikai tad atver 22. portu (ar ātruma ierobežojumu pret brutāla spēka uzbrukumiem).
- **Docker nevar nejauši atvērt portus pasaulei.** Omarchy izmanto [ufw-docker](https://github.com/chaifeng/ufw-docker) iestatījumu, lai jūsu konteineri netiktu atklāti.

## No kurienes nāk jūsu programmatūra

Pēc noklusējuma Omarchy paļaujas tikai uz pakotnēm no Arch paša core/extra/multilib repozitorijiem (ARM iekārtās — Arch Linux ARM) un sava Omarchy Package Repository. Varat instalēt programmatūru no AUR, bet bāzes instalācija to nedara. Tikai dažas izvēles instalācijas, piemēram, trešo pušu pārlūkprogrammas, ņem no AUR.

Omarchy izplatīšanas infrastruktūra (ISO, Omarchy pakotnes, Arch spogulis) tiek mitināta Cloudflare CDN, aiz tā DDoS aizsardzības, kas to uztur pieejamu. Viss ir parakstīts, skatiet [parakstīšanas atslēgas](#signing-keys).

## Jau lietotas iekārtas nodošana tālāk

Ja nododat savu iekārtu kādam citam, jums tā nav jāinstalē no jauna. Palaidiet _Remove > Factory Reset_ Omarchy izvēlnē, ierakstiet `reset`, lai apstiprinātu, ievadiet savu diska šifrēšanas paroli, ja tiek prasīta, un pārstartējiet.

Tas izdzēš katru lietotāja kontu un visu `/home`, izmet visas pakotnes un sistēmas izmaiņas, ko esat veikuši kopš instalēšanas, un notīra iekārtas identitāti: tīkla savienojumus, hosta atslēgas un visu. Tas, kas atkal startējas, ir iestatīšanas vednis no pirmās sāknēšanas, gatavs jaunajam īpašniekam ievadīt savu vārdu un paroli, kas arī atbloķē disku, ja tas ir šifrēts.

Trīs lietas, kas jāzina iepriekš:

- Tas darbojas, atjaunojot bāzes [momentuzņēmumu](48-system-snapshots.md), ko instalētājs uzņem, tāpēc tas ir pieejams tikai iekārtās, kas instalētas no Omarchy ISO.
- Rūpnīcas atiestatīšana nav droša dzēšana. Nešifrētā diskā tā izdzēš jūsu failus, un šifrētā diskā tā maina paroli, nešifrējot no jauna to, kas tur bija. Ja dati bija sensitīvi, pirms pārinstalēšanas un iekārtas nodošanas izmantojiet diska ražotāja drošās dzēšanas procedūru.
- Ja ieslēdzāt Secure Boot, [izslēdziet to](#turn-off-secure-boot) pirms atiestatīšanas. Iekārta, kas Secure Boot dēļ tika pārvietota uz systemd-boot, atgriežas pie sava sākotnējā sāknēšanas ielādētāja, tāpēc tās nākamais īpašnieks iestata Secure Boot no sākuma.

## Parakstīšanas atslēgas

Katrs Omarchy ISO un pakotne ir parakstīta, tāpēc varat pārbaudīt, vai lejupielādētais ir tas, ko Omarchy publicēja. Publiskā atslēga visiem ISO parakstiem un Omarchy repo pakotnēm ir `40DFB630FF42BCFFB047046CF0134EE680CAC571` ([pārbaudīt vietnē openpgp.org](https://keys.openpgp.org/search?q=pkgs%40omarchy.org)). Pakotne `omarchy/omarchy-keyring` to arī satur, un caur to jebkura turpmāka atslēgas maiņa sasniedz jūsu iekārtu.

Jebkura ISO laidiena parakstu varat atrast, pievienojot tā URL `.sig`, piemēram, `https://iso.omarchy.org/omarchy-x.x.x-x86.iso.sig`, `https://iso.omarchy.org/omarchy-x.x.x-aarch64.iso.sig` vai `https://iso.omarchy.org/omarchy-x.x.x-snapdragon.iso.sig`. Ķīnas izdevuma ISO sākas ar `omarchy-cn` tā vietā, piemēram, `https://iso.omarchy.cn/omarchy-cn-x.x.x-x86.iso.sig`.

## Secure Boot

Secure Boot liek jūsu datoram pirms to startēšanas pārbaudīt, vai sāknēšanas ielādētājs (mazā programma, kas startē Omarchy) un kodols ir parakstīti, tāpēc sāknēšanas laikā nekas viltots nevar ielādēties. Ikdienas lietošanai tas nav nepieciešams, bet dažām spēlēm ir, piemēram, [Fortnite](23-gaming.md#fortnite).

Tas darbojas lielākajā daļā Intel un AMD PC. Tas nav pieejams ARM iekārtās (RTX Spark klēpjdatoros, DGX Spark, Snapdragon klēpjdatoros, Raspberry Pi), Mac datoros, Steam Deck vai HP ZBook Ultra G3a 16. ZBook nepieciešams miega režīma apiešanas risinājums, kas konfliktē ar Secure Boot.

Vienkāršākais veids, kā to iestatīt, ir _Setup > Security > Secure Boot_ Omarchy izvēlnē (`Super + Space`), kas jūs izved cauri visam tālāk minētajam un pēc katras pārstartēšanas atveras no jauna. Ja šīs izvēlnes vienuma tur nav, Secure Boot šajā instalācijā nav pieejams. Tālāk minētie soļi ir tas pats, izdarīts manuāli.

Vairāki soļi notiek jūsu UEFI iestatījumos, programmaparatūras iestatīšanas ekrānā, ko agrāk sauca par BIOS. `systemctl reboot --firmware-setup` pārstartē tieši tajā.

### Pirms sākat

Ziniet, no kā atsakāties:

- Kamēr Secure Boot ir ieslēgts, hibernācija nedarbojas.
- Dažus vecākus momentuzņēmumus nevar atjaunot.

Pēc tam pārbaudiet katru no šiem:

- **Windows ar BitLocker?** [Apturiet BitLocker](#windows-and-bitlocker) pirms jebko maināt savos UEFI iestatījumos.
- **Vai ir atjaunināts?** Palaidiet `omarchy update` un pārstartējiet, ja tas liek.
- **TPM 2.0 un IOMMU ieslēgti?** Savos UEFI iestatījumos ieslēdziet **TPM 2.0**, drošības mikroshēmu jūsu datorā (bieži sauktu Intel PTT vai AMD fTPM), un **IOMMU**, kas norobežo, ko ierīces var sasniegt atmiņā (Intel VT-d vai AMD-Vi).
- **Vai varat notīrīt Secure Boot atslēgas?** Jūsu UEFI iestatījumiem tas jāļauj. Daži klēpjdatori, piemēram, daudzi Razer Blades, to neļauj un pagaidām nevar izmantot Secure Boot.
- **Kurš sāknēšanas ielādētājs?** Palaidiet `omarchy boot backend`. Ja tas saka `limine`, jums jāizmanto izvēlne, nevis tālāk minētie soļi, jo tas vispirms pārvieto jūsu datoru uz systemd-boot, sāknēšanas ielādētāju, kas nepieciešams Secure Boot. Tas prasa divas pārstartēšanas un to nevar atsaukt. Pārvietošana izdzēš jūsu vecākos momentuzņēmumus, un Windows var pazust no sāknēšanas izvēlnes, tāpēc pirms sākat pārliecinieties, ka jūsu datora paša sāknēšanas izvēlne var startēt Windows.

### Secure Boot ieslēgšana

1. Pārbaudiet, vai jūsu dators ir gatavs.

   ```bash
   sudo omarchy boot secure --check
   ```

   Ja tas neko neizdrukā, esat gatavs. Ja tas ziņo par problēmu, novērsiet to (skatiet [Problēmu novēršana](#troubleshooting)) un palaidiet pārbaudi vēlreiz.

2. Ja jau esat iestatījuši Omarchy Secure Boot un paturējuši tā atslēgas vai pārvaldāt savas atslēgas ar `sbctl`, pārejiet pie 3. soļa. Ja paļaujaties uz citām pielāgotām Secure Boot atslēgām, apstājieties šeit un sazinieties ar to, kurš pārvalda šīs atslēgas. To notīrīšana var neļaut citai operētājsistēmai sāknēties. Pretējā gadījumā pārstartējiet savos UEFI iestatījumos ar `systemctl reboot --firmware-setup`, notīriet visas Secure Boot atslēgas, kā parādīts tabulā tālāk, pēc tam saglabājiet un izejiet.

3. Atpakaļ Omarchy ieslēdziet Secure Boot un pārstartējiet:

   ```bash
   sudo omarchy boot secure enable
   ```

4. Lielākā daļa datoru pēc tam paši ieslēdz Secure Boot. Ja jūsu dators to nedara, ieslēdziet to savos UEFI iestatījumos. ASUS platēs arī iestatiet **OS Type** uz **Windows UEFI Mode**.

5. Pārbaudiet, vai tas darbojas. Katrai rindai vajadzētu teikt `PASS`:

   ```bash
   sudo omarchy boot secure status
   ```

6. Ja apturējāt BitLocker, sāknējieties Windows un [ieslēdziet to atpakaļ](#windows-and-bitlocker).

### Secure Boot atslēgu notīrīšana

Izvēlieties opciju, kas notīra **visas** atslēgas. Neizvēlieties **Restore Factory Keys**, **Reset All Keys** vai **Reset BIOS Defaults**. Izvēlņu nosaukumi dažādos modeļos atšķiras, tāpēc pārbaudiet sava datora rokasgrāmatu, ja nevarat to atrast.

| Brand | Where to find it |
|---|---|
| **Dell / Alienware** | _Boot Configuration > Secure Boot > Expert Key Management_: iespējojiet **Custom Mode**, pēc tam **Delete All Keys**. Atstājiet Custom Mode ieslēgtu. Ja pēc tam galddatorā ar grafikas karti ekrāns startēšanas laikā paliek melns, pievienojiet monitoru mātesplatei tā vietā. |
| **Lenovo / ThinkPad** | _Security > Secure Boot_: **Clear All Secure Boot Keys**. Dažos modeļos **Reset to Setup Mode** nenotīra tās visas. |
| **ASUS** | _Boot > Secure Boot_: iestatiet **Secure Boot Mode** uz **Custom**, pēc tam _Key Management > Clear Secure Boot Keys_. |
| **MSI** | _Settings > Security > Secure Boot_: iestatiet **Secure Boot Mode** uz **Custom**, izslēdziet **Provision Factory Default Keys**, pēc tam _Key Management > Delete All Secure Boot Variables_. |
| **Gigabyte / AORUS** | _Boot > Secure Boot_: iestatiet **Secure Boot Mode** uz **Custom**, pēc tam _Key Management > Reset to Setup Mode_. Atbildiet nē, ja tas piedāvā **Reset without saving**. |
| **ASRock** | _Security > Secure Boot_: iestatiet **Secure Boot Mode** uz **Custom**, pēc tam _Key Management > Clear Secure Boot Keys_. |
| **HP / OMEN** | _Security > Secure Boot Configuration_: **Clear All Secure Boot Keys**, pēc tam apstipriniet, kad pārstartējat. |
| **Framework** | _Security > Secure Boot > Erase all Secure Boot Settings_. Atstājiet **Enforce Secure Boot** ieslēgtu. |

### Windows un BitLocker

BitLocker ir Windows diska šifrēšana, un tā var pieprasīt savu atkopšanas atslēgu, kad mainās sāknēšanas iestatījums. Tāpēc, ja izmantojat arī Windows ar BitLocker, apturiet to, kamēr iestatāt Secure Boot. (Apturēšana šeit ir pietiekama. Omarchy instalēšana blakus Windows ir citādi: tam BitLocker jābūt [pilnībā izslēgtam](04-dual-boot-install.md#bitlocker).)

Vispirms saglabājiet savu 48 ciparu atkopšanas atslēgu kaut kur citur, nevis šajā datorā. Pēc tam, pirms maināt jebkurus UEFI iestatījumus, atveriet termināli kā administrators Windows un palaidiet:

```powershell
manage-bde -protectors -disable C: -RebootCount 0
```

Kad esat gatavs atkal ieslēgt BitLocker, startējiet Windows no sava datora paša sāknēšanas izvēlnes un palaidiet šo administratora terminālī.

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

4. Ja apturējāt BitLocker, sāknējieties Windows un [ieslēdziet to atpakaļ](#windows-and-bitlocker).

### Problēmu novēršana

| Problēma | Labojums |
|---|---|
| Pārbaudes piemin DKMS moduļus | DKMS moduļi ir draiveri, ko jūsu dators pats uzbūvēja, un Secure Boot tos nevar ielādēt. Noņemiet tās nosaukto `-dkms` pakotni un tās atlikušo mapi `/var/lib/dkms` vai aizstājiet to ar Omarchy parakstīto versiju, piemēram, `linux-omarchy-nvidia-open` priekš `nvidia-open-dkms`. Xbox kontrolleriem palaidiet `omarchy install gaming xbox-controllers`. Parakstītiem draiveriem nepieciešams, lai `linux-omarchy` būtu jūsu vienīgais kodols un netiktu atturēts no atjauninājumiem. |
| Trūkst TPM 2.0 | Ieslēdziet **TPM 2.0** (Intel PTT vai AMD fTPM) savos UEFI iestatījumos. Ja ir PCR bankas iestatījums, izvēlieties **SHA-256**. |
| IOMMU nav pieejams | Ieslēdziet **Intel VT-d** vai **AMD-Vi** savos UEFI iestatījumos. |
| `iommu.passthrough=0 missing or overridden` | Palaidiet `sudo omarchy boot rebuild` un pārstartējiet. |
| `immutable` atslēgas kļūda reģistrēšanas laikā | Jūsu programmaparatūra, iespējams, notīrīja tikai vienu atslēgu. Ja iestatāt ar jaunām atslēgām, izmantojiet opciju, kas notīra **visas** Secure Boot atslēgas. |
| `SecureBoot=0` pēc pārstartēšanas | Ieslēdziet **Secure Boot** savos UEFI iestatījumos. ASUS platēs arī iestatiet **OS Type** uz **Windows UEFI Mode**. |
| `extra signature` kļūda | Cits rīks, piemēram, `sbctl sign`, atkārtoti parakstīja Omarchy sāknēšanas failus. Palaidiet `sudo omarchy boot secure status` un izmantojiet `sudo sbctl remove-file <path>` katram ceļam, kas norādīts `sbctl tracking` rindā. Ja kļūda nosauc kodolu, pārinstalējiet to ar `sudo pacman -S linux-omarchy`. Ja tā nosauc ielādētāju, palaidiet `sudo pacman -S systemd-boot-omarchy-signed`. Pēc tam palaidiet `sudo omarchy boot rebuild`. Neizmantojiet `sbctl sign` Omarchy failiem. |
| Rūpnīcas atiestatīšana vai momentuzņēmuma atjaunošana atsakās darboties | Vispirms [izslēdziet Secure Boot](#turn-off-secure-boot). |
