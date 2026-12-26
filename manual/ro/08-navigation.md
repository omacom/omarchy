# Ferestre & spații de lucru

Omarchy e un desktop cu dispunere în mozaic: ferestrele se aranjează singure ca să umple ecranul, în loc să se suprapună, iar tu te miști între ele, și între spațiile de lucru (desktopuri virtuale), de la tastatură. Totul în Omarchy se întâmplă prin tastatură. _TOTUL!_

Când sistemul pornește prima dată, primești un spațiu de lucru gol, cu bara de sus și dock-ul, și poți da clic pe o aplicație din dock sau pe logo-ul Omarchy din bara de sus. Dar calea rapidă e să apeși `Super + Space` ca să deschizi meniul Omarchy, iar de aici poți face aproape orice.

![Un spațiu de lucru gol, cu bara de sus deasupra și dock-ul cu aplicații fixate dedesubt](images/navigation-dock.webp)

Dar meniul Omarchy nici măcar nu e gândit ca modalitatea principală de a folosi sistemul în cea mai mare parte a timpului. Poți și mai repede decât atât! Toate aplicațiile cele mai importante sunt legate direct de taste rapide individuale. Pornești terminalul cu `Super + Return` și un browser cu `Super + Shift + Return`. Încearcă să le faci una după alta și vei vedea magia dispunerii în mozaic din Hyprland în acțiune:

![Un browser și un terminal dispuse în mozaic unul lângă altul](images/navigation-browser-terminal.webp)

Apoi poți apăsa `Super + J` ca să le stivuiești una peste alta, în loc de una lângă alta:

![Browserul stivuit peste terminal](images/navigation-stacked.webp)

Apasă `Super + J` din nou ca să le readuci în pozițiile una lângă alta. Apoi încearcă `Super + Shift + Arrow Right` cât ești în browser, ca să schimbi ferestrele între ele.

Acum încearcă `Super + Shift + T` ca să pornești Activity Monitor. Va apărea ca o fereastră plutitoare, cu o bară de titlu de care o poți trage și cu butoane pentru minimizare, maximizare, dispunere în mozaic și închidere. Fiecare fereastră plutitoare primește una, oriunde s-ar afla. O poți dispune în mozaic folosind butonul ei de dispunere în mozaic sau `Super + T` (și apasă din nou ca să o faci plutitoare la loc, pentru că o fereastră dispusă în mozaic nu are bară de titlu). Acum apasă `Super + Shift + F` ca să deschizi managerul de fișiere. Vei avea o configurație frumoasă în patru:

![Patru ferestre dispuse în mozaic: browser, terminal, activity monitor și manager de fișiere](images/navigation-fourway-tiling.webp)

### Deplasarea

Acestea sunt tastele rapide pe care le vei folosi toată ziua. Lista completă e în [taste rapide](10-hotkeys.md), iar `Super + K` o arată pe ecran.

| Tastă rapidă | Funcție |
| --- | --- |
| `Super + Arrow` | Mută focalizarea la fereastra în direcția aceea. Cursorul se mișcă în centrul ei, iar la marginea unui ecran, focalizarea continuă pe monitorul din partea aceea |
| `Super + Shift + Arrow` | Schimbă fereastra cu cea în direcția aceea |
| `Super + 2` | Mergi la al doilea spațiu de lucru |
| `Super + Shift + 2` | Mută fereastra focalizată la al doilea spațiu de lucru (`Super + Shift + 1` o mută înapoi) |
| `Super + Shift + Alt + 2` | Mută fereastra focalizată la al doilea spațiu de lucru fără să comuți la el |
| `Super + W` sau `Super + Q` | Închide fereastra |
| `Ctrl + Alt + Delete` | Închide toate ferestrele |
| `Super + F` | Ecran complet |
| `Super + Alt + F` | Lățime completă, păstrând bara de sus |
| `Super + Ctrl + F` | Ecran complet în interiorul ferestrei (bun pentru YouTube!) |

