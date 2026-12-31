# Logi un darbvietas

Omarchy ir flīzējoša darbvirsma: logi paši sakārtojas tā, lai aizpildītu ekrānu, nevis pārklātos, un tu pārvietojies starp tiem un starp darbvietām (virtuālajām darbvirsmām) no tastatūras. Omarchy viss notiek ar tastatūru. _IT VISU!_

Ātrākais veids, kā to apgūt, ir ļaut Omi tev parādīt: Omarchy izvēlnē izvēlies _Apgūt > Ekskursija ar Omi_ vai noklikšķini paziņojumu, ko saņem pēc jaunas instalēšanas. Viņa atvērs dažas lietotnes, pārvietos tās šurpu turpu un pēc tam liks tev pašam izmēģināt karstos taustiņus. Tas aizņem pāris minūšu, ieslēdz skaņu, ja tā ir izslēgta, un apstājas ar `Super + D`.

Kad sistēma startējas pirmo reizi, tu iegūsti tukšu darbvietu ar augšējo joslu un doku, un vari noklikšķināt lietotni dokā vai Omarchy logotipu augšējā joslā. Taču ātrais veids ir nospiest `Super + Space`, lai atvērtu Omarchy izvēlni, un no šejienes vari izdarīt teju visu.

![Tukša darbvieta ar augšējo joslu augšā un piesprausto lietotņu doku lejā](images/navigation-dock.webp)

Taču Omarchy izvēlne pat nav paredzēta kā galvenais veids, kā lielāko daļu laika darboties ar sistēmu. Vari kļūt vēl ātrāks! Visas svarīgākās lietotnes ir piesaistītas tieši atsevišķiem karstajiem taustiņiem. Termināli palaiž ar `Super + Return` un pārlūku ar `Super + Shift + Return`. Pamēģini vienu pēc otra, un redzēsi Hyprland flīzēšanas maģiju darbībā:

![Pārlūks un terminālis, izflīzēti blakus](images/navigation-browser-terminal.webp)

Pēc tam vari nospiest `Super + J`, lai sakārtotu tos vienu virs otra, nevis blakus:

![Pārlūks sakārtots virs termināļa](images/navigation-stacked.webp)

Nospied `Super + J` vēlreiz, lai atgrieztu tos blakus novietojumā. Pēc tam pamēģini `Super + Shift + Arrow Right`, atrodoties pārlūkā, lai apmainītu logus vietām.

Tagad pamēģini `Super + Shift + T`, lai palaistu Activity Monitor. Tas parādīsies kā peldošs logs ar virsrakstjoslu, aiz kuras to vilkt, un pogām, lai to minimizētu, maksimizētu, izflīzētu un aizvērtu. Katrs peldošais logs tādu iegūst, lai kur tas atrastos. Vari to izflīzēt ar tā flīzēšanas pogu vai `Super + T` (un nospiest to vēlreiz, lai atkal padarītu to peldošu, jo izflīzētam logam nav virsrakstjoslas). Tagad nospied `Super + Shift + F`, lai atvērtu failu pārvaldnieku. Iegūsi glītu četru logu izkārtojumu:

![Četri izflīzēti logi: pārlūks, terminālis, aktivitāšu monitors un failu pārvaldnieks](images/navigation-fourway-tiling.webp)

### Pārvietošanās

Šos karstos taustiņus izmantosi visu dienu. Pilns saraksts ir sadaļā [karstie taustiņi](10-hotkeys.md), un `Super + K` to parāda ekrānā.

| Karstais taustiņš | Funkcija |
| --- | --- |
| `Super + Arrow` | Pārvieto fokusu uz logu tajā virzienā. Kursors pārvietojas uz tā centru, un ekrāna malā fokuss turpinās uz monitoru tajā pusē |
| `Super + Shift + Arrow` | Apmaina logu vietām ar logu tajā virzienā |
| `Super + 2` | Dodas uz otro darbvietu |
| `Super + Shift + 2` | Pārvieto fokusēto logu uz otro darbvietu (`Super + Shift + 1` to pārvieto atpakaļ) |
| `Super + Shift + Alt + 2` | Pārvieto fokusēto logu uz otro darbvietu, nepārslēdzoties uz to |
| `Super + W` vai `Super + Q` | Aizver logu |
| `Ctrl + Alt + Delete` | Aizver visus logus |
| `Super + F` | Pilnekrāna režīms |
| `Super + Alt + F` | Pilns platums, saglabājot augšējo joslu |
| `Super + Ctrl + F` | Pilnekrāna režīms loga iekšienē (lieliski der YouTube!) |

