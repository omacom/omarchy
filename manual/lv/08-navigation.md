# Logi un darbvietas

Omarchy ir mozaīkas darbvirsma: logi paši izkārtojas tā, lai aizpildītu ekrānu, nevis pārklātos, un tu pārvietojies starp tiem un starp darbvietām (virtuālajām darbvirsmām) no tastatūras. Viss Omarchy notiek no tastatūras. _VISU!_

Kad sistēma pirmo reizi startējas, tu saņem tukšu darbvietu ar augšējo joslu un doku, un tu vari noklikšķināt lietotni dokā vai Omarchy logo augšējā joslā. Bet ātrais veids ir nospiest `Super + Space`, lai atvērtu Omarchy izvēlni, un no šejienes tu vari izdarīt teju visu.

![Tukša darbvieta ar augšējo joslu augšā un piestiprināto lietotņu doku lejā](images/navigation-dock.webp)

Bet Omarchy izvēlne pat nav paredzēta kā galvenais veids, kā lielāko daļu laika darboties ar sistēmu. Tu vari būt vēl ātrāks! Visas svarīgākās lietotnes ir piesaistītas tieši atsevišķiem karstajiem taustiņiem. Tu startē termināli ar `Super + Return` un pārlūku ar `Super + Shift + Return`. Pamēģini vienu pēc otra, un tu redzēsi Hyprland mozaīkas burvību darbībā:

![Pārlūks un terminālis, izkārtoti mozaīkā blakus](images/navigation-browser-terminal.webp)

Pēc tam tu vari nospiest `Super + J`, lai sakrautu tos vienu virs otra, nevis blakus:

![Pārlūks sakrauts virs termināļa](images/navigation-stacked.webp)

Nospied `Super + J` vēlreiz, lai atgrieztu tos blakus pozīcijās. Pēc tam pamēģini `Super + Shift + Arrow Right`, kamēr esi pārlūkā, lai samainītu logus vietām.

Tagad pamēģini `Super + Shift + T`, lai startētu Activity Monitor. Tas parādīsies kā peldošs logs, ar virsrakstjoslu, aiz kuras to vilkt, un pogām, lai to minimizētu, maksimizētu, izkārtotu mozaīkā un aizvērtu. Katrs peldošs logs tādu saņem, lai kur tas būtu. Tu vari to izkārtot mozaīkā, izmantojot tā mozaīkas pogu vai `Super + T` (un nospied to vēlreiz, lai padarītu to atkal peldošu, jo mozaīkas logam nav virsrakstjoslas). Tagad nospied `Super + Shift + F`, lai atvērtu failu pārvaldnieku. Tev būs glīts četru logu izkārtojums:

![Četri mozaīkā izkārtoti logi: pārlūks, terminālis, activity monitor un failu pārvaldnieks](images/navigation-fourway-tiling.webp)

### Pārvietošanās

Šie ir karstie taustiņi, ko tu izmantosi visu dienu. Pilns saraksts ir [karstajos taustiņos](10-hotkeys.md), un `Super + K` to parāda uz ekrāna.

| Karstais taustiņš | Funkcija |
| --- | --- |
| `Super + Arrow` | Pārvieto fokusu uz logu tajā virzienā. Kursors pārvietojas uz tā centru, un ekrāna malā fokuss pāriet uz monitoru tajā pusē |
| `Super + Shift + Arrow` | Samaina logu ar to, kas ir tajā virzienā |
| `Super + 2` | Dodas uz otro darbvietu |
| `Super + Shift + 2` | Pārvieto fokusēto logu uz otro darbvietu (`Super + Shift + 1` to pārvieto atpakaļ) |
| `Super + Shift + Alt + 2` | Pārvieto fokusēto logu uz otro darbvietu, nepārslēdzoties uz to |
| `Super + W` vai `Super + Q` | Aizver logu |
| `Ctrl + Alt + Delete` | Aizver visus logus |
| `Super + F` | Pilnekrāna |
| `Super + Alt + F` | Pilnā platumā, saglabājot augšējo joslu |
| `Super + Ctrl + F` | Pilnekrāna loga iekšienē (labi der YouTube!) |

