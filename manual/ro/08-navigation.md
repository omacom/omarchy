# Ferestre și spații de lucru

Omarchy este un desktop cu aranjare în mozaic: ferestrele se aranjează singure ca să umple ecranul, în loc să se suprapună, iar tu te muți între ele și între spațiile de lucru (desktopuri virtuale) de la tastatură. Totul în Omarchy se întâmplă de la tastatură. _TOTUL!_

Când sistemul pornește prima dată, primești un spațiu de lucru gol, cu bara de sus și dockul, și poți da clic pe o aplicație din dock sau pe sigla Omarchy din bara de sus. Dar calea rapidă este să apeși `Super + Space` ca să deschizi meniul Omarchy, iar de aici poți face aproape orice.

![Un spațiu de lucru gol, cu bara de sus deasupra și dockul cu aplicații fixate dedesubt](images/navigation-dock.webp)

Dar meniul Omarchy nici măcar nu este gândit ca principalul mod de a folosi sistemul în cea mai mare parte a timpului. Poți merge mai repede decât atât! Toate aplicațiile cele mai importante sunt legate direct de taste rapide individuale. Pornești terminalul cu `Super + Return` și un browser cu `Super + Shift + Return`. Încearcă să le faci una după alta și vei vedea magia aranjării în mozaic din Hyprland în acțiune:

![Un browser și un terminal aranjate în mozaic, unul lângă altul](images/navigation-browser-terminal.webp)

Apoi poți apăsa `Super + J` ca să le stivuiești una peste alta, în loc să stea una lângă alta:

![Browserul stivuit deasupra terminalului](images/navigation-stacked.webp)

Apasă `Super + J` din nou ca să le aduci înapoi în pozițiile una lângă alta. Apoi încearcă `Super + Shift + Arrow Right` cât ești în browser, ca să schimbi ferestrele între ele.

Acum încearcă `Super + Shift + T` ca să pornești Activity Monitor. Va apărea ca o fereastră flotantă, cu o bară de titlu de care o poți trage și cu butoane ca să o minimizezi, să o maximizezi, să o aranjezi în mozaic și să o închizi. Fiecare fereastră flotantă primește una, oriunde s-ar afla. O poți aranja în mozaic folosind butonul ei de aranjare în mozaic sau `Super + T` (și apasă din nou ca să o faci iar flotantă, pentru că o fereastră aranjată în mozaic nu are bară de titlu). Acum apasă `Super + Shift + F` ca să deschizi managerul de fișiere. Vei avea o configurație îngrijită în patru direcții:

![Patru ferestre aranjate în mozaic: browser, terminal, monitor de activitate și manager de fișiere](images/navigation-fourway-tiling.webp)

### Cum te deplasezi

Acestea sunt tastele rapide pe care le vei folosi toată ziua. Lista completă este în [comenzi rapide](10-hotkeys.md), iar `Super + K` ți-o arată pe ecran.

| Tastă rapidă | Funcție |
| --- | --- |
| `Super + Arrow` | Mută focalizarea la fereastra în direcția aceea. Cursorul se mută în centrul ei, iar la marginea unui ecran focalizarea continuă pe monitorul din partea aceea |
| `Super + Shift + Arrow` | Schimbă fereastra cu cea din direcția aceea |
| `Super + 2` | Mergi la al doilea spațiu de lucru |
| `Super + Shift + 2` | Mută fereastra focalizată în al doilea spațiu de lucru (`Super + Shift + 1` o mută înapoi) |
| `Super + Shift + Alt + 2` | Mută fereastra focalizată în al doilea spațiu de lucru fără să comuți la el |
| `Super + W` sau `Super + Q` | Închide fereastra |
| `Ctrl + Alt + Delete` | Închide toate ferestrele |
| `Super + F` | Ecran complet |
| `Super + Alt + F` | Lățime completă, păstrând bara de sus |
| `Super + Ctrl + F` | Ecran complet în interiorul ferestrei (bun pentru YouTube!) |

