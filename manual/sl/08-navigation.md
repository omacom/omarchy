# Okna in delovni prostori

Omarchy je namizje s ploščicami: okna se razporedijo tako, da zapolnijo zaslon, namesto da bi se prekrivala, med njimi in med delovnimi prostori (navideznimi namizji) pa se premikate s tipkovnico. Vse v Omarchyju se dogaja prek tipkovnice. _VSE!_

Ko se sistem prvič zažene, dobite prazen delovni prostor z zgornjo vrstico in dokom, kliknete pa lahko aplikacijo v doku ali logotip Omarchy v zgornji vrstici. Toda hitra pot je, da pritisnete `Super + Space`, da prikažete meni Omarchy, od tam pa lahko naredite skoraj vse.

![Prazen delovni prostor z zgornjo vrstico zgoraj in dokom pripetih aplikacij spodaj](images/navigation-dock.webp)

Toda meni Omarchy večino časa niti ni namenjen temu, da bi bil glavni način upravljanja sistema. Lahko ste še hitrejši! Vse najpomembnejše aplikacije so vezane neposredno na posamezne bližnjice na tipkovnici. Terminal zaženete s `Super + Return`, brskalnik pa s `Super + Shift + Return`. Poskusite narediti eno za drugim in videli boste čarobnost Hyprlandovega polaganja ploščic v akciji:

![Brskalnik in terminal v ploščicah drug ob drugem](images/navigation-browser-terminal.webp)

Nato lahko pritisnete `Super + J`, da ju zložite enega na drugega namesto drug ob drugem:

![Brskalnik zložen na terminalu](images/navigation-stacked.webp)

Znova pritisnite `Super + J`, da ju vrnete v položaj drug ob drugem. Nato v brskalniku poskusite `Super + Shift + Arrow Right`, da zamenjate okni.

Zdaj poskusite `Super + Shift + T`, da zaženete Activity Monitor. Ta se bo prikazal kot lebdeče okno z naslovno vrstico, za katero ga lahko vlečete, in gumbi za minimiziranje, maksimiziranje, polaganje ploščic in zapiranje. Vsako lebdeče okno dobi eno, kjer koli je. V ploščice ga lahko položite z njegovim gumbom za ploščice ali s `Super + T` (in to pritisnete znova, da spet postane lebdeče, saj okno v ploščicah nima naslovne vrstice). Zdaj pritisnite `Super + Shift + F`, da odprete upravitelja datotek. Imeli boste urejeno postavitev s štirimi okni:

![Štiri okna v ploščicah: brskalnik, terminal, nadzornik dejavnosti in upravitelj datotek](images/navigation-fourway-tiling.webp)

### Premikanje

To so bližnjice na tipkovnici, ki jih boste uporabljali ves dan. Celoten seznam je v [hotkeys](10-hotkeys.md), `Super + K` pa ga pokaže na zaslonu.

| Bližnjica na tipkovnici | Funkcija |
| --- | --- |
| `Super + Arrow` | Premakne fokus na okno v tisti smeri. Kazalec se premakne v njegovo središče, na robu zaslona pa se fokus nadaljuje na monitor na tisti strani |
| `Super + Shift + Arrow` | Zamenja okno z oknom v tisti smeri |
| `Super + 2` | Gre na drugi delovni prostor |
| `Super + Shift + 2` | Premakne fokusirano okno na drugi delovni prostor (`Super + Shift + 1` ga premakne nazaj) |
| `Super + Shift + Alt + 2` | Premakne fokusirano okno na drugi delovni prostor, ne da bi preklopili nanj |
| `Super + W` ali `Super + Q` | Zapre okno |
| `Ctrl + Alt + Delete` | Zapre vsa okna |
| `Super + F` | Cel zaslon |
| `Super + Alt + F` | Celotna širina, zgornja vrstica ostane |
| `Super + Ctrl + F` | Cel zaslon znotraj okna (dobro za YouTube!) |

