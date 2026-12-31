# Drošība

Omarchy drošību uztver ārkārtīgi nopietni. Šai ir jābūt operētājsistēmai, ko varat izmantot, lai veiktu _Īstu Darbu_ _Īstajā Pasaulē_, kur klēpjdatora pazaudēšana nevar pārvērsties drošības ārkārtas situācijā. Uzreiz pēc instalēšanas, un jums nekas nav jāiestata:

- **Pašreizējais Omarchy ISO šifrē jūsu sistēmu un failus.** Tas izmanto LUKS, standarta Linux diska šifrēšanu. Jūsu diska parole aizsargā jūsu failus, ja dators tiek pazaudēts vai nozagts. Vecākas instalācijas, iespējams, tika iestatītas bez šifrēšanas.
- **Ugunsmūris ir ieslēgts.** Viss ienākošais trafiks ir bloķēts, izņemot to mazumiņu, kas vajadzīgs mājas tīklam. Skatiet [ugunsmūri](#the-firewall).
- **Drošības labojumi pienāk ātri.** Arch, distributīvs, uz kura būvēts Omarchy, ir mainīgs distributīvs, tāpēc jebkuras ievainojamības labojums ir pieejams, tiklīdz tas ir sapakots. Palaidiet `omarchy update`, un tas jums ir.
- **Jūsu programmatūra nāk no īsa avotu saraksta.** Skatiet [no kurienes nāk jūsu programmatūra](#where-your-software-comes-from).

Šīs nodaļas turpinājums ir par to, ko varat mainīt: jūsu paroles, kad iekārta tās prasa, kā nodot iekārtu tālāk un Secure Boot. Par pirksta nospieduma un FIDO2 pieteikšanos skatiet [aparatūras autentifikāciju](38-hardware-authentication.md).

## Paroļu maiņa

Šifrētai instalācijai ir divas paroles: viena atbloķē disku sāknēšanas laikā, otra ir paredzēta pieteikšanai un `sudo`. Iestatīšana padara tās vienādas, un _Update > Password_ Omarchy izvēlnē (`Super + Space`) maina abas kopā, tāpēc tās paliek vienādas. Tas prasa pašreizējo diska paroli, pēc tam jauno, maina diska paroli un pēc tam iestata jūsu pieteikšanās paroli tā, lai tā sakristu.

- Iekārtā bez diska šifrēšanas tas maina tikai jūsu pieteikšanās paroli.
- Ja maiņa tiek pārtraukta, palaidiet _Update > Password_ vēlreiz. Tas prasa paroli, kas pašlaik atbloķē disku, pabeidz maiņu un iestata jūsu pieteikšanās paroli uz to.
- Lai mainītu cita šifrēta diska paroli, terminālī palaidiet `omarchy drive password`.

## Sudo bez paroles

Dažreiz vēlaties, lai `sudo` beigtu prasīt paroli, visbiežāk tad, kad AI aģents jūsu vietā veic garu sistēmas darba posmu. _Setup > Security > Passwordless Sudo_ to ieslēdz, un tas paliek ieslēgts, arī pēc pārstartēšanas, līdz jūs to izslēdzat. Brīdinājuma ikona, sarkanā krāsā lielākajā daļā tēmu, visu laiku atrodas augšējā joslā blakus citiem indikatoriem. Noklikšķiniet uz tās vai palaidiet komandu vēlreiz, lai izslēgtu sudo bez paroles. No termināļa tā ir `omarchy security passwordless sudo`.

Ja komanda ziņo par autorizācijas vai sakopšanas kļūdu, novērsiet to pirms mēģināt vēlreiz: kļūda nenozīmē, ka sudo bez paroles ir izslēgts.

Esiet skaidri apzināti par šo: kamēr tas ir ieslēgts, jebkas, kas darbojas ar jūsu lietotāju, var darīt jebko kā root, neprasot atļauju. Tieši tāds ir mērķis, un tieši tāds ir arī risks.

## Diska bloķēšana

Datorā ar TPM 2.0 drošības mikroshēmu _Setup > Security > Disk Lock_ saista jūsu šifrēto disku ar šo datoru. Jūs joprojām startēšanas laikā ievadāt to pašu diska paroli, bet tā darbojas tikai kopā ar mikroshēmu, tāpēc kāds, kurš izņem disku vai nokopē to, nevar to atvērt tikai ar paroli. Jauna instalācija parasti to ieslēdz pati, kad dators to atbalsta, bet atstāj izslēgtu uz šifrēta diska, ko sagatavojāt paši.

Ieslēdzot to, jūs saņemat atkopšanas atslēgu, ja vien diskam tādas vēl nav. Saglabājiet to savā paroļu pārvaldniekā: tā atver disku, ja mikroshēma kādreiz tiek atiestatīta vai nomainīta. Izvēlieties Disk Lock vēlreiz, lai to izslēgtu, kas jums jādara pirms diska pārvietošanas uz citu datoru vai mātesplates nomaiņas. Terminālī `omarchy security tpm` dara to pašu.

## Pieteikšanās bez paroles

Dažām iekārtām jāsākas bez neviena klāt, kas ievadītu diska paroli: attālinātai iekārtai, mājas serverim vai tādai, ko esat nodevuši aģentam. _Setup > Security > Passwordless Login_ ievieto atslēgu, kas atbloķē disku, sāknēšanas attēlā, tāpēc iekārta sāknējas tieši uz jūsu darbvirsmu. Pamostoties no miega vai no neaktīva ekrāna, tā arī beidz prasīt jūsu paroli, tāpēc jums to prasa tikai tad, kad paši bloķējāt ekrānu. Tas paliek ieslēgts, ar brīdinājuma ikonu augšējā joslā, līdz noklikšķināt uz šīs ikonas vai palaižat to vēlreiz, lai izslēgtu, kas noņem atslēgu no diska.

Kamēr tas ir ieslēgts, šifrēšana vairs nepasargā iekārtu no kāda, kurš to paņem: atslēga ceļo tai līdzi. Ieslēdziet to tikai uz tik ilgu laiku, cik jums nepieciešams. (Par šādu iekārtu instalēšanu bez uzraudzības skatiet [instalēšanu bez uzraudzības](06-unattended-installs.md).)

## SSH atslēgas

Katram datoram ar TPM, drošības mikroshēmu, kas iebūvēta lielākajā daļā klēpjdatoru kopš 2016. gada, var būt sava SSH atslēga, kas saistīta ar šo mikroshēmu. Nekas slepens nekad netiek kopēts starp jūsu datoriem, un klēpjdatora pazaudēšana nozīmē vienas atslēgas noņemšanu. Palaidiet `omarchy security ssh key`, lai redzētu šī datora publisko atslēgu. Pirmajā reizē tas izveido vienu.

Atslēga darbojas bez paroles frāzes vai uzvednes, un tās fails ir nederīgs jebkurā citā iekārtā, tāpēc to nevar nokopēt un izmantot citur. Programma, kas darbojas ar jūsu lietotāju šajā datorā, joprojām var to izmantot, kamēr tā darbojas. TPM atslēgas ir ECDSA, nevis Ed25519, ko pieņem gan GitHub, gan OpenSSH.

Dators bez TPM, piemēram, Apple Silicon Mac, no Omarchy atslēgu nesaņem. Atvediet savu, ar paroles frāzi.

Lai izmantotu atslēgu starp jūsu datoriem, pierakstieties ar `gh auth login`, lai SSH izvēlnē parādītu Publish un Revoke.

1. Katra datorā izvēlieties _Setup > Security > SSH > Publish Key to GitHub_ vai palaidiet `omarchy security ssh publish`. Tas izveido atslēgu, ja tādas vēl nav, nokopē to un atver GitHub lapu tās pievienošanai. Nosauciet to ar datora nosaukumu, lai varētu tos atšķirt. Tas arī ļauj jums veikt `git push` caur SSH.
2. Datorā, kurā vēlaties pieteikties, izvēlieties _Setup > Security > SSH > Allow Logins_ un izvēlieties paņemt savas atslēgas no GitHub.
3. Kad pievienojat vai norakstāt datoru, izvēlieties _Setup > Security > SSH > Sync Keys from GitHub_ (vai palaidiet `omarchy security ssh sync`) tajos datoros, kuros piesakāties. Tas pievieno kopš tā laika publicētās atslēgas un noņem tās, ko esat izdzēsuši no GitHub. Atslēgas, ko pievienojāt ar roku, tiek atstātas mierā. Katrs konts ir piesaistīts savam GitHub konta ID, tāpēc, ja kāds cits kādreiz pārņem jūsu lietotājvārdu, sinhronizācija atsakās, nevis ielaiž viņa atslēgas. Pēc sava konta pārdēvēšanas sinhronizējiet jauno nosaukumu.

Lai norakstītu datoru vai nogrieztu tādu, ko esat pazaudējuši, izvēlieties _Setup > Security > SSH > Revoke Key on GitHub_ (vai palaidiet `omarchy security ssh revoke`). Tas atver GitHub lapu ar jūsu atslēgām un parāda šī datora pirksta nospiedumu, lai varētu izdzēst pareizo, un pēc tam sinhronizējiet, kā aprakstīts 3. solī. Ja izdzēšat pēdējo atslēgu savā GitHub kontā, sinhronizācija atsakās, nevis bloķē jūs ārā, tāpēc noņemiet tās `github:` rindu no `~/.ssh/authorized_keys` ar roku.

Ja katrai sinhronizēta konta atslēgai jau ir lokāli SSH ierobežojumi, sinhronizācija ieraksta tās GitHub konta ID `# omarchy-ssh-sync` komentārā failā `~/.ssh/authorized_keys`. Noņemiet šo komentāru, lai pārtrauktu sinhronizāciju, vienlaikus saglabājot ierobežotās atslēgas.

GitHub noņem atslēgas, kas ar to nav izmantotas gadu. Dators, kas piesakās tikai jūsu citos datoros, tādā veidā pazudīs, un nākamā sinhronizācija noņems tā piekļuvi.

## SSH aģents

Datorā ar TPM Omarchy uzreiz darbina SSH aģentu: TPM aģentu, kas tur šī datora atslēgu. Citas atslēgas, ko pievienojat ar `ssh-add`, nonāk OpenSSH paša aģentā aiz tā, tāpēc viens aģents apkalpo abus, un jūs ievadāt atslēgas paroles frāzi vienu reizi katrā pieteikšanās reizē.

Ja iepriekš iestatījāt vecāku gcr aģentu, Omarchy to atstāja mierā. Izvēlieties _Setup > Security > SSH > Switch to TPM_, lai pārietu, un pēc tam izrakstieties un pierakstieties atpakaļ. Tas izveido šī datora atslēgu, un, ja `~/.ssh/config` sūta ssh uz gcr, tas norāda šo rindu uz TPM aģentu un saglabā veco failu kā `~/.ssh/config.bak`. Palaidiet `ssh-add path/to/private-key` pēc katras pieteikšanās, lai atbloķētu atslēgu, ko gcr mēdza atbloķēt no jūsu atslēgu piekariņa.

Ja SSH izmantojat 1Password, tā `IdentityAgent` rinda failā `~/.ssh/config` sūta ssh garām šī datora atslēgai, un `omarchy security ssh key` to pasaka. Noņemiet šo rindu, lai izmantotu TPM atslēgu, vai saglabājiet abas: `~/.config/systemd/user/ssh-tpm-agent.service.d/10-omarchy.conf` parāda, kā ļaut TPM aģentam sasniegt arī 1Password atslēgas.

## Ugunsmūris

Ugunsmūris pēc noklusējuma ir ieslēgts un bloķē visu ienākošo trafiku, ar dažiem izņēmumiem:

| Atļauts ienākošais | Kāpēc |
| --- | --- |
| Ports 53317 | [LocalSend](https://localsend.org/) failu koplietošana |
| Multicast DNS (ports 5353) | Ļauj printeriem un citām ierīcēm jūsu tīklā atrast vienai otru. Tas tur arī paziņo jūsu datora nosaukumu. |
| Ping, DHCP un UPnP atklāšana | UFW standarta atļaujas, tostarp adreses iegūšana no jūsu maršrutētāja |
| DNS vaicājumi no Docker konteineriem | Pieņemti tikai Docker tilta adresē (172.17.0.1), datora paša resolverī, no privāto adrešu diapazoniem, ko Docker piešķir saviem konteineriem |

Vēl divas lietas ir bloķētas, kuras jūs varētu gaidīt atvērtas:

- **SSH ir izslēgts**, līdz to ieslēdzat caur _Setup > Security > SSH > Allow Logins_, kas autorizē jūsu SSH atslēgu, izslēdz pieteikšanos ar paroli un tikai pēc tam atver portu 22 (ar ātruma ierobežojumu pret brutāla spēka uzbrukumiem). _Stop Logins_ tajā pašā izvēlnē to atkal izslēdz.
- **Docker nevar nejauši atvērt portus pasaulei.** Omarchy izmanto [ufw-docker](https://github.com/chaifeng/ufw-docker) iestatījumu, lai jūsu konteineri netiktu pakļauti atklātībai.

## No kurienes nāk jūsu programmatūra

Pēc noklusējuma Omarchy paļaujas tikai uz pakotnēm no Arch paša core/extra/multilib repozitorijiem (ARM iekārtās — Arch Linux ARM) un sava Omarchy Package Repository. Iebūvētie pārlūka un redaktora instalētāji arī izmanto šos repozitorijus. Jūs joprojām varat instalēt programmatūru no AUR, izmantojot _Install > AUR_.

Omarchy izplatīšanas infrastruktūra (ISO, Omarchy pakotnes, Arch spogulis) tiek mitināta Cloudflare CDN, aiz tā DDoS aizsardzības, kas to uztur pieejamu. Viss ir parakstīts, skatiet [parakstīšanas atslēgas](#signing-keys).

## Jau lietota datora nodošana tālāk

Ja nododat savu iekārtu kādam citam, jums tā nav jāpārinstalē. Palaidiet _Remove > Factory Reset_ Omarchy izvēlnē, ierakstiet `reset`, lai apstiprinātu, ievadiet diska šifrēšanas paroli, ja tiek prasīts, un pārstartējiet.

Tas izdzēš katru lietotāja kontu un visu mapē `/home`, izmet visas pakotnes un sistēmas izmaiņas, ko esat veikuši kopš instalēšanas, un notīra iekārtas identitāti: tīkla savienojumus, hosta atslēgas un visu. Tas, kas atgriežas, ir iestatīšanas vednis no pirmās sāknēšanas, gatavs jaunajam īpašniekam ievadīt savu vārdu un paroli, kas arī atbloķē disku, ja tas ir šifrēts.

Trīs lietas, kas jāzina iepriekš:

- Tas darbojas, atjaunojot bāzes [momentuzņēmumu](48-system-snapshots.md), ko instalētājs uzņem, tāpēc tas ir pieejams tikai iekārtās, kas instalētas no Omarchy ISO.
- Rūpnīcas atiestatīšana nav droša dzēšana. Nešifrētā diskā tā izdzēš jūsu failus, bet šifrētā diskā tā maina paroli, nepāršifrējot to, kas tur bija. Ja dati bija sensitīvi, pirms pārinstalēšanas un iekārtas nodošanas izmantojiet diska ražotāja drošās dzēšanas procedūru.
- Ja ieslēdzāt Secure Boot, [izslēdziet to](#turn-off-secure-boot) pirms atiestatīšanas. Iekārta, kas Secure Boot dēļ tika pārvietota uz systemd-boot, atgriežas pie sava sākotnējā sāknēšanas ielādētāja, tāpēc tās nākamais īpašnieks iestata Secure Boot no sākuma.

## Parakstīšanas atslēgas

Katrs Omarchy ISO un pakotne ir parakstīta, tāpēc varat pārbaudīt, vai lejupielādētais ir tas, ko Omarchy publicēja. Publiskā atslēga visiem ISO parakstiem un Omarchy repo pakotnēm ir `40DFB630FF42BCFFB047046CF0134EE680CAC571` ([pārbaudīt vietnē openpgp.org](https://keys.openpgp.org/search?q=pkgs%40omarchy.org)). Pakotne `omarchy/omarchy-keyring` to arī satur, un tieši tā jebkura turpmāka atslēgas maiņa sasniedz jūsu iekārtu.

Jūs varat atrast parakstu jebkuram ISO laidienam, pievienojot `.sig` tā URL, piemēram, `https://iso.omarchy.org/omarchy-x.x.x-x86.iso.sig`, `https://iso.omarchy.org/omarchy-x.x.x-aarch64.iso.sig` vai `https://iso.omarchy.org/omarchy-x.x.x-snapdragon.iso.sig`. Ķīnas izdevuma ISO sākas ar `omarchy-cn`, piemēram, `https://iso.omarchy.cn/omarchy-cn-x.x.x-x86.iso.sig`.

## Secure Boot

Secure Boot liek jūsu datoram pārbaudīt, vai sāknēšanas ielādētājs (mazā programma, kas startē Omarchy) un kodols ir parakstīti, pirms tas tos startē, tāpēc nekas viltots nevar ielādēties sāknēšanas laikā. Ikdienas lietošanai tas nav vajadzīgs, bet dažām spēlēm ir, piemēram, [Fortnite](23-gaming.md#fortnite).

Tas darbojas lielākajā daļā Intel un AMD PC, un UEFI ARM64 iekārtās ar TPM 2.0, ARM SMMU un parakstītu ARM64 kodolu (`linux-omarchy-efi-signed`, piemēram, atbalstītajos Snapdragon klēpjdatoros). Tas nav pieejams Mac datoros, Raspberry Pi, Steam Deck vai ARM iekārtās bez TPM 2.0 vai UEFI Secure Boot atslēgu pārvaldības.

Vienkāršākais veids, kā to iestatīt, ir _Setup > Security > Secure Boot_ Omarchy izvēlnē (`Super + Space`), kas jūs vada cauri iestatīšanai un pēc katras pārstartēšanas atveras atkal. Ja šī izvēlnes vienuma tur nav, Secure Boot šajā instalācijā nav pieejams. Tālāk aprakstītie soļi ir tas pats, kas darīts ar roku. MSI platēs pārbaudiet arī programmaparatūras priekšiestatījumu [Secure Boot ieslēgšanas](#turn-on-secure-boot) 4. solī.

Vairāki soļi notiek jūsu UEFI iestatījumos, programmaparatūras iestatīšanas ekrānā, ko agrāk sauca par BIOS. `systemctl reboot --firmware-setup` pārstartē tieši tajā.

### Pirms sākat

Ziniet, no kā atsakāties:

- Hibernācija nedarbojas, kamēr Secure Boot ir ieslēgts.
- Dažus vecākus momentuzņēmumus nevar atjaunot.

Pēc tam pārbaudiet katru no šiem:

- **Windows ar BitLocker?** [Apturiet BitLocker](#windows-and-bitlocker) pirms jebko maināt savos UEFI iestatījumos.
- **Atjaunināts?** Palaidiet `omarchy update` un pārstartējiet, ja tas prasa.
- **TPM 2.0 un IOMMU ieslēgti?** Savos UEFI iestatījumos ieslēdziet **TPM 2.0**, drošības mikroshēmu jūsu datorā (bieži sauktu par Intel PTT vai AMD fTPM), un **IOMMU**, kas norobežo, ko ierīces var sasniegt atmiņā (Intel VT-d vai AMD-Vi).
- **Vai varat notīrīt Secure Boot atslēgas?** Jūsu UEFI iestatījumiem tas jāļauj. Daži klēpjdatori, piemēram, daudzi Razer Blades, to neļauj un pagaidām nevar izmantot Secure Boot.
- **Joprojām uz Limine ar MBR disku?** Pirms Omarchy var pārslēgties uz systemd-boot Secure Boot vajadzībām, diskam, kurā atrodas jūsu EFI sistēmas nodalījums, jāizmanto GPT. Pārslēgšanās apstājas pirms izmaiņu veikšanas, ja tā atrod MBR (`dos`).
- **Kurš sāknēšanas ielādētājs?** Palaidiet `omarchy boot backend`. Ja tas saka `limine`, jums jāizmanto izvēlne, nevis tālāk aprakstītie soļi, jo tas vispirms pārvieto jūsu datoru uz systemd-boot, sāknēšanas ielādētāju, kas vajadzīgs Secure Boot. Tas prasa divas pārstartēšanas un to nevar atsaukt. Pārvietošana izdzēš jūsu vecākos momentuzņēmumus, un Windows var pazust no sāknēšanas izvēlnes, tāpēc pārliecinieties, ka jūsu datora paša sāknēšanas izvēlne var startēt Windows, pirms sākat.

### Secure Boot ieslēgšana

1. Pārbaudiet, vai jūsu dators ir gatavs.

   ```bash
   sudo omarchy boot secure --check
   ```

   Ja tas neko neizdrukā, esat gatavi. Ja tas ziņo par problēmu, novērsiet to (skatiet [Problēmu novēršanu](#troubleshooting)) un palaidiet pārbaudi vēlreiz.

2. Ja jau esat iestatījuši Omarchy Secure Boot un saglabājuši tā atslēgas vai pārvaldāt savas atslēgas ar `sbctl`, pārejiet uz 3. soli. Ja paļaujaties uz citām pielāgotām Secure Boot atslēgām, apstājieties šeit un sazinieties ar to, kurš pārvalda šīs atslēgas. To maiņa var apturēt citas operētājsistēmas sāknēšanu. Pretējā gadījumā pārstartējiet UEFI iestatījumos ar `systemctl reboot --firmware-setup` un izpildiet tālāk norādītos soļus savai programmaparatūrai, lai ieietu Setup Mode. Saglabājiet galīgās izmaiņas un sāknējiet Omarchy.

3. Atpakaļ Omarchy reģistrējiet Secure Boot atslēgas:

   ```bash
   sudo omarchy boot secure enable
   ```

   Snapdragon X2 HP OmniBook Ultra 14 gadījumā pārstartējiet tieši UEFI iestatījumos ar `systemctl reboot --firmware-setup` un iestatiet **Secure Boot** uz **Enabled**, pirms sāknējat Omarchy. Pirmajā sāknēšanā tūlīt pēc **Clear All Secure Boot Keys** HP programmaparatūra var vienreiz izdzēst jaunreģistrētās atslēgas (pat ieejot UEFI tieši); ja UEFI joprojām rāda **Platform Key: Not Enrolled**, izejiet bez saglabāšanas, reģistrējiet vēlreiz un pēc tam UEFI iespējojiet **Secure Boot**. Citos modeļos pārstartējiet normāli.

4. Lielākā daļa datoru pēc tam paši ieslēdz Secure Boot. Ja jūsu dators to nedara, ieslēdziet to savos UEFI iestatījumos. ASUS platēs iestatiet arī **OS Type** uz **Windows UEFI Mode**.

   MSI platēs, ja jūsu UEFI iestatījumos ir opcija **Secure Boot Preset**, pārliecinieties, ka tā ir iestatīta uz **Maximum Security**, pat ja Secure Boot ieslēdzās automātiski. Dariet to pirms BitLocker atsākšanas, ja to apturējāt. Priekš iestatījums **Hardware/OS Compatibility** var atļaut sāknēšanas komponentus, kas neiztur paraksta pārbaudes.

5. Pārbaudiet, vai tas darbojas. Katrai rindai jāsaka `PASS`:

   ```bash
   sudo omarchy boot secure status
   ```

6. Ja apturējāt BitLocker, sāknējiet Windows un [ieslēdziet to atpakaļ](#windows-and-bitlocker).

### Secure Boot atslēgu notīrīšana

Izmantojiet savas programmaparatūras soļus, lai ieietu Setup Mode. Citos zīmolos izvēlieties opciju, kas notīra **visas** Secure Boot atslēgas. Izvēlieties **Restore Factory Keys** tikai tad, kad šie soļi to prasa. Izvairieties no **Reset All Keys** un **Reset BIOS Defaults**. Izvēlņu nosaukumi dažādos modeļos atšķiras, tāpēc pārbaudiet datora rokasgrāmatu, ja nevarat atrast opciju.

| Zīmols | Kur to atrast |
|---|---|
| **Dell / Alienware** | _Boot Configuration > Secure Boot > Expert Key Management_: iespējojiet **Custom Mode**, pēc tam **Delete All Keys**. Atstājiet Custom Mode ieslēgtu. Modeļos ar InsydeH2O _Security_ izvēlni (piemēram, XPS 13 DX13260) iestatiet **Secure Boot** uz **Enabled**, **Select Secure Mode** uz **Audit Mode**, pēc tam sadaļā _Expert Key Management_ iespējojiet **Custom Mode** un iestatiet **Delete all Keys** uz **YES**; pieņemiet jebkuru apstiprinājuma kodu, kas tiek parādīts pārstartēšanas laikā. Skatiet [Problēmu novēršanu](#troubleshooting). Ja pēc tam startēšanas laikā ekrāns paliek melns galddatorā ar grafikas karti, pievienojiet monitoru mātesplatei. |
| **Lenovo / ThinkPad** | _Security > Secure Boot_: **Clear All Secure Boot Keys**. Dažos modeļos **Reset to Setup Mode** nenotīra tās visas. |
| **ASUS** | _Boot > Secure Boot_: iestatiet **Secure Boot Mode** uz **Custom**, pēc tam _Key Management > Clear Secure Boot Keys_. |
| **MSI** | _Settings > Security > Secure Boot_: iestatiet **Secure Boot Mode** uz **Custom**, izslēdziet **Provision Factory Default Keys**, pēc tam _Key Management > Delete All Secure Boot Variables_. |
| **Gigabyte / AORUS** | _Boot > Secure Boot_: iestatiet **Secure Boot Mode** uz **Custom**, pēc tam _Key Management > Reset to Setup Mode_. Atbildiet nē, ja tas piedāvā **Reset without saving**. |
| **ASRock** | _Security > Secure Boot_: iestatiet **Secure Boot Mode** uz **Custom**, pēc tam _Key Management > Clear Secure Boot Keys_. |
| **HP / OMEN** | _Security > Secure Boot Configuration_ (vai _Boot Options_ OmniBook gadījumā): **Clear All Secure Boot Keys**, pēc tam apstipriniet pārstartēšanas laikā. |
| **Framework** | _Security > Secure Boot > PK Options_: izdzēsiet tikai **Platform Key (PK)**. Atstājiet **Enforce Secure Boot**, kāds tas ir, kamēr dzēšat PK. Izvairieties no **Erase all Secure Boot Settings**, kas ietekmētā programmaparatūrā var paslēpt Secure Boot stāvokli no Linux. Ja jau izdzēsāt atslēgas, izslēdziet **Enforce Secure Boot**, izvēlieties **Restore Secure Boot to Factory Settings**, pēc tam saglabājiet un vienreiz sāknējiet Omarchy. Atgriezieties programmaparatūrā, lai izdzēstu PK, un atstājiet **Enforce Secure Boot** izslēgtu, līdz Omarchy reģistrē savas atslēgas. Pēc reģistrēšanas un pārstartēšanas, ja Secure Boot paliek izslēgts, UEFI atkal ieslēdziet **Enforce Secure Boot**. |

### Windows un BitLocker

BitLocker ir Windows diska šifrēšana, un tā var pieprasīt atkopšanas atslēgu, kad mainās sāknēšanas iestatījums. Tāpēc, ja izmantojat arī Windows ar BitLocker, apturiet to, kamēr iestatāt Secure Boot. (Apturēšana šeit ir pietiekama. Omarchy instalēšana blakus Windows ir citādi: tam BitLocker ir [pilnībā jāizslēdz](04-dual-boot-install.md#bitlocker).)

Vispirms saglabājiet savu 48 ciparu atkopšanas atslēgu kaut kur citur, ne šajā datorā. Pēc tam, pirms maināt jebkurus UEFI iestatījumus, atveriet termināli kā administrators Windows un palaidiet:

```powershell
manage-bde -protectors -disable C: -RebootCount 0
```

Kad esat gatavi atkal ieslēgt BitLocker, startējiet Windows no sava datora paša sāknēšanas izvēlnes un palaidiet šo administratora terminālī.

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

4. Ja apturējāt BitLocker, sāknējiet Windows un [ieslēdziet to atpakaļ](#windows-and-bitlocker).

### Problēmu novēršana

| Problēma | Risinājums |
|---|---|
| Pārbaude piemin DKMS moduļus | DKMS moduļi ir draiveri, ko jūsu dators pats uzbūvēja, un Secure Boot tos nevar ielādēt. Noņemiet `-dkms` pakotni, ko tā nosauc, un tās atlikušo mapi mapē `/var/lib/dkms` vai aizstājiet to ar Omarchy parakstīto versiju, piemēram, `linux-omarchy-nvidia-open` priekš `nvidia-open-dkms`. Xbox kontrolleriem palaidiet `omarchy install gaming xbox-controllers`. Parakstītiem draiveriem nepieciešams, lai `linux-omarchy` būtu jūsu vienīgais kodols un netiktu atturēts no atjauninājumiem. |
| Trūkst TPM 2.0 | Ieslēdziet **TPM 2.0** (Intel PTT vai AMD fTPM) savos UEFI iestatījumos. Ja ir PCR bankas iestatījums, izvēlieties **SHA-256**. |
| IOMMU nav pieejams | Ieslēdziet **Intel VT-d** vai **AMD-Vi** savos UEFI iestatījumos. |
| `iommu.passthrough=0 missing or overridden` | Palaidiet `sudo omarchy boot rebuild` un pārstartējiet. |
| `immutable` atslēgas kļūda reģistrēšanas laikā | Esoša programmaparatūras atslēga var bloķēt reģistrēšanu. Ja iestatāt ar jaunām atslēgām, izpildiet [norādījumus savai programmaparatūrai](#clearing-secure-boot-keys), lai ieietu Setup Mode. |
| Iestatīšana turpina lūgt notīrīt atslēgas, vai UEFI piedāvā tikai **Audit Mode** | Ietekmētā Dell programmaparatūrā notīriet visas Secure Boot atslēgas un UEFI atlasiet **Audit Mode**. XPS 13 DX13260 InsydeH2O programmaparatūrā (_Security_ cilnē) iestatiet **Secure Boot** uz **Enabled**, **Select Secure Mode** uz **Audit Mode**, pēc tam sadaļā _Expert Key Management_ iestatiet **Custom Mode** uz **Enabled** un **Delete all Keys** uz **YES**, un pieņemiet pārstartēšanas laikā parādīto apstiprinājuma kodu. Secure Boot izpilde paliek izslēgta, kamēr programmaparatūra ir Audit Mode. Sāknējiet Omarchy un atveriet _Setup > Security > Secure Boot_. Izvēlieties **Re-enroll Secure Boot keys**, ja tiek piedāvāts, pēc tam apstipriniet **Enable Secure Boot now?** un izpildiet vedņa pārstartēšanas norādījumus. |
| `SecureBoot=0` pēc pārstartēšanas | Ieslēdziet **Secure Boot** savos UEFI iestatījumos. ASUS platēs iestatiet arī **OS Type** uz **Windows UEFI Mode**. |
| `extra signature` kļūda | Cits rīks, piemēram, `sbctl sign`, pārparakstīja Omarchy sāknēšanas failus. Palaidiet `sudo omarchy boot secure status` un izmantojiet `sudo sbctl remove-file <path>` katram ceļam, kas norādīts `sbctl tracking` rindā. Ja kļūda nosauc kodolu, pārinstalējiet to ar `sudo pacman -S linux-omarchy`. Ja tā nosauc ielādētāju, palaidiet `sudo pacman -S systemd-boot-omarchy-signed`. Pēc tam palaidiet `sudo omarchy boot rebuild`. Neizmantojiet `sbctl sign` Omarchy failiem. |
| Rūpnīcas atiestatīšana vai momentuzņēmuma atjaunošana atsakās darboties | Vispirms [izslēdziet Secure Boot](#turn-off-secure-boot). |
