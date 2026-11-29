# Navigācija

Viss Omarchy notiek ar tastatūru — _VISU!_ Kad sistēma pirmo reizi startējas, burtiski neko nevar izdarīt tikai ar peli. Bet varat nospiest `Super + Space`, lai atvērtu Omarchy izvēlni, un no šejienes varat izdarīt gandrīz visu.

Taču Omarchy izvēlne lielāko daļu laika pat nav paredzēta kā galvenais veids, kā darboties ar sistēmu. Mēs varam ātrāk! Visas svarīgākās lietotnes ir piesaistītas tieši atsevišķiem karstajiem taustiņiem. Termināli startējat ar `Super + Return` un pārlūku ar `Super + Shift + Return`. Pamēģiniet vienu pēc otra, un redzēsiet Hyprland mozaīkveida izkārtojuma burvību darbībā:

 ![navigation-browser-terminal](images/navigation-browser-terminal.webp)

Pēc tam varat nospiest `Super + J`, lai sakārtotu tos vienu virs otra, nevis blakus:

 ![navigation-stacked](images/navigation-stacked.webp)

Vēlreiz nospiediet `Super + J`, lai atgrieztu tos blakus novietojumā. Pēc tam pamēģiniet `Super + Shift + Arrow Right`, atrodoties pārlūkā, lai apmainītu logus vietām.

Tagad pamēģiniet `Super + Shift + T`, lai startētu Activity monitoru. Tas parādīsies kā peldošs logs ar virsrakstjoslu, aiz kuras to vilkt, un pogām, lai to minimizētu, maksimizētu, izkārtotu mozaīkā un aizvērtu. Katrs peldošais logs tādu saņem, lai kur tas atrastos. Varat to izkārtot mozaīkā, izmantojot tā mozaīkas pogu vai `Super + T` (un nospiediet to vēlreiz, lai tas atkal kļūtu peldošs, jo mozaīkā izkārtotam logam virsrakstjoslas nav). Tagad nospiediet `Super + Shift + F`, lai atvērtu failu pārvaldnieku. Jums būs glīts četru logu izkārtojums:

 ![navigation-fourway-tiling](images/navigation-fourway-tiling.webp)

Starp logiem, kuru vēlaties aktivizēt, pārvietojaties ar `Super + Arrow`. Tas pārslēgs fokusu un pārvietos kursoru uz jaunās lietotnes centru. Ekrāna malā tas turpinās uz monitoru tajā pusē.

Ja nospiedīsiet `Super + Shift + 2`, pārvietosiet pašreiz fokusēto lietotni uz otro darbvietu. `Super + Shift + 1` to pārvieto atpakaļ. (Un `Super + Shift + Alt + 2` pārvietos pašreiz fokusēto lietotni uz otro darbvietu, nepārslēdzoties uz to).

Ja ir vairāk nekā viens monitors, katram monitoram ir savas darbvietas no 1 līdz 10. `Super + 2` pāriet uz tā monitora otro darbvietu, kurā atrodaties, un katra monitora augšējā josla rāda savas darbvietas un to, kuru tas rāda. `Super + Tab` cikliski pārslēdzas starp darbvietām monitorā, kurā atrodaties. `Super + Shift + Ctrl + Arrows` pārvieto logu, kurā atrodaties, uz monitoru tajā virzienā, uz darbvietu, kuru tas rāda, un `Super + Shift + Alt + Arrows` pārvieto darbvietu, kurā atrodaties, uz monitoru tajā virzienā, kur tā iegūst tādu pašu numuru, ja tas ir brīvs. Monitors saglabā savas darbvietas, kad to atvienojat: tās pievienojas cita ekrāna darbvietām, numurētas aiz tām, kas tam jau ir, un atgriežas ar saviem vecajiem numuriem, kad monitors atgriežas.

Ja turat nospiestu `Super` un ar peli noklikšķināt uz loga, varēsiet pārkārtot, kur tas atrodas. Ja turat `Super` un izmantojat peles labo pogu, varat brīvi mainīt loga izmēru.

Logu aizverat ar `Super + W` vai `Super + Q` (un visus logus aizverat ar `Ctrl + Alt + Delete`).

Varat arī pāriet pilnekrāna režīmā ar `Super + F` vai pat tikai pilnā platumā (saglabājot augšējo joslu) ar `Super + Alt + F`, vai pilnekrāna režīmā loga iekšpusē ar `Super + Ctrl + F` (lieliski piemērots YouTube!).

