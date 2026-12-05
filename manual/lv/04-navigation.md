# Navigācija

Viss Omarchy notiek ar tastatūru — _VISS!_ Kad sistēma startējas pirmo reizi, tu iegūsti tukšu darbvietu ar augšējo joslu un doku, un vari noklikšķināt uz lietotnes dokā vai Omarchy logotipa joslā. Taču ātrākais veids ir nospiest `Super + Space`, lai atvērtu Omarchy Menu, un no šejienes vari paveikt gandrīz visu.

Bet Omarchy izvēlne lielākoties pat nav domāta kā galvenais veids, kā darboties ar sistēmu. Var ātrāk! Visas svarīgākās lietotnes ir piesaistītas pa tiešo atsevišķiem ātrtaustiņiem. Termināli startē ar `Super + Return` un pārlūku ar `Super + Shift + Return`. Pamēģini vienu pēc otra, un redzēsi Hyprland mozaīkas izkārtojuma burvību darbībā:

 ![navigation-browser-terminal](images/navigation-browser-terminal.webp)

Pēc tam vari nospiest `Super + J`, lai sakrautu tos vienu virs otra, nevis blakus:

 ![navigation-stacked](images/navigation-stacked.webp)

Nospied `Super + J` vēlreiz, lai atgrieztu tos blakus novietojumā. Pēc tam pārlūkā pamēģini `Super + Shift + Arrow Right`, lai apmainītu logus vietām.

Tagad pamēģini `Super + Shift + T`, lai startētu Activity monitor. Tas parādīsies kā peldošs logs ar virsrakstjoslu, aiz kuras to vilkt, un pogām, lai to minimizētu, maksimizētu, izkārtotu mozaīkā un aizvērtu. Katrs peldošs logs tādu iegūst, lai kur tas atrastos. Vari to izkārtot mozaīkā ar tā mozaīkas pogu vai `Super + T` (un nospiest to vēlreiz, lai atkal padarītu to peldošu, jo mozaīkā izkārtotam logam virsrakstjoslas nav). Tagad nospied `Super + Shift + F`, lai atvērtu failu pārvaldnieku. Tev būs glīts četru logu izkārtojums:

 ![navigation-fourway-tiling](images/navigation-fourway-tiling.webp)

Starp logiem, kurus vēlies padarīt aktīvus, pārvietojies ar `Super + Arrow`. Tas pārslēgs fokusu un pārvietos kursoru uz jaunās lietotnes centru. Ekrāna malā tas turpinās uz monitoru tajā pusē.

Ja nospiedīsi `Super + Shift + 2`, pārvietosi pašlaik fokusēto lietotni uz otro darbvietu. `Super + Shift + 1` to pārvieto atpakaļ. (Un `Super + Shift + Alt + 2` pārvietos pašlaik fokusēto lietotni uz otro darbvietu, uz to nepārslēdzoties).

Ja ir vairāk nekā viens monitors, katram monitoram ir savas darbvietas no 1 līdz 10. `Super + 2` pāriet uz tā monitora otro darbvietu, kurā atrodies, un katra monitora augšējā josla rāda tā darbvietas un to, kuru tas rāda. `Super + Tab` cikliski pārslēdzas starp darbvietām monitorā, kurā atrodies. `Super + Shift + Ctrl + Arrows` pārvieto logu, kurā atrodies, uz monitoru tajā virzienā, uz darbvietu, kuru tas rāda, un `Super + Shift + Alt + Arrows` pārvieto darbvietu, kurā atrodies, uz monitoru tajā virzienā, kur tā iegūst to pašu numuru, ja tas ir brīvs. Monitors saglabā savas darbvietas, kad to atvieno: tās pievienojas cita ekrāna darbvietām, numurētas aiz tām, kas tam jau ir, un atgriežas ar saviem vecajiem numuriem, kad monitors atgriežas.

Ja turēsi nospiestu `Super` un ar peli noklikšķināsi uz loga, varēsi pārkārtot tā novietojumu. Ja turēsi `Super` un izmantosi peles labo pogu, varēsi brīvi mainīt loga izmēru.

Logu aizver ar `Super + W` vai `Super + Q` (un visus logus aizver ar `Ctrl + Alt + Delete`).

Vari arī pāriet pilnekrāna režīmā ar `Super + F` vai pat tikai pilnā platumā (saglabājot augšējo joslu) ar `Super + Alt + F`, vai pilnekrāna režīmā loga iekšienē ar `Super + Ctrl + F` (labi noder YouTube!).

