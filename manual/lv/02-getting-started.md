# Darba sākšana

Omarchy tiek instalēts, izmantojot ISO. Varat izvēlēties starp pilna diska instalēšanu, kas pārņem visu disku, vai brīvās vietas instalēšanu, kas ievieto Omarchy diska nepiešķirtajā vietā — tā jūs veicat duālo sāknēšanu līdzās Windows vai citai OS (skatiet [duālās sāknēšanas instalēšana](50-dual-boot-install.md) — ņemiet vērā, ka vispirms Windows būs jāizslēdz BitLocker). Jebkurā gadījumā instalēšana pēc noklusējuma izmanto pilnu šifrēšanu, un pilna diska opcija dzēsīs izvēlēto disku, tāpēc pirms esoša diska izmantošanas noteikti izveidojiet dublējumu!

Apple Silicon Mac datorā jūs tā vietā instalējat no macOS, bez ISO vai USB atmiņas. Skatiet [Omarchy Apple Silicon ierīcēm](44-mac-support.md#omarchy-for-apple-silicon).

Vispirms [lejupielādējiet Omarchy ISO](https://omarchy.org/), ierakstiet to USB atmiņā (izmantojiet [Rufus](https://rufus.ie/) operētājsistēmā Windows, [balenaEtcher](https://etcher.balena.io/) Mac datorā vai [caligula](https://github.com/ifd3f/caligula) operētājsistēmā Linux) un sāknējiet no atmiņas.

_Jums BIOS ir jāizslēdz Secure Boot un/vai TPM. Jums tie ir jāizslēdz, lai varētu instalēt Omarchy. Tās ir Microsoft drošības shēmas, kas paredzētas Windows un ar Microsoft saistītām Linux distribūcijām._

Pēc tam atbildiet uz konfigurācijas jautājumiem un apstipriniet tos šādi:

 ![install-config](images/install-config.webp)

Pēc tam izvēlieties disku instalēšanai, ērti iekārtojieties un vērojiet instalēšanas izrādi. Ātrākajās mūsdienu iekārtās to var paveikt mazāk nekā minūtē, taču pat vecākā datorā tam nevajadzētu aizņemt vairāk par 5 minūtēm.

 ![install-done](images/install-done.webp)

Tagad esat gatavs Omarchy!

### Izmantojiet vadu vai 2.4ghz klaviatūru!

Pilna diska šifrēšana neļaus jums startēšanas laikā ievadīt paroli no Bluetooth klaviatūras. Tieši tāpat kā jūs nevarat izmantot Bluetooth klaviatūru, lai iekļūtu BIOS personālajā datorā. Jums būs nepieciešama klaviatūra, kas izmanto vai nu 2.4ghz sargspraudni, vai kabeli (kas tik un tā ir daudz patīkamāk latentuma ziņā!). Man pašam ļoti patīk [Lofree Flow84](https://www.lofree.co/products/lofree-flow-the-smoothest-mechanical-keyboard)!

### Instalēšana citam īpašniekam

Ja jūs iestatāt iekārtu kādam citam — ģimenes loceklim, jaunam darbiniekam, pircējam — jums nevajadzētu viņu vietā atbildēt uz personīgajiem jautājumiem. Nospiediet `Ctrl + C` pašā pirmajā instalētāja ekrānā (klaviatūras izvēlē), un Omarchy tā vietā piedāvās sagatavot iekārtu citam īpašniekam. Sistēma tiek instalēta uzreiz, taču visa personīgā iestatīšana — klaviatūras izkārtojums, lietotājvārds, parole — tiek atlikta līdz iekārtas pirmajai sāknēšanai. Disks joprojām ir šifrēts, un parole, ko jaunais īpašnieks izvēlas šajā pirmajā sāknēšanā, kļūst arī par šifrēšanas paroli. (Iekārtu, kuru jau esat lietojis, arī var nodot bez pārinstalēšanas — skatiet [datora atiestatīšana](48-security.md).)

### Neuzraudzītas instalēšanas

ISO var instalēt arī pilnībā pats — bez klaviatūras, bez vedņa —, kad tam otrajā diskā tiek nodota tā konfigurācija. Tas ir veids, kā izmantot Omarchy kā bāzes attēlu VM un iekārtu parkam. Skatiet [neuzraudzītas instalēšanas](51-unattended-installs.md).

### Šifrēšana

Omarchy vienmēr tiek instalēts ar šifrēšanu. Tā ir droša, atbildīga izvēle jebkuram datoram, kuru iespējams pazaudēt vai kurš var tikt nozagts. Jūs nevēlaties, lai kāds, kam ir piekļuve jūsu aparatūrai, varētu tikt pie jūsu datiem!

Iekārtai, kurai jāsāknējas, nevienam neesot klāt, lai ievadītu diska paroli, piemēram, attālai iekārtai vai tādai, kuru esat nodevis aģentam, tā vietā ieslēdziet [pieteikšanos bez paroles](48-security.md#passwordless-login).

### Valoda

Omarchy runā 50 valodās — tajā pašā komplektā kā omarchy.org —, un angļu valoda ir noklusējuma valoda. Lai pārslēgtu, atveriet Omarchy izvēlni un dodieties uz _Setup > Region > Language_ vai terminālī palaidiet `omarchy language <code>` (`omarchy language list` parāda kodus). Izvēlne, darbvirsma un paša Omarchy paziņojumi nekavējoties maina valodu, un arī katra lietotne, kuru pēc tam atverat, tiem seko. Lietotnes, kas jau bija atvērtas, pārslēdzas, tiklīdz tās restartējat.

Lai saglabātu valodu, bet datumus, laikus, skaitļus, naudu, mērvienības un papīra izmērus rakstītu tā, kā to dara cits reģions (piemēram, angļu valoda ar Eiropas datumiem un 24 stundu pulksteni), izvēlieties reģionu sadaļā _Setup > Region > Formats_, kur katra izvēle parāda paraugu, vai palaidiet `omarchy region formats <code>` (`omarchy region formats list` parāda kodus). _Same as language_ atgriež valodas pašas formātus. Tāpat kā valodas maiņa, tā sasniedz lietotnes, kuras atverat pēc tam.

Omarchy ir pieejams divos izdevumos. Ķīnas izdevumā ir Omarchy Ķīnas spoguļi un lietotnes, kas darbojas kontinentālajā Ķīnā bloķēto vietā, ar to karstajiem taustiņiem; globālais izdevums ir viss pārējais. Instalētājs izvēlas Ķīnas izdevumu pēc kontinentālās Ķīnas laika joslas. Lai pārslēgtu, izvēlieties _China_ vai _Global_ sadaļā _Setup > Region > Edition_ vai palaidiet `omarchy region set cn` vai `omarchy region set global`. Tas nekavējoties pievieno izdevuma lietotnes un karstos taustiņus un atjaunina sistēmu no tā spoguļiem; izstrādātāja rīki, piemēram, npm, pip un Go, seko pēc nākamās restartēšanas.

### Palīdzība, ja esat iestrēdzis

Ja esat iestrēdzis, parasti varat atrast kādu, kas vēlas palīdzēt, _#omarchy-help_ kanālā [kopienas Discord](https://omarchy.org/discord).
