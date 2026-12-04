# Navigare

Totul în Omarchy se face de la tastatură — _TOTUL!_ Când sistemul pornește prima dată, literalmente nu poți face nimic doar cu mouse-ul. Dar poți apăsa `Super + Space` ca să dezvălui Meniul Omarchy, iar de aici poți face aproape totul.

Dar meniul Omarchy nici măcar nu este gândit ca principalul mod de operare a sistemului în cea mai mare parte a timpului. Putem fi mai rapizi de atât! Toate aplicațiile cele mai importante sunt legate direct de taste rapide individuale. Pornești terminalul cu `Super + Return` și un browser cu `Super + Shift + Return`. Încearcă să le faci una după alta și vei vedea magia placării din Hyprland în acțiune:

 ![navigation-browser-terminal](images/navigation-browser-terminal.webp)

Apoi poți apăsa `Super + J` ca să le stivuiești una peste alta în loc să fie una lângă alta:

 ![navigation-stacked](images/navigation-stacked.webp)

Apasă `Super + J` din nou ca să le readuci în pozițiile lor una lângă alta. Apoi încearcă `Super + Shift + Arrow Right` în timp ce ești în browser ca să interschimbi ferestrele.

Acum încearcă `Super + Shift + T` ca să pornești monitorul de activitate Activity. Acesta va apărea ca fereastră flotantă, cu o bară de titlu de care o poți trage și cu butoane pentru a o minimiza, maximiza, placa și închide. Fiecare fereastră flotantă primește una, oriunde s-ar afla. O poți placa folosind butonul ei de placare sau `Super + T` (și apasă din nou ca să o faci iarăși flotantă, fiindcă o fereastră placată nu are bară de titlu). Acum apasă `Super + Shift + F` ca să deschizi managerul de fișiere. Vei avea o configurație ordonată în patru:

 ![navigation-fourway-tiling](images/navigation-fourway-tiling.webp)

Navighezi între ferestre ca să o activezi pe cea dorită cu `Super + Arrow`. Aceasta va schimba focalizarea și va muta cursorul în centrul noii aplicații. La marginea unui ecran, continuă spre monitorul de pe acea parte.

Dacă apeși `Super + Shift + 2`, vei muta aplicația focalizată curent pe al doilea spațiu de lucru. `Super + Shift + 1` o mută înapoi. (Iar `Super + Shift + Alt + 2` va muta aplicația focalizată curent pe al doilea spațiu de lucru fără să comuți la el).

Cu mai mult de un monitor, fiecare monitor are propriile spații de lucru de la 1 la 10. `Super + 2` merge la al doilea spațiu de lucru al monitorului pe care ești, iar bara de sus a fiecărui monitor arată propriile lui spații de lucru și pe cel pe care îl afișează. `Super + Tab` parcurge ciclic spațiile de lucru de pe monitorul pe care ești. `Super + Shift + Ctrl + Arrows` mută fereastra pe care ești pe monitorul din acea direcție, pe spațiul de lucru pe care îl afișează acesta, iar `Super + Shift + Alt + Arrows` mută spațiul de lucru pe care ești pe monitorul din acea direcție, unde preia același număr dacă este liber. Un monitor își păstrează spațiile de lucru atunci când îl deconectezi: ele se alătură celor ale altui ecran, numerotate după cele pe care acesta le are deja, și revin sub numerele lor vechi atunci când monitorul se întoarce.

Dacă ții apăsat `Super` și folosești mouse-ul ca să dai clic pe o fereastră, vei putea rearanja unde stă. Dacă ții apăsat `Super` și folosești butonul din dreapta al mouse-ului, poți redimensiona liber fereastra.

Închizi o fereastră cu `Super + W` sau `Super + Q` (și închizi toate ferestrele cu `Ctrl + Alt + Delete`).

Poți trece și pe tot ecranul cu `Super + F` sau chiar doar pe toată lățimea (păstrând bara de sus) cu `Super + Alt + F` sau pe tot ecranul în interiorul unei ferestre cu `Super + Ctrl + F` (bun pentru YouTube!).

### Aspectul dwindle vs. aspectul derulant