Dacă ții apăsat `Super` și folosești mouse-ul ca să dai clic pe o fereastră, vei putea rearanja unde stă. Dacă ții apăsat `Super` și folosești butonul din dreapta al mouse-ului, poți redimensiona fereastra liber.

### Mai mult de un monitor

Cu mai mult de un monitor, fiecare monitor are propriile spații de lucru de la 1 la 10, iar bara de sus a fiecărui monitor arată spațiile lui de lucru și pe cel pe care îl afișează.

- `Super + 2` merge la al doilea spațiu de lucru al monitorului pe care ești.
- `Super + Tab` trece ciclic prin spațiile de lucru de pe monitorul pe care ești.
- `Super + Shift + Ctrl + Arrows` mută fereastra pe care ești pe monitorul în direcția aceea, pe spațiul de lucru pe care îl afișează acesta.
- `Super + Shift + Alt + Arrows` mută spațiul de lucru pe care ești pe monitorul în direcția aceea, unde ia același număr dacă e liber.

Un monitor își păstrează spațiile de lucru când îl deconectezi: acestea se alătură altui ecran, numerotate după cele pe care le are deja, și revin sub numerele lor vechi când monitorul se întoarce.

### Aspectul dwindle vs. aspectul derulant

Aspectul implicit al Omarchy se numește dwindle. Păstrează toate ferestrele pe care le deschizi pe un singur spațiu de lucru vizibile în permanență, chiar dacă trebuie să le micșoreze.

![Aspectul dwindle cu trei ferestre care împart un spațiu de lucru](images/navigation-dwindle-layout.webp)

Dar poți alege și să transformi un spațiu de lucru în aspectul derulant, unde ferestrele sunt aliniate una lângă alta, dincolo de marginea vizibilă a ecranului. Sau îl poți face plutitor, unde ferestrele se suprapun liber și le așezi tu însuți.

![Aspectul derulant cu două ferestre pe toată înălțimea și o notificare că aspectul spațiului de lucru e setat pe derulant](images/navigation-scrolling-layout.webp)

Apăsarea `Super + L` face un singur spațiu de lucru plutitor, apăsarea din nou îl face derulant, iar a treia apăsare îl readuce la dwindle. `Super + Alt + L` trece prin ele în sens invers.

Bara de sus marchează spațiul de lucru pe care ești cu aspectul lui: un pătrat pentru dwindle, un triunghi pentru plutitor și un cerc pentru derulant. Un clic pe acel semn trece și el ciclic prin aspecte, la fel și tasta de afișare de pe laptopurile care au una.

Alegerea e per spațiu de lucru și rămâne. Așa că poți păstra spațiul de lucru 1 pe dwindle pentru navigare și spațiul de lucru 2 pe derulant pentru cod, iar ele vor reveni așa după o repornire.

O fereastră care plutește oricum (una pe care ai scos-o cu `Super + T` sau o aplicație care se deschide întotdeauna plutitoare) rămâne plutitoare când spațiul de lucru revine la dispunerea în mozaic.

### Aspectul implicit

Spațiile de lucru noi, și oricare cărora nu le-ai dat un aspect propriu cu `Super + L`, folosesc aspectul implicit. Alege-l sub _Aspect > Aspect spațiu de lucru_: Dispunere în mozaic, Plutitor sau Derulant. `omarchy hyprland workspace layout default scrolling` îl setează dintr-un terminal.

Schimbarea aspectului implicit resetează la el fiecare spațiu de lucru fără ferestre, în timp ce unul cu ferestre pe el păstrează aspectul pe care îl are. O fereastră minimizată în dock contează în continuare ca o fereastră pe spațiul de lucru pe care l-a părăsit.

### Spații de lucru plutitoare

