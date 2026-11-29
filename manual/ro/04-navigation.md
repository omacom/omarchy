# Navigare

Totul în Omarchy se face de la tastatură — _TOTUL!_ Când sistemul pornește prima dată, efectiv nu poți face nimic doar cu mouse-ul. Dar poți apăsa `Super + Space` ca să afișezi Meniul Omarchy, iar de aici poți face cam tot.

Dar meniul Omarchy nici măcar nu este gândit să fie modul principal de operare a sistemului în cea mai mare parte a timpului. Putem merge mai repede de atât! Toate aplicațiile cele mai importante sunt legate direct de taste rapide individuale. Pornești terminalul cu `Super + Return` și un browser cu `Super + Shift + Return`. Încearcă să le faci una după alta și vei vedea magia placării din Hyprland în acțiune:

 ![navigation-browser-terminal](images/navigation-browser-terminal.webp)

Apoi poți apăsa `Super + J` ca să le stivuiești una peste alta în loc de una lângă alta:

 ![navigation-stacked](images/navigation-stacked.webp)

Apasă din nou `Super + J` ca să le readuci în pozițiile una lângă alta. Apoi încearcă `Super + Shift + Arrow Right` cât timp ești în browser ca să interschimbi ferestrele.

Acum încearcă `Super + Shift + T` ca să pornești monitorul Activity. Acesta va apărea ca o fereastră plutitoare, cu o bară de titlu de care s-o tragi și butoane ca s-o minimizezi, s-o maximizezi și s-o închizi. Fiecare fereastră plutitoare primește una, oriunde s-ar afla. O poți placa folosind `Super + T` (și apasă din nou ca s-o faci plutitoare la loc). Acum apasă `Super + Shift + F` ca să deschizi managerul de fișiere. Vei avea o configurație îngrijită în patru direcții:

 ![navigation-fourway-tiling](images/navigation-fourway-tiling.webp)

Navighezi între ferestre ca să o activezi pe cea dorită cu `Super + Arrow`. Asta va schimba focalizarea și va muta cursorul în centrul noii aplicații. La marginea unui ecran, continuă spre monitorul din acea parte.

Dacă apeși `Super + Shift + 2`, vei muta aplicația focalizată în prezent pe al doilea spațiu de lucru. `Super + Shift + 1` o mută înapoi. (Iar `Super + Shift + Alt + 2` va muta aplicația focalizată în prezent pe al doilea spațiu de lucru fără să comuți la el).

Cu mai mult de un monitor, fiecare monitor are propriile spații de lucru de la 1 la 10. `Super + 2` merge la al doilea spațiu de lucru al monitorului pe care te afli, iar bara de sus a fiecărui monitor arată propriile spații de lucru și pe cel pe care îl afișează. `Super + Tab` parcurge ciclic spațiile de lucru de pe monitorul pe care te afli. `Super + Shift + Ctrl + Arrows` mută fereastra pe care te afli pe monitorul din acea direcție, pe spațiul de lucru pe care îl afișează, iar `Super + Shift + Alt + Arrows` mută spațiul de lucru pe care te afli pe monitorul din acea direcție, unde ia același număr dacă este liber. Un monitor își păstrează spațiile de lucru când îl deconectezi: ele se alătură celor ale altui ecran, numerotate după cele pe care le are deja, și revin sub numerele lor vechi când monitorul se întoarce.

Dacă ții apăsat `Super` și folosești mouse-ul ca să faci clic pe o fereastră, vei putea rearanja unde stă. Dacă ții apăsat `Super` și folosești butonul din dreapta al mouse-ului, poți redimensiona liber fereastra.

Închizi o fereastră cu `Super + W` sau `Super + Q` (și închizi toate ferestrele cu `Ctrl + Alt + Delete`).

Poți trece și pe tot ecranul cu `Super + F`, sau chiar doar pe toată lățimea (păstrând bara de sus) cu `Super + Alt + F`, sau pe tot ecranul în interiorul unei ferestre cu `Super + Ctrl + F` (bun pentru YouTube!).

