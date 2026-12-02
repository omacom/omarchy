# Navigācija

Viss Omarchy notiek ar tastatūru — _VISU!_ Kad sistēma startējas pirmo reizi, ar peli vien tu burtiski nevari izdarīt neko. Bet tu vari nospiest `Super + Space`, lai atvērtu Omarchy Menu, un no šejienes tu vari izdarīt praktiski visu.

Bet Omarchy izvēlne lielāko daļu laika pat nav paredzēta kā galvenais sistēmas lietošanas veids. Mēs varam ātrāk! Visas svarīgākās lietotnes ir piesaistītas tieši atsevišķiem karstajiem taustiņiem. Termināli palaiž ar `Super + Return`, bet pārlūku — ar `Super + Shift + Return`. Pamēģini vienu pēc otra, un tu redzēsi Hyprland mozaīkas izkārtojuma burvību darbībā:

 ![navigation-browser-terminal](images/navigation-browser-terminal.webp)

Tu vari pēc tam nospiest `Super + J`, lai sakārtotu tos vienu virs otra, nevis blakus:

 ![navigation-stacked](images/navigation-stacked.webp)

Nospied `Super + J` vēlreiz, lai atgrieztu tos blakus novietojumā. Pēc tam pamēģini `Super + Shift + Arrow Right`, kamēr esi pārlūkā, lai apmainītu logus vietām.

Tagad pamēģini `Super + Shift + T`, lai palaistu Activity monitoru. Tas parādīsies kā peldošs logs ar virsrakstjoslu, aiz kuras to var vilkt, un pogām, lai to minimizētu, maksimizētu, liktu mozaīkā un aizvērtu. Katrs peldošais logs tādu saņem, lai kur tas atrastos. Tu vari to likt mozaīkā ar tā mozaīkas pogu vai `Super + T` (un nospiest to vēlreiz, lai atkal padarītu to peldošu, jo mozaīkā liktam logam virsrakstjoslas nav). Tagad nospied `Super + Shift + F`, lai atvērtu failu pārvaldnieku. Tev būs glīts četru logu izkārtojums:

 ![navigation-fourway-tiling](images/navigation-fourway-tiling.webp)

Starp logiem, kuru vēlies aktivizēt, tu pārvietojies ar `Super + Arrow`. Tas pārslēgs fokusu un pārvietos kursoru uz jaunās lietotnes centru. Ekrāna malā tas turpinās uz monitoru tajā pusē.

Ja nospiedīsi `Super + Shift + 2`, tu pārvietosi pašlaik fokusēto lietotni uz otro darbvietu. `Super + Shift + 1` to pārvieto atpakaļ. (Un `Super + Shift + Alt + 2` pārvietos pašlaik fokusēto lietotni uz otro darbvietu, nepārslēdzoties uz to).

Ja ir vairāk nekā viens monitors, katram monitoram ir savas darbvietas no 1 līdz 10. `Super + 2` aizved uz tā monitora otro darbvietu, kurā tu esi, un katra monitora augšējā josla rāda savas darbvietas un to, kuru tas pašlaik rāda. `Super + Tab` cikliski pārslēdzas starp darbvietām monitorā, kurā tu esi. `Super + Shift + Ctrl + Arrows` pārvieto logu, kurā tu esi, uz monitoru tajā virzienā, uz darbvietu, kuru tas rāda, un `Super + Shift + Alt + Arrows` pārvieto darbvietu, kurā tu esi, uz monitoru tajā virzienā, kur tā iegūst to pašu numuru, ja tas ir brīvs. Monitors saglabā savas darbvietas, kad tu to atvieno: tās pievienojas cita ekrāna darbvietām, sanumurētas aiz tām, kas tam jau ir, un atgriežas ar saviem vecajiem numuriem, kad monitors atgriežas.

Ja tu turi nospiestu `Super` un ar peli noklikšķini uz loga, tu varēsi pārkārtot, kur tas atrodas. Ja tu turi `Super` un izmanto peles labo pogu, tu vari brīvi mainīt loga izmēru.

Logu aizver ar `Super + W` vai `Super + Q` (un visus logus aizver ar `Ctrl + Alt + Delete`).

Tu vari arī pāriet pilnekrāna režīmā ar `Super + F` vai pat tikai pilnā platumā (saglabājot augšējo joslu) ar `Super + Alt + F`, vai pilnekrāna režīmā loga iekšienē ar `Super + Ctrl + F` (noder YouTube!).

### Dwindle pret ritināšanas izkārtojumu

