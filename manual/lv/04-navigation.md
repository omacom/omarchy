# Navigācija

Viss Omarchy notiek ar tastatūru — _VISU!_ Kad sistēma startējas pirmo reizi, ar peli vien tu burtiski nevari izdarīt pilnīgi neko. Bet tu vari nospiest `Super + Space`, lai parādītu Omarchy Menu, un no šejienes tu vari izdarīt gandrīz visu.

Bet Omarchy izvēlne pat nav paredzēta kā galvenais veids, kā lielāko daļu laika vadīt sistēmu. Mēs varam ātrāk! Visas svarīgākās lietotnes ir piesaistītas tieši atsevišķiem karstajiem taustiņiem. Termināli tu startē ar `Super + Return` un pārlūku ar `Super + Shift + Return`. Pamēģini izdarīt vienu pēc otra, un tu redzēsi Hyprland flīzēšanas maģiju darbībā:

 ![navigation-browser-terminal](images/navigation-browser-terminal.webp)

Tu pēc tam vari nospiest `Super + J`, lai sakārtotu tos vienu virs otra, nevis blakus:

 ![navigation-stacked](images/navigation-stacked.webp)

Nospied `Super + J` vēlreiz, lai atgrieztu tos blakus pozīcijās. Pēc tam pamēģini `Super + Shift + Arrow Right`, kamēr esi pārlūkā, lai apmainītu logus vietām.

Tagad pamēģini `Super + Shift + T`, lai startētu Activity monitor. Tas parādīsies kā peldošs logs ar virsrakstjoslu, aiz kuras to vilkt, un pogām, lai to minimizētu, maksimizētu, flīzētu un aizvērtu. Katrs peldošs logs tādu saņem, lai kur tas atrastos. Tu vari to flīzēt, izmantojot tā flīzēšanas pogu vai `Super + T` (un nospiest to vēlreiz, lai padarītu to atkal peldošu, jo flīzētam logam nav virsrakstjoslas). Tagad nospied `Super + Shift + F`, lai atvērtu failu pārvaldnieku. Tev būs glīts četru logu izkārtojums:

 ![navigation-fourway-tiling](images/navigation-fourway-tiling.webp)

Starp logiem, kurus vēlies padarīt aktīvus, tu navigē ar `Super + Arrow`. Tas pārslēgs fokusu un pārvietos kursoru uz jaunās lietotnes centru. Ekrāna malā tas turpinās uz monitoru tajā pusē.

Ja tu nospiedīsi `Super + Shift + 2`, tu pārvietosi pašlaik fokusēto lietotni uz otro darbvietu. `Super + Shift + 1` pārvieto to atpakaļ. (Un `Super + Shift + Alt + 2` pārvietos pašlaik fokusēto lietotni uz otro darbvietu, nepārslēdzoties uz to).

Ja ir vairāk nekā viens monitors, katram monitoram ir savas darbvietas no 1 līdz 10. `Super + 2` dodas uz tā monitora otro darbvietu, kurā tu esi, un katra monitora augšējā josla rāda savas darbvietas un to, kuru tas rāda. `Super + Tab` cikliski pārslēdzas starp darbvietām monitorā, kurā tu esi. `Super + Shift + Ctrl + Arrows` pārvieto logu, kurā tu esi, uz monitoru tajā virzienā, uz darbvietu, kuru tas rāda, un `Super + Shift + Alt + Arrows` pārvieto darbvietu, kurā tu esi, uz monitoru tajā virzienā, kur tā iegūst to pašu numuru, ja tas ir brīvs. Monitors saglabā savas darbvietas, kad tu to atvieno: tās pievienojas cita ekrāna darbvietām, sanumurētas pēc tām, kas tam jau ir, un atgriežas ar saviem vecajiem numuriem, kad monitors atgriežas.

Ja tu turi nospiestu `Super` un ar peli noklikšķini uz loga, tu varēsi pārkārtot, kur tas atrodas. Ja tu turi `Super` un izmanto peles labo pogu, tu vari brīvi mainīt loga izmēru.

Logu tu aizver ar `Super + W` vai `Super + Q` (un visus logus aizver ar `Ctrl + Alt + Delete`).

Tu vari arī pāriet pilnekrāna režīmā ar `Super + F` vai pat tikai pilna platuma režīmā (saglabājot augšējo joslu) ar `Super + Alt + F`, vai pilnekrāna režīmā loga iekšienē ar `Super + Ctrl + F` (labi noder YouTube!).

### Dwindle pret ritināšanas izkārtojumu

