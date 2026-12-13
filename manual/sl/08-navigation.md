# Okna in delovni prostori

Omarchy je namizje, ki okna razporeja kot ploščice: okna se razporedijo tako, da zapolnijo zaslon, namesto da bi se prekrivala, med njimi in med delovnimi prostori (navideznimi namizji) pa se premikate s tipkovnico. Vse v Omarchyju se dogaja prek tipkovnice. _VSE!_

Ko se sistem prvič zažene, dobite prazen delovni prostor z zgornjo vrstico in dokom, kliknete pa lahko aplikacijo v doku ali logotip Omarchy v zgornji vrstici. Toda hitra pot je, da pritisnete `Super + Space`, da prikažete meni Omarchy, in od tam lahko naredite skoraj vse.

![Prazen delovni prostor z zgornjo vrstico zgoraj in dokom pripetih aplikacij spodaj](images/navigation-dock.webp)

Toda meni Omarchy niti ni namenjen temu, da bi bil večino časa glavni način upravljanja sistema. Lahko ste še hitrejši od tega! Vse najpomembnejše aplikacije so neposredno vezane na posamezne bližnjice. Terminal zaženete s `Super + Return` in brskalnik s `Super + Shift + Return`. Poskusite narediti eno za drugo in videli boste čarobnost Hyprlandovega razporejanja oken kot ploščic v akciji:

![Brskalnik in terminal, razporejena drug ob drugem kot ploščici](images/navigation-browser-terminal.webp)

Nato lahko pritisnete `Super + J`, da ju zložite eno na drugo namesto drug ob drugo:

![Brskalnik, zložen na terminal](images/navigation-stacked.webp)

Znova pritisnite `Super + J`, da ju vrnete v položaj drug ob drugem. Nato v brskalniku poskusite `Super + Shift + Arrow Right`, da zamenjate okni.

Zdaj poskusite `Super + Shift + T`, da zaženete Activity Monitor. Pojavil se bo kot lebdeče okno z naslovno vrstico, za katero ga lahko vlečete, in gumbi za minimiziranje, maksimiranje, razporeditev kot ploščico in zapiranje. Vsako lebdeče okno jo dobi, kjerkoli je. Razporedite ga lahko kot ploščico z njegovim gumbom za ploščice ali s `Super + T` (in to pritisnete znova, da znova postane lebdeče, saj okno, razporejeno kot ploščica, nima naslovne vrstice). Zdaj pritisnite `Super + Shift + F`, da odprete upravitelja datotek. Imeli boste lično štirismerno postavitev:

![Štiri okna, razporejena kot ploščice: brskalnik, terminal, Activity Monitor in upravitelj datotek](images/navigation-fourway-tiling.webp)

### Premikanje naokrog

To so bližnjice, ki jih boste uporabljali ves dan. Celoten seznam je v [hotkeys](10-hotkeys.md), `Super + K` pa ga pokaže na zaslonu.

| Bližnjica | Funkcija |
| --- | --- |
| `Super + Arrow` | Premakne fokus na okno v tisti smeri. Kazalec se premakne v njegovo središče, na robu zaslona pa se fokus nadaljuje na monitor na tisti strani |
| `Super + Shift + Arrow` | Zamenja okno z oknom v tisti smeri |
| `Super + 2` | Gre na drugi delovni prostor |
| `Super + Shift + 2` | Premakne fokusirano okno na drugi delovni prostor (`Super + Shift + 1` ga premakne nazaj) |
| `Super + Shift + Alt + 2` | Premakne fokusirano okno na drugi delovni prostor, ne da bi preklopil nanj |
| `Super + W` ali `Super + Q` | Zapre okno |
| `Ctrl + Alt + Delete` | Zapre vsa okna |
| `Super + F` | Cel zaslon |
| `Super + Alt + F` | Celotna širina, obdrži zgornjo vrstico |
| `Super + Ctrl + F` | Cel zaslon znotraj okna (dobro za YouTube!) |

Če držite `Super` in z miško kliknete okno, boste lahko preuredili, kje sedi. Če držite `Super` in uporabite desni gumb miške, lahko okno prosto spreminjate po velikosti.

### Več kot en monitor

Z več kot enim monitorjem ima vsak monitor svoje delovne prostore od 1 do 10, zgornja vrstica vsakega monitorja pa pokaže njegove delovne prostore in tistega, ki ga prikazuje.

- `Super + 2` gre na drugi delovni prostor monitorja, na katerem ste.
- `Super + Tab` kroži med delovnimi prostori na monitorju, na katerem ste.
- `Super + Shift + Ctrl + Arrows` premakne okno, na katerem ste, na monitor v tisti smeri, na delovni prostor, ki ga ta prikazuje.
- `Super + Shift + Alt + Arrows` premakne delovni prostor, na katerem ste, na monitor v tisti smeri, kjer prevzame isto številko, če je prosta.

Monitor obdrži svoje delovne prostore, ko ga odklopite: pridružijo se delovnim prostorom drugega zaslona, oštevilčeni za tistimi, ki jih ta že ima, in se vrnejo pod svoje stare številke, ko se monitor vrne.

