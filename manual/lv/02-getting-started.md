# Omarchy instalēšana

Apple Silicon Mac datorā instalē no macOS, bez ISO un USB atmiņas. Skatiet [Omarchy priekš Apple Silicon](05-mac-support.md#omarchy-for-apple-silicon).

Citās atbalstītās iekārtās Omarchy instalējas no USB atmiņas ātrākajās mūsdienu iekārtās nepilnas minūtes laikā un vecākā datorā ne ilgāk par 5 minūtēm. Instalēšana vienmēr ir pilnībā šifrēta, un pilna diska instalēšana izdzēš izvēlēto disku, tāpēc pirms esoša diska izmantošanas noteikti izveidojiet dublējumu!

1. [Lejupielādējiet Omarchy ISO](https://omarchy.org/) savai iekārtai (skatiet [kuru ISO](#which-iso) zemāk).
2. Ierakstiet to USB atmiņā. Windows sistēmā izmantojiet [Rufus](https://rufus.ie/), Mac datorā — [balenaEtcher](https://etcher.balena.io/), bet Linux sistēmā — [caligula](https://github.com/ifd3f/caligula).
3. Izslēdziet **Secure Boot** UEFI iestatījumos (programmaparatūras ekrānā, ko vecāki PC sauc par BIOS), bet atstājiet **TPM 2.0** ieslēgtu. Omarchy atbalsta Secure Boot, bet pati USB atmiņa ar to ieslēgtu vēl nevar startēties, tāpēc jūs to [iestatāt](49-security.md#secure-boot), kad Omarchy ir instalēta.
4. Startējiet no atmiņas.
5. Atbildiet uz konfigurācijas jautājumiem un apstipriniet tos šādi:

![Instalētāja pārskata tabula ar jūsu atbildēm, ar Yes un "No, change it" zem tās](images/install-config.webp)

6. Izvēlieties disku instalēšanai, atsēdieties un vērojiet instalēšanas izrādi.

![Instalētājs ziņo, ka Omarchy tika instalēta 2.51 sekundēs, ar Reboot Now pogu](images/install-done.webp)

Tagad esat gatavs Omarchy!

Neesat gatavs instalēt? Instalētāja sveiciena ekrānā nospiediet `Space`, lai izmēģinātu pilno Omarchy darbvirsmu, neaizskarot savus diskus. Jūsu iekārtas aparatūra un draiveri tiek iestatīti sesijai, tāpēc varat pa īstam testēt Wi-Fi, skaņu, motīvus un lietotnes.

### Kuru ISO

Ir trīs ISO, tāpēc izvēlieties savai iekārtai atbilstošo:

- **x86** PC ar Intel vai AMD procesoru.
- **ARM** NVIDIA DGX Spark, ASUS un Dell RTX Spark klēpjdatoriem un Raspberry Pi 4.
- **Snapdragon** klēpjdatoriem ar Qualcomm Snapdragon procesoru.

Kontinentālajā Ķīnā tā vietā lejupielādējiet Ķīnas izdevuma ISO no [omarchy.cn](https://omarchy.cn/).

### Pilns disks vai dubultā sāknēšana

Instalētājs piedāvā divu veidu instalēšanu:

- **Pilna diska instalēšana** pārņem visu disku un to izdzēš.
- **Brīvās vietas instalēšana** ievieto Omarchy diska nepiešķirtajā vietā. Tā jūs varat veikt dubulto sāknēšanu līdzās Windows vai citai OS. Vispirms Windows sistēmā būs jāizslēdz BitLocker. Skatiet [dubultās sāknēšanas instalēšana](04-dual-boot-install.md).

### Izmantojiet vadu vai 2.4ghz tastatūru!

Pilna diska šifrēšana neļaus startēšanas laikā ievadīt paroli no Bluetooth tastatūras, tāpat kā PC datorā nevarat izmantot Bluetooth tastatūru, lai ieietu BIOS. Jums būs vajadzīga tastatūra, kas izmanto vai nu 2.4ghz sargspraudni, vai kabeli (kas jebkurā gadījumā ir daudz patīkamāk aizkaves ziņā!). Man personīgi ļoti patīk [Lofree Flow84](https://www.lofree.co/products/lofree-flow-the-smoothest-mechanical-keyboard)!

### Instalēšana citam īpašniekam

Ja iestatāt iekārtu kādam citam (ģimenes loceklim, jaunam darbiniekam, pircējam), jums nevajadzētu atbildēt uz personīgajiem jautājumiem viņu vietā. Pašā pirmajā instalētāja ekrānā (tastatūras izvēlē) nospiediet `Ctrl + C`, un Omarchy tā vietā piedāvās sagatavot iekārtu citam īpašniekam.

Sistēma instalējas uzreiz, bet visa personīgā iestatīšana (tastatūras izkārtojums, lietotājvārds, parole) tiek atlikta, līdz iekārta startējas pirmo reizi. Disks joprojām ir šifrēts, un parole, ko jaunais īpašnieks izvēlas tajā pirmajā startēšanā, kļūst arī par šifrēšanas paroli.

Iekārtu, kuru jau esat lietojis, arī var nodot citam bez pārinstalēšanas. Skatiet [datora atiestatīšana](49-security.md).

### Neuzraudzītas instalēšanas

ISO var arī instalēties pilnībā pats, bez tastatūras un bez vedņa, kad tam otrajā diskā tiek nodota tā konfigurācija. Tā Omarchy var izmantot kā bāzes attēlu VM un iekārtu parka iekārtām. Skatiet [neuzraudzītas instalēšanas](06-unattended-installs.md).

### Šifrēšana

Nav iespējas instalēt bez šifrēšanas. Tā ir droša, atbildīga izvēle jebkuram datoram, kuru, iespējams, var pazaudēt vai nozagt. Jūs nevēlaties, lai kāds, kam ir piekļuve jūsu aparatūrai, varētu tikt pie jūsu datiem!

Iekārtai, kurai jāstartējas, kad nav neviena, kas ievadītu diska paroli, piemēram, attālinātai iekārtai vai tādai, kuru esat nodevis aģentam, tā vietā ieslēdziet [pieteikšanos bez paroles](49-security.md#passwordless-login).

### Valoda

Omarchy runā 50 valodās, tajā pašā komplektā kā omarchy.org, un noklusējuma valoda ir angļu valoda. Lai pārslēgtu, atveriet Omarchy izvēlni un dodieties uz _Setup > Region > Language_ vai terminālī palaidiet `omarchy language <code>` (`omarchy language list` parāda kodus). Izvēlne, darbvirsma un paša Omarchy paziņojumi maina valodu nekavējoties, un katra lietotne, ko atverat pēc tam, arī seko. Jau atvērtās lietotnes pārslēdzas, kad tās restartējat.

![Omarchy izvēlne, kas pārslēdzas starp English, Catalan, Greek, Polish un Sinhala](images/language-menu.webp)

Lai saglabātu valodu, bet datumus, laikus, skaitļus, naudu, vienības un papīra izmērus rakstītu tā, kā to dara citā reģionā (piemēram, angļu valoda ar Eiropas datumiem un 24 stundu pulksteni), izvēlieties reģionu zem _Setup > Region > Formats_, kur katra izvēle rāda paraugu, vai palaidiet `omarchy region formats <code>` (`omarchy region formats list` parāda kodus). _Same as language_ atgriežas pie valodas pašas formātiem. Tāpat kā valodas pārslēgšana, tas skar lietotnes, ko atverat pēc tam.

Omarchy ir divos izdevumos. Ķīnas izdevumā ir Omarchy Ķīnas spoguļi (serveri, no kuriem lejupielādē atjauninājumus) un lietotnes, kas darbojas kontinentālajā Ķīnā, bloķēto vietā, ar to īsinājumtaustiņiem. Globālais izdevums ir viss pārējais. Instalētājs izvēlas Ķīnas izdevumu pēc kontinentālās Ķīnas laika joslas.

Lai pārslēgtu, izvēlieties _China_ vai _Global_ zem _Setup > Region > Edition_ vai palaidiet `omarchy region set cn` vai `omarchy region set global`. Tas uzreiz pievieno izdevuma lietotnes un īsinājumtaustiņus un atjaunina sistēmu no tā spoguļiem; izstrādātāju rīki, piemēram, npm, pip un Go, seko pēc jūsu nākamās restartēšanas.

### Palīdzība, ja iestrēgstat

Ja iestrēgstat, parasti varat atrast kādu, kurš ir gatavs palīdzēt, kanālā _#omarchy-help_ [kopienas Discord](https://omarchy.org/discord).
