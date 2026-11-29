# Navigācija

Visa darbība Omarchy notiek ar tastatūru — _VISU!_ Kad sistēma tikko startējusies, ar peli vien jūs burtiski neko nevarat izdarīt. Taču varat nospiest `Super + Space`, lai atvērtu Omarchy izvēlni, un no šejienes varat izdarīt gandrīz visu.

Bet Omarchy izvēlne lielākoties pat nav paredzēta kā galvenais sistēmas vadības veids. Mēs varam ātrāk! Visas svarīgākās lietotnes ir piesaistītas tieši atsevišķiem karstajiem taustiņiem. Termināli palaižat ar `Super + Return` un pārlūku ar `Super + Shift + Return`. Pamēģiniet vienu pēc otra, un redzēsiet Hyprland flīzēšanas burvību darbībā:

 ![navigation-browser-terminal](images/navigation-browser-terminal.webp)

Pēc tam varat nospiest `Super + J`, lai sakrautu tos vienu virs otra, nevis blakus:

 ![navigation-stacked](images/navigation-stacked.webp)

Nospiediet `Super + J` vēlreiz, lai atgrieztu tos blakus novietojumā. Pēc tam pamēģiniet `Super + Shift + Arrow Right`, kamēr esat pārlūkā, lai apmainītu logus vietām.

Tagad pamēģiniet `Super + Shift + T`, lai palaistu Activity monitoru. Tas parādīsies kā peldošs logs ar virsrakstjoslu, aiz kuras to vilkt, un pogām, lai to minimizētu, maksimizētu un aizvērtu. Tādu saņem katrs peldošs logs, lai kur tas atrastos. Varat to noflīzēt ar `Super + T` (un nospiest to vēlreiz, lai atkal padarītu par peldošu). Tagad nospiediet `Super + Shift + F`, lai atvērtu failu pārvaldnieku. Jums būs glīts četru logu izkārtojums:

 ![navigation-fourway-tiling](images/navigation-fourway-tiling.webp)

Starp logiem, kuru vēlaties padarīt aktīvu, pārvietojaties ar `Super + Arrow`. Tas pārslēgs fokusu un pārvietos kursoru uz jaunās lietotnes centru. Ekrāna malā tas turpinās uz monitoru tajā pusē.

Ja nospiedīsiet `Super + Shift + 2`, pašreiz fokusēto lietotni pārvietosiet uz otro darbvietu. `Super + Shift + 1` to pārvieto atpakaļ. (Un `Super + Shift + Alt + 2` pārvietos pašreiz fokusēto lietotni uz otro darbvietu, nepārslēdzoties uz to).

Ar vairāk nekā vienu monitoru katram monitoram ir savas darbvietas no 1 līdz 10. `Super + 2` pāriet uz tā monitora otro darbvietu, kurā atrodaties, un katra monitora augšējā josla rāda savas darbvietas un to, kuru tas rāda. `Super + Tab` cikliski pārslēdzas starp darbvietām monitorā, kurā atrodaties. `Super + Shift + Ctrl + Arrows` pārvieto logu, kurā atrodaties, uz monitoru tajā virzienā, uz darbvietu, kuru tas rāda, un `Super + Shift + Alt + Arrows` pārvieto darbvietu, kurā atrodaties, uz monitoru tajā virzienā, kur tā iegūst tādu pašu numuru, ja tas ir brīvs. Monitors saglabā savas darbvietas, kad to atvienojat: tās pievienojas cita ekrāna darbvietām, numurētas aiz tām, kas tam jau ir, un atgriežas ar saviem vecajiem numuriem, kad monitors atgriežas.

Ja turēsiet nospiestu `Super` un ar peli noklikšķināsiet uz loga, varēsiet pārkārtot tā novietojumu. Ja turēsiet `Super` un izmantosiet peles labo pogu, varēsiet brīvi mainīt loga izmēru.

Logu aizverat ar `Super + W` vai `Super + Q` (un visus logus aizverat ar `Ctrl + Alt + Delete`).

Varat arī pāriet pilnekrāna režīmā ar `Super + F` vai pat tikai pilnā platumā (saglabājot augšējo joslu) ar `Super + Alt + F`, vai pilnekrāna režīmā loga iekšienē ar `Super + Ctrl + F` (noder YouTube!).

### Dwindle pret ritināšanas izkārtojumu

