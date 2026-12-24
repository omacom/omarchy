# Ferestre și spații de lucru

Omarchy este un desktop cu aranjare în mozaic: ferestrele se aranjează singure ca să umple ecranul, în loc să se suprapună, iar tu te muți între ele și între spațiile de lucru (desktopuri virtuale) de la tastatură. Totul în Omarchy se face de la tastatură. _TOTUL!_

Când sistemul pornește prima dată, primești un spațiu de lucru gol, cu bara de sus și dock-ul, și poți face clic pe o aplicație din dock sau pe logo-ul Omarchy din bara de sus. Dar calea rapidă este să apeși `Super + Space` ca să deschizi meniul Omarchy, iar de aici poți face aproape orice.

![Un spațiu de lucru gol, cu bara de sus deasupra și dock-ul cu aplicații fixate dedesubt](images/navigation-dock.webp)

Dar meniul Omarchy nici măcar nu este gândit ca modalitatea principală de a folosi sistemul în cea mai mare parte a timpului. Poți fi și mai rapid de atât! Toate aplicațiile cele mai importante sunt legate direct de comenzi rapide individuale. Pornești terminalul cu `Super + Return` și un browser cu `Super + Shift + Return`. Încearcă să le faci una după alta și vei vedea magia aranjării în mozaic din Hyprland în acțiune:

![Un browser și un terminal așezate alăturat, în mozaic](images/navigation-browser-terminal.webp)

Apoi poți apăsa `Super + J` ca să le suprapui una peste alta, în loc să stea una lângă alta:

![Browserul suprapus peste terminal](images/navigation-stacked.webp)

Apasă din nou `Super + J` ca să le readuci în pozițiile alăturate. Apoi încearcă `Super + Shift + Arrow Right` cât ești în browser, ca să schimbi ferestrele între ele.

Acum încearcă `Super + Shift + T` ca să pornești Activity Monitor. Va apărea ca o fereastră plutitoare, cu o bară de titlu de care o poți trage și cu butoane pentru a o minimiza, maximiza, a o aranja în mozaic și a o închide. Fiecare fereastră plutitoare primește una, oriunde s-ar afla. O poți aranja în mozaic folosind butonul ei de aranjare sau `Super + T` (și apeși din nou ca să o faci iarăși plutitoare, pentru că o fereastră aranjată în mozaic nu are bară de titlu). Acum apasă `Super + Shift + F` ca să deschizi managerul de fișiere. Vei avea o configurație îngrijită în patru:

![Patru ferestre aranjate în mozaic: browser, terminal, Activity Monitor și manager de fișiere](images/navigation-fourway-tiling.webp)

### Deplasarea

Acestea sunt comenzile rapide pe care le vei folosi toată ziua. Lista completă se află în [comenzi rapide](10-hotkeys.md), iar `Super + K` o arată pe ecran.

| Comandă rapidă | Funcție |
| --- | --- |
| `Super + Arrow` | Mută focalizarea la fereastra din direcția respectivă. Cursorul se mută în centrul ei, iar la marginea unui ecran focalizarea continuă pe monitorul din partea respectivă |
| `Super + Shift + Arrow` | Schimbă fereastra cu cea din direcția respectivă |
| `Super + 2` | Mergi la al doilea spațiu de lucru |
| `Super + Shift + 2` | Mută fereastra focalizată în al doilea spațiu de lucru (`Super + Shift + 1` o mută înapoi) |
| `Super + Shift + Alt + 2` | Mută fereastra focalizată în al doilea spațiu de lucru fără să comuți la el |
| `Super + W` sau `Super + Q` | Închide fereastra |
| `Ctrl + Alt + Delete` | Închide toate ferestrele |
| `Super + F` | Ecran complet |
| `Super + Alt + F` | Lățime completă, păstrând bara de sus |
| `Super + Ctrl + F` | Ecran complet în interiorul ferestrei (bun pentru YouTube!) |

Dacă ții apăsat `Super` și folosești mouse-ul ca să faci clic pe o fereastră, vei putea rearanja unde stă. Dacă ții apăsat `Super` și folosești butonul din dreapta al mouse-ului, poți redimensiona liber fereastra.

### Mai mult de un monitor

Cu mai mult de un monitor, fiecare monitor are propriile spații de lucru de la 1 la 10, iar bara de sus a fiecărui monitor arată spațiile sale de lucru și pe cel pe care îl afișează.

- `Super + 2` merge la al doilea spațiu de lucru al monitorului pe care te afli.
- `Super + Tab` parcurge ciclic spațiile de lucru de pe monitorul pe care te afli.
- `Super + Shift + Ctrl + Arrows` mută fereastra pe care te afli pe monitorul din direcția respectivă, pe spațiul de lucru pe care îl afișează acesta.
- `Super + Shift + Alt + Arrows` mută spațiul de lucru pe care te afli pe monitorul din direcția respectivă, unde primește același număr dacă este liber.

Un monitor își păstrează spațiile de lucru când îl deconectezi: ele se alătură celor ale altui ecran, numerotate după cele pe care le are deja, și revin la numerele lor vechi când monitorul se întoarce.

