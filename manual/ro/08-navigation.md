# Ferestre și spații de lucru

Omarchy este un desktop cu aranjare în mozaic: ferestrele se aranjează singure ca să umple ecranul în loc să se suprapună, iar tu te muți între ele și între spațiile de lucru (desktopuri virtuale) de la tastatură. Totul în Omarchy se întâmplă de la tastatură. _TOTUL!_

Cea mai rapidă cale să înveți este s-o lași pe Omi să-ți arate: alege _Learn > Tour with Omi_ în meniul Omarchy sau dă clic pe notificarea pe care o primești la o instalare nouă. Ea deschide câteva aplicații, le mută de colo colo și apoi te pune să încerci tu însuți tastele rapide. Durează câteva minute, îți pornește sunetul dacă este pe mut și se oprește cu `Super + D`.

Când sistemul pornește prima dată, primești un spațiu de lucru gol, cu bara de sus și dock-ul, și poți da clic pe o aplicație din dock sau pe logo-ul Omarchy din bara de sus. Dar calea rapidă este să apeși `Super + Space` ca să afișezi meniul Omarchy, iar de aici poți face cam tot.

![Un spațiu de lucru gol, cu bara de sus deasupra și dock-ul cu aplicații fixate dedesubt](images/navigation-dock.webp)

Dar meniul Omarchy nici măcar nu este gândit să fie modul principal de operare a sistemului în cea mai mare parte a timpului. Poți ajunge mai rapid decât atât! Toate aplicațiile cele mai importante sunt legate direct de taste rapide individuale. Pornești terminalul cu `Super + Return` și un browser cu `Super + Shift + Return`. Încearcă să le faci una după alta și o să vezi magia aranjării în mozaic din Hyprland în acțiune:

![Un browser și un terminal așezate în mozaic unul lângă altul](images/navigation-browser-terminal.webp)

Apoi poți apăsa `Super + J` ca să le stivuiești una peste alta în loc de una lângă alta:

![Browserul stivuit peste terminal](images/navigation-stacked.webp)

Apasă din nou `Super + J` ca să le readuci în pozițiile una lângă alta. Apoi încearcă `Super + Shift + Arrow Right` cât timp ești în browser, ca să schimbi ferestrele între ele.

Acum încearcă `Super + Shift + T` ca să pornești Activity Monitor. Acesta o să apară ca o fereastră plutitoare, cu o bară de titlu de care o poți trage și cu butoane ca s-o minimizezi, maximizezi, așezi în mozaic și închizi. Fiecare fereastră plutitoare primește una, oriunde s-ar afla. O poți așeza în mozaic folosind butonul ei de aranjare în mozaic sau `Super + T` (și apasă din nou ca s-o faci la loc plutitoare, fiindcă o fereastră așezată în mozaic nu are bară de titlu). Acum apasă `Super + Shift + F` ca să deschizi managerul de fișiere. O să ai o configurație îngrijită în patru direcții:

![Patru ferestre așezate în mozaic: browser, terminal, activity monitor și manager de fișiere](images/navigation-fourway-tiling.webp)

### Deplasarea

Acestea sunt tastele rapide pe care le vei folosi toată ziua. Lista completă se află în [taste rapide](10-hotkeys.md), iar `Super + K` o afișează pe ecran.

| Tastă rapidă | Funcție |
| --- | --- |
| `Super + Arrow` | Mută focalizarea la fereastra din acea direcție. Cursorul se mută în centrul ei, iar la marginea unui ecran, focalizarea continuă pe monitorul din acea parte |
| `Super + Shift + Arrow` | Schimbă fereastra cu cea din acea direcție |
| `Super + 2` | Merge la al doilea spațiu de lucru |
| `Super + Shift + 2` | Mută fereastra focalizată pe al doilea spațiu de lucru (`Super + Shift + 1` o mută înapoi) |
| `Super + Shift + Alt + 2` | Mută fereastra focalizată pe al doilea spațiu de lucru fără să comuți la el |
| `Super + W` sau `Super + Q` | Închide fereastra |
| `Ctrl + Alt + Delete` | Închide toate ferestrele |
| `Super + F` | Ecran complet |
| `Super + Alt + F` | Lățime completă, păstrând bara de sus |
| `Super + Ctrl + F` | Ecran complet în interiorul ferestrei (bun pentru YouTube!) |

