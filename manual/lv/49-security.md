# Drošība

Omarchy drošību uztver ārkārtīgi nopietni. Šai operētājsistēmai jābūt tādai, ko varat izmantot, lai darītu _Īstu Darbu_ _Īstā Pasaulē_, kur klēpjdatora pazaudēšana nevar izvērsties par drošības ārkārtas situāciju. Uzreiz pēc instalēšanas, neko neiestatot:

- **Pašreizējais Omarchy ISO šifrē jūsu sistēmu un failus.** Tas izmanto LUKS, standarta Linux diska šifrēšanu. Jūsu diska parole aizsargā jūsu failus, ja jūsu dators tiek pazaudēts vai nozagts. Vecākas instalācijas, iespējams, tika iestatītas bez šifrēšanas.
- **Ugunsmūris ir ieslēgts.** Visa ienākošā datplūsma ir bloķēta, izņemot nelielo daļu, kas nepieciešama mājas tīklam. Skatiet [ugunsmūri](#the-firewall).
- **Drošības labojumi pienāk ātri.** Arch, distributīvs, uz kura būvēts Omarchy, ir ritinošs distributīvs, tāpēc jebkuras ievainojamības labojums ir pieejams, tiklīdz tas ir sapakots. Palaidiet `omarchy update`, un tas jums būs.
- **Jūsu programmatūra nāk no īsa avotu saraksta.** Skatiet [no kurienes nāk jūsu programmatūra](#where-your-software-comes-from).

Pārējā šīs nodaļas daļa ir par to, ko varat mainīt: jūsu parolēm, kad iekārta tās prasa, kā nodot iekārtu tālāk, un Secure Boot. Par pirksta nospieduma un FIDO2 pieteikšanos skatiet [aparatūras autentifikāciju](38-hardware-authentication.md).

## Paroļu maiņa

Šifrētai instalācijai ir divas paroles: viena atbloķē disku palaišanas laikā, otra ir paredzēta pieteikšanās un `sudo`. Iestatīšanas laikā tās tiek padarītas vienādas, un _Update > Password_ Omarchy izvēlnē (`Super + Space`) maina abas kopā, tāpēc tās paliek vienādas. Tā prasa pašreizējo diska paroli, pēc tam jauno, nomaina diska paroli un pēc tam iestata jūsu pieteikšanās paroli atbilstošu.

- Iekārtā bez diska šifrēšanas tā maina tikai jūsu pieteikšanās paroli.
- Ja maiņa tiek pārtraukta, palaidiet _Update > Password_ vēlreiz. Tā prasīs paroli, kas tagad atbloķē disku, pabeigs maiņu un iestatīs jūsu pieteikšanās paroli atbilstošu tai.
- Lai mainītu cita šifrēta diska paroli, terminālī palaidiet `omarchy drive password`.

## sudo bez paroles

Dažkārt vēlaties, lai `sudo` pārstātu prasīt paroli, visbiežāk tad, kad AI aģents jūsu vietā veic garu sistēmas darba posmu. _Setup > Security > Passwordless Sudo_ to ieslēdz, un tas paliek ieslēgts, arī pēc pārstartēšanas, līdz to izslēdzat. Visu laiku augšējā joslā blakus pārējiem indikatoriem atrodas sarkana brīdinājuma ikona. Noklikšķiniet uz tās vai palaidiet komandu vēlreiz, lai izslēgtu sudo bez paroles. No termināļa tā ir `omarchy security passwordless sudo`.

Ja komanda ziņo par autorizācijas vai sakārtošanas kļūdu, atrisiniet to pirms mēģināt vēlreiz: kļūda nenozīmē, ka sudo bez paroles ir izslēgts.

Esiet par šo skaidri apzināti: kamēr tas ir ieslēgts, jebkas, kas darbojas kā jūsu lietotājs, var darīt jebko kā root, neprasot paroli. Tas ir viss tā mērķis, un tas ir arī viss tā risks.

## Pieteikšanās bez paroles

Dažām iekārtām jāsākas, kad klāt nav neviena, kas ierakstītu diska paroli: attālai iekārtai, mājas serverim vai iekārtai, ko esat nodevuši aģentam. _Setup > Security > Passwordless Login_ palaišanas attēlā ievieto atslēgu, kas atbloķē disku, tāpēc iekārta palaižas tieši līdz jūsu darbvirsmai. Pamodoties no miega, tā arī pārstāj prasīt jūsu paroli. Tas paliek ieslēgts, ar sarkanu brīdinājuma ikonu augšējā joslā, līdz noklikšķināt uz šīs ikonas vai palaidiet to vēlreiz, lai izslēgtu, kas noņem atslēgu no diska.

Kamēr tas ir ieslēgts, šifrēšana vairs nepasargā iekārtu pret kādu, kurš to paņem: atslēga ceļo tai līdzi. Ieslēdziet to tikai uz tik ilgu laiku, cik jums to vajag. (Par šādu iekārtu instalēšanu bez uzraudzības skatiet [instalēšanu bez uzraudzības](06-unattended-installs.md).)

## SSH atslēgas

Katram datoram ar TPM, drošības mikroshēmu, kas iebūvēta lielākajā daļā klēpjdatoru kopš 2016. gada, var būt sava SSH atslēga, kas piesaistīta šai mikroshēmai. Nekas slepens nekad netiek kopēts starp jūsu datoriem, un klēpjdatora pazaudēšana nozīmē vienas atslēgas noņemšanu. Palaidiet `omarchy security ssh key`, lai redzētu šī datora publisko atslēgu. Pirmajā reizē tā izveido vienu.

Atslēga darbojas bez paroles frāzes vai uzvednes, un tās fails ir nederīgs jebkurā citā iekārtā, tāpēc to nevar nokopēt un izmantot citur. Programma, kas šajā datorā darbojas kā jūs, joprojām var to izmantot, kamēr tā darbojas. TPM atslēgas ir ECDSA, nevis Ed25519, ko GitHub un OpenSSH abi pieņem.

Dators bez TPM, piemēram, Apple Silicon Mac, no Omarchy nekādu atslēgu nesaņem. Atvediet savu, ar paroles frāzi.

Lai izmantotu atslēgu starp saviem datoriem, piesakieties ar `gh auth login`, lai SSH izvēlnē parādītu Publish un Revoke.

1. Izvēlieties _Setup > Security > SSH > Publish SSH Key to GitHub_ katrā datorā vai palaidiet `omarchy security ssh publish`. Tā izveido atslēgu, ja tādas vēl nav, kopē to un atver GitHub lapu tās pievienošanai. Nosauciet to ar datora nosaukumu, lai varētu tos atšķirt. Tas arī ļauj jums veikt `git push` pa SSH.
2. Datorā, kurā vēlaties pieteikties, izvēlieties _Setup > Security > SSH > Allow SSH Logins_ un izvēlieties paņemt savas atslēgas no GitHub.
3. Kad pievienojat vai norakstāt datoru, izvēlieties _Setup > Security > SSH > Sync SSH Keys from GitHub_ (vai palaidiet `omarchy security ssh sync`) tajos datoros, kuros piesakāties. Tā pievieno kopš tā laika publicētās atslēgas un noņem tās, ko esat izdzēsuši no GitHub. Ar roku pievienotās atslēgas paliek neskartas. Katrs konts tiek piesaistīts savam GitHub konta ID, tāpēc, ja kāds cits kādreiz pārņemtu jūsu lietotājvārdu, sinhronizācija atsakās, nevis ielaiž viņa atslēgas. Pēc sava konta pārdēvēšanas sinhronizējiet ar jauno nosaukumu.

Lai norakstītu datoru vai nogrieztu zaudētu datoru, izvēlieties _Setup > Security > SSH > Revoke SSH Key on GitHub_ (vai palaidiet `omarchy security ssh revoke`). Tā atver jūsu atslēgu GitHub lapu un parāda šī datora pirksta nospiedumu, lai varētu izdzēst pareizo, un pēc tam sinhronizējiet kā 3. solī. Ja izdzēšat pēdējo atslēgu savā GitHub kontā, sinhronizācija atsakās, nevis bloķē jūs ārpusē, tāpēc noņemiet tās `github:` rindu no `~/.ssh/authorized_keys` ar roku.

Ja katrai atslēgai sinhronizētā kontā jau ir lokāli SSH ierobežojumi, sinhronizācija ieraksta tā GitHub konta ID komentārā `# omarchy-ssh-sync` failā `~/.ssh/authorized_keys`. Noņemiet šo komentāru, lai pārtrauktu sinhronizāciju, saglabājot savas ierobežotās atslēgas.

GitHub noņem atslēgas, kas ar to nav izmantotas gadu. Dators, kas piesakās tikai jūsu citos datoros, tādā veidā pazudīs, un nākamā sinhronizācija noņems tā piekļuvi.

## SSH aģents

Datorā ar TPM Omarchy uzreiz palaiž SSH aģentu: TPM aģentu, kas tur šī datora atslēgu. Citas atslēgas, ko pievienojat ar `ssh-add`, nonāk tālāk OpenSSH paša aģentā aiz tā, tāpēc viens aģents apkalpo abas, un jūs ierakstāt atslēgas paroles frāzi vienu reizi katrā pieteikšanās reizē.

Ja pirms tam iestatījāt vecāku gcr aģentu, Omarchy to atstāja neskartu. Izvēlieties _Setup > Security > SSH > Switch SSH to TPM_, lai pārietu, un pēc tam atsakieties un vēlreiz piesakieties. Tā izveido šī datora atslēgu, un, ja `~/.ssh/config` sūta ssh uz gcr, tā norāda šo rindu uz TPM aģentu un saglabā veco failu kā `~/.ssh/config.bak`. Palaidiet `ssh-add path/to/private-key` pēc katras pieteikšanās, lai atbloķētu atslēgu, ko gcr mēdza atbloķēt no jūsu atslēgu riņķa.

Ja SSH lietojat 1Password, tā `IdentityAgent` rinda failā `~/.ssh/config` sūta ssh garām šī datora atslēgai, un `omarchy security ssh key` tā saka. Noņemiet šo rindu, lai izmantotu TPM atslēgu, vai saglabājiet abas: `~/.config/systemd/user/ssh-tpm-agent.service.d/10-omarchy.conf` parāda, kā ļaut TPM aģentam sasniegt arī 1Password atslēgas.

## Ugunsmūris

Ugunsmūris pēc noklusējuma ir ieslēgts un bloķē visu ienākošo datplūsmu, ar dažiem izņēmumiem:

| Atļauts iekšā | Kāpēc |
| --- | --- |
| 53317. ports | [LocalSend](https://localsend.org/) failu kopīgošana |
| Multicast DNS (5353. ports) | Ļauj printeriem un citām ierīcēm jūsu tīklā atrast vienai otru. Tas arī paziņo jūsu datora nosaukumu tur. |
| Ping, DHCP un UPnP atklāšana | UFW standarta atļaujas, tostarp adreses iegūšana no jūsu rūtera |
| DNS vaicājumi no Docker konteineriem | Pieņemti tikai Docker tilta adresē (172.17.0.1), datora paša atrisinātājā, no privātajiem adrešu diapazoniem, ko Docker piešķir saviem konteineriem |

Vēl divas lietas ir noslēgtas, kas, iespējams, jums šķita atvērtas:

- **SSH ir izslēgts**, līdz to ieslēdzat ar _Setup > Security > SSH > Allow SSH Logins_, kas autorizē jūsu SSH atslēgu, izslēdz pieteikšanos ar paroli un tikai tad atver 22. portu (ar ātruma ierobežojumu pret brutāla spēka uzbrukumiem). _Stop SSH Logins_ tajā pašā izvēlnē to atkal izslēdz.
- **Docker nevar nejauši atvērt portus pasaulei.** Omarchy izmanto [ufw-docker](https://github.com/chaifeng/ufw-docker) iestatījumu, lai neļautu jūsu konteineriem kļūt pieejamiem no ārpuses.

## No kurienes nāk jūsu programmatūra

Pēc noklusējuma Omarchy paļaujas tikai uz pakotnēm no Arch pašas core/extra/multilib repozitorijiem (Arch Linux ARM repozitorijiem ARM iekārtās) un sava Omarchy Package Repository. Jūs varat instalēt programmatūru no AUR, bet bāzes instalācija to nedara. Tikai dažas izvēles instalācijas, piemēram, trešo pušu pārlūki, velk no AUR.

Omarchy izplatīšanas infrastruktūra (ISO, Omarchy pakotnes, Arch spogulis) tiek mitināta Cloudflare CDN, aiz tā DDoS aizsardzības, kas to uztur pieejamu. Viss ir parakstīts, skatiet [parakstīšanas atslēgas](#signing-keys).

## Jau lietotas iekārtas nodošana tālāk

Ja nododat savu iekārtu kādam citam, jums to nav jāpārinstalē. Palaidiet _Remove > Factory Reset_ Omarchy izvēlnē, ierakstiet `reset`, lai apstiprinātu, ievadiet diska šifrēšanas paroli, ja tiek prasīta, un pārstartējiet.

Tas notīra katru lietotāja kontu un visu mapē `/home`, izmet visas pakotnes un sistēmas izmaiņas, ko esat veikuši kopš instalēšanas, un notīra iekārtas identitāti: tīkla savienojumus, resursdatora atslēgas un visu. Tas, kas atkal palaižas, ir iestatīšanas vednis no pirmās palaišanas, gatavs tās jaunajam īpašniekam ievadīt savu vārdu un paroli, kas arī atbloķē disku, ja tas ir šifrēts.

Trīs lietas, kas jāzina pirms tam:

- Tas darbojas, atjaunojot bāzes [momentuzņēmumu](48-system-snapshots.md), ko uzņem instalētājs, tāpēc tas ir pieejams tikai iekārtās, kas instalētas no Omarchy ISO.
- Rūpnīcas atiestatīšana nav droša dzēšana. Nešifrētā diskā tā izdzēš jūsu failus, bet šifrētā diskā tā maina paroli, nepāršifrējot to, kas tur bija. Ja dati bija sensitīvi, izmantojiet diska ražotāja drošās dzēšanas procedūru pirms pārinstalēšanas un iekārtas nodošanas tālāk.
- Ja ieslēdzāt Secure Boot, [izslēdziet to](#turn-off-secure-boot) pirms atiestatīšanas. Iekārta, kas Secure Boot dēļ tika pārvietota uz systemd-boot, atgriežas pie sava sākotnējā palaišanas ielādētāja, tāpēc tās nākamais īpašnieks Secure Boot iestata no sākuma.

## Parakstīšanas atslēgas

Katrs Omarchy ISO un pakotne ir parakstīta, tāpēc varat pārbaudīt, ka tas, ko lejupielādējāt, ir tas, ko Omarchy publicēja. Publiskā atslēga visiem ISO parakstiem un Omarchy repozitorija pakotnēm ir `40DFB630FF42BCFFB047046CF0134EE680CAC571` ([pārbaudiet openpgp.org](https://keys.openpgp.org/search?q=pkgs%40omarchy.org)). Pakotne `omarchy/omarchy-keyring` to arī satur, un tā ir veids, kā jebkura turpmāka atslēgas maiņa sasniedz jūsu iekārtu.

Parakstu jebkuram ISO laidienam varat atrast, pievienojot tā URL `.sig`, piemēram, `https://iso.omarchy.org/omarchy-x.x.x-x86.iso.sig`, `https://iso.omarchy.org/omarchy-x.x.x-aarch64.iso.sig` vai `https://iso.omarchy.org/omarchy-x.x.x-snapdragon.iso.sig`. Ķīnas izdevuma ISO sākas ar `omarchy-cn`, piemēram, `https://iso.omarchy.cn/omarchy-cn-x.x.x-x86.iso.sig`.

## Secure Boot

Secure Boot liek jūsu datoram pārbaudīt, ka palaišanas ielādētājs (mazā programma, kas palaiž Omarchy) un kodols ir parakstīti pirms to palaišanas, tāpēc palaišanas laikā nevar ielādēties nekas viltots. Ikdienas lietošanai tas jums nav vajadzīgs, bet dažām spēlēm gan, piemēram, [Fortnite](23-gaming.md#fortnite).

Tas darbojas lielākajā daļā Intel un AMD datoru un UEFI ARM64 iekārtās ar TPM 2.0, ARM SMMU un parakstīto ARM64 kodolu (`linux-omarchy-efi-signed`, piemēram, atbalstītos Snapdragon klēpjdatoros). Tas nav pieejams Mac datoros, Raspberry Pi, Steam Deck, HP ZBook Ultra G3a 16 vai ARM iekārtās bez TPM 2.0 vai UEFI Secure Boot atslēgu pārvaldības. ZBook ierīcei nepieciešams miega apvedrisinājums, kas konfliktē ar Secure Boot.

Vienkāršākais veids, kā to iestatīt, ir _Setup > Security > Secure Boot_ Omarchy izvēlnē (`Super + Space`), kas jums palīdz veikt iestatīšanu un atkal atveras pēc katras pārstartēšanas. Ja izvēlnes vienuma tur nav, Secure Boot šajā instalācijā nav pieejams. Tālāk aprakstītie soļi ir tas pats, kas darīts ar roku. MSI platēs pārbaudiet arī aparātprogrammatūras priekšiestatījumu [Secure Boot ieslēgšanas](#turn-on-secure-boot) 4. solī.

Vairāki soļi notiek jūsu UEFI iestatījumos, aparātprogrammatūras iestatīšanas ekrānā, ko agrāk sauca par BIOS. `systemctl reboot --firmware-setup` pārstartē tieši tajā.

### Pirms sākat

Ziniet, no kā atsakāties:

- Hibernācija nedarbojas, kamēr Secure Boot ir ieslēgts.
- Dažus vecākus momentuzņēmumus nevar atjaunot.

Pēc tam pārbaudiet katru no šiem:

- **Windows ar BitLocker?** [Apturiet BitLocker](#windows-and-bitlocker), pirms maināt jebko savos UEFI iestatījumos.
- **Vai ir atjaunināts?** Palaidiet `omarchy update` un pārstartējiet, ja tas to prasa.
- **Vai TPM 2.0 un IOMMU ir ieslēgti?** Savos UEFI iestatījumos ieslēdziet **TPM 2.0**, drošības mikroshēmu jūsu datorā (bieži sauktu par Intel PTT vai AMD fTPM), un **IOMMU**, kas norobežo to, kam ierīces var piekļūt atmiņā (Intel VT-d vai AMD-Vi).
- **Vai varat notīrīt Secure Boot atslēgas?** Jūsu UEFI iestatījumiem ir jāļauj to darīt. Daži klēpjdatori, piemēram, daudzi Razer Blade, to neļauj un pagaidām nevar izmantot Secure Boot.
- **Vēl izmantojat Limine ar MBR disku?** Pirms Omarchy var pārslēgties uz systemd-boot Secure Boot vajadzībām, diskam, kurā atrodas jūsu EFI sistēmas nodalījums, ir jāizmanto GPT. Pārslēgšanās apstājas pirms izmaiņu veikšanas, ja atrod MBR (`dos`).
- **Kurš palaišanas ielādētājs?** Palaidiet `omarchy boot backend`. Ja tas saka `limine`, jums jāizmanto izvēlne, nevis tālāk aprakstītie soļi, jo tā vispirms pārvieto jūsu datoru uz systemd-boot, palaišanas ielādētāju, kas vajadzīgs Secure Boot. Tas prasa divas pārstartēšanas un to nevar atsaukt. Pārvietošana izdzēš jūsu vecākos momentuzņēmumus, un Windows var pazust no palaišanas izvēlnes, tāpēc pirms sākat pārliecinieties, ka jūsu datora paša palaišanas izvēlne var palaist Windows.

### Secure Boot ieslēgšana

1. Pārbaudiet, vai jūsu dators ir gatavs.

   ```bash
   sudo omarchy boot secure --check
   ```

   Ja tas neko neizdrukā, esat gatavs. Ja tas ziņo par problēmu, novērsiet to (skatiet [Problēmu novēršanu](#troubleshooting)) un palaidiet pārbaudi vēlreiz.

2. Ja jau esat iestatījis Omarchy Secure Boot un paturējis tā atslēgas vai pārvaldāt savas atslēgas ar `sbctl`, pārejiet pie 3. soļa. Ja paļaujaties uz citām pielāgotām Secure Boot atslēgām, apstājieties šeit un sazinieties ar to, kurš šīs atslēgas pārvalda. To notīrīšana var neļaut citai operētājsistēmai palaisties. Pretējā gadījumā pārstartējiet UEFI iestatījumos ar `systemctl reboot --firmware-setup`, notīriet visas Secure Boot atslēgas, kā parādīts tabulā zemāk, un pēc tam saglabājiet un izejiet.

3. Atgriežoties Omarchy, reģistrējiet Secure Boot atslēgas:

   ```bash
   sudo omarchy boot secure enable
   ```

   Snapdragon X2 HP OmniBook Ultra 14 ierīcē pārstartējiet tieši UEFI iestatījumos ar `systemctl reboot --firmware-setup` un pirms Omarchy palaišanas iestatiet **Secure Boot** uz **Enabled**. Pirmajā palaišanas reizē tūlīt pēc **Clear All Secure Boot Keys** HP aparātprogrammatūra var vienreiz iznīcināt tikko reģistrētās atslēgas (pat ievadot UEFI tieši); ja UEFI joprojām rāda **Platform Key: Not Enrolled**, izejiet nesaglabājot, reģistrējiet vēlreiz un pēc tam iespējojiet **Secure Boot** UEFI. Citos modeļos pārstartējiet kā parasti.

4. Lielākā daļa datoru pēc tam Secure Boot ieslēdz paši. Ja jūsu dators to nedara, ieslēdziet to savos UEFI iestatījumos. ASUS platēs iestatiet arī **OS Type** uz **Windows UEFI Mode**.

   MSI platēs, ja jūsu UEFI iestatījumiem ir opcija **Secure Boot Preset**, pārliecinieties, ka tā ir iestatīta uz **Maximum Security**, pat ja Secure Boot ieslēdzās automātiski. Dariet to pirms BitLocker atsākšanas, ja to apturējāt. **Hardware/OS Compatibility** priekšiestatījums var atļaut palaišanas komponentus, kas neiztur paraksta pārbaudes.

5. Pārbaudiet, ka tas darbojas. Katrai rindai vajadzētu teikt `PASS`:

   ```bash
   sudo omarchy boot secure status
   ```

6. Ja apturējāt BitLocker, palaižiet Windows un [ieslēdziet to atpakaļ](#windows-and-bitlocker).

### Secure Boot atslēgu notīrīšana

Izvēlieties opciju, kas notīra **visas** atslēgas. Neizvēlieties **Restore Factory Keys**, **Reset All Keys** vai **Reset BIOS Defaults**. Izvēlņu nosaukumi dažādos modeļos atšķiras, tāpēc pārbaudiet sava datora rokasgrāmatu, ja nevarat to atrast.

| Zīmols | Kur to atrast |
|---|---|
| **Dell / Alienware** | _Boot Configuration > Secure Boot > Expert Key Management_: iespējojiet **Custom Mode**, pēc tam **Delete All Keys**. Atstājiet Custom Mode ieslēgtu. Modeļos ar InsydeH2O _Security_ izvēlni (piemēram, XPS 13 DX13260) iestatiet **Secure Boot** uz **Enabled**, **Select Secure Mode** uz **Audit Mode**, pēc tam sadaļā _Expert Key Management_ iespējojiet **Custom Mode** un iestatiet **Delete all Keys** uz **YES**; pieņemiet jebkuru apstiprinājuma kodu, kas parādīts pārstartēšanas laikā. Skatiet [Problēmu novēršanu](#troubleshooting). Ja pēc tam galda datorā ar grafikas karti ekrāns palaišanas laikā paliek melns, pievienojiet monitoru mātesplatei. |
| **Lenovo / ThinkPad** | _Security > Secure Boot_: **Clear All Secure Boot Keys**. Dažos modeļos **Reset to Setup Mode** tās visas nenotīra. |
| **ASUS** | _Boot > Secure Boot_: iestatiet **Secure Boot Mode** uz **Custom**, pēc tam _Key Management > Clear Secure Boot Keys_. |
| **MSI** | _Settings > Security > Secure Boot_: iestatiet **Secure Boot Mode** uz **Custom**, izslēdziet **Provision Factory Default Keys**, pēc tam _Key Management > Delete All Secure Boot Variables_. |
| **Gigabyte / AORUS** | _Boot > Secure Boot_: iestatiet **Secure Boot Mode** uz **Custom**, pēc tam _Key Management > Reset to Setup Mode_. Atbildiet nē, ja tas piedāvā **Reset without saving**. |
| **ASRock** | _Security > Secure Boot_: iestatiet **Secure Boot Mode** uz **Custom**, pēc tam _Key Management > Clear Secure Boot Keys_. |
| **HP / OMEN** | _Security > Secure Boot Configuration_ (vai _Boot Options_ OmniBook ierīcē): **Clear All Secure Boot Keys**, pēc tam apstipriniet pārstartēšanas laikā. |
| **Framework** | _Security > Secure Boot > Erase all Secure Boot Settings_. Atstājiet **Enforce Secure Boot** ieslēgtu. |

### Windows un BitLocker

BitLocker ir Windows diska šifrēšana, un tā var pieprasīt savu atkopšanas atslēgu, kad mainās palaišanas iestatījums. Tāpēc, ja izmantojat arī Windows ar BitLocker, apturiet to, kamēr iestatāt Secure Boot. (Šeit pietiek ar apturēšanu. Omarchy instalēšana blakus Windows ir cita lieta: tam BitLocker ir [pilnībā jāizslēdz](04-dual-boot-install.md#bitlocker).)

Vispirms saglabājiet savu 48 ciparu atkopšanas atslēgu kaut kur citur, nevis šajā datorā. Pēc tam, pirms maināt jebkurus UEFI iestatījumus, atveriet termināli kā administrators Windows un palaidiet:

```powershell
manage-bde -protectors -disable C: -RebootCount 0
```

Kad esat gatavs atkal ieslēgt BitLocker, palaidiet Windows no sava datora paša palaišanas izvēlnes un palaidiet šo administratora terminālī.

```powershell
manage-bde -protectors -enable C:
```

### Secure Boot izslēgšana

1. Ja izmantojat Windows ar BitLocker, vispirms [apturiet to](#windows-and-bitlocker).
2. Pārstartējiet UEFI iestatījumos ar `systemctl reboot --firmware-setup` un iestatiet **Secure Boot** uz **Disabled**.
3. Atgriežoties Omarchy, palaidiet:

   ```bash
   sudo omarchy boot secure disable
   ```

4. Ja apturējāt BitLocker, palaižiet Windows un [ieslēdziet to atpakaļ](#windows-and-bitlocker).

### Problēmu novēršana

| Problēma | Labojums |
|---|---|
| Pārbaude piemin DKMS moduļus | DKMS moduļi ir draiveri, ko jūsu dators uzbūvēja pats, un Secure Boot tos nevar ielādēt. Noņemiet `-dkms` pakotni, ko tā nosauc, un tās atlikušo mapi mapē `/var/lib/dkms` vai aizstājiet to ar Omarchy parakstīto versiju, piemēram, `linux-omarchy-nvidia-open` vietā `nvidia-open-dkms`. Xbox kontrolieriem palaidiet `omarchy install gaming xbox-controllers`. Parakstītiem draiveriem nepieciešams, lai `linux-omarchy` būtu jūsu vienīgais kodols un netiktu atturēts no atjauninājumiem. |
| Trūkst TPM 2.0 | Ieslēdziet **TPM 2.0** (Intel PTT vai AMD fTPM) savos UEFI iestatījumos. Ja ir PCR bankas iestatījums, izvēlieties **SHA-256**. |
| IOMMU nav pieejams | Ieslēdziet **Intel VT-d** vai **AMD-Vi** savos UEFI iestatījumos. |
| `iommu.passthrough=0 missing or overridden` | Palaidiet `sudo omarchy boot rebuild` un pārstartējiet. |
| `immutable` atslēgas kļūda reģistrēšanas laikā | Jūsu aparātprogrammatūra, iespējams, notīrīja tikai vienu atslēgu. Ja iestatāt ar jaunām atslēgām, izmantojiet opciju, kas notīra **visas** Secure Boot atslēgas. |
| Iestatīšana turpina prasīt notīrīt atslēgas, vai UEFI piedāvā tikai **Audit Mode** | Skartajā Dell aparātprogrammatūrā notīriet visas Secure Boot atslēgas un izvēlieties **Audit Mode** UEFI. XPS 13 DX13260 InsydeH2O aparātprogrammatūrā (cilnē _Security_) iestatiet **Secure Boot** uz **Enabled**, **Select Secure Mode** uz **Audit Mode**, pēc tam sadaļā _Expert Key Management_ iestatiet **Custom Mode** uz **Enabled** un **Delete all Keys** uz **YES**, un pieņemiet apstiprinājuma kodu, kas parādīts pārstartēšanas laikā. Secure Boot piemērošana paliek izslēgta, kamēr aparātprogrammatūra ir Audit Mode režīmā. Palaidiet Omarchy un atveriet _Setup > Security > Secure Boot_. Izvēlieties **Re-enroll Secure Boot keys**, ja tas tiek piedāvāts, pēc tam apstipriniet **Enable Secure Boot now?** un sekojiet vedņa norādījumiem par pārstartēšanu. |
| `SecureBoot=0` pēc pārstartēšanas | Ieslēdziet **Secure Boot** savos UEFI iestatījumos. ASUS platēs iestatiet arī **OS Type** uz **Windows UEFI Mode**. |
| `extra signature` kļūda | Cits rīks, piemēram, `sbctl sign`, atkārtoti parakstīja Omarchy palaišanas failus. Palaidiet `sudo omarchy boot secure status` un izmantojiet `sudo sbctl remove-file <path>` katram ceļam, kas norādīts rindā `sbctl tracking`. Ja kļūda nosauc kodolu, pārinstalējiet to ar `sudo pacman -S linux-omarchy`. Ja tā nosauc ielādētāju, palaidiet `sudo pacman -S systemd-boot-omarchy-signed`. Pēc tam palaidiet `sudo omarchy boot rebuild`. Neizmantojiet `sbctl sign` Omarchy failiem. |
| Rūpnīcas atiestatīšana vai momentuzņēmuma atjaunošana atsakās darboties | Vispirms [izslēdziet Secure Boot](#turn-off-secure-boot). |