Omarchy noklusējuma izkārtojums tiek saukts par dwindle. Tas visu laiku tur visus logus, ko tu atver vienā darbvietā, redzamus, pat ja tam tie jāsamazina.

 ![navigation-dwindle-layout](images/navigation-dwindle-layout.webp)

Bet tu vari arī izvēlēties pārvērst darbvietu ritināšanas izkārtojumā, kur logi ir sarindoti blakus, aiz displeja redzamās malas. Vai arī tu vari padarīt to peldošu, kur logi brīvi pārklājas un tu tos novieto pats.

Nospiežot `Super + L`, viena darbvieta kļūst peldoša, nospiežot to vēlreiz, tā kļūst ritinoša, un trešā nospiešana to atgriež dwindle. `Super + Alt + L` iet caur tiem pretējā virzienā. Logs, kas tik un tā peld — tāds, ko tu izcēli ar `Super + T`, vai lietotne, kas vienmēr atveras peldoša — turpina peldēt, kad darbvieta atgriežas flīzēšanā. Augšējā josla atzīmē darbvietu, kurā tu esi, ar tās izkārtojumu: kvadrāts dwindle, trijstūris peldošajam un aplis ritināšanai. Noklikšķinot uz šīs atzīmes, arī cikliski mainās izkārtojums, un tāpat dara displeja taustiņš klēpjdatoros, kuriem tāds ir.

 ![navigation-scrolling-layout](images/navigation-scrolling-layout.webp)

Izvēle ir katrai darbvietai atsevišķi, un tā saglabājas. Tāpēc tu vari turēt 1. darbvietu dwindle režīmā pārlūkošanai un 2. darbvietu ritināšanas režīmā kodam, un tās tādā veidā atgriezīsies pēc restartēšanas.

Ja tu vēlies izmantot ritināšanas izkārtojumu kā noklusējumu, tu vari to iestatīt `~/.config/hypr/looknfeel.lua`:

```lua
hl.config({
  general = {
    layout = "scrolling",
  },
})
```

### Peldošās darbvietas

Peldoša darbvieta darbojas kā tradicionāla darbvirsma: logi pārklājas, un tu tos pārvieto un maini to izmēru pats. Katrs logs saņem virsrakstjoslu tavas tēmas krāsās ar pogām, lai minimizētu, maksimizētu, flīzētu un aizvērtu. `Super + M` arī minimizē fokusēto logu. Minimizēts logs gaida dokā; noklikšķini uz tā lietotnes, lai to atgrieztu. Noklikšķini uz loga, lai izvirzītu to priekšplānā. Maini tā izmēru no jebkuras malas vai stūra. Veic dubultklikšķi uz virsrakstjoslas, lai maksimizētu logu, vienlaikus saglabājot augšējo joslu redzamu, un vēlreiz, lai atgūtu tā veco izmēru. Chrome un citi uz Chromium balstīti pārlūki, Disks un Document Viewer izlaiž virsrakstjoslu un tā vietā izmanto savu galveni; `Super + Alt + F` tos maksimizē, un `Super + M` tos minimizē.

Katrai darbvietai ir doks ar tavām piespraustajām lietotnēm, visu, kas darbojas, un režģi ar katru lietotni aiz lietotņu pogas, kuru atver arī `Super + Alt + Space` un _Apps_ Omarchy izvēlnē. Ar labo pogu noklikšķini uz lietotnes režģī vai nospied `Delete`, lai to atinstalētu. Noklikšķini uz lietotnes, lai to atvērtu vai izvirzītu tās logu priekšplānā; noklikšķini vēlreiz, lai cikliski pārslēgtos starp tās logiem. Files atgriež tikai logu no darbvietas, kurā tu esi, un citādi atver jaunu, un Terminal un Agent vienmēr startē vēl vienu, lai gan minimizēts logs atgriežas pirmais. Vidējais klikšķis atver jaunu logu. Velc ikonu gar doku, lai to pārvietotu; ievelkot darbojošos lietotni starp pārējām, tā tur paliek. Ar labo pogu noklikšķini, lai paturētu lietotni dokā, izņemtu to ārā vai aizvērtu to. Doks paliek ārā, kamēr darbvieta ir tukša, un, tiklīdz darbvietā ir logs, tas paslēpjas, līdz rādītājs sasniedz tā malu. Pilnekrāna logs to paslēpj pilnībā. Velc lietotņu pogu uz citu ekrāna malu, lai pārvietotu doku tur. Ar labo pogu noklikšķini uz tās, lai atvērtu _Position_, kur izvēlēties malu, _Layout_, kur iestatīt noklusējuma izkārtojumu tā, kā to dara _Appearance > Workspace Layout_, un _Visibility_, kur paturēt doku vienmēr ieslēgtu, likt pirmajai lietotnei to paslēpt vai paturēt to vienmēr paslēptu. `omarchy dock visibility always` iestata to no termināļa. Ikonas stāv tukšas uz tukšas darbvietas un uz stiklaina plaukta, kas aizmiglo visu, kas atrodas aiz tām, tiklīdz darbvietā ir logs; _Background_ tajā pašā izvēlnē tā vietā patur tās _Glassy_ vai _Clear_ vienmēr, tā, kā to dara _Appearance > Dock > Dock Background_ un `omarchy dock background glassy`. Pozīcija ir arī zem _Appearance > Dock > Dock Position_, un `omarchy dock position left` to iestata no termināļa. Lietotnes, ko tu paturi dokā, ir izbalējušas, kamēr tās nedarbojas. Lai izslēgtu doku, izmanto _Appearance > Dock > Dock Visibility > Disable Dock_ vai `omarchy dock visibility off`.