Aspectul implicit din Omarchy se numește dwindle. El păstrează toate ferestrele pe care le deschizi pe un singur spațiu de lucru vizibile în permanență, chiar dacă trebuie să le micșoreze.

 ![navigation-dwindle-layout](images/navigation-dwindle-layout.webp)

Dar poți alege și să transformi un spațiu de lucru în aspectul derulant, în care ferestrele sunt aliniate una lângă alta, dincolo de marginea vizibilă a afișajului. Sau îl poți face flotant, în care ferestrele se suprapun liber și le plasezi tu însuți.

Apăsarea `Super + L` transformă un singur spațiu de lucru în flotant, apăsarea din nou îl face derulant, iar o a treia apăsare îl readuce la dwindle. `Super + Alt + L` le parcurge în sens invers. O fereastră care oricum plutește — una pe care ai desprins-o cu `Super + T` sau o aplicație care se deschide întotdeauna flotantă — rămâne flotantă atunci când spațiul de lucru revine la placare. Bara de sus marchează spațiul de lucru pe care ești cu aspectul lui: un pătrat pentru dwindle, un triunghi pentru flotant și un cerc pentru derulant. Și clicul pe acel semn parcurge ciclic aspectul, la fel și tasta de afișaj de pe laptopurile care au una.

 ![navigation-scrolling-layout](images/navigation-scrolling-layout.webp)

Alegerea este per spațiu de lucru și rămâne. Așa că poți păstra spațiul de lucru 1 pe dwindle pentru navigare și spațiul de lucru 2 pe derulant pentru cod, iar ele vor reveni așa după o repornire.

Dacă dorești să folosești aspectul derulant ca implicit, poți seta asta în `~/.config/hypr/looknfeel.lua`:

```lua
hl.config({
  general = {
    layout = "scrolling",
  },
})
```

### Spații de lucru flotante

Un spațiu de lucru flotant funcționează ca un desktop tradițional: ferestrele se suprapun, iar tu le muți și le dimensionezi singur. Fiecare fereastră primește o bară de titlu în culorile temei tale, cu butoane pentru minimizare, maximizare, placare și închidere. `Super + M` minimizează și fereastra focalizată. O fereastră minimizată așteaptă în dock; dă clic pe aplicația ei ca să o readuci. Dă clic pe o fereastră ca să o aduci în față. Redimensioneaz-o de pe orice margine sau colț. Dă dublu-clic pe o bară de titlu ca să maximizezi fereastra păstrând bara de sus vizibilă, și din nou ca să îi redai dimensiunea veche. Chrome și alte browsere bazate pe Chromium, Disks și Document Viewer sar peste bara de titlu și folosesc în schimb propriul lor antet; `Super + Alt + F` le maximizează, iar `Super + M` le minimizează.

Fiecare spațiu de lucru are un dock, cu aplicațiile tale fixate, tot ce rulează și o grilă cu fiecare aplicație în spatele butonului pentru aplicații, pe care îl deschid și `Super + Alt + Space` și _Aplicații_ din meniul Omarchy. Dă clic dreapta pe o aplicație din grilă sau apasă `Delete` ca să o dezinstalezi. Dă clic pe o aplicație ca să o deschizi sau ca să îi aduci fereastra în față; dă clic din nou ca să parcurgi ciclic ferestrele ei. Files readuce doar o fereastră din spațiul de lucru pe care ești și altfel deschide una nouă, iar Terminal și Agent pornesc întotdeauna alta, deși o fereastră minimizată revine prima. Clicul din mijloc deschide o fereastră nouă. Trage o pictogramă de-a lungul dockului ca să o muți; tragerea unei aplicații care rulează printre celelalte o păstrează acolo. Dă clic dreapta ca să păstrezi o aplicație în dock, să o scoți din el sau să o închizi. Dockul rămâne vizibil cât timp un spațiu de lucru este gol, iar odată ce spațiul de lucru are o fereastră, el se ascunde până când indicatorul ajunge la marginea lui. O fereastră pe tot ecranul îl ascunde cu totul. Trage butonul pentru aplicații spre altă margine a ecranului ca să muți dockul acolo. Dă clic dreapta pe el pentru _Poziție_, ca să alegi o margine, _Aspect_, ca să setezi aspectul implicit așa cum face _Aspect > Aranjamentul spațiului de lucru_, și _Vizibilitate_, ca să păstrezi dockul întotdeauna pornit, ca prima aplicație să îl ascundă sau să îl păstrezi întotdeauna ascuns. `omarchy dock visibility always` setează asta dintr-un terminal. Pictogramele stau descoperite pe un spațiu de lucru gol și pe un raft sticlos care estompează orice se află în spatele lor odată ce spațiul de lucru are o fereastră; _Fundal_ din același meniu le păstrează în schimb întotdeauna _Sticlos_ sau _Transparent_, așa cum fac _Aspect > Dock > Fundalul dockului_ și `omarchy dock background glassy`. Poziția se află și sub _Aspect > Dock > Poziția dockului_, iar `omarchy dock position left` o setează dintr-un terminal. Aplicațiile pe care le păstrezi în dock sunt estompate cât timp nu rulează. Ca să oprești dockul, folosește _Aspect > Dock > Vizibilitatea dockului > Dezactivează dockul_ sau `omarchy dock visibility off`.

