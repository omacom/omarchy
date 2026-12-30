# Ferestre și spații de lucru

Omarchy este un desktop cu aranjare în mozaic: ferestrele se aranjează singure ca să umple ecranul, în loc să se suprapună, iar tu te muți între ele și între spațiile de lucru (desktopuri virtuale) de la tastatură. Totul în Omarchy se întâmplă prin tastatură. _TOTUL!_

Când sistemul pornește prima dată, primești un spațiu de lucru gol, cu bara de sus și dock-ul, și poți face clic pe o aplicație din dock sau pe sigla Omarchy din bara de sus. Dar calea rapidă e să apeși `Super + Space` ca să deschizi meniul Omarchy, iar de aici poți face cam totul.

![Un spațiu de lucru gol, cu bara de sus deasupra și dock-ul cu aplicații fixate dedesubt](images/navigation-dock.webp)

Dar meniul Omarchy nici măcar nu e gândit ca principalul mod de a folosi sistemul în majoritatea timpului. Poți mai rapid de atât! Toate aplicațiile cele mai importante sunt legate direct de taste rapide individuale. Pornești terminalul cu `Super + Return` și un browser cu `Super + Shift + Return`. Încearcă să le faci una după alta și vei vedea magia aranjării în mozaic din Hyprland în acțiune:

![Un browser și un terminal aranjate în mozaic, unul lângă altul](images/navigation-browser-terminal.webp)

Apoi poți apăsa `Super + J` ca să le stivuiești una peste alta, în loc de una lângă alta:

![Browserul stivuit deasupra terminalului](images/navigation-stacked.webp)

Apasă `Super + J` din nou ca să le readuci în pozițiile una lângă alta. Apoi încearcă `Super + Shift + Arrow Right` cât timp ești în browser, ca să schimbi ferestrele între ele.

Acum încearcă `Super + Shift + T` ca să pornești Activity Monitor. Va apărea ca o fereastră plutitoare, cu o bară de titlu de care o poți trage și cu butoane ca s-o minimizezi, maximizezi, aranjezi în mozaic și închizi. Fiecare fereastră plutitoare primește una, oriunde s-ar afla. O poți aranja în mozaic folosind butonul ei de aranjare sau `Super + T` (și apasă din nou ca s-o faci iar plutitoare, fiindcă o fereastră aranjată în mozaic n-are bară de titlu). Acum apasă `Super + Shift + F` ca să deschizi managerul de fișiere. Vei avea o configurație îngrijită în patru:

![Patru ferestre aranjate în mozaic: browser, terminal, Activity Monitor și manager de fișiere](images/navigation-fourway-tiling.webp)

### Deplasarea

Acestea sunt tastele rapide pe care le vei folosi toată ziua. Lista completă se află în [taste rapide](10-hotkeys.md), iar `Super + K` o arată pe ecran.

| Tastă rapidă | Funcție |
| --- | --- |
| `Super + Arrow` | Mută focalizarea la fereastra din direcția respectivă. Cursorul se mută în centrul ei, iar la marginea unui ecran, focalizarea continuă pe monitorul din partea aceea |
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

Cu mai mult de un monitor, fiecare monitor are propriile spații de lucru de la 1 la 10, iar bara de sus a fiecărui monitor arată spațiile lui de lucru și pe cel pe care îl afișează.

- `Super + 2` merge la al doilea spațiu de lucru al monitorului pe care te afli.
- `Super + Tab` trece pe rând prin spațiile de lucru de pe monitorul pe care te afli.
- `Super + Shift + Ctrl + Arrows` mută fereastra pe care te afli pe monitorul din direcția respectivă, în spațiul de lucru pe care îl afișează acesta.
- `Super + Shift + Alt + Arrows` mută spațiul de lucru pe care te afli pe monitorul din direcția respectivă, unde preia același număr dacă e liber.

Un monitor își păstrează spațiile de lucru când îl deconectezi: ele se alătură celor de pe alt ecran, numerotate după cele pe care le are deja, și revin sub numerele lor vechi când monitorul se întoarce.

### Aspectul dwindle vs cel cu derulare

Aspectul implicit din Omarchy se numește dwindle. El ține toate ferestrele pe care le deschizi într-un singur spațiu de lucru vizibile tot timpul, chiar dacă trebuie să le micșoreze.

![Aspectul dwindle, cu trei ferestre care împart un singur spațiu de lucru](images/navigation-dwindle-layout.webp)

Dar poți alege și să transformi un spațiu de lucru în aspectul cu derulare, unde ferestrele sunt aliniate una lângă alta, dincolo de marginea vizibilă a afișajului. Sau îl poți face plutitor, unde ferestrele se suprapun liber și le așezi tu însuți.

![Aspectul cu derulare, cu două ferestre pe toată înălțimea și o notificare care spune că aspectul spațiului de lucru este setat la derulare](images/navigation-scrolling-layout.webp)

