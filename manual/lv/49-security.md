# Drošība

Omarchy drošību uztver ārkārtīgi nopietni. Šai ir jābūt operētājsistēmai, ar kuru vari darīt _Īstu Darbu_ _Īstajā Pasaulē_, kur klēpjdatora pazaudēšana nevar izvērsties par drošības ārkārtas situāciju. Uzreiz pēc instalēšanas, bez nekādas papildu iestatīšanas no tavas puses:

- **Pašreizējais Omarchy ISO šifrē tavu sistēmu un failus.** Tas izmanto LUKS — standarta Linux diska šifrēšanu. Tava diska parole pasargā tavus failus, ja dators tiek pazaudēts vai nozagts. Vecākas instalācijas, iespējams, tika izveidotas bez šifrēšanas.
- **Ugunsmūris ir ieslēgts.** Visa ienākošā datplūsma ir bloķēta, izņemot to nedaudz, kas nepieciešams mājas tīklam. Skat. [ugunsmūri](#the-firewall).
- **Drošības labojumi pienāk ātri.** Arch, distribūcija, uz kuras balstīta Omarchy, ir nepārtraukti atjaunināma distribūcija, tāpēc jebkuras ievainojamības labojums ir pieejams, tiklīdz tas ir sapakots. Palaid `omarchy update`, un tas tev ir.
- **Tava programmatūra nāk no īsa avotu saraksta.** Skat. [no kurienes nāk tava programmatūra](#where-your-software-comes-from).

Pārējā šīs nodaļas daļa ir par to, ko vari mainīt: savas paroles, to, kad iekārta tās prasa, kā nodot iekārtu tālāk, un Secure Boot. Par pirksta nospiedumu un FIDO2 pieteikšanos skat. [aparatūras autentifikāciju](38-hardware-authentication.md).

## Paroļu maiņa

Šifrētai instalācijai ir divas paroles: viena atbloķē disku sāknēšanas laikā, otra ir paredzēta pieteikšanās un `sudo` vajadzībām. Iestatīšana padara tās vienādas, un _Update > Password_ Omarchy izvēlnē (`Super + Space`) maina abas kopā, lai tās tādas arī paliktu. Tā prasa pašreizējo diska paroli, pēc tam jauno, nomaina diska paroli un pēc tam iestata tavu pieteikšanās paroli atbilstoši tai.

- Iekārtā bez diska šifrēšanas tā nomaina tikai tavu pieteikšanās paroli.
- Ja maiņa tiek pārtraukta, palaid _Update > Password_ vēlreiz. Tā prasīs paroli, kas pašlaik atbloķē disku, pabeigs maiņu un iestatīs tavu pieteikšanās paroli atbilstoši tai.
- Lai nomainītu cita šifrēta diska paroli, terminālī palaid `omarchy drive password`.

## sudo bez paroles

Dažkārt gribas, lai `sudo` beidz prasīt paroli, visbiežāk tad, kad AI aģents tavā vietā veic ilgu sistēmas darba posmu. _Setup > Security > Passwordless Sudo_ jautā, cik ilgi atļaut piekļuvi: **15 minutes**, **1 Hour**, **1 Day** vai **Permanently**. Kamēr piekļuve ir aktīva, augšējā joslā blakus citiem indikatoriem parādās sarkana brīdinājuma ikona. Noklikšķini uz tās vai palaid komandu vēlreiz, lai piekļuvi izslēgtu. Vari arī norādīt savu minūšu skaitu (no 1 līdz 1440) ar `omarchy security passwordless sudo 30` vai izmantot `omarchy security passwordless sudo permanent`.

Laikā ierobežota piekļuve beidzas automātiski, tostarp tūlīt pēc atsākšanas no miega režīma, kas šķērsojis termiņu. Datora restartēšana to pārtrauc priekšlaicīgi. Pastāvīga piekļuve saglabājas pēc restartēšanas un paliek ieslēgta, līdz to atspējo.

Omarchy atjauninājums var priekšlaicīgi pārtraukt laikā ierobežotu piekļuvi. Un, ja komanda ziņo par autorizācijas vai tīrīšanas kļūdu, novērs to, pirms mēģini vēlreiz: kļūda nenozīmē, ka piekļuve bez paroles ir izslēgta.

Skaties uz šo skaidrām acīm: kamēr tā ir ieslēgta, jebkas, kas darbojas ar tavu lietotāju, var darīt jebko kā root, neko neprasot. Tieši tāds ir tās mērķis, un tieši tāds ir arī tās risks.

## Pieteikšanās bez paroles

Dažām iekārtām ir jāsāk darbs, kad tuvumā nav neviena, kas ievadītu diska paroli: attālinātai iekārtai, mājas serverim vai tādai, ko esi nodevis aģentam. _Setup > Security > Passwordless Login_ ievieto atslēgu, kas atbloķē disku, sāknēšanas attēlā, lai iekārta sāknētos tieši uz tavu darbvirsmu — **Next boot**, **Next 3 boots** vai **Always**. Arī pamodināšana no miega režīma pārstāj prasīt tavu paroli. Palaid to vēlreiz, lai izslēgtu, kas izņem atslēgu no diska.

Kamēr tā ir ieslēgta, šifrēšana vairs nepasargā iekārtu pret kādu, kurš to paņem: atslēga ceļo līdzi iekārtai. Ieslēdz to tikai tik ilgi, cik nepieciešams. (Par šādu iekārtu instalēšanu bez līdzdalības skat. [instalēšanu bez uzraudzības](06-unattended-installs.md).)

## SSH atslēgas

Katram datoram ar TPM — drošības mikroshēmu, kas iebūvēta lielākajā daļā klēpjdatoru kopš 2016. gada — var būt sava SSH atslēga, piesaistīta šai mikroshēmai. Nekas slepens nekad netiek kopēts starp taviem datoriem, un klēpjdatora pazaudēšana nozīmē tikai vienas atslēgas dzēšanu. Palaid `omarchy security ssh key`, lai redzētu šī datora publisko atslēgu. Pirmajā reizē tā izveido atslēgu.

Atslēga darbojas bez ieejas frāzes vai uzvednes, un tās fails ir nelietojams jebkurā citā iekārtā, tāpēc to nevar nokopēt un izmantot citur. Programma, kas šajā datorā darbojas ar tavu lietotāju, joprojām var to izmantot, kamēr darbojas. TPM atslēgas ir ECDSA, nevis Ed25519, ko pieņem gan GitHub, gan OpenSSH.

Dators bez TPM, piemēram, Apple Silicon Mac, no Omarchy atslēgu nesaņem. Ņem savu, ar ieejas frāzi.

Lai izmantotu atslēgu starp saviem datoriem, piesakies ar `gh auth login`, lai SSH izvēlnē parādītos Publish un Revoke.

1. Katrā datorā izvēlies _Setup > Security > SSH > Publish SSH Key to GitHub_ vai palaid `omarchy security ssh publish`. Tā izveido atslēgu, ja tādas vēl nav, nokopē to un atver GitHub lapu tās pievienošanai. Nodēvē to ar datora nosaukumu, lai vari tos atšķirt. Tas arī ļauj tev veikt `git push` caur SSH.
2. Datorā, kurā vēlies pieteikties, izvēlies _Setup > Security > SSH > Allow SSH Logins_ un izvēlies paņemt savas atslēgas no GitHub.
3. Kad pievieno vai noraksti datoru, izvēlies _Setup > Security > SSH > Sync SSH Keys from GitHub_ (vai palaid `omarchy security ssh sync`) tajos datoros, kuros piesakies. Tā pievieno kopš tā laika publicētās atslēgas un noņem tās, kuras esi izdzēsis no GitHub. Paša pievienotās atslēgas tiek atstātas mierā. Katrs konts ir piesaistīts savam GitHub konta ID, tāpēc, ja kāds cits kādreiz pārņem tavu lietotājvārdu, sinhronizācija atsakās, nevis ielaiž viņa atslēgas. Pēc sava konta pārdēvēšanas sinhronizē jauno nosaukumu.

Lai norakstītu datoru vai nogrieztu piekļuvi pazaudētam datoram, izvēlies _Setup > Security > SSH > Revoke SSH Key on GitHub_ (vai palaid `omarchy security ssh revoke`). Tā atver GitHub lapu ar tavām atslēgām un parāda šī datora pirksta nospiedumu, lai vari izdzēst pareizo, pēc tam sinhronizē kā 3. solī. Ja izdzēš pēdējo atslēgu savā GitHub kontā, sinhronizācija atsakās, nevis bloķē tev piekļuvi, tāpēc izņem tās `github:` rindu no `~/.ssh/authorized_keys` ar roku.

Ja katrai atslēgai sinhronizētā kontā jau ir lokāli SSH ierobežojumi, sinhronizācija ieraksta tā GitHub konta ID `# omarchy-ssh-sync` komentārā failā `~/.ssh/authorized_keys`. Izņem šo komentāru, lai pārtrauktu sinhronizāciju, saglabājot savas ierobežotās atslēgas.

GitHub dzēš atslēgas, kas ar to nav izmantotas gadu. Dators, kas piesakās tikai tavos citos datoros, šādi izkritīs, un nākamā sinhronizācija noņems tā piekļuvi.

## SSH aģents

Datorā ar TPM Omarchy uzreiz palaiž SSH aģentu: TPM aģentu, kas tur šī datora atslēgu. Citas atslēgas, ko pievieno ar `ssh-add`, nonāk OpenSSH paša aģentā aiz tā, tāpēc viens aģents apkalpo abus, un atslēgas ieejas frāzi ievadi vienreiz katrā pieteikšanās reizē.

Ja iepriekš iestatīji vecāko gcr aģentu, Omarchy to atstāja mierā. Izvēlies _Setup > Security > SSH > Switch SSH to TPM_, lai pārietu, pēc tam atsakies un piesakies atpakaļ. Tas izveido šī datora atslēgu, un, ja `~/.ssh/config` sūta ssh uz gcr, tas norāda šo rindu uz TPM aģentu un saglabā veco failu kā `~/.ssh/config.bak`. Pēc katras pieteikšanās palaid `ssh-add path/to/private-key`, lai atbloķētu atslēgu, ko gcr mēdza atbloķēt no tava atslēgu saišķa.

Ja izmanto 1Password SSH vajadzībām, tā `IdentityAgent` rinda failā `~/.ssh/config` sūta ssh garām šī datora atslēgai, un `omarchy security ssh key` par to paziņo. Izņem šo rindu, lai izmantotu TPM atslēgu, vai saglabā abus: `~/.config/systemd/user/ssh-tpm-agent.service.d/10-omarchy.conf` parāda, kā ļaut TPM aģentam sasniegt arī 1Password atslēgas.

## Ugunsmūris

Ugunsmūris pēc noklusējuma ir ieslēgts un bloķē visu ienākošo datplūsmu, ar dažiem izņēmumiem:

| Atļauts ienākt | Kāpēc |
| --- | --- |
| Port 53317 | [LocalSend](https://localsend.org/) failu kopīgošana |
| Multicast DNS (port 5353) | Ļauj printeriem un citām ierīcēm tavā tīklā atrast vienai otru. Tas tur arī paziņo tava datora nosaukumu. |
| Ping, DHCP un UPnP atklāšana | UFW standarta atļaujas, tostarp adreses iegūšana no tava maršrutētāja |
| DNS vaicājumi no Docker konteineriem | Pieņemti tikai Docker tilta adresē (172.17.0.1), datora paša atrisinātājā, no privātajiem adrešu diapazoniem, ko Docker piešķir saviem konteineriem |

Vēl divas lietas ir noslēgtas, par kurām, iespējams, gaidīji, ka tās būs atvērtas:

- **SSH ir izslēgts**, līdz to ieslēdz caur _Setup > Security > SSH > Allow SSH Logins_, kas autorizē tavu SSH atslēgu, izslēdz pieteikšanos ar paroli un tikai pēc tam atver 22. portu (ar ātruma ierobežojumu pret brutāla spēka uzbrukumiem). _Stop SSH Logins_ tajā pašā izvēlnē to atkal izslēdz.
- **Docker nevar nejauši atvērt portus pasaulei.** Omarchy izmanto [ufw-docker](https://github.com/chaifeng/ufw-docker) iestatījumu, lai neļautu taviem konteineriem tikt pakļautiem atklātībai.

## No kurienes nāk tava programmatūra

Pēc noklusējuma Omarchy paļaujas tikai uz pakotnēm no Arch paša core/extra/multilib krātuvēm (ARM iekārtās — Arch Linux ARM) un savas Omarchy Package Repository. Vari instalēt programmatūru no AUR, bet pamata instalācija to nedara. Tikai dažas izvēles instalācijas, piemēram, trešo pušu pārlūkprogrammas, velk no AUR.

Omarchy izplatīšanas infrastruktūra (ISO, Omarchy pakotnes, Arch spogulis) tiek mitināta Cloudflare CDN, aiz tā DDoS aizsardzības, kas nodrošina tās pieejamību. Viss ir parakstīts, skat. [parakstīšanas atslēgas](#signing-keys).

## Jau lietotas iekārtas nodošana tālāk

Ja nodod savu iekārtu kādam citam, tev nav tā jāpārinstalē. Palaid _Remove > Factory Reset_ Omarchy izvēlnē, ieraksti `reset`, lai apstiprinātu, ievadi sava diska šifrēšanas paroli, ja tiek prasīta, un restartē.

Tas izdzēš katru lietotāja kontu un visu mapē `/home`, atmet visas pakotnes un sistēmas izmaiņas, ko esi veicis kopš instalēšanas, un notīra iekārtas identitāti: tīkla savienojumus, resursdatora atslēgas un visu pārējo. Pēc restartēšanas parādās iestatīšanas vednis no pirmās sāknēšanas, gatavs tās jaunajam īpašniekam ievadīt savu vārdu un paroli, kas arī atbloķē disku, ja tas ir šifrēts.

Trīs lietas, kas jāzina iepriekš:

- Tas darbojas, atjaunojot bāzes [momentuzņēmumu](48-system-snapshots.md), ko instalētājs izveido, tāpēc tas ir pieejams tikai iekārtās, kas instalētas no Omarchy ISO.
- Rūpnīcas iestatījumu atjaunošana nav droša dzēšana. Nešifrētā diskā tā izdzēš tavus failus, un šifrētā diskā tā nomaina paroli, nepāršifrējot to, kas tur bija. Ja dati bija sensitīvi, izmanto diska ražotāja drošas dzēšanas procedūru pirms pārinstalēšanas un iekārtas nodošanas.
- Ja ieslēdzi Secure Boot, [izslēdz to](#turn-off-secure-boot) pirms atjaunošanas. Iekārta, kas Secure Boot vajadzībām tika pārvietota uz systemd-boot, atgriežas pie sava sākotnējā sāknētājielādētāja, tāpēc tās nākamais īpašnieks iestata Secure Boot no sākuma.

## Parakstīšanas atslēgas

Katrs Omarchy ISO un pakotne ir parakstīta, lai vari pārbaudīt, vai lejupielādētais ir tas, ko Omarchy publicēja. Publiskā atslēga visiem ISO parakstiem un Omarchy krātuves pakotnēm ir `40DFB630FF42BCFFB047046CF0134EE680CAC571` ([pārbaudīt vietnē openpgp.org](https://keys.openpgp.org/search?q=pkgs%40omarchy.org)). Pakotne `omarchy/omarchy-keyring` to arī satur, un tā jebkura nākotnes atslēgas maiņa sasniedz tavu iekārtu.

Jebkura ISO laidiena parakstu vari atrast, pievienojot `.sig` tā URL, piemēram, `https://iso.omarchy.org/omarchy-x.x.x-x86.iso.sig`, `https://iso.omarchy.org/omarchy-x.x.x-aarch64.iso.sig` vai `https://iso.omarchy.org/omarchy-x.x.x-snapdragon.iso.sig`. Ķīnas izdevuma ISO sākas ar `omarchy-cn`, piemēram, `https://iso.omarchy.cn/omarchy-cn-x.x.x-x86.iso.sig`.

## Secure Boot

Secure Boot liek tavam datoram pirms sāknētājielādētāja (mazās programmas, kas palaiž Omarchy) un kodola palaišanas pārbaudīt, vai tie ir parakstīti, lai nekas viltots nevarētu ielādēties sāknēšanas laikā. Ikdienas lietošanai tas nav nepieciešams, bet dažām spēlēm ir, piemēram, [Fortnite](23-gaming.md#fortnite).

Tas darbojas lielākajā daļā Intel un AMD datoru, kā arī UEFI ARM64 iekārtās ar TPM 2.0, ARM SMMU un parakstītu ARM64 kodolu (`linux-omarchy-efi-signed`, piemēram, atbalstītos Snapdragon klēpjdatoros). Tas nav pieejams Mac datoros, Raspberry Pi, Steam Deck, HP ZBook Ultra G3a 16 vai ARM iekārtās bez TPM 2.0 vai UEFI Secure Boot atslēgu pārvaldības. ZBook nepieciešams miega režīma apiešanas risinājums, kas konfliktē ar Secure Boot.

Vienkāršākais veids, kā to iestatīt, ir _Setup > Security > Secure Boot_ Omarchy izvēlnē (`Super + Space`), kas izved cauri visam tālāk aprakstītajam un atveras atkal pēc katras restartēšanas. Ja šī izvēlnes vienuma tur nav, Secure Boot šajā instalācijā nav pieejams. Tālāk aprakstītie soļi ir tas pats, tikai darīts ar rokām.

Vairāki soļi notiek tavos UEFI iestatījumos — programmaparatūras iestatīšanas ekrānā, ko agrāk sauca par BIOS. `systemctl reboot --firmware-setup` restartē tieši tajā.

### Pirms sāc

Zini, no kā atsakies:

- Hibernācija nedarbojas, kamēr Secure Boot ir ieslēgts.
- Dažus vecākus momentuzņēmumus nevar atjaunot.

Pēc tam pārbaudi katru no šiem:

- **Windows ar BitLocker?** [Apturi BitLocker](#windows-and-bitlocker) pirms jebko maini savos UEFI iestatījumos.
- **Viss atjaunināts?** Palaid `omarchy update` un restartē, ja tas tiek prasīts.
- **TPM 2.0 un IOMMU ieslēgti?** Savos UEFI iestatījumos ieslēdz **TPM 2.0** — drošības mikroshēmu tavā datorā (bieži sauktu par Intel PTT vai AMD fTPM) — un **IOMMU**, kas norobežo to, kam ierīces var piekļūt atmiņā (Intel VT-d vai AMD-Vi).
- **Vai vari notīrīt Secure Boot atslēgas?** Taviem UEFI iestatījumiem ir jāļauj to darīt. Daži klēpjdatori, piemēram, daudzi Razer Blades, to neļauj un vēl nevar izmantot Secure Boot.
- **Joprojām izmanto Limine ar MBR disku?** Pirms Omarchy var pārslēgties uz systemd-boot Secure Boot vajadzībām, diskam, kurā ir tava EFI sistēmas partīcija, ir jāizmanto GPT. Pārslēgšanās apstājas pirms izmaiņu veikšanas, ja tā atrod MBR (`dos`).
- **Kurš sāknētājielādētājs?** Palaid `omarchy boot backend`. Ja tas rāda `limine`, tev ir jāizmanto izvēlne, nevis tālāk aprakstītie soļi, jo tas vispirms pārvieto tavu datoru uz systemd-boot — sāknētājielādētāju, kas nepieciešams Secure Boot. Tam nepieciešamas divas restartēšanas, un to nevar atsaukt. Pārvietošana izdzēš tavus vecākos momentuzņēmumus, un Windows var pazust no sāknēšanas izvēlnes, tāpēc pirms sāc pārliecinies, ka tava datora paša sāknēšanas izvēlne var palaist Windows.

### Secure Boot ieslēgšana

1. Pārbaudi, vai tavs dators ir gatavs.

   ```bash
   sudo omarchy boot secure --check
   ```

   Ja tas neko neizdrukā, esi gatavs. Ja tas ziņo par problēmu, novērs to (skat. [Problēmu novēršanu](#troubleshooting)) un palaid pārbaudi vēlreiz.

2. Ja jau esi iestatījis Omarchy Secure Boot un saglabājis tā atslēgas, vai pārvaldi savas atslēgas ar `sbctl`, pārej uz 3. soli. Ja paļaujies uz citām pielāgotām Secure Boot atslēgām, apstājies šeit un sazinies ar to, kurš pārvalda šīs atslēgas. To notīrīšana var neļaut sāknēties citai operētājsistēmai. Pretējā gadījumā restartē savos UEFI iestatījumos ar `systemctl reboot --firmware-setup`, notīri visas Secure Boot atslēgas, kā parādīts tabulā zemāk, pēc tam saglabā un izej.

3. Atpakaļ Omarchy reģistrē Secure Boot atslēgas:

   ```bash
   sudo omarchy boot secure enable
   ```

   Snapdragon X2 HP OmniBook Ultra 14 gadījumā restartē tieši UEFI iestatījumos ar `systemctl reboot --firmware-setup` un iestati **Secure Boot** uz **Enabled** pirms Omarchy sāknēšanas. Pirmajā sāknēšanā tūlīt pēc **Clear All Secure Boot Keys** HP programmaparatūra var vienreiz izdzēst tikko reģistrētās atslēgas (pat ieejot UEFI tieši); ja UEFI joprojām rāda **Platform Key: Not Enrolled**, izej bez saglabāšanas, reģistrē vēlreiz un pēc tam iespējo **Secure Boot** UEFI. Citos modeļos restartē kā parasti.

4. Lielākā daļa datoru pēc tam paši ieslēdz Secure Boot. Ja tavējais to nedara, ieslēdz to savos UEFI iestatījumos. ASUS platēs iestati arī **OS Type** uz **Windows UEFI Mode**.

5. Pārbaudi, vai tas darbojas. Katrai rindai vajadzētu rādīt `PASS`:

   ```bash
   sudo omarchy boot secure status
   ```

6. Ja apturēji BitLocker, sāknējies Windows un [ieslēdz to atpakaļ](#windows-and-bitlocker).

### Secure Boot atslēgu notīrīšana

Izvēlies opciju, kas notīra **visas** atslēgas. Neizvēlies **Restore Factory Keys**, **Reset All Keys** vai **Reset BIOS Defaults**. Izvēlņu nosaukumi dažādos modeļos atšķiras, tāpēc pārbaudi sava datora rokasgrāmatu, ja nevari to atrast.

| Zīmols | Kur to atrast |
|---|---|
| **Dell / Alienware** | _Boot Configuration > Secure Boot > Expert Key Management_: iespējo **Custom Mode**, pēc tam **Delete All Keys**. Atstāj Custom Mode ieslēgtu. Ja pēc tam, startējot galddatoru ar grafikas karti, ekrāns paliek melns, pievieno monitoru mātesplatei. |
| **Lenovo / ThinkPad** | _Security > Secure Boot_: **Clear All Secure Boot Keys**. Dažos modeļos **Reset to Setup Mode** nenotīra tās visas. |
| **ASUS** | _Boot > Secure Boot_: iestati **Secure Boot Mode** uz **Custom**, pēc tam _Key Management > Clear Secure Boot Keys_. |
| **MSI** | _Settings > Security > Secure Boot_: iestati **Secure Boot Mode** uz **Custom**, izslēdz **Provision Factory Default Keys**, pēc tam _Key Management > Delete All Secure Boot Variables_. |
| **Gigabyte / AORUS** | _Boot > Secure Boot_: iestati **Secure Boot Mode** uz **Custom**, pēc tam _Key Management > Reset to Setup Mode_. Atbildi nē, ja tas piedāvā **Reset without saving**. |
| **ASRock** | _Security > Secure Boot_: iestati **Secure Boot Mode** uz **Custom**, pēc tam _Key Management > Clear Secure Boot Keys_. |
| **HP / OMEN** | _Security > Secure Boot Configuration_ (vai _Boot Options_ OmniBook gadījumā): **Clear All Secure Boot Keys**, pēc tam apstiprini, kad restartē. |
| **Framework** | _Security > Secure Boot > Erase all Secure Boot Settings_. Atstāj **Enforce Secure Boot** ieslēgtu. |

### Windows un BitLocker

BitLocker ir Windows diska šifrēšana, un tā var pieprasīt savu atkopšanas atslēgu, kad mainās sāknēšanas iestatījumi. Tāpēc, ja izmanto arī Windows ar BitLocker, apturi to, kamēr iestati Secure Boot. (Šeit pietiek ar apturēšanu. Omarchy instalēšana blakus Windows ir citādi: tam BitLocker ir jābūt [pilnībā izslēgtam](04-dual-boot-install.md#bitlocker).)

Vispirms saglabā savu 48 ciparu atkopšanas atslēgu kaut kur citur, nevis šajā datorā. Pēc tam, pirms maini jebkurus UEFI iestatījumus, atver termināli kā administrators Windows un palaid:

```powershell
manage-bde -protectors -disable C: -RebootCount 0
```

Kad esi gatavs atkal ieslēgt BitLocker, palaid Windows no sava datora paša sāknēšanas izvēlnes un palaid šo administratora terminālī.

```powershell
manage-bde -protectors -enable C:
```

### Secure Boot izslēgšana

1. Ja izmanto Windows ar BitLocker, vispirms [apturi to](#windows-and-bitlocker).
2. Restartē savos UEFI iestatījumos ar `systemctl reboot --firmware-setup` un iestati **Secure Boot** uz **Disabled**.
3. Atpakaļ Omarchy palaid:

   ```bash
   sudo omarchy boot secure disable
   ```

4. Ja apturēji BitLocker, sāknējies Windows un [ieslēdz to atpakaļ](#windows-and-bitlocker).

### Problēmu novēršana

| Problēma | Labojums |
|---|---|
| Pārbaude piemin DKMS moduļus | DKMS moduļi ir draiveri, ko tavs dators pats izveidoja, un Secure Boot nevar tos ielādēt. Noņem `-dkms` pakotni, ko tā nosauc, un tās atlikušo mapi mapē `/var/lib/dkms`, vai aizstāj to ar Omarchy parakstīto versiju, piemēram, `linux-omarchy-nvidia-open` pakotnes `nvidia-open-dkms` vietā. Xbox kontrolieriem palaid `omarchy install gaming xbox-controllers`. Parakstītiem draiveriem nepieciešams, lai `linux-omarchy` būtu tavs vienīgais kodols un netiktu aizturēts no atjauninājumiem. |
| Trūkst TPM 2.0 | Ieslēdz **TPM 2.0** (Intel PTT vai AMD fTPM) savos UEFI iestatījumos. Ja ir PCR bankas iestatījums, izvēlies **SHA-256**. |
| IOMMU nav pieejams | Ieslēdz **Intel VT-d** vai **AMD-Vi** savos UEFI iestatījumos. |
| `iommu.passthrough=0 missing or overridden` | Palaid `sudo omarchy boot rebuild` un restartē. |
| `immutable` atslēgas kļūda reģistrēšanas laikā | Tava programmaparatūra, iespējams, notīrīja tikai vienu atslēgu. Ja iestati ar jaunām atslēgām, izmanto opciju, kas notīra **visas** Secure Boot atslēgas. |
| `SecureBoot=0` pēc restartēšanas | Ieslēdz **Secure Boot** savos UEFI iestatījumos. ASUS platēs iestati arī **OS Type** uz **Windows UEFI Mode**. |
| `extra signature` kļūda | Cits rīks, piemēram, `sbctl sign`, atkārtoti parakstīja Omarchy sāknēšanas failus. Palaid `sudo omarchy boot secure status` un izmanto `sudo sbctl remove-file <path>` katram ceļam, kas norādīts `sbctl tracking` rindā. Ja kļūda nosauc kodolu, pārinstalē to ar `sudo pacman -S linux-omarchy`. Ja tā nosauc ielādētāju, palaid `sudo pacman -S systemd-boot-omarchy-signed`. Pēc tam palaid `sudo omarchy boot rebuild`. Neizmanto `sbctl sign` Omarchy failiem. |
| Rūpnīcas iestatījumu atjaunošana vai momentuzņēmuma atjaunošana atsakās darboties | Vispirms [izslēdz Secure Boot](#turn-off-secure-boot). |