Jaunas darbvietas un jebkura, kurai tu neesi piešķīris savu izkārtojumu ar `Super + L`, izmanto noklusējuma izkārtojumu. Mainot noklusējumu, katra darbvieta bez logiem tiek atiestatīta uz to, savukārt tā, kurā ir logi, saglabā izkārtojumu, kas tai ir. Logs, kas minimizēts dokā, joprojām tiek uzskatīts par logu darbvietā, kuru tas pameta. Izvēlies to zem _Appearance > Workspace Layout_: Tiling, Floating vai Scrolling. `omarchy hyprland workspace layout default scrolling` iestata to no termināļa.

### Logu grupēšana

Logus var grupēt, izmantojot `Super + G`. Tiklīdz tu esi grupā, katrs logs, ko tu startē, kamēr tā ir aktīva, piederēs grupai. Starp šiem grupētajiem logiem tu vari pārvietoties, izmantojot `Super + Ctrl + Arrow Left/Right` vai `Super + Alt + 1/2/3/4`, lai dotos tieši uz grupētajiem logiem secībā.

Tu vari pārvietot logu ārā no grupas ar `Super + Alt + G` vai izjaukt visu grupu, vēlreiz nospiežot `Super + G`. Visbeidzot, tu vari pārvietot logus ārpus grupas tajā iekšā ar `Super + Alt + Arrows`.

### Logu izcelšana

Tu vari izcelt logu no tā darbvietas piešķīruma ar `Super + O`. Tas to piespraudīs kā peldošu logu, kas seko tev, uz jebkuru darbvietu tu dotos. Lieliski noder video atskaņotājiem un tamlīdzīgiem.

 ![navigation-popped-window](images/navigation-popped-window.webp)

### Scratchpad darbvieta

Ir īpaša pilna izmēra scratchpad darbvieta, kas pārklāj jebkuru darbvietu, kurā tu pašlaik esi. Tam, kas tajā atrodas, tu piekļūsti, izmantojot `Super + S`, un logus tur tu novieto, izmantojot `Super + Alt + S`.

Tas labi darbojas vadīklām vai terminālim, ar kuru tu vēlies ātri mijiedarboties, nepametot pašreizējo darbvietu.

### Quake konsole

Visbeidzot, ir pusaugstuma Quake konsole, kas nolaižas pāri jebkurai darbvietai, kurā tu pašlaik esi. Pārslēdz to ar `Super + the key above Tab` (grave uz US izkārtojumiem) un novieto logu tur, izmantojot `Super + Shift + the key above Tab`.

Pirmo reizi, kad tā atveras, tā startē tavu noklusējuma aģentu vai lūdz tev izvēlēties vienu, ja tu vēl neesi izvēlējies. Kamēr konsolē ir viens logs, tā nolaižas kā centrēts panelis, nevis stiepjas pāri ekrānam. Novieto tajā otru lietotni, un tā atgriežas pilnā platumā, lai abām būtu vieta sēdēt blakus.

Lai pārvietotu logu prom no scratchpad vai konsoles, nosūti to tieši uz citu darbvietu ar kaut ko līdzīgu `Super + Shift + 1`.

### Pie tā nedaudz jāpierod!

Ir nepieciešams nedaudz laika, lai pierastu navigēt savu darbvirsmu šādā veidā, bet, tiklīdz tu to izdarīsi, būs grūti atgriezties pie tradicionālas ar peli vadītas darbvirsmas pieredzes!