Če držite `Super` in z miško kliknete okno, ga boste lahko prerazporedili, kjer sedi. Če držite `Super` in uporabite desni gumb miške, lahko oknu prosto spreminjate velikost.

### Več kot en monitor

Z več kot enim monitorjem ima vsak monitor svoje delovne prostore od 1 do 10, zgornja vrstica vsakega monitorja pa pokaže njegove delovne prostore in tistega, ki ga prikazuje.

- `Super + 2` gre na drugi delovni prostor monitorja, na katerem ste.
- `Super + Tab` kroži med delovnimi prostori na monitorju, na katerem ste.
- `Super + Shift + Ctrl + Arrows` premakne okno, na katerem ste, na monitor v tisti smeri, na delovni prostor, ki ga ta prikazuje.
- `Super + Shift + Alt + Arrows` premakne delovni prostor, na katerem ste, na monitor v tisti smeri, kjer prevzame isto številko, če je prosta.

Monitor obdrži svoje delovne prostore, ko ga izključite: pridružijo se delovnim prostorom drugega zaslona, oštevilčeni za tistimi, ki jih ta že ima, in se vrnejo pod svoje stare številke, ko se monitor vrne.

### Postavitev dwindle v primerjavi z drsno postavitvijo

Privzeta postavitev Omarchyja se imenuje dwindle. Vsa okna, ki jih odprete na enem delovnem prostoru, ves čas ohranja vidna, tudi če jih mora zaradi tega skrčiti.

![Postavitev dwindle s tremi okni, ki si delijo en delovni prostor](images/navigation-dwindle-layout.webp)

Lahko pa se odločite tudi, da delovni prostor spremenite v drsno postavitev, kjer so okna postavljena drugo ob drugem, onkraj vidnega roba zaslona. Lahko pa ga naredite lebdečega, kjer se okna prosto prekrivajo in jih postavite sami.

![Drsna postavitev z dvema oknoma v celotni višini in obvestilom, da je postavitev delovnega prostora nastavljena na drsno](images/navigation-scrolling-layout.webp)

Pritisk na `Super + L` en sam delovni prostor spremeni v lebdečega, ponovni pritisk ga spremeni v drsnega, tretji pritisk pa ga vrne v dwindle. `Super + Alt + L` gre skozi njih v drugo smer.

Zgornja vrstica delovni prostor, na katerem ste, označi z njegovo postavitvijo: kvadrat za dwindle, trikotnik za lebdečo in krog za drsno. Klik na to oznako prav tako kroži med postavitvami, enako pa tudi tipka za zaslon na prenosnikih, ki jo imajo.

Izbira velja za posamezen delovni prostor in ostane. Tako lahko delovni prostor 1 obdržite na dwindle za brskanje, delovni prostor 2 pa na drsni za kodo, in po ponovnem zagonu se bosta vrnila taka.

Okno, ki tako ali tako lebdi (takšno, ki ste ga izločili s `Super + T`, ali aplikacija, ki se vedno odpre lebdeča), ostane lebdeče, ko se delovni prostor vrne v polaganje ploščic.

### Privzeta postavitev

Novi delovni prostori in vsi, ki jim s `Super + L` niste dali lastne postavitve, uporabljajo privzeto postavitev. Izberite jo pod _Appearance > Workspace Layout_: Tiling, Floating ali Scrolling. `omarchy hyprland workspace layout default scrolling` jo nastavi iz terminala.

Sprememba privzete postavitve ponastavi vsak delovni prostor brez oken nanjo, medtem ko delovni prostor z okni na njem obdrži postavitev, ki jo ima. Okno, minimizirano v dok, še vedno šteje kot okno na delovnem prostoru, ki ga je zapustilo.

### Lebdeči delovni prostori

Lebdeči delovni prostor deluje kot tradicionalno namizje: okna se prekrivajo, premikate in velikost jim spreminjate sami. Vsako okno dobi naslovno vrstico v barvah vaše teme, z gumbi za minimiziranje, maksimiziranje, polaganje ploščic in zapiranje.