### Aspectul dwindle vs. aspectul derulant

Aspectul implicit din Omarchy se numește dwindle. Păstrează toate ferestrele pe care le deschizi pe un singur spațiu de lucru vizibile tot timpul, chiar dacă trebuie să le micșoreze.

 ![navigation-dwindle-layout](images/navigation-dwindle-layout.webp)

Dar poți alege și să transformi un spațiu de lucru în aspectul derulant, în care ferestrele sunt aliniate una lângă alta, dincolo de marginea vizibilă a ecranului. Sau îl poți face plutitor, în care ferestrele se suprapun liber și le așezi tu însuți.

Apăsarea `Super + L` transformă un singur spațiu de lucru în plutitor, apăsarea din nou îl transformă în derulant, iar a treia apăsare îl readuce la dwindle. `Super + Alt + L` le parcurge în sens invers. O fereastră care oricum plutește — una pe care ai scos-o cu `Super + T` sau o aplicație care se deschide mereu plutitoare — rămâne plutitoare când spațiul de lucru revine la placare. Bara de sus marchează spațiul de lucru pe care te afli cu aspectul lui: un pătrat pentru dwindle, un triunghi pentru plutitor și un cerc pentru derulant. Și clicul pe acel marcaj comută ciclic aspectul, la fel și tasta de afișaj de pe laptopurile care au una.

 ![navigation-scrolling-layout](images/navigation-scrolling-layout.webp)

Alegerea este per spațiu de lucru și rămâne. Așa că poți păstra spațiul de lucru 1 pe dwindle pentru navigare și spațiul de lucru 2 pe derulant pentru cod, și vor reveni la fel după o repornire.

Dacă vrei să folosești aspectul derulant ca implicit, îl poți seta în `~/.config/hypr/looknfeel.lua`:

```lua
hl.config({
  general = {
    layout = "scrolling",
  },
})
```

### Spații de lucru plutitoare

Un spațiu de lucru plutitor funcționează ca un desktop tradițional: ferestrele se suprapun, iar tu le muți și le dimensionezi singur. Fiecare fereastră primește o bară de titlu în culorile temei tale, cu butoane pentru minimizare, maximizare și închidere. `Super + M` minimizează și fereastra focalizată. O fereastră minimizată așteaptă în dock; fă clic pe aplicația ei ca s-o aduci înapoi. Fă clic pe o fereastră ca s-o aduci în față. Redimensioneaz-o de pe orice margine sau colț. Fă dublu clic pe o bară de titlu ca să maximizezi fereastra păstrând bara de sus vizibilă, și din nou ca să revină la dimensiunea veche. Chrome și alte browsere bazate pe Chromium, Disks și Document Viewer sar peste bara de titlu și folosesc în schimb propriul antet; `Super + Alt + F` le maximizează, iar `Super + M` le minimizează.

Fiecare spațiu de lucru are un dock, cu aplicațiile tale fixate, tot ce rulează și o grilă cu fiecare aplicație în spatele butonului de aplicații, pe care `Super + Alt + Space` și _Aplicații_ din meniul Omarchy îl deschid de asemenea. Fă clic dreapta pe o aplicație din grilă sau apasă `Delete` ca s-o dezinstalezi. Fă clic pe o aplicație ca s-o deschizi sau ca să-i aduci fereastra în față; fă clic din nou ca să parcurgi ciclic ferestrele ei. Files readuce doar o fereastră de pe spațiul de lucru pe care te afli și altfel deschide una nouă, iar Terminal și Agent pornesc mereu alta, deși o fereastră minimizată revine prima. Clicul din mijloc deschide o fereastră nouă. Trage o pictogramă de-a lungul dockului ca s-o muți; tragerea unei aplicații care rulează printre celelalte o păstrează acolo. Fă clic dreapta ca să păstrezi o aplicație în dock, s-o scoți sau să o închizi. Dockul rămâne afișat cât timp un spațiu de lucru este gol, iar odată ce spațiul de lucru are o fereastră, se ascunde până când indicatorul ajunge la marginea lui. O fereastră pe tot ecranul îl ascunde complet. Trage butonul de aplicații spre altă margine a ecranului ca să muți dockul acolo. Fă clic dreapta pe el pentru _Poziție_, ca să alegi o margine, _Aspect_, ca să setezi aspectul implicit așa cum face _Aspect > Aspectul spațiului de lucru_, și _Vizibilitate_, ca să ții dockul mereu activ, să-l ascundă prima aplicație sau să-l ții mereu ascuns. `omarchy dock visibility always` setează asta dintr-un terminal. Poziția se află și la _Aspect > Dock > Poziția dockului_, iar `omarchy dock position left` o setează dintr-un terminal. Aplicațiile pe care le păstrezi în dock sunt estompate cât timp nu rulează. Ca să limitezi dockul la spațiile de lucru plutitoare, folosește _Aspect > Dock > Dock doar pe spațiile plutitoare_ sau `omarchy dock tiling off`.

