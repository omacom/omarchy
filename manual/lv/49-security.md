# Drošība

Omarchy drošību uztver ārkārtīgi nopietni. Šī ir domāta kā operētājsistēma, ar kuru var darīt _Īstu Darbu_ _Īstajā Pasaulē_, kur klēpjdatora pazaudēšana nedrīkst pārvērsties drošības ārkārtas situācijā. Uzreiz pēc uzstādīšanas, neko nekonfigurējot:

- **Pašreizējais Omarchy ISO šifrē jūsu sistēmu un failus.** Tas izmanto LUKS — standarta Linux diska šifrēšanu. Ja dators pazūd vai tiek nozagts, jūsu failus aizsargā diska parole. Vecākas instalācijas, iespējams, tika uzstādītas bez šifrēšanas.
- **Ugunsmūris ir ieslēgts.** Visa ienākošā datplūsma ir bloķēta, izņemot to mazumiņu, kas vajadzīgs mājas tīklam. Skatiet [ugunsmūri](#the-firewall).
- **Drošības labojumi pienāk ātri.** Arch, distribūcija, uz kuras balstīta Omarchy, ir nepārtraukti atjaunināma distribūcija, tāpēc jebkuras ievainojamības labojums ir pieejams, tiklīdz tas ir sapakots. Palaidiet `omarchy update`, un tas būs pie jums.
- **Jūsu programmatūra nāk no īsa avotu saraksta.** Skatiet [no kurienes nāk jūsu programmatūra](#where-your-software-comes-from).

Pārējā šīs nodaļas daļa ir par to, ko varat mainīt: jūsu paroles, kad iekārta tās prasa, kā nodot iekārtu tālāk un Secure Boot. Par pirksta nospieduma un FIDO2 pieteikšanos skatiet [aparatūras autentifikāciju](38-hardware-authentication.md).

## Paroļu mainīšana

Šifrētai instalācijai ir divas paroles: viena atbloķē disku sāknēšanas laikā, otra ir paredzēta pieteikšanai un `sudo`. Uzstādīšanas laikā tās tiek iestatītas vienādas, un _Update > Password_ Omarchy izvēlnē (`Super + Space`) maina abas kopā, tāpēc tās paliek vienādas. Tā prasa pašreizējo diska paroli, pēc tam jauno, nomaina diska paroli un pēc tam iestata jūsu pieteikšanās paroli, lai tā sakristu.

- Iekārtā bez diska šifrēšanas tā maina tikai jūsu pieteikšanās paroli.
- Ja maiņa tiek pārtraukta, palaidiet _Update > Password_ vēlreiz. Tā prasīs paroli, kas pašlaik atbloķē disku, pabeigs maiņu un iestatīs jūsu pieteikšanās paroli uz to.
- Lai mainītu cita šifrēta diska paroli, terminālī palaidiet `omarchy drive password`.

## Datora koplietošana

_Setup > Users > Add_ piešķir kādam citam kontu jūsu datorā. Katrs izvēlas savu paroli, un ar šo paroli pilnīgi pietiek, lai pateiktu, kas jūs esat: startējot datoru, ierakstiet savu, un atvērsies jūsu darbvirsma, ierakstiet viņu paroli, un atvērsies viņu darbvirsma. Pieteikšanās ekrāns darbojas tāpat.

Lai mainītu cilvēku, nobloķējiet ekrānu un ļaujiet viņam ierakstīt savu paroli. Jūsu darbvirsma paliek atvērta aiz viņa darbvirsmas un atgriežas tāda, kādu to atstājāt, kad nobloķējat viņa darbvirsmu un ierakstāt savējo. Cilvēku ikona augšējās joslas labajā galā parāda, kurš ir pieteicies un cik daudz vietas aizņem katra faili; kāda izvēlēšanās tur nobloķē ekrānu jūsu vietā. Izslēgšana vai restartēšana brīdina jūs, ja kāds cits joprojām ir pieteicies.

- **Administrators** var mainīt sistēmu un pievienot vai dzēst cilvēkus. **Standard** lietotāji to nevar.
- Katrai parolei jāatšķiras no visu pārējo parolēm. Administrators var iestatīt jaunu paroli jebkuram sadaļā _Setup > Users_. Standard lietotāji savējo maina sadaļā _Update > Password_, ja vien dators nav šifrēts — tad to dara administrators.
- Šifrētā datorā katra cilvēka parole atver disku, tāpēc disks ir tikai tik drošs, cik droša ir vājākā no tām. Ikdienas lietošanā konti neļauj cilvēkiem piekļūt cits cita failiem, bet kāds, kurš var atvērt disku un zina, kā to darīt, var izlasīt visu, kas tajā ir, tāpēc koplietojiet datoru ar cilvēkiem, kuriem uzticaties.
- Disk Lock (tālāk) darbojas vienam cilvēkam. Otra pievienošana to izslēdz kopā ar tā atkopšanas atslēgu.
- Kad kādu dzēšat, viņa parole pārstāj atvērt disku. Jūs varat paturēt viņa failus, kas pēc tam kļūst par jūsu failiem.

## Sudo bez paroles

Dažreiz vēlaties, lai `sudo` pārstātu prasīt paroli, visbiežāk tad, kad AI agents jūsu vietā veic garu sistēmas darbu. _Setup > Security > Passwordless Sudo_ to ieslēdz, un tas paliek ieslēgts, arī pēc restartēšanas, līdz to izslēdzat. Visu laiku augšējā joslā blakus citiem indikatoriem atrodas brīdinājuma ikona, lielākajā daļā motīvu sarkana. Noklikšķiniet uz tās vai palaidiet komandu vēlreiz, lai izslēgtu sudo bez paroles. No termināļa tā ir `omarchy security passwordless sudo`.

Ja komanda ziņo par autorizācijas vai sakopšanas kļūdu, novērsiet to pirms mēģināt vēlreiz: kļūda nenozīmē, ka sudo bez paroles ir izslēgts.

Skatieties uz šo ar atvērtām acīm: kamēr tas ir ieslēgts, jebkas, kas darbojas ar jūsu lietotāju, bez prasīšanas var darīt jebko kā root. Tā ir visa jēga, un tas ir arī viss risks.

## Diska bloķēšana

Datorā ar TPM 2.0 drošības mikroshēmu _Setup > Security > Disk Lock_ piesaista jūsu šifrēto disku šim datoram. Jūs joprojām startēšanas laikā ierakstāt to pašu diska paroli, bet tā darbojas tikai kopā ar mikroshēmu, tāpēc kāds, kurš izņem disku vai to nokopē, nevar to atvērt tikai ar paroli. Jauna instalācija parasti to ieslēdz pati, kad dators to atbalsta, bet atstāj izslēgtu šifrētā diskā, ko sagatavojāt pats.

Ieslēdzot to, jūs saņemat atkopšanas atslēgu, ja vien diskam tādas vēl nav. Saglabājiet to savā paroļu pārvaldniekā: tā atver disku, ja mikroshēma kādreiz tiek atiestatīta vai nomainīta. Izvēlieties Disk Lock vēlreiz, lai to izslēgtu, kas jums jādara pirms diska pārvietošanas uz citu datoru vai mātesplates nomaiņas. Terminālī to pašu dara `omarchy security tpm`.

## Pieteikšanās bez paroles

Dažām iekārtām jāstartē bez neviena klāt, kas ierakstītu diska paroli: attālinātai iekārtai, mājas serverim vai iekārtai, ko esat nodevis agentam. _Setup > Security > Passwordless Login_ ievieto sāknēšanas attēlā atslēgu, kas atbloķē disku, tāpēc iekārta sāknējas tieši uz jūsu darbvirsmu. Arī pēc pamošanās no miega režīma vai no dīkstāves ekrāna tā pārstāj prasīt jūsu paroli, tāpēc to prasa tikai tad, kad ekrānu nobloķējāt pats. Tas paliek ieslēgts ar brīdinājuma ikonu augšējā joslā, līdz noklikšķināt uz šīs ikonas vai palaidiet to vēlreiz, lai izslēgtu, kas noņem atslēgu no diska.

Kamēr tas ir ieslēgts, šifrēšana vairs nepasargā iekārtu no kāda, kurš to paņem: atslēga ceļo līdzi. Ieslēdziet to tikai uz tik ilgu laiku, cik nepieciešams. (Par šādu iekārtu bezkontakta instalēšanu skatiet [instalēšanu bez uzraudzības](06-unattended-installs.md).)

## SSH atslēgas

Katram datoram ar TPM, drošības mikroshēmu, kas kopš 2016. gada iebūvēta lielākajā daļā klēpjdatoru, var būt sava SSH atslēga, kas piesaistīta šai mikroshēmai. Nekas slepens nekad netiek kopēts starp jūsu datoriem, un klēpjdatora pazaudēšana nozīmē tikai vienas atslēgas noņemšanu. Palaidiet `omarchy security ssh key`, lai redzētu šī datora publisko atslēgu. Pirmajā reizē tā izveido vienu.

Atslēga darbojas bez paroles frāzes vai uzvednes, un tās fails jebkurā citā iekārtā ir nelietojams, tāpēc to nevar nokopēt un izmantot citur. Programma, kas šajā datorā darbojas ar jūsu lietotāju, joprojām var to izmantot, kamēr tā darbojas. TPM atslēgas ir ECDSA, nevis Ed25519, ko pieņem gan GitHub, gan OpenSSH.

Dators bez TPM, piemēram, Apple Silicon Mac, no Omarchy atslēgu nesaņem. Ņemiet līdzi savu, ar paroles frāzi.

Lai izmantotu atslēgu starp saviem datoriem, piesakieties ar `gh auth login`, lai SSH izvēlnē parādītu Publish un Revoke.

1. Katrā datorā izvēlieties _Setup > Security > SSH > Publish Key to GitHub_ vai palaidiet `omarchy security ssh publish`. Tā izveido atslēgu, ja tādas vēl nav, nokopē to un atver GitHub lapu tās pievienošanai. Nosauciet to ar datora nosaukumu, lai varētu tos atšķirt. Tieši tas arī ļauj jums veikt `git push` caur SSH.
2. Datorā, kurā vēlaties pieteikties, izvēlieties _Setup > Security > SSH > Allow Logins_ un izvēlieties paņemt savas atslēgas no GitHub.
3. Kad pievienojat vai norakstāt datoru, izvēlieties _Setup > Security > SSH > Sync Keys from GitHub_ (vai palaidiet `omarchy security ssh sync`) tajos datoros, kuros piesakāties. Tā pievieno kopš tā laika publicētās atslēgas un noņem tās, ko esat izdzēsis no GitHub. Ar roku pievienotās atslēgas tiek atstātas mierā. Katrs konts ir piesaistīts savam GitHub konta ID, tāpēc, ja kāds cits kādreiz pārņemtu jūsu lietotājvārdu, sinhronizācija atteiksies, nevis ielaidīs viņu atslēgas. Pēc sava konta pārdēvēšanas sinhronizējiet jauno nosaukumu.

Lai norakstītu datoru vai nogrieztu piekļuvi pazaudētam datoram, izvēlieties _Setup > Security > SSH > Revoke Key on GitHub_ (vai palaidiet `omarchy security ssh revoke`). Tā atver GitHub lapu ar jūsu atslēgām un parāda šī datora pirksta nospiedumu, lai varētu izdzēst pareizo, pēc tam sinhronizējiet, kā aprakstīts 3. solī. Ja izdzēšat pēdējo atslēgu savā GitHub kontā, sinhronizācija atteiksies, nevis izslēgs jūs pašu, tāpēc ar roku noņemiet tās `github:` rindu no `~/.ssh/authorized_keys`.

Ja katrai atslēgai sinhronizētā kontā jau ir lokāli SSH ierobežojumi, sinhronizācija ieraksta tā GitHub konta ID komentārā `# omarchy-ssh-sync` failā `~/.ssh/authorized_keys`. Noņemiet šo komentāru, lai pārtrauktu sinhronizāciju, saglabājot ierobežotās atslēgas.

GitHub noņem atslēgas, kas ar to nav izmantotas gadu. Dators, kas piesakās tikai jūsu pārējos datoros, šādā veidā atkritīs, un nākamā sinhronizācija noņems tā piekļuvi.

## SSH agents

Datorā ar TPM Omarchy uzreiz pēc uzstādīšanas darbina SSH agentu: TPM agentu, kas glabā šī datora atslēgu. Citas atslēgas, ko pievienojat ar `ssh-add`, nonāk OpenSSH paša agentā aiz tā, tāpēc viens agents apkalpo abus, un atslēgas paroles frāzi ierakstāt vienu reizi katrā pieteikšanās reizē.

Ja iepriekš iestatījāt vecāko gcr agentu, Omarchy to atstāja mierā. Izvēlieties _Setup > Security > SSH > Switch to TPM_, lai pārietu, pēc tam atsakieties un piesakieties atkal. Tas izveido šī datora atslēgu, un, ja `~/.ssh/config` sūta ssh uz gcr, tas norāda šo rindu uz TPM agentu un saglabā veco failu kā `~/.ssh/config.bak`. Pēc katras pieteikšanās palaidiet `ssh-add path/to/private-key`, lai atbloķētu atslēgu, ko gcr mēdza atbloķēt no jūsu atslēgu saišķa.

Ja SSH vajadzībām izmantojat 1Password, tā `IdentityAgent` rinda failā `~/.ssh/config` sūta ssh garām šī datora atslēgai, un `omarchy security ssh key` to pasaka. Noņemiet šo rindu, lai izmantotu TPM atslēgu, vai paturiet abas: `~/.config/systemd/user/ssh-tpm-agent.service.d/10-omarchy.conf` parāda, kā ļaut TPM agentam piekļūt arī 1Password atslēgām.

## Ugunsmūris

Ugunsmūris pēc noklusējuma ir ieslēgts un bloķē visu ienākošo datplūsmu, ar dažiem izņēmumiem:

| Atļauts ienākt | Kāpēc |
| --- | --- |
| 53317. ports | [LocalSend](https://localsend.org/) failu koplietošana |
| Multicast DNS (5353. ports) | Ļauj printeriem un citām ierīcēm jūsu tīklā atrast citai citu. Tas tur arī paziņo jūsu datora nosaukumu. |
| Ping, DHCP un UPnP atklāšana | UFW standarta atļaujas, tostarp adreses iegūšana no jūsu maršrutētāja |
| DNS vaicājumi no Docker konteineriem | Pieņemti tikai Docker tilta adresē (172.17.0.1), datora paša atrisinātājā, no privātajiem adrešu diapazoniem, ko Docker piešķir saviem konteineriem |

Vēl divas lietas ir nobloķētas, kuras, iespējams, gaidījāt atvērtas:

- **SSH ir izslēgts**, līdz to ieslēdzat caur _Setup > Security > SSH > Allow Logins_, kas autorizē jūsu SSH atslēgu, izslēdz pieteikšanos ar paroli un tikai pēc tam atver 22. portu (ar ātruma ierobežojumu pret brutāla spēka uzbrukumiem). _Stop Logins_ tajā pašā izvēlnē to atkal izslēdz.
- **Docker nevar nejauši atvērt portus pasaulei.** Omarchy izmanto [ufw-docker](https://github.com/chaifeng/ufw-docker) iestatījumu, lai jūsu konteineri netiktu atsegti.

## No kurienes nāk jūsu programmatūra

Pēc noklusējuma Omarchy paļaujas tikai uz paketēm no Arch paša core/extra/multilib repozitorijiem (ARM iekārtās — no Arch Linux ARM) un sava Omarchy Package Repository. Arī iebūvētie pārlūka un redaktora instalētāji izmanto šos repozitorijus. Jūs joprojām varat instalēt programmatūru no AUR, izmantojot _Install > AUR_.

Omarchy izplatīšanas infrastruktūra (ISO, Omarchy paketes, Arch spogulis) ir mitināta Cloudflare CDN, aiz tā DDoS aizsardzības, kas to uztur pieejamu. Viss ir parakstīts, skatiet [parakstīšanas atslēgas](#signing-keys).

## Jau lietotas iekārtas nodošana tālāk

Ja nododat savu iekārtu kādam citam, tā nav jāinstalē no jauna. Palaidiet _Remove > Factory Reset_ Omarchy izvēlnē, ierakstiet `reset`, lai apstiprinātu, ievadiet sava diska šifrēšanas paroli, ja tiek prasīts, un restartējiet.

Tas izdzēš katru lietotāja kontu un visu, kas atrodas `/home`, izmet visas paketes un sistēmas izmaiņas, ko esat veicis kopš instalēšanas, un notīra iekārtas identitāti: tīkla savienojumus, hosta atslēgas un visu pārējo. Tas, kas startējas pēc tam, ir uzstādīšanas vednis no pirmās sāknēšanas, gatavs jaunajam īpašniekam ievadīt savu vārdu un paroli, kas arī atbloķē disku, ja tas ir šifrēts.

Trīs lietas, kas jāzina pirms tam:

- Tas darbojas, atjaunojot bāzes [momentuzņēmumu](48-system-snapshots.md), ko instalētājs uzņem, tāpēc tas ir pieejams tikai iekārtās, kas instalētas no Omarchy ISO.
- Rūpnīcas atiestatīšana nav droša dzēšana. Nešifrētā diskā tā izdzēš jūsu failus, bet šifrētā diskā tā maina paroli, nepāršifrējot to, kas tur bija. Ja dati bija sensitīvi, pirms atkārtotas instalēšanas un iekārtas nodošanas izmantojiet diska ražotāja drošās dzēšanas procedūru.
- Ja ieslēdzāt Secure Boot, [izslēdziet to](#turn-off-secure-boot) pirms atiestatīšanas. Iekārta, kas Secure Boot dēļ tika pārvietota uz systemd-boot, atgriežas pie sava sākotnējā sāknētājlādētāja, tāpēc tās nākamais īpašnieks iestata Secure Boot no sākuma.

## Parakstīšanas atslēgas

Katrs Omarchy ISO un pakete ir parakstīta, tāpēc varat pārbaudīt, vai lejupielādētais ir tieši tas, ko Omarchy publicēja. Publiskā atslēga visiem ISO parakstiem un Omarchy repozitorija paketēm ir `40DFB630FF42BCFFB047046CF0134EE680CAC571` ([pārbaudīt vietnē openpgp.org](https://keys.openpgp.org/search?q=pkgs%40omarchy.org)). Pakete `omarchy/omarchy-keyring` to arī satur, un tieši tā jebkura turpmāka atslēgas maiņa sasniedz jūsu iekārtu.

Jebkura ISO laidiena parakstu varat atrast, pievienojot tā URL galā `.sig`, piemēram, `https://iso.omarchy.org/omarchy-x.x.x-x86.iso.sig`, `https://iso.omarchy.org/omarchy-x.x.x-aarch64.iso.sig` vai `https://iso.omarchy.org/omarchy-x.x.x-snapdragon.iso.sig`. Ķīnas izdevuma ISO tā vietā sākas ar `omarchy-cn`, piemēram, `https://iso.omarchy.cn/omarchy-cn-x.x.x-x86.iso.sig`.

## Secure Boot

Secure Boot liek jūsu datoram pirms bootloader (mazās programmas, kas startē Omarchy) un kodola startēšanas pārbaudīt, vai tie ir parakstīti, tāpēc sāknēšanas laikā nevar ielādēties nekas viltots. Ikdienas lietošanai tas nav nepieciešams, bet dažām spēlēm gan, piemēram, [Fortnite](23-gaming.md#fortnite).

Tas darbojas lielākajā daļā Intel un AMD PC, kā arī UEFI ARM64 iekārtās ar TPM 2.0, ARM SMMU un parakstīto ARM64 kodolu (`linux-omarchy-efi-signed`, piemēram, atbalstītajos Snapdragon klēpjdatoros). Tas nav pieejams Mac datoros, Raspberry Pi, Steam Deck vai ARM iekārtās bez TPM 2.0 vai UEFI Secure Boot atslēgu pārvaldības.

Vienkāršākais veids, kā to iestatīt, ir _Setup > Security > Secure Boot_ Omarchy izvēlnē (`Super + Space`), kas ved jūs cauri iestatīšanai un atkal atveras pēc katras restartēšanas. Ja šī izvēlnes vienuma tur nav, Secure Boot šajā instalācijā nav pieejams. Tālāk aprakstītie soļi ir tas pats, tikai darīts ar roku. MSI platēs pārbaudiet arī programmaparatūras priekšiestatījumu sadaļas [Secure Boot ieslēgšana](#turn-on-secure-boot) 4. solī.

Vairāki soļi notiek jūsu UEFI iestatījumos, programmaparatūras iestatīšanas ekrānā, ko agrāk sauca par BIOS. `systemctl reboot --firmware-setup` restartē tieši tajā.

### Pirms sākat

Ziniet, no kā atsakāties:

- Kamēr Secure Boot ir ieslēgts, hibernācija nedarbojas.
- Dažus vecākus momentuzņēmumus nevar atjaunot.

Pēc tam pārbaudiet katru no šiem punktiem:

- **Windows ar BitLocker?** [Apturiet BitLocker](#windows-and-bitlocker), pirms maināt jebko savos UEFI iestatījumos.
- **Viss atjaunināts?** Palaidiet `omarchy update` un restartējiet, ja tas tiek prasīts.
- **TPM 2.0 un IOMMU ieslēgti?** Savos UEFI iestatījumos ieslēdziet **TPM 2.0**, drošības mikroshēmu jūsu datorā (bieži sauktu par Intel PTT vai AMD fTPM), un **IOMMU**, kas norobežo to, kam ierīces var piekļūt atmiņā (Intel VT-d vai AMD-Vi).
- **Vai varat notīrīt Secure Boot atslēgas?** Jūsu UEFI iestatījumiem tas jāļauj. Daži klēpjdatori, piemēram, daudzi Razer Blades, to neļauj un pagaidām nevar izmantot Secure Boot.
- **Joprojām Limine ar MBR disku?** Pirms Omarchy var pārslēgties uz systemd-boot Secure Boot vajadzībām, diskam, kurā atrodas jūsu EFI sistēmas nodalījums, jāizmanto GPT. Ja pārslēgšanās atrod MBR (`dos`), tā apstājas pirms izmaiņu veikšanas.
- **Kurš bootloader?** Palaidiet `omarchy boot backend`. Ja tas saka `limine`, jums jāizmanto izvēlne, nevis tālāk aprakstītie soļi, jo tā vispirms pārvieto jūsu datoru uz systemd-boot — bootloader, kas nepieciešams Secure Boot. Tam nepieciešamas divas restartēšanas, un to nevar atsaukt. Pārvietošana izdzēš jūsu vecākos momentuzņēmumus, un Windows var pazust no sāknēšanas izvēlnes, tāpēc pirms sākšanas pārliecinieties, ka jūsu datora paša sāknēšanas izvēlne var startēt Windows.

### Secure Boot ieslēgšana

1. Pārbaudiet, vai jūsu dators ir gatavs.

   ```bash
   sudo omarchy boot secure --check
   ```

   Ja tas neko neizdrukā, esat gatavs. Ja tas ziņo par problēmu, novērsiet to (skatiet [Problēmu novēršanu](#troubleshooting)) un palaidiet pārbaudi vēlreiz.

2. Ja jau esat iestatījis Omarchy Secure Boot un saglabājis tā atslēgas vai pārvaldāt savas atslēgas ar `sbctl`, pārejiet pie 3. soļa. Ja paļaujaties uz citām pielāgotām Secure Boot atslēgām, apstājieties šeit un sazinieties ar to, kurš šīs atslēgas pārvalda. To mainīšana var neļaut citai operētājsistēmai sāknēties. Citādi restartējiet UEFI iestatījumos ar `systemctl reboot --firmware-setup` un izpildiet tālāk aprakstītos soļus savai programmaparatūrai, lai ieietu Setup Mode. Saglabājiet galīgās izmaiņas un sāknējiet Omarchy.

3. Atpakaļ Omarchy sistēmā reģistrējiet Secure Boot atslēgas:

   ```bash
   sudo omarchy boot secure enable
   ```

   Modelī Snapdragon X2 HP OmniBook Ultra 14 restartējiet tieši UEFI iestatījumos ar `systemctl reboot --firmware-setup` un iestatiet **Secure Boot** uz **Enabled**, pirms sāknējat Omarchy. Pirmajā sāknēšanā tūlīt pēc **Clear All Secure Boot Keys** HP programmaparatūra vienu reizi var izdzēst jaunreģistrētās atslēgas (pat ieejot UEFI tieši); ja UEFI joprojām rāda **Platform Key: Not Enrolled**, izejiet bez saglabāšanas, reģistrējiet vēl vienu reizi un pēc tam iespējojiet **Secure Boot** UEFI. Citos modeļos restartējiet parasti.

4. Lielākā daļa datoru pēc tam paši ieslēdz Secure Boot. Ja jūsu dators to nedara, ieslēdziet to savos UEFI iestatījumos. ASUS platēs iestatiet arī **OS Type** uz **Windows UEFI Mode**.

   MSI platēs, ja jūsu UEFI iestatījumos ir opcija **Secure Boot Preset**, pārliecinieties, ka tā ir iestatīta uz **Maximum Security**, pat ja Secure Boot ieslēdzās automātiski. Dariet to pirms BitLocker atsākšanas, ja to apturējāt. **Hardware/OS Compatibility** iestatījums var atļaut sāknēšanas komponentus, kuri neiztur paraksta pārbaudes.

5. Pārbaudiet, vai tas darbojas. Katrā rindā jābūt `PASS`:

   ```bash
   sudo omarchy boot secure status
   ```

6. Ja apturējāt BitLocker, sāknējiet Windows un [ieslēdziet to atpakaļ](#windows-and-bitlocker).

### Secure Boot atslēgu notīrīšana

Izmantojiet savai programmaparatūrai paredzētos soļus, lai ieietu Setup Mode. Citos zīmolos izvēlieties opciju, kas notīra **visas** Secure Boot atslēgas. Izvēlieties **Restore Factory Keys** tikai tad, kad šie soļi to prasa. Izvairieties no **Reset All Keys** un **Reset BIOS Defaults**. Izvēlņu nosaukumi dažādos modeļos atšķiras, tāpēc pārbaudiet sava datora rokasgrāmatu, ja nevarat atrast opciju.

| Zīmols | Kur to atrast |
|---|---|
| **Dell / Alienware** | _Boot Configuration > Secure Boot > Expert Key Management_: iespējojiet **Custom Mode**, pēc tam **Delete All Keys**. Atstājiet Custom Mode ieslēgtu. Modeļos ar InsydeH2O _Security_ izvēlni (piemēram, XPS 13 DX13260) iestatiet **Secure Boot** uz **Enabled**, **Select Secure Mode** uz **Audit Mode**, pēc tam sadaļā _Expert Key Management_ iespējojiet **Custom Mode** un iestatiet **Delete all Keys** uz **YES**; apstipriniet jebkuru restartēšanas laikā parādīto apstiprinājuma kodu. Skatiet [Problēmu novēršanu](#troubleshooting). Ja pēc tam startēšanas laikā ekrāns galddatorā ar grafikas karti paliek melns, pievienojiet monitoru mātesplatei. |
| **Lenovo / ThinkPad** | _Security > Secure Boot_: **Clear All Secure Boot Keys**. Dažos modeļos **Reset to Setup Mode** tās visas nenotīra. |
| **ASUS** | _Boot > Secure Boot_: iestatiet **Secure Boot Mode** uz **Custom**, pēc tam _Key Management > Clear Secure Boot Keys_. |
| **MSI** | _Settings > Security > Secure Boot_: iestatiet **Secure Boot Mode** uz **Custom**, izslēdziet **Provision Factory Default Keys**, pēc tam _Key Management > Delete All Secure Boot Variables_. |
| **Gigabyte / AORUS** | _Boot > Secure Boot_: iestatiet **Secure Boot Mode** uz **Custom**, pēc tam _Key Management > Reset to Setup Mode_. Atbildiet noliedzoši, ja tiek piedāvāts **Reset without saving**. |
| **ASRock** | _Security > Secure Boot_: iestatiet **Secure Boot Mode** uz **Custom**, pēc tam _Key Management > Clear Secure Boot Keys_. |
| **HP / OMEN** | _Security > Secure Boot Configuration_ (vai _Boot Options_ modelī OmniBook): **Clear All Secure Boot Keys**, pēc tam apstipriniet restartēšanas laikā. |
| **Framework** | _Security > Secure Boot > PK Options_: izdzēsiet tikai **Platform Key (PK)**. PK dzēšanas laikā atstājiet **Enforce Secure Boot**, kā ir. Izvairieties no **Erase all Secure Boot Settings**, kas ietekmētā programmaparatūrā var paslēpt Secure Boot stāvokli no Linux. Ja jau izdzēsāt atslēgas, izslēdziet **Enforce Secure Boot**, izvēlieties **Restore Secure Boot to Factory Settings**, pēc tam saglabājiet un vienu reizi sāknējiet Omarchy. Atgriezieties programmaparatūrā, lai izdzēstu PK, un atstājiet **Enforce Secure Boot** izslēgtu, līdz Omarchy reģistrē savas atslēgas. Pēc reģistrēšanas un restartēšanas UEFI atkal ieslēdziet **Enforce Secure Boot**, ja Secure Boot paliek izslēgts. |

### Windows un BitLocker

BitLocker ir Windows diska šifrēšana, un tā var pieprasīt savu atkopšanas atslēgu, kad mainās sāknēšanas iestatījums. Tāpēc, ja izmantojat arī Windows ar BitLocker, apturiet to, kamēr iestatāt Secure Boot. (Šeit pietiek ar apturēšanu. Omarchy instalēšana blakus Windows ir kas cits: tam BitLocker ir [jāizslēdz pilnībā](04-dual-boot-install.md#bitlocker).)

Vispirms saglabājiet savu 48 ciparu atkopšanas atslēgu kaut kur ārpus šī datora. Pēc tam, pirms maināt jebkurus UEFI iestatījumus, atveriet termināli kā administrators sistēmā Windows un palaidiet:

```powershell
manage-bde -protectors -disable C: -RebootCount 0
```

Kad esat gatavs atkal ieslēgt BitLocker, startējiet Windows no sava datora paša sāknēšanas izvēlnes un palaidiet šo administratora terminālī.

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

| Problēma | Labojums |
|---|---|
| Pārbaude piemin DKMS moduļus | DKMS moduļi ir draiveri, ko jūsu dators izveidoja pats, un Secure Boot tos nevar ielādēt. Noņemiet tās nosaukto `-dkms` paketi un tās atlikušo mapi mapē `/var/lib/dkms` vai aizstājiet to ar Omarchy parakstīto versiju, piemēram, `linux-omarchy-nvidia-open` paketei `nvidia-open-dkms`. Xbox kontrolieriem palaidiet `omarchy install gaming xbox-controllers`. Parakstītiem draiveriem nepieciešams, lai `linux-omarchy` būtu jūsu vienīgais kodols un netiktu atturēts no atjauninājumiem. |
| Trūkst TPM 2.0 | Ieslēdziet **TPM 2.0** (Intel PTT vai AMD fTPM) savos UEFI iestatījumos. Ja ir PCR bankas iestatījums, izvēlieties **SHA-256**. |
| IOMMU nav pieejams | Ieslēdziet **Intel VT-d** vai **AMD-Vi** savos UEFI iestatījumos. |
| `iommu.passthrough=0 missing or overridden` | Palaidiet `sudo omarchy boot rebuild` un restartējiet. |
| `immutable` atslēgas kļūda reģistrēšanas laikā | Esoša programmaparatūras atslēga, iespējams, bloķē reģistrēšanu. Ja iestatāt ar jaunām atslēgām, izpildiet [norādījumus savai programmaparatūrai](#clearing-secure-boot-keys), lai ieietu Setup Mode. |
| Iestatīšana turpina prasīt notīrīt atslēgas vai UEFI piedāvā tikai **Audit Mode** | Ietekmētā Dell programmaparatūrā notīriet visas Secure Boot atslēgas un UEFI izvēlieties **Audit Mode**. XPS 13 DX13260 InsydeH2O programmaparatūrā (cilnē _Security_) iestatiet **Secure Boot** uz **Enabled**, **Select Secure Mode** uz **Audit Mode**, pēc tam sadaļā _Expert Key Management_ iestatiet **Custom Mode** uz **Enabled** un **Delete all Keys** uz **YES** un apstipriniet restartēšanas laikā parādīto apstiprinājuma kodu. Kamēr programmaparatūra ir Audit Mode, Secure Boot piespiešana paliek izslēgta. Sāknējiet Omarchy un atveriet _Setup > Security > Secure Boot_. Izvēlieties **Re-enroll Secure Boot keys**, ja tas tiek piedāvāts, pēc tam apstipriniet **Enable Secure Boot now?** un izpildiet vedņa restartēšanas norādījumus. |
| `SecureBoot=0` pēc restartēšanas | Ieslēdziet **Secure Boot** savos UEFI iestatījumos. ASUS platēs iestatiet arī **OS Type** uz **Windows UEFI Mode**. |
| `extra signature` kļūda | Cits rīks, piemēram, `sbctl sign`, pārparakstīja Omarchy sāknēšanas failus. Palaidiet `sudo omarchy boot secure status` un izmantojiet `sudo sbctl remove-file <path>` katram ceļam, kas norādīts rindā `sbctl tracking`. Ja kļūda nosauc kodolu, pārinstalējiet to ar `sudo pacman -S linux-omarchy`. Ja tā nosauc sāknētājlādētāju, palaidiet `sudo pacman -S systemd-boot-omarchy-signed`. Pēc tam palaidiet `sudo omarchy boot rebuild`. Neizmantojiet `sbctl sign` Omarchy failiem. |
| Rūpnīcas atiestatīšana vai momentuzņēmuma atjaunošana atsakās darboties | Vispirms [izslēdziet Secure Boot](#turn-off-secure-boot). |