Spațiile de lucru noi și oricare cărora nu le-ai dat un aspect propriu cu `Super + L` folosesc aspectul implicit. Schimbarea celui implicit resetează la el fiecare spațiu de lucru fără ferestre, în timp ce unul cu ferestre pe el păstrează aspectul pe care îl are. O fereastră minimizată în dock contează în continuare ca fereastră pe spațiul de lucru pe care l-a părăsit. Alege-l sub _Aspect > Aranjamentul spațiului de lucru_: Placare, Flotant sau Derulant. `omarchy hyprland workspace layout default scrolling` îl setează dintr-un terminal.

### Gruparea ferestrelor

Ferestrele pot fi grupate folosind `Super + G`. Odată ce ești într-un grup, fiecare fereastră pe care o pornești cât timp acesta este activ va aparține grupului. Te poți deplasa între aceste ferestre grupate folosind `Super + Ctrl + Arrow Left/Right` sau `Super + Alt + 1/2/3/4` ca să mergi direct la ferestrele grupate, în ordine.

Poți muta o fereastră în afara grupării cu `Super + Alt + G` sau poți desface întregul grup apăsând din nou `Super + G`. În sfârșit, poți muta ferestre din afara grupului în el cu `Super + Alt + Arrows`.

### Desprinderea ferestrelor

Poți desprinde o fereastră din alocarea ei în spațiul de lucru cu `Super + O`. Asta o va fixa ca fereastră flotantă care te urmează pe orice spațiu de lucru mergi. Excelent pentru playere video și altele asemenea.

 ![navigation-popped-window](images/navigation-popped-window.webp)

### Spațiul de lucru scratchpad

Există un spațiu de lucru scratchpad special, de dimensiune completă, care se suprapune peste orice spațiu de lucru pe care ești în prezent. Accesezi ce este pe el folosind `Super + S` și plasezi ferestre acolo folosind `Super + Alt + S`.

Funcționează bine pentru controale sau un terminal cu care vrei să interacționezi rapid fără să părăsești spațiul de lucru curent.

### Consola Quake

În sfârșit, există o consolă Quake de jumătate de înălțime care coboară peste orice spațiu de lucru pe care ești în prezent. Comut-o cu `Super + the key above Tab` (accent grav pe aranjamentele US) și plasează o fereastră acolo folosind `Super + Shift + the key above Tab`.

Prima dată când se deschide, pornește agentul tău implicit sau îți cere să alegi unul dacă nu ai ales încă unul. Cât timp consola ține o singură fereastră, ea coboară ca un panou centrat, în loc să se întindă pe tot ecranul. Pune o a doua aplicație pe ea și revine la lățimea completă, ca cele două să aibă loc să stea una lângă alta.

Ca să muți o fereastră de pe scratchpad sau de pe consolă, trimite-o direct pe alt spațiu de lucru cu ceva de genul `Super + Shift + 1`.

### Cere puțin timp să te obișnuiești!

Durează puțin până te obișnuiești să navighezi pe desktopul tău așa, dar odată ce o faci, îți va fi greu să te întorci la o experiență desktop tradițională, condusă cu mouse-ul!