Omarchy noklusējuma izkārtojumu sauc par dwindle. Tas visu laiku tur visus logus, ko tu atver vienā darbvietā, redzamus, pat ja tam tie ir jāsamazina.

 ![navigation-dwindle-layout](images/navigation-dwindle-layout.webp)

Bet tu vari arī izvēlēties pārvērst darbvietu ritināšanas izkārtojumā, kur logi ir sarindoti blakus aiz displeja redzamās malas. Vai arī tu vari to padarīt peldošu, kur logi brīvi pārklājas un tu tos novieto pats.

Nospiežot `Super + L`, viena darbvieta kļūst peldoša, nospiežot to vēlreiz, tā kļūst ritinoša, un trešā nospiešana to atgriež pie dwindle. `Super + Alt + L` iziet tiem cauri otrā virzienā. Logs, kas tāpat peld — tāds, ko tu izvilki ar `Super + T`, vai lietotne, kas vienmēr atveras peldoša, — paliek peldošs, kad darbvieta atgriežas mozaīkā. Augšējā josla atzīmē darbvietu, kurā tu esi, ar tās izkārtojumu: kvadrāts dwindle, trīsstūris peldošam un aplis ritināšanai. Noklikšķinot uz šīs zīmes, izkārtojums arī cikliski mainās, un tāpat dara arī displeja taustiņš klēpjdatoros, kuriem tāds ir.

 ![navigation-scrolling-layout](images/navigation-scrolling-layout.webp)

Izvēle ir katrai darbvietai atsevišķi, un tā saglabājas. Tāpēc tu vari 1. darbvietu turēt ar dwindle pārlūkošanai un 2. darbvietu ar ritināšanu kodam, un tās tādā pašā veidā atgriezīsies pēc restartēšanas.

Ja tu vēlies izmantot ritināšanas izkārtojumu kā noklusējumu, tu vari to iestatīt `~/.config/hypr/looknfeel.lua`:

```lua
hl.config({
  general = {
    layout = "scrolling",
  },
})
```

### Peldošās darbvietas

Peldoša darbvieta darbojas kā tradicionāla darbvirsma: logi pārklājas, un tu tos pārvieto un maini to izmēru pats. Katrs logs saņem virsrakstjoslu tavas tēmas krāsās ar pogām, lai minimizētu, maksimizētu, liktu mozaīkā un aizvērtu. `Super + M` minimizē arī fokusēto logu. Minimizēts logs gaida dokā; noklikšķini uz tā lietotnes, lai to atgrieztu. Noklikšķini uz loga, lai izvirzītu to priekšplānā. Maini tā izmēru no jebkuras malas vai stūra. Veic dubultklikšķi uz virsrakstjoslas, lai maksimizētu logu, vienlaikus paturot augšējo joslu redzamu, un vēlreiz, lai atgūtu tā veco izmēru. Chrome un citi uz Chromium balstīti pārlūki, Disks un Document Viewer izlaiž virsrakstjoslu un tā vietā izmanto savu galveni; `Super + Alt + F` tos maksimizē, un `Super + M` tos minimizē.

Katrai darbvietai ir doks ar tavām piespraustajām lietotnēm, visu, kas darbojas, un visu lietotņu režģi aiz lietotņu pogas, kuru atver arī `Super + Alt + Space` un _Apps_ Omarchy izvēlnē. Ar labo pogu noklikšķini uz lietotnes režģī vai nospied `Delete`, lai to atinstalētu. Noklikšķini uz lietotnes, lai to atvērtu vai izvirzītu tās logu priekšplānā; noklikšķini vēlreiz, lai cikliski pārslēgtos starp tās logiem. Files atgriež tikai logu no darbvietas, kurā tu esi, un citādi atver jaunu, un Terminal un Agent vienmēr palaiž vēl vienu, lai gan minimizēts logs atgriežas pirmais. Klikšķis ar vidējo pogu atver jaunu logu. Velc ikonu gar doku, lai to pārvietotu; ievelkot darbojošos lietotni starp citām, tā tur paliek. Ar labo pogu noklikšķini, lai paturētu lietotni dokā, izņemtu to no tā vai aizvērtu to. Doks paliek ārā, kamēr darbvieta ir tukša, un, tiklīdz darbvietā ir logs, tas slēpjas, līdz rādītājs sasniedz tā malu. Pilnekrāna logs to noslēpj pavisam. Velc lietotņu pogu pret citu ekrāna malu, lai pārvietotu doku turp. Ar labo pogu noklikšķini uz tās, lai izvēlētos _Position_, lai izvēlētos malu, _Layout_, lai iestatītu noklusējuma izkārtojumu tā, kā to dara _Appearance > Workspace Layout_, un _Visibility_, lai doku turētu vienmēr ieslēgtu, lai pirmā lietotne to slēptu vai lai tas vienmēr būtu paslēpts. `omarchy dock visibility always` to iestata no termināļa. Ikonas stāv uz stiklaina plaukta, kas aizmiglo visu, kas aiz tām atrodas; _Background > Clear_ tajā pašā izvēlnē tās tā vietā atstāj kailas, tāpat kā to dara _Appearance > Dock > Dock Background > Clear Dock_ un `omarchy dock background none`. Novietojums ir arī zem _Appearance > Dock > Dock Position_, un `omarchy dock position left` to iestata no termināļa. Lietotnes, ko tu turi dokā, ir izbalējušas, kamēr tās nedarbojas. Lai izslēgtu doku, izmanto _Appearance > Dock > Dock Visibility > Disable Dock_ vai `omarchy dock visibility off`.

