# Omarchy instalēšana

Apple Silicon Mac datorā instalēšana notiek no macOS, bez ISO vai USB atmiņas. Skatiet [Omarchy Apple Silicon ierīcēm](05-mac-support.md#omarchy-for-apple-silicon).

Citos atbalstītos datoros Omarchy instalējas no USB atmiņas vien pāris sekundēs ātrākajos mūsdienu datoros un ne ilgāk kā 30 sekundēs pat vecākā datorā. Instalēšana vienmēr ir pilnībā šifrēta, un pilna diska instalēšana izdzēš izvēlēto disku, tāpēc pirms esoša diska izmantošanas noteikti izveidojiet rezerves kopiju!

1. [Lejupielādējiet Omarchy ISO](https://omarchy.org/) savam datoram (skatiet [kurš ISO](#which-iso) zemāk).
2. Ierakstiet to USB atmiņā. Windows izmantojiet [Rufus](https://rufus.ie/), Mac — [balenaEtcher](https://etcher.balena.io/), bet Linux — [caligula](https://github.com/ifd3f/caligula).
3. UEFI iestatījumos (programmaparatūras ekrānā, ko vecākos PC sauc par BIOS) izslēdziet **Secure Boot**, bet **TPM 2.0** atstājiet ieslēgtu. Omarchy atbalsta Secure Boot, bet pati USB atmiņa ar to pagaidām nevar startēt, tāpēc to [iestatīsiet](49-security.md#secure-boot), kad Omarchy būs instalēta.
4. Startējiet no atmiņas.
5. Atbildiet uz konfigurācijas jautājumiem un apstipriniet tos šādi:

   ![Instalētāja pārskata tabula ar jūsu atbildēm, ar Yes un "No, change it" zem tās](images/install-config.webp)

6. Izvēlieties disku instalēšanai, atsēdieties un vērojiet instalēšanas izrādi.

   ![Instalētājs ziņo, ka Omarchy tika instalēta 2.51 sekundēs, ar Reboot Now pogu](images/install-done.webp)

Tagad esat gatavs Omarchy!

Neesat gatavs instalēt? Instalētāja sveiciena ekrānā nospiediet `Space`, lai izmēģinātu pilno Omarchy darbvirsmu, neaizskarot savus diskus. Jūsu datora aparatūra un draiveri sesijai ir iestatīti, tāpēc varat pa īstam testēt Wi-Fi, skaņu, tēmas un lietotnes.

### Kurš ISO

Ir trīs ISO, tāpēc izvēlieties savam datoram piemēroto:

- **x86** PC ar Intel vai AMD procesoru.
- **ARM** NVIDIA DGX Spark, ASUS un Dell RTX Spark klēpjdatoriem un Raspberry Pi 4.
- **Snapdragon** klēpjdatoriem ar Qualcomm Snapdragon procesoru.

Kontinentālajā Ķīnā tā vietā lejupielādējiet Ķīnas izdevuma ISO no [omarchy.cn](https://omarchy.cn/).

### Pilns disks vai divkāršā sāknēšana

Instalētājs piedāvā divu veidu instalēšanu:

- **Pilna diska instalēšana** pārņem visu disku un izdzēš to.
- **Brīvās vietas instalēšana** ievieto Omarchy neiedalītajā vietā diskā. Tā varat veikt divkāršo sāknēšanu līdzās Windows vai citai OS. Vispirms Windows jums būs jāizslēdz BitLocker. Skatiet [divkāršās sāknēšanas instalēšana](04-dual-boot-install.md).

### Izmantojiet vadu vai 2.4ghz tastatūru!

Pilna diska šifrēšana neļaus jums startēšanas laikā ievadīt paroli no Bluetooth tastatūras, tāpat kā jūs nevarat izmantot Bluetooth tastatūru, lai PC atvērtu BIOS. Jums vajadzēs tastatūru, kas izmanto vai nu 2.4ghz dongle, vai kabeli (kas jebkurā gadījumā ir daudz patīkamāk latentuma dēļ!). Man personīgi ļoti patīk [Lofree Flow84](https://www.lofree.co/products/lofree-flow-the-smoothest-mechanical-keyboard)!

### Instalēšana citam īpašniekam

Ja iestatāt datoru kādam citam (ģimenes loceklim, jaunam darbiniekam, pircējam), jums nevajadzētu atbildēt uz personīgajiem jautājumiem viņu vārdā. Instalētāja pašā pirmajā ekrānā (tastatūras izvēlē) nospiediet `Ctrl + C`, un Omarchy tā vietā piedāvās sagatavot datoru citam īpašniekam.

Sistēma instalējas uzreiz, bet visa personīgā iestatīšana (tastatūras izkārtojums, lietotājvārds, parole) tiek atlikta līdz datora pirmajai startēšanai. Disks joprojām ir šifrēts, un parole, ko jaunais īpašnieks izvēlas tajā pirmajā startēšanā, kļūst arī par šifrēšanas paroli.

Datoru, ko jau esat lietojis, var nodot citam arī bez pārinstalēšanas. Skatiet [datora atiestatīšana](49-security.md).

### Instalēšana bez uzraudzības

ISO var arī instalēties pilnīgi pats, bez tastatūras un bez vedņa, kad tam konfigurācija tiek nodota otrajā diskā. Tas ir veids, kā izmantot Omarchy kā bāzes attēlu VM un datoru parkam. Skatiet [instalēšana bez uzraudzības](06-unattended-installs.md).

### Šifrēšana

Nav iespējas instalēt bez šifrēšanas. Tā ir droša, atbildīga izvēle jebkuram datoram, ko, iespējams, var pazaudēt vai nozagt. Jūs nevēlaties, lai kāds, kam ir piekļuve jūsu aparatūrai, varētu tikt pie jūsu datiem!

Datoram, kam jāstartējas, nevienam neesot klāt, lai ievadītu diska paroli, piemēram, attālam datoram vai tādam, ko esat nodevis agent, tā vietā ieslēdziet [Passwordless login](49-security.md#passwordless-login).

### Palīdzība, ja iestrēgstat

Ja iestrēgstat, parasti varat atrast kādu, kurš vēlas palīdzēt, kanālā _#omarchy-help_ [kopienas Discord](https://omarchy.org/discord).