### Aspect dwindle vs. aspect cu derulare

Aspectul implicit al Omarchy se numește dwindle. El păstrează toate ferestrele pe care le deschizi pe un singur spațiu de lucru vizibile tot timpul, chiar dacă trebuie să le micșoreze.

![Aspectul dwindle, cu trei ferestre care împart un spațiu de lucru](images/navigation-dwindle-layout.webp)

Dar poți alege și să transformi un spațiu de lucru în aspectul cu derulare, unde ferestrele sunt aliniate una lângă alta, dincolo de marginea vizibilă a ecranului. Sau îl poți face plutitor, unde ferestrele se suprapun liber și le așezi tu însuți.

![Aspectul cu derulare, cu două ferestre pe toată înălțimea și un anunț că aspectul spațiului de lucru este setat la derulare](images/navigation-scrolling-layout.webp)

Apăsarea `Super + L` transformă un singur spațiu de lucru în plutitor, apăsarea din nou îl transformă în aspect cu derulare, iar a treia apăsare îl readuce la dwindle. `Super + Alt + L` le parcurge în sens invers.

Bara de sus marchează spațiul de lucru pe care te afli cu aspectul său: un pătrat pentru dwindle, un triunghi pentru plutitor și un cerc pentru derulare. Și dacă faci clic pe acel semn se parcurge ciclic aspectul, la fel și cu tasta de afișare de pe laptopurile care au una.

Alegerea este per spațiu de lucru și rămâne. Așa că poți păstra spațiul de lucru 1 pe dwindle pentru navigare și spațiul de lucru 2 pe derulare pentru cod, iar ele vor reveni așa după o repornire.

O fereastră care plutește oricum (una pe care ai desprins-o cu `Super + T` sau o aplicație care se deschide întotdeauna plutitoare) rămâne plutitoare când spațiul de lucru revine la aranjarea în mozaic.

### Aspectul implicit

Spațiile de lucru noi și oricare cărora nu le-ai dat un aspect propriu cu `Super + L` folosesc aspectul implicit. Alege-l din _Aspect > Aspect spațiu de lucru_: Aranjare în mozaic, Plutitor sau Derulare. `omarchy hyprland workspace layout default scrolling` îl setează dintr-un terminal.

Schimbarea aspectului implicit resetează la el fiecare spațiu de lucru fără ferestre, în timp ce unul cu ferestre pe el păstrează aspectul pe care îl are. O fereastră minimizată în dock contează în continuare ca o fereastră pe spațiul de lucru din care a plecat.

### Spații de lucru plutitoare

Un spațiu de lucru plutitor funcționează ca un desktop tradițional: ferestrele se suprapun, iar tu le muți și le dimensionezi singur. Fiecare fereastră primește o bară de titlu în culorile temei tale, cu butoane pentru minimizare, maximizare, aranjare în mozaic și închidere.

![Un spațiu de lucru plutitor, cu ferestre suprapuse, fiecare cu o bară de titlu și butoane de minimizare, maximizare, aranjare în mozaic și închidere](images/navigation-floating-workspace.webp)

- Fă clic pe o fereastră ca să o aduci în față.
- Redimensioneaz-o din orice margine sau colț.
- Fă dublu clic pe o bară de titlu ca să maximizezi fereastra păstrând bara de sus la vedere și din nou ca să-i redai dimensiunea veche.
- Și `Super + M` minimizează fereastra focalizată. O fereastră minimizată așteaptă în dock; fă clic pe aplicația ei ca să o aduci înapoi.

Chrome și alte browsere bazate pe Chromium primesc aceeași bară de titlu, pentru că Omarchy le setează să folosească bara de titlu a sistemului. Un browser pe care l-ai comutat înapoi la cadrul său propriu sare peste bara de titlu și folosește în schimb propriul antet; `Super + Alt + F` îl maximizează, iar `Super + M` îl minimizează.

### Dock-ul

Fiecare spațiu de lucru are un dock, cu aplicațiile tale fixate, tot ce rulează și un buton de aplicații care deschide o grilă cu fiecare aplicație. Și `Super + Alt + Space` și _Aplicații_ din meniul Omarchy deschid și ele acea grilă. Dock-ul rămâne vizibil cât timp un spațiu de lucru este gol, iar odată ce spațiul de lucru are o fereastră, el se ascunde până când pointerul ajunge la marginea lui. O fereastră pe ecran complet îl ascunde cu totul.

![Dock-ul afișat peste două ferestre aranjate în mozaic, managerul de fișiere și Neovim](images/navigation-dock-windows.webp)

![Grila de aplicații, cu un câmp de căutare și o pictogramă pentru fiecare aplicație instalată](images/navigation-apps-grid.webp)