### Dwindle pret ritināšanas izkārtojumu

Omarchy noklusējuma izkārtojums saucas dwindle. Tas vienmēr tur visus logus, ko atver vienā darbvietā, redzamus, pat ja tam tie jāsamazina.

 ![navigation-dwindle-layout](images/navigation-dwindle-layout.webp)

Bet vari arī izvēlēties pārvērst darbvietu ritināšanas izkārtojumā, kur logi sarindoti blakus, aiz displeja redzamās malas. Vai arī vari to padarīt peldošu, kur logi brīvi pārklājas un tos novieto pats.

Ar `Super + L` vienu darbvietu padara peldošu, nospiežot vēlreiz, tā kļūst ritinoša, un trešā nospiešana to atgriež pie dwindle. `Super + Alt + L` iet cauri tiem otrā virzienā. Logs, kas tāpat peld — tāds, ko izcēli ar `Super + T`, vai lietotne, kas vienmēr atveras peldoša — paliek peldošs, kad darbvieta atgriežas pie mozaīkas izkārtojuma. Augšējā josla darbvietu, kurā atrodies, atzīmē ar tās izkārtojumu: kvadrāts dwindle, trijstūris peldošajam un aplis ritināšanas izkārtojumam. Noklikšķinot uz šīs atzīmes, izkārtojums arī cikliski mainās, un tāpat dara displeja taustiņš klēpjdatoros, kuriem tāds ir.

 ![navigation-scrolling-layout](images/navigation-scrolling-layout.webp)

Izvēle ir katrai darbvietai atsevišķi, un tā saglabājas. Tāpēc vari darbvietu 1 turēt dwindle pārlūkošanai un darbvietu 2 ritināšanā kodam, un pēc restartēšanas tās atgriezīsies tieši tādas.

Ja vēlies izmantot ritināšanas izkārtojumu kā noklusējumu, vari to iestatīt `~/.config/hypr/looknfeel.lua`:

```lua
hl.config({
  general = {
    layout = "scrolling",
  },
})
```

### Peldošās darbvietas

Peldoša darbvieta darbojas kā tradicionāla darbvirsma: logi pārklājas, un tu tos pārvieto un maini to izmēru pats. Katrs logs iegūst virsrakstjoslu tava motīva krāsās ar pogām, lai minimizētu, maksimizētu, izkārtotu mozaīkā un aizvērtu. `Super + M` arī minimizē fokusēto logu. Minimizēts logs gaida dokā; noklikšķini uz tā lietotnes, lai to atgrieztu. Noklikšķini uz loga, lai izvirzītu to priekšplānā. Maini tā izmēru no jebkuras malas vai stūra. Veic dubultklikšķi uz virsrakstjoslas, lai maksimizētu logu, saglabājot augšējo joslu redzamu, un vēlreiz, lai atgūtu tā veco izmēru. Chrome un citas uz Chromium balstītas pārlūkprogrammas iegūst to pašu virsrakstjoslu, jo Omarchy tām iestata izmantot sistēmas virsrakstjoslu. Pārlūks, kuru esi pārslēdzis atpakaļ uz tā paša rāmi, izlaiž virsrakstjoslu un tā vietā izmanto savu galveni; `Super + Alt + F` to maksimizē, un `Super + M` to minimizē.

