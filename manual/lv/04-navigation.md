# Navigācija

Viss Omarchy notiek ar tastatūru — _VISU!_ Kad sistēma startējas pirmoreiz, burtiski nevari izdarīt neko tikai ar peli vien. Taču vari nospiest `Super + Space`, lai atklātu Omarchy izvēlni, un no šejienes vari izdarīt teju visu.

Bet Omarchy izvēlne lielāko daļu laika pat nav paredzēta kā galvenais veids, kā darboties ar sistēmu. Mēs varam tikt vēl ātrāk! Visas svarīgākās lietotnes ir piesaistītas tieši atsevišķiem karstajiem taustiņiem. Termināli palaiž ar `Super + Return`, bet pārlūku — ar `Super + Shift + Return`. Pamēģini vienu pēc otra, un redzēsi Hyprland mozaīkas izkārtojuma maģiju darbībā:

 ![navigation-browser-terminal](images/navigation-browser-terminal.webp)

Pēc tam vari nospiest `Super + J`, lai sakārtotu tos vienu virs otra, nevis blakus:

 ![navigation-stacked](images/navigation-stacked.webp)

Nospied `Super + J` vēlreiz, lai atgrieztu tos blakus novietojumā. Pēc tam pamēģini `Super + Shift + Arrow Right`, kamēr esi pārlūkā, lai apmainītu logus vietām.

Tagad pamēģini `Super + Shift + T`, lai palaistu Activity monitoru. Tas parādīsies kā peldošs logs, ar virsrakstjoslu, aiz kuras to var vilkt, un pogām, lai to minimizētu, maksimizētu, izkārtotu mozaīkā un aizvērtu. Katrs peldošs logs tādu saņem, lai kur tas atrastos. Vari to izkārtot mozaīkā, izmantojot tā mozaīkas pogu vai `Super + T` (un nospiest to vēlreiz, lai atkal padarītu to peldošu, jo mozaīkā izkārtotam logam virsrakstjoslas nav). Tagad nospied `Super + Shift + F`, lai atvērtu failu pārvaldnieku. Tev būs glīts četru logu izkārtojums:

 ![navigation-fourway-tiling](images/navigation-fourway-tiling.webp)

Starp logiem, kurus vēlies padarīt aktīvus, pārvietojies ar `Super + Arrow`. Tas pārslēgs fokusu un pārvietos kursoru uz jaunās lietotnes centru. Ekrāna malā tas turpinās uz monitoru tajā pusē.

Ja nospiedīsi `Super + Shift + 2`, pārvietosi pašlaik fokusēto lietotni uz otro darbvietu. `Super + Shift + 1` to pārvieto atpakaļ. (Un `Super + Shift + Alt + 2` pārvietos pašlaik fokusēto lietotni uz otro darbvietu, nepārslēdzoties uz to).

Ar vairāk nekā vienu monitoru katram monitoram ir savas darbvietas no 1 līdz 10. `Super + 2` aizved uz tā monitora, kurā esi, otro darbvietu, un katra monitora augšējā josla rāda savas darbvietas un to, kuru tas rāda. `Super + Tab` cikliski pārslēdz darbvietas monitorā, kurā esi. `Super + Shift + Ctrl + Arrows` pārvieto logu, kurā esi, uz monitoru tajā virzienā, uz darbvietu, kuru tas rāda, bet `Super + Shift + Alt + Arrows` pārvieto darbvietu, kurā esi, uz monitoru tajā virzienā, kur tā iegūst to pašu numuru, ja tas ir brīvs. Monitors savas darbvietas saglabā, kad to atvieno: tās pievienojas cita ekrāna darbvietām, sanumurētas pēc tām, kas tam jau ir, un atgriežas ar saviem vecajiem numuriem, kad monitors atgriežas.

Ja turi nospiestu `Super` un ar peli noklikšķini uz loga, varēsi pārkārtot, kur tas atrodas. Ja turi `Super` un izmanto peles labo pogu, vari brīvi mainīt loga izmēru.

Logu aizver ar `Super + W` vai `Super + Q` (un visus logus aizver ar `Ctrl + Alt + Delete`).

Vari arī pāriet pilnekrāna režīmā ar `Super + F` vai pat tikai pilnā platumā (saglabājot augšējo joslu) ar `Super + Alt + F`, vai pilnekrāna režīmā loga iekšienē ar `Super + Ctrl + F` (noder YouTube!).

### Dwindle pret ritinošo izkārtojumu

