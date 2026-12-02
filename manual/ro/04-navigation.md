# Navigare

Totul în Omarchy se întâmplă prin tastatură — _TOTUL!_ Când sistemul pornește prima dată, chiar nu poți face nimic doar cu mouse-ul. Dar poți apăsa `Super + Space` ca să deschizi Meniul Omarchy și de aici poți face cam totul.

Dar meniul Omarchy nici măcar nu este gândit să fie modul principal de operare a sistemului în majoritatea timpului. Putem fi mai rapizi decât atât! Toate aplicațiile cele mai importante sunt legate direct de taste rapide individuale. Pornești terminalul cu `Super + Return` și un browser cu `Super + Shift + Return`. Încearcă să le faci una după alta și vei vedea magia dispunerii în plăci din Hyprland în acțiune:

 ![navigation-browser-terminal](images/navigation-browser-terminal.webp)

Apoi poți apăsa `Super + J` ca să le stivuiești una peste alta în loc să fie una lângă alta:

 ![navigation-stacked](images/navigation-stacked.webp)

Apasă `Super + J` din nou ca să le readuci în pozițiile alăturate. Apoi încearcă `Super + Shift + Arrow Right` în browser ca să interschimbi ferestrele.

Acum încearcă `Super + Shift + T` ca să pornești monitorul de activitate. Acesta va apărea ca o fereastră plutitoare, cu o bară de titlu de care o poți trage și butoane pentru a o minimiza, maximiza, așeza în plăci și închide. Fiecare fereastră plutitoare primește una, oriunde s-ar afla. O poți așeza în plăci folosind butonul ei de așezare în plăci sau `Super + T` (și apasă din nou ca să o faci iar plutitoare, deoarece o fereastră așezată în plăci nu are bară de titlu). Acum apasă `Super + Shift + F` ca să deschizi managerul de fișiere. Vei avea o configurație ordonată în patru:

 ![navigation-fourway-tiling](images/navigation-fourway-tiling.webp)

Navighezi între ferestrele pe care vrei să le faci active cu `Super + Arrow`. Aceasta va schimba focalizarea și va muta cursorul în centrul noii aplicații. La marginea unui ecran, continuă spre monitorul de pe acea parte.

Dacă apeși `Super + Shift + 2`, vei muta aplicația focalizată curent pe al doilea spațiu de lucru. `Super + Shift + 1` o mută înapoi. (Și `Super + Shift + Alt + 2` va muta aplicația focalizată curent pe al doilea spațiu de lucru fără să comuți la el).

Cu mai mult de un monitor, fiecare monitor are propriile spații de lucru de la 1 la 10. `Super + 2` merge la al doilea spațiu de lucru al monitorului pe care te afli, iar bara de sus a fiecărui monitor arată propriile spații de lucru și pe cel pe care îl afișează. `Super + Tab` trece pe rând prin spațiile de lucru de pe monitorul pe care te afli. `Super + Shift + Ctrl + Arrows` mută fereastra pe care te afli pe monitorul din acea direcție, pe spațiul de lucru pe care îl afișează, iar `Super + Shift + Alt + Arrows` mută spațiul de lucru pe care te afli pe monitorul din acea direcție, unde preia același număr dacă este liber. Un monitor își păstrează spațiile de lucru când îl deconectezi: acestea se alătură celor ale altui ecran, numerotate după cele pe care le are deja, și revin sub numerele lor vechi când monitorul se întoarce.

Dacă ții apăsat `Super` și folosești mouse-ul ca să faci clic pe o fereastră, vei putea rearanja unde stă. Dacă ții apăsat `Super` și folosești butonul drept al mouse-ului, poți redimensiona liber fereastra.

Închizi o fereastră cu `Super + W` sau `Super + Q` (și închizi toate ferestrele cu `Ctrl + Alt + Delete`).

Poți, de asemenea, să treci pe ecran complet cu `Super + F` sau chiar doar pe lățime completă (păstrând bara de sus) cu `Super + Alt + F` sau pe ecran complet în interiorul unei ferestre cu `Super + Ctrl + F` (bun pentru YouTube!).

### Dwindle vs aspectul cu derulare