![Lebdeči delovni prostor s prekrivajočimi se okni, vsako z naslovno vrstico in gumbi za minimiziranje, maksimiziranje, polaganje ploščic in zapiranje](images/navigation-floating-workspace.webp)

- Kliknite okno, da ga prinesete v ospredje.
- Velikost mu spreminjajte s katerega koli roba ali vogala.
- Dvokliknite naslovno vrstico, da maksimizirate okno, medtem ko zgornja vrstica ostane vidna, in znova, da dobite nazaj njegovo staro velikost.
- `Super + M` minimizira tudi fokusirano okno. Minimizirano okno čaka v doku; kliknite njegovo aplikacijo, da ga prinesete nazaj.

Chrome in drugi brskalniki, ki temeljijo na Chromiumu, dobijo isto naslovno vrstico, ker jih Omarchy nastavi tako, da uporabljajo sistemsko naslovno vrstico. Brskalnik, ki ste ga preklopili nazaj na njegov lastni okvir, naslovno vrstico preskoči in namesto nje uporabi svojo glavo; `Super + Alt + F` ga maksimizira, `Super + M` pa ga minimizira.

### Dok

Vsak delovni prostor ima dok s pripetimi aplikacijami, vsem, kar se izvaja, in gumbom za aplikacije, ki odpre mrežo vseh aplikacij. `Super + Alt + Space` in _Apps_ v meniju Omarchy odpreta tudi to mrežo. Dok ostane zunaj, ko je delovni prostor prazen, in ko delovni prostor ima okno, se skrije, dokler kazalec ne doseže njegovega roba. Okno v celozaslonskem načinu ga skrije v celoti.

![Dok, prikazan nad dvema oknoma v ploščicah, upraviteljem datotek in Neovimom](images/navigation-dock-windows.webp)

![Mreža aplikacij z iskalnim poljem in ikono za vsako nameščeno aplikacijo](images/navigation-apps-grid.webp)

| Naredite to | Za |
| --- | --- |
| Kliknite aplikacijo | Jo odprete ali prinesete njeno okno v ospredje. Kliknite znova, da krožite med njenimi okni |
| Srednje kliknite aplikacijo | Odprete novo okno |
| Desno kliknite aplikacijo | Jo obdržite v doku, jo vzamete iz njega ali jo zaprete |
| Vlečete ikono vzdolž doka | Jo premaknete. Če aplikacijo, ki se izvaja, povlečete med druge, tam ostane |
| Povlečete gumb za aplikacije proti drugemu robu zaslona | Tja premaknete dok |
| Desno kliknite gumb za aplikacije | Nastavite _Position_, _Layout_, _Visibility_ in _Background_ |
| Desno kliknite aplikacijo na mreži ali pritisnite `Delete` | Jo odstranite |

Nekaj aplikacij se na klik odzove drugače. Files prinese nazaj samo okno z delovnega prostora, na katerem ste, sicer pa odpre novega. Terminal in Agent vedno zaženeta drugo okno, čeprav se najprej vrne minimizirano okno. Aplikacije, ki jih obdržite v doku, so obledele, ko se ne izvajajo.

Meni gumba za aplikacije, _Appearance_ v meniju Omarchy in ukazi v terminalu spreminjajo iste nastavitve:

| Nastavitev | Kaj naredi | V meniju Omarchy | Iz terminala |
| --- | --- | --- | --- |
| _Position_ | Izbere rob zaslona, na katerem sedi dok | _Appearance > Dock > Position_ | `omarchy dock position left` |
| _Layout_ | Nastavi [the default layout](#the-default-layout) | _Appearance > Workspace Layout_ | `omarchy hyprland workspace layout default scrolling` |
| _Visibility_ | Dok ohrani vedno vklopljen, ga prva aplikacija skrije ali ga ohrani vedno skritega | _Appearance > Dock > Visibility_ | `omarchy dock visibility always` |
| _Background_ | Ikone vedno ohrani _Glassy_ ali _Clear_ | _Appearance > Dock > Background_ | `omarchy dock background glassy` |

Če ne nastavite ozadja, ikone stojijo gole na praznem delovnem prostoru, na stekleni polici, ki zamegli vse, kar je za njimi, pa, ko delovni prostor ima okno.

Če želite dok izklopiti, uporabite _Appearance > Dock > Visibility > Disable_ ali `omarchy dock visibility off`.

### Ikone na namizju

Namizje je tako, kot pride, golo. _Appearance > Desktop Icons_ postavi ikone ob levo ali desno stran namizja, za vaš računalnik, domačo mapo, dokumente, disk, omrežje, brskalnik, terminal, nastavitve in smeti. Dvokliknite eno, da jo odprete.

Če želite imeti samo nekatere od njih, poimenujte tiste, ki jih želite, po vrsti:

```bash
omarchy desktop icons left home documents trash
omarchy desktop icons off
```

### Združevanje oken v skupine

Skupina je več oken, ki si delijo eno ploščico, kot zavihki. Okna združujete v skupine s `Super + G`. Ko ste enkrat v skupini, bo vsako okno, ki ga zaženete, medtem ko je ta aktivna, pripadalo skupini. Med temi združenimi okni se lahko premikate s `Super + Ctrl + Arrow Left/Right` ali s `Super + Alt + 1/2/3/4`, da greste neposredno na združena okna po vrsti.

Okno lahko premaknete iz skupine s `Super + Alt + G` ali razstavite celotno skupino tako, da znova pritisnete `Super + G`. Nazadnje lahko okna zunaj skupine premaknete vanjo s `Super + Alt + Arrows`.

### Izločanje oken

Okno lahko izločite iz njegove dodelitve delovnemu prostoru s `Super + O`. To ga bo pripelo kot lebdeče okno, ki vam sledi na kateri koli delovni prostor greste. Odlično za predvajalnike videa in podobno.

![Nadzornik dejavnosti, izločen in lebeč nad dvema oknoma v ploščicah](images/navigation-popped-window.webp)

### Delovni prostor Scratchpad

Obstaja poseben delovni prostor scratchpad v celotni velikosti, ki prekriva kateri koli delovni prostor, na katerem ste trenutno. Do tega, kar je na njem, dostopate s `Super + S`, okna pa tja postavite s `Super + Alt + S`.

Dobro deluje za kontrolnike ali terminal, s katerim želite hitro komunicirati, ne da bi zapustili trenutni delovni prostor.

### Konzola Quake

Nazadnje je tu še konzola Quake v polovični višini, ki se spusti nad kateri koli delovni prostor, na katerem ste trenutno. Preklopite jo s `Super + the key above Tab` (grave na postavitvah US), okno pa tja postavite s `Super + Shift + the key above Tab`.

Prvič, ko se odpre, zažene terminal. Če bi tam raje imeli svojega privzetega [agent](32-ai.md), ga izberite pod _Setup > Keyboard > Qconsole_. Naprave, nameščene, preden je ta nastavitev obstajala, ostanejo na agentu, dokler je ne spremenite.

Medtem ko je v konzoli eno samo okno, se spusti kot na sredino postavljena plošča, namesto da bi se raztezala čez zaslon. Nanjo postavite drugo aplikacijo in vrne se na celotno širino, da imata obe prostor, da sedita druga ob drugi.

Če želite okno premakniti s scratchpada ali s konzole, ga pošljite neposredno na drug delovni prostor z nečim, kot je `Super + Shift + 1`.

### Treba se je malo navaditi!

Traja malo časa, da se navadite na takšno navigacijo po namizju, toda ko se, se bo težko vrniti na tradicionalno izkušnjo namizja, ki se upravlja z miško!
