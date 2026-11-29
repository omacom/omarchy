# Navigācija

Viss Omarchy notiek ar tastatūru — _VISU!_ Kad sistēma pirmo reizi startējas, jūs burtiski neko nevarat izdarīt tikai ar peli. Bet varat nospiest `Super + Space`, lai atvērtu Omarchy Menu, un no šejienes varat izdarīt gandrīz visu.

Bet Omarchy menu nav pat paredzēta kā galvenais sistēmas lietošanas veids lielāko daļu laika. Mēs varam ātrāk! Visas svarīgākās lietotnes ir piesaistītas tieši atsevišķiem karstajiem taustiņiem. Termināli palaižat ar `Super + Return`, bet pārlūku ar `Super + Shift + Return`. Pamēģiniet vienu pēc otra, un redzēsiet Hyprland mozaīkas izkārtojuma burvību darbībā:

 ![navigation-browser-terminal](images/navigation-browser-terminal.webp)

Pēc tam varat nospiest `Super + J`, lai sakrautu tos vienu virs otra, nevis blakus:

 ![navigation-stacked](images/navigation-stacked.webp)

Nospiediet `Super + J` vēlreiz, lai atgrieztu tos blakus pozīcijās. Pēc tam pamēģiniet `Super + Shift + Arrow Right`, atrodoties pārlūkā, lai apmainītu logus vietām.

Tagad pamēģiniet `Super + Shift + T`, lai palaistu Activity monitor. Tas parādīsies kā peldošs logs ar virsrakstjoslu, aiz kuras to var vilkt, un pogām, lai to minimizētu, maksimizētu, liktu mozaīkā un aizvērtu. Katrs peldošs logs tādu saņem, lai kur tas atrastos. Varat to likt mozaīkā ar tā mozaīkas pogu vai `Super + T` (un nospiest to vēlreiz, lai atkal padarītu to peldošu, jo mozaīkā liktam logam nav virsrakstjoslas). Tagad nospiediet `Super + Shift + F`, lai atvērtu failu pārvaldnieku. Jums būs glīts četru logu izkārtojums:

 ![navigation-fourway-tiling](images/navigation-fourway-tiling.webp)

Starp logiem, kuru vēlaties padarīt aktīvu, pārvietojaties ar `Super + Arrow`. Tas pārslēgs fokusu un pārvietos kursoru uz jaunās lietotnes centru. Ekrāna malā tas turpinās uz monitoru tajā pusē.

Ja nospiedīsiet `Super + Shift + 2`, pašlaik fokusēto lietotni pārvietosiet uz otro darbvietu. `Super + Shift + 1` to pārvieto atpakaļ. (Un `Super + Shift + Alt + 2` pārvietos pašlaik fokusēto lietotni uz otro darbvietu, nepārslēdzoties uz to).

Ar vairāk nekā vienu monitoru katram monitoram ir savas darbvietas no 1 līdz 10. `Super + 2` pāriet uz tā monitora otro darbvietu, kurā atrodaties, un katra monitora augšējā josla rāda savas darbvietas un to, kuru tas rāda. `Super + Tab` cikliski pārslēdzas starp darbvietām monitorā, kurā atrodaties. `Super + Shift + Ctrl + Arrows` pārvieto logu, kurā atrodaties, uz monitoru tajā virzienā, uz darbvietu, kuru tas rāda, un `Super + Shift + Alt + Arrows` pārvieto darbvietu, kurā atrodaties, uz monitoru tajā virzienā, kur tā iegūst to pašu numuru, ja tas ir brīvs. Monitors saglabā savas darbvietas, kad to atvienojat: tās pievienojas cita ekrāna darbvietām, sanumurētas pēc tām, kas tam jau ir, un atgriežas ar saviem vecajiem numuriem, kad monitors atgriežas.

Ja turēsiet nospiestu `Super` un ar peli noklikšķināsiet uz loga, varēsiet pārkārtot, kur tas atrodas. Ja turēsiet `Super` un izmantosiet peles labo pogu, varēsiet brīvi mainīt loga izmēru.

Logu aizverat ar `Super + W` vai `Super + Q` (un visus logus aizverat ar `Ctrl + Alt + Delete`).

Varat arī pāriet pilnekrāna režīmā ar `Super + F` vai pat tikai pilnā platumā (saglabājot augšējo joslu) ar `Super + Alt + F`, vai pilnekrāna režīmā loga iekšienē ar `Super + Ctrl + F` (labi der YouTube!).