### Dwindle pret ritināšanas izkārtojumu

Omarchy noklusējuma izkārtojumu sauc par dwindle. Tas visu laiku tur visus logus, ko atverat vienā darbvietā, redzamus, pat ja tam tie jāsašaurina.

 ![navigation-dwindle-layout](images/navigation-dwindle-layout.webp)

Bet varat arī izvēlēties darbvietu pārvērst ritināšanas izkārtojumā, kur logi ir sarindoti blakus, aiz displeja redzamās malas. Vai arī varat to padarīt peldošu, kur logi brīvi pārklājas un jūs tos izvietojat paši.

Nospiežot `Super + L`, viena darbvieta kļūst peldoša, nospiežot vēlreiz, tā kļūst ritinoša, un trešā nospiešana to atgriež dwindle režīmā. `Super + Alt + L` iziet tos pretējā virzienā. Logs, kas tāpat peld — tāds, ko izcēlāt ar `Super + T`, vai lietotne, kas vienmēr atveras peldoša — paliek peldošs, kad darbvieta atgriežas mozaīkas izkārtojumā. Augšējā josla atzīmē darbvietu, kurā atrodaties, ar tās izkārtojumu: kvadrāts dwindle, trīsstūris peldošajam un aplis ritināšanai. Noklikšķinot uz šīs zīmes, arī cikliski mainās izkārtojums, tāpat kā displeja taustiņš klēpjdatoros, kuriem tāds ir.

 ![navigation-scrolling-layout](images/navigation-scrolling-layout.webp)

Izvēle ir katrai darbvietai atsevišķi, un tā saglabājas. Tātad varat 1. darbvietu turēt dwindle režīmā pārlūkošanai un 2. darbvietu ritināšanas režīmā kodam, un tās tā atgriezīsies pēc restartēšanas.

Ja vēlaties ritināšanas izkārtojumu izmantot kā noklusējumu, varat to iestatīt failā `~/.config/hypr/looknfeel.lua`:

```lua
hl.config({
  general = {
    layout = "scrolling",
  },
})
```

### Peldošās darbvietas

Peldoša darbvieta darbojas kā tradicionāla darbvirsma: logi pārklājas, un jūs tos pārvietojat un maināt to izmērus paši. Katrs logs saņem virsrakstjoslu jūsu motīva krāsās ar pogām, lai minimizētu, maksimizētu, izkārtotu mozaīkā un aizvērtu. `Super + M` minimizē arī fokusēto logu. Minimizēts logs gaida dokā; noklikšķiniet uz tā lietotnes, lai to atgrieztu. Noklikšķiniet uz loga, lai to izceltu priekšplānā. Mainiet tā izmēru no jebkuras malas vai stūra. Veiciet dubultklikšķi uz virsrakstjoslas, lai maksimizētu logu, saglabājot augšējo joslu redzamu, un vēlreiz, lai atgūtu tā veco izmēru. Chrome un citi uz Chromium balstīti pārlūki, Disks un Document Viewer izlaiž virsrakstjoslu un tā vietā izmanto savu galveni; `Super + Alt + F` tos maksimizē, un `Super + M` tos minimizē.

Katrai darbvietai ir doks ar jūsu piespraustajām lietotnēm, visu, kas darbojas, un visu lietotņu režģi aiz lietotņu pogas, kuru atver arī `Super + Alt + Space` un _Apps_ Omarchy izvēlnē. Ar labo pogu noklikšķiniet uz lietotnes režģī vai nospiediet `Delete`, lai to atinstalētu. Noklikšķiniet uz lietotnes, lai to atvērtu vai izceltu tās logu priekšplānā; noklikšķiniet vēlreiz, lai cikliski pārslēgtos starp tās logiem. Files atgriež tikai logu no darbvietas, kurā atrodaties, un citādi atver jaunu, un Terminal un Agent vienmēr startē vēl vienu, lai gan minimizēts logs atgriežas pirmais. Vidējais klikšķis atver jaunu logu. Velciet ikonu gar doku, lai to pārvietotu; ievelkot darbojošos lietotni starp pārējām, tā tur paliek. Noklikšķiniet ar labo pogu, lai lietotni paturētu dokā, izņemtu to ārā vai aizvērtu to. Doks paliek ārā, kamēr darbvieta ir tukša, un, tiklīdz darbvietā ir logs, tas slēpjas, līdz rādītājs sasniedz tā malu. Pilnekrāna logs to slēpj pavisam. Velciet lietotņu pogu uz citu ekrāna malu, lai pārvietotu doku turp. Noklikšķiniet uz tās ar labo pogu, lai atvērtu _Position_, kur izvēlēties malu, _Layout_, kur iestatīt noklusējuma izkārtojumu, kā to dara _Appearance > Workspace Layout_, un _Visibility_, kur paturēt doku vienmēr ieslēgtu, likt pirmajai lietotnei to slēpt vai paturēt to vienmēr slēptu. `omarchy dock visibility always` to iestata no termināļa. Pozīcija ir arī sadaļā _Appearance > Dock > Dock Position_, un `omarchy dock position left` to iestata no termināļa. Lietotnes, ko paturat dokā, ir izbalējušas, kamēr tās nedarbojas. Lai doku izslēgtu, izmantojiet _Appearance > Dock > Dock Visibility > Disable Dock_ vai `omarchy dock visibility off`.