Ja turi nospiestu `Super` un ar peli noklikšķini uz loga, varēsi pārkārtot, kur tas atrodas. Ja turi `Super` un izmanto peles labo pogu, vari brīvi mainīt loga izmēru.

### Vairāk nekā viens monitors

Ar vairāk nekā vienu monitoru katram monitoram ir savas darbvietas no 1 līdz 10, un katra monitora augšējā josla rāda savas darbvietas un to, kuru tas pašlaik rāda.

- `Super + 2` dodas uz monitora, kurā atrodies, otro darbvietu.
- `Super + Tab` cikliski pāriet cauri monitora, kurā atrodies, darbvietām.
- `Super + Shift + Ctrl + Arrows` pārvieto logu, kurā atrodies, uz monitoru tajā virzienā, uz darbvietu, kuru tas rāda.
- `Super + Shift + Alt + Arrows` pārvieto darbvietu, kurā atrodies, uz monitoru tajā virzienā, kur tā iegūst to pašu numuru, ja tas ir brīvs.

Monitors saglabā savas darbvietas, kad to atvieno: tās pievienojas cita ekrāna darbvietām, sanumurētas pēc tām, kas tam jau ir, un atgriežas ar saviem vecajiem numuriem, kad monitors atgriežas.

### Dwindle pret ritināšanas izkārtojumu

Omarchy noklusējuma izkārtojumu sauc dwindle. Tas visu laiku saglabā visus logus, ko atver vienā darbvietā, redzamus, pat ja tam tie jāsamazina.

![Dwindle izkārtojums ar trim logiem, kas koplieto vienu darbvietu](images/navigation-dwindle-layout.webp)

Taču vari arī izvēlēties pārvērst darbvietu ritināšanas izkārtojumā, kur logi ir sarindoti blakus aiz displeja redzamās malas. Vai arī vari padarīt to peldošu, kur logi brīvi pārklājas un tu tos novieto pats.

![Ritināšanas izkārtojums ar diviem pilna augstuma logiem un paziņojumu, ka darbvietas izkārtojums ir iestatīts uz ritināšanu](images/navigation-scrolling-layout.webp)

Nospiežot `Super + L`, viena darbvieta kļūst peldoša, nospiežot to vēlreiz, tā kļūst ritinoša, un trešā nospiešana to atgriež pie dwindle. `Super + Alt + L` iet cauri tiem pretējā virzienā.

Augšējā josla atzīmē darbvietu, kurā atrodies, ar tās izkārtojumu: kvadrāts dwindle, trīsstūris peldošajam un aplis ritināšanai. Noklikšķinot uz šīs atzīmes, izkārtojums arī mainās cikliski, un tāpat dara arī displeja taustiņš klēpjdatoros, kuriem tāds ir.

Izvēle ir katrai darbvietai atsevišķa, un tā saglabājas. Tā vari saglabāt 1. darbvietu dwindle režīmā pārlūkošanai un 2. darbvietu ritināšanas režīmā kodam, un tās atgriezīsies tādas pašas pēc restartēšanas.

Logs, kas tik un tā ir peldošs (tāds, ko izcēli ar `Super + T`, vai lietotne, kas vienmēr atveras peldoša), saglabājas peldošs, kad darbvieta atgriežas flīzēšanā.

### Noklusējuma izkārtojums

Jaunas darbvietas un jebkura, kurai neesi piešķīris savu izkārtojumu ar `Super + L`, izmanto noklusējuma izkārtojumu. Izvēlies to sadaļā _Izskats > Darbvietas izkārtojums_: Flīzēšana, Peldošs vai Ritināšana. `omarchy hyprland workspace layout default scrolling` to iestata no termināļa.

Mainot noklusējumu, katra darbvieta bez logiem tiek atiestatīta uz to, bet darbvieta ar logiem saglabā izkārtojumu, kas tai ir. Logs, kas minimizēts dokā, joprojām skaitās logs darbvietā, kuru tas atstāja.

### Peldošās darbvietas

Peldoša darbvieta darbojas kā tradicionāla darbvirsma: logi pārklājas, un tu pats tos pārvieto un maini to izmēru. Katram logam tiek piešķirta virsrakstjosla tavas tēmas krāsās ar pogām, lai minimizētu, maksimizētu, izflīzētu un aizvērtu.