### Dwindle pret ritināšanas izkārtojumu

Omarchy noklusējuma izkārtojumu sauc par dwindle. Tas visu laiku tur visus logus, ko atverat vienā darbvietā, redzamus, pat ja tam tie jāsamazina.

 ![navigation-dwindle-layout](images/navigation-dwindle-layout.webp)

Bet varat arī izvēlēties pārvērst darbvietu ritināšanas izkārtojumā, kur logi ir sarindoti blakus ārpus displeja redzamās malas. Vai arī varat to padarīt peldošu, kur logi brīvi pārklājas un jūs tos izvietojat paši.

Nospiežot `Super + L`, viena darbvieta kļūst peldoša, nospiežot vēlreiz, tā kļūst ritinoša, un trešā nospiešana to atgriež dwindle. `Super + Alt + L` iziet tos otrā virzienā. Logs, kas tik un tā ir peldošs — tāds, ko izcēlāt ar `Super + T`, vai lietotne, kas vienmēr atveras peldoša — paliek peldošs, kad darbvieta atgriežas mozaīkas izkārtojumā. Augšējā josla atzīmē darbvietu, kurā atrodaties, ar tās izkārtojumu: kvadrāts dwindle, trīsstūris peldošajam un aplis ritināšanai. Noklikšķinot uz šīs atzīmes, izkārtojums arī cikliski mainās, tāpat kā ar displeja taustiņu klēpjdatoros, kuriem tāds ir.

 ![navigation-scrolling-layout](images/navigation-scrolling-layout.webp)

Izvēle ir katrai darbvietai atsevišķa, un tā saglabājas. Tātad varat turēt 1. darbvietu dwindle pārlūkošanai un 2. darbvietu ritināšanā kodam, un tās atgriezīsies tādas pašas pēc restartēšanas.

Ja vēlaties ritināšanas izkārtojumu izmantot kā noklusējumu, varat to iestatīt failā `~/.config/hypr/looknfeel.lua`:

```lua
hl.config({
  general = {
    layout = "scrolling",
  },
})
```

### Peldošās darbvietas

Peldoša darbvieta darbojas kā tradicionāla darbvirsma: logi pārklājas, un jūs tos pārvietojat un maināt to izmēru paši. Katrs logs saņem virsrakstjoslu jūsu motīva krāsās ar pogām, lai to minimizētu, maksimizētu, liktu mozaīkā un aizvērtu. `Super + M` minimizē arī fokusēto logu. Minimizēts logs gaida dokā; noklikšķiniet uz tā lietotnes, lai to atgrieztu. Noklikšķiniet uz loga, lai izvirzītu to priekšplānā. Mainiet tā izmēru no jebkuras malas vai stūra. Veiciet dubultklikšķi uz virsrakstjoslas, lai maksimizētu logu, vienlaikus saglabājot augšējo joslu redzamu, un vēlreiz, lai atgūtu tā veco izmēru. Chrome un citas uz Chromium balstītas pārlūkprogrammas, Disks un Document Viewer izlaiž virsrakstjoslu un tā vietā izmanto savu galveni; `Super + Alt + F` tās maksimizē, un `Super + M` tās minimizē.

Katrai darbvietai ir doks ar jūsu piespraustajām lietotnēm, visu, kas darbojas, un visu lietotņu režģi aiz lietotņu pogas, ko atver arī `Super + Alt + Space` un _Apps_ Omarchy menu. Ar peles labo pogu noklikšķiniet uz lietotnes režģī vai nospiediet `Delete`, lai to atinstalētu. Noklikšķiniet uz lietotnes, lai to atvērtu vai izvirzītu tās logu priekšplānā; noklikšķiniet vēlreiz, lai cikliski pārslēgtos starp tās logiem. Files atgriež logu tikai no darbvietas, kurā atrodaties, un citādi atver jaunu, bet Terminal un Agent vienmēr palaiž vēl vienu, lai gan minimizēts logs atgriežas pirmais. Ar vidējo klikšķi atver jaunu logu. Velciet ikonu gar doku, lai to pārvietotu; ievelkot darbojošos lietotni starp citām, tā tur paliek. Ar peles labo pogu noklikšķiniet, lai paturētu lietotni dokā, izņemtu to vai aizvērtu to. Doks paliek ārā, kamēr darbvieta ir tukša, un, tiklīdz darbvietā ir logs, tas paslēpjas, līdz rādītājs sasniedz tā malu. Pilnekrāna logs to paslēpj pavisam. Velciet lietotņu pogu uz citu ekrāna malu, lai pārvietotu doku turp. Ar peles labo pogu noklikšķiniet uz tās, lai izvēlētos _Position_, lai izvēlētos malu, _Layout_, lai iestatītu noklusējuma izkārtojumu, kā to dara _Appearance > Workspace Layout_, un _Visibility_, lai turētu doku vienmēr ieslēgtu, liktu pirmajai lietotnei to paslēpt vai turētu to vienmēr paslēptu. `omarchy dock visibility always` to iestata no termināļa. Pozīcija ir arī sadaļā _Appearance > Dock > Dock Position_, un `omarchy dock position left` to iestata no termināļa. Lietotnes, ko paturat dokā, ir izbalējušas, kamēr tās nedarbojas. Lai doku paturētu tikai peldošajām darbvietām, izmantojiet _Appearance > Dock > Dock Only on Floating_ vai `omarchy dock tiling off`.