Ja tu turi nospiestu `Super` un ar peli noklikšķini uz loga, tu varēsi pārkārtot, kur tas atrodas. Ja tu turi `Super` un izmanto peles labo pogu, tu vari brīvi mainīt loga izmēru.

### Vairāk nekā viens monitors

Ar vairāk nekā vienu monitoru katram monitoram ir savas darbvietas no 1 līdz 10, un katra monitora augšējā josla rāda savas darbvietas un to, kuru tas pašlaik rāda.

- `Super + 2` dodas uz monitora, kurā tu esi, otro darbvietu.
- `Super + Tab` cikliski pārslēdzas caur monitora, kurā tu esi, darbvietām.
- `Super + Shift + Ctrl + Arrows` pārvieto logu, kurā tu esi, uz monitoru tajā virzienā, uz darbvietu, ko tas rāda.
- `Super + Shift + Alt + Arrows` pārvieto darbvietu, kurā tu esi, uz monitoru tajā virzienā, kur tā iegūst to pašu numuru, ja tas ir brīvs.

Monitors saglabā savas darbvietas, kad tu to atvieno: tās pievienojas cita ekrāna darbvietām, numurētas pēc tām, kas tam jau ir, un atgriežas ar saviem vecajiem numuriem, kad monitors atgriežas.

### Dwindle un ritināšanas izkārtojums

Omarchy noklusējuma izkārtojumu sauc dwindle. Tas tur visus logus, ko tu atver vienā darbvietā, visu laiku redzamus, pat ja tam tie jāsamazina.

![Dwindle izkārtojums ar trim logiem, kas dala vienu darbvietu](images/navigation-dwindle-layout.webp)

Bet tu vari arī izvēlēties pārvērst darbvietu ritināšanas izkārtojumā, kur logi ir sarindoti blakus, aiz displeja redzamās malas. Vai arī tu vari padarīt to peldošu, kur logi brīvi pārklājas un tu tos novieto pats.

![Ritināšanas izkārtojums ar diviem pilna augstuma logiem un paziņojumu, ka darbvietas izkārtojums ir iestatīts uz ritināšanu](images/navigation-scrolling-layout.webp)

`Super + L` nospiešana pārvērš vienu darbvietu peldošā, vēlreiz nospiežot to pārvērš ritināšanas, un trešā nospiešana to atgriež dwindle. `Super + Alt + L` iet caur tiem otrādi.

Augšējā josla atzīmē darbvietu, kurā tu esi, ar tās izkārtojumu: kvadrāts dwindle, trijstūris peldošajam un aplis ritināšanas. Noklikšķinot uz šīs zīmes, izkārtojums arī cikliski mainās, un tāpat to dara displeja taustiņš klēpjdatoros, kuriem tāds ir.

Izvēle ir katrai darbvietai atsevišķa, un tā saglabājas. Tāpēc tu vari turēt 1. darbvietu dwindle pārlūkošanai un 2. darbvietu ritināšanā kodam, un tās tā atgriezīsies pēc restarta.

Logs, kas tāpat peld (tāds, ko tu iznēmi ar `Super + T`, vai lietotne, kas vienmēr atveras peldoša), paliek peldošs, kad darbvieta atgriežas mozaīkā.

### Noklusējuma izkārtojums

Jaunas darbvietas un ikviena, kurai tu neesi devis savu izkārtojumu ar `Super + L`, izmanto noklusējuma izkārtojumu. Izvēlies to zem _Izskats > Darbvietas izkārtojums_: Mozaīka, Peldošs vai Ritināšana. `omarchy hyprland workspace layout default scrolling` to iestata no termināļa.

Noklusējuma maiņa atiestata katru darbvietu bez logiem uz to, savukārt tā, kurā ir logi, saglabā izkārtojumu, kas tai ir. Logs, kas minimizēts dokā, joprojām skaitās logs darbvietā, ko tas atstāja.

### Peldošās darbvietas

Peldoša darbvieta darbojas kā tradicionāla darbvirsma: logi pārklājas, un tu tos pārvieto un maini to izmērus pats. Katrs logs saņem virsrakstjoslu tavas tēmas krāsās, ar pogām minimizēšanai, maksimizēšanai, mozaīkai un aizvēršanai.

