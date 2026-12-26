# Logi un darbvietas

Omarchy ir flīzējoša darbvirsma: logi paši sakārtojas tā, lai aizpildītu ekrānu, nevis pārklātos, un starp tiem un starp darbvietām (virtuālajām darbvirsmām) tu pārvietojies no tastatūras. Viss Omarchy notiek ar tastatūru. _VISU!_

Kad sistēma startējas pirmo reizi, tu iegūsti tukšu darbvietu ar augšējo joslu un doku, un vari noklikšķināt uz lietotnes dokā vai uz Omarchy logotipa augšējā joslā. Taču ātrais veids ir nospiest `Super + Space`, lai atvērtu Omarchy izvēlni, un no šejienes tu vari izdarīt gandrīz visu.

![Tukša darbvieta ar augšējo joslu augšā un piesprausto lietotņu doku lejā](images/navigation-dock.webp)

Taču Omarchy izvēlne lielāko daļu laika pat nav paredzēta kā galvenais veids, kā darbināt sistēmu. Tu vari vēl ātrāk! Visas svarīgākās lietotnes ir piesaistītas tieši atsevišķiem karstajiem taustiņiem. Termināli tu startē ar `Super + Return`, bet pārlūku — ar `Super + Shift + Return`. Pamēģini izdarīt vienu pēc otra, un tu redzēsi Hyprland flīzēšanas burvību darbībā:

![Pārlūks un terminālis, kas flīzēti blakus](images/navigation-browser-terminal.webp)

Pēc tam tu vari nospiest `Super + J`, lai sakārtotu tos vienu virs otra, nevis blakus:

![Pārlūks, kas sakārtots virs termināļa](images/navigation-stacked.webp)

Nospied `Super + J` vēlreiz, lai atgrieztu tos blakus novietojumā. Pēc tam pamēģini `Super + Shift + Arrow Right`, atrodoties pārlūkā, lai samainītu logus vietām.

Tagad pamēģini `Super + Shift + T`, lai startētu Activity Monitor. Tas parādīsies kā peldošs logs ar virsrakstjoslu, aiz kuras to vilkt, un pogām, lai to minimizētu, maksimizētu, flīzētu un aizvērtu. Katrs peldošs logs tādu iegūst, lai kur tas atrastos. Tu vari to flīzēt, izmantojot tā flīzēšanas pogu vai `Super + T` (un nospiest to vēlreiz, lai padarītu to atkal peldošu, jo flīzētam logam nav virsrakstjoslas). Tagad nospied `Super + Shift + F`, lai atvērtu failu pārvaldnieku. Tev būs glīts četru logu izkārtojums:

![Četri flīzēti logi: pārlūks, terminālis, Activity Monitor un failu pārvaldnieks](images/navigation-fourway-tiling.webp)

### Pārvietošanās

Šie ir karstie taustiņi, kurus tu izmantosi visu dienu. Pilns saraksts ir [karstajos taustiņos](10-hotkeys.md), un `Super + K` to parāda ekrānā.

| Karstais taustiņš | Funkcija |
| --- | --- |
| `Super + Arrow` | Pārvietot fokusu uz logu tajā virzienā. Kursors pārvietojas uz tā centru, un ekrāna malā fokuss turpinās uz monitoru tajā pusē |
| `Super + Shift + Arrow` | Samainīt logu ar logu tajā virzienā |
| `Super + 2` | Doties uz otro darbvietu |
| `Super + Shift + 2` | Pārvietot fokusēto logu uz otro darbvietu (`Super + Shift + 1` to pārvieto atpakaļ) |
| `Super + Shift + Alt + 2` | Pārvietot fokusēto logu uz otro darbvietu, nepārslēdzoties uz to |
| `Super + W` vai `Super + Q` | Aizvērt logu |
| `Ctrl + Alt + Delete` | Aizvērt visus logus |
| `Super + F` | Pilnekrāna režīms |
| `Super + Alt + F` | Pilns platums, saglabājot augšējo joslu |
| `Super + Ctrl + F` | Pilnekrāna režīms loga iekšienē (noder YouTube!) |