Omarchy noklusējuma izkārtojumu sauc par dwindle. Tas visus logus, ko atverat vienā darbvietā, visu laiku tur redzamus, pat ja tam tie jāsamazina.

 ![navigation-dwindle-layout](images/navigation-dwindle-layout.webp)

Bet varat arī izvēlēties darbvietu pārveidot par ritināšanas izkārtojumu, kur logi ir sarindoti blakus, aiz displeja redzamās malas. Vai arī varat to padarīt par peldošu, kur logi brīvi pārklājas un jūs tos novietojat paši.

Nospiežot `Super + L`, viena darbvieta kļūst peldoša, nospiežot vēlreiz, tā kļūst ritinoša, un trešā nospiešana to atgriež pie dwindle. `Super + Alt + L` iziet tiem cauri pretējā virzienā. Logs, kas tāpat ir peldošs — tāds, ko izcēlāt ar `Super + T`, vai lietotne, kas vienmēr atveras peldoša — paliek peldošs, kad darbvieta atgriežas pie flīzēšanas. Augšējā josla darbvietu, kurā atrodaties, apzīmē ar tās izkārtojumu: kvadrāts dwindle, trīsstūris peldošajam un aplis ritināšanai. Noklikšķinot uz šīs zīmes, izkārtojums arī cikliski mainās, tāpat kā ar displeja taustiņu klēpjdatoros, kuriem tāds ir.

 ![navigation-scrolling-layout](images/navigation-scrolling-layout.webp)

Izvēle ir katrai darbvietai atsevišķa, un tā saglabājas. Tāpēc 1. darbvietu varat turēt dwindle režīmā pārlūkošanai un 2. darbvietu ritināšanas režīmā kodam, un pēc restartēšanas tās atgriezīsies tieši tādas.

Ja vēlaties ritināšanas izkārtojumu izmantot kā noklusējumu, varat to iestatīt šeit: `~/.config/hypr/looknfeel.lua`:

```lua
hl.config({
  general = {
    layout = "scrolling",
  },
})
```

### Peldošās darbvietas

Peldoša darbvieta darbojas kā tradicionāla darbvirsma: logi pārklājas, un jūs tos pārvietojat un maināt to izmēru paši. Katrs logs saņem virsrakstjoslu jūsu motīva krāsās ar pogām minimizēšanai, maksimizēšanai un aizvēršanai. `Super + M` minimizē arī fokusēto logu. Minimizēts logs gaida dokā; noklikšķiniet uz tā lietotnes, lai to atgrieztu. Noklikšķiniet uz loga, lai izceltu to priekšplānā. Mainiet tā izmēru no jebkuras malas vai stūra. Veiciet dubultklikšķi uz virsrakstjoslas, lai maksimizētu logu, saglabājot augšējo joslu redzamu, un vēlreiz, lai atgūtu tā veco izmēru. Chrome un citi uz Chromium balstīti pārlūki, Disks un Document Viewer izlaiž virsrakstjoslu un tā vietā izmanto savu galveni; `Super + Alt + F` tos maksimizē, un `Super + M` tos minimizē.

Katrai darbvietai ir doks ar jūsu piespraustajām lietotnēm, visu, kas darbojas, un visu lietotņu režģi aiz lietotņu pogas, kuru atver arī `Super + Alt + Space` un _Lietotnes_ Omarchy izvēlnē. Ar labo pogu noklikšķiniet uz lietotnes režģī vai nospiediet `Delete`, lai to atinstalētu. Noklikšķiniet uz lietotnes, lai to atvērtu vai izceltu tās logu priekšplānā; noklikšķiniet vēlreiz, lai cikliski pārslēgtos starp tās logiem. Files atgriež tikai logu no darbvietas, kurā atrodaties, un citādi atver jaunu, un Terminal un Agent vienmēr palaiž vēl vienu, lai gan minimizēts logs atgriežas pirmais. Klikšķis ar vidējo pogu atver jaunu logu. Velciet ikonu gar doku, lai to pārvietotu; ievelkot darbojošos lietotni starp pārējām, tā tur paliek. Ar labo pogu noklikšķiniet, lai paturētu lietotni dokā, izņemtu to no tā vai aizvērtu to. Doks paliek ārā, kamēr darbvieta ir tukša, un, tiklīdz darbvietā ir logs, tas paslēpjas, līdz rādītājs sasniedz tā malu. Pilnekrāna logs to paslēpj pavisam. Velciet lietotņu pogu uz citu ekrāna malu, lai pārvietotu doku tur. Ar labo pogu noklikšķiniet uz tās, lai atvērtu _Pozīcija_, kur izvēlēties malu, _Izkārtojums_, kur iestatīt noklusējuma izkārtojumu tāpat, kā to dara _Izskats > Darbvietas izkārtojums_, un _Redzamība_, lai doku turētu vienmēr ieslēgtu, liktu pirmajai lietotnei to paslēpt vai turētu to vienmēr paslēptu. `omarchy dock visibility always` to iestata no termināļa. Pozīcija ir arī sadaļā _Izskats > Doks > Doka pozīcija_, un `omarchy dock position left` to iestata no termināļa. Lietotnes, ko turat dokā, ir izbalējušas, kamēr tās nedarbojas. Lai doku paturētu tikai peldošām darbvietām, izmantojiet _Izskats > Doks > Doks tikai peldošajām_ vai `omarchy dock tiling off`.

