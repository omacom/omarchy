# Logi un darbvietas

Omarchy ir flīzējoša darbvirsma: logi paši sakārtojas tā, lai aizpildītu ekrānu, nevis pārklātos, un tu pārvietojies starp tiem un starp darbvietām (virtuālajām darbvirsmām) no tastatūras. Omarchy viss notiek ar tastatūru. _VISU!_

Kad sistēma pirmo reizi startējas, tu saņem tukšu darbvietu ar augšējo joslu un doku, un vari noklikšķināt uz lietotnes dokā vai Omarchy logotipa augšējā joslā. Bet ātrais veids ir nospiest `Super + Space`, lai atvērtu Omarchy izvēlni, un no šejienes vari izdarīt gandrīz visu.

![Tukša darbvieta ar augšējo joslu augšā un piesprausto lietotņu doku apakšā](images/navigation-dock.webp)

Bet Omarchy izvēlne lielāko daļu laika pat nav paredzēta kā galvenais veids, kā darboties ar sistēmu. Tu vari vēl ātrāk! Visas svarīgākās lietotnes ir piesaistītas tieši atsevišķiem karstajiem taustiņiem. Termināli palaiž ar `Super + Return`, bet pārlūku — ar `Super + Shift + Return`. Pamēģini vienu pēc otra, un redzēsi Hyprland flīzēšanas burvību darbībā:

![Pārlūks un terminālis, kas saflīzēti blakus](images/navigation-browser-terminal.webp)

Pēc tam vari nospiest `Super + J`, lai sakārtotu tos vienu virs otra, nevis blakus:

![Pārlūks, kas sakārtots virs termināļa](images/navigation-stacked.webp)

Nospied `Super + J` vēlreiz, lai atgrieztu tos blakus pozīcijās. Pēc tam pamēģini `Super + Shift + Arrow Right`, kamēr esi pārlūkā, lai apmainītu logus vietām.

Tagad pamēģini `Super + Shift + T`, lai palaistu Activity Monitor. Tas parādīsies kā peldošs logs ar virsrakstjoslu, aiz kuras to vilkt, un pogām, lai to minimizētu, maksimizētu, saflīzētu un aizvērtu. Katrs peldošs logs tādu saņem, lai kur tas atrastos. Vari to saflīzēt ar tā flīzēšanas pogu vai `Super + T` (un nospiest to vēlreiz, lai padarītu to atkal peldošu, jo saflīzētam logam nav virsrakstjoslas). Tagad nospied `Super + Shift + F`, lai atvērtu failu pārvaldnieku. Tev būs glīts četru logu izkārtojums:

![Četri saflīzēti logi: pārlūks, terminālis, activity monitor un failu pārvaldnieks](images/navigation-fourway-tiling.webp)

### Pārvietošanās

Šos karstos taustiņus izmantosi visu dienu. Pilns saraksts ir [karstajos taustiņos](10-hotkeys.md), un `Super + K` parāda to ekrānā.

| Karstais taustiņš | Funkcija |
| --- | --- |
| `Super + Arrow` | Pārvieto fokusu uz logu tajā virzienā. Kursors pārvietojas uz tā centru, un ekrāna malā fokuss pāriet uz monitoru tajā pusē |
| `Super + Shift + Arrow` | Apmaina logu ar logu tajā virzienā |
| `Super + 2` | Dodas uz otro darbvietu |
| `Super + Shift + 2` | Pārvieto fokusēto logu uz otro darbvietu (`Super + Shift + 1` pārvieto to atpakaļ) |
| `Super + Shift + Alt + 2` | Pārvieto fokusēto logu uz otro darbvietu, nepārslēdzoties uz to |
| `Super + W` vai `Super + Q` | Aizver logu |
| `Ctrl + Alt + Delete` | Aizver visus logus |
| `Super + F` | Pilnekrāns |
| `Super + Alt + F` | Pilns platums, saglabājot augšējo joslu |
| `Super + Ctrl + F` | Pilnekrāns loga iekšpusē (lieliski der YouTube!) |

Ja turēsi nospiestu `Super` un ar peli noklikšķināsi uz loga, varēsi pārkārtot, kur tas atrodas. Ja turēsi `Super` un izmantosi peles labo pogu, varēsi brīvi mainīt loga izmēru.

