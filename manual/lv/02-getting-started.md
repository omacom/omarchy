# Darba sākšana

Omarchy instalē, izmantojot ISO. Varat izvēlēties starp pilna diska instalāciju, kas pārņem visu disku, vai brīvās vietas instalāciju, kas ievieto Omarchy diska nepiešķirtajā vietā — tā jūs varat veikt duālo sāknēšanu līdzās Windows vai citai OS (skatiet [duālās sāknēšanas instalācija](50-dual-boot-install.md) — ņemiet vērā, ka vispirms Windows sistēmā būs jāizslēdz BitLocker). Jebkurā gadījumā instalācija pēc noklusējuma izmanto pilnu šifrēšanu, un pilna diska opcija izdzēsīs atlasīto disku, tāpēc pirms esoša diska izmantošanas noteikti izveidojiet rezerves kopiju!

Apple Silicon Mac datorā instalēšana notiek no macOS, bez ISO vai USB zibatmiņas. Skatiet [Omarchy priekš Apple Silicon](44-mac-support.md#omarchy-for-apple-silicon).

[Vispirms lejupielādējiet Omarchy ISO](https://omarchy.org/), ierakstiet to USB zibatmiņā (izmantojiet [Rufus](https://rufus.ie/) Windows sistēmā, [balenaEtcher](https://etcher.balena.io/) Mac datorā vai [caligula](https://github.com/ifd3f/caligula) Linux sistēmā) un sāknējiet no zibatmiņas.

Pirms USB zibatmiņas sāknēšanas UEFI iestatījumos izslēdziet **Secure Boot**, bet atstājiet **TPM 2.0** ieslēgtu. Kad Omarchy būs instalēts, varēsiet [iestatīt Secure Boot](48-security.md#secure-boot).

Tad atbildiet uz konfigurācijas jautājumiem un apstipriniet tos šādi:

 ![install-config](images/install-config.webp)

Tad atlasiet disku instalācijai, apsēdieties ērtāk un vērojiet instalācijas izrādi. Ātrākajos mūsdienu datoros to var paveikt mazāk nekā minūtē, bet pat vecākā datorā tai nevajadzētu aizņemt vairāk par 5 minūtēm.

 ![install-done](images/install-done.webp)

Tagad esat gatavs Omarchy!

### Izmantojiet vadu vai 2.4ghz tastatūru!

Pilna diska šifrēšana neļaus startēšanas laikā ievadīt paroli no Bluetooth tastatūras. Tieši tāpat kā nevarat izmantot Bluetooth tastatūru, lai datorā atvērtu BIOS. Jums būs vajadzīga tastatūra, kas izmanto vai nu 2.4ghz sargspraudni, vai kabeli (kas aiztures ziņā tik un tā ir daudz patīkamāk!). Man personīgi ļoti patīk [Lofree Flow84](https://www.lofree.co/products/lofree-flow-the-smoothest-mechanical-keyboard)!

### Instalēšana citam īpašniekam

Ja iestatāt datoru kādam citam — ģimenes loceklim, jaunam darbiniekam, pircējam —, jums nevajadzētu atbildēt uz personīgajiem jautājumiem viņu vietā. Instalētāja pašā pirmajā ekrānā (tastatūras izvēlē) nospiediet `Ctrl + C`, un Omarchy piedāvās tā vietā sagatavot datoru citam īpašniekam. Sistēma tiek instalēta uzreiz, bet visa personīgā iestatīšana — tastatūras izkārtojums, lietotājvārds, parole — tiek atlikta līdz datora pirmajai sāknēšanai. Disks joprojām ir šifrēts, un parole, ko jaunais īpašnieks izvēlas šajā pirmajā sāknēšanā, kļūst arī par šifrēšanas paroli. (Datoru, ko jau esat lietojis, var nodot citam arī bez pārinstalēšanas — skatiet [datora atiestatīšana](48-security.md).)

### Instalēšana bez uzraudzības

ISO var instalēties arī pilnīgi patstāvīgi — bez tastatūras, bez vedņa —, ja tam otrajā diskā iedod tā konfigurāciju. Tas ir veids, kā Omarchy izmantot kā bāzes attēlu VM un datoru parkam. Skatiet [instalēšana bez uzraudzības](51-unattended-installs.md).

### Šifrēšana

Omarchy vienmēr tiek instalēts ar šifrēšanu. Tā ir droša, atbildīga izvēle jebkuram datoram, ko iespējams pazaudēt vai nozagt. Jūs nevēlaties, lai kāds, kam ir piekļuve jūsu aparatūrai, varētu tikt pie jūsu datiem!

Datoram, kam jāsāknējas bez neviena klātbūtnes, kas ievadītu diska paroli, piemēram, attālinātam datoram vai tādam, ko esat nodevis aģentam, tā vietā ieslēdziet [pieteikšanos bez paroles](48-security.md#passwordless-login).

### Valoda

Omarchy runā 50 valodās — tajā pašā komplektā kā omarchy.org —, un angļu valoda ir noklusējuma valoda. Lai pārslēgtu, atveriet Omarchy izvēlni un dodieties uz _Iestatīšana > Reģions > Valoda_ vai terminālī palaidiet `omarchy language <code>` (`omarchy language list` parāda kodus). Izvēlne, darbvirsma un paša Omarchy paziņojumi maina valodu nekavējoties, un ikviena lietotne, ko atverat pēc tam, arī seko. Lietotnes, kas jau bija atvērtas, pārslēdzas, tiklīdz tās restartējat.

Lai saglabātu valodu, bet datumus, laikus, skaitļus, naudu, mērvienības un papīra izmērus rakstītu tā, kā to dara citā reģionā (piemēram, angļu valoda ar Eiropas datumiem un 24 stundu pulksteni), izvēlieties reģionu sadaļā _Iestatīšana > Reģions > Formāti_, kur katra izvēle parāda paraugu, vai palaidiet `omarchy region formats <code>` (`omarchy region formats list` parāda kodus). _Tāpat kā valoda_ atgriež valodas pašas formātus. Tāpat kā valodas pārslēgšana, tā sasniedz lietotnes, ko atverat pēc tam.

Omarchy ir pieejams divos izdevumos. Ķīnas izdevumā ir Omarchy Ķīnas spoguļserveri un lietotnes, kas darbojas kontinentālajā Ķīnā bloķēto vietā, ar to karstajiem taustiņiem; globālais izdevums ir viss pārējais. Instalētājs izvēlas Ķīnas izdevumu pēc kontinentālās Ķīnas laika joslas. Lai pārslēgtu, sadaļā _Iestatīšana > Reģions > Izdevums_ izvēlieties _Ķīna_ vai _Globālais_ vai palaidiet `omarchy region set cn` vai `omarchy region set global`. Tas uzreiz pievieno izdevuma lietotnes un karstos taustiņus un atjaunina sistēmu no tā spoguļserveriem; izstrādātāja rīki, piemēram, npm, pip un Go, seko pēc nākamās restartēšanas.

### Palīdzība, ja esat iestrēdzis

Ja esat iestrēdzis, parasti varat atrast kādu, kas vēlas palīdzēt, kanālā _#omarchy-help_ [kopienas Discord](https://omarchy.org/discord).
