# Ja pārnākat no Mac vai Windows

Ja esat gadiem ilgi pavadījis laiku ar macOS vai Windows, jūsu pirksti zina simtiem lietu, ko jūsu smadzenes ir aizmirsušas, ka vispār ir iemācījušās. Šī nodaļa ir tulkošanas slānis: kurp šie instinkti ved Omarchy. Pašas funkcijas ir sīki aprakstītas citur. Šī ir tikai karte.

### Super ir visa centrā

Visa muskuļu atmiņa, ko esat izveidojis ap Cmd vai Windows taustiņu, pāriet uz vienu taustiņu: Super. Tas ir Windows taustiņš uz PC tastatūras, un tas ir enkurs gandrīz katram karstajam taustiņam Omarchy.

Jūsu Spotlight vai Raycast vai Start izvēlnes reflekss kļūst par `Super + Space`. Tas atver Omarchy izvēlni, kas palaiž lietotnes, maina iestatījumus, instalē programmatūru, tver ekrānu un dara gandrīz visu pārējo. Sāciet rakstīt, lai filtrētu. `Super + Alt + Space` parāda visas lietotnes vienā režģī, tāpat kā Launchpad. Skatiet [logi un darbvietas](08-navigation.md).

### Nav darbvirsmas ikonu, un doks netraucē

