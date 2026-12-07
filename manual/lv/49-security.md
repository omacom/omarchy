# Drošība

Omarchy drošību uztver ārkārtīgi nopietni. Šai ir jābūt operētājsistēmai, ar kuru varat darīt _Īstu Darbu_ _Īstajā Pasaulē_, kur klēpjdatora pazaudēšana nevar pārvērsties drošības ārkārtas situācijā. Uzreiz pēc instalēšanas, un jums nekas nav jāiestata:

- **Pašreizējais Omarchy ISO šifrē jūsu sistēmu un failus.** Tas izmanto LUKS, standarta Linux diska šifrēšanu. Jūsu diska parole aizsargā jūsu failus, ja dators tiek pazaudēts vai nozagts. Vecākas instalācijas, iespējams, tika izveidotas bez šifrēšanas.
- **Ugunsmūris ir ieslēgts.** Visa ienākošā datplūsma ir bloķēta, izņemot to mazumiņu, kas vajadzīgs mājas tīklam. Skatiet [ugunsmūri](#the-firewall).
- **Drošības labojumi pienāk ātri.** Arch, distributīvs, uz kura būvēts Omarchy, ir ritošais distributīvs, tāpēc jebkuras ievainojamības labojums ir pieejams, tiklīdz tas ir sapakots. Palaidiet `omarchy update`, un tas jums ir.
- **Jūsu programmatūra nāk no īsa avotu saraksta.** Skatiet [no kurienes nāk jūsu programmatūra](#where-your-software-comes-from).

Pārējā šīs nodaļas daļa ir par to, ko varat mainīt: jūsu paroles, kad iekārta tās prasa, kā nodot iekārtu tālāk un Secure Boot. Par pirksta nospieduma un FIDO2 pieteikšanos skatiet [aparatūras autentifikācija](38-hardware-authentication.md).

## Savu paroļu maiņa

Šifrētai instalācijai ir divas paroles: viena atbloķē disku sāknēšanas laikā, otra ir paredzēta pieteikšanās un `sudo` vajadzībām. Iestatīšana tās padara vienādas, un _Atjaunināšana > Parole_ Omarchy izvēlnē (`Super + Space`) maina abas kopā, tāpēc tās paliek vienādas. Tā prasa pašreizējo diska paroli, pēc tam jauno, nomaina diska paroli un pēc tam iestata jūsu pieteikšanās paroli tādu pašu.

- Iekārtā bez diska šifrēšanas tā maina tikai jūsu pieteikšanās paroli.
- Ja maiņa tiek pārtraukta, palaidiet _Atjaunināšana > Parole_ vēlreiz. Tā prasīs paroli, kas tagad atbloķē disku, pabeigs maiņu un iestatīs jūsu pieteikšanās paroli tādu pašu.
- Lai nomainītu cita šifrēta diska paroli, terminālī palaidiet `omarchy drive password`.

## Sudo bez paroles

Dažreiz vēlaties, lai `sudo` pārstātu prasīt paroli, visbiežāk tad, kad AI aģents jūsu vietā veic garu sistēmas darbu posmu. _Iestatīšana > Drošība > Sudo bez paroles_ jautā, cik ilgi atļaut piekļuvi: **15 minūtes**, **1 stunda**, **1 diena** vai **Pastāvīgi**. Kamēr piekļuve ir aktīva, augšējā joslā blakus citiem indikatoriem parādās sarkana brīdinājuma ikona. Noklikšķiniet uz tās vai palaidiet komandu vēlreiz, lai piekļuvi izslēgtu. Varat arī norādīt savu minūšu skaitu (no 1 līdz 1440) ar `omarchy security passwordless sudo 30` vai izmantot `omarchy security passwordless sudo permanent`.

Laikā ierobežota piekļuve beidzas automātiski, tostarp tūlīt pēc atsākšanas no miega režīma, kas šķērsoja termiņu. Datora restartēšana to beidz priekšlaicīgi. Pastāvīga piekļuve saglabājas pēc restartēšanas un paliek ieslēgta, līdz to atspējojat.

Omarchy atjauninājums var priekšlaicīgi beigt laikā ierobežotu piekļuvi. Un, ja komanda ziņo par autorizācijas vai tīrīšanas kļūdu, novērsiet to, pirms mēģināt vēlreiz: kļūda nenozīmē, ka piekļuve bez paroles ir izslēgta.

Esiet skaidrā prātā par šo: kamēr tā ir ieslēgta, jebkas, kas darbojas ar jūsu lietotāju, var bez prasīšanas darīt jebko kā root. Tāds ir viss tās mērķis, un tāds ir arī viss tās risks.

## Pieteikšanās bez paroles

Dažām iekārtām jāsākas, kad klāt nav neviena, kas ievadītu diska paroli: attālinātai iekārtai, mājas serverim vai iekārtai, ko esat nodevuši aģentam. _Iestatīšana > Drošība > Pieteikšanās bez paroles_ ievieto atslēgu, kas atbloķē disku, sāknēšanas attēlā, tāpēc iekārta sāknējas tieši uz jūsu darbvirsmu **Nākamajai sāknēšanai**, **Nākamajām 3 sāknēšanām** vai **Vienmēr**. Arī pamodināšana no miega pārstāj prasīt jūsu paroli. Palaidiet to vēlreiz, lai to izslēgtu, kas izņem atslēgu no diska.

Kamēr tā ir ieslēgta, šifrēšana vairs neaizsargā iekārtu pret kādu, kas to paņem: atslēga ceļo tai līdzi. Ieslēdziet to tikai uz tik ilgu laiku, cik jums tas vajadzīgs. (Par šādu iekārtu instalēšanu bez klātbūtnes skatiet [instalācijas bez uzraudzības](06-unattended-installs.md).)

## SSH aģents

Ja jūsu SSH atslēgai ir ieejas frāze, tā jums tiek prasīta katru reizi, kad izmantojat `ssh` vai `git push`. SSH aģents tur atbloķēto atslēgu jūsu vietā, tāpēc ieejas frāzi ievadāt vienu reizi. Omarchy pēc noklusējuma tādu nedarbina, bet to var ieslēgt ar vienu soli:

1. Omarchy izvēlnē izvēlieties _Iestatīšana > Drošība > SSH aģents_.
2. Atsakieties un piesakieties vēlreiz, lai katra lietotne par to zinātu.

Pirmo reizi, kad izmantojat atslēgu ar ieejas frāzi, dialoglodziņš to prasa, ar iespēju to atcerēties jūsu atslēgu riņķī, lai jums vairs netiktu prasīts.

Lai to izslēgtu, izvēlieties _Noņemt > Pakalpojumi > SSH aģents_ un atsakieties un piesakieties vēlreiz.

Ja savām SSH atslēgām izmantojat 1Password, jums tas nav vajadzīgs. 1Password ir savs aģents.

## Ugunsmūris

Ugunsmūris pēc noklusējuma ir ieslēgts un bloķē visu ienākošo datplūsmu, ar dažiem izņēmumiem:

| Atļauts ienākošais | Kāpēc |
| --- | --- |
| Ports 53317 | [LocalSend](https://localsend.org/) failu kopīgošana |
| Multicast DNS (ports 5353) | Ļauj printeriem un citām ierīcēm jūsu tīklā atrast vienai otru. Tas tur arī paziņo jūsu datora nosaukumu. |
| Ping, DHCP un UPnP atklāšana | UFW standarta atļaujas, tostarp adreses iegūšana no jūsu maršrutētāja |
| DNS vaicājumi no Docker konteineriem | Pieņemti tikai Docker tilta adresē (172.17.0.1), datora paša atrisinātājā, no privāto adrešu diapazoniem, ko Docker piešķir saviem konteineriem |

Vēl divas lietas ir noslēgtas, par kurām, iespējams, gaidītu, ka tās būs atvērtas:

- **SSH ir izslēgts**, līdz to ieslēdzat ar _Iestatīšana > Drošība > SSHD_, kas autorizē jūsu SSH atslēgu, izslēdz pieteikšanos ar paroli un tikai tad atver 22. portu (ar ātruma ierobežojumu pret brutāla spēka uzbrukumiem).
- **Docker nevar nejauši atvērt portus pasaulei.** Omarchy izmanto [ufw-docker](https://github.com/chaifeng/ufw-docker) iestatījumu, lai jūsu konteineri netiktu atklāti.

## No kurienes nāk jūsu programmatūra

Pēc noklusējuma Omarchy paļaujas tikai uz pakotnēm no paša Arch core/extra/multilib repozitorijiem (ARM iekārtās — Arch Linux ARM) un sava Omarchy Package Repository. Varat instalēt programmatūru no AUR, bet bāzes instalācija to nedara. Tikai dažas izvēles instalācijas, piemēram, trešo pušu pārlūki, ņem no AUR.

Omarchy izplatīšanas infrastruktūra (ISO, Omarchy pakotnes, Arch spogulis) ir mitināta Cloudflare CDN, aiz tā DDoS aizsardzības, kas to uztur pieejamu. Viss ir parakstīts, skatiet [parakstīšanas atslēgas](#signing-keys).

## Jau lietota datora nodošana tālāk

Ja nododat savu iekārtu kādam citam, jums tā nav jāpārinstalē. Omarchy izvēlnē palaidiet _Noņemt > Rūpnīcas atiestatīšana_, ierakstiet `reset`, lai apstiprinātu, ievadiet sava diska šifrēšanas paroli, ja tiek prasīts, un restartējiet.

Tas izdzēš katru lietotāja kontu un visu, kas ir `/home`, izmet visas pakotnes un sistēmas izmaiņas, ko esat veikuši kopš instalēšanas, un notīra iekārtas identitāti: tīkla savienojumus, resursdatora atslēgas un visu. Tas, kas ieslēdzas, ir iestatīšanas vednis no pirmās sāknēšanas, gatavs, lai tā jaunais īpašnieks ievadītu savu vārdu un paroli, kas arī atbloķē disku, ja tas ir šifrēts.

Vispirms jāzina trīs lietas:

- Tas darbojas, atjaunojot bāzes [momentuzņēmumu](48-system-snapshots.md), ko uzņem instalētājs, tāpēc tas ir pieejams tikai iekārtās, kas instalētas no Omarchy ISO.
- Rūpnīcas atiestatīšana nav droša dzēšana. Nešifrētā diskā tā izdzēš jūsu failus, bet šifrētā diskā tā nomaina paroli, nepāršifrējot to, kas tur bija. Ja dati bija sensitīvi, pirms pārinstalēšanas un iekārtas nodošanas izmantojiet diska ražotāja drošās dzēšanas procedūru.
- Ja ieslēdzāt Secure Boot, pirms atiestatīšanas [izslēdziet to](#turn-off-secure-boot). Iekārta, kas Secure Boot vajadzībām tika pārvietota uz systemd-boot, atgriežas pie sava sākotnējā sāknēšanas ielādētāja, tāpēc tās nākamais īpašnieks Secure Boot iestata no sākuma.

## Parakstīšanas atslēgas

Katrs Omarchy ISO un pakotne ir parakstīta, tāpēc varat pārbaudīt, ka tas, ko lejupielādējāt, ir tas, ko Omarchy publicēja. Publiskā atslēga visiem ISO parakstiem un Omarchy repozitorija pakotnēm ir `40DFB630FF42BCFFB047046CF0134EE680CAC571` ([pārbaudīt vietnē openpgp.org](https://keys.openpgp.org/search?q=pkgs%40omarchy.org)). Pakotnē `omarchy/omarchy-keyring` tā arī ir iekļauta, un tieši tā jebkura nākotnes atslēgas maiņa sasniedz jūsu iekārtu.

Jebkura ISO laidiena parakstu varat atrast, pievienojot tā URL `.sig`, piemēram, `https://iso.omarchy.org/omarchy-x.x.x-x86.iso.sig`, `https://iso.omarchy.org/omarchy-x.x.x-aarch64.iso.sig` vai `https://iso.omarchy.org/omarchy-x.x.x-snapdragon.iso.sig`. Ķīnas izdevuma ISO tā vietā sākas ar `omarchy-cn`, piemēram, `https://iso.omarchy.cn/omarchy-cn-x.x.x-x86.iso.sig`.

## Secure Boot

Secure Boot liek jūsu datoram pirms sāknēšanas pārbaudīt, ka sāknēšanas ielādētājs (mazā programma, kas startē Omarchy) un kodols ir parakstīti, tāpēc sāknēšanas laikā nevar ielādēties nekas viltots. Ikdienas lietošanai jums tas nav vajadzīgs, bet dažām spēlēm gan, piemēram, [Fortnite](23-gaming.md#fortnite).

Tas darbojas vairumā Intel un AMD datoru un UEFI ARM64 iekārtās ar TPM 2.0, ARM SMMU un parakstītu ARM64 kodolu (`linux-omarchy-efi-signed`, piemēram, atbalstītajos Snapdragon klēpjdatoros). Tas nav pieejams Mac datoros, Raspberry Pi, Steam Deck, HP ZBook Ultra G3a 16 vai ARM iekārtās bez TPM 2.0 vai UEFI Secure Boot atslēgu pārvaldības. ZBook nepieciešams miega režīma apiešanas risinājums, kas konfliktē ar Secure Boot.

Vienkāršākais veids, kā to iestatīt, ir _Iestatīšana > Drošība > Secure Boot_ Omarchy izvēlnē (`Super + Space`), kas izved jūs cauri visam tālāk minētajam un pēc katras restartēšanas atveras vēlreiz. Ja šī izvēlnes vienuma tur nav, Secure Boot šajā instalācijā nav pieejams. Tālāk minētie soļi ir tas pats, kas darīts ar rokām.

Vairāki soļi notiek jūsu UEFI iestatījumos, programmaparatūras iestatīšanas ekrānā, ko agrāk sauca par BIOS. `systemctl reboot --firmware-setup` restartē tieši tajā.

### Pirms sākat

Ziniet, no kā atsakāties:

- Hibernācija nedarbojas, kamēr Secure Boot ir ieslēgts.
- Dažus vecākus momentuzņēmumus nevar atjaunot.

Pēc tam pārbaudiet katru no šiem:

- **Windows ar BitLocker?** Pirms jebkādu izmaiņu veikšanas UEFI iestatījumos [apturiet BitLocker](#windows-and-bitlocker).
- **Vai viss ir aktuāls?** Palaidiet `omarchy update` un restartējiet, ja tas tiek prasīts.
- **Vai TPM 2.0 un IOMMU ir ieslēgti?** Savos UEFI iestatījumos ieslēdziet **TPM 2.0**, drošības mikroshēmu jūsu datorā (bieži sauktu Intel PTT vai AMD fTPM), un **IOMMU**, kas norobežo to, kam ierīces var piekļūt atmiņā (Intel VT-d vai AMD-Vi).
- **Vai varat notīrīt Secure Boot atslēgas?** Jūsu UEFI iestatījumiem tas ir jāļauj. Daži klēpjdatori, piemēram, daudzi Razer Blades, to neļauj un pagaidām nevar izmantot Secure Boot.
- **Kurš sāknēšanas ielādētājs?** Palaidiet `omarchy boot backend`. Ja tas saka `limine`, jums jāizmanto izvēlne, nevis tālāk minētie soļi, jo tā vispirms pārvieto jūsu datoru uz systemd-boot, sāknēšanas ielādētāju, kas vajadzīgs Secure Boot. Tam vajadzīgas divas restartēšanas, un to nevar atsaukt. Pārvietošana izdzēš jūsu vecākos momentuzņēmumus, un Windows var pazust no sāknēšanas izvēlnes, tāpēc pirms sākšanas pārliecinieties, ka jūsu datora paša sāknēšanas izvēlne var startēt Windows.

### Secure Boot ieslēgšana

1. Pārbaudiet, vai jūsu dators ir gatavs.

   ```bash
   sudo omarchy boot secure --check
   ```

   Ja tas neko neizdrukā, esat gatavs. Ja tas ziņo par problēmu, novērsiet to (skatiet [problēmu novēršana](#troubleshooting)) un palaidiet pārbaudi vēlreiz.

2. Ja jau esat iestatījuši Omarchy Secure Boot un saglabājuši tā atslēgas vai ja pārvaldāt savas atslēgas ar `sbctl`, pārejiet pie 3. soļa. Ja paļaujaties uz citām pielāgotām Secure Boot atslēgām, apstājieties šeit un sazinieties ar to, kas pārvalda šīs atslēgas. To notīrīšana var apturēt citas operētājsistēmas sāknēšanos. Pretējā gadījumā restartējiet UEFI iestatījumos ar `systemctl reboot --firmware-setup`, notīriet visas Secure Boot atslēgas, kā parādīts tabulā tālāk, pēc tam saglabājiet un izejiet.

3. Atpakaļ Omarchy sistēmā reģistrējiet Secure Boot atslēgas:

   ```bash
   sudo omarchy boot secure enable
   ```

   Snapdragon X2 HP OmniBook Ultra 14 datorā restartējiet tieši UEFI iestatījumos ar `systemctl reboot --firmware-setup` un pirms Omarchy sāknēšanas iestatiet **Secure Boot** uz **Enabled**. Pirmajā sāknēšanā tūlīt pēc **Clear All Secure Boot Keys** HP programmaparatūra var vienu reizi izdzēst tikko reģistrētās atslēgas (pat ieejot UEFI tieši); ja UEFI joprojām rāda **Platform Key: Not Enrolled**, izejiet nesaglabājot, reģistrējiet vēlreiz un pēc tam UEFI ieslēdziet **Secure Boot**. Citos modeļos restartējiet kā parasti.

4. Vairums datoru pēc tam paši ieslēdz Secure Boot. Ja jūsu dators to nedara, ieslēdziet to savos UEFI iestatījumos. ASUS platēs arī iestatiet **OS Type** uz **Windows UEFI Mode**.

5. Pārbaudiet, ka tas darbojas. Katrai rindai jāsaka `PASS`:

   ```bash
   sudo omarchy boot secure status
   ```

6. Ja apturējāt BitLocker, sāknējiet Windows un [ieslēdziet to atpakaļ](#windows-and-bitlocker).

### Secure Boot atslēgu notīrīšana

Izvēlieties iespēju, kas notīra **visas** atslēgas. Neizvēlieties **Restore Factory Keys**, **Reset All Keys** vai **Reset BIOS Defaults**. Izvēlņu nosaukumi dažādos modeļos atšķiras, tāpēc, ja nevarat to atrast, pārbaudiet sava datora rokasgrāmatu.

| Zīmols | Kur to atrast |
|---|---|
| **Dell / Alienware** | _Boot Configuration > Secure Boot > Expert Key Management_: iespējojiet **Custom Mode**, pēc tam **Delete All Keys**. Atstājiet Custom Mode ieslēgtu. Ja pēc tam startēšanas laikā galddatorā ar videokarti ekrāns paliek melns, pievienojiet monitoru mātesplatei. |
| **Lenovo / ThinkPad** | _Security > Secure Boot_: **Clear All Secure Boot Keys**. Dažos modeļos **Reset to Setup Mode** tās visas nenotīra. |
| **ASUS** | _Boot > Secure Boot_: iestatiet **Secure Boot Mode** uz **Custom**, pēc tam _Key Management > Clear Secure Boot Keys_. |
| **MSI** | _Settings > Security > Secure Boot_: iestatiet **Secure Boot Mode** uz **Custom**, izslēdziet **Provision Factory Default Keys**, pēc tam _Key Management > Delete All Secure Boot Variables_. |
| **Gigabyte / AORUS** | _Boot > Secure Boot_: iestatiet **Secure Boot Mode** uz **Custom**, pēc tam _Key Management > Reset to Setup Mode_. Atbildiet nē, ja tas piedāvā **Reset without saving**. |
| **ASRock** | _Security > Secure Boot_: iestatiet **Secure Boot Mode** uz **Custom**, pēc tam _Key Management > Clear Secure Boot Keys_. |
| **HP / OMEN** | _Security > Secure Boot Configuration_ (vai _Boot Options_ OmniBook datoros): **Clear All Secure Boot Keys**, pēc tam apstipriniet, kad restartējat. |
| **Framework** | _Security > Secure Boot > Erase all Secure Boot Settings_. Atstājiet **Enforce Secure Boot** ieslēgtu. |

### Windows un BitLocker

BitLocker ir Windows diska šifrēšana, un tā var pieprasīt savu atkopšanas atslēgu, kad mainās sāknēšanas iestatījums. Tāpēc, ja izmantojat arī Windows ar BitLocker, kamēr iestatāt Secure Boot, apturiet to. (Apturēšana šeit ir pietiekama. Omarchy instalēšana blakus Windows ir citādi: tam BitLocker ir [pilnībā jāizslēdz](04-dual-boot-install.md#bitlocker).)

Vispirms saglabājiet savu 48 ciparu atkopšanas atslēgu kaut kur citur, nevis šajā datorā. Pēc tam, pirms maināt jebkādus UEFI iestatījumus, Windows atveriet termināli kā administrators un palaidiet:

```powershell
manage-bde -protectors -disable C: -RebootCount 0
```

Kad esat gatavs ieslēgt BitLocker atpakaļ, startējiet Windows no sava datora paša sāknēšanas izvēlnes un palaidiet šo administratora terminālī.

```powershell
manage-bde -protectors -enable C:
```

### Secure Boot izslēgšana

1. Ja izmantojat Windows ar BitLocker, vispirms [apturiet to](#windows-and-bitlocker).
2. Restartējiet UEFI iestatījumos ar `systemctl reboot --firmware-setup` un iestatiet **Secure Boot** uz **Disabled**.
3. Atpakaļ Omarchy sistēmā palaidiet:

   ```bash
   sudo omarchy boot secure disable
   ```

4. Ja apturējāt BitLocker, sāknējiet Windows un [ieslēdziet to atpakaļ](#windows-and-bitlocker).

### Problēmu novēršana

| Problēma | Risinājums |
|---|---|
| Pārbaude piemin DKMS moduļus | DKMS moduļi ir draiveri, ko jūsu dators pats izveidoja, un Secure Boot tos nevar ielādēt. Noņemiet tās nosaukto `-dkms` pakotni un tās atlikušo mapi `/var/lib/dkms` vai aizstājiet to ar Omarchy parakstīto versiju, piemēram, `linux-omarchy-nvidia-open` pakotnei `nvidia-open-dkms`. Xbox kontrolieriem palaidiet `omarchy install gaming xbox-controllers`. Parakstītiem draiveriem `linux-omarchy` ir jābūt jūsu vienīgajam kodolam un tas nedrīkst būt aizturēts no atjauninājumiem. |
| Trūkst TPM 2.0 | Savos UEFI iestatījumos ieslēdziet **TPM 2.0** (Intel PTT vai AMD fTPM). Ja ir PCR bankas iestatījums, izvēlieties **SHA-256**. |
| IOMMU nav pieejams | Savos UEFI iestatījumos ieslēdziet **Intel VT-d** vai **AMD-Vi**. |
| `iommu.passthrough=0 missing or overridden` | Palaidiet `sudo omarchy boot rebuild` un restartējiet. |
| `immutable` atslēgas kļūda reģistrēšanas laikā | Jūsu programmaparatūra, iespējams, notīrīja tikai vienu atslēgu. Ja iestatāt ar jaunām atslēgām, izmantojiet iespēju, kas notīra **visas** Secure Boot atslēgas. |
| `SecureBoot=0` pēc restartēšanas | Savos UEFI iestatījumos ieslēdziet **Secure Boot**. ASUS platēs arī iestatiet **OS Type** uz **Windows UEFI Mode**. |
| `extra signature` kļūda | Cits rīks, piemēram, `sbctl sign`, ir atkārtoti parakstījis Omarchy sāknēšanas failus. Palaidiet `sudo omarchy boot secure status` un katram ceļam, kas norādīts `sbctl tracking` rindā, izmantojiet `sudo sbctl remove-file <path>`. Ja kļūda nosauc kodolu, pārinstalējiet to ar `sudo pacman -S linux-omarchy`. Ja tā nosauc ielādētāju, palaidiet `sudo pacman -S systemd-boot-omarchy-signed`. Pēc tam palaidiet `sudo omarchy boot rebuild`. Neizmantojiet `sbctl sign` Omarchy failiem. |
| Rūpnīcas atiestatīšana vai momentuzņēmuma atjaunošana atsakās darboties | Vispirms [izslēdziet Secure Boot](#turn-off-secure-boot). |
