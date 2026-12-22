# Logi un darbvietas

Omarchy ir mozaīkas darbvirsma: logi sakārtojas tā, lai aizpildītu ekrānu, nevis pārklātos, un tu pārvietojies starp tiem un starp darbvietām (virtuālajām darbvirsmām) no tastatūras. Omarchy viss notiek caur tastatūru. _VISU!_

Kad sistēma pirmo reizi startējas, tu iegūsti tukšu darbvietu ar augšējo joslu un doku, un vari noklikšķināt uz lietotnes dokā vai Omarchy logotipa augšējā joslā. Bet ātrais ceļš ir nospiest `Super + Space`, lai atvērtu Omarchy izvēlni, un no šejienes vari izdarīt gandrīz visu.

![Tukša darbvieta ar augšējo joslu augšā un piesprausto lietotņu doku apakšā](images/navigation-dock.webp)

Bet Omarchy izvēlne pat nav paredzēta kā galvenais sistēmas lietošanas veids lielāko daļu laika. Tu vari vēl ātrāk! Visas svarīgākās lietotnes ir piesaistītas tieši atsevišķiem karstajiem taustiņiem. Termināli palaiž ar `Super + Return`, bet pārlūku — ar `Super + Shift + Return`. Pamēģini vienu pēc otra, un redzēsi Hyprland mozaīkas maģiju darbībā:

![Pārlūks un terminālis, izkārtoti mozaīkā blakus](images/navigation-browser-terminal.webp)

Tad vari nospiest `Super + J`, lai sakārtotu tos vienu virs otra, nevis blakus:

![Pārlūks sakārtots virs termināļa](images/navigation-stacked.webp)

Nospied `Super + J` vēlreiz, lai atgrieztu tos blakus pozīcijās. Tad pamēģini `Super + Shift + Arrow Right`, kamēr esi pārlūkā, lai apmainītu logus vietām.

Tagad pamēģini `Super + Shift + T`, lai palaistu Activity Monitor. Tas parādīsies kā peldošs logs ar virsrakstjoslu, aiz kuras to vilkt, un pogām, lai to minimizētu, maksimizētu, ieliktu mozaīkā un aizvērtu. Katrs peldošs logs tādu iegūst, lai kur tas atrastos. Vari to ielikt mozaīkā ar tā mozaīkas pogu vai `Super + T` (un nospiest to vēlreiz, lai atkal padarītu to peldošu, jo mozaīkas logam nav virsrakstjoslas). Tagad nospied `Super + Shift + F`, lai atvērtu failu pārvaldnieku. Tev būs glīts četru logu izkārtojums:

![Četri mozaīkas logi: pārlūks, terminālis, aktivitāšu monitors un failu pārvaldnieks](images/navigation-fourway-tiling.webp)

### Pārvietošanās

Šie ir karstie taustiņi, kurus izmantosi visu dienu. Pilns saraksts ir [karstajos taustiņos](10-hotkeys.md), un `Super + K` to parāda ekrānā.

| Karstais taustiņš | Funkcija |
| --- | --- |
| `Super + Arrow` | Pārvietot fokusu uz logu tajā virzienā. Kursors pārvietojas uz tā centru, un ekrāna malā fokuss turpinās uz monitoru tajā pusē |
| `Super + Shift + Arrow` | Apmainīt logu ar logu tajā virzienā |
| `Super + 2` | Doties uz otro darbvietu |
| `Super + Shift + 2` | Pārvietot fokusēto logu uz otro darbvietu (`Super + Shift + 1` to pārvieto atpakaļ) |
| `Super + Shift + Alt + 2` | Pārvietot fokusēto logu uz otro darbvietu, nepārslēdzoties uz to |
| `Super + W` vai `Super + Q` | Aizvērt logu |
| `Ctrl + Alt + Delete` | Aizvērt visus logus |
| `Super + F` | Pilnekrāns |
| `Super + Alt + F` | Pilns platums, saglabājot augšējo joslu |
| `Super + Ctrl + F` | Pilnekrāns loga iekšienē (labs YouTube!) |