Ja tu turi nospiestu `Super` un ar peli noklikšķini uz loga, tu varēsi pārkārtot, kur tas atrodas. Ja tu turi `Super` un izmanto peles labo pogu, tu vari brīvi mainīt loga izmēru.

### Vairāk nekā viens monitors

Ar vairāk nekā vienu monitoru katram monitoram ir savas darbvietas no 1 līdz 10, un katra monitora augšējā josla rāda savas darbvietas un to, kuru tas rāda.

- `Super + 2` dodas uz tā monitora otro darbvietu, kurā tu atrodies.
- `Super + Tab` cikliski pārslēdzas caur tā monitora darbvietām, kurā tu atrodies.
- `Super + Shift + Ctrl + Arrows` pārvieto logu, kurā tu atrodies, uz monitoru tajā virzienā, uz darbvietu, kuru tas rāda.
- `Super + Shift + Alt + Arrows` pārvieto darbvietu, kurā tu atrodies, uz monitoru tajā virzienā, kur tā iegūst to pašu numuru, ja tas ir brīvs.

Monitors saglabā savas darbvietas, kad tu to atvieno: tās pievienojas cita ekrāna darbvietām, numurētas pēc tām, kas tam jau ir, un atgriežas ar saviem vecajiem numuriem, kad monitors atgriežas.

### Dwindle un ritināšanas izkārtojums

Omarchy noklusējuma izkārtojumu sauc par dwindle. Tas visu laiku tur visus logus, kurus tu atver vienā darbvietā, redzamus, pat ja tam tie jāsamazina.

![Dwindle izkārtojums ar trim logiem, kas koplieto vienu darbvietu](images/navigation-dwindle-layout.webp)

Taču tu vari arī izvēlēties pārvērst darbvietu ritināšanas izkārtojumā, kur logi ir sarindoti blakus, aiz displeja redzamās malas. Vai arī tu vari padarīt to peldošu, kur logi brīvi pārklājas un tu tos novieto pats.

![Ritināšanas izkārtojums ar diviem pilna augstuma logiem un paziņojumu, ka darbvietas izkārtojums ir iestatīts uz ritināšanu](images/navigation-scrolling-layout.webp)

Nospiežot `Super + L`, viena darbvieta kļūst peldoša, nospiežot to vēlreiz, tā kļūst ritināšanas, un trešā nospiešana to atgriež uz dwindle. `Super + Alt + L` iet caur tiem otrādi.

Augšējā josla atzīmē darbvietu, kurā tu atrodies, ar tās izkārtojumu: kvadrāts dwindle, trīsstūris peldošajam un aplis ritināšanai. Noklikšķinot uz šīs atzīmes, izkārtojums arī cikliski mainās, un tāpat dara arī displeja taustiņš klēpjdatoros, kuriem tāds ir.

Izvēle ir katrai darbvietai atsevišķi, un tā saglabājas. Tāpēc tu vari turēt 1. darbvietu uz dwindle pārlūkošanai un 2. darbvietu uz ritināšanas kodam, un tās atgriezīsies tādas pašas pēc restartēšanas.

Logs, kas tāpat peld (logs, kuru tu izcēli ar `Super + T`, vai lietotne, kas vienmēr atveras peldoša), turpina peldēt, kad darbvieta atgriežas flīzēšanā.

### Noklusējuma izkārtojums

Jaunās darbvietas un jebkura, kurai tu neesi piešķīris savu izkārtojumu ar `Super + L`, izmanto noklusējuma izkārtojumu. Izvēlies to sadaļā _Izskats > Darbvietas izkārtojums_: Flīzēšana, Peldošs vai Ritināšana. `omarchy hyprland workspace layout default scrolling` to iestata no termināļa.

Mainot noklusējumu, katra darbvieta bez logiem tiek atiestatīta uz to, savukārt darbvieta ar logiem saglabā izkārtojumu, kas tai ir. Logs, kas minimizēts dokā, joprojām skaitās logs darbvietā, kuru tas pameta.