Dacă ții apăsat `Super` și dai clic cu mouse-ul pe o fereastră, vei putea rearanja unde stă. Dacă ții apăsat `Super` și folosești butonul drept al mouse-ului, poți redimensiona fereastra liber.

### Mai multe monitoare

Cu mai mult de un monitor, fiecare monitor are propriile spații de lucru de la 1 la 10, iar bara de sus a fiecărui monitor arată spațiile sale de lucru și pe cel pe care îl afișează.

- `Super + 2` merge la al doilea spațiu de lucru al monitorului pe care ești.
- `Super + Tab` trece ciclic prin spațiile de lucru de pe monitorul pe care ești.
- `Super + Shift + Ctrl + Arrows` mută fereastra pe care ești pe monitorul în direcția aceea, pe spațiul de lucru pe care îl afișează.
- `Super + Shift + Alt + Arrows` mută spațiul de lucru pe care ești pe monitorul în direcția aceea, unde primește același număr dacă este liber.

Un monitor își păstrează spațiile de lucru când îl deconectezi: ele se alătură celor ale altui ecran, numerotate după cele pe care le are deja, și revin la numerele vechi când monitorul se întoarce.

### Aspectul dwindle vs. aspectul cu derulare

Aspectul implicit al Omarchy se numește dwindle. Ține toate ferestrele pe care le deschizi într-un singur spațiu de lucru vizibile tot timpul, chiar dacă trebuie să le micșoreze.

![Aspectul dwindle, cu trei ferestre care împart un spațiu de lucru](images/navigation-dwindle-layout.webp)

Dar poți alege și să transformi un spațiu de lucru în aspectul cu derulare, în care ferestrele sunt aliniate una lângă alta, dincolo de marginea vizibilă a afișajului. Sau îl poți face flotant, în care ferestrele se suprapun liber și le așezi tu singur.

![Aspectul cu derulare, cu două ferestre pe toată înălțimea și o notificare că aspectul spațiului de lucru este setat la derulare](images/navigation-scrolling-layout.webp)

Dacă apeși `Super + L`, un singur spațiu de lucru devine flotant, dacă apeși din nou devine cu derulare, iar a treia apăsare îl aduce înapoi la dwindle. `Super + Alt + L` parcurge aspectele în direcția cealaltă.

Bara de sus marchează spațiul de lucru pe care ești cu aspectul său: un pătrat pentru dwindle, un triunghi pentru flotant și un cerc pentru derulare. Dacă dai clic pe semnul acela, aspectul trece și el ciclic la următorul, la fel și cu tasta de afișare de pe laptopurile care au una.

Alegerea este per spațiu de lucru și rămâne. Așa că poți ține spațiul de lucru 1 pe dwindle pentru navigare și spațiul de lucru 2 pe derulare pentru cod, și vor reveni la fel după o repornire.

O fereastră care oricum plutește (una pe care ai scos-o cu `Super + T` sau o aplicație care se deschide mereu flotant) rămâne flotantă când spațiul de lucru revine la aranjarea în mozaic.

### Aspectul implicit

Spațiile de lucru noi și oricare spațiu de lucru căruia nu i-ai dat un aspect propriu cu `Super + L` folosesc aspectul implicit. Îl alegi din _Aspect > Aspect spațiu de lucru_: În mozaic, Flotant sau Derulare. `omarchy hyprland workspace layout default scrolling` îl setează dintr-un terminal.

Schimbarea aspectului implicit resetează la el fiecare spațiu de lucru fără ferestre, în timp ce unul cu ferestre pe el păstrează aspectul pe care îl are. O fereastră minimizată în dock contează în continuare ca fereastră pe spațiul de lucru pe care l-a părăsit.

### Spații de lucru flotante

Un spațiu de lucru flotant funcționează ca un desktop tradițional: ferestrele se suprapun, iar tu le muți și le dimensionezi singur. Fiecare fereastră primește o bară de titlu în culorile temei tale, cu butoane pentru minimizare, maximizare, aranjare în mozaic și închidere.