Ja turi nospiestu `Super` un ar peli noklikšķini uz loga, varēsi pārkārtot, kur tas atrodas. Ja turi `Super` un izmanto peles labo pogu, vari brīvi mainīt loga izmēru.

### Vairāk nekā viens monitors

Ar vairāk nekā vienu monitoru katram monitoram ir savas darbvietas no 1 līdz 10, un katra monitora augšējā josla rāda savas darbvietas un to, kuru tas rāda.

- `Super + 2` dodas uz monitora, kurā esi, otro darbvietu.
- `Super + Tab` cikliski pārslēdzas caur monitora, kurā esi, darbvietām.
- `Super + Shift + Ctrl + Arrows` pārvieto logu, kurā esi, uz monitoru tajā virzienā, uz darbvietu, kuru tas rāda.
- `Super + Shift + Alt + Arrows` pārvieto darbvietu, kurā esi, uz monitoru tajā virzienā, kur tā iegūst to pašu numuru, ja tas ir brīvs.

Monitors saglabā savas darbvietas, kad to atvieno: tās pievienojas cita ekrāna darbvietām, sanumurētas aiz tām, kas tam jau ir, un atgriežas ar saviem vecajiem numuriem, kad monitors atgriežas.

### Dwindle pret ritināšanas izkārtojumu

Omarchy noklusējuma izkārtojums saucas dwindle. Tas visu laiku tur visus logus, ko atver vienā darbvietā, redzamus, pat ja tam tie jāsamazina.

![Dwindle izkārtojums ar trim logiem, kas dala vienu darbvietu](images/navigation-dwindle-layout.webp)

Bet vari arī izvēlēties pārvērst darbvietu ritināšanas izkārtojumā, kur logi sarindoti blakus aiz displeja redzamās malas. Vai vari to padarīt peldošu, kur logi brīvi pārklājas un tu tos izvieto pats.

![Ritināšanas izkārtojums ar diviem pilna augstuma logiem un paziņojumu, ka darbvietas izkārtojums ir iestatīts uz ritināšanu](images/navigation-scrolling-layout.webp)

Nospiežot `Super + L`, viena darbvieta kļūst peldoša, nospiežot vēlreiz — ritinoša, un trešā nospiešana to atgriež dwindle. `Super + Alt + L` iet caur tiem pretējā virzienā.

Augšējā josla atzīmē darbvietu, kurā esi, ar tās izkārtojumu: kvadrāts dwindle, trijstūris peldošajam un aplis ritināšanai. Noklikšķinot uz šīs atzīmes, izkārtojums arī cikliski mainās, tāpat kā displeja taustiņš klēpjdatoros, kuriem tāds ir.

Izvēle ir katrai darbvietai atsevišķi, un tā saglabājas. Tātad vari darbvietu 1 turēt dwindle pārlūkošanai un darbvietu 2 ritināšanai kodam, un tās atgriezīsies tādas pēc restartēšanas.

Logs, kas tāpat peldošs (tāds, ko izcēli ar `Super + T`, vai lietotne, kas vienmēr atveras peldoša), paliek peldošs, kad darbvieta atgriežas mozaīkā.

### Noklusējuma izkārtojums

Jaunas darbvietas un jebkura, kurai neesi devis savu izkārtojumu ar `Super + L`, izmanto noklusējuma izkārtojumu. Izvēlies to sadaļā _Izskats > Darbvietas izkārtojums_: Mozaīkas, Peldošais vai Ritināšanas. `omarchy hyprland workspace layout default scrolling` to iestata no termināļa.

Noklusējuma maiņa atiestata uz to katru darbvietu bez logiem, bet darbvieta ar logiem saglabā izkārtojumu, kas tai ir. Logs, kas minimizēts dokā, joprojām skaitās logs darbvietā, kuru tas atstāja.