Aspectul implicit al Omarchy se numește dwindle. Păstrează toate ferestrele pe care le deschizi pe un singur spațiu de lucru vizibile tot timpul, chiar dacă trebuie să le micșoreze.

 ![navigation-dwindle-layout](images/navigation-dwindle-layout.webp)

Dar poți, de asemenea, alege să transformi un spațiu de lucru în aspectul cu derulare, unde ferestrele sunt aliniate una lângă alta, dincolo de marginea vizibilă a ecranului. Sau îl poți face plutitor, unde ferestrele se suprapun liber și le așezi tu însuți.

Apăsarea `Super + L` face un singur spațiu de lucru plutitor, apăsarea din nou îl face cu derulare, iar a treia apăsare îl readuce la dwindle. `Super + Alt + L` le parcurge în sens invers. O fereastră care oricum plutește — una pe care ai scos-o cu `Super + T` sau o aplicație care se deschide întotdeauna plutitoare — rămâne plutitoare când spațiul de lucru revine la așezarea în plăci. Bara de sus marchează spațiul de lucru pe care te afli cu aspectul său: un pătrat pentru dwindle, un triunghi pentru plutitor și un cerc pentru derulare. Și clicul pe acel semn parcurge aspectele pe rând, la fel și tasta de afișare de pe laptopurile care au una.

 ![navigation-scrolling-layout](images/navigation-scrolling-layout.webp)

Alegerea este per spațiu de lucru și se păstrează. Așadar poți păstra spațiul de lucru 1 pe dwindle pentru navigare și spațiul de lucru 2 pe derulare pentru cod, iar ele vor reveni așa după o repornire.

Dacă dorești să folosești aspectul cu derulare ca implicit, poți seta asta în `~/.config/hypr/looknfeel.lua`:

```lua
hl.config({
  general = {
    layout = "scrolling",
  },
})
```

### Spații de lucru plutitoare

Un spațiu de lucru plutitor funcționează ca un desktop tradițional: ferestrele se suprapun, iar tu le muți și le dimensionezi singur. Fiecare fereastră primește o bară de titlu în culorile temei tale, cu butoane pentru minimizare, maximizare, așezare în plăci și închidere. `Super + M` minimizează și fereastra focalizată. O fereastră minimizată așteaptă în dock; fă clic pe aplicația ei ca să o aduci înapoi. Fă clic pe o fereastră ca să o aduci în față. Redimensioneaz-o de pe orice margine sau colț. Fă dublu clic pe o bară de titlu ca să maximizezi fereastra păstrând bara de sus vizibilă, și din nou ca să îi redai dimensiunea veche. Chrome și alte browsere bazate pe Chromium, Disks și Document Viewer sar peste bara de titlu și folosesc în schimb propriul antet; `Super + Alt + F` le maximizează, iar `Super + M` le minimizează.

Fiecare spațiu de lucru are un dock, cu aplicațiile tale fixate, tot ce rulează și o grilă cu fiecare aplicație în spatele butonului pentru aplicații, pe care `Super + Alt + Space` și _Apps_ din meniul Omarchy îl deschid, de asemenea. Fă clic dreapta pe o aplicație din grilă sau apasă `Delete` ca să o dezinstalezi. Fă clic pe o aplicație ca să o deschizi sau ca să îi aduci fereastra în față; fă clic din nou ca să treci pe rând prin ferestrele ei. Files aduce înapoi doar o fereastră din spațiul de lucru pe care te afli și în rest deschide una nouă, iar Terminal și Agent pornesc întotdeauna alta, deși o fereastră minimizată revine prima. Clicul din mijloc deschide o fereastră nouă. Trage o pictogramă de-a lungul dock-ului ca să o muți; tragerea unei aplicații care rulează printre celelalte o păstrează acolo. Fă clic dreapta ca să păstrezi o aplicație în dock, să o scoți sau să o închizi. Dock-ul rămâne vizibil cât timp un spațiu de lucru este gol, iar odată ce spațiul de lucru are o fereastră, se ascunde până când indicatorul ajunge la marginea lui. O fereastră pe ecran complet îl ascunde cu totul. Trage butonul pentru aplicații spre altă margine a ecranului ca să muți dock-ul acolo. Fă clic dreapta pe el pentru _Position_, ca să alegi o margine, _Layout_, ca să setezi aspectul implicit așa cum face _Appearance > Workspace Layout_, și _Visibility_, ca să ții dock-ul mereu activat, să faci ca prima aplicație să îl ascundă sau să îl ții mereu ascuns. `omarchy dock visibility always` setează asta dintr-un terminal. Pictogramele stau goale pe orice se află în spatele lor; _Backdrop_ din același meniu pune un raft estompat sub ele, așa cum fac _Appearance > Dock > Dock Backdrop_ și `omarchy dock backdrop on`. Poziția se află și sub _Appearance > Dock > Dock Position_, iar `omarchy dock position left` o setează dintr-un terminal. Aplicațiile pe care le păstrezi în dock sunt estompate cât timp nu rulează. Ca să dezactivezi dock-ul, folosește _Appearance > Dock > Dock Visibility > Disable Dock_ sau `omarchy dock visibility off`.