Katrai darbvietai ir doks ar tavām piespraustajām lietotnēm, visu, kas darbojas, un visu lietotņu režģi aiz lietotņu pogas, kuru atver arī `Super + Alt + Space` un _Apps_ Omarchy izvēlnē. Ar labo pogu noklikšķini uz lietotnes režģī vai nospied `Delete`, lai to atinstalētu. Noklikšķini uz lietotnes, lai to atvērtu vai izvirzītu tās logu priekšplānā; noklikšķini vēlreiz, lai cikliski pārslēgtos starp tās logiem. Files atgriež tikai logu no darbvietas, kurā atrodies, un citādi atver jaunu, un Terminal un Agent vienmēr startē vēl vienu, lai gan minimizēts logs atgriežas pirmais. Vidējais klikšķis atver jaunu logu. Velc ikonu gar doku, lai to pārvietotu; ievelkot darbojošos lietotni starp pārējām, tā tur paliek. Ar labo pogu noklikšķini, lai paturētu lietotni dokā, izņemtu to no tā vai aizvērtu to. Doks paliek ārā, kamēr darbvieta ir tukša, un, tiklīdz darbvietā ir logs, tas paslēpjas, līdz rādītājs sasniedz tās malu. Pilnekrāna logs to paslēpj pavisam. Velc lietotņu pogu uz citu ekrāna malu, lai pārvietotu doku tur. Ar labo pogu noklikšķini uz tās, lai atvērtu _Position_, kur izvēlēties malu, _Layout_, kur iestatīt noklusējuma izkārtojumu, kā to dara _Appearance > Workspace Layout_, un _Visibility_, kur paturēt doku vienmēr ieslēgtu, likt pirmajai lietotnei to paslēpt vai paturēt to vienmēr paslēptu. `omarchy dock visibility always` to iestata no termināļa. Ikonas stāv kailas uz tukšas darbvietas un uz stiklaina plaukta, kas aizmiglo visu aiz tām, tiklīdz darbvietā ir logs; _Background_ tajā pašā izvēlnē tās tā vietā vienmēr patur _Glassy_ vai _Clear_, kā to dara _Appearance > Dock > Dock Background_ un `omarchy dock background glassy`. Pozīcija ir arī zem _Appearance > Dock > Dock Position_, un `omarchy dock position left` to iestata no termināļa. Lietotnes, kuras turi dokā, ir izbalējušas, kamēr tās nedarbojas. Lai izslēgtu doku, izmanto _Appearance > Dock > Dock Visibility > Disable Dock_ vai `omarchy dock visibility off`.

Jaunas darbvietas un jebkura, kurai neesi ar `Super + L` piešķīris savu izkārtojumu, izmanto noklusējuma izkārtojumu. Mainot noklusējumu, visas darbvietas bez logiem tiek atiestatītas uz to, bet darbvieta ar logiem saglabā izkārtojumu, kas tai ir. Logs, kas minimizēts dokā, joprojām skaitās logs darbvietā, kuru tas atstāja. Izvēlies to zem _Appearance > Workspace Layout_: Tiling, Floating vai Scrolling. `omarchy hyprland workspace layout default scrolling` to iestata no termināļa.

### Logu grupēšana

Logus var grupēt ar `Super + G`. Kad esi grupā, katrs logs, ko startē, kamēr tā ir aktīva, piederēs grupai. Starp šiem grupētajiem logiem vari pārvietoties ar `Super + Ctrl + Arrow Left/Right` vai `Super + Alt + 1/2/3/4`, lai pārietu tieši uz grupētajiem logiem secībā.

Logu vari izņemt no grupas ar `Super + Alt + G` vai izjaukt visu grupu, vēlreiz nospiežot `Super + G`. Visbeidzot, logus ārpus grupas vari pārvietot tajā ar `Super + Alt + Arrows`.

### Logu izcelšana

Logu vari izcelt no tā darbvietas piešķīruma ar `Super + O`. Tas to piespraudīs kā peldošu logu, kas seko tev līdzi, uz kuru darbvietu vien tu pārej. Lieliski piemērots video atskaņotājiem un tamlīdzīgām lietām.

 ![navigation-popped-window](images/navigation-popped-window.webp)

### Scratchpad darbvieta

Ir īpaša pilna izmēra scratchpad darbvieta, kas pārklāj darbvietu, kurā pašlaik atrodies. Tam, kas tajā atrodas, piekļūsti ar `Super + S`, un logus tur novieto ar `Super + Alt + S`.

Tā labi noder vadīklām vai terminālim, ar ko vēlies ātri mijiedarboties, neatstājot pašreizējo darbvietu.

### Quake konsole

Visbeidzot, ir pusaugstuma Quake konsole, kas nolaižas pār darbvietu, kurā pašlaik atrodies. Pārslēdz to ar `Super + the key above Tab` (grave US izkārtojumos), un logu tur novieto ar `Super + Shift + the key above Tab`.

Pirmo reizi, kad tā atveras, tā startē tavu noklusējuma agent, vai lūdz tev izvēlēties vienu, ja vēl neesi to izvēlējies. Kamēr konsolē ir tikai viens logs, tā nolaižas kā centrēts panelis, nevis stiepjas pāri visam ekrānam. Ieliec tajā otru lietotni, un tā atgriežas pilnā platumā, lai abām būtu vieta blakus.

Lai pārvietotu logu prom no scratchpad vai konsoles, nosūti to tieši uz citu darbvietu ar ko tādu kā `Super + Shift + 1`.

### Pie tā jāpierod!

Ir vajadzīgs nedaudz laika, lai pierastu šādi pārvietoties pa darbvirsmu, bet, kad būsi pieradis, būs grūti atgriezties pie tradicionālas, ar peli vadītas darbvirsmas pieredzes!