### Postavitev dwindle v primerjavi z drsno postavitvijo

Privzeta postavitev v Omarchyju se imenuje dwindle. Vsa okna, ki jih odprete na enem delovnem prostoru, ves čas ohranja vidna, tudi če jih mora zaradi tega skrčiti.

![Postavitev dwindle s tremi okni, ki si delijo en delovni prostor](images/navigation-dwindle-layout.webp)

Lahko pa se tudi odločite, da delovni prostor spremenite v drsno postavitev, kjer so okna postavljena drug ob drugem, onkraj vidnega roba zaslona. Ali pa ga naredite lebdečega, kjer se okna prosto prekrivajo in jih postavite sami.

![Drsna postavitev z dvema oknoma v polni višini in obvestilom, da je postavitev delovnega prostora nastavljena na drsno](images/navigation-scrolling-layout.webp)

S pritiskom na `Super + L` en delovni prostor postane lebdeč, z vnovičnim pritiskom postane drsen, s tretjim pritiskom pa se vrne na dwindle. `Super + Alt + L` gre skozi njih v drugo smer.

Zgornja vrstica označi delovni prostor, na katerem ste, z njegovo postavitvijo: kvadrat za dwindle, trikotnik za lebdečo in krog za drsno. Klik na to oznako prav tako kroži med postavitvami, prav tako pa tudi tipka za zaslon na prenosnikih, ki jo imajo.

Izbira velja za vsak delovni prostor posebej in ostane. Tako lahko delovni prostor 1 obdržite na dwindle za brskanje in delovni prostor 2 na drsni za kodo, po vnovičnem zagonu pa se bosta vrnila takšna.

Okno, ki tako ali tako lebdi (takšno, ki ste ga iztaknili s `Super + T`, ali aplikacija, ki se vedno odpre lebdeča), ostane lebdeče, ko se delovni prostor vrne na razporejanje kot ploščice.

### Privzeta postavitev

Novi delovni prostori in vsi, ki jim s `Super + L` niste dali lastne postavitve, uporabljajo privzeto postavitev. Izberete jo pod _Appearance > Workspace Layout_: Tiling, Floating ali Scrolling. `omarchy hyprland workspace layout default scrolling` jo nastavi iz terminala.

Sprememba privzete postavitve ponastavi vsak delovni prostor brez oken nanjo, delovni prostor z okni pa obdrži postavitev, ki jo ima. Okno, minimizirano v dok, še vedno šteje kot okno na delovnem prostoru, ki ga je zapustilo.

### Lebdeči delovni prostori

Lebdeči delovni prostor deluje kot tradicionalno namizje: okna se prekrivajo, vi pa jih premikate in jim sami spreminjate velikost. Vsako okno dobi naslovno vrstico v barvah vaše teme z gumbi za minimiziranje, maksimiranje, razporeditev kot ploščico in zapiranje.

![Lebdeči delovni prostor s prekrivajočimi se okni, od katerih ima vsako naslovno vrstico in gumbe za minimiziranje, maksimiranje, razporeditev kot ploščico in zapiranje](images/navigation-floating-workspace.webp)

- Kliknite okno, da ga prinesete v ospredje.
- Spremenite mu velikost z kateregakoli roba ali kota.
- Dvokliknite naslovno vrstico, da maksimirate okno in obdržite zgornjo vrstico na pogled, in znova, da dobite nazaj njegovo staro velikost.
- `Super + M` prav tako minimizira fokusirano okno. Minimizirano okno čaka v doku; kliknite njegovo aplikacijo, da ga prinesete nazaj.

Chrome in drugi brskalniki na osnovi Chromium dobijo isto naslovno vrstico, ker jih Omarchy nastavi tako, da uporabljajo sistemsko naslovno vrstico. Brskalnik, ki ste ga preklopili nazaj na njegov lasten okvir, preskoči naslovno vrstico in namesto nje uporablja svojo glavo; `Super + Alt + F` ga maksimira in `Super + M` ga minimizira.

### Dok

Vsak delovni prostor ima dok z vašimi pripetimi aplikacijami, vsem, kar se izvaja, in gumbom za aplikacije, ki odpre mrežo vseh aplikacij. `Super + Alt + Space` in _Apps_ v meniju Omarchy prav tako odpreta to mrežo. Dok ostane zunaj, medtem ko je delovni prostor prazen, ko pa ima delovni prostor okno, se skrije, dokler kazalec ne doseže njegovega roba. Celozaslonsko okno ga v celoti skrije.

![Dok, prikazan nad dvema oknoma, razporejenima kot ploščici, upraviteljem datotek in Neovim](images/navigation-dock-windows.webp)

![Mreža aplikacij z iskalnim poljem in ikono za vsako nameščeno aplikacijo](images/navigation-apps-grid.webp)