### Peldošās darbvietas

Peldoša darbvieta darbojas kā tradicionāla darbvirsma: logi pārklājas, un tu tos pārvieto un maini to izmēru pats. Katrs logs iegūst virsrakstjoslu tavas tēmas krāsās ar pogām, lai minimizētu, maksimizētu, flīzētu un aizvērtu.

![Peldoša darbvieta ar pārklājošiem logiem, katram ar virsrakstjoslu un minimizēšanas, maksimizēšanas, flīzēšanas un aizvēršanas pogām](images/navigation-floating-workspace.webp)

- Noklikšķini uz loga, lai to izvirzītu priekšplānā.
- Maini tā izmēru no jebkuras malas vai stūra.
- Veic dubultklikšķi uz virsrakstjoslas, lai maksimizētu logu, saglabājot augšējo joslu redzamu, un vēlreiz, lai iegūtu atpakaļ tā veco izmēru.
- `Super + M` arī minimizē fokusēto logu. Minimizēts logs gaida dokā; noklikšķini uz tā lietotnes, lai to atgrieztu.

Chrome un citas uz Chromium balstītas pārlūkprogrammas iegūst to pašu virsrakstjoslu, jo Omarchy tām iestata izmantot sistēmas virsraksta joslu. Pārlūks, kuru tu esi pārslēdzis atpakaļ uz tā pašu rāmi, izlaiž virsrakstjoslu un tā vietā izmanto savu galveni; `Super + Alt + F` to maksimizē, un `Super + M` to minimizē.

### Doks

Katrai darbvietai ir doks ar tavām piespraustajām lietotnēm, visu, kas darbojas, un lietotņu pogu, kas atver režģi ar katru lietotni. `Super + Alt + Space` un _Lietotnes_ Omarchy izvēlnē arī atver šo režģi. Doks paliek redzams, kamēr darbvieta ir tukša, un, tiklīdz darbvietā ir logs, tas paslēpjas, līdz rādītājs sasniedz tā malu. Pilnekrāna logs to slēpj pavisam.

![Doks, kas parādīts virs diviem flīzētiem logiem, failu pārvaldnieka un Neovim](images/navigation-dock-windows.webp)

![Lietotņu režģis ar meklēšanas lauku un ikonu katrai instalētajai lietotnei](images/navigation-apps-grid.webp)

| Dari šo | Lai |
| --- | --- |
| Noklikšķini uz lietotnes | Atvērtu to vai izvirzītu tās logu priekšplānā. Noklikšķini vēlreiz, lai cikliski pārslēgtos caur tās logiem |
| Veic vidējo klikšķi uz lietotnes | Atvērtu jaunu logu |
| Veic labo klikšķi uz lietotnes | Paturētu to dokā, izņemtu to ārā vai aizvērtu to |
| Velc ikonu gar doku | Pārvietotu to. Ivelkot darbojošos lietotni starp pārējām, tā tur paliek |
| Velc lietotņu pogu uz citu ekrāna malu | Pārvietotu doku tur |
| Veic labo klikšķi uz lietotņu pogas | Iestatītu _Novietojumu_, _Izkārtojumu_, _Redzamību_ un _Fonu_ |
| Veic labo klikšķi uz lietotnes režģī vai nospied `Delete` | Atinstalētu to |

Dažas lietotnes uz klikšķi atbild citādi. Files atgriež tikai logu no darbvietas, kurā tu atrodies, un citādi atver jaunu. Terminal un Agent vienmēr startē vēl vienu logu, lai gan minimizēts logs atgriežas vispirms. Lietotnes, kuras tu turi dokā, ir izbalējušas, kamēr tās nedarbojas.

Lietotņu pogas izvēlne, _Izskats_ Omarchy izvēlnē un komandas terminālī visas maina tos pašus iestatījumus:

| Iestatījums | Ko tas dara | Omarchy izvēlnē | No termināļa |
| --- | --- | --- | --- |
| _Novietojums_ | Izvēlas ekrāna malu, uz kuras doks atrodas | _Izskats > Doks > Novietojums_ | `omarchy dock position left` |
| _Izkārtojums_ | Iestata [noklusējuma izkārtojumu](#the-default-layout) | _Izskats > Darbvietas izkārtojums_ | `omarchy hyprland workspace layout default scrolling` |
| _Redzamība_ | Tur doku vienmēr ieslēgtu, liek pirmajai lietotnei to slēpt vai tur to vienmēr slēptu | _Izskats > Doks > Redzamība_ | `omarchy dock visibility always` |
| _Fons_ | Tur ikonas vienmēr _Stiklainas_ vai _Caurspīdīgas_ | _Izskats > Doks > Fons_ | `omarchy dock background glassy` |

Ja vien tu neiestati fonu, ikonas tukšā darbvietā stāv kailas un uz stiklaina plaukta, kas aizmiglo visu, kas atrodas aiz tām, tiklīdz darbvietā ir logs.

Lai izslēgtu doku, izmanto _Izskats > Doks > Redzamība > Atspējot_ vai `omarchy dock visibility off`.

### Logu grupēšana

Grupa ir vairāki logi, kas koplieto vienu flīzi, kā cilnes. Tu grupē logus, izmantojot `Super + G`. Tiklīdz tu esi grupā, katrs logs, kuru tu startē, kamēr tā ir aktīva, piederēs grupai. Tu vari pārvietoties starp šiem grupētajiem logiem, izmantojot `Super + Ctrl + Arrow Left/Right` vai `Super + Alt + 1/2/3/4`, lai dotos tieši uz grupētajiem logiem pēc kārtas.

Tu vari pārvietot logu ārā no grupas ar `Super + Alt + G` vai izjaukt visu grupu, nospiežot `Super + G` vēlreiz. Visbeidzot, tu vari pārvietot logus ārpus grupas tajā iekšā ar `Super + Alt + Arrows`.

### Logu izcelšana

Tu vari izcelt logu ārā no tā darbvietas piešķīruma ar `Super + O`. Tas to piespraudīs kā peldošu logu, kas seko tev līdzi, uz jebkuru darbvietu, uz kuru tu dodies. Lieliski piemērots video atskaņotājiem un tamlīdzīgiem.

![Activity Monitor, kas izcelts un peld virs diviem flīzētiem logiem](images/navigation-popped-window.webp)

### Scratchpad darbvieta

Ir īpaša pilna izmēra scratchpad darbvieta, kas pārklājas pāri jebkurai darbvietai, kurā tu pašlaik atrodies. Tu piekļūsti tam, kas tajā atrodas, izmantojot `Super + S`, un tu novieto logus tur, izmantojot `Super + Alt + S`.

Tā labi noder vadīklām vai terminālim, ar kuru tu vēlies ātri mijiedarboties, nepametot pašreizējo darbvietu.

### Quake konsole

Visbeidzot, ir pusaugstuma Quake konsole, kas nolaižas pāri jebkurai darbvietai, kurā tu pašlaik atrodies. Pārslēdz to ar `Super + the key above Tab` (grave ASV izkārtojumos), un novieto logu tur, izmantojot `Super + Shift + the key above Tab`.

Pirmo reizi, kad tā atveras, tā startē tavu noklusējuma [agent](32-ai.md) vai lūdz tev izvēlēties vienu, ja tu vēl neesi to izvēlējies. Kamēr konsolē ir viens logs, tā nolaižas kā centrēts panelis, nevis stiepjas pāri ekrānam. Novieto tajā otru lietotni, un tā atgriežas pilnā platumā, lai abām būtu vieta sēdēt blakus.

Lai pārvietotu logu nost no scratchpad vai konsoles, nosūti to tieši uz citu darbvietu ar kaut ko līdzīgu `Super + Shift + 1`.

### Pie tā jāpierod!

Nepieciešams nedaudz laika, lai pierastu pārvietoties savā darbvirsmā šādi, bet, tiklīdz tu to izdarīsi, būs grūti atgriezties pie tradicionālas ar peli vadītas darbvirsmas pieredzes!
