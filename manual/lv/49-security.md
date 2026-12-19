# Drošība

Omarchy drošību uztver ārkārtīgi nopietni. Šī ir domāta kā operētājsistēma, ko varat izmantot, lai veiktu _Reālu Darbu_ _Reālajā Pasaulē_, kur klēpjdatora pazaudēšana nevar novest pie drošības ārkārtas situācijas. Uzreiz pēc instalēšanas, jums neko neiestatot:

- **Pašreizējais Omarchy ISO šifrē jūsu sistēmu un failus.** Tas izmanto LUKS, standarta Linux diska šifrēšanu. Jūsu diska parole aizsargā jūsu failus, ja dators tiek pazaudēts vai nozagts. Vecākas instalācijas, iespējams, tika iestatītas bez šifrēšanas.
- **Ugunsmūris ir ieslēgts.** Visa ienākošā datplūsma ir bloķēta, izņemot to mazumiņu, kas nepieciešams mājas tīklam. Skatiet [ugunsmūri](#the-firewall).
- **Drošības labojumi pienāk ātri.** Arch, izplatīšana, uz kuras balstīta Omarchy, ir ritīgi izlaižama izplatīšana, tāpēc jebkuras ievainojamības labojums ir pieejams, tiklīdz tas ir iepakots. Palaidiet `omarchy update`, un tas jums ir.
- **Jūsu programmatūra nāk no īsa avotu saraksta.** Skatiet [no kurienes nāk jūsu programmatūra](#where-your-software-comes-from).

Pārējā šīs nodaļas daļa ir par to, ko varat mainīt: savas paroles, kad iekārta tās prasa, kā nodot iekārtu tālāk un Secure Boot. Par pirksta nospieduma un FIDO2 pieteikšanos skatiet [aparatūras autentifikāciju](38-hardware-authentication.md).

## Savu paroļu maiņa

Šifrētai instalācijai ir divas paroles: viena atbloķē disku palaišanas laikā, otra ir paredzēta pieteikšanai un `sudo`. Iestatīšana padara tās vienādas, un _Atjaunināšana > Parole_ Omarchy izvēlnē (`Super + Space`) maina abas kopā, tāpēc tās paliek vienādas. Tā prasa pašreizējo diska paroli, pēc tam jauno, nomaina diska paroli un pēc tam iestata jūsu pieteikšanās paroli tā, lai tā sakristu.

- Iekārtā bez diska šifrēšanas tā maina tikai jūsu pieteikšanās paroli.
- Ja izmaiņa tiek pārtraukta, palaidiet _Atjaunināšana > Parole_ vēlreiz. Tā prasa paroli, kas tagad atbloķē disku, pabeidz izmaiņu un iestata jūsu pieteikšanās paroli uz to.
- Lai mainītu cita šifrēta diska paroli, terminālī palaidiet `omarchy drive password`.

## Sudo bez paroles

Dažreiz vēlaties, lai `sudo` pārstātu prasīt paroli, visbiežāk tad, kad AI aģents jūsu vietā veic ilgu sistēmas darba posmu. _Iestatīšana > Drošība > Sudo bez paroles_ jautā, cik ilgi atļaut piekļuvi: **15 minutes**, **1 Hour**, **1 Day** vai **Permanently**. Kamēr piekļuve ir aktīva, augšējā joslā blakus citiem indikatoriem parādās sarkana brīdinājuma ikona. Noklikšķiniet uz tās vai palaidiet komandu vēlreiz, lai izslēgtu piekļuvi. Varat arī norādīt savu minūšu skaitu (no 1 līdz 1440) ar `omarchy security passwordless sudo 30` vai izmantot `omarchy security passwordless sudo permanent`.

Piekļuvei ar laika ierobežojumu termiņš beidzas automātiski, tostarp tūlīt pēc atsākšanas no apturēšanas, kas šķērsoja termiņu. Datora restartēšana to beidz agrāk. Pastāvīga piekļuve saglabājas pēc pārstartēšanas un paliek iespējota, līdz to atspējojat.

Omarchy atjauninājums var beigt piekļuvi ar laika ierobežojumu agrāk. Un, ja komanda ziņo par autorizācijas vai tīrīšanas kļūdu, novērsiet to pirms mēģināt vēlreiz: kļūda nenozīmē, ka piekļuve bez paroles ir izslēgta.

Esiet skaidri apzināti par šo: kamēr tā ir ieslēgta, jebkas, kas darbojas kā jūsu lietotājs, var darīt jebko kā root, netiekot prasīts. Tā ir visa būtība, un tas ir arī viss risks.

## Pieteikšanās bez paroles

Dažām iekārtām ir jāsākas bez neviena klātbūtnes, kas ievadītu diska paroli: attālai iekārtai, mājas serverim vai tādai, ko esat nodevis aģentam. _Iestatīšana > Drošība > Pieteikšanās bez paroles_ ievieto atslēgu, kas atbloķē disku, palaišanas attēlā, tāpēc iekārta palaižas tieši uz jūsu darbvirsmu — **Nākamajai palaišanai**, **Nākamajām 3 palaišanām** vai **Vienmēr**. Arī pamodināšana no miega pārstāj prasīt jūsu paroli. Palaidiet to vēlreiz, lai to izslēgtu, kas noņem atslēgu no diska.

Kamēr tā ir ieslēgta, šifrēšana vairs neaizsargā iekārtu pret kādu, kas to paņem: atslēga ceļo tai līdzi. Ieslēdziet to tikai uz tik ilgu laiku, cik jums nepieciešams. (Par šādu iekārtu instalēšanu bez tiešas klātbūtnes skatiet [instalācijas bez uzraudzības](06-unattended-installs.md).)

## SSH atslēgas

Katram datoram ar TPM, drošības mikroshēmu, kas iebūvēta lielākajā daļā klēpjdatoru kopš 2016. gada, var būt sava SSH atslēga, kas saistīta ar šo mikroshēmu. Nekas slepens nekad netiek kopēts starp jūsu datoriem, un klēpjdatora pazaudēšana nozīmē vienas atslēgas noņemšanu. Palaidiet `omarchy security ssh key`, lai redzētu šī datora publisko atslēgu. Pirmajā reizē tā izveido vienu.

Atslēga darbojas bez paroles frāzes vai uzvednes, un tās fails ir nederīgs jebkurā citā iekārtā, tāpēc to nevar nokopēt un izmantot citur. Programma, kas šajā datorā darbojas kā jūs, joprojām var to izmantot, kamēr tā darbojas. TPM atslēgas ir ECDSA, nevis Ed25519, ko pieņem gan GitHub, gan OpenSSH.

Dators bez TPM, piemēram, Apple Silicon Mac, no Omarchy atslēgu nesaņem. Atvediet savu, ar paroles frāzi.

Lai izmantotu atslēgu starp saviem datoriem, pierakstieties ar `gh auth login`, lai SSH izvēlnē parādītu Publicēt un Atsaukt.

1. Katrā datorā izvēlieties _Iestatīšana > Drošība > SSH > Publicēt SSH atslēgu GitHub_ vai palaidiet `omarchy security ssh publish`. Tā izveido atslēgu, ja tādas vēl nav, nokopē to un atver GitHub lapu tās pievienošanai. Nosaukiet to ar datora nosaukumu, lai varētu tos atšķirt. Tas arī ļauj jums veikt `git push` caur SSH.
2. Datorā, kurā vēlaties pieteikties, izvēlieties _Iestatīšana > Drošība > SSH > Atļaut SSH pieteikšanos_ un izvēlieties paņemt savas atslēgas no GitHub.
3. Kad pievienojat vai norakstāt datoru, datoros, kuros piesakāties, izvēlieties _Iestatīšana > Drošība > SSH > Sinhronizēt SSH atslēgas no GitHub_ (vai palaidiet `omarchy security ssh sync`). Tā pievieno kopš tā laika publicētās atslēgas un noņem tās, ko esat izdzēsis no GitHub. Atslēgas, ko pievienojāt manuāli, tiek atstātas mierā. Katrs konts ir piesaistīts savam GitHub konta ID, tāpēc, ja kāds cits kādreiz pārņem jūsu lietotājvārdu, sinhronizācija atsakās, nevis ielaiž viņu atslēgas. Pēc sava konta pārdēvēšanas sinhronizējiet jauno nosaukumu.

Lai norakstītu datoru vai nogrieztu tādu, ko esat pazaudējis, izvēlieties _Iestatīšana > Drošība > SSH > Atsaukt SSH atslēgu GitHub_ (vai palaidiet `omarchy security ssh revoke`). Tā atver GitHub lapu ar jūsu atslēgām un parāda šī datora pirksta nospiedumu, lai varētu izdzēst pareizo, un pēc tam sinhronizējiet kā 3. solī. Ja izdzēšat pēdējo atslēgu savā GitHub kontā, sinhronizācija atsakās, nevis izslēdz jūs ārā, tāpēc noņemiet tās `github:` rindu no `~/.ssh/authorized_keys` manuāli.

Ja katrai atslēgai sinhronizētā kontā jau ir vietējie SSH ierobežojumi, sinhronizācija ieraksta tā GitHub konta ID `# omarchy-ssh-sync` komentārā `~/.ssh/authorized_keys`. Noņemiet šo komentāru, lai pārtrauktu sinhronizēšanu, vienlaikus saglabājot savas ierobežotās atslēgas.

GitHub noņem atslēgas, kas ar to nav izmantotas gadu. Dators, kas piesakās tikai jūsu citos datoros, šādā veidā pazudīs, un nākamā sinhronizācija noņems tā piekļuvi.

## SSH aģents

Datorā ar TPM Omarchy uzreiz pēc instalēšanas palaiž SSH aģentu: TPM aģentu, kas tur šī datora atslēgu. Citas atslēgas, ko pievienojat ar `ssh-add`, nonāk OpenSSH paša aģentā aiz tā, tāpēc viens aģents apkalpo abus, un jūs ievadāt atslēgas paroles frāzi vienu reizi katrā pieteikšanās reizē.

Ja iepriekš iestatījāt vecāku gcr aģentu, Omarchy to atstāja mierā. Izvēlieties _Iestatīšana > Drošība > SSH > Pārslēgt SSH uz TPM_, lai pārietu, pēc tam izrakstieties un pierakstieties atpakaļ. Tā izveido šī datora atslēgu, un, ja `~/.ssh/config` sūta ssh uz gcr, tā norāda šo rindu uz TPM aģentu un saglabā veco failu kā `~/.ssh/config.bak`. Pēc katras pieteikšanās palaidiet `ssh-add path/to/private-key`, lai atbloķētu atslēgu, ko gcr mēdza atbloķēt no jūsu atslēgu gredzena.

Ja izmantojat 1Password SSH, tā `IdentityAgent` rinda `~/.ssh/config` sūta ssh garām šī datora atslēgai, un `omarchy security ssh key` tā saka. Noņemiet šo rindu, lai izmantotu TPM atslēgu, vai saglabājiet abas: `~/.config/systemd/user/ssh-tpm-agent.service.d/10-omarchy.conf` parāda, kā ļaut TPM aģentam sasniegt arī 1Password atslēgas.

## Ugunsmūris

Ugunsmūris pēc noklusējuma ir ieslēgts un bloķē visu ienākošo datplūsmu, ar dažiem izņēmumiem:

| Atļauts ienākošais | Kāpēc |
| --- | --- |
| Ports 53317 | [LocalSend](https://localsend.org/) failu koplietošana |
| Multiraides DNS (ports 5353) | Ļauj printeriem un citām ierīcēm jūsu tīklā atrast vienai otru. Tas arī paziņo tur jūsu datora nosaukumu. |
| Ping, DHCP un UPnP atklāšana | UFW standarta atļaujas, tostarp adreses iegūšana no jūsu maršrutētāja |
| DNS vaicājumi no Docker konteineriem | Pieņemti tikai Docker tilta adresē (172.17.0.1), datora paša atrisinātājā, no privāto adrešu diapazoniem, ko Docker piešķir saviem konteineriem |

Vēl divas lietas ir bloķētas, kuras, iespējams, gaidījāt atvērtas:

- **SSH ir izslēgts**, līdz to ieslēdzat caur _Iestatīšana > Drošība > SSH > Atļaut SSH pieteikšanos_, kas autorizē jūsu SSH atslēgu, izslēdz pieteikšanos ar paroli un tikai pēc tam atver portu 22 (ar ātruma ierobežojumu pret rupja spēka uzbrukumiem). _Apturēt SSH pieteikšanos_ tajā pašā izvēlnē to atkal izslēdz.
- **Docker nevar nejauši atvērt portus pasaulei.** Omarchy izmanto [ufw-docker](https://github.com/chaifeng/ufw-docker) iestatījumu, lai jūsu konteineri netiktu atklāti.

## No kurienes nāk jūsu programmatūra

Pēc noklusējuma Omarchy paļaujas tikai uz pakotnēm no Arch paša core/extra/multilib repozitorijiem (Arch Linux ARM repozitorijiem ARM iekārtās) un sava Omarchy Package Repository. Varat instalēt programmatūru no AUR, bet bāzes instalācija to nedara. Tikai dažas izvēles instalācijas, piemēram, trešo pušu pārlūkprogrammas, ņem no AUR.

Omarchy izplatīšanas infrastruktūra (ISO, Omarchy pakotnes, Arch spogulis) tiek mitināta Cloudflare CDN, aiz tā DDoS aizsardzības, kas to uztur pieejamu. Viss ir parakstīts, skatiet [parakstīšanas atslēgas](#signing-keys).

## Jau lietotas iekārtas nodošana tālāk

Ja nododat savu iekārtu kādam citam, jums tā nav jāpārinstalē. Palaidiet _Noņemt > Rūpnīcas atiestatīšana_ Omarchy izvēlnē, ierakstiet `reset`, lai apstiprinātu, ievadiet sava diska šifrēšanas paroli, ja tiek prasīts, un pārstartējiet.

Tas izdzēš katru lietotāja kontu un visu `/home`, izmet visas pakotnes un sistēmas izmaiņas, ko esat veicis kopš instalēšanas, un notīra iekārtas identitāti: tīkla savienojumus, resursdatora atslēgas un visu pārējo. Tas, kas atgriežas, ir iestatīšanas vednis no pirmās palaišanas, gatavs jaunajam īpašniekam ievadīt savu vārdu un paroli, kas arī atbloķē disku, ja tas ir šifrēts.

Trīs lietas, kas jāzina vispirms:

- Tas darbojas, atjaunojot bāzes [momentuzņēmumu](48-system-snapshots.md), ko uzņem instalētājs, tāpēc tas ir pieejams tikai iekārtās, kas instalētas no Omarchy ISO.
- Rūpnīcas atiestatīšana nav droša dzēšana. Nešifrētā diskā tā izdzēš jūsu failus, bet šifrētā tā maina paroli, nepāršifrējot to, kas tur bija. Ja dati bija sensitīvi, pirms pārinstalēšanas un iekārtas nodošanas izmantojiet diska ražotāja drošās dzēšanas procedūru.
- Ja ieslēdzāt Secure Boot, [izslēdziet to](#turn-off-secure-boot) pirms atiestatīšanas. Iekārta, kas tika pārvietota uz systemd-boot Secure Boot vajadzībām, atgriežas pie sava sākotnējā palaišanas ielādētāja, tāpēc tās nākamais īpašnieks iestata Secure Boot no sākuma.

## Parakstīšanas atslēgas

Katrs Omarchy ISO un pakotne ir parakstīta, tāpēc varat pārbaudīt, vai tas, ko lejupielādējāt, ir tas, ko Omarchy publicēja. Publiskā atslēga visiem ISO parakstiem un Omarchy repozitorija pakotnēm ir `40DFB630FF42BCFFB047046CF0134EE680CAC571` ([pārbaudīt vietnē openpgp.org](https://keys.openpgp.org/search?q=pkgs%40omarchy.org)). Pakotne `omarchy/omarchy-keyring` to arī satur, un tā jebkura nākotnes atslēgas maiņa sasniedz jūsu iekārtu.

Jebkura ISO laidiena parakstu varat atrast, pievienojot `.sig` tā URL, piemēram, `https://iso.omarchy.org/omarchy-x.x.x-x86.iso.sig`, `https://iso.omarchy.org/omarchy-x.x.x-aarch64.iso.sig` vai `https://iso.omarchy.org/omarchy-x.x.x-snapdragon.iso.sig`. Ķīnas izdevuma ISO sākas ar `omarchy-cn` tā vietā, piemēram, `https://iso.omarchy.cn/omarchy-cn-x.x.x-x86.iso.sig`.

## Secure Boot

Secure Boot liek jūsu datoram pārbaudīt, vai palaišanas ielādētājs (mazā programma, kas palaiž Omarchy) un kodols ir parakstīti, pirms tas tos palaiž, tāpēc nekas viltots nevar ielādēties palaišanas laikā. Jums tas nav nepieciešams ikdienas lietošanai, bet dažām spēlēm tas ir nepieciešams, piemēram, [Fortnite](23-gaming.md#fortnite).

Tas darbojas lielākajā daļā Intel un AMD PC un UEFI ARM64 iekārtās ar TPM 2.0, ARM SMMU un parakstītu ARM64 kodolu (`linux-omarchy-efi-signed`, piemēram, atbalstītajos Snapdragon klēpjdatoros). Tas nav pieejams Mac datoros, Raspberry Pi, Steam Deck, HP ZBook Ultra G3a 16 vai ARM iekārtās bez TPM 2.0 vai UEFI Secure Boot atslēgu pārvaldības. ZBook ir nepieciešams miega apvedceļš, kas konfliktē ar Secure Boot.

Vienkāršākais veids, kā to iestatīt, ir _Iestatīšana > Drošība > Secure Boot_ Omarchy izvēlnē (`Super + Space`), kas jums palīdz iestatīšanā un atveras atkārtoti pēc katras pārstartēšanas. Ja šī izvēlnes vienuma tur nav, Secure Boot šajā instalācijā nav pieejams. Tālāk norādītie soļi ir tas pats, kas izdarīts manuāli. MSI platēs pārbaudiet arī programmaparatūras sākotnējo iestatījumu 4. solī sadaļā [Secure Boot ieslēgšana](#turn-on-secure-boot).

Vairāki soļi notiek jūsu UEFI iestatījumos, programmaparatūras iestatīšanas ekrānā, ko mēdza saukt par BIOS. `systemctl reboot --firmware-setup` pārstartē tieši tajā.

### Pirms sākat

Ziniet, no kā atsakāties:

- Hibernācija nedarbojas, kamēr Secure Boot ir ieslēgts.
- Dažus vecākus momentuzņēmumus nevar atjaunot.

Pēc tam pārbaudiet katru no šiem:

- **Windows ar BitLocker?** [Apturiet BitLocker](#windows-and-bitlocker) pirms jebko maināt savos UEFI iestatījumos.
- **Atjaunināts?** Palaidiet `omarchy update` un pārstartējiet, ja tas jums to prasa.
- **TPM 2.0 un IOMMU ieslēgti?** Savos UEFI iestatījumos ieslēdziet **TPM 2.0**, drošības mikroshēmu jūsu datorā (bieži sauktu par Intel PTT vai AMD fTPM), un **IOMMU**, kas norobežo to, ko ierīces var sasniegt atmiņā (Intel VT-d vai AMD-Vi).
- **Vai varat notīrīt Secure Boot atslēgas?** Jūsu UEFI iestatījumiem ir jāļauj jums to darīt. Daži klēpjdatori, piemēram, daudzi Razer Blades, to neļauj un vēl nevar izmantot Secure Boot.
- **Joprojām izmantojat Limine ar MBR disku?** Pirms Omarchy var pārslēgties uz systemd-boot Secure Boot vajadzībām, diskam, kurā atrodas jūsu EFI sistēmas nodalījums, ir jāizmanto GPT. Pārslēgšanās apstājas pirms izmaiņu veikšanas, ja tā atrod MBR (`dos`).
- **Kurš palaišanas ielādētājs?** Palaidiet `omarchy boot backend`. Ja tas saka `limine`, jums ir jāizmanto izvēlne, nevis tālāk norādītie soļi, jo tā vispirms pārvieto jūsu datoru uz systemd-boot, palaišanas ielādētāju, kas Secure Boot ir nepieciešams. Tas prasa divas pārstartēšanas un to nevar atsaukt. Pārvietošana izdzēš jūsu vecākos momentuzņēmumus, un Windows var pazust no palaišanas izvēlnes, tāpēc pirms sākat pārliecinieties, ka jūsu datora paša palaišanas izvēlne var palaist Windows.

### Secure Boot ieslēgšana

1. Pārbaudiet, vai jūsu dators ir gatavs.

   ```bash
   sudo omarchy boot secure --check
   ```

   Ja tas neko neizdrukā, esat gatavs. Ja tas ziņo par problēmu, novērsiet to (skatiet [Problēmu novēršana](#troubleshooting)) un palaidiet pārbaudi vēlreiz.

2. Ja jau esat iestatījis Omarchy Secure Boot un saglabājis tā atslēgas vai pārvaldāt savas atslēgas ar `sbctl`, izlaidiet līdz 3. solim. Ja paļaujaties uz citām pielāgotām Secure Boot atslēgām, apstājieties šeit un sazinieties ar to, kas šīs atslēgas pārvalda. To notīrīšana var neļaut citai operētājsistēmai palaisties. Pretējā gadījumā pārstartējiet savos UEFI iestatījumos ar `systemctl reboot --firmware-setup`, notīriet visas Secure Boot atslēgas, kā parādīts tabulā zemāk, pēc tam saglabājiet un izejiet.

3. Atpakaļ Omarchy reģistrējiet Secure Boot atslēgas:

   ```bash
   sudo omarchy boot secure enable
   ```

   Snapdragon X2 HP OmniBook Ultra 14 pārstartējiet tieši UEFI iestatījumos ar `systemctl reboot --firmware-setup` un pirms Omarchy palaišanas iestatiet **Secure Boot** uz **Enabled**. Pirmajā palaišanā tūlīt pēc **Clear All Secure Boot Keys** HP programmaparatūra var vienreiz izdzēst jaunreģistrētās atslēgas (pat ieejot UEFI tieši); ja UEFI joprojām rāda **Platform Key: Not Enrolled**, izejiet bez saglabāšanas, reģistrējiet vēlreiz un pēc tam iespējojiet **Secure Boot** UEFI. Citos modeļos pārstartējiet normāli.

4. Lielākā daļa datoru pēc tam paši ieslēdz Secure Boot. Ja jūsējais to nedara, ieslēdziet to savos UEFI iestatījumos. ASUS platēs iestatiet arī **OS Type** uz **Windows UEFI Mode**.

   MSI platēs, ja jūsu UEFI iestatījumos ir opcija **Secure Boot Preset**, pārliecinieties, ka tā ir iestatīta uz **Maximum Security**, pat ja Secure Boot ieslēdzās automātiski. Dariet to pirms BitLocker atsākšanas, ja to apturējāt. **Hardware/OS Compatibility** sākotnējais iestatījums var atļaut palaišanas komponentus, kas neiztur paraksta pārbaudes.

5. Pārbaudiet, vai tas darbojas. Katrai rindai jāsaka `PASS`:

   ```bash
   sudo omarchy boot secure status
   ```

6. Ja apturējāt BitLocker, palaidiet Windows un [ieslēdziet to atpakaļ](#windows-and-bitlocker).

### Secure Boot atslēgu notīrīšana

Izvēlieties opciju, kas notīra **visas** atslēgas. Neizvēlieties **Restore Factory Keys**, **Reset All Keys** vai **Reset BIOS Defaults**. Izvēlņu nosaukumi atšķiras starp modeļiem, tāpēc pārbaudiet sava datora rokasgrāmatu, ja nevarat to atrast.

| Zīmols | Kur to atrast |
|---|---|
| **Dell / Alienware** | _Boot Configuration > Secure Boot > Expert Key Management_: iespējojiet **Custom Mode**, pēc tam **Delete All Keys**. Atstājiet Custom Mode ieslēgtu. Modeļos ar InsydeH2O _Security_ izvēlni (piemēram, XPS 13 DX13260) iestatiet **Secure Boot** uz **Enabled**, **Select Secure Mode** uz **Audit Mode**, pēc tam sadaļā _Expert Key Management_ iespējojiet **Custom Mode** un iestatiet **Delete all Keys** uz **YES**; pieņemiet jebkuru pēc pārstartēšanas parādīto apstiprinājuma kodu. Skatiet [Problēmu novēršana](#troubleshooting). Ja pēc tam palaišanas laikā ekrāns galddatorā ar videokarti paliek melns, pievienojiet monitoru mātesplatei tā vietā. |
| **Lenovo / ThinkPad** | _Security > Secure Boot_: **Clear All Secure Boot Keys**. Dažos modeļos **Reset to Setup Mode** tās visas nenotīra. |
| **ASUS** | _Boot > Secure Boot_: iestatiet **Secure Boot Mode** uz **Custom**, pēc tam _Key Management > Clear Secure Boot Keys_. |
| **MSI** | _Settings > Security > Secure Boot_: iestatiet **Secure Boot Mode** uz **Custom**, izslēdziet **Provision Factory Default Keys**, pēc tam _Key Management > Delete All Secure Boot Variables_. |
| **Gigabyte / AORUS** | _Boot > Secure Boot_: iestatiet **Secure Boot Mode** uz **Custom**, pēc tam _Key Management > Reset to Setup Mode_. Atbildiet nē, ja tas piedāvā **Reset without saving**. |
| **ASRock** | _Security > Secure Boot_: iestatiet **Secure Boot Mode** uz **Custom**, pēc tam _Key Management > Clear Secure Boot Keys_. |
| **HP / OMEN** | _Security > Secure Boot Configuration_ (vai _Boot Options_ OmniBook): **Clear All Secure Boot Keys**, pēc tam apstipriniet, kad pārstartējat. |
| **Framework** | _Security > Secure Boot > Erase all Secure Boot Settings_. Atstājiet **Enforce Secure Boot** ieslēgtu. |

### Windows un BitLocker

BitLocker ir Windows diska šifrēšana, un tā var pieprasīt savu atkopšanas atslēgu, kad mainās palaišanas iestatījums. Tāpēc, ja izmantojat arī Windows ar BitLocker, apturiet to, kamēr iestatāt Secure Boot. (Apturēšana šeit ir pietiekama. Omarchy instalēšana blakus Windows ir atšķirīga: tam BitLocker ir jābūt [pilnībā izslēgtam](04-dual-boot-install.md#bitlocker).)

Vispirms saglabājiet savu 48 ciparu atkopšanas atslēgu kaut kur citur, nevis šajā datorā. Pēc tam, pirms maināt jebkurus UEFI iestatījumus, atveriet termināli kā administrators Windows un palaidiet:

```powershell
manage-bde -protectors -disable C: -RebootCount 0
```

Kad esat gatavs atkal ieslēgt BitLocker, palaidiet Windows no sava datora paša palaišanas izvēlnes un palaidiet šo administratora terminālī.

```powershell
manage-bde -protectors -enable C:
```

### Secure Boot izslēgšana

1. Ja izmantojat Windows ar BitLocker, [apturiet to](#windows-and-bitlocker) vispirms.
2. Pārstartējiet savos UEFI iestatījumos ar `systemctl reboot --firmware-setup` un iestatiet **Secure Boot** uz **Disabled**.
3. Atpakaļ Omarchy palaidiet:

   ```bash
   sudo omarchy boot secure disable
   ```

4. Ja apturējāt BitLocker, palaidiet Windows un [ieslēdziet to atpakaļ](#windows-and-bitlocker).

### Problēmu novēršana

| Problēma | Risinājums |
|---|---|
| Pārbaude piemin DKMS moduļus | DKMS moduļi ir draiveri, ko jūsu dators izveidoja pats, un Secure Boot tos nevar ielādēt. Noņemiet tā nosaukto `-dkms` pakotni un tās atlikušo mapi `/var/lib/dkms` vai aizstājiet to ar Omarchy parakstīto versiju, piemēram, `linux-omarchy-nvidia-open` priekš `nvidia-open-dkms`. Xbox kontrolieriem palaidiet `omarchy install gaming xbox-controllers`. Parakstītiem draiveriem ir nepieciešams, lai `linux-omarchy` būtu jūsu vienīgais kodols un netiktu atturēts no atjauninājumiem. |
| Trūkst TPM 2.0 | Ieslēdziet **TPM 2.0** (Intel PTT vai AMD fTPM) savos UEFI iestatījumos. Ja ir PCR bankas iestatījums, izvēlieties **SHA-256**. |
| IOMMU nav pieejams | Ieslēdziet **Intel VT-d** vai **AMD-Vi** savos UEFI iestatījumos. |
| `iommu.passthrough=0 missing or overridden` | Palaidiet `sudo omarchy boot rebuild` un pārstartējiet. |
| `immutable` atslēgas kļūda reģistrēšanas laikā | Jūsu programmaparatūra, iespējams, notīrīja tikai vienu atslēgu. Ja iestatāt ar jaunām atslēgām, izmantojiet opciju, kas notīra **visas** Secure Boot atslēgas. |
| Iestatīšana turpina lūgt notīrīt atslēgas, vai UEFI piedāvā tikai **Audit Mode** | Skartajā Dell programmaparatūrā notīriet visas Secure Boot atslēgas un UEFI izvēlieties **Audit Mode**. XPS 13 DX13260 InsydeH2O programmaparatūrā (_Security_ cilnē) iestatiet **Secure Boot** uz **Enabled**, **Select Secure Mode** uz **Audit Mode**, pēc tam sadaļā _Expert Key Management_ iestatiet **Custom Mode** uz **Enabled** un **Delete all Keys** uz **YES** un pieņemiet pēc pārstartēšanas parādīto apstiprinājuma kodu. Secure Boot izpilde paliek izslēgta, kamēr programmaparatūra ir Audit Mode. Palaidiet Omarchy un atveriet _Iestatīšana > Drošība > Secure Boot_. Izvēlieties **Re-enroll Secure Boot keys**, ja tiek piedāvāts, pēc tam apstipriniet **Enable Secure Boot now?** un sekojiet vedņa pārstartēšanas norādījumiem. |
| `SecureBoot=0` pēc pārstartēšanas | Ieslēdziet **Secure Boot** savos UEFI iestatījumos. ASUS platēs iestatiet arī **OS Type** uz **Windows UEFI Mode**. |
| `extra signature` kļūda | Cits rīks, piemēram, `sbctl sign`, ir pārparakstījis Omarchy palaišanas failus. Palaidiet `sudo omarchy boot secure status` un izmantojiet `sudo sbctl remove-file <path>` katram ceļam, kas norādīts `sbctl tracking` rindā. Ja kļūda nosauc kodolu, pārinstalējiet to ar `sudo pacman -S linux-omarchy`. Ja tā nosauc ielādētāju, palaidiet `sudo pacman -S systemd-boot-omarchy-signed`. Pēc tam palaidiet `sudo omarchy boot rebuild`. Neizmantojiet `sbctl sign` Omarchy failiem. |
| Rūpnīcas atiestatīšana vai momentuzņēmuma atjaunošana atsakās darboties | Vispirms [izslēdziet Secure Boot](#turn-off-secure-boot). |
