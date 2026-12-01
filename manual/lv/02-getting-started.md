# Kā sākt

Omarchy tiek instalēts, izmantojot ISO. Varat izvēlēties pilna diska instalāciju, kas pārņem visu disku, vai brīvās vietas instalāciju, kas ievieto Omarchy neiedalītajā vietā diskā — tā jūs varat palaist divas sistēmas līdzās Windows vai citai OS (skatiet [divkāršās palaišanas instalāciju](50-dual-boot-install.md) — ņemiet vērā, ka vispirms Windows sistēmā būs jāizslēdz BitLocker). Katrā gadījumā instalācija pēc noklusējuma izmanto pilnu šifrēšanu, un pilna diska opcija izdzēsīs izvēlēto disku, tāpēc pirms esoša diska izmantošanas noteikti izveidojiet rezerves kopiju!

Apple Silicon Mac datorā jūs instalējat no macOS, bez ISO vai USB atmiņas. Skatiet [Omarchy priekš Apple Silicon](44-mac-support.md#omarchy-for-apple-silicon).

Vispirms [lejupielādējiet Omarchy ISO](https://omarchy.org/), ierakstiet to USB atmiņā (izmantojiet [Rufus](https://rufus.ie/) operētājsistēmā Windows, [balenaEtcher](https://etcher.balena.io/) Mac datorā vai [caligula](https://github.com/ifd3f/caligula) Linux sistēmā) un palaidiet datoru no atmiņas.

_Jums BIOS ir jāizslēdz Secure Boot un/vai TPM. Tie ir jāizslēdz, lai varētu instalēt Omarchy. Tās ir Microsoft drošības shēmas, kas paredzētas Windows un ar Microsoft saistītām Linux distribūcijām._

Pēc tam atbildiet uz konfigurācijas jautājumiem un apstipriniet tos šādi:

 ![install-config](images/install-config.webp)

Pēc tam izvēlieties disku instalācijai, atsēdieties un vērojiet instalācijas šovu. Ātrākajās mūsdienu mašīnās to var paveikt mazāk nekā minūtē, bet pat vecākā datorā tam nevajadzētu aizņemt vairāk par 5 minūtēm.

 ![install-done](images/install-done.webp)

Tagad esat gatavs Omarchy!

### Izmantojiet vadu vai 2.4ghz tastatūru!

Pilna diska šifrēšana neļaus jums startēšanas laikā ievadīt paroli no Bluetooth tastatūras. Tāpat kā jūs nevarat izmantot Bluetooth tastatūru, lai ieietu BIOS PC datorā. Jums būs nepieciešama tastatūra, kas izmanto vai nu 2.4ghz donglu, vai kabeli (kas jebkurā gadījumā ir daudz patīkamāk aiztures ziņā!). Man personīgi ļoti patīk [Lofree Flow84](https://www.lofree.co/products/lofree-flow-the-smoothest-mechanical-keyboard)!

### Instalēšana citam īpašniekam

Ja jūs iestatāt datoru kādam citam — ģimenes loceklim, jaunam darbiniekam, pircējam — jums nevajadzētu atbildēt uz personīgajiem jautājumiem viņu vietā. Instalētāja pašā pirmajā ekrānā (tastatūras izvēlē) nospiediet `Ctrl + C`, un Omarchy tā vietā piedāvās sagatavot datoru citam īpašniekam. Sistēma tiek instalēta uzreiz, bet visa personīgā iestatīšana — tastatūras izkārtojums, lietotājvārds, parole — tiek atlikta līdz datora pirmajai palaišanai. Disks joprojām pēc noklusējuma ir šifrēts, un parole, ko jaunais īpašnieks izvēlas šajā pirmajā palaišanas reizē, kļūst arī par šifrēšanas paroli. (Datoru, ko jau esat lietojis, var nodot citam arī bez pārinstalēšanas — skatiet [datora atiestatīšanu](48-security.md).)

### Instalēšana bez uzraudzības

ISO var instalēties arī pilnīgi patstāvīgi — bez tastatūras, bez vedņa —, kad tam otrajā diskā tiek nodota tā konfigurācija. Tas ir veids, kā attiekties pret Omarchy kā pret bāzes attēlu VM un datoru parkam. Skatiet [instalēšanu bez uzraudzības](51-unattended-installs.md).

### Šifrēšana

Omarchy vienmēr tiek instalēts ar šifrēšanu. Tā ir droša, atbildīga izvēle jebkuram datoram, kas, iespējams, var tikt pazaudēts vai nozagts. Jūs nevēlaties, lai kāds, kam ir piekļuve jūsu aparatūrai, varētu tikt pie jūsu datiem!

Datoram, kam jāpalaižas, kad tuvumā nav neviena, kas ievadītu diska paroli, piemēram, attālinātam datoram vai datoram, ko esat nodevis aģentam, tā vietā ieslēdziet [pieteikšanos bez paroles](48-security.md#passwordless-login).

### Valoda

Omarchy runā 50 valodās — tajā pašā komplektā kā omarchy.org —, un angļu valoda ir noklusējuma valoda. Lai pārslēgtu, atveriet Omarchy izvēlni un dodieties uz _Setup > Region > Language_ vai terminālī palaidiet `omarchy language <code>` (`omarchy language list` parāda kodus). Izvēlne, darbvirsma un paša Omarchy paziņojumi maina valodu nekavējoties, un katra lietotne, ko atverat pēc tam, arī seko. Lietotnes, kas jau bija atvērtas, pārslēdzas, tiklīdz tās restartējat.

Lai saglabātu valodu, bet datumus, laikus, skaitļus, naudu, mērvienības un papīra izmērus rakstītu tā, kā to dara citā reģionā (piemēram, angļu valodā ar Eiropas datumiem un 24 stundu pulksteni), izvēlieties reģionu sadaļā _Setup > Region > Formats_, kur katra izvēle parāda paraugu, vai palaidiet `omarchy region formats <code>` (`omarchy region formats list` parāda kodus). _Same as language_ atgriežas pie pašas valodas formātiem. Tāpat kā valodas maiņa, tā attiecas uz lietotnēm, ko atverat pēc tam.

Omarchy ir pieejams divos izdevumos. China izdevumā ir Omarchy Ķīnas spoguļi un lietotnes, kas darbojas kontinentālajā Ķīnā bloķēto vietā, ar to karstajiem taustiņiem; globālais izdevums ir viss pārējais. Instalētājs izvēlas China izdevumu pēc kontinentālās Ķīnas laika joslas. Lai pārslēgtu, sadaļā _Setup > Region > Edition_ izvēlieties _China_ vai _Global_ vai palaidiet `omarchy region set cn` vai `omarchy region set global`. Tas uzreiz pievieno izdevuma lietotnes un karstos taustiņus un atjaunina sistēmu no tā spoguļiem; izstrādātāju rīki, piemēram, npm, pip un Go, seko pēc jūsu nākamās restartēšanas.

### Palīdzība, ja iestrēgstat

Ja iestrēgstat, parasti varat atrast kādu, kas vēlas palīdzēt, kanālā _#omarchy-help_ [kopienas Discord](https://omarchy.org/discord).
