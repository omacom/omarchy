# Drošība

Omarchy drošību uztver ārkārtīgi nopietni. Šī ir domāta kā operētājsistēma, ko varat izmantot _Reālam darbam_ _Reālajā pasaulē_, kur klēpjdatora zaudēšana nevar novest pie drošības ārkārtas situācijas. Jau sākotnēji, bez nekā, kas jums jāiestata:

- **Pašreizējais Omarchy ISO šifrē jūsu sistēmu un failus.** Tas izmanto LUKS, standarta Linux diska šifrēšanu. Jūsu diska parole aizsargā jūsu failus, ja dators tiek pazaudēts vai nozagts. Vecākas instalācijas, iespējams, tika iestatītas bez šifrēšanas.
- **Ugunsmūris ir ieslēgts.** Visa ienākošā satiksme ir bloķēta, izņemot to nedaudz, kas nepieciešams mājas tīklam. Skatiet [ugunsmūri](#the-firewall).
- **Drošības labojumi pienāk ātri.** Arch, izplatīšana, uz kuras balstīts Omarchy, ir slīdoša izplatīšana, tāpēc labojums jebkurai ievainojamībai ir pieejams, tiklīdz tas ir sapakots. Palaidiet `omarchy update`, un jums tas ir.
- **Jūsu programmatūra nāk no īsa avotu saraksta.** Skatiet [no kurienes nāk jūsu programmatūra](#where-your-software-comes-from).

Pārējā šīs nodaļas daļa ir par to, ko varat mainīt: jūsu paroles, kad iekārta tās prasa, kā nodot iekārtu tālāk un Secure Boot. Par pirksta nospieduma un FIDO2 pieteikšanos skatiet [aparatūras autentifikāciju](38-hardware-authentication.md).

## Paroļu maiņa

Šifrētai instalācijai ir divas paroles: viena atbloķē disku sāknēšanas laikā, otra ir paredzēta pieteikšanās un `sudo` vajadzībām. Iestatīšana padara tās vienādas, un _Update > Password_ Omarchy izvēlnē (`Super + Space`) maina abas kopā, tāpēc tās paliek vienādas. Tā prasa pašreizējo diska paroli, pēc tam jauno, maina diska paroli un pēc tam iestata jūsu pieteikšanās paroli, lai tā sakristu.

- Iekārtā bez diska šifrēšanas tā maina tikai jūsu pieteikšanās paroli.
- Ja maiņa tiek pārtraukta, palaidiet _Update > Password_ vēlreiz. Tā prasīs paroli, kas pašlaik atbloķē disku, pabeigs maiņu un iestatīs jūsu pieteikšanās paroli uz to.
- Lai mainītu cita šifrēta diska paroli, terminālī palaidiet `omarchy drive password`.

## Sudo bez paroles

Dažkārt vēlaties, lai `sudo` pārstātu prasīt, visbiežāk, kad AI aģents jūsu vietā veic ilgu sistēmas darbu. _Setup > Security > Passwordless Sudo_ to ieslēdz, un tas paliek ieslēgts, arī pēc pārstartēšanas, līdz jūs to izslēdzat. Sarkana brīdinājuma ikona visu laiku atrodas blakus pārējiem indikatoriem augšējā joslā. Noklikšķiniet uz tās vai palaidiet komandu vēlreiz, lai izslēgtu sudo bez paroles. No termināļa tas ir `omarchy security passwordless sudo`.

Ja komanda ziņo par autorizācijas vai sakārtošanas kļūdu, atrisiniet to pirms mēģināt vēlreiz: kļūda nenozīmē, ka sudo bez paroles ir izslēgts.

Esiet skaidri apzināti šajā jautājumā: kamēr tas ir ieslēgts, jebkas, kas darbojas kā jūsu lietotājs, var darīt jebko kā root, netiekot prasīts. Tas ir viss mērķis, un tas ir arī viss risks.

## Diska bloķēšana

Datorā ar TPM 2.0 drošības mikroshēmu _Setup > Security > Disk Lock_ piesaista jūsu šifrēto disku šim datoram. Jūs joprojām ierakstāt to pašu diska paroli startēšanas laikā, bet tā darbojas tikai kopā ar mikroshēmu, tāpēc kāds, kurš izņem disku vai to kopē, nevar to atvērt tikai ar paroli. Jauna instalācija parasti to ieslēdz pati, kad dators to atbalsta, bet atstāj to izslēgtu šifrētam diskam, ko esat sagatavojis pats.

Ieslēdzot to, jūs saņemat atkopšanas atslēgu, ja vien diskam tādas jau nav. Saglabājiet to savā paroļu pārvaldniekā: tā atver disku, ja mikroshēma jebkad tiek atiestatīta vai nomainīta. Izvēlieties Disk Lock vēlreiz, lai to izslēgtu, kas jums jādara pirms diska pārvietošanas uz citu datoru vai mātesplates nomaiņas. Terminālī `omarchy security tpm` dara to pašu.

## Pieteikšanās bez paroles

Dažām iekārtām jāstartē bez neviena klāt, kas ierakstītu diska paroli: attāla iekārta, mājas serveris vai iekārta, ko esat nodevis aģentam. _Setup > Security > Passwordless Login_ ievieto atslēgu, kas atbloķē disku, sāknēšanas attēlā, tāpēc iekārta sāknējas tieši uz jūsu darbvirsmu. Pamodoties no miega režīma, tā arī pārstāj prasīt jūsu paroli. Tas paliek ieslēgts ar sarkanu brīdinājuma ikonu augšējā joslā, līdz jūs noklikšķināt uz tās ikonas vai palaidiet to vēlreiz, lai to izslēgtu, kas noņem atslēgu no diska.

Kamēr tas ir ieslēgts, šifrēšana vairs neaizsargā iekārtu pret kādu, kurš to paņem: atslēga ceļo tai līdzi. Ieslēdziet to tikai uz tik ilgu laiku, cik jums nepieciešams. (Par šādu iekārtu instalēšanu bez klātbūtnes skatiet [instalēšanu bez uzraudzības](06-unattended-installs.md).)

## SSH atslēgas

Katrs dators ar TPM, drošības mikroshēmu, kas iebūvēta lielākajā daļā klēpjdatoru kopš 2016. gada, var iegūt savu SSH atslēgu, kas piesaistīta šai mikroshēmai. Nekas slepens nekad netiek kopēts starp jūsu datoriem, un klēpjdatora zaudēšana nozīmē vienas atslēgas noņemšanu. Palaidiet `omarchy security ssh key`, lai redzētu šī datora publisko atslēgu. Pirmajā reizē tā izveido vienu.

Atslēga darbojas bez ieejas frāzes vai uzvednes, un tās fails ir nederīgs jebkurā citā iekārtā, tāpēc to nevar nokopēt un izmantot citur. Programma, kas šajā datorā darbojas kā jūs, joprojām var to izmantot, kamēr tā darbojas. TPM atslēgas ir ECDSA, nevis Ed25519, ko pieņem gan GitHub, gan OpenSSH.

Dators bez TPM, piemēram, Apple Silicon Mac, no Omarchy atslēgu nesaņem. Ņemiet savu, ar ieejas frāzi.

Lai izmantotu atslēgu starp saviem datoriem, pierakstieties ar `gh auth login`, lai SSH izvēlnē parādītu Publish un Revoke.

1. Izvēlieties _Setup > Security > SSH > Publish Key to GitHub_ katrā datorā vai palaidiet `omarchy security ssh publish`. Tā izveido atslēgu, ja tādas vēl nav, kopē to un atver GitHub lapu tās pievienošanai. Nosauciet to ar datora nosaukumu, lai jūs varētu tos atšķirt. Tas arī ļauj jums veikt `git push` caur SSH.
2. Datorā, kurā vēlaties pieteikties, izvēlieties _Setup > Security > SSH > Allow Logins_ un izvēlieties iegūt savas atslēgas no GitHub.
3. Kad pievienojat vai norakstāt datoru, izvēlieties _Setup > Security > SSH > Sync Keys from GitHub_ (vai palaidiet `omarchy security ssh sync`) tajos, kuros piesakāties. Tā pievieno atslēgas, kas publicētas kopš tā laika, un noņem tās, ko esat izdzēsis no GitHub. Atslēgas, ko pievienojāt ar roku, tiek atstātas mierā. Katrs konts ir piesaistīts tā GitHub konta ID, tāpēc, ja kāds cits jebkad pārņem jūsu lietotājvārdu, sinhronizācija atsakās, nevis ielaiž viņu atslēgas. Pēc sava konta pārdēvēšanas sinhronizējiet jauno nosaukumu.

Lai norakstītu datoru vai nogrieztu zaudētu datoru, izvēlieties _Setup > Security > SSH > Revoke Key on GitHub_ (vai palaidiet `omarchy security ssh revoke`). Tā atver GitHub lapu ar jūsu atslēgām un parāda šī datora pirksta nospiedumu, lai jūs varētu izdzēst pareizo, pēc tam sinhronizējiet kā 3. solī. Ja izdzēšat pēdējo atslēgu savā GitHub kontā, sinhronizācija atsakās, nevis izslēdz jūs, tāpēc noņemiet tās `github:` rindu no `~/.ssh/authorized_keys` ar roku.

Ja katrai sinhronizēta konta atslēgai jau ir vietējie SSH ierobežojumi, sinhronizācija ieraksta tā GitHub konta ID `# omarchy-ssh-sync` komentārā `~/.ssh/authorized_keys`. Noņemiet šo komentāru, lai pārtrauktu sinhronizāciju, saglabājot savas ierobežotās atslēgas.

GitHub noņem atslēgas, kas ar to nav izmantotas gadu. Dators, kas jebkad piesakās tikai jūsu citos datoros, šādi izkritīs, un nākamā sinhronizācija noņems tā piekļuvi.

## SSH aģents

Datorā ar TPM Omarchy jau sākotnēji palaiž SSH aģentu: TPM aģentu, kas tur šī datora atslēgu. Citas atslēgas, ko pievienojat ar `ssh-add`, nonāk OpenSSH paša aģentā aiz tā, tāpēc viens aģents apkalpo abus, un jūs ierakstāt atslēgas ieejas frāzi vienu reizi katrā pieteikšanās reizē.

Ja iepriekš iestatījāt vecāko gcr aģentu, Omarchy to atstāja mierā. Izvēlieties _Setup > Security > SSH > Switch to TPM_, lai pārietu, pēc tam izrakstieties un pierakstieties atpakaļ. Tas izveido šī datora atslēgu, un, ja `~/.ssh/config` nosūta ssh uz gcr, tas norāda šo rindu uz TPM aģentu un saglabā veco failu kā `~/.ssh/config.bak`. Palaidiet `ssh-add path/to/private-key` pēc katras pieteikšanās, lai atbloķētu atslēgu, ko gcr mēdza atbloķēt no jūsu atslēgu saišķa.

Ja SSH izmantojat 1Password, tā `IdentityAgent` rinda `~/.ssh/config` nosūta ssh garām šī datora atslēgai, un `omarchy security ssh key` tā saka. Noņemiet šo rindu, lai izmantotu TPM atslēgu, vai saglabājiet abas: `~/.config/systemd/user/ssh-tpm-agent.service.d/10-omarchy.conf` parāda, kā ļaut TPM aģentam sasniegt arī 1Password atslēgas.

## Ugunsmūris

Ugunsmūris pēc noklusējuma ir ieslēgts un bloķē visu ienākošo satiksmi, ar dažiem izņēmumiem:

| Atļauts ienākt | Kāpēc |
| --- | --- |
| 53317. ports | [LocalSend](https://localsend.org/) failu kopīgošana |
| Multicast DNS (5353. ports) | Ļauj printeriem un citām ierīcēm jūsu tīklā atrast vienai otru. Tas arī paziņo jūsu datora nosaukumu tur. |
| Ping, DHCP un UPnP atklāšana | UFW standarta atļaujas, tostarp adreses iegūšana no jūsu maršrutētāja |
| DNS vaicājumi no Docker konteineriem | Pieņemti tikai Docker tilta adresē (172.17.0.1), datora paša atrisinātājā, no privātajiem adrešu diapazoniem, ko Docker piešķir saviem konteineriem |

Vēl divas lietas ir bloķētas, ko jūs varētu gaidīt atvērtas:

- **SSH ir izslēgts**, līdz jūs to ieslēdzat caur _Setup > Security > SSH > Allow Logins_, kas autorizē jūsu SSH atslēgu, izslēdz pieteikšanos ar paroli un tikai pēc tam atver 22. portu (ar ātruma ierobežojumu pret brutālu spēku). _Stop Logins_ tajā pašā izvēlnē to atkal izslēdz.
- **Docker nevar nejauši atvērt portus pasaulei.** Omarchy izmanto [ufw-docker](https://github.com/chaifeng/ufw-docker) iestatījumu, lai jūsu konteineri netiktu pakļauti.

## No kurienes nāk jūsu programmatūra

Pēc noklusējuma Omarchy paļaujas tikai uz paketēm no Arch paša core/extra/multilib repozitorijiem (Arch Linux ARM repozitorijiem ARM iekārtās) un tā paša Omarchy Package Repository. Jūs varat instalēt programmatūru no AUR, bet bāzes instalācija to nedara. Tikai dažas izvēles instalācijas, piemēram, trešo pušu pārlūkprogrammas, velk no AUR.

Omarchy izplatīšanas infrastruktūra (ISO, Omarchy paketes, Arch spogulis) tiek mitināta Cloudflare CDN, aiz tā DDoS aizsardzības, kas to saglabā pieejamu. Viss ir parakstīts, skatiet [parakstīšanas atslēgas](#signing-keys).

## Jau lietotas iekārtas nodošana tālāk

Ja nododat savu iekārtu kādam citam, jums tā nav jāinstalē no jauna. Palaidiet _Remove > Factory Reset_ Omarchy izvēlnē, ierakstiet `reset`, lai apstiprinātu, ievadiet diska šifrēšanas paroli, ja tiek prasīts, un pārstartējiet.

Tas izdzēš katru lietotāja kontu un visu `/home`, izmet visas paketes un sistēmas izmaiņas, ko esat veicis kopš instalēšanas, un notīra iekārtas identitāti: tīkla savienojumus, resursdatora atslēgas un visu. Kas atgriežas, ir iestatīšanas vednis no pirmās sāknēšanas, gatavs tās jaunajam īpašniekam ievadīt savu vārdu un paroli, kas arī atbloķē disku, ja tas ir šifrēts.

Trīs lietas, kas jāzina vispirms:

- Tas darbojas, atjaunojot bāzes [momentuzņēmumu](48-system-snapshots.md), ko instalētājs uzņem, tāpēc tas ir pieejams tikai iekārtās, kas instalētas no Omarchy ISO.
- Rūpnīcas atiestatīšana nav droša dzēšana. Nešifrētā diskā tā izdzēš jūsu failus, un šifrētā diskā tā maina paroli, nepāršifrējot to, kas tur bija. Ja dati bija sensitīvi, pirms atkārtotas instalēšanas un iekārtas nodošanas izmantojiet diska ražotāja drošās dzēšanas procedūru.
- Ja ieslēdzāt Secure Boot, [izslēdziet to](#turn-off-secure-boot) pirms atiestatīšanas. Iekārta, kas tika pārvietota uz systemd-boot Secure Boot vajadzībām, atgriežas pie sākotnējā sāknēšanas ielādētāja, tāpēc tās nākamais īpašnieks iestata Secure Boot no sākuma.

## Parakstīšanas atslēgas

Katrs Omarchy ISO un pakete ir parakstīta, tāpēc jūs varat pārbaudīt, ka tas, ko lejupielādējāt, ir tas, ko Omarchy publicēja. Publiskā atslēga visiem ISO parakstiem un Omarchy repo paketēm ir `40DFB630FF42BCFFB047046CF0134EE680CAC571` ([pārbaudīt vietnē openpgp.org](https://keys.openpgp.org/search?q=pkgs%40omarchy.org)). Pakete `omarchy/omarchy-keyring` to arī satur, un tā jebkura turpmāka atslēgas maiņa sasniedz jūsu iekārtu.

Jūs varat atrast parakstu jebkuram ISO izlaidumam, pievienojot `.sig` tā URL, piemēram, `https://iso.omarchy.org/omarchy-x.x.x-x86.iso.sig`, `https://iso.omarchy.org/omarchy-x.x.x-aarch64.iso.sig` vai `https://iso.omarchy.org/omarchy-x.x.x-snapdragon.iso.sig`. Ķīnas izdevuma ISO sākas ar `omarchy-cn`, piemēram, `https://iso.omarchy.cn/omarchy-cn-x.x.x-x86.iso.sig`.

## Secure Boot

Secure Boot liek jūsu datoram pārbaudīt, ka sāknēšanas ielādētājs (mazā programma, kas startē Omarchy) un kodols ir parakstīti pirms to startēšanas, tāpēc nekas viltots nevar ielādēties sāknēšanas laikā. Jums tas nav vajadzīgs ikdienas lietošanai, bet dažām spēlēm vajag, piemēram, [Fortnite](23-gaming.md#fortnite).

Tas darbojas lielākajā daļā Intel un AMD PC un UEFI ARM64 iekārtās ar TPM 2.0, ARM SMMU un parakstītu ARM64 kodolu (`linux-omarchy-efi-signed`, piemēram, atbalstītos Snapdragon klēpjdatoros). Tas nav pieejams Mac datoros, Raspberry Pi, Steam Deck vai ARM iekārtās bez TPM 2.0 vai UEFI Secure Boot atslēgu pārvaldības.

Vienkāršākais veids to iestatīt ir _Setup > Security > Secure Boot_ Omarchy izvēlnē (`Super + Space`), kas jūs vadīs caur iestatīšanu un atvērsies pēc katras pārstartēšanas. Ja šīs izvēlnes vienuma tur nav, Secure Boot šajā instalācijā nav pieejams. Tālāk aprakstītie soļi ir tas pats, darīts ar roku. MSI platēs pārbaudiet arī aparātprogrammatūras priekšiestatījumu 4. solī sadaļā [Ieslēgt Secure Boot](#turn-on-secure-boot).

Vairāki soļi notiek jūsu UEFI iestatījumos, aparātprogrammatūras iestatīšanas ekrānā, ko agrāk sauca par BIOS. `systemctl reboot --firmware-setup` pārstartē tieši tajā.

### Pirms sākat

Ziniet, no kā atsakāties:

- Hibernācija nedarbojas, kamēr Secure Boot ir ieslēgts.
- Dažus vecākus momentuzņēmumus nevar atjaunot.

Pēc tam pārbaudiet katru no šiem:

- **Windows ar BitLocker?** [Apturiet BitLocker](#windows-and-bitlocker) pirms jebko maināt savos UEFI iestatījumos.
- **Aktuāls?** Palaidiet `omarchy update` un pārstartējiet, ja tas prasa.
- **TPM 2.0 un IOMMU ieslēgti?** Savos UEFI iestatījumos ieslēdziet **TPM 2.0**, drošības mikroshēmu jūsu datorā (bieži sauktu par Intel PTT vai AMD fTPM), un **IOMMU**, kas norobežo, ko ierīces var sasniegt atmiņā (Intel VT-d vai AMD-Vi).
- **Vai varat notīrīt Secure Boot atslēgas?** Jūsu UEFI iestatījumiem tas jāļauj. Daži klēpjdatori, piemēram, daudzi Razer Blades, to neļauj un vēl nevar izmantot Secure Boot.
- **Joprojām Limine ar MBR disku?** Pirms Omarchy var pārslēgties uz systemd-boot Secure Boot vajadzībām, diskam, kurā atrodas jūsu EFI sistēmas nodalījums, jāizmanto GPT. Pārslēgšanās apstājas pirms izmaiņu veikšanas, ja tā atrod MBR (`dos`).
- **Kurš sāknēšanas ielādētājs?** Palaidiet `omarchy boot backend`. Ja tas saka `limine`, jums jāizmanto izvēlne, nevis tālāk aprakstītie soļi, jo tas vispirms pārvieto jūsu datoru uz systemd-boot, sāknēšanas ielādētāju, kas Secure Boot nepieciešams. Tas prasa divas pārstartēšanas, un to nevar atsaukt. Pārvietošana izdzēš jūsu vecākos momentuzņēmumus, un Windows var izkrist no sāknēšanas izvēlnes, tāpēc pirms sākat pārliecinieties, ka jūsu datora paša sāknēšanas izvēlne var startēt Windows.

### Ieslēgt Secure Boot

1. Pārbaudiet, vai jūsu dators ir gatavs.

   ```bash
   sudo omarchy boot secure --check
   ```

   Ja tas neko neizdrukā, esat gatavs. Ja tas ziņo par problēmu, novērsiet to (skatiet [Problēmu novēršana](#troubleshooting)) un palaidiet pārbaudi vēlreiz.

2. Ja jau esat iestatījis Omarchy Secure Boot un saglabājis tā atslēgas vai pārvaldāt savas atslēgas ar `sbctl`, pārejiet uz 3. soli. Ja paļaujaties uz citām pielāgotām Secure Boot atslēgām, apstājieties šeit un sazinieties ar to, kurš pārvalda šīs atslēgas. To notīrīšana var neļaut citai operētājsistēmai sāknēties. Citādi pārstartējiet savos UEFI iestatījumos ar `systemctl reboot --firmware-setup`, notīriet visas Secure Boot atslēgas, kā parādīts tabulā zemāk, pēc tam saglabājiet un izejiet.

3. Atpakaļ Omarchy vidē reģistrējiet Secure Boot atslēgas:

   ```bash
   sudo omarchy boot secure enable
   ```

   Snapdragon X2 HP OmniBook Ultra 14 gadījumā pārstartējiet tieši UEFI iestatījumos ar `systemctl reboot --firmware-setup` un iestatiet **Secure Boot** uz **Enabled** pirms Omarchy sāknēšanas. Pirmajā sāknēšanā tūlīt pēc **Clear All Secure Boot Keys** HP aparātprogrammatūra var vienreiz izdzēst tikko reģistrētās atslēgas (pat ieejot UEFI tieši); ja UEFI joprojām rāda **Platform Key: Not Enrolled**, izejiet bez saglabāšanas, reģistrējiet vēlreiz, pēc tam iespējojiet **Secure Boot** UEFI. Citos modeļos pārstartējiet parasti.

4. Lielākā daļa datoru pēc tam paši ieslēdz Secure Boot. Ja jūsējais to nedara, ieslēdziet to savos UEFI iestatījumos. ASUS platēs iestatiet arī **OS Type** uz **Windows UEFI Mode**.

   MSI platēs, ja jūsu UEFI iestatījumos ir opcija **Secure Boot Preset**, pārliecinieties, ka tā ir iestatīta uz **Maximum Security**, pat ja Secure Boot ieslēdzās automātiski. Dariet to pirms BitLocker atsākšanas, ja to apturējāt. Priekš iestatījums **Hardware/OS Compatibility** var atļaut sāknēšanas komponentus, kas neiztur paraksta pārbaudes.

5. Pārbaudiet, vai tas darbojas. Katrai rindai jāsaka `PASS`:

   ```bash
   sudo omarchy boot secure status
   ```

6. Ja apturējāt BitLocker, sāknējiet Windows un [ieslēdziet to atpakaļ](#windows-and-bitlocker).

### Secure Boot atslēgu notīrīšana

Izvēlieties opciju, kas notīra **visas** atslēgas. Neizvēlieties **Restore Factory Keys**, **Reset All Keys** vai **Reset BIOS Defaults**. Izvēlņu nosaukumi atšķiras starp modeļiem, tāpēc pārbaudiet sava datora rokasgrāmatu, ja nevarat to atrast.

| Zīmols | Kur to atrast |
|---|---|
| **Dell / Alienware** | _Boot Configuration > Secure Boot > Expert Key Management_: iespējojiet **Custom Mode**, pēc tam **Delete All Keys**. Atstājiet Custom Mode ieslēgtu. Modeļos ar InsydeH2O _Security_ izvēlni (piemēram, XPS 13 DX13260) iestatiet **Secure Boot** uz **Enabled**, **Select Secure Mode** uz **Audit Mode**, pēc tam sadaļā _Expert Key Management_ iespējojiet **Custom Mode** un iestatiet **Delete all Keys** uz **YES**; pieņemiet jebkuru apstiprinājuma kodu, kas parādīts pārstartēšanas laikā. Skatiet [Problēmu novēršana](#troubleshooting). Ja pēc tam startēšanas laikā ekrāns paliek melns galddatorā ar grafikas karti, pievienojiet monitoru mātesplatei. |
| **Lenovo / ThinkPad** | _Security > Secure Boot_: **Clear All Secure Boot Keys**. Dažos modeļos **Reset to Setup Mode** visas tās nenotīra. |
| **ASUS** | _Boot > Secure Boot_: iestatiet **Secure Boot Mode** uz **Custom**, pēc tam _Key Management > Clear Secure Boot Keys_. |
| **MSI** | _Settings > Security > Secure Boot_: iestatiet **Secure Boot Mode** uz **Custom**, izslēdziet **Provision Factory Default Keys**, pēc tam _Key Management > Delete All Secure Boot Variables_. |
| **Gigabyte / AORUS** | _Boot > Secure Boot_: iestatiet **Secure Boot Mode** uz **Custom**, pēc tam _Key Management > Reset to Setup Mode_. Atbildiet nē, ja tas piedāvā **Reset without saving**. |
| **ASRock** | _Security > Secure Boot_: iestatiet **Secure Boot Mode** uz **Custom**, pēc tam _Key Management > Clear Secure Boot Keys_. |
| **HP / OMEN** | _Security > Secure Boot Configuration_ (vai _Boot Options_ OmniBook gadījumā): **Clear All Secure Boot Keys**, pēc tam apstipriniet, kad pārstartējat. |
| **Framework** | _Security > Secure Boot > Erase all Secure Boot Settings_. Atstājiet **Enforce Secure Boot** ieslēgtu. |

### Windows un BitLocker

BitLocker ir Windows diska šifrēšana, un tas var pieprasīt savu atkopšanas atslēgu, kad mainās sāknēšanas iestatījums. Tāpēc, ja izmantojat arī Windows ar BitLocker, apturiet to, kamēr iestatāt Secure Boot. (Apturēšana šeit ir pietiekama. Omarchy instalēšana blakus Windows ir citādi: tam BitLocker jābūt [pilnībā izslēgtam](04-dual-boot-install.md#bitlocker).)

Vispirms saglabājiet savu 48 ciparu atkopšanas atslēgu kaut kur citur, nevis šajā datorā. Pēc tam, pirms maināt jebkurus UEFI iestatījumus, atveriet termināli kā administrators Windows vidē un palaidiet:

```powershell
manage-bde -protectors -disable C: -RebootCount 0
```

Kad esat gatavs ieslēgt BitLocker atpakaļ, startējiet Windows no sava datora paša sāknēšanas izvēlnes un palaidiet to administratora terminālī.

```powershell
manage-bde -protectors -enable C:
```

### Izslēgt Secure Boot

1. Ja izmantojat Windows ar BitLocker, vispirms [apturiet to](#windows-and-bitlocker).
2. Pārstartējiet savos UEFI iestatījumos ar `systemctl reboot --firmware-setup` un iestatiet **Secure Boot** uz **Disabled**.
3. Atpakaļ Omarchy vidē palaidiet:

   ```bash
   sudo omarchy boot secure disable
   ```

4. Ja apturējāt BitLocker, sāknējiet Windows un [ieslēdziet to atpakaļ](#windows-and-bitlocker).

### Problēmu novēršana

| Problēma | Labojums |
|---|---|
| Pārbaude piemin DKMS moduļus | DKMS moduļi ir draiveri, ko jūsu dators izveidoja pats, un Secure Boot tos nevar ielādēt. Noņemiet `-dkms` paketi, ko tā nosauc, un tās atlikušo mapi `/var/lib/dkms`, vai aizstājiet to ar Omarchy parakstīto versiju, piemēram, `linux-omarchy-nvidia-open` priekš `nvidia-open-dkms`. Xbox kontrolieriem palaidiet `omarchy install gaming xbox-controllers`. Parakstītiem draiveriem nepieciešams, lai `linux-omarchy` būtu jūsu vienīgais kodols un netiktu aizturēts no atjauninājumiem. |
| Trūkst TPM 2.0 | Ieslēdziet **TPM 2.0** (Intel PTT vai AMD fTPM) savos UEFI iestatījumos. Ja ir PCR bankas iestatījums, izvēlieties **SHA-256**. |
| IOMMU nav pieejams | Ieslēdziet **Intel VT-d** vai **AMD-Vi** savos UEFI iestatījumos. |
| `iommu.passthrough=0 missing or overridden` | Palaidiet `sudo omarchy boot rebuild` un pārstartējiet. |
| `immutable` atslēgas kļūda reģistrēšanas laikā | Jūsu aparātprogrammatūra, iespējams, notīrīja tikai vienu atslēgu. Ja iestatāt ar jaunām atslēgām, izmantojiet opciju, kas notīra **visas** Secure Boot atslēgas. |
| Iestatīšana turpina lūgt notīrīt atslēgas, vai UEFI piedāvā tikai **Audit Mode** | Skartajā Dell aparātprogrammatūrā notīriet visas Secure Boot atslēgas un izvēlieties **Audit Mode** UEFI. XPS 13 DX13260 InsydeH2O aparātprogrammatūrā (_Security_ cilnē) iestatiet **Secure Boot** uz **Enabled**, **Select Secure Mode** uz **Audit Mode**, pēc tam sadaļā _Expert Key Management_ iestatiet **Custom Mode** uz **Enabled** un **Delete all Keys** uz **YES** un pieņemiet apstiprinājuma kodu, kas parādīts pārstartēšanas laikā. Secure Boot piespiešana paliek izslēgta, kamēr aparātprogrammatūra ir Audit Mode. Sāknējiet Omarchy un atveriet _Setup > Security > Secure Boot_. Izvēlieties **Re-enroll Secure Boot keys**, ja tiek piedāvāts, pēc tam apstipriniet **Enable Secure Boot now?** un izpildiet vedņa pārstartēšanas norādījumus. |
| `SecureBoot=0` pēc pārstartēšanas | Ieslēdziet **Secure Boot** savos UEFI iestatījumos. ASUS platēs iestatiet arī **OS Type** uz **Windows UEFI Mode**. |
| `extra signature` kļūda | Cits rīks, piemēram, `sbctl sign`, atkārtoti parakstīja Omarchy sāknēšanas failus. Palaidiet `sudo omarchy boot secure status` un izmantojiet `sudo sbctl remove-file <path>` katram ceļam, kas norādīts `sbctl tracking` rindā. Ja kļūda nosauc kodolu, pārinstalējiet to ar `sudo pacman -S linux-omarchy`. Ja tā nosauc ielādētāju, palaidiet `sudo pacman -S systemd-boot-omarchy-signed`. Pēc tam palaidiet `sudo omarchy boot rebuild`. Neizmantojiet `sbctl sign` Omarchy failos. |
| Rūpnīcas atiestatīšana vai momentuzņēmuma atjaunošana atsakās darboties | Vispirms [izslēdziet Secure Boot](#turn-off-secure-boot). |
