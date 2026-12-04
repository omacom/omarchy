# Navigare

Totul în Omarchy se face de la tastatură — _TOTUL!_ Când sistemul pornește pentru prima dată, primești un spațiu de lucru gol, cu bara de sus și dock-ul, și poți da clic pe o aplicație din dock sau pe logo-ul Omarchy din bară. Dar calea rapidă este să apeși `Super + Space` pentru a deschide Meniul Omarchy, iar de aici poți face aproape orice.

Dar meniul Omarchy nici măcar nu este gândit să fie principalul mod de a folosi sistemul în cea mai mare parte a timpului. Putem face lucrurile și mai rapid decât atât! Toate aplicațiile cele mai importante sunt legate direct de taste rapide individuale. Pornești terminalul cu `Super + Return` și un browser cu `Super + Shift + Return`. Încearcă să le faci pe rând, una după alta, și vei vedea în acțiune magia aranjării în mozaic din Hyprland:

 ![navigation-browser-terminal](images/navigation-browser-terminal.webp)

Apoi poți apăsa `Super + J` pentru a le stivui una peste alta în loc să stea una lângă alta:

 ![navigation-stacked](images/navigation-stacked.webp)

Apasă din nou `Super + J` pentru a le readuce în pozițiile lor una lângă alta. Apoi încearcă `Super + Shift + Arrow Right` în timp ce ești în browser, pentru a schimba ferestrele între ele.

Acum încearcă `Super + Shift + T` pentru a porni monitorul Activity. Acesta va apărea ca o fereastră plutitoare, cu o bară de titlu de care o poți trage și cu butoane pentru a o minimiza, maximiza, aranja în mozaic și închide. Fiecare fereastră plutitoare primește una, oriunde s-ar afla. O poți aranja în mozaic folosind butonul ei de aranjare în mozaic sau `Super + T` (și apasă din nou aceeași combinație pentru a o face din nou plutitoare, deoarece o fereastră aranjată în mozaic nu are bară de titlu). Acum apasă `Super + Shift + F` pentru a deschide managerul de fișiere. Vei avea o configurație ordonată în patru direcții:

 ![navigation-fourway-tiling](images/navigation-fourway-tiling.webp)

Navighezi între ferestre pentru a activa fereastra dorită cu `Super + Arrow`. Acest lucru va schimba focalizarea și va muta cursorul în centrul noii aplicații. La marginea unui ecran, continuă spre monitorul de pe acea parte.

Dacă apeși `Super + Shift + 2`, vei muta aplicația activă în prezent pe al doilea spațiu de lucru. `Super + Shift + 1` o mută înapoi. (Și `Super + Shift + Alt + 2` va muta aplicația activă în prezent pe al doilea spațiu de lucru fără să comute la acesta).

Cu mai mult de un monitor, fiecare monitor are propriile spații de lucru de la 1 la 10. `Super + 2` merge la al doilea spațiu de lucru al monitorului pe care te afli, iar bara de sus a fiecărui monitor arată propriile spații de lucru și pe cel pe care îl afișează. `Super + Tab` trece pe rând prin spațiile de lucru ale monitorului pe care te afli. `Super + Shift + Ctrl + Arrows` mută fereastra pe care te afli pe monitorul din acea direcție, pe spațiul de lucru pe care îl afișează acesta, iar `Super + Shift + Alt + Arrows` mută spațiul de lucru pe care te afli pe monitorul din acea direcție, unde preia același număr dacă este liber. Un monitor își păstrează spațiile de lucru când îl deconectezi: acestea se alătură celor ale altui ecran, numerotate după cele pe care le are deja, și revin sub numerele lor vechi când monitorul se întoarce.

Dacă ții apăsat `Super` și folosești mouse-ul pentru a da clic pe o fereastră, vei putea rearanja unde stă aceasta. Dacă ții apăsat `Super` și folosești butonul din dreapta al mouse-ului, poți redimensiona liber fereastra.

Închizi o fereastră cu `Super + W` sau `Super + Q` (și închizi toate ferestrele cu `Ctrl + Alt + Delete`).

Poți trece și pe tot ecranul cu `Super + F` sau chiar doar pe toată lățimea (păstrând bara de sus) cu `Super + Alt + F` sau pe tot ecranul în interiorul unei ferestre cu `Super + Ctrl + F` (bun pentru YouTube!).