Spațiile de lucru noi și oricare cărora nu le-ai dat un aspect propriu cu `Super + L` folosesc aspectul implicit. Schimbarea celui implicit resetează la el fiecare spațiu de lucru fără ferestre, în timp ce unul cu ferestre pe el păstrează aspectul pe care îl are. O fereastră minimizată în dock contează în continuare ca o fereastră pe spațiul de lucru pe care l-a părăsit. Alege-l sub _Appearance > Workspace Layout_: Tiling, Floating sau Scrolling. `omarchy hyprland workspace layout default scrolling` îl setează dintr-un terminal.

### Gruparea ferestrelor

Ferestrele pot fi grupate folosind `Super + G`. Odată ce ești într-un grup, fiecare fereastră pe care o pornești cât timp acesta este activ va aparține grupului. Te poți deplasa între aceste ferestre grupate folosind `Super + Ctrl + Arrow Left/Right` sau `Super + Alt + 1/2/3/4` ca să mergi direct la ferestrele grupate în ordine.

Poți muta o fereastră în afara grupării cu `Super + Alt + G` sau poți desface întregul grup apăsând `Super + G` din nou. În sfârșit, poți muta ferestre din afara grupului în el cu `Super + Alt + Arrows`.

### Scoaterea ferestrelor

Poți scoate o fereastră din alocarea ei de spațiu de lucru cu `Super + O`. Asta o va fixa ca o fereastră plutitoare care te urmează pe orice spațiu de lucru mergi. Excelent pentru playere video și altele asemenea.

 ![navigation-popped-window](images/navigation-popped-window.webp)

### Spațiul de lucru scratchpad

Există un spațiu de lucru scratchpad special, de dimensiune completă, care se suprapune peste orice spațiu de lucru pe care te afli în prezent. Accesezi ce se află pe el folosind `Super + S` și așezi ferestre acolo folosind `Super + Alt + S`.

Funcționează bine pentru controale sau un terminal cu care vrei să interacționezi rapid fără să părăsești spațiul de lucru curent.

### Consola Quake

În sfârșit, există o consolă Quake la jumătate de înălțime care coboară peste orice spațiu de lucru pe care te afli în prezent. Comut-o cu `Super + the key above Tab` (accent grav pe aspectele US) și așază o fereastră acolo folosind `Super + Shift + the key above Tab`.

Prima dată când se deschide, pornește agentul tău implicit sau îți cere să alegi unul dacă nu ai ales încă unul. Cât timp consola ține o singură fereastră, coboară ca un panou centrat, în loc să acopere ecranul. Pune o a doua aplicație pe ea și revine la lățimea completă, astfel încât cele două au loc să stea una lângă alta.

Ca să muți o fereastră de pe scratchpad sau de pe consolă, trimite-o direct pe alt spațiu de lucru cu ceva de genul `Super + Shift + 1`.

### Durează ceva până te obișnuiești!

Durează puțin până te obișnuiești să navighezi pe desktopul tău așa, dar odată ce o faci, va fi greu să te întorci la o experiență desktop tradițională, condusă cu mouse-ul!