Jaunas darbvietas un jebkura, kurai tu neesi piešķīris savu izkārtojumu ar `Super + L`, izmanto noklusējuma izkārtojumu. Mainot noklusējumu, katra darbvieta bez logiem tiek atiestatīta uz to, bet tāda, kurā ir logi, saglabā esošo izkārtojumu. Logs, kas minimizēts dokā, joprojām skaitās logs darbvietā, kuru tas pameta. Izvēlies to zem _Appearance > Workspace Layout_: Tiling, Floating vai Scrolling. `omarchy hyprland workspace layout default scrolling` to iestata no termināļa.

### Logu grupēšana

Logus var grupēt, izmantojot `Super + G`. Kad tu esi grupā, katrs logs, ko tu palaid, kamēr tā ir aktīva, piederēs grupai. Starp šiem grupētajiem logiem tu vari pārvietoties, izmantojot `Super + Ctrl + Arrow Left/Right` vai `Super + Alt + 1/2/3/4`, lai dotos tieši uz grupētajiem logiem pēc kārtas.

Tu vari pārvietot logu ārā no grupas ar `Super + Alt + G` vai izjaukt visu grupu, vēlreiz nospiežot `Super + G`. Visbeidzot, tu vari pārvietot logus no ārpuses grupā ar `Super + Alt + Arrows`.

### Logu izvilkšana

Tu vari izvilkt logu no tā darbvietas piešķīruma ar `Super + O`. Tas to piespraudīs kā peldošu logu, kas seko tev līdzi uz jebkuru darbvietu, uz kuru tu dodies. Lieliski piemērots video atskaņotājiem un tamlīdzīgām lietām.

 ![navigation-popped-window](images/navigation-popped-window.webp)

### Scratchpad darbvieta

Ir īpaša pilna izmēra scratchpad darbvieta, kas pārklāj jebkuru darbvietu, kurā tu pašlaik esi. Tam, kas tajā atrodas, tu piekļūsti, izmantojot `Super + S`, un logus tu tur novieto, izmantojot `Super + Alt + S`.

Tas labi darbojas vadīklām vai terminālim, ar ko tu vēlies ātri mijiedarboties, nepametot pašreizējo darbvietu.

### Quake konsole

Visbeidzot, ir pus-augstuma Quake konsole, kas nolaižas pāri jebkurai darbvietai, kurā tu pašlaik esi. Pārslēdz to ar `Super + the key above Tab` (grave uz US izkārtojumiem), un novieto tur logu, izmantojot `Super + Shift + the key above Tab`.

Pirmo reizi, kad tā atveras, tā palaiž tavu noklusējuma agentu vai lūdz tev izvēlēties vienu, ja tu vēl neesi to izvēlējies. Kamēr konsolē ir viens logs, tā nolaižas kā centrēts panelis, nevis stiepjas pāri visam ekrānam. Novieto tajā otru lietotni, un tā atgriežas pilnā platumā, lai abām būtu vieta blakus.

Lai pārvietotu logu prom no scratchpad vai konsoles, nosūti to tieši uz citu darbvietu ar kaut ko līdzīgu `Super + Shift + 1`.

### Pie tā vajag nedaudz pierast!

Paies nedaudz laika, līdz pieradīsi šādi pārvietoties pa savu darbvirsmu, bet, kad būsi pieradis, būs grūti atgriezties pie tradicionālas, ar peli vadītas darbvirsmas pieredzes!
