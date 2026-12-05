# Darba sākšana

Omarchy tiek instalēts, izmantojot ISO. Vari izvēlēties pilna diska instalāciju, kas pārņem visu disku, vai brīvās vietas instalāciju, kas ievieto Omarchy diska nepiešķirtajā vietā — tā tu vari veikt duālo sāknēšanu līdzās Windows vai citai OS (skat. [duālās sāknēšanas instalācija](50-dual-boot-install.md) — ņem vērā, ka vispirms Windows būs jāizslēdz BitLocker). Jebkurā gadījumā instalācija vienmēr ir pilnībā šifrēta, un pilna diska opcija izdzēsīs izvēlēto disku, tāpēc pirms esoša diska izmantošanas noteikti izveido rezerves kopiju!

Apple Silicon Mac datorā tu instalē no macOS, bez ISO vai USB atmiņas. Skat. [Omarchy priekš Apple Silicon](44-mac-support.md#omarchy-for-apple-silicon).

Vispirms [lejupielādē Omarchy ISO](https://omarchy.org/), ieraksti to USB atmiņā (izmanto [Rufus](https://rufus.ie/) operētājsistēmā Windows, [balenaEtcher](https://etcher.balena.io/) Mac datorā vai [caligula](https://github.com/ifd3f/caligula) Linux sistēmā) un sāknē no atmiņas.

Ir trīs ISO, tāpēc izvēlies savam datoram atbilstošo:

- **x86** datoriem ar Intel vai AMD procesoru.
- **ARM** priekš NVIDIA DGX Spark, RTX Spark klēpjdatoriem no ASUS un Dell, kā arī Raspberry Pi 4.
- **Snapdragon** klēpjdatoriem ar Qualcomm Snapdragon procesoru.

Kontinentālajā Ķīnā tā vietā lejupielādē Ķīnas izdevuma ISO no [omarchy.cn](https://omarchy.cn/).

Omarchy atbalsta Secure Boot, un tu to [iestati](48-security.md#secure-boot), kad Omarchy ir instalēts. Pati USB atmiņa ar to vēl nevar startēt, tāpēc pirms atmiņas sāknēšanas UEFI iestatījumos izslēdz **Secure Boot**, bet **TPM 2.0** atstāj ieslēgtu.

Neesi gatavs instalēt? Instalētāja sveiciena ekrānā nospied `Space`, lai izmēģinātu pilno Omarchy darbvirsmu, neaizskarot savus diskus. Tava datora aparatūra un draiveri sesijai tiek iestatīti, tāpēc vari pa īstam pārbaudīt Wi-Fi, skaņu, motīvus un lietotnes.

Pēc tam atbildi uz konfigurācijas jautājumiem un apstiprini tos šādi:

 ![install-config](images/install-config.webp)

Pēc tam izvēlies disku savai instalācijai, atsēdies un skaties instalācijas izrādi. Ātrākajos mūsdienu datoros to var paveikt mazāk nekā minūtē, bet pat vecākā datorā tam nevajadzētu aizņemt vairāk par 5 minūtēm.

 ![install-done](images/install-done.webp)

Tagad tu esi gatavs Omarchy!

### Izmanto vadu vai 2.4ghz tastatūru!

Pilna diska šifrēšana neļaus tev ievadīt paroli no Bluetooth tastatūras startēšanas laikā. Tieši tāpat kā tu nevari izmantot Bluetooth tastatūru, lai ievadītu BIOS PC datorā. Tev vajadzēs tastatūru, kas izmanto vai nu 2.4ghz uztvērēju, vai kabeli (kas jebkurā gadījumā ir daudz patīkamāk aiztures dēļ!). Man personīgi ļoti patīk [Lofree Flow84](https://www.lofree.co/products/lofree-flow-the-smoothest-mechanical-keyboard)!

### Instalēšana citam īpašniekam

Ja tu iestati datoru kādam citam — ģimenes loceklim, jaunam darbiniekam, pircējam — tev nevajadzētu atbildēt uz personīgajiem jautājumiem viņu vietā. Pašā pirmajā instalētāja ekrānā (tastatūras izvēlē) nospied `Ctrl + C`, un Omarchy piedāvās tā vietā sagatavot datoru citam īpašniekam. Sistēma uzreiz tiek instalēta, bet visa personīgā iestatīšana — tastatūras izkārtojums, lietotājvārds, parole — tiek atlikta līdz datora pirmajai sāknēšanai. Disks joprojām ir šifrēts, un parole, ko jaunais īpašnieks izvēlas tajā pirmajā sāknēšanā, kļūst arī par šifrēšanas paroli. (Datoru, ko tu jau esi lietojis, var nodot arī bez pārinstalēšanas — skat. [datora atiestatīšana](48-security.md).)

### Instalācijas bez uzraudzības

ISO var instalēt arī pilnīgi pats — bez tastatūras, bez vedņa —, kad tam otrajā diskā tiek nodota tā konfigurācija. Tas ir veids, kā attiekties pret Omarchy kā pret bāzes attēlu VM un autoparka datoriem. Skat. [instalācijas bez uzraudzības](51-unattended-installs.md).

### Šifrēšana

Omarchy vienmēr tiek instalēts ar šifrēšanu. Tā ir droša, atbildīga izvēle jebkuram datoram, ko iespējams pazaudēt vai nozagt. Tu nevēlies, lai kāds, kam ir piekļuve tavai aparatūrai, varētu tikt pie taviem datiem!

Datoram, kam jāsāknējas bez neviena klātbūtnes, kas ierakstītu diska paroli, piemēram, attālinātam datoram vai tādam, ko esi nodevis aģentam, tā vietā ieslēdz [pieteikšanos bez paroles](48-security.md#passwordless-login).

### Valoda

Omarchy runā 50 valodās — tajā pašā komplektā kā omarchy.org — un angļu valoda ir noklusējuma valoda. Lai pārslēgtu, atver Omarchy izvēlni un dodies uz _Iestatījumi > Reģions > Valoda_ vai terminālī palaid `omarchy language <code>` (`omarchy language list` parāda kodus). Izvēlne, darbvirsma un paša Omarchy paziņojumi nekavējoties maina valodu, un katra lietotne, ko pēc tam atvērsi, arī sekos. Lietotnes, kas jau bija atvērtas, pārslēdzas, kad tu tās restartē.

Lai saglabātu valodu, bet rakstītu datumus, laikus, skaitļus, naudu, vienības un papīra izmērus tā, kā to dara cits reģions (piemēram, angļu valoda ar Eiropas datumiem un 24 stundu pulksteni), izvēlies reģionu sadaļā _Iestatījumi > Reģions > Formāti_, kur katra izvēle parāda paraugu, vai palaid `omarchy region formats <code>` (`omarchy region formats list` parāda kodus). _Tāds pats kā valodai_ atgriež valodas pašas formātus. Tāpat kā valodas maiņa, tas sasniedz lietotnes, ko tu atvērsi pēc tam.

Omarchy ir divi izdevumi. Ķīnas izdevumā ir Omarchy Ķīnas spoguļi un lietotnes, kas darbojas kontinentālajā Ķīnā bloķēto vietā, ar to karstajiem taustiņiem; globālais izdevums ir viss pārējais. Instalētājs izvēlas Ķīnas izdevumu pēc kontinentālās Ķīnas laika joslas. Lai pārslēgtu, izvēlies _Ķīna_ vai _Globāls_ sadaļā _Iestatījumi > Reģions > Izdevums_ vai palaid `omarchy region set cn` vai `omarchy region set global`. Tas nekavējoties pievieno izdevuma lietotnes un karstos taustiņus un atjaunina sistēmu no tā spoguļiem; izstrādātāja rīki, piemēram, npm, pip un Go, seko pēc tavas nākamās restartēšanas.

### Palīdzība, ja esi iestrēdzis

Ja esi iestrēdzis, parasti vari atrast kādu, kas vēlas palīdzēt, _#omarchy-help_ kanālā [kopienas Discord](https://omarchy.org/discord).