![Peldoša darbvieta ar pārklājošiem logiem, katram ar virsrakstjoslu un minimizēšanas, maksimizēšanas, mozaīkas un aizvēršanas pogām](images/navigation-floating-workspace.webp)

- Noklikšķini logu, lai to izceltu priekšā.
- Maini tā izmēru no jebkuras malas vai stūra.
- Veic dubultklikšķi uz virsrakstjoslas, lai maksimizētu logu, saglabājot augšējo joslu redzamu, un vēlreiz, lai atgūtu tā veco izmēru.
- `Super + M` arī minimizē fokusēto logu. Minimizēts logs gaida dokā; noklikšķini tā lietotni, lai to atgrieztu.

Chrome un citi uz Chromium balstīti pārlūki saņem to pašu virsrakstjoslu, jo Omarchy tos iestata izmantot sistēmas virsrakstjoslu. Pārlūks, ko tu esi pārslēdzis atpakaļ uz tā paša rāmi, izlaiž virsrakstjoslu un tā vietā izmanto savu galveni; `Super + Alt + F` to maksimizē, un `Super + M` to minimizē.

### Doks

Katrai darbvietai ir doks, ar tavām piestiprinātajām lietotnēm, visu, kas darbojas, un lietotņu pogu, kas atver režģi ar katru lietotni. `Super + Alt + Space` un _Lietotnes_ Omarchy izvēlnē arī atver šo režģi. Doks paliek ārā, kamēr darbvieta ir tukša, un, tiklīdz darbvietā ir logs, tas slēpjas, līdz rādītājs sasniedz tā malu. Pilnekrāna logs to slēpj pilnībā.

![Doks, parādīts virs diviem mozaīkā izkārtotiem logiem, failu pārvaldnieka un Neovim](images/navigation-dock-windows.webp)

![Lietotņu režģis ar meklēšanas lauku un ikonu katrai instalētajai lietotnei](images/navigation-apps-grid.webp)

| Dari šo | Lai |
| --- | --- |
| Noklikšķini lietotni | Atver to vai izcel tās logu priekšā. Noklikšķini vēlreiz, lai cikliski ietu caur tās logiem |
| Vidējais klikšķis uz lietotnes | Atver jaunu logu |
| Labais klikšķis uz lietotnes | Paturi to dokā, izņem to vai aizver to |
| Velc ikonu gar doku | Pārvieto to. Ievilkt darbojošos lietotni starp citām to tur patur |
| Velc lietotņu pogu uz citu ekrāna malu | Pārvieto doku tur |
| Labais klikšķis uz lietotņu pogas | Iestata _Novietojumu_, _Izkārtojumu_, _Redzamību_ un _Fonu_ |
| Labais klikšķis uz lietotnes režģī vai nospied `Delete` | Atinstalē to |

Dažas lietotnes uz klikšķi atbild citādi. Files atgriež tikai logu no darbvietas, kurā tu esi, un citādi atver jaunu. Terminal un Agent vienmēr startē vēl vienu logu, taču minimizēts logs atgriežas pirmais. Lietotnes, ko tu turi dokā, ir izbalējušas, kamēr tās nedarbojas.

Lietotņu pogas izvēlne, _Izskats_ Omarchy izvēlnē un komandas terminālī visas maina tos pašus iestatījumus:

| Iestatījums | Ko tas dara | Omarchy izvēlnē | No termināļa |
| --- | --- | --- | --- |
| _Novietojums_ | Izvēlas ekrāna malu, uz kuras doks atrodas | _Izskats > Doks > Novietojums_ | `omarchy dock position left` |
| _Izkārtojums_ | Iestata [noklusējuma izkārtojumu](#the-default-layout) | _Izskats > Darbvietas izkārtojums_ | `omarchy hyprland workspace layout default scrolling` |
| _Redzamība_ | Tur doku vienmēr ieslēgtu, liek pirmajai lietotnei to slēpt vai tur to vienmēr slēptu | _Izskats > Doks > Redzamība_ | `omarchy dock visibility always` |
| _Fons_ | Tur ikonas _Glassy_ vai _Clear_ vienmēr | _Izskats > Doks > Fons_ | `omarchy dock background glassy` |

Ja vien tu neiestati fonu, ikonas stāv kailas tukšā darbvietā, un uz stiklotas virsmas, kas izpludina visu, kas ir aiz tām, tiklīdz darbvietā ir logs.

Lai izslēgtu doku, izmanto _Izskats > Doks > Redzamība > Atspējot_ vai `omarchy dock visibility off`.

### Darbvirsmas ikonas

Darbvirsma ir kaila, kāda tā nāk. _Izskats > Darbvirsmas ikonas_ liek ikonas gar tās kreiso vai labo pusi, tavam datoram, mājas mapei, dokumentiem, diskam, tīklam, pārlūkam, terminālim, iestatījumiem un atkritnei. Veic dubultklikšķi uz vienas, lai to atvērtu.

Lai būtu tikai dažas no tām, nosauc tās, ko vēlies, secībā:

```bash
omarchy desktop icons left home documents trash
omarchy desktop icons off
```

### Logu grupēšana

Grupa ir vairāki logi, kas dala vienu mozaīkas vietu, kā cilnes. Tu grupē logus, izmantojot `Super + G`. Tiklīdz tu esi grupā, katrs logs, ko tu startē, kamēr tā ir aktīva, piederēs grupai. Tu vari pārvietoties starp šiem grupētajiem logiem, izmantojot `Super + Ctrl + Arrow Left/Right` vai `Super + Alt + 1/2/3/4`, lai dotos tieši uz grupētajiem logiem secībā.

Tu vari pārvietot logu ārā no grupas ar `Super + Alt + G` vai izjaukt visu grupu, vēlreiz nospiežot `Super + G`. Visbeidzot, tu vari pārvietot logus ārpus grupas tajā ar `Super + Alt + Arrows`.

### Logu izņemšana

Tu vari izņemt logu no tā darbvietas piešķīruma ar `Super + O`. Tas to piestiprinās kā peldošu logu, kas seko tev uz jebkuru darbvietu, uz kuru tu dodies. Lieliski video atskaņotājiem un līdzīgiem.

![Activity monitor, izņemts un peldošs virs diviem mozaīkā izkārtotiem logiem](images/navigation-popped-window.webp)

### Scratchpad darbvieta

Ir īpaša pilna izmēra scratchpad darbvieta, kas pārklāj jebkuru darbvietu, kurā tu pašlaik esi. Tu piekļūsti tam, kas ir uz tās, izmantojot `Super + S`, un tu novieto logus tur, izmantojot `Super + Alt + S`.

Tā labi darbojas vadīklām vai terminālim, ar ko tu vēlies ātri mijiedarboties, neatstājot pašreizējo darbvietu.

### Quake konsole

Visbeidzot, ir pusaugstuma Quake konsole, kas nolaižas pār jebkuru darbvietu, kurā tu pašlaik esi. Pārslēdz to ar `Super + the key above Tab` (grave ASV izkārtojumos), un novieto logu tur, izmantojot `Super + Shift + the key above Tab`.

Pirmo reizi, kad tā atveras, tā startē termināli. Ja tu tā vietā tur vēlētos savu noklusējuma [aģentu](32-ai.md), izvēlies to zem _Iestatīšana > Tastatūra > Qconsole_. Mašīnas, kas instalētas pirms šī iestatījuma pastāvēšanas, paliek uz aģenta, līdz tu to maini.

Kamēr konsolē ir viens logs, tā nolaižas kā centrēts panelis, nevis stiepjas pāri visam ekrānam. Liec tur otru lietotni, un tā atgriežas pilnā platumā, lai abām būtu vieta sēdēt blakus.

Lai pārvietotu logu nost no scratchpad vai konsoles, sūti to tieši uz citu darbvietu ar kaut ko līdzīgu `Super + Shift + 1`.

### Pie tā jāpierod!

Paiet kāds laiks, līdz pierod šādi pārvietoties pa darbvirsmu, bet, tiklīdz tu to izdarīsi, būs grūti atgriezties pie tradicionālas ar peli vadītas darbvirsmas pieredzes!
