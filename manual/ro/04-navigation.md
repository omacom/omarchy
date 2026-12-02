# Navigare

Totul în Omarchy se face de pe tastatură — _TOTUL!_ Când sistemul pornește prima dată, literalmente nu poți face nimic doar cu mouse-ul. Dar poți apăsa `Super + Space` pentru a afișa Omarchy Menu și de aici poți face aproape totul.

Dar Omarchy Menu nu este nici măcar gândit să fie modul principal de operare a sistemului în cea mai mare parte a timpului. Putem merge mai repede de atât! Toate aplicațiile cele mai importante sunt legate direct de taste rapide individuale. Pornești terminalul cu `Super + Return` și un browser cu `Super + Shift + Return`. Încearcă să le faci una după alta și vei vedea magia funcției de tiling din Hyprland în acțiune:

 ![navigation-browser-terminal](images/navigation-browser-terminal.webp)

Apoi poți apăsa `Super + J` pentru a le stivui una peste alta în loc să le așezi una lângă alta:

 ![navigation-stacked](images/navigation-stacked.webp)

Apasă din nou `Super + J` pentru a le readuce în pozițiile lor una lângă alta. Apoi încearcă `Super + Shift + Arrow Right` cât timp ești în browser pentru a schimba ferestrele între ele.

Acum încearcă `Super + Shift + T` pentru a porni Activity monitor. Acesta va apărea ca o fereastră flotantă, cu o bară de titlu de care o poți trage și cu butoane pentru minimizare, maximizare, așezare în mozaic și închidere. Fiecare fereastră flotantă primește una, oriunde s-ar afla. O poți așeza în mozaic folosind butonul ei de așezare în mozaic sau `Super + T` (și apasă din nou pentru a o face din nou flotantă, deoarece o fereastră așezată în mozaic nu are bară de titlu). Acum apasă `Super + Shift + F` pentru a deschide managerul de fișiere. Vei avea o configurație îngrijită în patru direcții:

 ![navigation-fourway-tiling](images/navigation-fourway-tiling.webp)

Navighezi între ferestrele pe care vrei să le activezi cu `Super + Arrow`. Aceasta va schimba focalizarea și va muta cursorul în centrul noii aplicații. La marginea unui ecran, continuă către monitorul din acea parte.

Dacă apeși `Super + Shift + 2`, vei muta aplicația focalizată în prezent pe al doilea spațiu de lucru. `Super + Shift + 1` o mută înapoi. (Iar `Super + Shift + Alt + 2` va muta aplicația focalizată în prezent pe al doilea spațiu de lucru fără să comute la el).

Cu mai mult de un monitor, fiecare monitor are propriile spații de lucru de la 1 la 10. `Super + 2` merge la al doilea spațiu de lucru al monitorului pe care te afli, iar bara de sus a fiecărui monitor arată propriile spații de lucru și pe cel pe care îl afișează. `Super + Tab` parcurge ciclic spațiile de lucru de pe monitorul pe care te afli. `Super + Shift + Ctrl + Arrows` mută fereastra pe care te afli pe monitorul din acea direcție, pe spațiul de lucru pe care îl afișează acesta, iar `Super + Shift + Alt + Arrows` mută spațiul de lucru pe care te afli pe monitorul din acea direcție, unde preia același număr dacă este liber. Un monitor își păstrează spațiile de lucru când îl deconectezi: acestea se alătură celor ale altui ecran, numerotate după cele pe care le are deja acesta, și revin sub numerele lor vechi când monitorul se întoarce.

Dacă ții apăsat `Super` și folosești mouse-ul pentru a face clic pe o fereastră, vei putea rearanja unde se află aceasta. Dacă ții apăsat `Super` și folosești butonul din dreapta al mouse-ului, poți redimensiona liber fereastra.

Închizi o fereastră cu `Super + W` sau `Super + Q` (și închizi toate ferestrele cu `Ctrl + Alt + Delete`).

De asemenea, poți trece pe tot ecranul cu `Super + F` sau chiar doar pe toată lățimea (păstrând bara de sus) cu `Super + Alt + F` sau pe tot ecranul în interiorul unei ferestre cu `Super + Ctrl + F` (bun pentru YouTube!).

