# Drošība

Omarchy drošību uztver ārkārtīgi nopietni. Šī ir domāta kā operētājsistēma, ko vari izmantot, lai veiktu _Īstu Darbu_ _Īstajā Pasaulē_. Kur klēpjdatora pazaudēšana nevar pārvērsties drošības ārkārtas situācijā. Lūk, ko mēs darām:

1. *Pilna diska šifrēšana vienmēr ir ieslēgta*: Šis ir vissvarīgākais solis tavu datu fiziskajai aizsardzībai. Ja dators tiek pazaudēts vai nozagts, dati ir pilnībā šifrēti, izmantojot standarta LUKS (Linux Unified Key Setup).
2. *Ugunsmūris pēc noklusējuma ir iespējots*: Visa ienākošā datplūsma pēc noklusējuma tiek bloķēta, ar dažiem izņēmumiem: ports 53317 [LocalSend](https://localsend.org/) vajadzībām; DNS pieprasījumi datora paša resolverim Docker tilta adresē (172.17.0.1), kas tiek pieņemti no privāto adrešu diapazoniem, ko Docker piešķir saviem konteineriem; un multicast DNS (ports 5353), kas ļauj printeriem un citām ierīcēm tavā tīklā atrast vienai otru un arī paziņo tur tava datora nosaukumu. Papildus tiem ugunsmūris saglabā UFW standarta atļaujas ping, adreses saņemšanai no maršrutētāja (DHCP) un UPnP atklāšanai. Pat ssh ir izslēgts, līdz tu to ieslēdz sadaļā _Setup > Security > SSHD_, kas autorizē tavu SSH atslēgu, izslēdz pieteikšanos ar paroli un tikai tad atver 22. portu (ar ātruma ierobežojumu pret brutāla spēka uzbrukumiem). Mēs pat ierobežojam Docker piekļuvi, izmantojot [ufw-docker](https://github.com/chaifeng/ufw-docker) iestatījumu, lai tavi konteineri nejauši netiktu pakļauti pasaulei.
3. *Arch vienmēr ir jaunākie atjauninājumi*: Arch, pamatdistributīvs, uz kura balstīta Omarchy, ir rolling distributīvs. Tas nozīmē, ka jebkura drošības ievainojamība, kas tiek atklāta un izlabota jebkurā pakotnē, ātri kļūst pieejama instalēšanai, izmantojot `omarchy-update`. Tādā veidā tu vienmēr izmanto jaunākās, visdrošākās visa versijas.
4. *Omarchy uztur savas pakotnes un spoguli*: Omarchy pēc noklusējuma paļaujas tikai uz pakotnēm no Arch paša core/extra/multilib repozitorijiem (ARM datoros — Arch Linux ARM) un sava Omarchy Package Repository. Tu vari instalēt programmatūru tieši no AUR, bet bāzes instalācija to nedara — tikai dažas papildu instalācijas, piemēram, trešo pušu pārlūkprogrammas, izmanto AUR.
5. *Cloudflare mūs aizsargā no DDoS*: Omarchy izplatīšanas infrastruktūru — ISO, Omarchy pakotnes, Arch spoguli — aizsargā Cloudflare iespaidīgais DDoS vairogs, un tā tiek mitināta viņu CDN. Tas nodrošina izcilu pieejamību.

## Paroļu mainīšana

Šifrētā instalācijā tev ir divas paroles: viena, kas sāknēšanas laikā atbloķē disku, un otra, ar kuru tu piesakies un izmanto `sudo`. Iestatīšana tās padara vienādas. _Update > Password_ Omarchy izvēlnē maina abas vienlaikus, tāpēc tās paliek vienādas: tā prasa pašreizējo diska paroli, pēc tam jauno, maina diska paroli un pēc tam iestata tavu pieteikšanās paroli atbilstoši tai. Bez diska šifrēšanas tā maina tikai tavu pieteikšanās paroli. Ja maiņa tiek pārtraukta, palaid _Update > Password_ vēlreiz: tā prasīs paroli, kas tagad atbloķē disku, pabeigs maiņu un iestatīs tavu pieteikšanās paroli atbilstoši tai. Lai mainītu cita šifrēta diska paroli, terminālī palaid `omarchy-drive-password`.

## Nododot tālāk datoru, ko jau esi izmantojis

Ja tu nodod savu datoru kādam citam, tev tas nav jāpārinstalē. Omarchy izvēlnē palaid _Remove > Factory Reset_, ieraksti `reset`, lai apstiprinātu, ievadi diska šifrēšanas paroli, ja tiek prasīts, un pārstartē. Tas izdzēš katru lietotāja kontu un visu mapē `/home`, atmet visas pakotnes un sistēmas izmaiņas, ko esi veicis kopš instalēšanas, un notīra datora identitāti — tīkla savienojumus, hosta atslēgas un visu. Pēc tam atkal parādās iestatīšanas vednis no pirmās sāknēšanas, gatavs, lai jaunais īpašnieks ievadītu savu vārdu un paroli, kas arī atbloķē disku, ja tas ir šifrēts.

Tas darbojas, atjaunojot bāzes momentuzņēmumu, ko uzņem instalētājs, tāpēc tas ir pieejams tikai datoros, kas instalēti no Omarchy ISO. Un diskā, kas instalēts bez šifrēšanas, kā to ļāva vecāki instalētāji, atiestatīšana ir dzēšana, nevis droša izdzēšana, tāpēc, ja dati bija sensitīvi, tā vietā veic svaigu instalēšanu.

## Sudo bez paroles

Dažreiz tu vēlies, lai `sudo` pārstātu prasīt paroli, visbiežāk tad, kad AI aģents tavā vietā veic ilgu sistēmas darbu. _Setup > Security > Passwordless Sudo_ jautā, cik ilgi atļaut piekļuvi: **15 minūtes**, **1 stunda**, **1 diena** vai **Pastāvīgi**. Kamēr piekļuve ir aktīva, blakus pārējiem izvēlnes joslas indikatoriem parādās sarkana brīdinājuma ikona. Noklikšķini uz tās vai palaid komandu vēlreiz, lai izslēgtu piekļuvi. Tu vari arī norādīt savu minūšu skaitu (no 1 līdz 1440) ar `omarchy-sudo-passwordless 30` vai izmantot `omarchy-sudo-passwordless permanent`.

Piekļuve ar laika ierobežojumu beidzas automātiski, tostarp tūlīt pēc atsākšanas no apturēšanas, kas šķērsoja termiņu. Datora restartēšana to beidz priekšlaicīgi. Pastāvīga piekļuve saglabājas pēc pārstartēšanas un paliek iespējota, līdz tu to atspējo.

Omarchy iestatījumu pakotnes atjaunināšana vai noņemšana beidz jebkuru pagaidu piešķīrumu, pirms mainās tā termiņa beigu atbalsts. Ja komanda ziņo par autorizācijas vai tīrīšanas kļūdu, novērs to, pirms mēģini iespējot citu piešķīrumu; kļūda nenozīmē, ka piekļuve bez paroles ir neaktīva.

Esi skaidrs par šo: kamēr tā ir ieslēgta, jebkas, kas darbojas kā tavs lietotājs, var darīt jebko kā root, netiekot prasīts. Tā ir visa būtība, un tas ir arī viss risks.

## Pieteikšanās bez paroles

Dažiem datoriem ir jāsākas, kad klāt nav neviena, kas ievadītu diska paroli: attālināts dators, mājas serveris vai dators, ko esi nodevis aģentam. _Setup > Security > Passwordless Login_ ievieto atslēgu, kas atbloķē disku, sāknēšanas attēlā, tāpēc dators sāknējas tieši tavā darbvirsmā, uz **Nākamo sāknēšanu**, **Nākamajām 3 sāknēšanām** vai **Vienmēr**. Pamodināšana no miega režīma arī pārstāj prasīt tavu paroli. Palaid to vēlreiz, lai to izslēgtu, kas noņem atslēgu no diska.

Kamēr tā ir ieslēgta, šifrēšana vairs neaizsargā datoru pret kādu, kurš to paņem: atslēga ceļo kopā ar to. Ieslēdz to tikai tik ilgi, cik tev tas ir nepieciešams.

## Secure Boot

Omarchy piedāvā izvēles UEFI Secure Boot uz x86_64 ar Omarchy parakstītiem sāknēšanas ielādētājiem un kodoliem. Tu neradi, neglabā un nerotē kodola parakstīšanas atslēgas savā datorā: Omarchy centralizēti paraksta sāknēšanas ielādētāju un kodolu, un `omarchy-boot-secure` reģistrē Omarchy publisko Root CA līdzās Microsoft atslēgām.

Pirms Secure Boot iespējošanas pārliecinies, ka tavs dators atbilst šīm prasībām:

- **x86_64 UEFI programmaparatūra** ar **TPM 2.0** un **aparatūras IOMMU** (Intel VT-d vai AMD-Vi), kas iespējota UEFI iestatījumos. BIOS/legacy sāknēšana, Intel un T2 Mac datori, Steam Deck, HP ZBook Ultra G3a 16 un ARM (`aarch64`) pašlaik netiek atbalstīti.
- **`systemd-boot` aktīvs:** pārbaudi ar `omarchy-boot-backend`. Ja tavs dators izmanto Limine, vispirms pārslēdzies ar _Update > Secure Bootloader_ (`omarchy-update-secure-bootloader`), kam nepieciešamas divas veiksmīgas sāknēšanas, lai pabeigtu, un apstiprini `Switch: active` ar `omarchy-boot-switch status`. Pārslēgšanās noņem Limine momentuzņēmumus un var izdzēst citas OS ierakstus no sāknēšanas izvēlnes.
- **Nav aktīvu DKMS moduļu:** kodola lockdown režīmā lokāli veidoti neparakstīti DKMS moduļi nevar ielādēties. Noņem visas `*-dkms` pakotnes un atlikušos kokus mapē `/var/lib/dkms` vai pārslēdzies uz iepriekš veidotām Omarchy draiveru pakotnēm (`linux-omarchy-nvidia-open`, `linux-omarchy-nvidia-580xx`, `linux-omarchy-ipu7`, `linux-omarchy-v4l2loopback`, `linux-omarchy-openrazer`).
- **UEFI Setup Mode (vai esošas `sbctl` atslēgas):** tavai programmaparatūrai ir jāļauj tev notīrīt Secure Boot atslēgas iestatīšanas režīmā, lai `omarchy-boot-secure` varētu reģistrēt Omarchy Root CA. Klēpjdatori, kuru programmaparatūra slēpj Secure Boot atslēgu pārvaldību (piemēram, daudzi Razer Blade modeļi), nevar reģistrēt pielāgotas CA, līdz Omarchy piegādās Microsoft parakstītu shim.
- **Hibernācijas kompromiss:** kodola lockdown bloķē nepārbaudītu hibernācijas attēlu atsākšanu, tāpēc hibernācija nav pieejama, kamēr Secure Boot ir iespējots.

### Secure Boot iespējošana

1. Palaid `omarchy update` un pārstartē, ja tika instalēts jauns kodols.

2. Instalē iestatīšanas rīku un pārbaudi savu datoru, pirms pieskaries UEFI iestatījumiem:

   ```bash
   omarchy-pkg-add omarchy-boot-secure
   sudo omarchy-boot-secure --check
   ```

3. Ja tu veic duālo sāknēšanu ar Windows ar **BitLocker**, apturi BitLocker paaugstinātu tiesību Windows PowerShell, **pirms** maini jebkuras Secure Boot atslēgas vai iestatījumus (tostarp User Mode atslēgu atjauninājumus), un turi pa rokai savu 48 ciparu BitLocker atkopšanas atslēgu:

   ```powershell
   Suspend-BitLocker -MountPoint C: -RebootCount 0
   ```

4. **Ieej UEFI Setup Mode (vienreizējs BIOS solis).** Izlaid šo soli, ja tu jau pārvaldi atslēgas ar `sbctl` User Mode režīmā vai ja Omarchy Root CA jau ir reģistrēta. Dublē visas pielāgotās atslēgas, ko vēlies saglabāt, pārstartē UEFI iestatījumos ar `systemctl reboot --firmware-setup` un notīri **visas** Secure Boot atslēgas (neizvēlies _Restore Factory Keys_, Dell _Reset All Keys_ vai _Reset BIOS Defaults_):

   | Programmaparatūra / ražotājs | Kur pāriet iestatīšanas režīmā |
   |---|---|
   | **Framework (InsydeH2O)** | _Security > Secure Boot > Erase all Secure Boot Settings_ (saglabā _Enforce Secure Boot_ iespējotu). |
   | **Dell** | _Boot Configuration > Secure Boot > Expert Key Management > Enable Custom Mode > Delete All Keys_. Atstāj _Custom Mode_ iespējotu un izvairies no _Reset All Keys_. Dell XPS galddatoros ar diskrētām GPU (piemēram, XPS 8950/8960) pārslēdz monitoru uz integrēto displeja izvadi, ja POST pēc atslēgu dzēšanas kļūst tukšs. |
   | **ThinkPad / Lenovo** | Izmanto modelim specifisko opciju sadaļā _Security > Secure Boot_, kas notīra **visas** Secure Boot atslēgas. Tikai `PK` notīrīšana var atstāt `KEK` un `db` nemaināmus. |
   | **AMI Aptio (ASUS, MSI, Gigabyte, galddatori)** | _Security_ vai _Boot > Secure Boot > Secure Boot Mode: Custom > Key Management > Clear Secure Boot Keys_ (vai _Delete all Secure Boot variables_). |

5. Sāknē atpakaļ Omarchy un iespējo Secure Boot:

   ```bash
   sudo omarchy-boot-secure enable
   ```

6. Pārstartē. Daudzas plates pēc reģistrēšanas ieslēdz Secure Boot automātiski; ja tavējā atstāj to izslēgtu, atver UEFI iestatījumus un iestati **Secure Boot** uz **Enabled**. Pēc sāknēšanas atpakaļ Omarchy pārbaudi, vai visas 14 pārbaudes iziet:

   ```bash
   sudo omarchy-boot-secure status
   ```

7. Ja tu veic duālo sāknēšanu ar Windows, sāknē Windows, izmantojot programmaparatūras sāknēšanas izvēlni, lai apstiprinātu, ka tā startē tīri. Ja BitLocker tika apturēts 3. solī, pārbaudi, vai `Confirm-SecureBootUEFI` atgriež `True` paaugstinātu tiesību PowerShell, un atsāc BitLocker, lai tas atkal noblombētos pret atjaunināto Secure Boot datubāzi:

   ```powershell
   Resume-BitLocker -MountPoint C:
   ```

Nekad nepalaid `sbctl sign` uz Omarchy kodola vai `systemd-boot` — abi pienāk iepriekš parakstīti no Omarchy, un `omarchy-boot-secure` noraida lokāli pārparakstītas kopijas.

### Secure Boot atspējošana

1. Ja tu veic duālo sāknēšanu ar Windows ar BitLocker, apturi BitLocker (`Suspend-BitLocker -MountPoint C: -RebootCount 0`), pirms maini UEFI Secure Boot iestatījumus vai atjauno rūpnīcas atslēgas.
2. Pārstartē UEFI programmaparatūras iestatījumos un iestati **Secure Boot** uz **Disabled**.
3. Sāknē atpakaļ Omarchy un palaid:

   ```bash
   sudo omarchy-boot-secure disable
   ```

`omarchy-boot-secure disable` atsakās darboties, kamēr programmaparatūra joprojām ziņo, ka Secure Boot ir iespējots, tāpēc tu nevari nejauši atstāt savu datoru nesāknējamu. Kad tas ir atspējots, tu vari pēc izvēles atjaunot rūpnīcas atslēgas BIOS un pēc tam sāknēt Windows, lai atsāktu BitLocker.

### Problēmu novēršana

- **`Active DKMS modules (...) cannot load under lockdown=integrity`:** Noņem norādīto `*-dkms` pakotni un atlikušo direktoriju mapē `/var/lib/dkms` vai pārslēdzies uz iepriekš veidotu parakstītu pakotni, piemēram, `linux-omarchy-nvidia-open` vai `linux-omarchy-nvidia-580xx`, pēc tam palaid vēlreiz `sudo omarchy-boot-secure --check`.
- **`File is immutable: .../KEK-...` vai `db-...`:** Tika notīrīts tikai `PK`. Izmanto programmaparatūras opciju, kas notīra **visas** Secure Boot atslēgas, pārstartē un mēģini vēlreiz `sudo omarchy-boot-secure enable`.
- **`Stored kernel image has an extra signature` vai `Signed systemd-boot loader has an extra signature`:** Pārstāj izsekot norādīto ceļu ar `sudo sbctl remove-file <path>`, pārinstalē `linux-omarchy` vai `systemd-boot-omarchy-signed`, palaid `sudo omarchy-boot-rebuild` un mēģini vēlreiz.
- **`Omarchy Secure Boot is enabled` rūpnīcas atiestatīšanas vai veca momentuzņēmuma atjaunošanas laikā:** Vispirms izslēdz Secure Boot programmaparatūrā un palaid `sudo omarchy-boot-secure disable`.

## Parakstīšanas atslēgas

Visu ISO parakstu un Omarchy repo pakotņu publiskā atslēga ir `40DFB630FF42BCFFB047046CF0134EE680CAC571` ([pārbaudi vietnē openpgp.org](https://keys.openpgp.org/search?q=pkgs%40omarchy.org)). Pakotne `omarchy/omarchy-keyring` satur arī šo atslēgu un tiks izmantota, lai bez problēmām ieviestu jebkādus iespējamos atjauninājumus.

Jebkura ISO laidiena parakstu tu vari atrast, pievienojot tā URL `.sig`, piemēram, `https://iso.omarchy.org/omarchy-x.x.x-x86.iso.sig` vai `https://iso.omarchy.org/omarchy-x.x.x-aarch64.iso.sig`.