![Peldoša darbvieta ar pārklājošiem logiem, katram ar virsrakstjoslu un minimizēšanas, maksimizēšanas, flīzēšanas un aizvēršanas pogām](images/navigation-floating-workspace.webp)

- Noklikšķini uz loga, lai izceltu to priekšplānā.
- Maini tā izmēru no jebkuras malas vai stūra.
- Veic dubultklikšķi uz virsrakstjoslas, lai maksimizētu logu, saglabājot augšējo joslu redzamu, un vēlreiz, lai atgūtu tā veco izmēru.
- `Super + M` arī minimizē fokusēto logu. Minimizēts logs gaida dokā; noklikšķini uz tā lietotnes, lai atgrieztu to atpakaļ.

Chrome un citi uz Chromium balstīti pārlūki iegūst to pašu virsrakstjoslu, jo Omarchy tiem iestata izmantot sistēmas virsrakstjoslu. Pārlūks, kuru esi pārslēdzis atpakaļ uz tā paša rāmi, izlaiž virsrakstjoslu un tā vietā izmanto savu galveni; `Super + Alt + F` to maksimizē, un `Super + M` to minimizē.

### Doks

Katrai darbvietai ir doks ar tavām piespraustajām lietotnēm, visu, kas darbojas, un lietotņu pogu, kas atver režģi ar katru lietotni. `Super + Alt + Space` un _Lietotnes_ Omarchy izvēlnē arī atver šo režģi. Doks paliek ārpusē, kamēr darbvieta ir tukša, un, tiklīdz darbvietai ir logs, tas slēpjas, līdz rādītājs sasniedz tā malu. Pilnekrāna logs to noslēpj pavisam.

![Doks, parādīts virs diviem izflīzētiem logiem, failu pārvaldnieka un Neovim](images/navigation-dock-windows.webp)

![Lietotņu režģis ar meklēšanas lauku un ikonu katrai instalētajai lietotnei](images/navigation-apps-grid.webp)

| Dari šo | Lai |
| --- | --- |
| Noklikšķini uz lietotnes | Atvērtu to vai izceltu tās logu priekšplānā. Noklikšķini vēlreiz, lai cikliski pārietu cauri tās logiem |
| Veic vidējo klikšķi uz lietotnes | Atvērtu jaunu logu |
| Veic labo klikšķi uz lietotnes | Paturētu to dokā, izņemtu to ārā vai aizvērtu to |
| Velc ikonu gar doku | Pārvietotu to. Ievelkot darbojošos lietotni starp pārējām, tā tur paliek |
| Velc lietotņu pogu uz citu ekrāna malu | Pārvietotu doku tur |
| Veic labo klikšķi uz lietotņu pogas | Iestatītu _Novietojumu_, _Izkārtojumu_, _Redzamību_ un _Fonu_ |
| Veic labo klikšķi uz lietotnes režģī vai nospied `Delete` | Atinstalētu to |

Dažas lietotnes uz klikšķi atbild citādi. Files atgriež tikai logu no darbvietas, kurā atrodies, un citādi atver jaunu. Terminal un Agent vienmēr palaiž vēl vienu logu, lai gan minimizēts logs atgriežas pirmais. Lietotnes, ko paturi dokā, ir izbalējušas, kamēr tās nedarbojas.

Lietotņu pogas izvēlne, _Izskats_ Omarchy izvēlnē un komandas terminālī maina tos pašus iestatījumus:

| Iestatījums | Ko tas dara | Omarchy izvēlnē | No termināļa |
| --- | --- | --- | --- |
| _Novietojums_ | Izvēlas ekrāna malu, uz kuras doks atrodas | _Izskats > Doks > Novietojums_ | `omarchy dock position left` |
| _Izkārtojums_ | Iestata [noklusējuma izkārtojumu](#the-default-layout) | _Izskats > Darbvietas izkārtojums_ | `omarchy hyprland workspace layout default scrolling` |
| _Redzamība_ | Saglabā doku vienmēr ieslēgtu, liek pirmajai lietotnei to paslēpt vai saglabā to vienmēr paslēptu | _Izskats > Doks > Redzamība_ | `omarchy dock visibility always` |
| _Fons_ | Saglabā ikonas vienmēr _Stiklainas_ vai _Caurspīdīgas_ | _Izskats > Doks > Fons_ | `omarchy dock background glassy` |

Ja vien neiestati fonu, ikonas stāv kailas uz tukšas darbvietas un uz stiklaina plaukta, kas aizmiglo visu, kas atrodas aiz tām, tiklīdz darbvietai ir logs.

Lai izslēgtu doku, izmanto _Izskats > Doks > Redzamība > Atspējot_ vai `omarchy dock visibility off`. Pēc tam tas iznāk ārā tikai tad, kamēr logs ir minimizēts, lai varētu atgūt šo logu, ja vien joslai nav [logu saraksta vai izvēļņu joslas](09-the-top-bar.md#a-taskbar-or-a-menu-bar).

### Darbvirsmas ikonas

Darbvirsma, kāda tā nāk, ir kaila. _Izskats > Darbvirsmas ikonas_ noliek ikonas tās kreisajā vai labajā pusē tavam datoram, mājas mapei, dokumentiem, diskam, tīklam, pārlūkam, terminālim, iestatījumiem un atkritnei. Veic dubultklikšķi uz vienas, lai to atvērtu.

Lai būtu tikai dažas no tām, nosauc tās, kuras vēlies, secībā:

```bash
omarchy desktop icons left home documents trash
omarchy desktop icons off
```

### Logu grupēšana

Grupa ir vairāki logi, kas koplieto vienu flīzi, kā cilnes. Logus grupē, izmantojot `Super + G`. Tiklīdz esi grupā, katrs logs, ko palaid, kamēr tā ir aktīva, piederēs grupai. Starp šiem grupētajiem logiem vari pārvietoties, izmantojot `Super + Ctrl + Arrow Left/Right` vai `Super + Alt + 1/2/3/4`, lai dotos tieši uz grupētajiem logiem secībā.

Vari pārvietot logu ārā no grupējuma ar `Super + Alt + G` vai izjaukt visu grupu, vēlreiz nospiežot `Super + G`. Visbeidzot, vari pārvietot logus ārpus grupas tajā iekšā ar `Super + Alt + Arrows`.

### Logu izcelšana

Vari izcelt logu ārā no tā darbvietas piešķīruma ar `Super + O`. Tas to piespraudīs kā peldošu logu, kas seko tev līdzi, uz kuru darbvietu tu dotos. Lieliski der video atskaņotājiem un tamlīdzīgiem.

![Aktivitāšu monitors, izcelts un peldošs virs diviem izflīzētiem logiem](images/navigation-popped-window.webp)

### Scratchpad darbvieta

Ir īpaša pilna izmēra scratchpad darbvieta, kas pārklājas pāri jebkurai darbvietai, kurā pašlaik atrodies. Tam, kas atrodas uz tās, piekļūsti, izmantojot `Super + S`, un logus tur novieto, izmantojot `Super + Alt + S`.

Tā labi der vadīklām vai terminālim, ar ko vēlies ātri mijiedarboties, neatstājot pašreizējo darbvietu.

### Quake konsole

Visbeidzot, ir pustāla Quake konsole, kas nolaižas pāri jebkurai darbvietai, kurā pašlaik atrodies. Pārslēdz to ar `Super + the key above Tab` (grave ASV izkārtojumos) un novieto tur logu, izmantojot `Super + Shift + the key above Tab`.

Pirmo reizi, kad tā atveras, tā palaiž termināli. Ja labprātāk tur būtu tavs noklusējuma [aģents](32-ai.md), izvēlies to sadaļā _Setup > Keyboard > Qconsole_. Mašīnas, kas instalētas, pirms šis iestatījums pastāvēja, paliek pie aģenta, līdz to maini.

Kamēr konsolē ir viens logs, tā nolaižas kā centrēts panelis, nevis stiepjas pāri ekrānam. Noliec uz tās otru lietotni, un tā atgriežas pilnā platumā, lai abām būtu vieta sēdēt blakus.

Lai pārvietotu logu nost no scratchpad vai konsoles, nosūti to tieši uz citu darbvietu ar kaut ko līdzīgu `Super + Shift + 1`.

### Pie tā jāpierod!

Paies nedaudz laika, līdz pieradīsi šādi pārvietoties pa savu darbvirsmu, taču, tiklīdz to izdarīsi, būs grūti atgriezties pie tradicionālas ar peli vadītas darbvirsmas pieredzes!