![Un spațiu de lucru flotant, cu ferestre suprapuse, fiecare cu bară de titlu și butoane de minimizare, maximizare, aranjare în mozaic și închidere](images/navigation-floating-workspace.webp)

- Dă clic pe o fereastră ca să o aduci în față.
- Redimensioneaz-o de pe orice margine sau colț.
- Dă dublu-clic pe o bară de titlu ca să maximizezi fereastra, păstrând bara de sus vizibilă, și din nou ca să îi readuci dimensiunea veche.
- `Super + M` minimizează și fereastra focalizată. O fereastră minimizată așteaptă în dock; dă clic pe aplicația ei ca să o aduci înapoi.

Chrome și celelalte browsere bazate pe Chromium primesc aceeași bară de titlu, pentru că Omarchy le setează să folosească bara de titlu a sistemului. Un browser pe care l-ai trecut înapoi la cadrul său propriu sare peste bara de titlu și folosește în schimb propriul antet; `Super + Alt + F` îl maximizează, iar `Super + M` îl minimizează.

### Dockul

Fiecare spațiu de lucru are un dock, cu aplicațiile tale fixate, tot ce rulează și un buton pentru aplicații care deschide o grilă cu fiecare aplicație. `Super + Alt + Space` și _Aplicații_ din meniul Omarchy deschid și ele grila aceea. Dockul rămâne afară cât timp un spațiu de lucru este gol, iar odată ce spațiul de lucru are o fereastră, se ascunde până când indicatorul ajunge la marginea lui. O fereastră pe tot ecranul îl ascunde cu totul.

![Dockul afișat peste două ferestre aranjate în mozaic, managerul de fișiere și Neovim](images/navigation-dock-windows.webp)

![Grila de aplicații, cu un câmp de căutare și o pictogramă pentru fiecare aplicație instalată](images/navigation-apps-grid.webp)

| Fă asta | Ca să |
| --- | --- |
| Dă clic pe o aplicație | O deschizi sau îi aduci fereastra în față. Dă clic din nou ca să treci ciclic prin ferestrele ei |
| Dă clic-mijloc pe o aplicație | Deschizi o fereastră nouă |
| Dă clic-dreapta pe o aplicație | O păstrezi în dock, o scoți de acolo sau o închizi |
| Trage o pictogramă de-a lungul dockului | O muți. Dacă tragi o aplicație care rulează printre celelalte, o păstrezi acolo |
| Trage butonul pentru aplicații spre altă margine a ecranului | Muți dockul acolo |
| Dă clic-dreapta pe butonul pentru aplicații | Setezi _Poziție_, _Aspect_, _Vizibilitate_ și _Fundal_ |
| Dă clic-dreapta pe o aplicație din grilă sau apasă `Delete` | O dezinstalezi |

Câteva aplicații răspund diferit la un clic. Files aduce înapoi doar o fereastră din spațiul de lucru pe care ești și altfel deschide una nouă. Terminal și Agent pornesc întotdeauna altă fereastră, deși o fereastră minimizată revine prima. Aplicațiile pe care le păstrezi în dock sunt estompate cât timp nu rulează.

Meniul butonului pentru aplicații, _Aspect_ din meniul Omarchy și comenzile dintr-un terminal schimbă toate aceleași setări:

| Setare | Ce face | În meniul Omarchy | Dintr-un terminal |
| --- | --- | --- | --- |
| _Poziție_ | Alege marginea ecranului pe care stă dockul | _Aspect > Dock > Poziție_ | `omarchy dock position left` |
| _Aspect_ | Setează [aspectul implicit](#the-default-layout) | _Aspect > Aspect spațiu de lucru_ | `omarchy hyprland workspace layout default scrolling` |
| _Vizibilitate_ | Ține dockul mereu activ, face prima aplicație să îl ascundă sau îl ține mereu ascuns | _Aspect > Dock > Vizibilitate_ | `omarchy dock visibility always` |
| _Fundal_ | Ține pictogramele mereu _Glassy_ sau _Clear_ | _Aspect > Dock > Fundal_ | `omarchy dock background glassy` |

Dacă nu setezi un fundal, pictogramele stau goale pe un spațiu de lucru gol, iar pe un raft sticlos care estompează tot ce este în spatele lor odată ce spațiul de lucru are o fereastră.

Ca să oprești dockul, folosește _Aspect > Dock > Vizibilitate > Dezactivează_ sau `omarchy dock visibility off`.

### Pictograme pe desktop

Desktopul vine gol ca atare. _Aspect > Pictograme pe desktop_ pune pictograme în partea stângă sau dreaptă a lui, pentru computerul tău, folderul personal, documente, disc, rețea, browser, terminal, setări și coșul de gunoi. Dă dublu-clic pe una ca să o deschizi.

Ca să ai doar unele dintre ele, numește-le pe cele pe care le vrei, în ordine:

```bash
omarchy desktop icons left home documents trash
omarchy desktop icons off
```

### Gruparea ferestrelor

Un grup înseamnă mai multe ferestre care împart o singură piesă din mozaic, ca niște file. Grupezi ferestre folosind `Super + G`. Odată ce ești într-un grup, fiecare fereastră pe care o pornești cât timp grupul este activ va aparține grupului. Te poți deplasa între aceste ferestre grupate folosind `Super + Ctrl + Arrow Left/Right` sau `Super + Alt + 1/2/3/4` ca să mergi direct la ferestrele grupate, în ordine.

Poți muta o fereastră afară din grupare cu `Super + Alt + G` sau poți desface întregul grup apăsând din nou `Super + G`. În cele din urmă, poți muta ferestre din afara grupului în el cu `Super + Alt + Arrows`.

### Scoaterea ferestrelor

Poți scoate o fereastră din alocarea ei în spațiul de lucru cu `Super + O`. Asta o va fixa ca fereastră flotantă care te urmează pe orice spațiu de lucru mergi. Perfect pentru playere video și altele asemenea.

![Monitorul de activitate scos afară și plutind deasupra a două ferestre aranjate în mozaic](images/navigation-popped-window.webp)

### Spațiul de lucru scratchpad

Există un spațiu de lucru scratchpad special, pe tot ecranul, care se suprapune peste orice spațiu de lucru pe care ești în prezent. Accesezi ce este pe el folosind `Super + S` și pui ferestre acolo folosind `Super + Alt + S`.

Funcționează bine pentru controale sau pentru un terminal cu care vrei să interacționezi rapid, fără să părăsești spațiul de lucru curent.

### Consola Quake

În cele din urmă, există o consolă Quake de jumătate de înălțime, care coboară peste orice spațiu de lucru pe care ești în prezent. O comuți cu `Super + the key above Tab` (accent grav în aranjamentele US) și pui o fereastră acolo folosind `Super + Shift + the key above Tab`.

Prima dată când se deschide, pornește un terminal. Dacă ai prefera să ai acolo [agent](32-ai.md)-ul tău implicit, îl alegi din _Configurare > Tastatură > Qconsole_. Mașinile instalate înainte să existe această setare rămân pe agent până când o schimbi.

Cit timp consola ține o singură fereastră, coboară ca un panou centrat, în loc să se întindă pe tot ecranul. Pune o a doua aplicație pe ea și revine la lățimea completă, ca cele două să aibă loc să stea una lângă alta.

Ca să muți o fereastră fie de pe scratchpad, fie de pe consolă, trimite-o direct într-alt spațiu de lucru cu ceva de genul `Super + Shift + 1`.

### Durează ceva până te obișnuiești!

Durează puțin până te obișnuiești să navighezi pe desktop așa, dar odată ce o faci, va fi greu să te întorci la o experiență tradițională de desktop, condusă de mouse!