Apăsarea `Super + L` transformă un singur spațiu de lucru în plutitor, apăsarea din nou îl transformă în derulare, iar a treia apăsare îl readuce la dwindle. `Super + Alt + L` parcurge aspectele în sens invers.

Bara de sus marchează spațiul de lucru pe care te afli cu aspectul lui: un pătrat pentru dwindle, un triunghi pentru plutitor și un cerc pentru derulare. Și dacă faci clic pe acel semn, aspectul se schimbă pe rând, la fel cum o face și tasta de afișaj de pe laptopurile care au una.

Alegerea e per spațiu de lucru și rămâne. Așa că poți ține spațiul de lucru 1 pe dwindle pentru navigare și spațiul de lucru 2 pe derulare pentru cod, iar ele vor reveni așa după o repornire.

O fereastră care oricum plutește (una pe care ai scos-o cu `Super + T` sau o aplicație care se deschide întotdeauna plutitoare) rămâne plutitoare când spațiul de lucru revine la aranjarea în mozaic.

### Aspectul implicit

Spațiile de lucru noi și oricare cărora nu le-ai dat un aspect propriu cu `Super + L` folosesc aspectul implicit. Alege-l din _Aspect > Aspectul spațiului de lucru_: Mozaic, Plutitor sau Derulare. `omarchy hyprland workspace layout default scrolling` îl setează dintr-un terminal.

Schimbarea aspectului implicit resetează la el fiecare spațiu de lucru fără ferestre, în timp ce unul cu ferestre pe el își păstrează aspectul pe care îl are. O fereastră minimizată în dock contează în continuare ca fereastră în spațiul de lucru din care a plecat.

### Spații de lucru plutitoare

Un spațiu de lucru plutitor funcționează ca un desktop tradițional: ferestrele se suprapun, iar tu le muți și le dimensionezi singur. Fiecare fereastră primește o bară de titlu în culorile temei tale, cu butoane pentru minimizare, maximizare, aranjare în mozaic și închidere.

![Un spațiu de lucru plutitor, cu ferestre suprapuse, fiecare cu bară de titlu și butoane de minimizare, maximizare, aranjare în mozaic și închidere](images/navigation-floating-workspace.webp)

- Fă clic pe o fereastră ca s-o aduci în față.
- Redimensioneaz-o din orice margine sau colț.
- Fă dublu clic pe o bară de titlu ca să maximizezi fereastra păstrând bara de sus la vedere și încă o dată ca să-i redai dimensiunea veche.
- Și `Super + M` minimizează fereastra focalizată. O fereastră minimizată așteaptă în dock; fă clic pe aplicația ei ca s-o aduci înapoi.

Chrome și alte browsere bazate pe Chromium primesc aceeași bară de titlu, pentru că Omarchy le setează să folosească bara de titlu a sistemului. Un browser pe care l-ai comutat înapoi la propriul lui cadru sare peste bara de titlu și folosește în schimb propriul antet; `Super + Alt + F` îl maximizează, iar `Super + M` îl minimizează.

### Dock-ul

Fiecare spațiu de lucru are un dock, cu aplicațiile tale fixate, tot ce rulează și un buton pentru aplicații care deschide o grilă cu fiecare aplicație. Și `Super + Alt + Space` și _Aplicații_ din meniul Omarchy deschid acea grilă. Dock-ul rămâne vizibil cât timp un spațiu de lucru e gol, iar odată ce spațiul de lucru are o fereastră, el se ascunde până când indicatorul ajunge la marginea lui. O fereastră în ecran complet îl ascunde cu totul.

![Dock-ul afișat peste două ferestre aranjate în mozaic, managerul de fișiere și Neovim](images/navigation-dock-windows.webp)

![Grila de aplicații, cu un câmp de căutare și o pictogramă pentru fiecare aplicație instalată](images/navigation-apps-grid.webp)

| Fă asta | Ca să |
| --- | --- |
| Fă clic pe o aplicație | O deschizi sau îi aduci fereastra în față. Fă clic din nou ca să treci pe rând prin ferestrele ei |
| Fă clic cu butonul din mijloc pe o aplicație | Deschizi o fereastră nouă |
| Fă clic dreapta pe o aplicație | O păstrezi în dock, o scoți de acolo sau închizi aplicația |
| Trage o pictogramă de-a lungul dock-ului | O muți. Dacă tragi o aplicație care rulează printre celelalte, o păstrezi acolo |
| Trage butonul pentru aplicații spre altă margine a ecranului | Muți dock-ul acolo |
| Fă clic dreapta pe butonul pentru aplicații | Setezi _Poziție_, _Aspect_, _Vizibilitate_ și _Fundal_ |
| Fă clic dreapta pe o aplicație din grilă sau apasă `Delete` | O dezinstalezi |

Câteva aplicații răspund altfel la un clic. Files readuce o fereastră doar din spațiul de lucru pe care te afli și, în rest, deschide una nouă. Terminal și Agent pornesc întotdeauna altă fereastră, deși o fereastră minimizată revine prima. Aplicațiile pe care le ții în dock sunt estompate cât timp nu rulează.