### Aspectul dwindle vs. aspectul cu derulare

Aspectul implicit al Omarchy se numește dwindle. Acesta păstrează toate ferestrele pe care le deschizi pe un singur spațiu de lucru vizibile în permanență, chiar dacă trebuie să le micșoreze.

 ![navigation-dwindle-layout](images/navigation-dwindle-layout.webp)

Dar poți alege și să transformi un spațiu de lucru în aspectul cu derulare, unde ferestrele sunt aliniate una lângă alta, dincolo de marginea vizibilă a ecranului. Sau îl poți face plutitor, unde ferestrele se suprapun liber și le așezi tu singur.

Apăsarea lui `Super + L` transformă un singur spațiu de lucru în plutitor, apăsarea din nou îl transformă în aspect cu derulare, iar o a treia apăsare îl readuce la dwindle. `Super + Alt + L` trece prin ele în sens invers. O fereastră care oricum plutește — una pe care ai desprins-o cu `Super + T` sau o aplicație care se deschide întotdeauna plutitoare — rămâne plutitoare când spațiul de lucru revine la aranjarea în mozaic. Bara de sus marchează spațiul de lucru pe care te afli cu aspectul său: un pătrat pentru dwindle, un triunghi pentru plutitor și un cerc pentru derulare. Și clicul pe acel semn trece pe rând prin aspecte, la fel ca tasta de afișare de pe laptopurile care au una.

 ![navigation-scrolling-layout](images/navigation-scrolling-layout.webp)

Alegerea este per spațiu de lucru și se păstrează. Așa că poți ține spațiul de lucru 1 pe dwindle pentru navigare și spațiul de lucru 2 pe derulare pentru cod, iar ele vor reveni așa după o repornire.

Dacă dorești să folosești aspectul cu derulare ca implicit, poți seta acest lucru în `~/.config/hypr/looknfeel.lua`:

```lua
hl.config({
  general = {
    layout = "scrolling",
  },
})
```

### Spații de lucru plutitoare

Un spațiu de lucru plutitor funcționează ca un desktop tradițional: ferestrele se suprapun, iar tu le muți și le dimensionezi singur. Fiecare fereastră primește o bară de titlu în culorile temei tale, cu butoane pentru minimizare, maximizare, aranjare în mozaic și închidere. `Super + M` minimizează și fereastra activă. O fereastră minimizată așteaptă în dock; dă clic pe aplicația ei pentru a o readuce. Dă clic pe o fereastră pentru a o aduce în față. Redimensioneaz-o din orice margine sau colț. Dă dublu clic pe o bară de titlu pentru a maximiza fereastra păstrând bara de sus vizibilă și din nou pentru a-i reda dimensiunea veche. Chrome și alte browsere bazate pe Chromium primesc aceeași bară de titlu, deoarece Omarchy le setează să folosească bara de titlu a sistemului. Un browser pe care l-ai comutat înapoi la cadrul său propriu sare peste bara de titlu și folosește în schimb propriul antet; `Super + Alt + F` îl maximizează, iar `Super + M` îl minimizează.

Fiecare spațiu de lucru are un dock, cu aplicațiile tale fixate, tot ce rulează și o grilă cu fiecare aplicație în spatele butonului pentru aplicații, pe care `Super + Alt + Space` și _Apps_ din meniul Omarchy îl deschid, de asemenea. Dă clic dreapta pe o aplicație din grilă sau apasă `Delete` pentru a o dezinstala. Dă clic pe o aplicație pentru a o deschide sau pentru a-i aduce fereastra în față; dă clic din nou pentru a trece pe rând prin ferestrele ei. Files aduce înapoi doar o fereastră din spațiul de lucru pe care te afli și, în caz contrar, deschide una nouă, iar Terminal și Agent pornesc întotdeauna încă una, deși o fereastră minimizată revine prima. Un clic cu butonul din mijloc deschide o fereastră nouă. Trage o pictogramă de-a lungul dock-ului pentru a o muta; tragerea unei aplicații care rulează printre celelalte o păstrează acolo. Dă clic dreapta pentru a păstra o aplicație în dock, pentru a o scoate de acolo sau pentru a o închide. Dock-ul rămâne vizibil cât timp un spațiu de lucru este gol, iar odată ce spațiul de lucru are o fereastră, se ascunde până când indicatorul ajunge la marginea sa. O fereastră pe tot ecranul îl ascunde complet. Trage butonul pentru aplicații spre o altă margine a ecranului pentru a muta dock-ul acolo. Dă clic dreapta pe el pentru _Position_, pentru a alege o margine, _Layout_, pentru a seta aspectul implicit așa cum face _Appearance > Workspace Layout_, și _Visibility_, pentru a ține dock-ul mereu vizibil, pentru a lăsa prima aplicație să îl ascundă sau pentru a-l ține mereu ascuns. `omarchy dock visibility always` setează acest lucru dintr-un terminal. Pictogramele stau simple pe un spațiu de lucru gol și pe un raft sticlos care estompează tot ce se află în spatele lor odată ce spațiul de lucru are o fereastră; _Background_ din același meniu le păstrează în schimb mereu _Glassy_ sau _Clear_, așa cum fac _Appearance > Dock > Dock Background_ și `omarchy dock background glassy`. Poziția se află și sub _Appearance > Dock > Dock Position_, iar `omarchy dock position left` o setează dintr-un terminal. Aplicațiile pe care le păstrezi în dock sunt estompate cât timp nu rulează. Pentru a opri dock-ul, folosește _Appearance > Dock > Dock Visibility > Disable Dock_ sau `omarchy dock visibility off`.

