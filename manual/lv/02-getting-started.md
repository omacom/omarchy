# Darba sākšana

Omarchy instalē, izmantojot ISO. Varat izvēlēties starp pilna diska instalēšanu, kas pārņem visu disku, vai brīvās vietas instalēšanu, kas ievieto Omarchy nepiešķirtajā vietā diskā — tā jūs veicat duālo sāknēšanu līdzās Windows vai citai OS (skatiet [duālās sāknēšanas instalēšana](50-dual-boot-install.md) — ņemiet vērā, ka vispirms Windows būs jāizslēdz BitLocker). Jebkurā gadījumā instalēšana pēc noklusējuma izmanto pilnu šifrēšanu, un pilna diska opcija izdzēsīs atlasīto disku, tāpēc pirms esoša diska izmantošanas noteikti izveidojiet rezerves kopiju!

Apple Silicon Mac datorā tā vietā instalējat no macOS, bez ISO vai USB atmiņas. Skatiet [Omarchy priekš Apple Silicon](44-mac-support.md#omarchy-for-apple-silicon).

Vispirms [lejupielādējiet Omarchy ISO](https://omarchy.org/), ievietojiet to USB atmiņā (izmantojiet [Rufus](https://rufus.ie/) operētājsistēmā Windows, [balenaEtcher](https://etcher.balena.io/) operētājsistēmā Mac vai [caligula](https://github.com/ifd3f/caligula) operētājsistēmā Linux) un sāknējiet no atmiņas.

_BIOS ir jāizslēdz Secure Boot un/vai TPM. Tie ir jāizslēdz, lai varētu instalēt Omarchy. Tās ir Microsoft drošības shēmas, kas paredzētas Windows un ar Microsoft saistītajiem Linux izplatījumiem._

Tad atbildiet uz konfigurācijas jautājumiem un apstipriniet tos šādi:

 ![install-config](images/install-config.webp)

Tad atlasiet instalēšanas disku, atslābstiet un vērojiet instalēšanas izrādi. Ātrākajos mūsdienu datoros to var paveikt mazāk nekā minūtē, bet pat vecākā datorā tam nevajadzētu aizņemt vairāk par 5 minūtēm.

 ![install-done](images/install-done.webp)

Tagad esat gatavs Omarchy!

### Lietojiet vadu vai 2.4ghz tastatūru!

Pilna diska šifrēšana neļaus ievadīt paroli no Bluetooth tastatūras startēšanas laikā. Tieši tāpat kā PC datorā nevarat izmantot Bluetooth tastatūru, lai ieietu BIOS. Būs nepieciešama tastatūra, kas izmanto 2.4ghz sargspraudni vai kabeli (kas tik un tā ir daudz labāk latentuma ziņā!). Man personīgi ļoti patīk [Lofree Flow84](https://www.lofree.co/products/lofree-flow-the-smoothest-mechanical-keyboard)!

### Instalēšana citam īpašniekam

Ja iestatāt datoru kādam citam — ģimenes loceklim, jaunam darbiniekam, pircējam — jums nevajadzētu atbildēt uz personīgajiem jautājumiem viņu vietā. Instalētāja pašā pirmajā ekrānā (tastatūras atlasē) nospiediet `Ctrl + C`, un Omarchy tā vietā piedāvās sagatavot datoru citam īpašniekam. Sistēma instalējas uzreiz, bet visa personīgā iestatīšana — tastatūras izkārtojums, lietotājvārds, parole — tiek atlikta līdz datora pirmajai sāknēšanai. Disks joprojām pēc noklusējuma ir šifrēts, un parole, ko jaunais īpašnieks izvēlas šajā pirmajā sāknēšanā, kļūst arī par šifrēšanas paroli. (Datoru, ko jau esat lietojis, var nodot citam arī bez atkārtotas instalēšanas — skatiet [datora atiestatīšana](48-security.md).)

### Instalēšana bez uzraudzības

ISO var instalēt arī pilnībā pats — bez tastatūras, bez vedņa —, kad tam otrajā diskā tiek nodota tā konfigurācija. Tā Omarchy jāuztver kā bāzes attēls VM un datoru parkam. Skatiet [instalēšana bez uzraudzības](51-unattended-installs.md).

### Šifrēšana

Omarchy vienmēr instalē ar šifrēšanu. Tā ir droša un atbildīga izvēle jebkuram datoram, ko, iespējams, var pazaudēt vai nozagt. Jūs taču nevēlaties, lai ikviens, kam ir piekļuve jūsu aparatūrai, varētu tikt pie jūsu datiem!

Datoram, kam jāsāknējas, kad nav neviena, kas ievadītu diska paroli, piemēram, attālam datoram vai tādam, ko esat nodevis aģentam, tā vietā ieslēdziet [pieteikšanos bez paroles](48-security.md#passwordless-login).

### Valoda

Omarchy runā 50 valodās — tajā pašā kopumā kā omarchy.org —, un angļu valoda ir noklusējuma valoda. Lai pārslēgtu, atveriet Omarchy izvēlni un dodieties uz _Setup > Region > Language_ vai terminālī palaidiet `omarchy language <code>` (`omarchy language list` parāda kodus). Izvēlne, darbvirsma un paša Omarchy paziņojumi maina valodu nekavējoties, un ikviena lietojumprogramma, ko atverat pēc tam, arī seko. Lietojumprogrammas, kas jau bija atvērtas, pārslēdzas, tiklīdz tās restartējat.

Lai saglabātu valodu, bet datumus, laikus, skaitļus, naudu, mērvienības un papīra izmērus rakstītu tā, kā to dara citā reģionā (piemēram, angļu valodā ar Eiropas datumiem un 24 stundu pulksteni), izvēlieties reģionu sadaļā _Setup > Region > Formats_, kur katra izvēle parāda paraugu, vai palaidiet `omarchy region formats <code>` (`omarchy region formats list` parāda kodus). _Same as language_ atgriežas pie valodas formātiem. Tāpat kā valodas pārslēgšana, tas sasniedz lietojumprogrammas, ko atverat pēc tam.

### Palīdzība, ja esat iestrēdzis

Ja esat iestrēdzis, parasti varat atrast kādu, kas vēlas palīdzēt, kanālā _#omarchy-help_ [kopienas Discord](https://omarchy.org/discord).