Meniul butonului pentru aplicații, _Aspect_ din meniul Omarchy și comenzile dintr-un terminal schimbă toate aceleași setări:

| Setare | Ce face | În meniul Omarchy | Dintr-un terminal |
| --- | --- | --- | --- |
| _Poziție_ | Alege marginea ecranului pe care stă dock-ul | _Aspect > Dock > Poziție_ | `omarchy dock position left` |
| _Aspect_ | Setează [aspectul implicit](#the-default-layout) | _Aspect > Aspectul spațiului de lucru_ | `omarchy hyprland workspace layout default scrolling` |
| _Vizibilitate_ | Ține dock-ul mereu afișat, face prima aplicație să-l ascundă sau îl ține mereu ascuns | _Aspect > Dock > Vizibilitate_ | `omarchy dock visibility always` |
| _Fundal_ | Ține pictogramele mereu _Glassy_ sau _Clear_ | _Aspect > Dock > Fundal_ | `omarchy dock background glassy` |

Dacă nu setezi un fundal, pictogramele apar direct, fără fundal, pe un spațiu de lucru gol, iar când spațiul de lucru are o fereastră, apar pe un raft sticlos care estompează ce se află în spatele lor.

Ca să oprești dock-ul, folosește _Aspect > Dock > Vizibilitate > Dezactivare_ sau `omarchy dock visibility off`. Apoi el iese doar cât timp o fereastră e minimizată, ca să poți readuce acea fereastră, cu excepția cazului în care bara are o [listă de ferestre sau o bară de meniu](09-the-top-bar.md#a-taskbar-or-a-menu-bar).

### Pictogramele de pe desktop

Desktopul e gol, așa cum vine. _Aspect > Pictograme desktop_ așază pictograme în partea stângă sau dreaptă a lui, pentru computerul tău, folderul personal, documente, disc, rețea, browser, terminal, setări și coșul de gunoi. Fă dublu clic pe una ca s-o deschizi.

Ca să le ai doar pe unele dintre ele, numește-le pe cele pe care le vrei, în ordine:

```bash
omarchy desktop icons left home documents trash
omarchy desktop icons off
```

### Gruparea ferestrelor

Un grup înseamnă mai multe ferestre care împart o singură poziție în mozaic, ca niște file. Grupezi ferestrele folosind `Super + G`. Odată ce ești într-un grup, fiecare fereastră pe care o pornești cât timp grupul e activ va aparține grupului. Te poți deplasa între aceste ferestre grupate folosind `Super + Ctrl + Arrow Left/Right` sau `Super + Alt + 1/2/3/4` ca să mergi direct la ferestrele grupate, în ordine.

Poți scoate o fereastră din grup cu `Super + Alt + G` sau poți desface întregul grup apăsând din nou `Super + G`. În sfârșit, poți muta ferestre din afara grupului în el cu `Super + Alt + Arrows`.

### Desprinderea ferestrelor

Poți desprinde o fereastră din alocarea ei în spațiul de lucru cu `Super + O`. Asta o va fixa ca fereastră plutitoare care te urmează în orice spațiu de lucru mergi. Perfect pentru playere video și altele asemenea.

![Activity Monitor desprins și plutind deasupra a două ferestre aranjate în mozaic](images/navigation-popped-window.webp)

### Spațiul de lucru scratchpad

Există un spațiu de lucru scratchpad special, pe tot ecranul, care se suprapune peste spațiul de lucru pe care te afli în momentul respectiv. Accesezi ce se află pe el folosind `Super + S` și așezi ferestre acolo folosind `Super + Alt + S`.

Funcționează bine pentru elemente de control sau un terminal cu care vrei să interacționezi rapid fără să părăsești spațiul de lucru curent.

### Consola Quake

În sfârșit, există o consolă Quake la jumătate de înălțime, care coboară peste orice spațiu de lucru pe care te afli. Comut-o cu `Super + the key above Tab` (accent grav în aspectele pentru SUA) și așază o fereastră acolo folosind `Super + Shift + the key above Tab`.

Prima dată când se deschide, pornește un terminal. Dacă ai prefera să ai acolo [agentul](32-ai.md) tău implicit, alege-l din _Configurare > Tastatură > Qconsole_. Mașinile instalate înainte ca această setare să existe rămân cu agentul până când o schimbi.

Cât timp consola ține o singură fereastră, ea coboară ca un panou centrat, în loc să acopere tot ecranul. Pune o a doua aplicație pe ea și revine la lățimea completă, ca cele două să aibă loc să stea una lângă alta.

Ca să muți o fereastră de pe scratchpad sau de pe consolă, trimite-o direct în alt spațiu de lucru cu ceva de genul `Super + Shift + 1`.

### Îți ia ceva timp să te obișnuiești!

Îți ia puțin timp să te obișnuiești să navighezi pe desktop în felul ăsta, dar odată ce o faci, îți va fi greu să te întorci la o experiență tradițională de desktop, condusă cu mouse-ul!