### Aspectul dwindle vs. aspectul derulant

Aspectul implicit al Omarchy se numește dwindle. El menține toate ferestrele pe care le deschizi pe un singur spațiu de lucru vizibile în permanență, chiar dacă trebuie să le micșoreze.

 ![navigation-dwindle-layout](images/navigation-dwindle-layout.webp)

Dar poți alege și să transformi un spațiu de lucru în aspectul derulant, în care ferestrele sunt aliniate una lângă alta, dincolo de marginea vizibilă a ecranului. Sau îl poți face flotant, în care ferestrele se suprapun liber și le așezi tu însuți.

Apăsarea `Super + L` transformă un singur spațiu de lucru în flotant, apăsarea din nou îl transformă în derulant, iar a treia apăsare îl readuce la dwindle. `Super + Alt + L` le parcurge în sens invers. O fereastră care oricum plutește — una pe care ai desprins-o cu `Super + T` sau o aplicație care se deschide întotdeauna flotantă — rămâne flotantă când spațiul de lucru revine la tiling. Bara de sus marchează spațiul de lucru pe care te afli cu aspectul lui: un pătrat pentru dwindle, un triunghi pentru flotant și un cerc pentru derulant. Și făcând clic pe acel semn parcurgi ciclic aspectele, la fel și cu tasta de afișare de pe laptopurile care au una.

 ![navigation-scrolling-layout](images/navigation-scrolling-layout.webp)

Alegerea este per spațiu de lucru și rămâne. Așa că poți păstra spațiul de lucru 1 pe dwindle pentru navigare și spațiul de lucru 2 pe derulant pentru cod și vor reveni astfel după o repornire.

Dacă dorești să folosești aspectul derulant ca aspect implicit, poți seta asta în `~/.config/hypr/looknfeel.lua`:

```lua
hl.config({
  general = {
    layout = "scrolling",
  },
})
```

### Spații de lucru flotante

Un spațiu de lucru flotant funcționează ca un desktop tradițional: ferestrele se suprapun, iar tu le muți și le dimensionezi singur. Fiecare fereastră primește o bară de titlu în culorile temei tale, cu butoane pentru minimizare, maximizare, așezare în mozaic și închidere. Și `Super + M` minimizează fereastra focalizată. O fereastră minimizată așteaptă în dock; fă clic pe aplicația ei pentru a o readuce. Fă clic pe o fereastră pentru a o aduce în față. Redimensioneaz-o de pe orice margine sau colț. Fă dublu clic pe o bară de titlu pentru a maximiza fereastra păstrând bara de sus la vedere și din nou pentru a-i reda dimensiunea veche. Chrome și alte browsere bazate pe Chromium, Disks și Document Viewer sar peste bara de titlu și folosesc în schimb propriul antet; `Super + Alt + F` le maximizează, iar `Super + M` le minimizează.

Fiecare spațiu de lucru are un dock, cu aplicațiile tale fixate, tot ce rulează și o grilă cu fiecare aplicație în spatele butonului de aplicații, pe care îl deschid și `Super + Alt + Space` și _Apps_ din Omarchy Menu. Fă clic dreapta pe o aplicație din grilă sau apasă `Delete` pentru a o dezinstala. Fă clic pe o aplicație pentru a o deschide sau pentru a-i aduce fereastra în față; fă clic din nou pentru a parcurge ciclic ferestrele ei. Files readuce doar o fereastră din spațiul de lucru pe care te afli și în rest deschide una nouă, iar Terminal și Agent pornesc întotdeauna încă una, deși o fereastră minimizată revine prima. Clicul de mijloc deschide o fereastră nouă. Trage o pictogramă de-a lungul dock-ului pentru a o muta; trăgând o aplicație care rulează printre celelalte o păstrează acolo. Fă clic dreapta pentru a păstra o aplicație în dock, a o scoate sau a o închide. Dock-ul rămâne afișat cât timp un spațiu de lucru este gol, iar odată ce spațiul de lucru are o fereastră, acesta se ascunde până când indicatorul ajunge la marginea lui. O fereastră pe tot ecranul îl ascunde cu totul. Trage butonul de aplicații către o altă margine a ecranului pentru a muta dock-ul acolo. Fă clic dreapta pe el pentru _Position_, pentru a alege o margine, _Layout_, pentru a seta aspectul implicit așa cum face _Appearance > Workspace Layout_, și _Visibility_, pentru a menține dock-ul întotdeauna activat, pentru ca prima aplicație să-l ascundă sau pentru a-l menține întotdeauna ascuns. `omarchy dock visibility always` setează asta dintr-un terminal. Pictogramele stau pe un raft sticlos care estompează orice se află în spatele lor; _Background > Clear_ din același meniu le lasă în schimb goale, așa cum fac _Appearance > Dock > Dock Background > Clear Dock_ și `omarchy dock background none`. Poziția se află și sub _Appearance > Dock > Dock Position_, iar `omarchy dock position left` o setează dintr-un terminal. Aplicațiile pe care le păstrezi în dock sunt estompate cât timp nu rulează. Pentru a dezactiva dock-ul, folosește _Appearance > Dock > Dock Visibility > Disable Dock_ sau `omarchy dock visibility off`.

