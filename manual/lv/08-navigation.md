# Logi un darbvietas

Omarchy ir mozaīkas darbvirsma: logi sakārtojas tā, lai aizpildītu ekrānu, nevis pārklātos, un tu pārvietojies starp tiem un starp darbvietām (virtuālajām darbvirsmām) no tastatūras. Viss Omarchy notiek ar tastatūru. _VISS!_

Kad sistēma startējas pirmo reizi, tu saņem tukšu darbvietu ar augšējo joslu un doku, un vari noklikšķināt uz lietotnes dokā vai Omarchy logotipa augšējā joslā. Bet ātrais veids ir nospiest `Super + Space`, lai atvērtu Omarchy izvēlni, un no šejienes vari izdarīt gandrīz visu.

![Tukša darbvieta ar augšējo joslu augšā un piespraustu lietotņu doku apakšā](images/navigation-dock.webp)

Bet Omarchy izvēlne pat nav paredzēta kā galvenais veids, kā lielāko daļu laika darbināt sistēmu. Tu vari vēl ātrāk! Visas svarīgākās lietotnes ir piesaistītas tieši atsevišķiem karstajiem taustiņiem. Termināli palaiž ar `Super + Return`, bet pārlūku — ar `Super + Shift + Return`. Pamēģini vienu pēc otra, un redzēsi Hyprland mozaīkas maģiju darbībā:

![Pārlūks un terminālis, kas sakārtoti mozaīkā blakus](images/navigation-browser-terminal.webp)

Pēc tam vari nospiest `Super + J`, lai sakārtotu tos vienu virs otra, nevis blakus:

![Pārlūks, kas sakrauts virs termināļa](images/navigation-stacked.webp)

Nospied `Super + J` vēlreiz, lai atgrieztu tos blakus pozīcijās. Pēc tam pamēģini `Super + Shift + Arrow Right`, kamēr esi pārlūkā, lai samainītu logus vietām.

Tagad pamēģini `Super + Shift + T`, lai palaistu Activity Monitor. Tas parādīsies kā peldošs logs ar virsrakstjoslu, aiz kuras to vilkt, un pogām, lai to minimizētu, maksimizētu, sakārtotu mozaīkā un aizvērtu. Katrs peldošs logs tādu saņem, lai kur tas atrastos. Vari to sakārtot mozaīkā ar tā mozaīkas pogu vai `Super + T` (un nospiest to vēlreiz, lai atkal padarītu to peldošu, jo mozaīkā sakārtotam logam virsrakstjoslas nav). Tagad nospied `Super + Shift + F`, lai atvērtu failu pārvaldnieku. Tev būs glīts četru logu izkārtojums:

![Četri mozaīkā sakārtoti logi: pārlūks, terminālis, aktivitātes monitors un failu pārvaldnieks](images/navigation-fourway-tiling.webp)

### Pārvietošanās

Tie ir karstie taustiņi, ko lietosi visu dienu. Pilns saraksts ir sadaļā [karstie taustiņi](10-hotkeys.md), un `Super + K` to parāda ekrānā.

| Karstais taustiņš | Funkcija |
| --- | --- |
| `Super + Arrow` | Pārvieto fokusu uz logu tajā virzienā. Kursors pārvietojas uz tā centru, un ekrāna malā fokuss turpinās uz monitoru tajā pusē |
| `Super + Shift + Arrow` | Samaina logu vietām ar logu tajā virzienā |
| `Super + 2` | Pāriet uz otro darbvietu |
| `Super + Shift + 2` | Pārvieto fokusēto logu uz otro darbvietu (`Super + Shift + 1` to pārvieto atpakaļ) |
| `Super + Shift + Alt + 2` | Pārvieto fokusēto logu uz otro darbvietu, nepārslēdzoties uz to |
| `Super + W` or `Super + Q` | Aizver logu |
| `Ctrl + Alt + Delete` | Aizver visus logus |
| `Super + F` | Pilnekrāna režīms |
| `Super + Alt + F` | Pilns platums, saglabājot augšējo joslu |
| `Super + Ctrl + F` | Pilnekrāna režīms loga iekšienē (lieliski YouTube!) |