### Vairāk nekā viens monitors

Ja ir vairāk nekā viens monitors, katram monitoram ir savas darbvietas no 1 līdz 10, un katra monitora augšējā josla rāda savas darbvietas un to, kuru tas pašlaik rāda.

- `Super + 2` dodas uz tā monitora otro darbvietu, kurā atrodies.
- `Super + Tab` cikliski pāriet cauri darbvietām monitorā, kurā atrodies.
- `Super + Shift + Ctrl + Arrows` pārvieto logu, kurā atrodies, uz monitoru tajā virzienā, uz darbvietu, kuru tas rāda.
- `Super + Shift + Alt + Arrows` pārvieto darbvietu, kurā atrodies, uz monitoru tajā virzienā, kur tā iegūst to pašu numuru, ja tas ir brīvs.

Monitors saglabā savas darbvietas, kad to atvieno: tās pievienojas cita ekrāna darbvietām, numurētas aiz tām, kas tam jau ir, un atgriežas ar saviem vecajiem numuriem, kad monitors atgriežas.

### Dwindle pret ritināšanas izkārtojumu

Omarchy noklusējuma izkārtojumu sauc par dwindle. Tas visu laiku tur visus logus, ko atver vienā darbvietā, redzamus, pat ja tam tie jāsamazina.

![Dwindle izkārtojums ar trim logiem, kas dala vienu darbvietu](images/navigation-dwindle-layout.webp)

Bet vari arī izvēlēties pārvērst darbvietu ritināšanas izkārtojumā, kur logi ir sarindoti blakus, aiz displeja redzamās malas. Vai arī vari to padarīt peldošu, kur logi brīvi pārklājas un tu tos novieto pats.

![Ritināšanas izkārtojums ar diviem pilna augstuma logiem un paziņojumu, ka darbvietas izkārtojums ir iestatīts uz ritināšanas](images/navigation-scrolling-layout.webp)

Nospiežot `Super + L`, viena darbvieta kļūst peldoša, nospiežot vēlreiz, tā kļūst par ritināšanas, bet trešā nospiešana to atgriež pie dwindle. `Super + Alt + L` iet cauri tiem pretējā virzienā.

Augšējā josla atzīmē darbvietu, kurā atrodies, ar tās izkārtojumu: kvadrāts dwindle, trīsstūris peldošajam un aplis ritināšanas izkārtojumam. Noklikšķinot uz šīs zīmes, izkārtojums arī mainās cikliski, un tāpat dara arī displeja taustiņš klēpjdatoros, kuriem tāds ir.

Izvēle attiecas uz katru darbvietu atsevišķi, un tā saglabājas. Tāpēc vari darbvietu 1 turēt dwindle izkārtojumā pārlūkošanai un darbvietu 2 ritināšanas izkārtojumā kodam, un pēc restartēšanas tās atgriezīsies tieši tādas.

Logs, kas jebkurā gadījumā peld (tāds, ko izcēli ar `Super + T`, vai lietotne, kas vienmēr atveras peldoša), turpina peldēt, kad darbvieta atgriežas pie flīzēšanas.

### Noklusējuma izkārtojums

Jaunas darbvietas un visas, kurām neesi piešķīris savu izkārtojumu ar `Super + L`, izmanto noklusējuma izkārtojumu. Izvēlies to sadaļā _Izskats > Darbvietas izkārtojums_: Flīzēšana, Peldošais vai Ritināšanas. `omarchy hyprland workspace layout default scrolling` nosaka to no termināļa.

Mainot noklusējumu, katra darbvieta bez logiem tiek atiestatīta uz to, bet darbvieta ar logiem saglabā izkārtojumu, kas tai ir. Logs, kas minimizēts uz doku, joprojām skaitās logs darbvietā, kuru tas atstāja.

### Peldošās darbvietas

Peldoša darbvieta darbojas kā tradicionāla darbvirsma: logi pārklājas, un tu tos pārvieto un maini to izmēru pats. Katrs logs saņem virsrakstjoslu tavas tēmas krāsās ar pogām minimizēšanai, maksimizēšanai, flīzēšanai un aizvēršanai.