Jaunas darbvietas un jebkura, kurai neesat piešķīris savu izkārtojumu ar `Super + L`, izmanto noklusējuma izkārtojumu. Mainot noklusējumu, katra darbvieta bez logiem tiek atiestatīta uz to, bet tā, kurā ir logi, saglabā izkārtojumu, kas tai ir. Logs, kas minimizēts dokā, joprojām skaitās logs darbvietā, kuru tas atstāja. Izvēlieties to sadaļā _Izskats > Darbvietas izkārtojums_: Flīzēšana, Peldošs vai Ritināšana. `omarchy hyprland workspace layout default scrolling` to iestata no termināļa.

### Logu grupēšana

Logus var grupēt ar `Super + G`. Kad esat grupā, katrs logs, ko palaižat, kamēr tā ir aktīva, piederēs grupai. Starp šiem grupētajiem logiem varat pārvietoties ar `Super + Ctrl + Arrow Left/Right` vai `Super + Alt + 1/2/3/4`, lai pārietu tieši uz grupētajiem logiem pēc kārtas.

Logu no grupas varat izņemt ar `Super + Alt + G` vai izjaukt visu grupu, vēlreiz nospiežot `Super + G`. Visbeidzot, logus ārpus grupas tajā varat ievietot ar `Super + Alt + Arrows`.

### Logu izcelšana

Logu no tā darbvietas piešķīruma varat izcelt ar `Super + O`. Tas to piespraudīs kā peldošu logu, kas jums seko uz jebkuru darbvietu, uz kuru pārejat. Lieliski piemērots video atskaņotājiem un tamlīdzīgām lietām.

 ![navigation-popped-window](images/navigation-popped-window.webp)

### Scratchpad darbvieta

Ir īpaša pilna izmēra scratchpad darbvieta, kas pārklāj jebkuru darbvietu, kurā pašlaik atrodaties. Tam, kas tajā atrodas, piekļūstat ar `Super + S`, un logus tur novietojat ar `Super + Alt + S`.

Tā labi noder vadīklām vai terminālim, ar ko vēlaties ātri mijiedarboties, nepametot pašreizējo darbvietu.

### Quake konsole

Visbeidzot, ir pusaugstuma Quake konsole, kas nolaižas pāri jebkurai darbvietai, kurā pašlaik atrodaties. Pārslēdziet to ar `Super + the key above Tab` (grave uz US izkārtojumiem), un novietojiet tur logu ar `Super + Shift + the key above Tab`.

Pirmo reizi atveroties, tā palaiž jūsu noklusējuma aģentu vai lūdz izvēlēties vienu, ja vēl neesat to izvēlējies. Kamēr konsolē ir viens logs, tā nolaižas kā centrēts panelis, nevis stiepjas pāri visam ekrānam. Novietojiet tajā otru lietotni, un tā atgriežas pilnā platumā, lai abām būtu vieta blakus.

Lai pārvietotu logu nost no scratchpad vai konsoles, nosūtiet to tieši uz citu darbvietu, piemēram, ar `Super + Shift + 1`.

### Pie tā ir jāpierod!

Nedaudz laika vajag, lai pierastu šādi pārvietoties pa darbvirsmu, bet, kad būsit pieradis, būs grūti atgriezties pie tradicionālas ar peli vadītas darbvirsmas!