Omarchy noklusējuma izkārtojums saucas dwindle. Tas visu laiku tur visus logus, ko atver vienā darbvietā, redzamus, pat ja tam tie jāsamazina.

 ![navigation-dwindle-layout](images/navigation-dwindle-layout.webp)

Bet vari arī izvēlēties pārvērst darbvietu ritinošajā izkārtojumā, kur logi sarindoti blakus, aiz displeja redzamās malas. Vai vari to padarīt peldošu, kur logi brīvi pārklājas un tos novieto pats.

Nospiežot `Super + L`, viena darbvieta kļūst peldoša, nospiežot to vēlreiz, tā kļūst ritinoša, bet trešā nospiešana to atgriež pie dwindle. `Super + Alt + L` iziet tos otrā virzienā. Logs, kas tāpat peldo — tāds, ko izcēli ar `Super + T`, vai lietotne, kas vienmēr atveras peldoša, — paliek peldošs, kad darbvieta atgriežas mozaīkas izkārtojumā. Augšējā josla atzīmē darbvietu, kurā esi, ar tās izkārtojumu: kvadrāts dwindle, trijstūris peldošajam un aplis ritinošajam. Noklikšķinot uz šīs atzīmes, izkārtojums arī cikliski mainās, un tāpat dara arī displeja taustiņš klēpjdatoros, kuriem tāds ir.

 ![navigation-scrolling-layout](images/navigation-scrolling-layout.webp)

Izvēle ir katrai darbvietai atsevišķa, un tā saglabājas. Tā vari turēt 1. darbvietu dwindle izkārtojumā pārlūkošanai un 2. darbvietu ritinošajā izkārtojumā kodam, un tās tā atgriezīsies arī pēc restartēšanas.

Ja vēlies ritinošo izkārtojumu izmantot kā noklusējumu, vari to iestatīt `~/.config/hypr/looknfeel.lua`:

```lua
hl.config({
  general = {
    layout = "scrolling",
  },
})
```

### Peldošās darbvietas

Peldoša darbvieta darbojas kā tradicionāla darbvirsma: logi pārklājas, un tos pārvieto un to izmēru maini pats. Katrs logs saņem virsrakstjoslu tavas tēmas krāsās, ar pogām, lai minimizētu, maksimizētu, izkārtotu mozaīkā un aizvērtu. `Super + M` minimizē arī fokusēto logu. Minimizēts logs gaida dokā; noklikšķini uz tā lietotnes, lai to atgrieztu. Noklikšķini uz loga, lai izceltu to priekšplānā. Maini tā izmēru no jebkuras malas vai stūra. Veic dubultklikšķi uz virsrakstjoslas, lai maksimizētu logu, vienlaikus saglabājot augšējo joslu redzamu, un vēlreiz, lai atgūtu tā veco izmēru. Chrome un citi uz Chromium balstīti pārlūki, Disks un Document Viewer virsrakstjoslu izlaiž un tā vietā izmanto savu galveni; `Super + Alt + F` tos maksimizē, bet `Super + M` tos minimizē.

Katrai darbvietai ir doks, ar tavām piespraustajām lietotnēm, visu, kas darbojas, un visu lietotņu režģi aiz lietotņu pogas, kuru atver arī `Super + Alt + Space` un _Apps_ Omarchy izvēlnē. Ar labo pogu noklikšķini uz lietotnes režģī vai nospied `Delete`, lai to atinstalētu. Noklikšķini uz lietotnes, lai to atvērtu vai izceltu tās logu priekšplānā; noklikšķini vēlreiz, lai cikliski pārslēgtos starp tās logiem. Files atgriež logu tikai no darbvietas, kurā esi, un citādi atver jaunu, bet Terminal un Agent vienmēr palaiž vēl vienu, lai gan minimizēts logs atgriežas vispirms. Klikšķis ar vidējo pogu atver jaunu logu. Velc ikonu gar doku, lai to pārvietotu; ievelkot darbojošos lietotni starp pārējām, tā tur paliek. Noklikšķini ar labo pogu, lai paturētu lietotni dokā, izņemtu to no tā vai izietu no tās. Doks paliek ārā, kamēr darbvieta ir tukša, un, tiklīdz darbvietā ir logs, tas paslēpjas, līdz rādītājs sasniedz tā malu. Pilnekrāna logs to paslēpj pavisam. Velc lietotņu pogu uz citu ekrāna malu, lai pārvietotu doku tur. Noklikšķini uz tās ar labo pogu, lai atvērtu _Position_, kur izvēlēties malu, _Layout_, kur iestatīt noklusējuma izkārtojumu, kā to dara _Appearance > Workspace Layout_, un _Visibility_, kur paturēt doku vienmēr ieslēgtu, likt pirmajai lietotnei to paslēpt vai paturēt to vienmēr paslēptu. `omarchy dock visibility always` to iestata no termināļa. Ikonas stāv plikas uz tā, kas atrodas aiz tām; _Backdrop_ tajā pašā izvēlnē paliek tām apakšā aizmiglotu plauktu, kā to dara _Appearance > Dock > Dock Backdrop_ un `omarchy dock backdrop on`. Pozīcija atrodas arī sadaļā _Appearance > Dock > Dock Position_, un `omarchy dock position left` to iestata no termināļa. Lietotnes, ko paturi dokā, ir izbalējušas, kamēr tās nedarbojas. Lai doku izslēgtu, izmanto _Appearance > Dock > Dock Visibility > Disable Dock_ vai `omarchy dock visibility off`.