Ja turi nospiestu `Super` un ar peli noklikšķini uz loga, varēsi pārkārtot, kur tas atrodas. Ja turi `Super` un lieto peles labo pogu, vari brīvi mainīt loga izmēru.

### Vairāk nekā viens monitors

Ar vairāk nekā vienu monitoru katram monitoram ir savas darbvietas no 1 līdz 10, un katra monitora augšējā josla rāda tā darbvietas un to, kuru tas pašlaik rāda.

- `Super + 2` pāriet uz tā monitora otro darbvietu, kurā tu atrodies.
- `Super + Tab` cikliski pāriet cauri tā monitora darbvietām, kurā tu atrodies.
- `Super + Shift + Ctrl + Arrows` pārvieto logu, kurā tu atrodies, uz monitoru tajā virzienā, uz darbvietu, ko tas rāda.
- `Super + Shift + Alt + Arrows` pārvieto darbvietu, kurā tu atrodies, uz monitoru tajā virzienā, kur tā iegūst to pašu numuru, ja tas ir brīvs.

Monitors saglabā savas darbvietas, kad to atvieno: tās pievienojas cita ekrāna darbvietām, numurētas pēc tām, kas tam jau ir, un atgriežas ar saviem vecajiem numuriem, kad monitors atgriežas.

### Dwindle pret ritināšanas izkārtojumu

Omarchy noklusējuma izkārtojumu sauc par dwindle. Tas visu laiku tur visus logus, ko atver vienā darbvietā, redzamus, pat ja tam tie jāsamazina.

![Dwindle izkārtojums ar trim logiem, kas dala vienu darbvietu](images/navigation-dwindle-layout.webp)

Bet vari arī izvēlēties pārvērst darbvietu ritināšanas izkārtojumā, kur logi ir sarindoti blakus aiz displeja redzamās malas. Vai vari to padarīt peldošu, kur logi brīvi pārklājas un tu tos novieto pats.

![Ritināšanas izkārtojums ar diviem pilna augstuma logiem un paziņojumu, ka darbvietas izkārtojums ir iestatīts uz ritināšanu](images/navigation-scrolling-layout.webp)

Nospiežot `Super + L`, viena darbvieta kļūst peldoša, nospiežot to vēlreiz, tā kļūst ritinoša, un trešā nospiešana to atgriež pie dwindle. `Super + Alt + L` iet cauri tiem pretējā virzienā.

Augšējā josla atzīmē darbvietu, kurā atrodies, ar tās izkārtojumu: kvadrāts dwindle, trijstūris peldošajam un aplis ritināšanai. Noklikšķinot uz šīs atzīmes, izkārtojums arī mainās cikliski, un tāpat dara arī displeja taustiņš klēpjdatoros, kuriem tāds ir.

Izvēle ir katrai darbvietai atsevišķi, un tā saglabājas. Tāpēc vari turēt 1. darbvietu dwindle režīmā pārlūkošanai un 2. darbvietu ritināšanā kodam, un pēc restartēšanas tās atgriezīsies tieši tādas.

Logs, kas jebkurā gadījumā peld (tāds, ko izcēli ar `Super + T`, vai lietotne, kas vienmēr atveras peldoša), turpina peldēt, kad darbvieta atgriežas mozaīkas režīmā.

### Noklusējuma izkārtojums

Jaunas darbvietas un jebkura, kurai neesi ar `Super + L` piešķīris savu izkārtojumu, izmanto noklusējuma izkārtojumu. Izvēlies to sadaļā _Izskats > Darbvietas izkārtojums_: Tiling, Floating vai Scrolling. `omarchy hyprland workspace layout default scrolling` to iestata no termināļa.

Noklusējuma maiņa atiestata uz to katru darbvietu bez logiem, savukārt darbvieta ar logiem saglabā esošo izkārtojumu. Logs, kas minimizēts dokā, joprojām skaitās logs darbvietā, kuru tas pameta.

### Peldošās darbvietas