Nav ikonu, ko kārtot uz darbvirsmas. Doks ir, bet tas paslēpjas, tiklīdz darbvietā ir logs, līdz jūs pastumjat rādītāju līdz tā ekrāna malai (apakšējai, ja vien jūs to nepārvietojat). Skatiet [doks](08-navigation.md#the-dock).

Lietotnes startē no karstā taustiņa vai no izvēlnes: `Super + Return` terminālim, `Super + Shift + Return` pārlūkam un `Super + K` sarakstam ar visu, kas ir piesaistīts.

Vienīgā pastāvīgā saskarnes daļa ir [augšējā josla](09-the-top-bar.md), kas aptver to, ko iepriekš jūsu labā darīja izvēlņu josla, sistēmas tekne un Notification Center. Gandrīz katrs logrīks uz tās kaut ko dara ar kreiso, labo un vidējo klikšķi.

### Logi novietojas paši

Lielākā domāšanas maiņa: jūs nevelkat logus apkārt un nepiespiežat tos pie ekrāna pusēm. Atveriet logu, un tas aizņem visu ekrānu. Atveriet otru, un tie to sadala. Jūs nekad nevelkat laukā logu no apakšas citam, jo logi nepārklājas.

Kad jums patiešām vajag peldošu logu, `Super + T` pārslēdz aktīvo logu ārā no mozaīkas (un atpakaļ). Bet vispirms dodiet mozaīkai īstu iespēju. Tā ir visas lietas sirds. [Logi un darbvietas](08-navigation.md) jūs caur to izved.

Darbvietas šķitīs pazīstamas: tās ir macOS Spaces vai Windows virtuālās darbvirsmas, izņemot to, ka jūs tās tiešām izmantosit, jo `Super + 1/2/3/4` pārlec tieši uz vienu un `Super + Shift + 1/2/3/4` nosūta aktīvo logu turp. Nekādas animācijas aizkaves, tikai tūlītēji lēcieni. Tas nozīmē, ka jums varbūt pat nevajadzēs vairākus monitorus, ja iepriekš bijāt pie tā pieradis.

### Kopēšana un ielīmēšana vienkārši strādā

Mac datorā jums visur bija Cmd + C. Windows datorā jums visur bija Ctrl + C, izņemot termināli, kur tas nogalina jūsu programmu. Omarchy dod jums `Super + C`, `Super + X` un `Super + V`, un tie strādā visur, arī terminālī. Nav jāiemācās atsevišķs reflekss čaulai.

Windows ļaudis: jūsu Win + V starpliktuves vēsture dzīvo uz `Super + Ctrl + V`, un tā glabā attēlus tikpat labi kā tekstu. Skatiet [starpliktuve](11-unified-clipboard-history.md).

### Tulkošanas tabula

| Pēc kā jūs sniedzaties | Omarchy |
| ------------- | ---------- |
| Spotlight / Raycast / Start menu | `Super + Space`, Omarchy izvēlne |
| AirDrop | LocalSend, ar `Super + Ctrl + S`. Skatiet [darbvirsmas lietotnes](20-guis.md#localsend) |
| Cmd + Shift + 4 / Win + Shift + S | `Super + Ctrl + Alt + C` vai `Print Screen`. Skatiet [ekrānuzņēmumi un ierakstīšana](14-screenshots-recording.md) |
| Kopīgot ekrānu zvana laikā | Sāciet to no zvana, pēc tam izvēlieties ekrānu, logu vai reģionu. Skatiet [ekrāna kopīgošana](14-screenshots-recording.md#sharing-your-screen-in-a-call) |
| Printers & Scanners | _Print Settings_ lietotņu režģī (`Super + Alt + Space`). Skatiet [kā pievienot printeri?](51-faq.md#how-do-i-add-a-printer) |
| Notification Center | Paziņojumu vēsture uz `Super + Shift + Alt + ,` |
| Time Machine (sistēmai) | Automātiski [sistēmas momentuzņēmumi](48-system-snapshots.md) pie katras atjaunināšanas |
| App Store / instalētāja lejupielāde | _Install_ izvēlnē vai `omarchy pkg add`. Skatiet [citas pakotnes](17-other-packages.md) |
| System Settings / Control Panel | _Setup_ izvēlnē, kas rediģē vienkāršus konfigurācijas failus. Skatiet [dotfiles](44-dotfiles.md) |
| Finder / File Explorer | Files, uz `Super + Shift + F`. Skatiet [darbvirsmas lietotnes](20-guis.md#files) |
| Safari / Edge | Google Chrome uz `Super + Shift + Return`; izvēlieties citu sadaļā _Setup > Defaults > Browser_. Skatiet [pārlūki](18-browsers.md) |
| Preview / Photos | Omaview attēliem, video un mūzikai, Document Viewer PDF failiem. Skatiet [darbvirsmas lietotnes](20-guis.md#omaview) |
| TextEdit / Notepad | Plain, uz `Super + Shift + N`; izvēlieties citu sadaļā _Setup > Defaults > Editor_ |

### Dažas lietas tiešām ir citādas

Daudzi iestatījumi dzīvo teksta failos, ko jūs rediģējat, nevis paneļos, kuros klikšķināt cauri. Tas izklausās primitīvi, līdz jūs aptverat, ka tas nozīmē, ka katru pielāgojumu var redzēt, nokopēt uz jūsu nākamo datoru un likt versiju kontrolē. _Setup_ izvēlne jūs iemet tieši pareizajā failā un restartē visu, kas jārestartē, kad esat pabeidzis.

Atjauninājumi nāk caur vienu komandu, _Update > Omarchy_, kas atjaunina pašu Omarchy un katru pakotni sistēmā, pirms tam izveidojot momentuzņēmumu. Nekādi atsevišķu lietotņu atjauninātāji, kas jūs kaitina nejaušos brīžos. Skatiet [atjauninājumi](47-updates.md).

Programmatūra nāk no pakotņu pārvaldnieka, nevis no lejupielādētiem instalētājiem. Skatiet [citas pakotnes](17-other-packages.md).

Un, kad jūs aizverat logu, lietotne tiešām aizveras. Nav macOS limbo, kur programma turpina darboties bez logiem. `Super + W` (vai `Super + Q`, ja tā ir pirkstu atmiņa, ar kuru jūs ieradāties) nozīmē, ka tās vairs nav.

### Uz Mac aparatūras

Omarchy labi darbojas Intel Mac datoros un M1, M2 un M3 Mac datoros ar Omarchy for Apple Silicon. Skatiet [Mac atbalsts](05-mac-support.md). Un tastatūra ir jums laipna: Omarchy neko nepārsaista, un Linux Command taustiņu uzskata par Super, tāpēc Super atrodas tieši tur, kur vienmēr bija Cmd. Jūsu īkšķis pārcelšanos nepamanīs.

### Dodiet tam divas nedēļas

Instinkti pārnesas ātrāk, nekā jūs domātu. Vienreiz pārskrieniet pāri [karstie taustiņi](10-hotkeys.md) nodaļai, un ikreiz, kad jums izkrīt no galvas kāda piesaiste, nospiediet `Super + K`. Tas jums parāda tās visas. Tas ir vienīgais karstais taustiņš, kas jums tiešām jāiegaumē.
