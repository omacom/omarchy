# Ferestre și spații de lucru

Omarchy este un desktop cu placare: ferestrele se aranjează singure pentru a umple ecranul în loc să se suprapună, iar tu te deplasezi între ele și între spațiile de lucru (desktopuri virtuale) de la tastatură. Totul în Omarchy se întâmplă prin tastatură. _TOTUL!_

Când sistemul pornește prima dată, primești un spațiu de lucru gol, cu bara de sus și dockul, și poți face clic pe o aplicație din dock sau pe logo-ul Omarchy din bara de sus. Dar calea rapidă este să apeși `Super + Space` pentru a afișa meniul Omarchy, iar de aici poți face aproape orice.

![Un spațiu de lucru gol, cu bara de sus deasupra și dockul cu aplicații fixate dedesubt](images/navigation-dock.webp)

Dar meniul Omarchy nici măcar nu este gândit să fie modul principal de operare a sistemului în cea mai mare parte a timpului. Poți ajunge și mai rapid decât atât! Toate aplicațiile cele mai importante sunt legate direct de combinații de taste individuale. Pornești terminalul cu `Super + Return` și un browser cu `Super + Shift + Return`. Încearcă să le faci una după alta și vei vedea magia placării din Hyprland în acțiune:

![Un browser și un terminal placate unul lângă altul](images/navigation-browser-terminal.webp)

Apoi poți apăsa `Super + J` ca să le stivuiești unul peste altul în loc de unul lângă altul:

![Browserul stivuit peste terminal](images/navigation-stacked.webp)

Apasă `Super + J` din nou ca să le readuci în pozițiile unul lângă altul. Apoi încearcă `Super + Shift + Arrow Right` cât timp ești în browser, ca să schimbi ferestrele între ele.

Acum încearcă `Super + Shift + T` ca să pornești Activity Monitor. Acesta va apărea ca o fereastră plutitoare, cu o bară de titlu de care o poți trage și cu butoane pentru minimizare, maximizare, placare și închidere. Fiecare fereastră plutitoare primește una, oriunde s-ar afla. O poți placa folosind butonul ei de placare sau `Super + T` (și apasă din nou ca să o faci din nou plutitoare, deoarece o fereastră placată nu are bară de titlu). Acum apasă `Super + Shift + F` ca să deschizi managerul de fișiere. Vei avea o aranjare ordonată în patru direcții:

![Patru ferestre placate: browser, terminal, monitor de activitate și manager de fișiere](images/navigation-fourway-tiling.webp)

### Deplasarea

Acestea sunt combinațiile de taste pe care le vei folosi toată ziua. Lista completă este în [combinații de taste](10-hotkeys.md), iar `Super + K` o afișează pe ecran.

| Combinație de taste | Funcție |
| --- | --- |
| `Super + Arrow` | Mută focalizarea la fereastra în direcția respectivă. Cursorul se mută în centrul ei, iar la marginea unui ecran, focalizarea continuă spre monitorul din acea parte |
| `Super + Shift + Arrow` | Schimbă fereastra cu cea din direcția respectivă |
| `Super + 2` | Mergi la al doilea spațiu de lucru |
| `Super + Shift + 2` | Mută fereastra focalizată în al doilea spațiu de lucru (`Super + Shift + 1` o mută înapoi) |
| `Super + Shift + Alt + 2` | Mută fereastra focalizată în al doilea spațiu de lucru fără să comuți la el |
| `Super + W` sau `Super + Q` | Închide fereastra |
| `Ctrl + Alt + Delete` | Închide toate ferestrele |
| `Super + F` | Ecran complet |
| `Super + Alt + F` | Lățime completă, păstrând bara de sus |
| `Super + Ctrl + F` | Ecran complet în interiorul ferestrei (bun pentru YouTube!) |

Dacă ții apăsat `Super` și folosești mouse-ul pentru a face clic pe o fereastră, vei putea rearanja unde stă. Dacă ții apăsat `Super` și folosești butonul din dreapta al mouse-ului, poți redimensiona liber fereastra.

### Mai mult de un monitor

Cu mai mult de un monitor, fiecare monitor are propriile spații de lucru de la 1 la 10, iar bara de sus a fiecărui monitor arată propriile spații de lucru și pe cel pe care îl afișează.

- `Super + 2` merge la al doilea spațiu de lucru al monitorului pe care te afli.
- `Super + Tab` parcurge ciclic spațiile de lucru de pe monitorul pe care te afli.
- `Super + Shift + Ctrl + Arrows` mută fereastra pe care te afli pe monitorul din direcția respectivă, pe spațiul de lucru pe care îl afișează acesta.
- `Super + Shift + Alt + Arrows` mută spațiul de lucru pe care te afli pe monitorul din direcția respectivă, unde primește același număr dacă este liber.