Dacă ții apăsat `Super` și folosești mouse-ul ca să dai clic pe o fereastră, o să poți rearanja unde stă. Dacă ții apăsat `Super` și folosești butonul din dreapta al mouse-ului, poți redimensiona liber fereastra.

### Mai mult de un monitor

Cu mai mult de un monitor, fiecare monitor are propriile spații de lucru de la 1 la 10, iar bara de sus a fiecărui monitor afișează spațiile lui de lucru și pe cel pe care îl arată.

- `Super + 2` merge la al doilea spațiu de lucru al monitorului pe care te afli.
- `Super + Tab` trece pe rând prin spațiile de lucru de pe monitorul pe care te afli.
- `Super + Shift + Ctrl + Arrows` mută fereastra pe care te afli pe monitorul din acea direcție, pe spațiul de lucru pe care îl arată acesta.
- `Super + Shift + Alt + Arrows` mută spațiul de lucru pe care te afli pe monitorul din acea direcție, unde ia același număr dacă este liber.

Un monitor își păstrează spațiile de lucru când îl deconectezi: ele se alătură altui ecran, numerotate după cele pe care le are deja, și revin sub numerele lor vechi când monitorul se întoarce.

### Layout dwindle vs. derulant

Layoutul implicit din Omarchy se numește dwindle. El ține toate ferestrele pe care le deschizi pe un singur spațiu de lucru vizibile în permanență, chiar dacă trebuie să le micșoreze.

![Layoutul dwindle, cu trei ferestre care împart un singur spațiu de lucru](images/navigation-dwindle-layout.webp)

Dar poți alege și să transformi un spațiu de lucru în layoutul derulant, unde ferestrele sunt aliniate una lângă alta, dincolo de marginea vizibilă a ecranului. Sau îl poți face plutitor, unde ferestrele se suprapun liber și le așezi tu însuți.

![Layoutul derulant, cu două ferestre pe înălțime completă și un anunț că layoutul spațiului de lucru este setat la derulant](images/navigation-scrolling-layout.webp)

Apăsarea lui `Super + L` face un singur spațiu de lucru plutitor, apăsarea din nou îl face derulant, iar a treia apăsare îl readuce la dwindle. `Super + Alt + L` le parcurge în sens invers.

Bara de sus marchează spațiul de lucru pe care te afli cu layoutul lui: un pătrat pentru dwindle, un triunghi pentru plutitor și un cerc pentru derulant. Și dacă dai clic pe acel semn schimbi layoutul, la fel și tasta de afișaj de pe laptopurile care au una.

Alegerea este per spațiu de lucru și rămâne. Așa poți ține spațiul de lucru 1 pe dwindle pentru navigare și spațiul de lucru 2 pe derulant pentru cod, și o să revină așa după o repornire.

O fereastră care oricum plutește (una pe care ai scos-o cu `Super + T` sau o aplicație care se deschide mereu plutitoare) rămâne plutitoare când spațiul de lucru revine la aranjarea în mozaic.

### Layoutul implicit

Spațiile de lucru noi și oricare cărora nu le-ai dat un layout propriu cu `Super + L` folosesc layoutul implicit. Îl alegi din _Appearance > Workspace Layout_: Tiling, Floating sau Scrolling. `omarchy hyprland workspace layout default scrolling` îl setează dintr-un terminal.

Schimbarea valorii implicite resetează la ea fiecare spațiu de lucru fără ferestre, în timp ce unul cu ferestre pe el își păstrează layoutul pe care îl are. O fereastră minimizată în dock contează în continuare ca o fereastră pe spațiul de lucru pe care l-a părăsit.

### Spații de lucru plutitoare