Un spațiu de lucru plutitor funcționează ca un desktop tradițional: ferestrele se suprapun, iar tu le muți și le dimensionezi singur. Fiecare fereastră primește o bară de titlu în culorile temei tale, cu butoane pentru minimizare, maximizare, dispunere în mozaic și închidere.

![Un spațiu de lucru plutitor cu ferestre suprapuse, fiecare cu bară de titlu și butoane de minimizare, maximizare, dispunere în mozaic și închidere](images/navigation-floating-workspace.webp)

- Dă clic pe o fereastră ca să o aduci în față.
- Redimensioneaz-o de pe orice margine sau colț.
- Dă dublu clic pe o bară de titlu ca să maximizezi fereastra păstrând bara de sus vizibilă, și din nou ca să-i redai dimensiunea veche.
- `Super + M` minimizează și fereastra focalizată. O fereastră minimizată așteaptă în dock; dă clic pe aplicația ei ca să o aduci înapoi.

Chrome și alte browsere bazate pe Chromium primesc aceeași bară de titlu, pentru că Omarchy le setează să folosească bara de titlu a sistemului. Un browser pe care l-ai comutat înapoi la cadrul lui propriu sare peste bara de titlu și folosește în schimb propriul antet; `Super + Alt + F` îl maximizează, iar `Super + M` îl minimizează.

### Dock-ul

Fiecare spațiu de lucru are un dock, cu aplicațiile tale fixate, tot ce rulează și un buton de aplicații care deschide o grilă cu fiecare aplicație. `Super + Alt + Space` și _Aplicații_ din meniul Omarchy deschid și ele grila aceea. Dock-ul rămâne afară cât timp un spațiu de lucru e gol, iar odată ce spațiul de lucru are o fereastră, se ascunde până când indicatorul ajunge la marginea lui. O fereastră pe tot ecranul îl ascunde cu totul.

![Dock-ul afișat peste două ferestre dispuse în mozaic, managerul de fișiere și Neovim](images/navigation-dock-windows.webp)

![Grila de aplicații cu un câmp de căutare și o pictogramă pentru fiecare aplicație instalată](images/navigation-apps-grid.webp)

| Fă asta | Ca să |
| --- | --- |
| Dă clic pe o aplicație | O deschizi sau îi aduci fereastra în față. Dă clic din nou ca să treci ciclic prin ferestrele ei |
| Dă clic mijlociu pe o aplicație | Deschizi o fereastră nouă |
| Dă clic dreapta pe o aplicație | O păstrezi în dock, o scoți de acolo sau o închizi |
| Trage o pictogramă de-a lungul dock-ului | O muți. Tragerea unei aplicații care rulează printre celelalte o păstrează acolo |
| Trage butonul de aplicații spre altă margine a ecranului | Muți dock-ul acolo |
| Dă clic dreapta pe butonul de aplicații | Setezi _Poziție_, _Aspect_, _Vizibilitate_ și _Fundal_ |
| Dă clic dreapta pe o aplicație din grilă sau apasă `Delete` | O dezinstalezi |

Câteva aplicații răspund diferit la un clic. Files aduce înapoi doar o fereastră de pe spațiul de lucru pe care ești și altfel deschide una nouă. Terminal și Agent pornesc întotdeauna altă fereastră, deși o fereastră minimizată revine prima. Aplicațiile pe care le păstrezi în dock sunt estompate cât timp nu rulează.

Meniul butonului de aplicații, _Aspect_ din meniul Omarchy și comenzile dintr-un terminal schimbă toate aceleași setări:

| Setare | Ce face | În meniul Omarchy | Dintr-un terminal |
| --- | --- | --- | --- |
| _Poziție_ | Alege marginea ecranului pe care stă dock-ul | _Aspect > Dock > Poziție_ | `omarchy dock position left` |
| _Aspect_ | Setează [aspectul implicit](#the-default-layout) | _Aspect > Aspect spațiu de lucru_ | `omarchy hyprland workspace layout default scrolling` |
| _Vizibilitate_ | Păstrează dock-ul mereu activat, face prima aplicație să îl ascundă sau îl păstrează mereu ascuns | _Aspect > Dock > Vizibilitate_ | `omarchy dock visibility always` |
| _Fundal_ | Păstrează pictogramele _Glassy_ sau _Clear_ mereu | _Aspect > Dock > Fundal_ | `omarchy dock background glassy` |

Dacă nu setezi un fundal, pictogramele stau goale pe un spațiu de lucru gol, iar pe un raft sticlos care estompează tot ce e în spatele lor odată ce spațiul de lucru are o fereastră.

Ca să oprești dock-ul, folosește _Aspect > Dock > Vizibilitate > Dezactivare_ sau `omarchy dock visibility off`.

### Pictograme pe desktop

Desktopul e gol așa cum vine. _Aspect > Pictograme pe desktop_ pune pictograme în partea stângă sau dreaptă a lui, pentru computerul tău, folderul personal, documente, disc, rețea, browser, terminal, setări și coș de gunoi. Dă dublu clic pe una ca să o deschizi.

Ca să ai doar câteva dintre ele, numește-le pe cele pe care le vrei, în ordine:

```bash
omarchy desktop icons left home documents trash
omarchy desktop icons off
```

### Gruparea ferestrelor

Un grup înseamnă mai multe ferestre care împart o singură piesă din mozaic, ca filele. Grupezi ferestrele folosind `Super + G`. Odată ce ești într-un grup, fiecare fereastră pe care o pornești cât timp acesta e activ va aparține grupului. Te poți mișca între aceste ferestre grupate folosind `Super + Ctrl + Arrow Left/Right` sau `Super + Alt + 1/2/3/4` ca să mergi direct la ferestrele grupate, în ordine.

Poți scoate o fereastră din grupare cu `Super + Alt + G` sau poți desface întregul grup apăsând `Super + G` din nou. În sfârșit, poți muta ferestre din afara grupului în el cu `Super + Alt + Arrows`.

### Scoaterea ferestrelor

Poți scoate o fereastră din alocarea ei din spațiul de lucru cu `Super + O`. Asta o va fixa ca fereastră plutitoare care te urmează pe orice spațiu de lucru mergi. Grozav pentru playere video și altele asemenea.

![Activity monitor scos și plutind deasupra a două ferestre dispuse în mozaic](images/navigation-popped-window.webp)

### Spațiul de lucru scratchpad

Există un spațiu de lucru scratchpad special, pe tot ecranul, care se suprapune peste orice spațiu de lucru pe care ești în prezent. Accesezi ce e pe el folosind `Super + S`, și așezi ferestre acolo folosind `Super + Alt + S`.

Funcționează bine pentru controale sau un terminal cu care vrei să interacționezi rapid fără să părăsești spațiul de lucru curent.

### Consola Quake

În sfârșit, există o consolă Quake pe jumătate de înălțime care coboară peste orice spațiu de lucru pe care ești în prezent. Comut-o cu `Super + the key above Tab` (accent grav pe configurațiile US) și așază o fereastră acolo folosind `Super + Shift + the key above Tab`.

Prima dată când se deschide, pornește [agent](32-ai.md) implicit al tău sau îți cere să alegi unul dacă nu ai ales încă unul. Cât timp consola ține o singură fereastră, coboară ca un panou centrat, în loc să acopere ecranul. Pune o a doua aplicație pe ea și revine la lățimea completă, ca cele două să aibă loc să stea una lângă alta.

Ca să muți o fereastră de pe scratchpad sau de pe consolă, trimite-o direct la alt spațiu de lucru cu ceva de genul `Super + Shift + 1`.

### Durează puțin până te obișnuiești!

Durează puțin până te obișnuiești să navighezi pe desktop așa, dar odată ce o faci, va fi greu să te întorci la o experiență tradițională de desktop condusă cu mouse-ul!