Un monitor își păstrează spațiile de lucru când îl deconectezi: acestea se alătură celor ale altui ecran, numerotate după cele pe care le are deja, și revin la numerele lor vechi când monitorul se întoarce.

### Aspectul dwindle vs. aspectul scrolling

Aspectul implicit al Omarchy se numește dwindle. El păstrează toate ferestrele pe care le deschizi pe un singur spațiu de lucru vizibile în permanență, chiar dacă trebuie să le micșoreze.

![Aspectul dwindle cu trei ferestre care împart un spațiu de lucru](images/navigation-dwindle-layout.webp)

Dar poți alege și să transformi un spațiu de lucru în aspectul scrolling, unde ferestrele sunt aliniate una lângă alta, dincolo de marginea vizibilă a ecranului. Sau îl poți face floating, unde ferestrele se suprapun liber și le plasezi tu însuți.

![Aspectul scrolling cu două ferestre pe toată înălțimea și o notificare care spune că aspectul spațiului de lucru este setat la scrolling](images/navigation-scrolling-layout.webp)

Apăsarea `Super + L` transformă un singur spațiu de lucru în floating, apăsarea din nou îl transformă în scrolling, iar a treia apăsare îl readuce la dwindle. `Super + Alt + L` le parcurge în sens invers.

Bara de sus marchează spațiul de lucru pe care te afli cu aspectul său: un pătrat pentru dwindle, un triunghi pentru floating și un cerc pentru scrolling. Și clicul pe acel semn parcurge ciclic aspectul, la fel și tasta de afișare de pe laptopurile care au una.

Alegerea este per spațiu de lucru și rămâne. Așa că poți păstra spațiul de lucru 1 pe dwindle pentru navigare și spațiul de lucru 2 pe scrolling pentru cod, iar ele vor reveni așa după o repornire.

O fereastră care oricum plutește (una pe care ai scos-o cu `Super + T` sau o aplicație care se deschide întotdeauna plutitoare) continuă să plutească atunci când spațiul de lucru revine la placare.

### Aspectul implicit

Spațiile de lucru noi și oricare cărora nu le-ai dat un aspect propriu cu `Super + L` folosesc aspectul implicit. Alege-l din _Appearance > Workspace Layout_: Tiling, Floating sau Scrolling. `omarchy hyprland workspace layout default scrolling` îl setează dintr-un terminal.

Schimbarea aspectului implicit resetează la el fiecare spațiu de lucru fără ferestre, în timp ce unul cu ferestre pe el păstrează aspectul pe care îl are. O fereastră minimizată în dock contează în continuare ca o fereastră pe spațiul de lucru pe care l-a părăsit.

### Spații de lucru plutitoare

Un spațiu de lucru plutitor funcționează ca un desktop tradițional: ferestrele se suprapun, iar tu le muți și le dimensionezi singur. Fiecare fereastră primește o bară de titlu în culorile temei tale, cu butoane pentru minimizare, maximizare, placare și închidere.

![Un spațiu de lucru plutitor cu ferestre suprapuse, fiecare cu bară de titlu și butoane de minimizare, maximizare, placare și închidere](images/navigation-floating-workspace.webp)

- Fă clic pe o fereastră ca să o aduci în față.
- Redimensioneaz-o din orice margine sau colț.
- Fă dublu clic pe o bară de titlu ca să maximizezi fereastra păstrând bara de sus vizibilă și din nou ca să-i redai dimensiunea veche.
- `Super + M` minimizează și fereastra focalizată. O fereastră minimizată așteaptă în dock; fă clic pe aplicația ei ca să o aduci înapoi.

Chrome și alte browsere bazate pe Chromium primesc aceeași bară de titlu, deoarece Omarchy le setează să folosească bara de titlu a sistemului. Un browser pe care l-ai comutat înapoi la cadrul său propriu sare peste bara de titlu și folosește în schimb propriul antet; `Super + Alt + F` îl maximizează, iar `Super + M` îl minimizează.

### Dockul

Fiecare spațiu de lucru are un dock, cu aplicațiile tale fixate, tot ce rulează și un buton de aplicații care deschide o grilă cu fiecare aplicație. `Super + Alt + Space` și _Apps_ din meniul Omarchy deschid și ele acea grilă. Dockul rămâne vizibil cât timp un spațiu de lucru este gol, iar odată ce spațiul de lucru are o fereastră, el se ascunde până când pointerul ajunge la marginea lui. O fereastră pe ecran complet îl ascunde cu totul.

![Dockul afișat peste două ferestre placate, managerul de fișiere și Neovim](images/navigation-dock-windows.webp)

![Grila de aplicații cu un câmp de căutare și o pictogramă pentru fiecare aplicație instalată](images/navigation-apps-grid.webp)

