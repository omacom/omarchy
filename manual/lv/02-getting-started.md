# Darba sākšana

Omarchy instalē, izmantojot ISO. Varat izvēlēties starp pilna diska instalāciju, kas pārņem visu disku, vai brīvās vietas instalāciju, kas ievieto Omarchy diskā neiedalītajā vietā — tā jūs veicat duālo sāknēšanu līdzās Windows vai citai OS (skatiet [duālās sāknēšanas instalāciju](50-dual-boot-install.md) — ņemiet vērā, ka vispirms Windows būs jāizslēdz BitLocker). Jebkurā gadījumā instalācija pēc noklusējuma izmanto pilnu šifrēšanu, un pilna diska opcija izdzēsīs izvēlēto disku, tāpēc pirms esoša diska izmantošanas noteikti izveidojiet dublējumu!

Apple Silicon Mac datorā instalēšana notiek no macOS, bez ISO vai USB atmiņas. Skatiet [Omarchy Apple Silicon ierīcēm](44-mac-support.md#omarchy-for-apple-silicon).

Vispirms [lejupielādējiet Omarchy ISO](https://omarchy.org/), ierakstiet to USB atmiņā (izmantojiet [Rufus](https://rufus.ie/) operētājsistēmā Windows, [balenaEtcher](https://etcher.balena.io/) Mac datorā vai [caligula](https://github.com/ifd3f/caligula) Linux sistēmā) un sāknējiet no atmiņas.

_Jums BIOS ir jāizslēdz Secure Boot un/vai TPM. Tie ir jāizslēdz, lai varētu instalēt Omarchy. Tās ir Microsoft drošības shēmas, kas paredzētas Windows un ar Microsoft saistītām Linux distribūcijām._

Pēc tam atbildiet uz konfigurācijas jautājumiem un apstipriniet tos šādi:

 ![install-config](images/install-config.webp)

Pēc tam izvēlieties disku instalācijai, atsēdieties un vērojiet instalācijas izrādi. Ātrākajās mūsdienu iekārtās to var paveikt mazāk nekā minūtē, bet pat vecākā datorā tai nevajadzētu aizņemt vairāk par 5 minūtēm.

 ![install-done](images/install-done.webp)

Tagad esat gatavs Omarchy!

### Izmantojiet vadu vai 2,4 GHz tastatūru!

Pilna diska šifrēšana neļaus ievadīt paroli no Bluetooth tastatūras startēšanas laikā. Tieši tāpat kā nevar izmantot Bluetooth tastatūru, lai datorā ieietu BIOS. Jums būs vajadzīga tastatūra, kas izmanto 2,4 GHz uztvērēju vai kabeli (kas jebkurā gadījumā ir daudz patīkamāk aiztures dēļ!). Man personīgi ļoti patīk [Lofree Flow84](https://www.lofree.co/products/lofree-flow-the-smoothest-mechanical-keyboard)!

### Instalēšana citam īpašniekam

Ja iekārtojat datoru kādam citam — ģimenes loceklim, jaunam darbiniekam, pircējam — jums nevajadzētu atbildēt uz personīgajiem jautājumiem viņu vietā. Instalētāja pašā pirmajā ekrānā (tastatūras izvēlē) nospiediet `Ctrl + C`, un Omarchy piedāvās tā vietā sagatavot datoru citam īpašniekam. Sistēma instalējas uzreiz, bet visa personīgā iestatīšana — tastatūras izkārtojums, lietotājvārds, parole — tiek atlikta līdz datora pirmajai sāknēšanai. Disks pēc noklusējuma joprojām ir šifrēts, un parole, ko jaunais īpašnieks izvēlas tajā pirmajā sāknēšanā, kļūst arī par šifrēšanas paroli. (Datoru, ko jau esat lietojis, var nodot tālāk arī bez pārinstalēšanas — skatiet [datora atiestatīšanu](48-security.md).)

### Bezuzraudzības instalācijas

ISO var arī instalēt pilnībā pats — bez tastatūras, bez vedņa —, kad tā konfigurācija tam tiek nodota otrajā diskā. Tas ir veids, kā izmantot Omarchy kā bāzes attēlu VM un datoru parkiem. Skatiet [bezuzraudzības instalācijas](51-unattended-installs.md).

### Šifrēšana

Omarchy vienmēr tiek instalēts ar šifrēšanu. Tā ir droša, atbildīga izvēle jebkuram datoram, ko iespējams pazaudēt vai nozagt. Jūs nevēlaties, lai kāds, kam ir piekļuve jūsu aparatūrai, varētu tikt pie jūsu datiem!

Datoram, kam jāsāknējas, kad nav neviena, kas ievadītu diska paroli, piemēram, attālinātam datoram vai tādam, ko esat nodevis aģentam, tā vietā ieslēdziet [pieteikšanos bez paroles](48-security.md#passwordless-login).

### Valoda

Omarchy runā 50 valodās — tajā pašā valodu kopā kā omarchy.org — un noklusējums ir angļu valoda. Lai pārslēgtu, atveriet Omarchy izvēlni un dodieties uz _Iestatīšana > Reģions > Valoda_ vai terminālī palaidiet `omarchy language <code>` (`omarchy language list` parāda kodus). Izvēlne, darbvirsma un paša Omarchy paziņojumi maina valodu nekavējoties, un katra lietotne, ko atverat pēc tam, arī seko. Lietotnes, kas jau bija atvērtas, pārslēdzas, kad tās restartējat.

Lai saglabātu valodu, bet datumus, laikus, skaitļus, naudu, vienības un papīra izmērus rakstītu tā, kā to dara cits reģions (teiksim, angļu valoda ar Eiropas datumiem un 24 stundu pulksteni), izvēlieties reģionu sadaļā _Iestatīšana > Reģions > Formāti_, kur katra izvēle rāda paraugu, vai palaidiet `omarchy region formats <code>` (`omarchy region formats list` parāda kodus). Opcija _Tāpat kā valoda_ atgriež valodas pašas formātus. Tāpat kā valodas pārslēgšana, tas skar lietotnes, ko atverat pēc tam.

Omarchy ir divos izdevumos. Ķīnas izdevumam ir Omarchy Ķīnas spoguļserveri un lietotnes, kas darbojas kontinentālajā Ķīnā bloķēto vietā, ar to īsinājumtaustiņiem; globālais izdevums ir viss pārējais. Instalētājs izvēlas Ķīnas izdevumu pēc kontinentālās Ķīnas laika joslas. Lai pārslēgtu, izvēlieties _Ķīna_ vai _Globālais_ sadaļā _Iestatīšana > Reģions > Izdevums_ vai palaidiet `omarchy region set cn` vai `omarchy region set global`. Tas uzreiz pievieno izdevuma lietotnes un īsinājumtaustiņus un atjaunina sistēmu no tā spoguļserveriem; izstrādātāju rīki, piemēram, npm, pip un Go, seko pēc nākamās restartēšanas. ARM iekārtās sistēmas pakotnes turpina nākt no globālajiem spoguļserveriem, jo Ķīnas serveros pagaidām ir tikai x86 pakotnes.

### Palīdzība, ja iestrēgstat

Ja iestrēgstat, parasti varat atrast kādu, kurš vēlas palīdzēt, kanālā _#omarchy-help_ [kopienas Discord](https://omarchy.org/discord).
