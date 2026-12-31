# Drošība

Omarchy drošību uztver ārkārtīgi nopietni. Šai ir jābūt operētājsistēmai, ko var izmantot _Reālam Darbam_ _Reālajā Pasaulē_, kur klēpjdatora pazaudēšana nevar pārvērsties drošības ārkārtas situācijā. Uzreiz pēc instalēšanas, un tev nekas nav jāiestata:

- **Pašreizējais Omarchy ISO šifrē tavu sistēmu un failus.** Tas izmanto LUKS, standarta Linux diska šifrēšanu. Tava diska parole aizsargā tavus failus, ja dators tiek pazaudēts vai nozagts. Vecākas instalācijas, iespējams, tika izveidotas bez šifrēšanas.
- **Ugunsmūris ir ieslēgts.** Visa ienākošā datplūsma ir bloķēta, izņemot to nedaudz, kas vajadzīgs mājas tīklam. Skaties [ugunsmūri](#the-firewall).
- **Drošības labojumi pienāk ātri.** Arch, distributīvs, uz kura būvēts Omarchy, ir ritošais distributīvs, tāpēc jebkuras ievainojamības labojums ir pieejams, tiklīdz tas ir sapakots. Palaid `omarchy update`, un tas tev ir.
- **Tava programmatūra nāk no īsa avotu saraksta.** Skaties [no kurienes nāk tava programmatūra](#where-your-software-comes-from).

Pārējā šīs nodaļas daļa ir par to, ko vari mainīt: savas paroles, kad iekārta tās prasa, kā nodot iekārtu citam un Secure Boot. Par pirksta nospieduma un FIDO2 pieteikšanos skaties [aparatūras autentifikāciju](38-hardware-authentication.md).

## Paroļu maiņa

Šifrētai instalācijai ir divas paroles: viena atbloķē disku sāknēšanas laikā, otra ir paredzēta pieteikšanās un `sudo` vajadzībām. Iestatīšana padara tās vienādas, un _Update > Password_ Omarchy izvēlnē (`Super + Space`) maina abas kopā, tāpēc tās paliek vienādas. Tā prasa pašreizējo diska paroli, pēc tam jauno, nomaina diska paroli un pēc tam iestata tavu pieteikšanās paroli tā, lai tā sakristu.

- Datorā bez diska šifrēšanas tā maina tikai tavu pieteikšanās paroli.
- Ja maiņa tiek pārtraukta, palaid _Update > Password_ vēlreiz. Tā prasa paroli, kas pašlaik atbloķē disku, pabeidz maiņu un iestata tavu pieteikšanās paroli uz to.
- Lai mainītu cita šifrēta diska paroli, terminālī palaid `omarchy drive password`.

## Sudo bez paroles

Dažreiz gribas, lai `sudo` beidz prasīt paroli, visbiežāk tad, kad AI aģents tavā vietā veic garu sistēmas darbu. _Setup > Security > Passwordless Sudo_ to ieslēdz, un tas paliek ieslēgts, arī pēc pārstartēšanas, līdz to izslēdz. Visu šo laiku augšējā joslā blakus pārējiem indikatoriem atrodas brīdinājuma ikona, lielākajā daļā motīvu sarkana. Noklikšķini uz tās vai palaid komandu vēlreiz, lai izslēgtu sudo bez paroles. No termināļa tas ir `omarchy security passwordless sudo`.

Ja komanda ziņo par autorizācijas vai sakopšanas kļūdu, novērs to pirms mēģini vēlreiz: kļūda nenozīmē, ka sudo bez paroles ir izslēgts.

Attiecies pret šo skaidrām acīm: kamēr tas ir ieslēgts, jebkas, kas darbojas ar tavu lietotāju, var bez prasīšanas darīt jebko kā root. Tieši tas ir mērķis, un tieši tas ir arī risks.

## Diska bloķēšana

Datorā ar TPM 2.0 drošības mikroshēmu _Setup > Security > Disk Lock_ piesaista tavu šifrēto disku šim datoram. Tu joprojām startēšanas laikā ieraksti to pašu diska paroli, bet tā darbojas tikai kopā ar mikroshēmu, tāpēc kāds, kurš izņem disku vai to kopē, nevar to atvērt tikai ar paroli. Jauna instalācija parasti to ieslēdz pati, kad dators to atbalsta, bet atstāj to izslēgtu uz šifrēta diska, ko esi sagatavojis pats.

Ieslēdzot to, tu saņem atkopšanas atslēgu, ja vien diskam tādas vēl nav. Saglabā to savā paroļu pārvaldniekā: tā atver disku, ja mikroshēma jebkad tiek atiestatīta vai nomainīta. Izvēlies Disk Lock vēlreiz, lai to izslēgtu, un tas jādara pirms diska pārvietošanas uz citu datoru vai mātesplates nomaiņas. Terminālī to pašu dara `omarchy security tpm`.

## Pieteikšanās bez paroles

Dažiem datoriem ir jāsākas bez neviena klāt, kas ierakstītu diska paroli: attālinātam datoram, mājas serverim vai tādam, ko esi nodevis aģentam. _Setup > Security > Passwordless Login_ ievieto sāknēšanas attēlā atslēgu, kas atbloķē disku, tāpēc dators sāknējas tieši uz darbvirsmu. Arī pamodināšana no miega režīma beidz prasīt tavu paroli. Tas paliek ieslēgts, ar brīdinājuma ikonu augšējā joslā, līdz noklikšķini uz tās ikonas vai palaid to vēlreiz, lai to izslēgtu, un tas noņem atslēgu no diska.

Kamēr tas ir ieslēgts, šifrēšana vairs neaizsargā datoru pret kādu, kurš to paņem: atslēga ceļo tam līdzi. Ieslēdz to tikai tik ilgi, cik tev tas vajadzīgs. (Par šādu datoru instalēšanu bez tiešas klātbūtnes skaties [instalēšanu bez uzraudzības](06-unattended-installs.md).)

## SSH atslēgas

Katram datoram ar TPM, drošības mikroshēmu, kas iebūvēta lielākajā daļā klēpjdatoru kopš 2016. gada, var būt sava SSH atslēga, kas piesaistīta šai mikroshēmai. Nekas slepens nekad netiek kopēts starp taviem datoriem, un klēpjdatora pazaudēšana nozīmē vienas atslēgas noņemšanu. Palaid `omarchy security ssh key`, lai redzētu šī datora publisko atslēgu. Pirmajā reizē tā vienu izveido.

Atslēga darbojas bez ieejas frāzes vai uzvednes, un tās fails ir nelietojams jebkurā citā datorā, tāpēc to nevar nokopēt un izmantot citur. Programma, kas šajā datorā darbojas ar tavu lietotāju, joprojām var to izmantot, kamēr tā darbojas. TPM atslēgas ir ECDSA, nevis Ed25519, un gan GitHub, gan OpenSSH tās pieņem.

Dators bez TPM, piemēram, Apple Silicon Mac, no Omarchy atslēgu nesaņem. Atved savu, ar ieejas frāzi.

Lai izmantotu atslēgu starp saviem datoriem, pieraksties ar `gh auth login`, lai SSH izvēlnē parādītu Publish un Revoke.

1. Katrā datorā izvēlies _Setup > Security > SSH > Publish Key to GitHub_ vai palaid `omarchy security ssh publish`. Tā izveido atslēgu, ja tādas vēl nav, nokopē to un atver GitHub lapu tās pievienošanai. Nosauc to ar datora nosaukumu, lai varētu tos atšķirt. Tieši tas arī ļauj tev veikt `git push` caur SSH.
2. Datorā, kurā gribi pieteikties, izvēlies _Setup > Security > SSH > Allow Logins_ un izvēlies paņemt savas atslēgas no GitHub.
3. Kad pievieno vai noraksti datoru, datoros, kuros piesakies, izvēlies _Setup > Security > SSH > Sync Keys from GitHub_ (vai palaid `omarchy security ssh sync`). Tas pievieno atslēgas, kas publicētas kopš tā laika, un noņem tās, kuras esi izdzēsis no GitHub. Ar roku pievienotās atslēgas tiek atstātas mierā. Katrs konts ir piesaistīts tā GitHub konta ID, tāpēc, ja kāds cits jebkad pārņem tavu lietotājvārdu, sinhronizācija atsakās, nevis ielaiž viņu atslēgas. Pēc sava konta pārdēvēšanas sinhronizē jauno nosaukumu.

Lai norakstītu datoru vai nogrieztu tādu, ko esi pazaudējis, izvēlies _Setup > Security > SSH > Revoke Key on GitHub_ (vai palaid `omarchy security ssh revoke`). Tas atver GitHub lapu ar tavām atslēgām un parāda šī datora pirksta nospiedumu, lai tu varētu izdzēst pareizo, un pēc tam sinhronizē kā 3. solī. Ja izdzēs pēdējo atslēgu savā GitHub kontā, sinhronizācija atsakās, nevis bloķē tev piekļuvi, tāpēc noņem tās `github:` rindu no `~/.ssh/authorized_keys` ar roku.

Ja katrai atslēgai sinhronizētā kontā jau ir lokāli SSH ierobežojumi, sinhronizācija ieraksta tā GitHub konta ID `# omarchy-ssh-sync` komentārā failā `~/.ssh/authorized_keys`. Noņem šo komentāru, lai pārtrauktu sinhronizāciju, vienlaikus saglabājot savas ierobežotās atslēgas.

GitHub noņem atslēgas, kas ar to nav izmantotas gadu. Dators, kas piesakās tikai tavos citos datoros, šādi izkritīs, un nākamā sinhronizācija noņems tā piekļuvi.

## SSH aģents

Datorā ar TPM Omarchy uzreiz darbina SSH aģentu: TPM aģentu, kas glabā šī datora atslēgu. Citas atslēgas, ko pievieno ar `ssh-add`, nonāk OpenSSH paša aģentā aiz tā, tāpēc viens aģents apkalpo abus, un tu ieraksti atslēgas ieejas frāzi vienu reizi katrā pieteikšanās reizē.

Ja iepriekš iestatīji vecāko gcr aģentu, Omarchy to atstāja mierā. Izvēlies _Setup > Security > SSH > Switch to TPM_, lai pārietu, un pēc tam izraksties un pieraksties atpakaļ. Tas izveido šī datora atslēgu, un, ja `~/.ssh/config` sūta ssh uz gcr, tas norāda šo rindu uz TPM aģentu un saglabā veco failu kā `~/.ssh/config.bak`. Pēc katras pieteikšanās palaid `ssh-add path/to/private-key`, lai atbloķētu atslēgu, ko gcr agrāk atbloķēja no tava atslēgu saišķa.

Ja SSH vajadzībām izmanto 1Password, tā `IdentityAgent` rinda failā `~/.ssh/config` sūta ssh garām šī datora atslēgai, un `omarchy security ssh key` tā arī pasaka. Noņem šo rindu, lai izmantotu TPM atslēgu, vai saglabā abas: `~/.config/systemd/user/ssh-tpm-agent.service.d/10-omarchy.conf` parāda, kā ļaut TPM aģentam sasniegt arī 1Password atslēgas.

## Ugunsmūris

Ugunsmūris pēc noklusējuma ir ieslēgts un bloķē visu ienākošo datplūsmu, ar dažiem izņēmumiem:

| Atļauts ienākošais | Kāpēc |
| --- | --- |
| 53317. ports | [LocalSend](https://localsend.org/) failu kopīgošana |
| Multicast DNS (5353. ports) | Ļauj printeriem un citām ierīcēm tavā tīklā atrast vienai otru. Tas tur arī paziņo tava datora nosaukumu. |
| Ping, DHCP un UPnP atklāšana | UFW standarta atļaujas, tostarp adreses saņemšana no tava maršrutētāja |
| DNS pieprasījumi no Docker konteineriem | Pieņemti tikai Docker tilta adresē (172.17.0.1), datora paša atrisinātājā, no privāto adrešu diapazoniem, ko Docker piešķir saviem konteineriem |

Vēl divas lietas ir noslēgtas, par kurām, iespējams, gaidītu, ka tās būs atvērtas:

- **SSH ir izslēgts**, līdz to ieslēdz caur _Setup > Security > SSH > Allow Logins_, kas autorizē tavu SSH atslēgu, izslēdz pieteikšanos ar paroli un tikai pēc tam atver 22. portu (ar ātruma ierobežojumu pret brutāla spēka uzbrukumiem). _Stop Logins_ tajā pašā izvēlnē to atkal izslēdz.
- **Docker nevar nejauši atvērt portus pasaulei.** Omarchy izmanto [ufw-docker](https://github.com/chaifeng/ufw-docker) iestatījumu, lai tavi konteineri netiktu atklāti.

## No kurienes nāk tava programmatūra

Pēc noklusējuma Omarchy paļaujas tikai uz pakotnēm no Arch paša core/extra/multilib repozitorijiem (ARM datoros no Arch Linux ARM) un sava Omarchy Package Repository. Iebūvētie pārlūkprogrammas un redaktora instalētāji arī izmanto šos repozitorijus. Tu joprojām vari instalēt programmatūru no AUR, izmantojot _Install > AUR_.

Omarchy izplatīšanas infrastruktūra (ISO, Omarchy pakotnes, Arch spogulis) tiek viesota Cloudflare CDN, aiz tā DDoS aizsardzības, kas to uztur pieejamu. Viss ir parakstīts, skaties [parakstīšanas atslēgas](#signing-keys).

## Jau lietota datora nodošana citam

Ja nodod savu datoru kādam citam, tev tas nav jāinstalē no jauna. Palaid _Remove > Factory Reset_ Omarchy izvēlnē, ieraksti `reset`, lai apstiprinātu, ievadi sava diska šifrēšanas paroli, ja tiek prasīts, un pārstartē.

Tas noslauka katru lietotāja kontu un visu, kas ir `/home`, izmet visas pakotnes un sistēmas izmaiņas, ko esi veicis kopš instalēšanas, un notīra datora identitāti: tīkla savienojumus, resursdatora atslēgas un visu. Tas, kas atkal startējas, ir iestatīšanas vednis no pirmās sāknēšanas, gatavs tā jaunajam īpašniekam ievadīt savu vārdu un paroli, kas arī atbloķē disku, ja tas ir šifrēts.

Trīs lietas, kas jāzina vispirms:

- Tas darbojas, atjaunojot bāzes [momentuzņēmumu](48-system-snapshots.md), ko instalētājs uzņem, tāpēc tas ir pieejams tikai datoros, kas instalēti no Omarchy ISO.
- Rūpnīcas atiestatīšana nav droša dzēšana. Nešifrētā diskā tā izdzēš tavus failus, un šifrētā diskā tā maina paroli, nešifrējot no jauna to, kas tur bija. Ja dati bija sensitīvi, pirms pārinstalēšanas un datora nodošanas izmanto diska ražotāja drošās dzēšanas procedūru.
- Ja ieslēdzi Secure Boot, pirms atiestatīšanas [izslēdz to](#turn-off-secure-boot). Dators, kas Secure Boot vajadzībām tika pārvietots uz systemd-boot, atgriežas pie sava sākotnējā sāknēšanas ielādētāja, tāpēc tā nākamais īpašnieks Secure Boot iestata no sākuma.

## Parakstīšanas atslēgas

Katrs Omarchy ISO un pakotne ir parakstīti, tāpēc vari pārbaudīt, ka tas, ko lejupielādēji, ir tas, ko Omarchy publicēja. Publiskā atslēga visiem ISO parakstiem un Omarchy repozitorija pakotnēm ir `40DFB630FF42BCFFB047046CF0134EE680CAC571` ([pārbaudīt openpgp.org](https://keys.openpgp.org/search?q=pkgs%40omarchy.org)). Pakotne `omarchy/omarchy-keyring` to arī satur, un tieši tā jebkura turpmāka atslēgas maiņa sasniedz tavu datoru.

Jebkura ISO laidiena parakstu vari atrast, pievienojot tā URL `.sig`, piemēram, `https://iso.omarchy.org/omarchy-x.x.x-x86.iso.sig`, `https://iso.omarchy.org/omarchy-x.x.x-aarch64.iso.sig` vai `https://iso.omarchy.org/omarchy-x.x.x-snapdragon.iso.sig`. Ķīnas izdevuma ISO tā vietā sākas ar `omarchy-cn`, piemēram, `https://iso.omarchy.cn/omarchy-cn-x.x.x-x86.iso.sig`.

## Secure Boot

Secure Boot liek tavam datoram pārbaudīt, vai sāknēšanas ielādētājs (mazā programma, kas startē Omarchy) un kodols ir parakstīti, pirms tas tos startē, tāpēc nekas viltots nevar ielādēties sāknēšanas laikā. Ikdienas lietošanai tas tev nav vajadzīgs, bet dažām spēlēm ir, piemēram, [Fortnite](23-gaming.md#fortnite).

Tas darbojas lielākajā daļā Intel un AMD datoru un UEFI ARM64 datoros ar TPM 2.0, ARM SMMU un parakstītu ARM64 kodolu (`linux-omarchy-efi-signed`, piemēram, atbalstītos Snapdragon klēpjdatoros). Tas nav pieejams Mac datoros, Raspberry Pi, Steam Deck vai ARM datoros bez TPM 2.0 vai UEFI Secure Boot atslēgu pārvaldības.

Vienkāršākais veids, kā to iestatīt, ir _Setup > Security > Secure Boot_ Omarchy izvēlnē (`Super + Space`), kas tevi vada cauri iestatīšanai un pēc katras pārstartēšanas atveras no jauna. Ja šīs izvēlnes vienības tur nav, Secure Boot šajā instalācijā nav pieejams. Tālāk aprakstītie soļi ir tas pats, izdarīts ar roku. MSI platēs pārbaudi arī programmaparatūras priekšiestatījumu sadaļas [Secure Boot ieslēgšana](#turn-on-secure-boot) 4. solī.

Vairāki soļi notiek tavos UEFI iestatījumos, programmaparatūras iestatīšanas ekrānā, ko agrāk sauca par BIOS. `systemctl reboot --firmware-setup` pārstartē tieši tajā.

### Pirms sāc

Zini, no kā atsakies:

- Hibernācija nedarbojas, kamēr Secure Boot ir ieslēgts.
- Dažus vecākus momentuzņēmumus nevar atjaunot.

Pēc tam pārbaudi katru no šiem:

- **Windows ar BitLocker?** Pirms maini jebko savos UEFI iestatījumos, [apturi BitLocker](#windows-and-bitlocker).
- **Viss ir atjaunināts?** Palaid `omarchy update` un pārstartē, ja tas tev liek.
- **TPM 2.0 un IOMMU ir ieslēgti?** Savos UEFI iestatījumos ieslēdz **TPM 2.0**, drošības mikroshēmu tavā datorā (bieži sauktu par Intel PTT vai AMD fTPM), un **IOMMU**, kas norobežo to, ko ierīces var sasniegt atmiņā (Intel VT-d vai AMD-Vi).
- **Vai vari notīrīt Secure Boot atslēgas?** Taviem UEFI iestatījumiem ir jāļauj to darīt. Daži klēpjdatori, piemēram, daudzi Razer Blades, to neļauj un pagaidām nevar izmantot Secure Boot.
- **Joprojām esi uz Limine ar MBR disku?** Pirms Omarchy var pārslēgties uz systemd-boot Secure Boot vajadzībām, diskam, kurā ir tava EFI sistēmas partīcija, ir jāizmanto GPT. Pārslēgšanās apstājas pirms izmaiņu veikšanas, ja tā atrod MBR (`dos`).
- **Kurš sāknēšanas ielādētājs?** Palaid `omarchy boot backend`. Ja tas saka `limine`, tev ir jāizmanto izvēlne, nevis tālāk aprakstītie soļi, jo tā vispirms pārvieto tavu datoru uz systemd-boot, sāknēšanas ielādētāju, kas vajadzīgs Secure Boot. Tas prasa divas pārstartēšanas un nav atceļams. Pārvietošana izdzēš tavus vecākos momentuzņēmumus, un Windows var izkrist no sāknēšanas izvēlnes, tāpēc pirms sāc pārliecinies, ka tava datora paša sāknēšanas izvēlne var startēt Windows.

### Secure Boot ieslēgšana

1. Pārbaudi, vai tavs dators ir gatavs.

   ```bash
   sudo omarchy boot secure --check
   ```

   Ja tas neko neizdrukā, esi gatavs. Ja tas ziņo par problēmu, novērs to (skaties [Problēmu novēršanu](#troubleshooting)) un palaid pārbaudi vēlreiz.

2. Ja jau esi iestatījis Omarchy Secure Boot un saglabājis tā atslēgas vai pārvaldi savas atslēgas ar `sbctl`, pārej uz 3. soli. Ja paļaujies uz citām pielāgotām Secure Boot atslēgām, apstājies šeit un sazinies ar to, kurš pārvalda šīs atslēgas. To maiņa var apturēt citas operētājsistēmas sāknēšanos. Pretējā gadījumā pārstartē savos UEFI iestatījumos ar `systemctl reboot --firmware-setup` un veic tālāk aprakstītos soļus savai programmaparatūrai, lai ieietu Setup Mode. Saglabā savas galīgās izmaiņas un sāknē Omarchy.

3. Atpakaļ Omarchy ieraksti Secure Boot atslēgas:

   ```bash
   sudo omarchy boot secure enable
   ```

   Snapdragon X2 HP OmniBook Ultra 14 datorā pārstartē tieši UEFI iestatījumos ar `systemctl reboot --firmware-setup` un pirms Omarchy sāknēšanas iestati **Secure Boot** uz **Enabled**. Pirmajā sāknēšanā tūlīt pēc **Clear All Secure Boot Keys** HP programmaparatūra var vienu reizi noslaucīt jaunierakstītās atslēgas (pat ieejot UEFI tieši); ja UEFI joprojām rāda **Platform Key: Not Enrolled**, izej bez saglabāšanas, ieraksti vēl vienu reizi un pēc tam UEFI iespējo **Secure Boot**. Citos modeļos pārstartē kā parasti.

4. Lielākā daļa datoru pēc tam Secure Boot ieslēdz paši. Ja tavējais to nedara, ieslēdz to savos UEFI iestatījumos. ASUS platēs iestati arī **OS Type** uz **Windows UEFI Mode**.

   MSI platēs, ja tavos UEFI iestatījumos ir opcija **Secure Boot Preset**, pārliecinies, ka tā ir iestatīta uz **Maximum Security**, pat ja Secure Boot ieslēdzās automātiski. Dari to pirms BitLocker atsākšanas, ja to apturēji. Priekšiestatījums **Hardware/OS Compatibility** var atļaut sāknēšanas komponentus, kas neiztur paraksta pārbaudes.

5. Pārbaudi, vai tas darbojas. Katrai rindai ir jāsaka `PASS`:

   ```bash
   sudo omarchy boot secure status
   ```

6. Ja apturēji BitLocker, sāknējies Windows un [ieslēdz to atpakaļ](#windows-and-bitlocker).

### Secure Boot atslēgu dzēšana

Izmanto savai programmaparatūrai paredzētos soļus, lai ieietu Setup Mode. Citos zīmolos izvēlies opciju, kas dzēš **visas** Secure Boot atslēgas. **Restore Factory Keys** izvēlies tikai tad, kad šie soļi to prasa. Izvairies no **Reset All Keys** un **Reset BIOS Defaults**. Izvēlņu nosaukumi dažādos modeļos atšķiras, tāpēc pārbaudi sava datora rokasgrāmatu, ja nevari atrast opciju.

| Zīmols | Kur to atrast |
|---|---|
| **Dell / Alienware** | _Boot Configuration > Secure Boot > Expert Key Management_: iespējo **Custom Mode**, pēc tam **Delete All Keys**. Atstāj Custom Mode ieslēgtu. Modeļos ar InsydeH2O _Security_ izvēlni (piemēram, XPS 13 DX13260) iestati **Secure Boot** uz **Enabled**, **Select Secure Mode** uz **Audit Mode**, pēc tam sadaļā _Expert Key Management_ iespējo **Custom Mode** un iestati **Delete all Keys** uz **YES**; pieņem jebkuru apstiprinājuma kodu, kas tiek parādīts pārstartēšanas laikā. Skaties [Problēmu novēršanu](#troubleshooting). Ja pēc tam startēšanas laikā ekrāns galddatorā ar grafikas karti paliek melns, pievieno monitoru mātesplatei. |
| **Lenovo / ThinkPad** | _Security > Secure Boot_: **Clear All Secure Boot Keys**. Dažos modeļos **Reset to Setup Mode** tās visas nenotīra. |
| **ASUS** | _Boot > Secure Boot_: iestati **Secure Boot Mode** uz **Custom**, pēc tam _Key Management > Clear Secure Boot Keys_. |
| **MSI** | _Settings > Security > Secure Boot_: iestati **Secure Boot Mode** uz **Custom**, izslēdz **Provision Factory Default Keys**, pēc tam _Key Management > Delete All Secure Boot Variables_. |
| **Gigabyte / AORUS** | _Boot > Secure Boot_: iestati **Secure Boot Mode** uz **Custom**, pēc tam _Key Management > Reset to Setup Mode_. Atbildi nē, ja tas piedāvā **Reset without saving**. |
| **ASRock** | _Security > Secure Boot_: iestati **Secure Boot Mode** uz **Custom**, pēc tam _Key Management > Clear Secure Boot Keys_. |
| **HP / OMEN** | _Security > Secure Boot Configuration_ (vai _Boot Options_ OmniBook datorā): **Clear All Secure Boot Keys**, pēc tam apstiprini, kad pārstartē. |
| **Framework** | _Security > Secure Boot > PK Options_: izdzēs tikai **Platform Key (PK)**. PK dzēšanas laikā atstāj **Enforce Secure Boot** tādu, kāds tas ir. Izvairies no **Erase all Secure Boot Settings**, kas skartajā programmaparatūrā var paslēpt Secure Boot stāvokli no Linux. Ja jau izdzēsi atslēgas, izslēdz **Enforce Secure Boot**, izvēlies **Restore Secure Boot to Factory Settings**, pēc tam saglabā un vienu reizi sāknē Omarchy. Atgriezies programmaparatūrā, lai izdzēstu PK, un atstāj **Enforce Secure Boot** izslēgtu, līdz Omarchy ieraksta savas atslēgas. Pēc ierakstīšanas un pārstartēšanas, ja Secure Boot paliek izslēgts, UEFI atkal ieslēdz **Enforce Secure Boot**. |

### Windows un BitLocker

BitLocker ir Windows diska šifrēšana, un tas var pieprasīt savu atkopšanas atslēgu, kad mainās sāknēšanas iestatījums. Tāpēc, ja izmanto arī Windows ar BitLocker, apturi to, kamēr iestati Secure Boot. (Apturēšana šeit ir pietiekama. Omarchy instalēšana blakus Windows ir citādi: tam BitLocker ir [pilnībā jāizslēdz](04-dual-boot-install.md#bitlocker).)

Vispirms saglabā savu 48 ciparu atkopšanas atslēgu kaut kur citur, ne šajā datorā. Pēc tam, pirms maini jebkurus UEFI iestatījumus, Windows atver termināli kā administrators un palaid:

```powershell
manage-bde -protectors -disable C: -RebootCount 0
```

Kad esi gatavs BitLocker atkal ieslēgt, startē Windows no sava datora paša sāknēšanas izvēlnes un palaid šo administratora terminālī.

```powershell
manage-bde -protectors -enable C:
```

### Secure Boot izslēgšana

1. Ja izmanto Windows ar BitLocker, vispirms [apturi to](#windows-and-bitlocker).
2. Pārstartē savos UEFI iestatījumos ar `systemctl reboot --firmware-setup` un iestati **Secure Boot** uz **Disabled**.
3. Atpakaļ Omarchy palaid:

   ```bash
   sudo omarchy boot secure disable
   ```

4. Ja apturēji BitLocker, sāknējies Windows un [ieslēdz to atpakaļ](#windows-and-bitlocker).

### Problēmu novēršana

| Problēma | Risinājums |
|---|---|
| Pārbaude piemin DKMS moduļus | DKMS moduļi ir draiveri, ko tavs dators ir uzbūvējis pats, un Secure Boot tos nevar ielādēt. Noņem `-dkms` pakotni, ko tā nosauc, un tās atlikušo mapi `/var/lib/dkms`, vai aizstāj to ar Omarchy parakstīto versiju, piemēram, `linux-omarchy-nvidia-open` priekš `nvidia-open-dkms`. Xbox kontrolieriem palaid `omarchy install gaming xbox-controllers`. Parakstītiem draiveriem ir vajadzīgs, lai `linux-omarchy` būtu tavs vienīgais kodols un netiktu atturēts no atjauninājumiem. |
| Trūkst TPM 2.0 | Savos UEFI iestatījumos ieslēdz **TPM 2.0** (Intel PTT vai AMD fTPM). Ja ir PCR bankas iestatījums, izvēlies **SHA-256**. |
| IOMMU nav pieejams | Savos UEFI iestatījumos ieslēdz **Intel VT-d** vai **AMD-Vi**. |
| `iommu.passthrough=0 missing or overridden` | Palaid `sudo omarchy boot rebuild` un pārstartē. |
| `immutable` atslēgas kļūda ierakstīšanas laikā | Esoša programmaparatūras atslēga, iespējams, bloķē ierakstīšanu. Ja iestati ar jaunām atslēgām, izpildi [norādījumus savai programmaparatūrai](#clearing-secure-boot-keys), lai ieietu Setup Mode. |
| Iestatīšana turpina lūgt notīrīt atslēgas, vai UEFI piedāvā tikai **Audit Mode** | Skartajā Dell programmaparatūrā notīri visas Secure Boot atslēgas un UEFI izvēlies **Audit Mode**. XPS 13 DX13260 InsydeH2O programmaparatūrā (_Security_ cilnē) iestati **Secure Boot** uz **Enabled**, **Select Secure Mode** uz **Audit Mode**, pēc tam sadaļā _Expert Key Management_ iestati **Custom Mode** uz **Enabled** un **Delete all Keys** uz **YES**, un pieņem apstiprinājuma kodu, kas tiek parādīts pārstartēšanas laikā. Secure Boot piespiešana paliek izslēgta, kamēr programmaparatūra ir Audit Mode. Sāknē Omarchy un atver _Setup > Security > Secure Boot_. Izvēlies **Re-enroll Secure Boot keys**, ja tas tiek piedāvāts, pēc tam apstiprini **Enable Secure Boot now?** un izpildi vedņa pārstartēšanas norādījumus. |
| `SecureBoot=0` pēc pārstartēšanas | Savos UEFI iestatījumos ieslēdz **Secure Boot**. ASUS platēs iestati arī **OS Type** uz **Windows UEFI Mode**. |
| `extra signature` kļūda | Cits rīks, piemēram, `sbctl sign`, no jauna parakstīja Omarchy sāknēšanas failus. Palaid `sudo omarchy boot secure status` un izmanto `sudo sbctl remove-file <path>` katram ceļam, kas norādīts `sbctl tracking` rindā. Ja kļūda nosauc kodolu, pārinstalē to ar `sudo pacman -S linux-omarchy`. Ja tā nosauc ielādētāju, palaid `sudo pacman -S systemd-boot-omarchy-signed`. Pēc tam palaid `sudo omarchy boot rebuild`. Neizmanto `sbctl sign` Omarchy failiem. |
| Rūpnīcas atiestatīšana vai momentuzņēmuma atjaunošana atsakās darboties | Vispirms [izslēdz Secure Boot](#turn-off-secure-boot). |