![Peldoša darbvieta ar pārklājošiem logiem, katram ar virsrakstjoslu un minimizēšanas, maksimizēšanas, flīzēšanas un aizvēršanas pogām](images/navigation-floating-workspace.webp)

- Noklikšķini uz loga, lai izvirzītu to priekšplānā.
- Maini tā izmēru no jebkuras malas vai stūra.
- Veic dubultklikšķi uz virsrakstjoslas, lai maksimizētu logu, saglabājot augšējo joslu redzamu, un vēlreiz, lai atgūtu tā veco izmēru.
- `Super + M` arī minimizē fokusēto logu. Minimizēts logs gaida dokā; noklikšķini uz tā lietotnes, lai to atgrieztu.

Chrome un citi uz Chromium balstīti pārlūki saņem to pašu virsrakstjoslu, jo Omarchy tiem nosaka izmantot sistēmas virsrakstjoslu. Pārlūks, kuru esi pārslēdzis atpakaļ uz tā pašu rāmi, izlaiž virsrakstjoslu un tā vietā izmanto savu galveni; `Super + Alt + F` to maksimizē, un `Super + M` to minimizē.

### Doks

Katrai darbvietai ir doks ar tavām piespraustajām lietotnēm, visu, kas darbojas, un lietotņu pogu, kas atver visu lietotņu režģi. `Super + Alt + Space` un _Lietotnes_ Omarchy izvēlnē arī atver šo režģi. Doks paliek ārā, kamēr darbvieta ir tukša, un, tiklīdz darbvietā ir logs, tas slēpjas, līdz rādītājs sasniedz tā malu. Pilnekrāna logs to noslēpj pavisam.

![Doks, kas parādīts virs diviem saflīzētiem logiem, failu pārvaldnieka un Neovim](images/navigation-dock-windows.webp)

![Lietotņu režģis ar meklēšanas lauku un ikonu katrai instalētajai lietotnei](images/navigation-apps-grid.webp)

| Dari šo | Lai |
| --- | --- |
| Noklikšķini uz lietotnes | Atver to vai izvirzi tās logu priekšplānā. Noklikšķini vēlreiz, lai cikliski pārietu cauri tās logiem |
| Noklikšķini ar vidējo pogu uz lietotnes | Atver jaunu logu |
| Noklikšķini ar labo pogu uz lietotnes | Paturi to dokā, izņem to ārā vai aizver to |
| Velc ikonu gar doku | Pārvieto to. Ievelkot darbojošos lietotni starp citām, tā tur paliek |
| Velc lietotņu pogu uz citu ekrāna malu | Pārvieto doku tur |
| Noklikšķini ar labo pogu uz lietotņu pogas | Iestati _Pozīciju_, _Izkārtojumu_, _Redzamību_ un _Fonu_ |
| Noklikšķini ar labo pogu uz lietotnes režģī vai nospied `Delete` | Atinstalē to |

Dažas lietotnes uz klikšķi reaģē citādi. Files atgriež tikai logu no darbvietas, kurā atrodies, un citādi atver jaunu. Terminal un Agent vienmēr palaiž vēl vienu logu, lai gan minimizēts logs atgriežas pirmais. Lietotnes, kuras turi dokā, ir izbalējušas, kamēr tās nedarbojas.

Lietotņu pogas izvēlne, _Izskats_ Omarchy izvēlnē un komandas terminālī visas maina tos pašus iestatījumus:

| Iestatījums | Ko tas dara | Omarchy izvēlnē | No termināļa |
| --- | --- | --- | --- |
| _Pozīcija_ | Izvēlas ekrāna malu, uz kuras doks atrodas | _Izskats > Doks > Pozīcija_ | `omarchy dock position left` |
| _Izkārtojums_ | Nosaka [noklusējuma izkārtojumu](#the-default-layout) | _Izskats > Darbvietas izkārtojums_ | `omarchy hyprland workspace layout default scrolling` |
| _Redzamība_ | Tur doku vienmēr ieslēgtu, liek pirmajai lietotnei to paslēpt vai tur to vienmēr paslēptu | _Izskats > Doks > Redzamība_ | `omarchy dock visibility always` |
| _Fons_ | Tur ikonas vienmēr _Glassy_ vai _Clear_ | _Izskats > Doks > Fons_ | `omarchy dock background glassy` |

Ja vien nenostati fonu, ikonas tukšā darbvietā stāv kailas, bet uz stiklaina plaukta, kas aizmiglo visu, kas aiz tām atrodas, tiklīdz darbvietā ir logs.

Lai izslēgtu doku, izmanto _Izskats > Doks > Redzamība > Atspējot_ vai `omarchy dock visibility off`. Tad tas iznāk tikai tad, kamēr logs ir minimizēts, lai vari to logu atgūt, ja vien joslā nav [logu saraksta vai izvēlņu joslas](09-the-top-bar.md#a-taskbar-or-a-menu-bar).

### Darbvirsmas ikonas

Darbvirsma sākotnēji ir kaila. _Izskats > Darbvirsmas ikonas_ novieto ikonas gar tās kreiso vai labo pusi tavam datoram, mājas mapei, dokumentiem, diskam, tīklam, pārlūkam, terminālim, iestatījumiem un atkritnei. Veic dubultklikšķi uz vienas, lai to atvērtu.

Lai būtu tikai dažas no tām, nosauc tās, kuras vēlies, secībā:

```bash
omarchy desktop icons left home documents trash
omarchy desktop icons off
```

### Logu grupēšana

Grupa ir vairāki logi, kas dala vienu flīzi, kā cilnes. Logus grupē ar `Super + G`. Kad esi grupā, katrs logs, ko palaid, kamēr tā ir aktīva, piederēs grupai. Starp šiem grupētajiem logiem vari pārvietoties ar `Super + Ctrl + Arrow Left/Right` vai `Super + Alt + 1/2/3/4`, lai dotos tieši uz grupētajiem logiem secībā.

Logu vari izņemt ārā no grupas ar `Super + Alt + G` vai izjaukt visu grupu, vēlreiz nospiežot `Super + G`. Visbeidzot, logus ārpus grupas vari pārvietot tajā ar `Super + Alt + Arrows`.

### Logu izcelšana

Logu vari izcelt ārā no tā darbvietas piešķīruma ar `Super + O`. Tas to piespraudīs kā peldošu logu, kas seko tev uz jebkuru darbvietu, uz kuru dodies. Lieliski der video atskaņotājiem un tamlīdzīgām lietām.

![Activity monitor, kas izcelts un peld virs diviem saflīzētiem logiem](images/navigation-popped-window.webp)

### Scratchpad darbvieta

Ir īpaša pilna izmēra scratchpad darbvieta, kas pārklāj jebkuru darbvietu, kurā pašlaik atrodies. Tam, kas tajā atrodas, piekļūsti ar `Super + S`, un logus tur novieto ar `Super + Alt + S`.

Tā labi der vadīklām vai terminālim, ar ko vēlies ātri mijiedarboties, neatstājot pašreizējo darbvietu.

### Quake konsole

Visbeidzot, ir pusaugstuma Quake konsole, kas nolaižas pār jebkuru darbvietu, kurā pašlaik atrodies. Pārslēdz to ar `Super + the key above Tab` (grave ASV izkārtojumos) un novieto tur logu ar `Super + Shift + the key above Tab`.

Pirmo reizi, kad tā atveras, tā palaiž termināli. Ja tā vietā tur labāk gribi savu noklusējuma [agent](32-ai.md), izvēlies to sadaļā _Iestatīšana > Tastatūra > Qconsole_. Datori, kas instalēti pirms šī iestatījuma pastāvēšanas, paliek pie agent, līdz to maini.

Kamēr konsolē ir viens logs, tā nolaižas kā centrēts panelis, nevis stiepjas pāri visam ekrānam. Novieto tajā otru lietotni, un tā atgriežas pilnā platumā, lai abām būtu vieta blakus.

Lai pārvietotu logu prom no scratchpad vai konsoles, nosūti to tieši uz citu darbvietu ar kaut ko līdzīgu `Super + Shift + 1`.

### Pie tā jāpierod!

Paiet kāds laiks, līdz pierodi šādi pārvietoties pa darbvirsmu, bet, kad būsi pieradis, būs grūti atgriezties pie tradicionālas ar peli vadāmas darbvirsmas pieredzes!
