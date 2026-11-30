# Darba sākšana

Omarchy tiek instalēta, izmantojot ISO. Varat izvēlēties starp pilna diska instalēšanu, kas pārņem visu disku, vai instalēšanu brīvajā vietā, kas ievieto Omarchy diska nepiešķirtajā vietā — tā jūs veicat duālo sāknēšanu līdzās Windows vai citai OS (skatiet [duālās sāknēšanas instalēšana](50-dual-boot-install.md) — ņemiet vērā, ka vispirms Windows būs jāizslēdz BitLocker). Jebkurā gadījumā instalēšana pēc noklusējuma izmanto pilnu šifrēšanu, un pilna diska opcija izdzēsīs izvēlēto disku, tāpēc pirms esoša diska izmantošanas noteikti izveidojiet dublējumu!

Apple Silicon Mac datorā instalēšana tā vietā notiek no macOS, bez ISO vai USB zibatmiņas. Skatiet [Omarchy sistēmai Apple Silicon](44-mac-support.md#omarchy-for-apple-silicon).

Vispirms [lejupielādējiet Omarchy ISO](https://omarchy.org/), ierakstiet to USB zibatmiņā (izmantojiet [Rufus](https://rufus.ie/) operētājsistēmā Windows, [balenaEtcher](https://etcher.balena.io/) operētājsistēmā Mac vai [caligula](https://github.com/ifd3f/caligula) operētājsistēmā Linux) un sāknējiet no zibatmiņas.

_Jums BIOS ir jāizslēdz Secure Boot un/vai TPM. Lai varētu instalēt Omarchy, tie ir jāizslēdz. Tās ir Microsoft drošības shēmas, kas paredzētas Windows un ar Microsoft saistītām Linux distribūcijām._

Pēc tam atbildiet uz konfigurācijas jautājumiem un apstipriniet tos šādi:

 ![install-config](images/install-config.webp)

Pēc tam izvēlieties disku instalēšanai un ērti iekārtojieties, lai vērotu instalēšanas izrādi. Ātrākajos mūsdienu datoros to var paveikt mazāk nekā minūtē, taču pat vecākā datorā tai nevajadzētu aizņemt vairāk par 5 minūtēm.

 ![install-done](images/install-done.webp)

Tagad esat gatavs Omarchy!

### Izmantojiet vadu vai 2.4ghz tastatūru!

Pilna diska šifrēšana neļaus startēšanas laikā ievadīt paroli no Bluetooth tastatūras. Tieši tāpat kā PC datorā nevarat izmantot Bluetooth tastatūru, lai atvērtu BIOS. Jums būs nepieciešama tastatūra, kas izmanto 2.4ghz uztvērēju vai kabeli (kas tik un tā ir daudz patīkamāk aizkaves ziņā!). Man pašam ļoti patīk [Lofree Flow84](https://www.lofree.co/products/lofree-flow-the-smoothest-mechanical-keyboard)!

### Instalēšana citam īpašniekam

Ja iekārtojat datoru kādam citam — ģimenes loceklim, jaunam darbiniekam, pircējam — jums nevajadzētu atbildēt uz personīgajiem jautājumiem viņu vārdā. Instalētāja pašā pirmajā ekrānā (tastatūras izvēlē) nospiediet `Ctrl + C`, un Omarchy tā vietā piedāvās sagatavot datoru citam īpašniekam. Sistēma tiek instalēta uzreiz, taču visa personīgā iestatīšana — tastatūras izkārtojums, lietotājvārds, parole — tiek atlikta līdz datora pirmajai sāknēšanai. Disks joprojām pēc noklusējuma ir šifrēts, un parole, ko jaunais īpašnieks izvēlas šajā pirmajā sāknēšanā, kļūst arī par šifrēšanas paroli. (Datoru, ko jau esat izmantojis, arī var nodot citam bez atkārtotas instalēšanas — skatiet [datora atiestatīšana](48-security.md).)

### Neuzraudzīta instalēšana

ISO var instalēt arī pilnīgi patstāvīgi — bez tastatūras, bez vedņa — kad tā konfigurācija tiek nodota otrajā diskā. Tā Omarchy jāuztver kā bāzes attēls VM un datoru parkam. Skatiet [neuzraudzīta instalēšana](51-unattended-installs.md).

### Šifrēšana

Omarchy vienmēr tiek instalēta ar šifrēšanu. Tā ir droša, atbildīga izvēle jebkuram datoram, ko, iespējams, var pazaudēt vai nozagt. Jūs nevēlaties, lai kāds, kam ir piekļuve jūsu aparatūrai, varētu tikt pie jūsu datiem!

Datoram, kam jāsāknējas, kad tuvumā nav neviena, kas ievadītu diska paroli, piemēram, attālam datoram vai tādam, ko esat nodevis aģentam, tā vietā ieslēdziet [pieteikšanos bez paroles](48-security.md#passwordless-login).

### Valoda

Omarchy runā 50 valodās — tajā pašā kopumā kā omarchy.org — un noklusējuma valoda ir angļu valoda. Lai pārslēgtu, atveriet Omarchy izvēlni un dodieties uz _Iestatījumi > Reģions > Valoda_ vai terminālī palaidiet `omarchy language <code>` (`omarchy language list` parāda kodus). Izvēlne, darbvirsma un paša Omarchy paziņojumi nekavējoties maina valodu, un tām seko arī katra lietotne, ko atverat pēc tam. Lietotnes, kas jau bija atvērtas, pārslēdzas, tiklīdz tās restartējat.

Lai saglabātu valodu, bet datumus, laikus, skaitļus, naudu, vienības un papīra izmērus rakstītu tā, kā to dara cits reģions (piemēram, angļu valoda ar Eiropas datumiem un 24 stundu pulksteni), sadaļā _Iestatījumi > Reģions > Formāti_ izvēlieties reģionu, kur katra izvēle parāda paraugu, vai palaidiet `omarchy region formats <code>` (`omarchy region formats list` parāda kodus). _Tāpat kā valoda_ atgriežas pie valodas pašas formātiem. Tāpat kā valodas maiņa, tā attiecas uz lietotnēm, ko atverat pēc tam.

Omarchy ir pieejama divos izdevumos. Ķīnas izdevumā ir Omarchy Ķīnas spoguļserveri un lietotnes, kas darbojas kontinentālajā Ķīnā bloķēto vietā, ar to karsttaustiņiem; globālais izdevums ir viss pārējais. Instalētājs izvēlas Ķīnas izdevumu pēc kontinentālās Ķīnas laika joslas. Lai pārslēgtu, sadaļā _Iestatījumi > Reģions > Izdevums_ izvēlieties _Ķīna_ vai _Globālā_ vai palaidiet `omarchy region set cn` vai `omarchy region set global`. Tas nekavējoties pievieno izdevuma lietotnes un karsttaustiņus un atjaunina sistēmu no tā spoguļserveriem; izstrādātāja rīki, piemēram, npm, pip un Go, seko pēc nākamās restartēšanas. Apple Silicon gadījumā Asahi pakotnes joprojām nāk no GitHub, tāpēc atjaunināšanai tur ir nepieciešams, lai GitHub būtu sasniedzams.

### Palīdzība, ja iestrēgstat

Ja iestrēgstat, parasti varat atrast kādu, kurš vēlas palīdzēt, kanālā _#omarchy-help_ [kopienas Discord](https://omarchy.org/discord).