Jaunas darbvietas un jebkura, kurai neesat devuši savu izkārtojumu ar `Super + L`, izmanto noklusējuma izkārtojumu. Mainot noklusējumu, katra darbvieta bez logiem tiek atiestatīta uz to, bet darbvieta ar logiem saglabā esošo izkārtojumu. Logs, kas minimizēts dokā, joprojām skaitās logs darbvietā, kuru tas pameta. Izvēlieties to sadaļā _Appearance > Workspace Layout_: Tiling, Floating vai Scrolling. `omarchy hyprland workspace layout default scrolling` to iestata no termināļa.

### Logu grupēšana

Logus var grupēt ar `Super + G`. Kad esat grupā, katrs logs, ko palaižat, kamēr tā ir aktīva, piederēs grupai. Starp šiem grupētajiem logiem varat pārvietoties ar `Super + Ctrl + Arrow Left/Right` vai `Super + Alt + 1/2/3/4`, lai dotos tieši uz grupētajiem logiem pēc kārtas.

Logu var izņemt no grupēšanas ar `Super + Alt + G` vai izjaukt visu grupu, vēlreiz nospiežot `Super + G`. Visbeidzot, logus ārpus grupas varat pārvietot tajā ar `Super + Alt + Arrows`.

### Logu izcelšana

Logu var izcelt no tā darbvietas piešķīruma ar `Super + O`. Tas to piespraudīs kā peldošu logu, kas jums seko uz jebkuru darbvietu, uz kuru dodaties. Lieliski piemērots video atskaņotājiem un tamlīdzīgām lietām.

 ![navigation-popped-window](images/navigation-popped-window.webp)

### Scratchpad darbvieta

Ir īpaša pilna izmēra scratchpad darbvieta, kas pārklāj jebkuru darbvietu, kurā pašlaik atrodaties. Tam, kas tajā atrodas, piekļūstat ar `Super + S`, un logus tur izvietojat ar `Super + Alt + S`.

Tā labi der vadīklām vai terminālim, ar ko vēlaties ātri mijiedarboties, nepametot pašreizējo darbvietu.

### Quake konsole

Visbeidzot, ir pusaugstuma Quake konsole, kas nolaižas pāri jebkurai darbvietai, kurā pašlaik atrodaties. Pārslēdziet to ar `Super + the key above Tab` (grave ASV izkārtojumos), un izvietojiet tur logu ar `Super + Shift + the key above Tab`.

Pirmo reizi to atverot, tā palaiž jūsu noklusējuma aģentu vai lūdz izvēlēties vienu, ja vēl neesat to izvēlējušies. Kamēr konsolē ir viens logs, tā nolaižas kā centrēts panelis, nevis stiepjas pāri visam ekrānam. Novietojiet tajā otro lietotni, un tā atgriežas pilnā platumā, lai abām būtu vieta blakus.

Lai pārvietotu logu prom no scratchpad vai konsoles, nosūtiet to tieši uz citu darbvietu, piemēram, ar `Super + Shift + 1`.

### Pie tā jāpierod!

Paiet mazliet laika, kamēr pierodat šādi pārvietoties pa darbvirsmu, bet, kad būsiet pieraduši, būs grūti atgriezties pie tradicionālās ar peli vadāmās darbvirsmas pieredzes!