| Faci asta | Ca să |
| --- | --- |
| Fă clic pe o aplicație | Deschide-o sau adu-i fereastra în față. Fă clic din nou ca să parcurgi ciclic ferestrele ei |
| Fă clic cu butonul din mijloc pe o aplicație | Deschide o fereastră nouă |
| Fă clic dreapta pe o aplicație | Păstreaz-o în dock, scoate-o de acolo sau închide-o |
| Trage o pictogramă de-a lungul dock-ului | Mut-o. Dacă tragi o aplicație care rulează printre celelalte, o păstrezi acolo |
| Trage butonul de aplicații spre altă margine a ecranului | Mută dock-ul acolo |
| Fă clic dreapta pe butonul de aplicații | Setează _Poziție_, _Aspect_, _Vizibilitate_ și _Fundal_ |
| Fă clic dreapta pe o aplicație din grilă sau apasă `Delete` | Dezinstaleaz-o |

Câteva aplicații răspund diferit la un clic. Files aduce înapoi doar o fereastră din spațiul de lucru pe care te afli și, în rest, deschide una nouă. Terminal și Agent pornesc întotdeauna altă fereastră, deși o fereastră minimizată revine prima. Aplicațiile pe care le păstrezi în dock sunt estompate cât timp nu rulează.

Meniul butonului de aplicații, _Aspect_ din meniul Omarchy și comenzile dintr-un terminal schimbă toate aceleași setări:

| Setare | Ce face | În meniul Omarchy | Dintr-un terminal |
| --- | --- | --- | --- |
| _Poziție_ | Alege marginea ecranului pe care stă dock-ul | _Aspect > Dock > Poziție dock_ | `omarchy dock position left` |
| _Aspect_ | Stabilește [aspectul implicit](#the-default-layout) | _Aspect > Aspect spațiu de lucru_ | `omarchy hyprland workspace layout default scrolling` |
| _Vizibilitate_ | Menține dock-ul mereu vizibil, face ca prima aplicație să-l ascundă sau îl menține mereu ascuns | _Aspect > Dock > Vizibilitate dock_ | `omarchy dock visibility always` |
| _Fundal_ | Menține pictogramele _Sticloase_ sau _Transparente_ mereu | _Aspect > Dock > Fundal dock_ | `omarchy dock background glassy` |

Dacă nu setezi un fundal, pictogramele stau goale pe un spațiu de lucru gol, iar pe un suport sticlos care încețoșează tot ce se află în spatele lor odată ce spațiul de lucru are o fereastră.

Ca să oprești dock-ul, folosește _Aspect > Dock > Vizibilitate dock > Dezactivează dock-ul_ sau `omarchy dock visibility off`.

### Gruparea ferestrelor

Un grup este format din mai multe ferestre care împart aceeași casetă din mozaic, ca niște file. Grupezi ferestrele folosind `Super + G`. Odată ce ești într-un grup, fiecare fereastră pe care o pornești cât timp acela este activ va aparține grupului. Te poți muta între aceste ferestre grupate folosind `Super + Ctrl + Arrow Left/Right` sau `Super + Alt + 1/2/3/4` ca să mergi direct la ferestrele grupate, în ordine.

Poți muta o fereastră în afara grupării cu `Super + Alt + G` sau poți desface întregul grup apăsând din nou `Super + G`. În cele din urmă, poți muta ferestre din afara grupului în el cu `Super + Alt + Arrows`.

### Desprinderea ferestrelor

Poți desprinde o fereastră din alocarea spațiului ei de lucru cu `Super + O`. Asta o va fixa ca fereastră plutitoare care te urmează pe orice spațiu de lucru mergi. Excelent pentru playere video și altele asemenea.

![Activity Monitor desprins și plutind deasupra a două ferestre aranjate în mozaic](images/navigation-popped-window.webp)

### Spațiul de lucru scratchpad

Există un spațiu de lucru scratchpad special, de dimensiune completă, care se suprapune peste orice spațiu de lucru pe care te afli în prezent. Accesezi ce se află pe el folosind `Super + S` și plasezi ferestre acolo folosind `Super + Alt + S`.

Funcționează bine pentru comenzi sau un terminal cu care vrei să interacționezi rapid, fără să părăsești spațiul de lucru curent.

### Consola Quake

În sfârșit, există o consolă Quake de jumătate de înălțime, care coboară peste orice spațiu de lucru pe care te afli în prezent. O comuți cu `Super + the key above Tab` (accent grav pe aspectele de tastatură US) și plasezi o fereastră acolo folosind `Super + Shift + the key above Tab`.

Prima dată când se deschide, pornește [agentul](32-ai.md) tău implicit sau îți cere să alegi unul dacă nu ai ales încă unul. Cât timp consola conține o singură fereastră, ea coboară ca un panou centrat, în loc să se întindă pe tot ecranul. Pune o a doua aplicație pe ea și revine la lățimea completă, ca cele două să aibă loc să stea una lângă alta.

Ca să muți o fereastră de pe scratchpad sau de pe consolă, trimite-o direct într-alt spațiu de lucru cu ceva de genul `Super + Shift + 1`.

### Cere puțin să te obișnuiești!

Durează puțin până te obișnuiești să navighezi pe desktop în felul acesta, dar odată ce o faci, îți va fi greu să te întorci la o experiență tradițională de desktop, condusă cu mouse-ul!
