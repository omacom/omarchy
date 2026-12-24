# Drošība

Omarchy uztver drošību ārkārtīgi nopietni. Šī ir paredzēta kā operētājsistēma, ko varat izmantot _Reāla darba_ veikšanai _Reālajā pasaulē_, kur klēpjdatora pazaudēšana nevar novest pie drošības ārkārtas situācijas. Jau sākotnēji, jums neko neiestatot:

- **Pašreizējais Omarchy ISO šifrē jūsu sistēmu un failus.** Tas izmanto LUKS, standarta Linux diska šifrēšanu. Jūsu diska parole aizsargā jūsu failus, ja dators tiek pazaudēts vai nozagts. Vecākas instalācijas var būt uzstādītas bez šifrēšanas.
- **Ugunsmūris ir ieslēgts.** Visa ienākošā datplūsma tiek bloķēta, izņemot to mazumiņu, kas nepieciešams mājas tīklam. Skatiet [ugunsmūri](#the-firewall).
- **Drošības labojumi pienāk ātri.** Arch, izplatīšana, uz kuras Omarchy ir būvēts, ir ritoša izplatīšana, tāpēc jebkuras ievainojamības labojums ir pieejams, tiklīdz tas ir sapakots. Palaidiet `omarchy update`, un tas jums ir.
- **Jūsu programmatūra nāk no īsa avotu saraksta.** Skatiet [no kurienes nāk jūsu programmatūra](#where-your-software-comes-from).

Pārējā šīs nodaļas daļa ir par to, ko varat mainīt: jūsu paroles, kad iekārta tās prasa, kā nodot iekārtu tālāk un Secure Boot. Par pirksta nospieduma un FIDO2 pieteikšanos skatiet [aparatūras autentifikāciju](38-hardware-authentication.md).

## Paroļu maiņa

Šifrētai instalācijai ir divas paroles: viena atbloķē disku sāknēšanas laikā, otra ir paredzēta pieteikšanai un `sudo`. Uzstādīšana padara tās vienādas, un _Update > Password_ Omarchy izvēlnē (`Super + Space`) maina abas kopā, tāpēc tās paliek vienādas. Tā prasa pašreizējo diska paroli, pēc tam jauno, maina diska paroli un pēc tam iestata jūsu pieteikšanās paroli tā, lai tā sakristu.

- Iekārtā bez diska šifrēšanas tā maina tikai jūsu pieteikšanās paroli.
- Ja maiņa tiek pārtraukta, palaidiet _Update > Password_ vēlreiz. Tā prasa paroli, kas tagad atbloķē disku, pabeidz maiņu un iestata jūsu pieteikšanās paroli uz to.
- Lai mainītu cita šifrēta diska paroli, palaidiet `omarchy drive password` terminālī.

## Sudo bez paroles

Reizēm vēlaties, lai `sudo` pārstātu prasīt, visbiežāk tad, kad AI agents jūsu vietā veic ilgu sistēmas darbu. _Setup > Security > Passwordless Sudo_ to ieslēdz, un tas paliek ieslēgts, arī pēc pārstartēšanas, līdz to izslēdzat. Visu laiku augšējā joslā blakus citiem indikatoriem atrodas sarkana brīdinājuma ikona. Noklikšķiniet uz tās vai palaidiet komandu vēlreiz, lai izslēgtu sudo bez paroles. Terminālī tas ir `omarchy security passwordless sudo`.

Ja komanda ziņo par autorizācijas vai tīrīšanas kļūdu, novērsiet to pirms mēģināt vēlreiz: kļūda nenozīmē, ka sudo bez paroles ir izslēgts.

Esiet par šo skaidrībā: kamēr tas ir ieslēgts, jebkas, kas darbojas ar jūsu lietotāju, var darīt jebko kā root bez jautāšanas. Tas ir viss mērķis, un tas ir arī viss risks.

## Diska bloķēšana

Datorā ar TPM 2.0 drošības mikroshēmu _Setup > Security > Disk Lock_ piesaista jūsu šifrēto disku šim datoram. Jūs joprojām startēšanas laikā ierakstāt to pašu diska paroli, bet tā darbojas tikai kopā ar mikroshēmu, tāpēc kāds, kurš izņem disku vai to kopē, nevar to atvērt tikai ar paroli. Jauna instalācija parasti to ieslēdz pati, kad dators to atbalsta, bet atstāj to izslēgtu šifrētam diskam, ko sagatavojāt paši.

Ieslēdzot to, jūs saņemat atkopšanas atslēgu, ja vien diskam tādas vēl nav. Saglabājiet to savā paroļu pārvaldniekā: tā atver disku, ja mikroshēma kādreiz tiek atiestatīta vai nomainīta. Izvēlieties Disk Lock vēlreiz, lai to izslēgtu, kas jums jādara pirms diska pārvietošanas uz citu datoru vai mātesplates nomaiņas. Terminālī `omarchy security tpm` dara to pašu.

## Pieteikšanās bez paroles

Dažām iekārtām jāsākas bez neviena klāt, kas ierakstītu diska paroli: attālinātai iekārtai, mājas serverim vai tādai, ko esat nodevuši agentam. _Setup > Security > Passwordless Login_ ievieto atslēgu, kas atbloķē disku, sāknēšanas attēlā, tāpēc iekārta sāknējas tieši uz jūsu darbvirsmu. Pamošanās no miega režīma arī pārstāj prasīt jūsu paroli. Tas paliek ieslēgts, ar sarkanu brīdinājuma ikonu augšējā joslā, līdz noklikšķināt uz tās ikonas vai palaidiet to vēlreiz, lai to izslēgtu, kas noņem atslēgu no diska.

Kamēr tas ir ieslēgts, šifrēšana vairs nepasargā iekārtu pret kādu, kurš to paņem: atslēga ceļo tai līdzi. Ieslēdziet to tikai uz tik ilgu laiku, cik nepieciešams. (Par šādu iekārtu instalēšanu bez uzraudzības skatiet [instalēšanu bez uzraudzības](06-unattended-installs.md).)

## SSH atslēgas

Katram datoram ar TPM, drošības mikroshēmu, kas iebūvēta lielākajā daļā klēpjdatoru kopš 2016. gada, var būt sava SSH atslēga, kas piesaistīta tai mikroshēmai. Nekas slepens nekad netiek kopēts starp jūsu datoriem, un klēpjdatora pazaudēšana nozīmē vienas atslēgas noņemšanu. Palaidiet `omarchy security ssh key`, lai redzētu šī datora publisko atslēgu. Pirmajā reizē tā izveido vienu.

Atslēga darbojas bez ieejas frāzes vai uzvednes, un tās fails ir bezjēdzīgs jebkurā citā iekārtā, tāpēc to nevar nokopēt un izmantot citur. Programma, kas darbojas ar jūsu lietotāju šajā datorā, to joprojām var izmantot, kamēr tā darbojas. TPM atslēgas ir ECDSA, nevis Ed25519, ko GitHub un OpenSSH abi pieņem.

Dators bez TPM, piemēram, Apple Silicon Mac, no Omarchy atslēgu nesaņem. Atvediet savu, ar ieejas frāzi.

Lai izmantotu atslēgu starp saviem datoriem, piesakieties ar `gh auth login`, lai SSH izvēlnē parādītu Publish un Revoke.

1. Izvēlieties _Setup > Security > SSH > Publish Key to GitHub_ katrā datorā vai palaidiet `omarchy security ssh publish`. Tas izveido atslēgu, ja tādas vēl nav, kopē to un atver GitHub lapu tās pievienošanai. Nosaukiet to ar datora nosaukumu, lai varētu tos atšķirt. Tas arī ļauj jums veikt `git push` pa SSH.
2. Datorā, kurā vēlaties pieteikties, izvēlieties _Setup > Security > SSH > Allow Logins_ un izvēlieties paņemt savas atslēgas no GitHub.
3. Kad pievienojat vai norakstāt datoru, izvēlieties _Setup > Security > SSH > Sync Keys from GitHub_ (vai palaidiet `omarchy security ssh sync`) tajos, kuros piesakāties. Tas pievieno atslēgas, kas publicētas kopš tā laika, un noņem tās, kuras esat izdzēsuši no GitHub. Atslēgas, ko pievienojāt ar roku, tiek atstātas mierā. Katrs konts ir piesaistīts savam GitHub konta ID, tāpēc, ja kāds cits kādreiz pārņem jūsu lietotājvārdu, sinhronizācija atsakās, nevis ielaiž viņu atslēgas. Pēc sava konta pārdēvēšanas sinhronizējiet jauno nosaukumu.

Lai norakstītu datoru vai nogrieztu zaudētu, izvēlieties _Setup > Security > SSH > Revoke Key on GitHub_ (vai palaidiet `omarchy security ssh revoke`). Tas atver GitHub lapu ar jūsu atslēgām un parāda šī datora pirksta nospiedumu, lai varētu izdzēst pareizo, un pēc tam sinhronizējiet kā 3. solī. Ja izdzēšat pēdējo atslēgu savā GitHub kontā, sinhronizācija atsakās, nevis izslēdz jūs, tāpēc noņemiet tās `github:` rindu no `~/.ssh/authorized_keys` ar roku.

Ja katrai sinhronizēta konta atslēgai jau ir vietējie SSH ierobežojumi, sinhronizācija ieraksta tā GitHub konta ID `# omarchy-ssh-sync` komentārā `~/.ssh/authorized_keys`. Noņemiet to komentāru, lai pārtrauktu sinhronizāciju, vienlaikus saglabājot jūsu ierobežotās atslēgas.

GitHub noņem atslēgas, kas ar to nav izmantotas gadu. Dators, kas tikai piesakās jūsu citos datoros, šādā veidā atkritīs, un nākamā sinhronizācija noņems tā piekļuvi.

## SSH agents

Datorā ar TPM Omarchy jau sākotnēji palaiž SSH agentu: TPM agentu, kas tur šī datora atslēgu. Citas atslēgas, ko pievienojat ar `ssh-add`, nonāk OpenSSH paša agentā aiz tā, tāpēc viens agents apkalpo abus, un jūs ierakstāt atslēgas ieejas frāzi vienu reizi katrā pieteikšanās reizē.

Ja pirms tam iestatījāt vecāku gcr agentu, Omarchy to atstāja mierā. Izvēlieties _Setup > Security > SSH > Switch to TPM_, lai pārietu, pēc tam izrakstieties un pierakstieties atpakaļ. Tas izveido šī datora atslēgu, un, ja `~/.ssh/config` sūta ssh uz gcr, tas norāda to rindu uz TPM agentu un saglabā veco failu kā `~/.ssh/config.bak`. Palaidiet `ssh-add path/to/private-key` pēc katras pieteikšanās, lai atbloķētu atslēgu, ko gcr mēdza atbloķēt no jūsu atslēgu gredzena.

Ja SSH izmantojat 1Password, tā `IdentityAgent` rinda `~/.ssh/config` sūta ssh garām šī datora atslēgai, un `omarchy security ssh key` tā saka. Noņemiet to rindu, lai izmantotu TPM atslēgu, vai saglabājiet abus: `~/.config/systemd/user/ssh-tpm-agent.service.d/10-omarchy.conf` parāda, kā ļaut TPM agentam sasniegt arī 1Password atslēgas.

## Ugunsmūris

Ugunsmūris pēc noklusējuma ir ieslēgts un bloķē visu ienākošo datplūsmu, ar dažiem izņēmumiem:

| Atļauts iekšā | Kāpēc |
| --- | --- |
| Port 53317 | [LocalSend](https://localsend.org/) failu koplietošana |
| Multicast DNS (port 5353) | Ļauj printeriem un citām ierīcēm jūsu tīklā atrast vienai otru. Tas tur arī paziņo jūsu datora nosaukumu. |
| Ping, DHCP, and UPnP discovery | UFW standarta atļaujas, ieskaitot adreses iegūšanu no jūsu rūtera |
| DNS pieprasījumi no Docker konteineriem | Pieņemti tikai Docker tilta adresē (172.17.0.1), datora paša atrisinātājā, no privāto adrešu diapazoniem, ko Docker piešķir saviem konteineriem |

Vēl divas lietas ir bloķētas, kuras jūs varētu gaidīt atvērtas:

- **SSH ir izslēgts**, līdz to ieslēdzat pa _Setup > Security > SSH > Allow Logins_, kas autorizē jūsu SSH atslēgu, izslēdz pieteikšanos ar paroli un tikai tad atver 22. portu (ar ātruma ierobežojumu pret brutāla spēka uzbrukumiem). _Stop Logins_ tajā pašā izvēlnē to atkal izslēdz.
- **Docker nevar nejauši atvērt portus pasaulei.** Omarchy izmanto [ufw-docker](https://github.com/chaifeng/ufw-docker) iestatījumu, lai jūsu konteineri netiktu atklāti.

## No kurienes nāk jūsu programmatūra

Pēc noklusējuma Omarchy paļaujas tikai uz pakotnēm no Arch paša core/extra/multilib repozitorijiem (Arch Linux ARM uz ARM iekārtām) un sava Omarchy Package Repository. Jūs varat instalēt programmatūru no AUR, bet bāzes instalācija to nedara. Tikai dažas izvēles instalācijas, piemēram, trešo pušu pārlūki, ņem no AUR.

Omarchy izplatīšanas infrastruktūra (ISO, Omarchy pakotnes, Arch spogulis) tiek mitināta Cloudflare CDN, aiz tā DDoS aizsardzības, kas to uztur pieejamu. Viss ir parakstīts, skatiet [parakstīšanas atslēgas](#signing-keys).

## Iekārtas, ko jau esat izmantojuši, nodošana tālāk

Ja nododat savu iekārtu kādam citam, jums tā nav jāpārinstalē. Palaidiet _Remove > Factory Reset_ Omarchy izvēlnē, ierakstiet `reset`, lai apstiprinātu, ievadiet sava diska šifrēšanas paroli, ja tiek prasīts, un pārstartējiet.

Tas izdzēš katru lietotāja kontu un visu `/home`, izmet visas pakotnes un sistēmas izmaiņas, ko veicāt kopš instalēšanas, un notīra iekārtas identitāti: tīkla savienojumus, resursdatora atslēgas un visu. Kas atgriežas, ir iestatīšanas vednis no pirmās sāknēšanas, gatavs tā jaunajam īpašniekam ievadīt savu vārdu un paroli, kas arī atbloķē disku, ja tas ir šifrēts.

Trīs lietas, kas jāzina vispirms:

- Tas darbojas, atjaunojot bāzes [momentuzņēmumu](48-system-snapshots.md), ko instalētājs uzņem, tāpēc tas ir pieejams tikai iekārtās, kas instalētas no Omarchy ISO.
- Rūpnīcas atiestatīšana nav droša dzēšana. Nešifrētā diskā tā izdzēš jūsu failus, un šifrētā diskā tā maina paroli, nepāršifrējot to, kas tur bija. Ja dati bija sensitīvi, pirms pārinstalēšanas un iekārtas nodošanas izmantojiet diska ražotāja drošās dzēšanas procedūru.
- Ja ieslēdzāt Secure Boot, [izslēdziet to](#turn-off-secure-boot) pirms atiestatīšanas. Iekārta, kas Secure Boot dēļ tika pārvietota uz systemd-boot, atgriežas pie sava sākotnējā sāknēšanas ielādētāja, tāpēc tās nākamais īpašnieks iestata Secure Boot no sākuma.

## Parakstīšanas atslēgas

Katrs Omarchy ISO un pakotne ir parakstīta, tāpēc varat pārbaudīt, ka tas, ko lejupielādējāt, ir tas, ko Omarchy publicēja. Publiskā atslēga visiem ISO parakstiem un Omarchy repo pakotnēm ir `40DFB630FF42BCFFB047046CF0134EE680CAC571` ([pārbaudīt vietnē openpgp.org](https://keys.openpgp.org/search?q=pkgs%40omarchy.org)). `omarchy/omarchy-keyring` pakotne to arī satur, un tā jebkura nākotnes atslēgas maiņa sasniedz jūsu iekārtu.

Jūs varat atrast parakstu jebkuram ISO laidienam, pievienojot `.sig` tā URL, piemēram, `https://iso.omarchy.org/omarchy-x.x.x-x86.iso.sig`, `https://iso.omarchy.org/omarchy-x.x.x-aarch64.iso.sig` vai `https://iso.omarchy.org/omarchy-x.x.x-snapdragon.iso.sig`. Ķīnas izdevuma ISO sākas ar `omarchy-cn` tā vietā, piemēram, `https://iso.omarchy.cn/omarchy-cn-x.x.x-x86.iso.sig`.

## Secure Boot

Secure Boot liek jūsu datoram pārbaudīt, ka sāknēšanas ielādētājs (mazā programma, kas palaiž Omarchy) un kodols ir parakstīti, pirms tas tos palaiž, tāpēc nekas viltots nevar ielādēties sāknēšanas laikā. Jums tas nav vajadzīgs ikdienas lietošanai, bet dažām spēlēm ir, piemēram, [Fortnite](23-gaming.md#fortnite).

Tas darbojas lielākajā daļā Intel un AMD PC, un UEFI ARM64 iekārtās ar TPM 2.0, ARM SMMU un parakstīto ARM64 kodolu (`linux-omarchy-efi-signed`, piemēram, atbalstītajos Snapdragon klēpjdatoros). Tas nav pieejams Mac, Raspberry Pi, Steam Deck, HP ZBook Ultra G3a 16 vai ARM iekārtās bez TPM 2.0 vai UEFI Secure Boot atslēgu pārvaldības. ZBook nepieciešama miega režīma apiešana, kas konfliktē ar Secure Boot.

Vienkāršākais veids, kā to iestatīt, ir _Setup > Security > Secure Boot_ Omarchy izvēlnē (`Super + Space`), kas jūs vada caur iestatīšanu un atveras no jauna pēc katras pārstartēšanas. Ja tās izvēlnes vienuma tur nav, Secure Boot šajā instalācijā nav pieejams. Tālāk norādītās darbības ir tas pats, kas izdarīts ar roku. MSI platēs pārbaudiet arī programmaparatūras priekšiestatījumu 4. solī sadaļā [Ieslēgt Secure Boot](#turn-on-secure-boot).

Vairāki soļi notiek jūsu UEFI iestatījumos, programmaparatūras iestatīšanas ekrānā, ko agrāk sauca par BIOS. `systemctl reboot --firmware-setup` pārstartē tieši tajā.

### Pirms sākat

Ziniet, no kā atsakāties:

- Hibernācija nedarbojas, kamēr Secure Boot ir ieslēgts.
- Dažus vecākus momentuzņēmumus nevar atjaunot.

Pēc tam pārbaudiet katru no šiem:

- **Windows ar BitLocker?** [Apturiet BitLocker](#windows-and-bitlocker) pirms jebkādu izmaiņu veikšanas jūsu UEFI iestatījumos.
- **Atjaunināts?** Palaidiet `omarchy update` un pārstartējiet, ja tas lūdz.
- **TPM 2.0 un IOMMU ieslēgti?** Savos UEFI iestatījumos ieslēdziet **TPM 2.0**, drošības mikroshēmu jūsu datorā (bieži sauktu Intel PTT vai AMD fTPM), un **IOMMU**, kas norobežo, ko ierīces var sasniegt atmiņā (Intel VT-d vai AMD-Vi).
- **Vai varat notīrīt Secure Boot atslēgas?** Jūsu UEFI iestatījumiem tas jāļauj. Daži klēpjdatori, piemēram, daudzi Razer Blades, to neļauj un pagaidām nevar izmantot Secure Boot.
- **Joprojām uz Limine ar MBR disku?** Pirms Omarchy var pārslēgties uz systemd-boot Secure Boot vajadzībām, diskam, kurā atrodas jūsu EFI sistēmas nodalījums, jāizmanto GPT. Pārslēgšanās apstājas pirms izmaiņu veikšanas, ja tā atrod MBR (`dos`).
- **Kurš sāknēšanas ielādētājs?** Palaidiet `omarchy boot backend`. Ja tas saka `limine`, jums jāizmanto izvēlne, nevis tālāk norādītās darbības, jo tā vispirms pārvieto jūsu datoru uz systemd-boot, sāknēšanas ielādētāju, kas Secure Boot vajadzīgs. Tas prasa divas pārstartēšanas un nevar tikt atsaukts. Pārvietošana izdzēš jūsu vecākus momentuzņēmumus, un Windows var nokrist no sāknēšanas izvēlnes, tāpēc pirms sākat pārliecinieties, ka jūsu datora paša sāknēšanas izvēlne var palaist Windows.

### Ieslēgt Secure Boot

1. Pārbaudiet, vai jūsu dators ir gatavs.

   ```bash
   sudo omarchy boot secure --check
   ```

   Ja tas neko neizdrukā, jūs esat gatavi. Ja tas ziņo par problēmu, novērsiet to (skatiet [Problēmu novēršanu](#troubleshooting)) un palaidiet pārbaudi vēlreiz.

2. Ja jau esat iestatījuši Omarchy Secure Boot un saglabājuši tā atslēgas vai pārvaldāt savas atslēgas ar `sbctl`, pārejiet uz 3. soli. Ja paļaujaties uz citām pielāgotām Secure Boot atslēgām, apstājieties šeit un sazinieties ar to, kurš tās atslēgas pārvalda. To notīrīšana var apturēt citas operētājsistēmas sāknēšanu. Pretējā gadījumā pārstartējiet UEFI iestatījumos ar `systemctl reboot --firmware-setup`, notīriet visas Secure Boot atslēgas, kā parādīts tabulā tālāk, pēc tam saglabājiet un izejiet.

3. Atpakaļ Omarchy reģistrējiet Secure Boot atslēgas:

   ```bash
   sudo omarchy boot secure enable
   ```

   Snapdragon X2 HP OmniBook Ultra 14 pārstartējiet tieši UEFI iestatījumos ar `systemctl reboot --firmware-setup` un iestatiet **Secure Boot** uz **Enabled** pirms Omarchy sāknēšanas. Pirmajā sāknēšanā tūlīt pēc **Clear All Secure Boot Keys** HP programmaparatūra var vienu reizi izdzēst jaunreģistrētās atslēgas (pat ieejot UEFI tieši); ja UEFI joprojām rāda **Platform Key: Not Enrolled**, izejiet bez saglabāšanas, reģistrējiet vēl vienu reizi, pēc tam iespējojiet **Secure Boot** UEFI. Citos modeļos pārstartējiet parasti.

4. Lielākā daļa datoru pēc tam paši ieslēdz Secure Boot. Ja jūsu to nedara, ieslēdziet to savos UEFI iestatījumos. ASUS platēs iestatiet arī **OS Type** uz **Windows UEFI Mode**.

   MSI platēs, ja jūsu UEFI iestatījumos ir opcija **Secure Boot Preset**, pārliecinieties, ka tā ir iestatīta uz **Maximum Security**, pat ja Secure Boot ieslēdzās automātiski. Dariet to pirms BitLocker atsākšanas, ja to apturējāt. **Hardware/OS Compatibility** priekšiestatījums var atļaut sāknēšanas komponentus, kas neiztur paraksta pārbaudes.

5. Pārbaudiet, ka tas darbojas. Katrai rindai jāsaka `PASS`:

   ```bash
   sudo omarchy boot secure status
   ```

6. Ja apturējāt BitLocker, sāknējiet Windows un [ieslēdziet to atpakaļ](#windows-and-bitlocker).

### Secure Boot atslēgu notīrīšana

Izvēlieties opciju, kas notīra **visas** atslēgas. Neizvēlieties **Restore Factory Keys**, **Reset All Keys** vai **Reset BIOS Defaults**. Izvēlņu nosaukumi dažādos modeļos atšķiras, tāpēc pārbaudiet sava datora rokasgrāmatu, ja nevarat to atrast.

| Zīmols | Kur to atrast |
|---|---|
| **Dell / Alienware** | _Boot Configuration > Secure Boot > Expert Key Management_: iespējojiet **Custom Mode**, pēc tam **Delete All Keys**. Atstājiet Custom Mode ieslēgtu. Modeļos ar InsydeH2O _Security_ izvēlni (piemēram, XPS 13 DX13260) iestatiet **Secure Boot** uz **Enabled**, **Select Secure Mode** uz **Audit Mode**, pēc tam sadaļā _Expert Key Management_ iespējojiet **Custom Mode** un iestatiet **Delete all Keys** uz **YES**; apstipriniet jebkuru apstiprinājuma kodu, kas parādās pārstartējot. Skatiet [Problēmu novēršanu](#troubleshooting). Ja ekrāns pēc tam paliek melns startēšanas laikā galddatorā ar grafikas karti, pievienojiet monitoru mātesplatei tā vietā. |
| **Lenovo / ThinkPad** | _Security > Secure Boot_: **Clear All Secure Boot Keys**. Dažos modeļos **Reset to Setup Mode** tās visas nenotīra. |
| **ASUS** | _Boot > Secure Boot_: iestatiet **Secure Boot Mode** uz **Custom**, pēc tam _Key Management > Clear Secure Boot Keys_. |
| **MSI** | _Settings > Security > Secure Boot_: iestatiet **Secure Boot Mode** uz **Custom**, izslēdziet **Provision Factory Default Keys**, pēc tam _Key Management > Delete All Secure Boot Variables_. |
| **Gigabyte / AORUS** | _Boot > Secure Boot_: iestatiet **Secure Boot Mode** uz **Custom**, pēc tam _Key Management > Reset to Setup Mode_. Atbildiet nē, ja tas piedāvā **Reset without saving**. |
| **ASRock** | _Security > Secure Boot_: iestatiet **Secure Boot Mode** uz **Custom**, pēc tam _Key Management > Clear Secure Boot Keys_. |
| **HP / OMEN** | _Security > Secure Boot Configuration_ (vai _Boot Options_ OmniBook): **Clear All Secure Boot Keys**, pēc tam apstipriniet pārstartējot. |
| **Framework** | _Security > Secure Boot > Erase all Secure Boot Settings_. Atstājiet **Enforce Secure Boot** ieslēgtu. |

### Windows un BitLocker

BitLocker ir Windows diska šifrēšana, un tas var pieprasīt savu atkopšanas atslēgu, kad sāknēšanas iestatījumi mainās. Tāpēc, ja izmantojat arī Windows ar BitLocker, apturiet to, kamēr iestatāt Secure Boot. (Apturēšana šeit ir pietiekama. Omarchy instalēšana blakus Windows ir citādi: tam BitLocker ir [jāizslēdz pilnībā](04-dual-boot-install.md#bitlocker).)

Vispirms saglabājiet savu 48 ciparu atkopšanas atslēgu kaut kur citur, ne šajā datorā. Pēc tam, pirms maināt jebkādus UEFI iestatījumus, atveriet termināli kā administrators Windows un palaidiet:

```powershell
manage-bde -protectors -disable C: -RebootCount 0
```

Kad esat gatavi atkal ieslēgt BitLocker, palaidiet Windows no sava datora paša sāknēšanas izvēlnes un palaidiet šo administratora terminālī.

```powershell
manage-bde -protectors -enable C:
```

### Izslēgt Secure Boot

1. Ja izmantojat Windows ar BitLocker, [vispirms apturiet to](#windows-and-bitlocker).
2. Pārstartējiet UEFI iestatījumos ar `systemctl reboot --firmware-setup` un iestatiet **Secure Boot** uz **Disabled**.
3. Atpakaļ Omarchy palaidiet:

   ```bash
   sudo omarchy boot secure disable
   ```

4. Ja apturējāt BitLocker, sāknējiet Windows un [ieslēdziet to atpakaļ](#windows-and-bitlocker).

### Problēmu novēršana

| Problēma | Labojums |
|---|---|
| Pārbaude piemin DKMS moduļus | DKMS moduļi ir draiveri, ko jūsu dators pats uzbūvēja, un Secure Boot nevar tos ielādēt. Noņemiet `-dkms` pakotni, ko tas nosauc, un tās atlikušo mapi `/var/lib/dkms`, vai aizstājiet to ar Omarchy parakstīto versiju, piemēram, `linux-omarchy-nvidia-open` priekš `nvidia-open-dkms`. Xbox kontrolleriem palaidiet `omarchy install gaming xbox-controllers`. Parakstītiem draiveriem nepieciešams `linux-omarchy` kā jūsu vienīgais kodols, un neaizturēts no atjauninājumiem. |
| Trūkst TPM 2.0 | Ieslēdziet **TPM 2.0** (Intel PTT vai AMD fTPM) savos UEFI iestatījumos. Ja ir PCR bankas iestatījums, izvēlieties **SHA-256**. |
| IOMMU nav pieejams | Ieslēdziet **Intel VT-d** vai **AMD-Vi** savos UEFI iestatījumos. |
| `iommu.passthrough=0 missing or overridden` | Palaidiet `sudo omarchy boot rebuild` un pārstartējiet. |
| `immutable` atslēgas kļūda reģistrēšanas laikā | Jūsu programmaparatūra var būt notīrījusi tikai vienu atslēgu. Ja iestatāt ar jaunām atslēgām, izmantojiet opciju, kas notīra **visas** Secure Boot atslēgas. |
| Iestatīšana turpina lūgt notīrīt atslēgas, vai UEFI piedāvā tikai **Audit Mode** | Skartajā Dell programmaparatūrā notīriet visas Secure Boot atslēgas un izvēlieties **Audit Mode** UEFI. XPS 13 DX13260 InsydeH2O programmaparatūrā (_Security_ cilnē) iestatiet **Secure Boot** uz **Enabled**, **Select Secure Mode** uz **Audit Mode**, pēc tam sadaļā _Expert Key Management_ iestatiet **Custom Mode** uz **Enabled** un **Delete all Keys** uz **YES**, un apstipriniet pārstartējot parādīto apstiprinājuma kodu. Secure Boot piespiešana paliek izslēgta, kamēr programmaparatūra ir Audit Mode. Sāknējiet Omarchy un atveriet _Setup > Security > Secure Boot_. Izvēlieties **Re-enroll Secure Boot keys**, ja tiek piedāvāts, pēc tam apstipriniet **Enable Secure Boot now?** un sekojiet vedņa pārstartēšanas norādījumiem. |
| `SecureBoot=0` pēc pārstartēšanas | Ieslēdziet **Secure Boot** savos UEFI iestatījumos. ASUS platēs iestatiet arī **OS Type** uz **Windows UEFI Mode**. |
| `extra signature` kļūda | Cits rīks, piemēram, `sbctl sign`, pārparakstīja Omarchy sāknēšanas failus. Palaidiet `sudo omarchy boot secure status` un izmantojiet `sudo sbctl remove-file <path>` katram ceļam, kas norādīts `sbctl tracking` rindā. Ja kļūda nosauc kodolu, pārinstalējiet to ar `sudo pacman -S linux-omarchy`. Ja tā nosauc ielādētāju, palaidiet `sudo pacman -S systemd-boot-omarchy-signed`. Pēc tam palaidiet `sudo omarchy boot rebuild`. Neizmantojiet `sbctl sign` Omarchy failiem. |
| Rūpnīcas atiestatīšana vai momentuzņēmuma atjaunošana atsakās darboties | [Vispirms izslēdziet Secure Boot](#turn-off-secure-boot). |