| Fă asta | Ca să |
| --- | --- |
| Fă clic pe o aplicație | Deschide-o sau adu-i fereastra în față. Fă clic din nou ca să parcurgi ciclic ferestrele ei |
| Clic de mijloc pe o aplicație | Deschide o fereastră nouă |
| Clic dreapta pe o aplicație | Păstreaz-o în dock, scoate-o sau închide-o |
| Trage o pictogramă de-a lungul dockului | Mut-o. Tragerea unei aplicații care rulează printre celelalte o păstrează acolo |
| Trage butonul de aplicații spre altă margine a ecranului | Mută dockul acolo |
| Clic dreapta pe butonul de aplicații | Setează _Position_, _Layout_, _Visibility_ și _Background_ |
| Clic dreapta pe o aplicație din grilă sau apasă `Delete` | Dezinstaleaz-o |

Câteva aplicații răspund diferit la un clic. Files aduce înapoi doar o fereastră din spațiul de lucru pe care te afli și în rest deschide una nouă. Terminal și Agent pornesc întotdeauna altă fereastră, deși o fereastră minimizată revine prima. Aplicațiile pe care le păstrezi în dock sunt estompate cât timp nu rulează.

Meniul butonului de aplicații, _Appearance_ în meniul Omarchy și comenzile dintr-un terminal schimbă toate aceleași setări:

| Setare | Ce face | În meniul Omarchy | Dintr-un terminal |
| --- | --- | --- | --- |
| _Position_ | Alege marginea ecranului pe care stă dockul | _Appearance > Dock > Position_ | `omarchy dock position left` |
| _Layout_ | Setează [aspectul implicit](#the-default-layout) | _Appearance > Workspace Layout_ | `omarchy hyprland workspace layout default scrolling` |
| _Visibility_ | Păstrează dockul mereu vizibil, face ca prima aplicație să-l ascundă sau îl păstrează mereu ascuns | _Appearance > Dock > Visibility_ | `omarchy dock visibility always` |
| _Background_ | Păstrează pictogramele _Glassy_ sau _Clear_ întotdeauna | _Appearance > Dock > Background_ | `omarchy dock background glassy` |

Dacă nu setezi un fundal, pictogramele stau goale pe un spațiu de lucru gol și pe un raft sticlos care face neclar tot ce se află în spatele lor odată ce spațiul de lucru are o fereastră.

Ca să oprești dockul, folosește _Appearance > Dock > Visibility > Disable_ sau `omarchy dock visibility off`.

### Gruparea ferestrelor

Un grup reprezintă mai multe ferestre care împart o singură placă, ca niște file. Grupezi ferestrele folosind `Super + G`. Odată ce ești într-un grup, fiecare fereastră pe care o pornești cât timp acesta este activ va aparține grupului. Te poți deplasa între aceste ferestre grupate folosind `Super + Ctrl + Arrow Left/Right` sau `Super + Alt + 1/2/3/4` ca să mergi direct la ferestrele grupate, în ordine.

Poți muta o fereastră în afara grupării cu `Super + Alt + G` sau poți desface întregul grup apăsând din nou `Super + G`. În cele din urmă, poți muta ferestre din afara grupului în el cu `Super + Alt + Arrows`.

### Detașarea ferestrelor

Poți detașa o fereastră din alocarea spațiului ei de lucru cu `Super + O`. Asta o va fixa ca fereastră plutitoare care te urmărește pe orice spațiu de lucru mergi. Excelent pentru playere video și altele asemenea.

![Monitorul de activitate detașat și plutind deasupra a două ferestre placate](images/navigation-popped-window.webp)

### Spațiul de lucru scratchpad

Există un spațiu de lucru scratchpad special, pe tot ecranul, care se suprapune peste spațiul de lucru pe care te afli în prezent. Accesezi ce este pe el folosind `Super + S` și plasezi ferestre acolo folosind `Super + Alt + S`.

Funcționează bine pentru controale sau un terminal cu care vrei să interacționezi rapid fără să părăsești spațiul de lucru curent.

### Consola Quake

În cele din urmă, există o consolă Quake pe jumătate de înălțime care coboară peste spațiul de lucru pe care te afli în prezent. Comut-o cu `Super + the key above Tab` (grave pe layouturile US) și plasează o fereastră acolo folosind `Super + Shift + the key above Tab`.

Prima dată când se deschide, pornește [agentul](32-ai.md) tău implicit sau îți cere să alegi unul dacă nu ai ales încă unul. Cât timp consola ține o singură fereastră, ea coboară ca un panou centrat în loc să acopere ecranul. Pune o a doua aplicație pe ea și revine la lățimea completă, astfel încât cele două să aibă loc să stea una lângă alta.

Ca să muți o fereastră de pe scratchpad sau de pe consolă, trimite-o direct în alt spațiu de lucru cu ceva de genul `Super + Shift + 1`.

### Îți ia ceva timp să te obișnuiești!

Îți ia puțin timp să te obișnuiești să navighezi pe desktopul tău în acest fel, dar odată ce o faci, îți va fi greu să te întorci la o experiență tradițională de desktop condusă cu mouse-ul!