| Naredite to | Da |
| --- | --- |
| Kliknite aplikacijo | Jo odprete ali prinesete njeno okno v ospredje. Kliknite znova, da krožite med njenimi okni |
| Srednje kliknite aplikacijo | Odprete novo okno |
| Desno kliknite aplikacijo | Jo obdržite v doku, jo vzamete iz njega ali jo zaprete |
| Vlecite ikono vzdolž doka | Jo premaknete. Če aplikacijo, ki se izvaja, povlečete med druge, tam ostane |
| Vlecite gumb za aplikacije proti drugemu robu zaslona | Tja premaknete dok |
| Desno kliknite gumb za aplikacije | Nastavite _Position_, _Layout_, _Visibility_ in _Background_ |
| Desno kliknite aplikacijo na mreži ali pritisnite `Delete` | Jo odstranite |

Nekaj aplikacij se na klik odzove drugače. Files prinese nazaj le okno z delovnega prostora, na katerem ste, sicer pa odpre novo. Terminal in Agent vedno zaženeta novo okno, čeprav se minimizirano okno vrne najprej. Aplikacije, ki jih obdržite v doku, so zbledele, medtem ko se ne izvajajo.

Meni gumba za aplikacije, _Appearance_ v meniju Omarchy in ukazi v terminalu vsi spreminjajo iste nastavitve:

| Nastavitev | Kaj naredi | V meniju Omarchy | Iz terminala |
| --- | --- | --- | --- |
| _Position_ | Izbere rob zaslona, na katerem sedi dok | _Appearance > Dock > Dock Position_ | `omarchy dock position left` |
| _Layout_ | Nastavi [privzeto postavitev](#the-default-layout) | _Appearance > Workspace Layout_ | `omarchy hyprland workspace layout default scrolling` |
| _Visibility_ | Obdrži dok vedno vklopljen, poskrbi, da ga prva aplikacija skrije, ali ga obdrži vedno skritega | _Appearance > Dock > Dock Visibility_ | `omarchy dock visibility always` |
| _Background_ | Obdrži ikone vedno _Glassy_ ali _Clear_ | _Appearance > Dock > Dock Background_ | `omarchy dock background glassy` |

Če ne nastavite ozadja, ikone stojijo gole na praznem delovnem prostoru in na stekleni polici, ki zamegli vse, kar je za njimi, ko ima delovni prostor okno.

Da dok izklopite, uporabite _Appearance > Dock > Dock Visibility > Disable Dock_ ali `omarchy dock visibility off`.

### Združevanje oken v skupine

Skupina je več oken, ki si delijo eno ploščico, kot zavihki. Okna združujete v skupine s `Super + G`. Ko ste v skupini, bo vsako okno, ki ga zaženete, medtem ko je ta aktivna, pripadalo skupini. Med temi združenimi okni se lahko premikate s `Super + Ctrl + Arrow Left/Right` ali s `Super + Alt + 1/2/3/4`, da greste neposredno na združena okna po vrsti.

Okno lahko premaknete iz skupine s `Super + Alt + G` ali celotno skupino razstavite z vnovičnim pritiskom na `Super + G`. Nazadnje lahko okna zunaj skupine premaknete vanjo s `Super + Alt + Arrows`.

### Iztikanje oken

Okno lahko iztaknete iz njegove dodelitve delovnemu prostoru s `Super + O`. To ga bo pripelo kot lebdeče okno, ki vam sledi na katerikoli delovni prostor greste. Odlično za predvajalnike videa in podobno.

![Activity Monitor, iztaknjen in lebdeč nad dvema oknoma, razporejenima kot ploščici](images/navigation-popped-window.webp)

### Delovni prostor scratchpad

Obstaja poseben delovni prostor scratchpad v polni velikosti, ki prekriva katerikoli delovni prostor, na katerem ste trenutno. Do tega, kar je na njem, dostopate s `Super + S`, okna pa tja postavite s `Super + Alt + S`.

Dobro deluje za kontrole ali terminal, s katerim želite hitro komunicirati, ne da bi zapustili trenutni delovni prostor.

### Konzola Quake

Nazadnje obstaja konzola Quake v polovični višini, ki se spusti nad katerikoli delovni prostor, na katerem ste trenutno. Preklopite jo s `Super + the key above Tab` (grave na postavitvah za ZDA), okno pa tja postavite s `Super + Shift + the key above Tab`.

Ko se prvič odpre, zažene vašega privzetega [agent](32-ai.md) ali pa vas prosi, da enega izberete, če ga še niste izbrali. Medtem ko je v konzoli eno samo okno, se spusti kot sredinsko poravnana plošča, namesto da bi se raztegnila čez zaslon. Nanjo postavite drugo aplikacijo in vrne se na polno širino, da imata obe prostor, da sedita druga ob drugi.

Da okno premaknete s scratchpad ali konzole, ga pošljite neposredno na drug delovni prostor z nečim, kot je `Super + Shift + 1`.

### Nekaj se je treba navaditi!

Traja nekaj časa, da se navadite tako krmariti po namizju, toda ko se, se bo težko vrniti na tradicionalno izkušnjo namizja, ki ga poganja miška!