Jaunas darbvietas un jebkura, kurai neesat piešķīris savu izkārtojumu ar `Super + L`, izmanto noklusējuma izkārtojumu. Mainot noklusējumu, visas darbvietas bez logiem tiek atiestatītas uz to, savukārt tā, kurā ir logi, saglabā izkārtojumu, kas tai ir. Logs, kas minimizēts dokā, joprojām skaitās logs darbvietā, kuru tas atstāja. Izvēlieties to sadaļā _Appearance > Workspace Layout_: Tiling, Floating vai Scrolling. `omarchy hyprland workspace layout default scrolling` to iestata no termināļa.

### Logu grupēšana

Logus var grupēt, izmantojot `Super + G`. Kad esat grupā, katrs logs, ko startējat, kamēr tā ir aktīva, piederēs grupai. Starp šiem grupētajiem logiem varat pārvietoties, izmantojot `Super + Ctrl + Arrow Left/Right` vai `Super + Alt + 1/2/3/4`, lai tieši pārietu uz grupētajiem logiem pēc kārtas.

Logu no grupēšanas varat izņemt ar `Super + Alt + G` vai izjaukt visu grupu, vēlreiz nospiežot `Super + G`. Visbeidzot, logus ārpus grupas tajā varat pārvietot ar `Super + Alt + Arrows`.

### Logu izcelšana

Logu no tā darbvietas piešķīruma varat izcelt ar `Super + O`. Tas to piespraudīs kā peldošu logu, kas jums seko, uz kuru darbvietu vien jūs dotos. Lieliski piemērots video atskaņotājiem un tamlīdzīgām lietām.

 ![navigation-popped-window](images/navigation-popped-window.webp)

### Scratchpad darbvieta

Ir īpaša pilna izmēra scratchpad darbvieta, kas pārklāj jebkuru darbvietu, kurā pašlaik atrodaties. Tam, kas tajā atrodas, piekļūstat, izmantojot `Super + S`, un logus tur izvietojat, izmantojot `Super + Alt + S`.

Tas labi noder vadīklām vai terminālim, ar ko vēlaties ātri mijiedarboties, neatstājot pašreizējo darbvietu.

### Quake konsole

Visbeidzot, ir pusaugstuma Quake konsole, kas nolaižas pāri jebkurai darbvietai, kurā pašlaik atrodaties. Pārslēdziet to ar `Super + the key above Tab` (grave ASV izkārtojumos) un novietojiet tur logu, izmantojot `Super + Shift + the key above Tab`.

Pirmo reizi, kad tā atveras, tā startē jūsu noklusējuma aģentu vai lūdz izvēlēties vienu, ja vēl neesat tādu izvēlējies. Kamēr konsolē ir viens logs, tā nolaižas kā centrēts panelis, nevis stiepjas pāri visam ekrānam. Novietojiet tajā otru lietotni, un tā atgriežas pilnā platumā, lai abām būtu vieta blakus.

Lai logu pārvietotu prom no scratchpad vai konsoles, nosūtiet to tieši uz citu darbvietu, piemēram, ar `Super + Shift + 1`.

### Pie tā jāpierod!

Paiet mazliet laika, līdz pierodat šādi pārvietoties savā darbvirsmā, bet, kad būsiet pieraduši, būs grūti atgriezties pie tradicionālas ar peli vadītas darbvirsmas pieredzes!