Spațiile de lucru noi și oricare cărora nu le-ai dat un aspect propriu cu `Super + L` folosesc aspectul implicit. Schimbarea celui implicit resetează la el fiecare spațiu de lucru fără ferestre, în timp ce unul cu ferestre pe el păstrează aspectul pe care îl are. O fereastră minimizată în dock contează în continuare ca fereastră pe spațiul de lucru pe care l-a părăsit. Alege-l la _Aspect > Aspectul spațiului de lucru_: Placare, Plutitor sau Derulant. `omarchy hyprland workspace layout default scrolling` setează asta dintr-un terminal.

### Gruparea ferestrelor

Ferestrele pot fi grupate folosind `Super + G`. Odată ce ești într-un grup, fiecare fereastră pe care o pornești cât timp acesta este activ va aparține grupului. Te poți deplasa între aceste ferestre grupate folosind `Super + Ctrl + Arrow Left/Right` sau `Super + Alt + 1/2/3/4` ca să mergi direct la ferestrele grupate, în ordine.

Poți muta o fereastră în afara grupării cu `Super + Alt + G` sau poți desface întregul grup apăsând din nou `Super + G`. În fine, poți muta ferestre din afara grupului în el cu `Super + Alt + Arrows`.

### Scoaterea ferestrelor

Poți scoate o fereastră din alocarea spațiului ei de lucru cu `Super + O`. Asta o va fixa ca fereastră plutitoare care te urmează pe orice spațiu de lucru mergi. Perfect pentru playere video și altele asemenea.

 ![navigation-popped-window](images/navigation-popped-window.webp)

### Spațiul de lucru scratchpad

Există un spațiu de lucru scratchpad special, pe tot ecranul, care se suprapune peste spațiul de lucru pe care te afli în prezent. Accesezi ce este pe el folosind `Super + S` și așezi ferestre acolo folosind `Super + Alt + S`.

Funcționează bine pentru comenzi sau un terminal cu care vrei să interacționezi rapid fără să părăsești spațiul de lucru curent.

### Consola Quake

În fine, există o consolă Quake la jumătate de înălțime care coboară peste spațiul de lucru pe care te afli în prezent. Comut-o cu `Super + the key above Tab` (accent grav pe dispunerile US) și așază o fereastră acolo folosind `Super + Shift + the key above Tab`.

Prima dată când se deschide, pornește agentul tău implicit sau îți cere să alegi unul dacă nu ai ales încă unul. Cât timp consola ține o singură fereastră, coboară ca un panou centrat, în loc să acopere ecranul. Pune o a doua aplicație pe ea și revine la lățimea completă, ca cele două să aibă loc să stea una lângă alta.

Ca să muți o fereastră de pe scratchpad sau de pe consolă, trimite-o direct pe alt spațiu de lucru cu ceva de genul `Super + Shift + 1`.

### Durează ceva până te obișnuiești!

Durează puțin până te obișnuiești să navighezi pe desktop așa, dar odată ce o faci, îți va fi greu să te întorci la o experiență tradițională de desktop condusă cu mouse-ul!