Spațiile de lucru noi și oricare cărora nu le-ai dat un aspect propriu cu `Super + L` folosesc aspectul implicit. Schimbarea aspectului implicit resetează la acesta fiecare spațiu de lucru fără ferestre, în timp ce unul cu ferestre pe el păstrează aspectul pe care îl are. O fereastră minimizată în dock contează în continuare ca o fereastră pe spațiul de lucru pe care l-a părăsit. Alege-l sub _Appearance > Workspace Layout_: Tiling, Floating sau Scrolling. `omarchy hyprland workspace layout default scrolling` îl setează dintr-un terminal.

### Gruparea ferestrelor

Ferestrele pot fi grupate folosind `Super + G`. Odată ce te afli într-un grup, fiecare fereastră pe care o pornești cât timp acesta este activ va aparține grupului. Te poți deplasa între aceste ferestre grupate folosind `Super + Ctrl + Arrow Left/Right` sau `Super + Alt + 1/2/3/4` pentru a merge direct la ferestrele grupate în ordine.

Poți scoate o fereastră din grupare cu `Super + Alt + G` sau poți desface întregul grup apăsând din nou `Super + G`. În cele din urmă, poți muta ferestre din afara grupului în el cu `Super + Alt + Arrows`.

### Desprinderea ferestrelor

Poți desprinde o fereastră din alocarea spațiului ei de lucru cu `Super + O`. Asta o va fixa ca fereastră flotantă care te urmează pe orice spațiu de lucru mergi. Excelent pentru playere video și altele asemenea.

 ![navigation-popped-window](images/navigation-popped-window.webp)

### Spațiul de lucru scratchpad

Există un spațiu de lucru scratchpad special, de dimensiune completă, care se suprapune peste orice spațiu de lucru te afli în prezent. Accesezi ce se află pe el folosind `Super + S` și plasezi ferestre acolo folosind `Super + Alt + S`.

Funcționează bine pentru comenzi sau un terminal cu care vrei să interacționezi rapid fără să părăsești spațiul de lucru curent.

### Consola Quake

În cele din urmă, există o consolă Quake la jumătate de înălțime care coboară peste orice spațiu de lucru te afli în prezent. Comut-o cu `Super + the key above Tab` (accent grav în dispozițiile US) și plasează o fereastră acolo folosind `Super + Shift + the key above Tab`.

Prima dată când se deschide, pornește agentul tău implicit sau îți cere să alegi unul dacă nu ai ales încă niciunul. Cât timp consola conține o singură fereastră, aceasta coboară ca un panou centrat, în loc să se întindă pe tot ecranul. Pune o a doua aplicație pe ea și revine la lățimea completă, astfel încât cele două să aibă loc să stea una lângă alta.

Pentru a muta o fereastră fie de pe scratchpad, fie de pe consolă, trimite-o direct pe alt spațiu de lucru cu ceva de genul `Super + Shift + 1`.

### Durează puțin până te obișnuiești!

Durează puțin până te obișnuiești să navighezi pe desktopul tău astfel, dar odată ce o faci, va fi greu să te întorci la o experiență tradițională de desktop bazată pe mouse!
