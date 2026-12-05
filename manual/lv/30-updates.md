# Atjauninājumi

Omarchy un jūsu pakotnes varat uzturēt aktuālas, Omarchy izvēlnē (`Super + Space`) izmantojot _Atjauninājumi > Omarchy_.

Pati Omarchy ir instalēta kā parastas pacman pakotnes no [Omarchy pakotņu krātuves](https://github.com/omacom-io/omarchy-pkgs), tāpēc atjauninājums instalē [jaunāko Omarchy laidienu](https://github.com/omacom/omarchy/releases), palaiž visas gaidošās migrācijas, lai sinhronizētu jūsu sistēmu ar jaunāko versiju, un atjaunina visas sistēmas pakotnes no [Omarchy Arch spoguļa](https://github.com/omacom-io/omarchy-mirror) un [AUR](https://aur.archlinux.org/) (ja esat instalējis kādas AUR pakotnes).

Kad tiks izlaisti jauni laidieni, pa labi no jūsu pulksteņa parādīsies apļveida bultiņas ikona. Noklikšķiniet uz tās, un sāksies atjaunināšanas process.

![update-available](images/update-available.webp)

### Četri kanāli

Omarchy tiek atjaunināta četros kanālos: stable, RC, edge un dev. Jaunas instalācijas sākas stable kanālā (Apple Silicon ierīcēs — edge kanālā, kur sadaļā _Atjauninājumi > Kanāls_ varat izvēlēties stable), kas seko [oficiālajiem laidieniem](https://github.com/omacom/omarchy/releases/), kā arī [stabilajam Omarchy Arch spogulim](https://github.com/omacom-io/omarchy-mirror), kas par vienu mēnesi atpaliek no jaunākā, lai mēs varētu pamanīt visas jaunās nesaderības, kuru dēļ nepieciešamas konfigurācijas izmaiņas, pirms tās cilvēkiem sagādā problēmas.

Bet, ja vēlaties palīdzēt pamanīt šīs iespējamās problēmas, varat darboties edge kanālā. Tādējādi jūsu Omarchy pakotnes sekos jaunākajiem izstrādes būvējumiem, un varēsiet atjaunināties uz jaunākajām Arch pakotnēm, tiklīdz tās būs pieejamas. To vajadzētu darīt tikai tad, ja jums ir pieredze ar Linux un zināt, kā atjaunot sistēmu, kurai radušās problēmas.

Pirms katra jauna lielā laidiena mēs veiksim galīgo pārbaudi, izmantojot RC kanālu. Ja vēlaties palīdzēt ar pēdējo noslīpēšanu, pievienojieties mums #omarchy-release-candidates kanālā Discord.

Visbeidzot ir dev kanāls, kas tieši savieno Omarchy ar pirmkoda git checkout mapē `~/omarchy`, apvienojumā ar edge pakotnēm. Šo kanālu vajadzētu izmantot tikai tad, ja esat pieredzējis Linux lietotājs, strādājat tieši pie Omarchy un esat gatavs paciest bojājumus.

Kanālus varat pārslēgt, Omarchy izvēlnē izmantojot _Atjauninājumi > Kanāls_ (vai terminālī `omarchy channel set <stable|rc|edge|dev>`, bet ar `omarchy channel current` varat redzēt, kur pašlaik atrodaties).

### Kodolu pārslēgšana

Omarchy palaižas ar savu `linux-omarchy` kodolu, bet blakus tam varat paturēt instalētus arī citus, piemēram, standarta Arch `linux` kodolu vai eksperimentālu būvējumu, ko testējat. Ja ir vairāk nekā viens, _Atjauninājumi > Kodols_ Omarchy izvēlnē tos uzskaita ar ķeksīti blakus tam, kas palaižas pēc noklusējuma. Izvēlieties citu, vienreiz ievadiet paroli, un tas tiks palaists pēc nākamās restartēšanas. Pārējie kodoli paliek sāknēšanas izvēlnē, tāpēc joprojām varat kādu izvēlēties manuāli, ja jaunais noklusējuma kodols sagādā problēmas. Terminālī pašreizējo noklusējumu var redzēt ar `omarchy kernel`, instalētos — ar `omarchy kernel list`, bet pārslēgties — ar `omarchy kernel set <kernel>`.

### Programmaparatūras atjauninājumi

Jūsu pakotnes nav vienīgais, kas noveco. Daudzi klēpjdatori un perifērijas ierīces piegādā BIOS, SSD un dokstaciju programmaparatūru, izmantojot Linux Vendor Firmware Service, un _Atjauninājumi > Programmaparatūra_ Omarchy izvēlnē iegūs un instalēs visu, kas jūsu aparatūrai ir pieejams. Pirmajā palaišanas reizē tas instalē `fwupd`. Lielu daļu programmaparatūras var ierakstīt tikai restartēšanas laikā, tāpēc nebrīnieties, ja jums lūgs restartēt datoru.

Kad jums jāmaina kāds iestatījums pašā BIOS, sistēmas izvēlnē (`Super + Escape`) turiet nospiestu `Alt`, un _Restartēt_ pārvērtīsies par _Restartēt uz BIOS_, kas restartēs datoru tieši programmaparatūras iestatījumos, un jums nevajadzēs sāknēšanas laikā noķert pareizo taustiņu. Terminālī tam paredzēta komanda `omarchy system firmware`.

### Brīdinājums par tiešiem pacman/yay atjauninājumiem

Ja jau pārzināt Arch, jums varētu rasties kārdinājums pašam vienkārši palaist `pacman -Syu` vai `yay -Syu`, bet, ja to darīsiet, palaidīsiet garām momentuzņēmumu, migrācijas un konfigurācijas atjauninājumus, ko Omarchy palaiž kopā ar jaunajām pakotnēm. Tāpēc Omarchy patiesībā apturēs tiešu sistēmas jaunināšanu un tā vietā norādīs jums uz `omarchy update`. (Ja patiešām zināt, ko darāt, aizsargs jums pateiks, kā to apiet vienai transakcijai.)

### Atgriešanās pēc slikta atjauninājuma

Ja pēc atjaunināšanas kādreiz rodas problēma, varat atgriezt sistēmu uz momentuzņēmumu, kas uzņemts pirms atjaunināšanas. Jaunās instalācijās Omarchy izvēlnē izvēlieties _Sistēma > Momentuzņēmumi_ vai, datoram startējoties, turiet nospiestu `Space` un izvēlieties momentuzņēmumu no laika pirms atjaunināšanas. Vecākās instalācijās, kas sāknējas ar Limine, Limine startēšanas laikā nospiediet jebkuru taustiņu un tur izvēlieties momentuzņēmumu. Kā momentuzņēmumu atkal padarīt par savu sistēmu, skatiet [sistēmas momentuzņēmumus](47-system-snapshots.md).

![bootloader](images/bootloader.webp)

Ja jūsu konfigurācijas faili kaut kā ir sabojāti, varat arī veikt Omarchy pārinstalēšanu, terminālī izmantojot `omarchy reinstall`. Tas pārinstalēs visas noklusējuma Omarchy pakotnes, pārcels jūs uz stable (Apple Silicon ierīcēs — edge) un pazeminās visas pakotnes, kas ir pārāk jaunas, kā arī atiestatīs visus konfigurācijas failus. Ņemiet vērā, ka, to darot, visas jūsu veiktās izmaiņas Omarchy noklusējuma konfigurācijā tiks pārrakstītas!