Un spațiu de lucru plutitor funcționează ca un desktop tradițional: ferestrele se suprapun, iar tu le muți și le dimensionezi singur. Fiecare fereastră primește o bară de titlu în culorile temei tale, cu butoane pentru minimizare, maximizare, aranjare în mozaic și închidere.

![Un spațiu de lucru plutitor, cu ferestre suprapuse, fiecare cu bară de titlu și butoane de minimizare, maximizare, aranjare în mozaic și închidere](images/navigation-floating-workspace.webp)

- Dă clic pe o fereastră ca s-o aduci în față.
- Redimensioneaz-o de pe orice margine sau colț.
- Dă dublu clic pe o bară de titlu ca să maximizezi fereastra păstrând bara de sus la vedere și din nou ca să-i redai dimensiunea veche.
- `Super + M` minimizează și fereastra focalizată. O fereastră minimizată așteaptă în dock; dă clic pe aplicația ei ca s-o aduci înapoi.

Chrome și alte browsere bazate pe Chromium primesc aceeași bară de titlu, pentru că Omarchy le setează să folosească bara de titlu a sistemului. Un browser pe care l-ai trecut înapoi la cadrul propriu sare peste bara de titlu și folosește în schimb propriul antet; `Super + Alt + F` îl maximizează, iar `Super + M` îl minimizează.

### Dock-ul

Fiecare spațiu de lucru are un dock, cu aplicațiile tale fixate, cu tot ce rulează și cu un buton de aplicații care deschide o grilă cu fiecare aplicație. `Super + Alt + Space` și _Apps_ din meniul Omarchy deschid și ele grila aceea. Dock-ul rămâne la vedere cât timp un spațiu de lucru este gol, iar odată ce spațiul de lucru are o fereastră, se ascunde până când indicatorul ajunge la marginea lui. O fereastră pe tot ecranul îl ascunde de tot.

![Dock-ul afișat peste două ferestre așezate în mozaic, managerul de fișiere și Neovim](images/navigation-dock-windows.webp)

![Grila de aplicații, cu un câmp de căutare și o pictogramă pentru fiecare aplicație instalată](images/navigation-apps-grid.webp)

| Fă asta | Ca să |
| --- | --- |
| Dă clic pe o aplicație | O deschizi sau îi aduci fereastra în față. Dă clic din nou ca să treci pe rând prin ferestrele ei |
| Dă clic mijlociu pe o aplicație | Deschizi o fereastră nouă |
| Dă clic dreapta pe o aplicație | O păstrezi în dock, o scoți sau o închizi |
| Trage o pictogramă de-a lungul dock-ului | O muți. Dacă tragi o aplicație care rulează printre celelalte, o păstrezi acolo |
| Trage butonul de aplicații spre altă margine a ecranului | Muți dock-ul acolo |
| Dă clic dreapta pe butonul de aplicații | Setezi _Position_, _Layout_, _Visibility_ și _Background_ |
| Dă clic dreapta pe o aplicație din grilă sau apasă `Delete` | O dezinstalezi |

Câteva aplicații răspund diferit la un clic. Files aduce înapoi o fereastră doar din spațiul de lucru pe care te afli și, în rest, deschide una nouă. Terminal și Agent pornesc întotdeauna altă fereastră, deși o fereastră minimizată revine prima. Aplicațiile pe care le păstrezi în dock sunt estompate cât timp nu rulează.

Meniul butonului de aplicații, _Appearance_ din meniul Omarchy și comenzile dintr-un terminal schimbă toate aceleași setări:

| Setare | Ce face | În meniul Omarchy | Dintr-un terminal |
| --- | --- | --- | --- |
| _Position_ | Alege marginea ecranului pe care stă dock-ul | _Appearance > Dock > Position_ | `omarchy dock position left` |
| _Layout_ | Setează [layoutul implicit](#the-default-layout) | _Appearance > Workspace Layout_ | `omarchy hyprland workspace layout default scrolling` |
| _Visibility_ | Ține dock-ul mereu afișat, face ca prima aplicație să-l ascundă sau îl ține mereu ascuns | _Appearance > Dock > Visibility_ | `omarchy dock visibility always` |
| _Background_ | Ține pictogramele mereu _Glassy_ sau _Clear_ | _Appearance > Dock > Background_ | `omarchy dock background glassy` |

Dacă nu setezi un fundal, pictogramele stau goale pe un spațiu de lucru gol, iar pe un raft cu aspect de sticlă care estompează tot ce se află în spatele lor odată ce spațiul de lucru are o fereastră.

Ca să oprești dock-ul, folosește _Appearance > Dock > Visibility > Disable_ sau `omarchy dock visibility off`. Atunci iese la vedere doar cât timp o fereastră este minimizată, ca să poți aduce fereastra aceea înapoi, cu excepția cazului în care bara are o [listă de ferestre sau o bară de meniu](09-the-top-bar.md#a-taskbar-or-a-menu-bar).

### Pictograme pe desktop

Desktopul este gol, așa cum vine. _Appearance > Desktop Icons_ pune pictograme pe partea stângă sau dreaptă a lui, pentru computerul tău, folderul personal, documente, disc, rețea, browser, terminal, setări și coș de gunoi. Dă dublu clic pe una ca s-o deschizi.

Ca să ai doar unele dintre ele, numește-le pe cele pe care le vrei, în ordine:

```bash
omarchy desktop icons left home documents trash
omarchy desktop icons off
```

### Gruparea ferestrelor

Un grup înseamnă mai multe ferestre care împart o singură piesă din mozaic, ca niște file. Grupezi ferestrele folosind `Super + G`. Odată ce ești într-un grup, fiecare fereastră pe care o pornești cât timp acela este activ o să aparțină grupului. Te poți muta între aceste ferestre grupate folosind `Super + Ctrl + Arrow Left/Right` sau `Super + Alt + 1/2/3/4` ca să mergi direct la ferestrele grupate, în ordine.

Poți scoate o fereastră din grupare cu `Super + Alt + G` sau poți desface întregul grup apăsând din nou `Super + G`. În fine, poți muta ferestre din afara grupului în el cu `Super + Alt + Arrows`.

### Desprinderea ferestrelor

Poți desprinde o fereastră din alocarea ei în spațiul de lucru cu `Super + O`. Asta o fixează ca fereastră plutitoare care te urmează pe orice spațiu de lucru mergi. Perfect pentru playere video și altele de felul acesta.

![Activity monitor-ul desprins și plutind deasupra a două ferestre așezate în mozaic](images/navigation-popped-window.webp)

### Spațiul de lucru scratchpad

Există un spațiu de lucru scratchpad special, la dimensiune completă, care se suprapune peste spațiul de lucru pe care te afli în prezent. Accesezi ce se află pe el folosind `Super + S` și pui ferestre acolo folosind `Super + Alt + S`.

Funcționează bine pentru comenzi sau un terminal cu care vrei să interacționezi rapid, fără să părăsești spațiul de lucru actual.

### Consola Quake

În fine, există o consolă Quake la jumătate de înălțime, care coboară peste spațiul de lucru pe care te afli în prezent. O comuți cu `Super + the key above Tab` (grave pe layouturile US) și pui o fereastră acolo folosind `Super + Shift + the key above Tab`.

Prima dată când se deschide, pornește un terminal. Dacă preferi să ai acolo [agent](32-ai.md)-ul tău implicit, alege-l din _Setup > Keyboard > Qconsole_. Mașinile instalate înainte să existe această setare rămân pe agent până o schimbi tu.

Cât timp consola ține o singură fereastră, coboară ca un panou centrat, în loc să se întindă pe tot ecranul. Pune o a doua aplicație pe ea și revine la lățimea completă, ca cele două să aibă loc să stea una lângă alta.

Ca să muți o fereastră de pe scratchpad sau de pe consolă, trimite-o direct pe alt spațiu de lucru cu ceva de genul `Super + Shift + 1`.

### Durează puțin până te obișnuiești!

Durează puțin până te obișnuiești să navighezi pe desktopul tău așa, dar odată ce o faci, o să-ți fie greu să te întorci la o experiență tradițională de desktop, condusă cu mouse-ul!