Peldoša darbvieta darbojas kā tradicionāla darbvirsma: logi pārklājas, un tu pats tos pārvieto un maini to izmēru. Katrs logs saņem virsrakstjoslu tavas tēmas krāsās ar pogām minimizēšanai, maksimizēšanai, mozaīkas sakārtošanai un aizvēršanai.

![Peldoša darbvieta ar pārklājošiem logiem, katram ar virsrakstjoslu un minimizēšanas, maksimizēšanas, mozaīkas un aizvēršanas pogām](images/navigation-floating-workspace.webp)

- Noklikšķini uz loga, lai izceltu to priekšplānā.
- Maini tā izmēru no jebkuras malas vai stūra.
- Veic dubultklikšķi uz virsrakstjoslas, lai maksimizētu logu, saglabājot augšējo joslu redzamu, un vēlreiz, lai atgūtu tā veco izmēru.
- `Super + M` arī minimizē fokusēto logu. Minimizēts logs gaida dokā; noklikšķini uz tā lietotnes, lai to atgrieztu.

Chrome un citi pārlūki, kas balstīti uz Chromium, saņem to pašu virsrakstjoslu, jo Omarchy tiem iestata izmantot sistēmas virsraksta joslu. Pārlūks, kuru esi pārslēdzis atpakaļ uz tā paša ietvaru, virsrakstjoslu izlaiž un tā vietā izmanto savu galveni; `Super + Alt + F` to maksimizē, un `Super + M` to minimizē.

### Doks

Katrai darbvietai ir doks ar tavām piespraustajām lietotnēm, visu, kas darbojas, un lietotņu pogu, kas atver visu lietotņu režģi. `Super + Alt + Space` un _Lietotnes_ Omarchy izvēlnē arī atver šo režģi. Doks paliek ārpusē, kamēr darbvieta ir tukša, un, tiklīdz darbvietā ir logs, tas paslēpjas, līdz rādītājs sasniedz tā malu. Pilnekrāna logs to paslēpj pavisam.

![Doks, kas parādīts virs diviem mozaīkā sakārtotiem logiem, failu pārvaldnieka un Neovim](images/navigation-dock-windows.webp)

![Lietotņu režģis ar meklēšanas lauku un ikonu katrai instalētajai lietotnei](images/navigation-apps-grid.webp)

| Dari šo | Lai |
| --- | --- |
| Noklikšķini uz lietotnes | Atver to vai izcel tās logu priekšplānā. Noklikšķini vēlreiz, lai cikliski pārietu cauri tās logiem |
| Noklikšķini ar vidējo pogu uz lietotnes | Atver jaunu logu |
| Noklikšķini ar labo pogu uz lietotnes | Patur to dokā, izņem to no tā vai aizver to |
| Velc ikonu gar doku | Pārvieto to. Ievelkot darbojošos lietotni starp pārējām, tā tur paliek |
| Velc lietotņu pogu uz citu ekrāna malu | Pārvieto doku turp |
| Noklikšķini ar labo pogu uz lietotņu pogas | Iestata _Pozīciju_, _Izkārtojumu_, _Redzamību_ un _Fonu_ |
| Noklikšķini ar labo pogu uz lietotnes režģī vai nospied `Delete` | Atinstalē to |

Dažas lietotnes uz klikšķi reaģē citādi. Files atgriež tikai logu no darbvietas, kurā atrodies, un citādi atver jaunu. Terminal un Agent vienmēr palaiž vēl vienu logu, lai gan minimizēts logs vispirms atgriežas. Lietotnes, ko turi dokā, ir izbalējušas, kamēr tās nedarbojas.

Lietotņu pogas izvēlne, _Izskats_ Omarchy izvēlnē un komandas terminālī visas maina tos pašus iestatījumus:

| Iestatījums | Ko tas dara | Omarchy izvēlnē | No termināļa |
| --- | --- | --- | --- |
| _Pozīcija_ | Izvēlas ekrāna malu, kurā doks atrodas | _Izskats > Doks > Pozīcija_ | `omarchy dock position left` |
| _Izkārtojums_ | Iestata [noklusējuma izkārtojumu](#the-default-layout) | _Izskats > Darbvietas izkārtojums_ | `omarchy hyprland workspace layout default scrolling` |
| _Redzamība_ | Tur doku vienmēr ieslēgtu, liek pirmajai lietotnei to paslēpt vai tur to vienmēr paslēptu | _Izskats > Doks > Redzamība_ | `omarchy dock visibility always` |
| _Fons_ | Tur ikonas vienmēr _Glassy_ vai _Clear_ | _Izskats > Doks > Fons_ | `omarchy dock background glassy` |

Ja vien neiestati fonu, ikonas stāv kailas tukšā darbvietā un uz stiklaina plaukta, kas aizmiglo visu aiz tām, tiklīdz darbvietā ir logs.

Lai izslēgtu doku, lieto _Izskats > Doks > Redzamība > Atspējot_ vai `omarchy dock visibility off`.

### Darbvirsmas ikonas

Darbvirsma sākotnēji ir kaila. _Izskats > Darbvirsmas ikonas_ novieto ikonas tās kreisajā vai labajā pusē tavam datoram, mājas mapei, dokumentiem, diskam, tīklam, pārlūkam, terminālim, iestatījumiem un atkritnei. Veic dubultklikšķi uz vienas, lai to atvērtu.

Lai būtu tikai dažas no tām, nosauc tās, kuras vēlies, secībā:

```bash
omarchy desktop icons left home documents trash
omarchy desktop icons off
```

### Logu grupēšana

Grupa ir vairāki logi, kas dala vienu mozaīkas laukumu, līdzīgi kā cilnes. Logus grupē ar `Super + G`. Tiklīdz esi grupā, katrs logs, ko palaid, kamēr tā ir aktīva, piederēs grupai. Starp šiem grupētajiem logiem vari pārvietoties ar `Super + Ctrl + Arrow Left/Right` vai `Super + Alt + 1/2/3/4`, lai pārietu tieši uz grupētajiem logiem secībā.

Logu vari izņemt no grupas ar `Super + Alt + G` vai izjaukt visu grupu, vēlreiz nospiežot `Super + G`. Visbeidzot, logus ārpus grupas vari pārvietot tajā ar `Super + Alt + Arrows`.

### Logu izcelšana

Vari izcelt logu no tā darbvietas piešķīruma ar `Super + O`. Tas to piespraudīs kā peldošu logu, kas seko tev uz jebkuru darbvietu, uz kuru pārej. Lieliski video atskaņotājiem un līdzīgiem.

![Aktivitātes monitors, kas izcelts un peld virs diviem mozaīkā sakārtotiem logiem](images/navigation-popped-window.webp)

### Scratchpad darbvieta

Ir īpaša pilna izmēra scratchpad darbvieta, kas pārklāj jebkuru darbvietu, kurā pašlaik atrodies. Tam, kas tajā ir, piekļūsti ar `Super + S`, un logus tur novieto ar `Super + Alt + S`.

Tas labi noder vadīklām vai terminālim, ar ko vēlies ātri mijiedarboties, nepametot pašreizējo darbvietu.

### Quake konsole

Visbeidzot, ir pus-augstuma Quake konsole, kas nolaižas pāri jebkurai darbvietai, kurā pašlaik atrodies. Pārslēdz to ar `Super + the key above Tab` (grave ASV izkārtojumos) un novieto tur logu ar `Super + Shift + the key above Tab`.

Pirmo reizi atveroties, tā palaiž tavu noklusējuma [aģentu](32-ai.md) vai lūdz izvēlēties vienu, ja vēl neesi izvēlējies. Kamēr konsolē ir tikai viens logs, tā nolaižas kā centrēts panelis, nevis stiepjas pāri ekrānam. Novieto tajā otru lietotni, un tā atgriežas pilnā platumā, lai abām būtu vieta blakus.

Lai pārvietotu logu nost no scratchpad vai konsoles, nosūti to tieši uz citu darbvietu ar kaut ko līdzīgu `Super + Shift + 1`.

### Pie tā jāpierod!

Paies mazliet laika, līdz pieradīsi šādi pārvietoties pa savu darbvirsmu, bet, tiklīdz pieradīsi, būs grūti atgriezties pie tradicionālas ar peli vadītas darbvirsmas pieredzes!
