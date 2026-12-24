# Drošība

Omarchy drošību uztver ārkārtīgi nopietni. Šai ir jābūt operētājsistēmai, ko varat izmantot, lai veiktu _Īstu Darbu_ _Īstā Pasaulē_, kur klēpjdatora pazaudēšana nevar izvērsties par drošības ārkārtas situāciju. Uzreiz pēc instalēšanas, un jums nekas nav jāiestata:

- **Pašreizējais Omarchy ISO šifrē jūsu sistēmu un failus.** Tas izmanto LUKS, standarta Linux diska šifrēšanu. Jūsu diska parole aizsargā jūsu failus, ja jūsu dators tiek pazaudēts vai nozagts. Vecākas instalācijas, iespējams, tika iestatītas bez šifrēšanas.
- **Ugunsmūris ir ieslēgts.** Visa ienākošā datplūsma ir bloķēta, izņemot to mazumiņu, kas vajadzīgs mājas tīklam. Skatiet [ugunsmūri](#the-firewall).
- **Drošības labojumi pienāk ātri.** Arch, izplatījums, uz kura būvēts Omarchy, ir nepārtraukti atjaunināms izplatījums, tāpēc jebkuras ievainojamības labojums ir pieejams, tiklīdz tas ir sapakots. Palaidiet `omarchy update`, un tas jums ir.
- **Jūsu programmatūra nāk no īsa avotu saraksta.** Skatiet [no kurienes nāk jūsu programmatūra](#where-your-software-comes-from).

Pārējā šīs nodaļas daļa ir par to, ko varat mainīt: jūsu paroles, kad iekārta tās prasa, kā nodot iekārtu tālāk un Secure Boot. Par pirksta nospieduma un FIDO2 pieteikšanos skatiet [aparatūras autentifikāciju](38-hardware-authentication.md).

## Paroļu maiņa

Šifrētai instalācijai ir divas paroles: viena atbloķē disku palaišanas laikā, otra ir paredzēta pieteikšanai un `sudo`. Iestatīšana padara tās vienādas, un _Update > Password_ Omarchy izvēlnē (`Super + Space`) maina abas kopā, tāpēc tās paliek vienādas. Tā prasa pašreizējo diska paroli, pēc tam jauno, nomaina diska paroli un pēc tam iestata jūsu pieteikšanās paroli, lai tā sakristu.

- Iekārtā bez diska šifrēšanas tā maina tikai jūsu pieteikšanās paroli.
- Ja maiņa tiek pārtraukta, palaidiet _Update > Password_ vēlreiz. Tā prasa paroli, kas tagad atbloķē disku, pabeidz maiņu un iestata jūsu pieteikšanās paroli uz to.
- Lai mainītu cita šifrēta diska paroli, palaidiet `omarchy drive password` terminālī.

## Sudo bez paroles

Dažreiz vēlaties, lai `sudo` beigtu prasīt paroli, visbiežāk tad, kad AI agents jūsu vietā veic garu sistēmas darbu posmu. _Setup > Security > Passwordless Sudo_ to ieslēdz, un tas paliek ieslēgts, arī pēc pārstartēšanas, līdz to izslēdzat. Visu šo laiku augšējā joslā blakus pārējiem indikatoriem atrodas sarkana brīdinājuma ikona. Noklikšķiniet uz tās vai palaidiet komandu vēlreiz, lai izslēgtu sudo bez paroles. Terminālī tā ir `omarchy security passwordless sudo`.

Ja komanda ziņo par autorizācijas vai sakārtošanas kļūdu, atrisiniet to, pirms mēģināt vēlreiz: kļūda nenozīmē, ka sudo bez paroles ir izslēgts.

Esiet skaidri apzināti attiecībā uz šo: kamēr tas ir ieslēgts, jebkas, kas darbojas ar jūsu lietotāju, var darīt jebko kā root, neprasot paroli. Tas ir viss mērķis, un tas ir arī viss risks.

## Diska bloķēšana

Datorā ar TPM 2.0 drošības mikroshēmu _Setup > Security > Disk Lock_ piesaista jūsu šifrēto disku šim datoram. Jūs joprojām palaišanas laikā ierakstāt to pašu diska paroli, bet tā darbojas tikai kopā ar mikroshēmu, tāpēc kāds, kurš izņem disku vai to nokopē, nevar to atvērt tikai ar paroli. Jauna instalācija parasti to ieslēdz pati, kad dators to atbalsta, bet atstāj to izslēgtu šifrētā diskā, ko pats esat sagatavojis.

Ieslēdzot to, jūs saņemat atkopšanas atslēgu, ja vien diskam tādas vēl nav. Saglabājiet to savā paroļu pārvaldniekā: tā atver disku, ja mikroshēma jebkad tiek atiestatīta vai nomainīta. Izvēlieties Disk Lock vēlreiz, lai to izslēgtu, kas jums jāizdara pirms diska pārvietošanas uz citu datoru vai mātesplates nomaiņas. Terminālī to pašu dara `omarchy security tpm`.

## Pieteikšanās bez paroles

Dažām iekārtām jāpalaižas bez neviena līdzās, kas ierakstītu diska paroli: attālinātai iekārtai, mājas serverim vai iekārtai, ko esat nodevis agentam. _Setup > Security > Passwordless Login_ ievieto atslēgu, kas atbloķē disku, palaišanas attēlā, tāpēc iekārta palaižas tieši līdz jūsu darbvirsmai. Pamodināšana no miega režīma arī beidz prasīt jūsu paroli. Tas paliek ieslēgts, ar sarkanu brīdinājuma ikonu augšējā joslā, līdz noklikšķināt uz tās ikonas vai palaidiet to vēlreiz, lai to izslēgtu, kas noņem atslēgu no diska.

Kamēr tas ir ieslēgts, šifrēšana vairs neaizsargā iekārtu pret kādu, kurš to paņem: atslēga ceļo tai līdzi. Ieslēdziet to tikai uz tik ilgu laiku, cik jums to vajag. (Par šādu iekārtu instalēšanu bez tiešas piekļuves skatiet [instalēšanu bez uzraudzības](06-unattended-installs.md).)

## SSH atslēgas

Katram datoram ar TPM, drošības mikroshēmu, kas iebūvēta lielākajā daļā klēpjdatoru kopš 2016. gada, var būt sava SSH atslēga, kas piesaistīta šai mikroshēmai. Nekas slepens nekad netiek kopēts starp jūsu datoriem, un klēpjdatora pazaudēšana nozīmē vienas atslēgas noņemšanu. Palaidiet `omarchy security ssh key`, lai redzētu šī datora publisko atslēgu. Pirmajā reizē tā izveido vienu.

Atslēga darbojas bez paroles frāzes vai uzvednes, un tās fails ir nederīgs jebkurā citā iekārtā, tāpēc to nevar nokopēt un izmantot citur. Programma, kas darbojas kā jūs šajā datorā, joprojām var to izmantot, kamēr tā darbojas. TPM atslēgas ir ECDSA, nevis Ed25519, ko pieņem gan GitHub, gan OpenSSH.

Dators bez TPM, piemēram, Apple Silicon Mac, no Omarchy atslēgu nesaņem. Atvediet savu, ar paroles frāzi.

Lai izmantotu atslēgu starp saviem datoriem, pierakstieties ar `gh auth login`, lai SSH izvēlnē parādītu Publish un Revoke.

1. Katrā datorā izvēlieties _Setup > Security > SSH > Publish SSH Key to GitHub_ vai palaidiet `omarchy security ssh publish`. Tā izveido atslēgu, ja tādas vēl nav, nokopē to un atver GitHub lapu tās pievienošanai. Nosauciet to ar datora nosaukumu, lai varētu tos atšķirt. Tas arī ļauj jums veikt `git push` caur SSH.
2. Datorā, kurā vēlaties pieteikties, izvēlieties _Setup > Security > SSH > Allow SSH Logins_ un izvēlieties paņemt savas atslēgas no GitHub.
3. Kad pievienojat vai norakstāt datoru, izvēlieties _Setup > Security > SSH > Sync SSH Keys from GitHub_ (vai palaidiet `omarchy security ssh sync`) tajos datoros, kuros piesakāties. Tā pievieno kopš tā laika publicētās atslēgas un noņem tās, ko esat izdzēsis no GitHub. Atslēgas, ko pievienojāt ar roku, tiek atstātas mierā. Katrs konts tiek piesaistīts tā GitHub konta ID, tāpēc, ja kāds cits jebkad pārņem jūsu lietotājvārdu, sinhronizācija atsakās, nevis ielaiž viņu atslēgas. Pēc sava konta pārdēvēšanas sinhronizējiet jauno nosaukumu.

Lai norakstītu datoru vai nogrieztu tādu, ko esat pazaudējis, izvēlieties _Setup > Security > SSH > Revoke SSH Key on GitHub_ (vai palaidiet `omarchy security ssh revoke`). Tā atver jūsu atslēgu GitHub lapu un parāda šī datora pirksta nospiedumu, lai varētu izdzēst pareizo, un pēc tam sinhronizējiet, kā aprakstīts 3. solī. Ja izdzēšat pēdējo atslēgu savā GitHub kontā, sinhronizācija atsakās, nevis izslēdz jūs ārā, tāpēc noņemiet tās `github:` rindu no `~/.ssh/authorized_keys` ar roku.

Ja katrai atslēgai sinhronizētā kontā jau ir lokāli SSH ierobežojumi, sinhronizācija ieraksta tā GitHub konta ID `# omarchy-ssh-sync` komentārā `~/.ssh/authorized_keys` failā. Noņemiet šo komentāru, lai apturētu sinhronizāciju, vienlaikus saglabājot savas ierobežotās atslēgas.

GitHub noņem atslēgas, kas ar to nav izmantotas gadu. Dators, kas piesakās tikai jūsu citos datoros, šādā veidā pazudīs, un nākamā sinhronizācija noņems tā piekļuvi.

## SSH agents

Datorā ar TPM Omarchy uzreiz pēc instalēšanas palaiž SSH agentu: TPM agentu, kas glabā šī datora atslēgu. Citas atslēgas, ko pievienojat ar `ssh-add`, nonāk tālāk OpenSSH paša agentā aiz tā, tāpēc viens agents apkalpo abus, un jūs ierakstāt atslēgas paroles frāzi vienu reizi katrā pieteikšanās reizē.

Ja iepriekš iestatījāt vecāko gcr agentu, Omarchy to atstāja mierā. Izvēlieties _Setup > Security > SSH > Switch SSH to TPM_, lai pārietu, pēc tam izrakstieties un pierakstieties atpakaļ. Tas izveido šī datora atslēgu, un, ja `~/.ssh/config` sūta ssh uz gcr, tas norāda šo rindu uz TPM agentu un saglabā veco failu kā `~/.ssh/config.bak`. Pēc katras pieteikšanās palaidiet `ssh-add path/to/private-key`, lai atbloķētu atslēgu, ko gcr mēdza atbloķēt no jūsu atslēgu saišķa.

Ja SSH vajadzībām izmantojat 1Password, tā `IdentityAgent` rinda `~/.ssh/config` failā sūta ssh garām šī datora atslēgai, un `omarchy security ssh key` par to paziņo. Noņemiet šo rindu, lai izmantotu TPM atslēgu, vai saglabājiet abas: `~/.config/systemd/user/ssh-tpm-agent.service.d/10-omarchy.conf` parāda, kā ļaut TPM agentam piekļūt arī 1Password atslēgām.

## Ugunsmūris

Ugunsmūris pēc noklusējuma ir ieslēgts un bloķē visu ienākošo datplūsmu, ar dažiem izņēmumiem:

| Atļauts ienākt | Kāpēc |
| --- | --- |
| Ports 53317 | [LocalSend](https://localsend.org/) failu kopīgošana |
| Daudzraides DNS (ports 5353) | Ļauj printeriem un citām ierīcēm jūsu tīklā atrast vienai otru. Tas tur arī paziņo jūsu datora nosaukumu. |
| Ping, DHCP un UPnP atklāšana | UFW standarta atļaujas, tostarp adreses iegūšana no jūsu maršrutētāja |
| DNS vaicājumi no Docker konteineriem | Pieņemti tikai Docker tilta adresē (172.17.0.1), datora paša atrisinātājā, no privātajiem adrešu diapazoniem, ko Docker piešķir saviem konteineriem |

Vēl divas lietas ir noslēgtas, kuras jūs varētu gaidīt atvērtas:

- **SSH ir izslēgts**, līdz to ieslēdzat caur _Setup > Security > SSH > Allow SSH Logins_, kas autorizē jūsu SSH atslēgu, izslēdz pieteikšanos ar paroli un tikai pēc tam atver portu 22 (ar ātruma ierobežojumu pret brutāla spēka uzbrukumiem). _Stop SSH Logins_ tajā pašā izvēlnē to atkal izslēdz.
- **Docker nevar nejauši atvērt portus pasaulei.** Omarchy izmanto [ufw-docker](https://github.com/chaifeng/ufw-docker) iestatījumu, lai jūsu konteineri netiktu atklāti.

## No kurienes nāk jūsu programmatūra

Pēc noklusējuma Omarchy paļaujas tikai uz pakotnēm no Arch paša core/extra/multilib repozitorijiem (Arch Linux ARM repozitorijiem ARM iekārtās) un sava Omarchy Package Repository. Jūs varat instalēt programmatūru no AUR, bet pamata instalācija to nedara. Tikai dažas izvēles instalācijas, piemēram, trešo pušu pārlūkprogrammas, velk no AUR.

Omarchy izplatīšanas infrastruktūra (ISO, Omarchy pakotnes, Arch spogulis) tiek mitināta Cloudflare CDN, aiz tā DDoS aizsardzības, kas to uztur pieejamu. Viss ir parakstīts, skatiet [parakstīšanas atslēgas](#signing-keys).

## Jau lietotas iekārtas nodošana tālāk

Ja nododat savu iekārtu kādam citam, jums tā nav jāpārinstalē. Palaidiet _Remove > Factory Reset_ Omarchy izvēlnē, ierakstiet `reset`, lai apstiprinātu, ievadiet sava diska šifrēšanas paroli, ja tiek prasīts, un pārstartējiet.

Tas noslauka katru lietotāja kontu un visu `/home` mapē, atmet visas pakotnes un sistēmas izmaiņas, ko esat veicis kopš instalēšanas, un notīra iekārtas identitāti: tīkla savienojumus, resursdatora atslēgas un visu pārējo. Kas atkal palaižas, ir iestatīšanas vednis no pirmās palaišanas, gatavs tās jaunajam īpašniekam ievadīt savu vārdu un paroli, kas arī atbloķē disku, ja tas ir šifrēts.

Trīs lietas, kas jāzina iepriekš:

- Tas darbojas, atjaunojot bāzes [momentuzņēmumu](48-system-snapshots.md), ko izveido instalētājs, tāpēc tas ir pieejams tikai iekārtās, kas instalētas no Omarchy ISO.
- Rūpnīcas iestatījumu atiestatīšana nav droša dzēšana. Nešifrētā diskā tā izdzēš jūsu failus, un šifrētā diskā tā nomaina paroli, nepāršifrējot to, kas tur bija. Ja dati bija sensitīvi, pirms pārinstalēšanas un iekārtas nodošanas izmantojiet diska ražotāja drošās dzēšanas procedūru.
- Ja ieslēdzāt Secure Boot, [izslēdziet to](#turn-off-secure-boot) pirms atiestatīšanas. Iekārta, kas Secure Boot dēļ tika pārvietota uz systemd-boot, atgriežas pie sava sākotnējā sāknēšanas ielādētāja, tāpēc tās nākamais īpašnieks iestata Secure Boot no sākuma.

## Parakstīšanas atslēgas

Katrs Omarchy ISO un pakotne ir parakstīta, tāpēc varat pārbaudīt, vai lejupielādētais ir tas, ko Omarchy publicēja. Publiskā atslēga visiem ISO parakstiem un Omarchy repozitorija pakotnēm ir `40DFB630FF42BCFFB047046CF0134EE680CAC571` ([pārbaudīt vietnē openpgp.org](https://keys.openpgp.org/search?q=pkgs%40omarchy.org)). `omarchy/omarchy-keyring` pakotne to arī satur, un tā ir veids, kā jebkura turpmāka atslēgas maiņa sasniedz jūsu iekārtu.

Jūs varat atrast parakstu jebkuram ISO laidienam, pievienojot tā URL `.sig`, piemēram, `https://iso.omarchy.org/omarchy-x.x.x-x86.iso.sig`, `https://iso.omarchy.org/omarchy-x.x.x-aarch64.iso.sig` vai `https://iso.omarchy.org/omarchy-x.x.x-snapdragon.iso.sig`. Ķīnas izdevuma ISO sākas ar `omarchy-cn` tā vietā, piemēram, `https://iso.omarchy.cn/omarchy-cn-x.x.x-x86.iso.sig`.

## Secure Boot

Secure Boot liek jūsu datoram pārbaudīt, vai sāknēšanas ielādētājs (mazā programma, kas palaiž Omarchy) un kodols ir parakstīti, pirms tos palaiž, tāpēc nekas viltots nevar ielādēties palaišanas laikā. Jums tas nav vajadzīgs ikdienas lietošanai, bet dažām spēlēm gan ir vajadzīgs, piemēram, [Fortnite](23-gaming.md#fortnite).

Tas darbojas lielākajā daļā Intel un AMD datoru, kā arī UEFI ARM64 iekārtās ar TPM 2.0, ARM SMMU un parakstītu ARM64 kodolu (`linux-omarchy-efi-signed`, piemēram, atbalstītos Snapdragon klēpjdatoros). Tas nav pieejams Mac datoros, Raspberry Pi, Steam Deck, HP ZBook Ultra G3a 16 vai ARM iekārtās bez TPM 2.0 vai UEFI Secure Boot atslēgu pārvaldības. ZBook ir vajadzīgs miega režīma apiešanas risinājums, kas konfliktē ar Secure Boot.

Vienkāršākais veids, kā to iestatīt, ir _Setup > Security > Secure Boot_ Omarchy izvēlnē (`Super + Space`), kas jūs ved cauri iestatīšanai un atkal atveras pēc katras pārstartēšanas. Ja šī izvēlnes vienuma tur nav, Secure Boot šajā instalācijā nav pieejams. Tālāk aprakstītie soļi ir tas pats, kas izdarīts ar roku. MSI platēs pārbaudiet arī aparātprogrammatūras priekšielādēto iestatījumu 4. solī sadaļā [Secure Boot ieslēgšana](#turn-on-secure-boot).

Vairāki soļi notiek jūsu UEFI iestatījumos, aparātprogrammatūras iestatīšanas ekrānā, ko agrāk sauca par BIOS. `systemctl reboot --firmware-setup` pārstartē tieši tajā.

### Pirms sākat

Ziniet, no kā jūs atsakāties:

- Hibernācija nedarbojas, kamēr Secure Boot ir ieslēgts.
- Dažus vecākus momentuzņēmumus nevar atjaunot.

Pēc tam pārbaudiet katru no šiem:

- **Windows ar BitLocker?** [Apturiet BitLocker](#windows-and-bitlocker), pirms maināt ko UEFI iestatījumos.
- **Vai viss ir atjaunināts?** Palaidiet `omarchy update` un pārstartējiet, ja tas to prasa.
- **Vai TPM 2.0 un IOMMU ir ieslēgti?** Savos UEFI iestatījumos ieslēdziet **TPM 2.0**, drošības mikroshēmu jūsu datorā (bieži sauktu par Intel PTT vai AMD fTPM), un **IOMMU**, kas norobežo to, ko ierīces var sasniegt atmiņā (Intel VT-d vai AMD-Vi).
- **Vai varat notīrīt Secure Boot atslēgas?** Jūsu UEFI iestatījumiem tas jāļauj. Daži klēpjdatori, piemēram, daudzi Razer Blade, to neļauj un pagaidām nevar izmantot Secure Boot.
- **Joprojām izmantojat Limine ar MBR disku?** Pirms Omarchy var pārslēgties uz systemd-boot Secure Boot vajadzībām, diskam, kurā atrodas jūsu EFI sistēmas nodalījums, jāizmanto GPT. Pārslēgšanās apstājas, pirms veikt izmaiņas, ja tā atrod MBR (`dos`).
- **Kurš sāknēšanas ielādētājs?** Palaidiet `omarchy boot backend`. Ja tas saka `limine`, jums jāizmanto izvēlne, nevis tālāk aprakstītie soļi, jo tā vispirms pārvieto jūsu datoru uz systemd-boot, sāknēšanas ielādētāju, kas vajadzīgs Secure Boot. Tas prasa divas pārstartēšanas un to nevar atsaukt. Pārvietošana izdzēš jūsu vecākos momentuzņēmumus, un Windows var pazust no sāknēšanas izvēlnes, tāpēc pirms sākat pārliecinieties, ka jūsu datora paša sāknēšanas izvēlne var palaist Windows.

### Secure Boot ieslēgšana

1. Pārbaudiet, vai jūsu dators ir gatavs.

   ```bash
   sudo omarchy boot secure --check
   ```

   Ja tas neko neizdrukā, esat gatavs. Ja tas ziņo par problēmu, novērsiet to (skatiet [Problēmu novēršana](#troubleshooting)) un palaidiet pārbaudi vēlreiz.

2. Ja jau esat iestatījis Omarchy Secure Boot un saglabājis tā atslēgas vai pārvaldāt savas atslēgas ar `sbctl`, izlaidiet uz 3. soli. Ja paļaujaties uz citām pielāgotām Secure Boot atslēgām, apstājieties šeit un sazinieties ar to, kurš pārvalda šīs atslēgas. To notīrīšana var neļaut citai operētājsistēmai palaisties. Pretējā gadījumā pārstartējiet savos UEFI iestatījumos ar `systemctl reboot --firmware-setup`, notīriet visas Secure Boot atslēgas, kā parādīts tabulā zemāk, pēc tam saglabājiet un izejiet.

3. Atpakaļ Omarchy sistēmā reģistrējiet Secure Boot atslēgas:

   ```bash
   sudo omarchy boot secure enable
   ```

   Snapdragon X2 HP OmniBook Ultra 14 gadījumā pārstartējiet tieši UEFI iestatījumos ar `systemctl reboot --firmware-setup` un iestatiet **Secure Boot** uz **Enabled**, pirms palaižat Omarchy. Pirmajā palaišanā tūlīt pēc **Clear All Secure Boot Keys** HP aparātprogrammatūra var vienreiz izdzēst tikko reģistrētās atslēgas (pat ievadot UEFI tieši); ja UEFI joprojām rāda **Platform Key: Not Enrolled**, izejiet bez saglabāšanas, reģistrējiet vēlreiz un pēc tam ieslēdziet **Secure Boot** UEFI. Citos modeļos pārstartējiet parasti.

4. Lielākā daļa datoru pēc tam paši ieslēdz Secure Boot. Ja jūsu dators to nedara, ieslēdziet to savos UEFI iestatījumos. ASUS platēs arī iestatiet **OS Type** uz **Windows UEFI Mode**.

   MSI platēs, ja jūsu UEFI iestatījumos ir opcija **Secure Boot Preset**, pārliecinieties, ka tā ir iestatīta uz **Maximum Security**, pat ja Secure Boot ieslēdzās automātiski. Izpildiet to pirms BitLocker atsākšanas, ja to apturējāt. **Hardware/OS Compatibility** priekšielādētais iestatījums var atļaut sāknēšanas komponentus, kas neiztur paraksta pārbaudes.

5. Pārbaudiet, vai tas darbojas. Katrai rindai jāsaka `PASS`:

   ```bash
   sudo omarchy boot secure status
   ```

6. Ja apturējāt BitLocker, palaidiet Windows un [ieslēdziet to atpakaļ](#windows-and-bitlocker).

### Secure Boot atslēgu notīrīšana

Izvēlieties opciju, kas notīra **visas** atslēgas. Neizvēlieties **Restore Factory Keys**, **Reset All Keys** vai **Reset BIOS Defaults**. Izvēlnes nosaukumi dažādos modeļos atšķiras, tāpēc pārbaudiet datora rokasgrāmatu, ja nevarat to atrast.

| Zīmols | Kur to atrast |
|---|---|
| **Dell / Alienware** | _Boot Configuration > Secure Boot > Expert Key Management_: iespējojiet **Custom Mode**, pēc tam **Delete All Keys**. Atstājiet Custom Mode ieslēgtu. Modeļos ar InsydeH2O _Security_ izvēlni (piemēram, XPS 13 DX13260) iestatiet **Secure Boot** uz **Enabled**, **Select Secure Mode** uz **Audit Mode**, pēc tam sadaļā _Expert Key Management_ iespējojiet **Custom Mode** un iestatiet **Delete all Keys** uz **YES**; pieņemiet jebkuru apstiprinājuma kodu, kas tiek parādīts pārstartēšanas laikā. Skatiet [Problēmu novēršana](#troubleshooting). Ja pēc tam palaišanas laikā ekrāns galddatorā ar grafikas karti paliek melns, pievienojiet monitoru mātesplatei tā vietā. |
| **Lenovo / ThinkPad** | _Security > Secure Boot_: **Clear All Secure Boot Keys**. Dažos modeļos **Reset to Setup Mode** tās visas nenotīra. |
| **ASUS** | _Boot > Secure Boot_: iestatiet **Secure Boot Mode** uz **Custom**, pēc tam _Key Management > Clear Secure Boot Keys_. |
| **MSI** | _Settings > Security > Secure Boot_: iestatiet **Secure Boot Mode** uz **Custom**, izslēdziet **Provision Factory Default Keys**, pēc tam _Key Management > Delete All Secure Boot Variables_. |
| **Gigabyte / AORUS** | _Boot > Secure Boot_: iestatiet **Secure Boot Mode** uz **Custom**, pēc tam _Key Management > Reset to Setup Mode_. Atbildiet nē, ja tas piedāvā **Reset without saving**. |
| **ASRock** | _Security > Secure Boot_: iestatiet **Secure Boot Mode** uz **Custom**, pēc tam _Key Management > Clear Secure Boot Keys_. |
| **HP / OMEN** | _Security > Secure Boot Configuration_ (vai _Boot Options_ OmniBook gadījumā): **Clear All Secure Boot Keys**, pēc tam apstipriniet, kad pārstartējat. |
| **Framework** | _Security > Secure Boot > Erase all Secure Boot Settings_. Atstājiet **Enforce Secure Boot** ieslēgtu. |

### Windows un BitLocker

BitLocker ir Windows diska šifrēšana, un tā var pieprasīt savu atkopšanas atslēgu, kad mainās sāknēšanas iestatījums. Tāpēc, ja izmantojat arī Windows ar BitLocker, apturiet to, kamēr iestatāt Secure Boot. (Šeit pietiek ar apturēšanu. Omarchy instalēšana blakus Windows ir citāda: tam BitLocker jābūt [pilnībā izslēgtam](04-dual-boot-install.md#bitlocker).)

Vispirms saglabājiet savu 48 ciparu atkopšanas atslēgu kaut kur citur, nevis šajā datorā. Pēc tam, pirms maināt jebkādus UEFI iestatījumus, atveriet termināli kā administrators Windows sistēmā un palaidiet:

```powershell
manage-bde -protectors -disable C: -RebootCount 0
```

Kad esat gatavs atkal ieslēgt BitLocker, palaidiet Windows no sava datora paša sāknēšanas izvēlnes un palaidiet šo administratora terminālī.

```powershell
manage-bde -protectors -enable C:
```

### Secure Boot izslēgšana

1. Ja izmantojat Windows ar BitLocker, vispirms [apturiet to](#windows-and-bitlocker).
2. Pārstartējiet savos UEFI iestatījumos ar `systemctl reboot --firmware-setup` un iestatiet **Secure Boot** uz **Disabled**.
3. Atpakaļ Omarchy sistēmā palaidiet:

   ```bash
   sudo omarchy boot secure disable
   ```

4. Ja apturējāt BitLocker, palaidiet Windows un [ieslēdziet to atpakaļ](#windows-and-bitlocker).

### Problēmu novēršana

| Problēma | Labojums |
|---|---|
| Pārbaude piemin DKMS moduļus | DKMS moduļi ir draiveri, ko jūsu dators pats izveidoja, un Secure Boot tos nevar ielādēt. Noņemiet `-dkms` pakotni, ko tā nosauc, un tās atlikušo mapi `/var/lib/dkms` mapē, vai aizstājiet to ar Omarchy parakstīto versiju, piemēram, `linux-omarchy-nvidia-open` `nvidia-open-dkms` vietā. Xbox kontrolleriem palaidiet `omarchy install gaming xbox-controllers`. Parakstītiem draiveriem `linux-omarchy` jābūt jūsu vienīgajam kodolam, kas nav aizturēts no atjauninājumiem. |
| Trūkst TPM 2.0 | Ieslēdziet **TPM 2.0** (Intel PTT vai AMD fTPM) savos UEFI iestatījumos. Ja ir PCR bankas iestatījums, izvēlieties **SHA-256**. |
| IOMMU nav pieejams | Ieslēdziet **Intel VT-d** vai **AMD-Vi** savos UEFI iestatījumos. |
| `iommu.passthrough=0 missing or overridden` | Palaidiet `sudo omarchy boot rebuild` un pārstartējiet. |
| `immutable` atslēgas kļūda reģistrēšanas laikā | Jūsu aparātprogrammatūra, iespējams, notīrīja tikai vienu atslēgu. Ja iestatāt ar jaunām atslēgām, izmantojiet opciju, kas notīra **visas** Secure Boot atslēgas. |
| Iestatīšana turpina lūgt notīrīt atslēgas, vai UEFI piedāvā tikai **Audit Mode** | Skartajā Dell aparātprogrammatūrā notīriet visas Secure Boot atslēgas un UEFI izvēlieties **Audit Mode**. XPS 13 DX13260 InsydeH2O aparātprogrammatūrā (_Security_ cilnē) iestatiet **Secure Boot** uz **Enabled**, **Select Secure Mode** uz **Audit Mode**, pēc tam sadaļā _Expert Key Management_ iestatiet **Custom Mode** uz **Enabled** un **Delete all Keys** uz **YES**, un pieņemiet apstiprinājuma kodu, kas tiek parādīts pārstartēšanas laikā. Secure Boot izpilde paliek izslēgta, kamēr aparātprogrammatūra ir Audit Mode režīmā. Palaidiet Omarchy un atveriet _Setup > Security > Secure Boot_. Izvēlieties **Re-enroll Secure Boot keys**, ja tiek piedāvāts, pēc tam apstipriniet **Enable Secure Boot now?** un sekojiet vedņa pārstartēšanas norādījumiem. |
| `SecureBoot=0` pēc pārstartēšanas | Ieslēdziet **Secure Boot** savos UEFI iestatījumos. ASUS platēs arī iestatiet **OS Type** uz **Windows UEFI Mode**. |
| `extra signature` kļūda | Cits rīks, piemēram, `sbctl sign`, pārparakstīja Omarchy sāknēšanas failus. Palaidiet `sudo omarchy boot secure status` un izmantojiet `sudo sbctl remove-file <path>` katram ceļam, kas norādīts `sbctl tracking` rindā. Ja kļūda nosauc kodolu, pārinstalējiet to ar `sudo pacman -S linux-omarchy`. Ja tā nosauc ielādētāju, palaidiet `sudo pacman -S systemd-boot-omarchy-signed`. Pēc tam palaidiet `sudo omarchy boot rebuild`. Neizmantojiet `sbctl sign` Omarchy failiem. |
| Rūpnīcas iestatījumu atiestatīšana vai momentuzņēmuma atjaunošana atsakās darboties | Vispirms [izslēdziet Secure Boot](#turn-off-secure-boot). |