Spațiile de lucru noi și oricare cărora nu le-ai dat un aspect propriu cu `Super + L` folosesc aspectul implicit. Schimbarea aspectului implicit resetează la acesta fiecare spațiu de lucru fără ferestre, în timp ce unul cu ferestre pe el păstrează aspectul pe care îl are. O fereastră minimizată în dock contează în continuare ca o fereastră pe spațiul de lucru pe care l-a părăsit. Alege-l sub _Appearance > Workspace Layout_: Tiling, Floating sau Scrolling. `omarchy hyprland workspace layout default scrolling` îl setează dintr-un terminal.

### Gruparea ferestrelor

Ferestrele pot fi grupate folosind `Super + G`. Odată ce ești într-un grup, fiecare fereastră pe care o pornești cât timp acesta este activ va aparține grupului. Te poți deplasa între aceste ferestre grupate folosind `Super + Ctrl + Arrow Left/Right` sau `Super + Alt + 1/2/3/4` pentru a merge direct la ferestrele grupate, în ordine.

Poți scoate o fereastră din grupare cu `Super + Alt + G` sau poți desface întregul grup apăsând din nou `Super + G`. În cele din urmă, poți muta ferestrele din afara grupului în acesta cu `Super + Alt + Arrows`.

### Desprinderea ferestrelor

Poți desprinde o fereastră din alocarea spațiului său de lucru cu `Super + O`. Asta o va fixa ca fereastră plutitoare care te urmează pe orice spațiu de lucru mergi. Excelent pentru playerele video și altele asemenea.

 ![navigation-popped-window](images/navigation-popped-window.webp)

### Spațiul de lucru scratchpad

Există un spațiu de lucru scratchpad special, pe tot ecranul, care se suprapune peste orice spațiu de lucru te afli în prezent. Accesezi ce se află pe el folosind `Super + S` și așezi ferestre acolo folosind `Super + Alt + S`.

Funcționează bine pentru controale sau pentru un terminal cu care vrei să interacționezi rapid fără să părăsești spațiul de lucru actual.

### Consola Quake

În cele din urmă, există o consolă Quake de jumătate de înălțime care coboară peste orice spațiu de lucru te afli în prezent. Activeaz-o și dezactiveaz-o cu `Super + the key above Tab` (grave pe dispunerile US) și așază o fereastră acolo folosind `Super + Shift + the key above Tab`.

Prima dată când se deschide, pornește agentul tău implicit sau îți cere să alegi unul dacă nu ai ales încă niciunul. Cât timp consola conține o singură fereastră, coboară ca un panou centrat, în loc să se întindă pe tot ecranul. Pune o a doua aplicație pe ea și revine la lățimea completă, astfel încât cele două să aibă loc să stea una lângă alta.

Pentru a muta o fereastră de pe scratchpad sau de pe consolă, trimite-o direct pe un alt spațiu de lucru cu ceva de genul `Super + Shift + 1`.

### Durează puțin până te obișnuiești!

Durează puțin până te obișnuiești să navighezi pe desktop în acest fel, dar odată ce o faci, va fi greu să te întorci la o experiență desktop tradițională, bazată pe mouse!