Jaunās darbvietas un jebkura, kurai neesi piešķīris savu izkārtojumu ar `Super + L`, izmanto noklusējuma izkārtojumu. Mainot noklusējumu, katra darbvieta bez logiem tiek atiestatīta uz to, bet tā, kurā ir logi, saglabā izkārtojumu, kas tai ir. Logs, kas minimizēts dokā, joprojām skaitās logs darbvietā, kuru tas pameta. Izvēlies to sadaļā _Appearance > Workspace Layout_: Tiling, Floating vai Scrolling. `omarchy hyprland workspace layout default scrolling` to iestata no termināļa.

### Logu grupēšana

Logus var grupēt, izmantojot `Super + G`. Tiklīdz esi grupā, katrs logs, ko palaid, kamēr tā ir aktīva, piederēs grupai. Starp šiem grupētajiem logiem vari pārvietoties, izmantojot `Super + Ctrl + Arrow Left/Right` vai `Super + Alt + 1/2/3/4`, lai dotos tieši uz grupētajiem logiem pēc kārtas.

Logu no grupēšanas vari izņemt ar `Super + Alt + G` vai izjaukt visu grupu, vēlreiz nospiežot `Super + G`. Visbeidzot, logus ārpus grupas vari pārvietot tajā ar `Super + Alt + Arrows`.

### Logu izcelšana

Logu vari izcelt no tā darbvietas piešķīruma ar `Super + O`. Tas to piespraudīs kā peldošu logu, kas seko tev līdzi, uz kuru darbvietu vien dotos. Lieliski piemērots video atskaņotājiem un tamlīdzīgiem.

 ![navigation-popped-window](images/navigation-popped-window.webp)

### Scratchpad darbvieta

Ir īpaša pilna izmēra scratchpad darbvieta, kas pārklāj jebkuru darbvietu, kurā pašlaik esi. Tam, kas tajā atrodas, piekļūsti ar `Super + S`, bet logus tur novieto ar `Super + Alt + S`.

Tā labi noder vadīklām vai terminālim, ar ko vēlies ātri mijiedarboties, nepametot pašreizējo darbvietu.

### Quake konsole

Visbeidzot, ir pusaugstuma Quake konsole, kas nolaižas pār jebkuru darbvietu, kurā pašlaik esi. Pārslēdz to ar `Super + the key above Tab` (grave uz US izkārtojumiem), bet logu tur novieto ar `Super + Shift + the key above Tab`.

Pirmoreiz, kad tā atveras, tā palaiž tavu noklusējuma aģentu vai lūdz tev tādu izvēlēties, ja vēl neesi to izvēlējies. Kamēr konsolē ir viens logs, tā nolaižas kā centrēts panelis, nevis stiepjas pāri ekrānam. Liec tajā otru lietotni, un tā atgriežas pilnā platumā, lai abām būtu vieta sēdēt blakus.

Lai logu pārvietotu prom vai nu no scratchpad, vai no konsoles, sūti to tieši uz citu darbvietu ar kaut ko līdzīgu `Super + Shift + 1`.

### Pie tā jāpierod!

Pie šāda veida navigācijas darbvirsmā jāpierod kādu laiku, bet, tiklīdz to izdarīsi, būs grūti atgriezties pie tradicionālas, ar peli vadītas darbvirsmas pieredzes!