### Peldošās darbvietas

Peldoša darbvieta darbojas kā tradicionāla darbvirsma: logi pārklājas, un tu tos pārvieto un maini to izmērus pats. Katrs logs iegūst virsrakstjoslu tavas tēmas krāsās ar pogām, lai minimizētu, maksimizētu, ieliktu mozaīkā un aizvērtu.

![Peldoša darbvieta ar pārklājošiem logiem, katram ar virsrakstjoslu un minimizēšanas, maksimizēšanas, mozaīkas un aizvēršanas pogām](images/navigation-floating-workspace.webp)

- Noklikšķini uz loga, lai izceltu to priekšplānā.
- Maini tā izmēru no jebkuras malas vai stūra.
- Veic dubultklikšķi uz virsrakstjoslas, lai maksimizētu logu, saglabājot augšējo joslu redzamu, un vēlreiz, lai atgūtu tā veco izmēru.
- `Super + M` arī minimizē fokusēto logu. Minimizēts logs gaida dokā; noklikšķini uz tā lietotnes, lai to atgrieztu.

Chrome un citi uz Chromium balstīti pārlūki iegūst to pašu virsrakstjoslu, jo Omarchy tiem iestata izmantot sistēmas virsrakstjoslu. Pārlūks, kuru esi pārslēdzis atpakaļ uz tā paša rāmi, izlaiž virsrakstjoslu un tā vietā izmanto savu galveni; `Super + Alt + F` to maksimizē, un `Super + M` to minimizē.

### Doks

Katrai darbvietai ir doks ar tavām piespraustajām lietotnēm, visu, kas darbojas, un lietotņu pogu, kas atver režģi ar katru lietotni. `Super + Alt + Space` un _Lietotnes_ Omarchy izvēlnē arī atver šo režģi. Doks paliek ārā, kamēr darbvieta ir tukša, un, tiklīdz darbvietā ir logs, tas slēpjas, līdz rādītājs sasniedz tā malu. Pilnekrāna logs to slēpj pavisam.

![Doks, parādīts virs diviem mozaīkas logiem, failu pārvaldnieka un Neovim](images/navigation-dock-windows.webp)

![Lietotņu režģis ar meklēšanas lauku un ikonu katrai instalētajai lietotnei](images/navigation-apps-grid.webp)

| Dari tā | Lai |
| --- | --- |
| Noklikšķini uz lietotnes | To atvērtu vai izceltu tās logu priekšplānā. Noklikšķini vēlreiz, lai cikliski pārslēgtos caur tās logiem |
| Noklikšķini ar vidējo pogu uz lietotnes | Atvērtu jaunu logu |
| Noklikšķini ar labo pogu uz lietotnes | To paturētu dokā, izņemtu no tā vai aizvērtu |
| Velc ikonu gar doku | To pārvietotu. Ievilkt darbojošos lietotni starp pārējām to patur tur |
| Velc lietotņu pogu uz citu ekrāna malu | Pārvietotu doku turp |
| Noklikšķini ar labo pogu uz lietotņu pogas | Iestatītu _Pozīciju_, _Izkārtojumu_, _Redzamību_ un _Fonu_ |
| Noklikšķini ar labo pogu uz lietotnes režģī vai nospied `Delete` | To atinstalētu |

Dažas lietotnes uz klikšķi atbild citādi. Files tikai atgriež logu no darbvietas, kurā esi, un citādi atver jaunu. Terminal un Agent vienmēr palaiž vēl vienu logu, lai gan minimizēts logs atgriežas pirmais. Lietotnes, kuras turi dokā, ir izbalējušas, kamēr tās nedarbojas.

Lietotņu pogas izvēlne, _Izskats_ Omarchy izvēlnē un komandas terminālī visas maina tos pašus iestatījumus:

| Iestatījums | Ko tas dara | Omarchy izvēlnē | No termināļa |
| --- | --- | --- | --- |
| _Pozīcija_ | Izvēlas ekrāna malu, uz kuras doks atrodas | _Izskats > Doks > Doka pozīcija_ | `omarchy dock position left` |
| _Izkārtojums_ | Iestata [noklusējuma izkārtojumu](#the-default-layout) | _Izskats > Darbvietas izkārtojums_ | `omarchy hyprland workspace layout default scrolling` |
| _Redzamība_ | Tur doku vienmēr ieslēgtu, liek pirmajai lietotnei to paslēpt vai tur to vienmēr paslēptu | _Izskats > Doks > Doka redzamība_ | `omarchy dock visibility always` |
| _Fons_ | Tur ikonas vienmēr _Glassy_ vai _Clear_ | _Izskats > Doks > Doka fons_ | `omarchy dock background glassy` |

Ja vien neiestati fonu, ikonas stāv kailas tukšā darbvietā un uz stiklaina plaukta, kas aizmiglo visu, kas aiz tām, tiklīdz darbvietā ir logs.

Lai izslēgtu doku, izmanto _Izskats > Doks > Doka redzamība > Atspējot doku_ vai `omarchy dock visibility off`.

### Logu grupēšana

Grupa ir vairāki logi, kas dala vienu mozaīkas vietu, kā cilnes. Logus grupē ar `Super + G`. Tiklīdz esi grupā, katrs logs, ko palaid, kamēr tā ir aktīva, piederēs grupai. Starp šiem grupētajiem logiem vari pārvietoties ar `Super + Ctrl + Arrow Left/Right` vai `Super + Alt + 1/2/3/4`, lai dotos tieši uz grupētajiem logiem pēc kārtas.

Logu vari pārvietot ārā no grupas ar `Super + Alt + G` vai izjaukt visu grupu, vēlreiz nospiežot `Super + G`. Visbeidzot, logus ārpus grupas vari pārvietot tajā ar `Super + Alt + Arrows`.

### Logu izcelšana

Logu vari izcelt no tā darbvietas vietas ar `Super + O`. Tas to piespraudīs kā peldošu logu, kas seko tev uz jebkuru darbvietu, uz kuru dodies. Lieliski video atskaņotājiem un tamlīdzīgiem.

![Aktivitāšu monitors, izcelts un peldošs virs diviem mozaīkas logiem](images/navigation-popped-window.webp)

### Scratchpad darbvieta

Ir īpaša pilna izmēra scratchpad darbvieta, kas pārklājas virs jebkuras darbvietas, kurā pašlaik esi. Tam, kas tajā ir, piekļūsti ar `Super + S`, un logus tur izvieto ar `Super + Alt + S`.

Tā labi darbojas vadīklām vai terminālim, ar ko gribi ātri mijiedarboties, neatstājot pašreizējo darbvietu.

### Quake konsole

Visbeidzot, ir pusauģstuma Quake konsole, kas nolaižas virs jebkuras darbvietas, kurā pašlaik esi. Pārslēdz to ar `Super + taustiņš virs Tab` (grave ASV izkārtojumos) un izvieto logu tur ar `Super + Shift + taustiņš virs Tab`.

Pirmo reizi, kad tā atveras, tā palaiž tavu noklusējuma [aģentu](32-ai.md) vai lūdz tev izvēlēties vienu, ja vēl neesi izvēlējies. Kamēr konsolē ir viens logs, tā nolaižas kā centrēts panelis, nevis stiepjas pāri ekrānam. Ieliec tajā otru lietotni, un tā atgriežas pilnā platumā, lai abām būtu vieta blakus.

Lai pārvietotu logu prom no scratchpad vai konsoles, nosūti to tieši uz citu darbvietu ar kaut ko līdzīgu `Super + Shift + 1`.

### Būs mazliet jāpierod!

Paiet mazliet laika, kamēr pierod šādi pārvietoties pa darbvirsmu, bet, kad būsi pieradis, būs grūti atgriezties pie tradicionālas, ar peli vadītas darbvirsmas pieredzes!
