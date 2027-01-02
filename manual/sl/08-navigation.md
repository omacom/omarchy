# Okna in delovni prostori

Omarchy je ploščično namizje: okna se razporedijo tako, da zapolnijo zaslon, namesto da bi se prekrivala, vi pa se med njimi in med delovnimi prostori (navideznimi namizji) premikate s tipkovnico. Vse v sistemu Omarchy poteka prek tipkovnice. _VSE!_

Najhitreje se ga naučite tako, da pustite Omi, da vam pokaže: v meniju Omarchy izberite _Učenje > Ogled z Omi_ ali kliknite obvestilo, ki ga prejmete ob novi namestitvi. Odpre nekaj aplikacij, jih premika naokoli in nato pusti vam, da sami preizkusite bližnjice. Traja nekaj minut, vklopi zvok, če je utišan, in se ustavi s `Super + D`.

Ko se sistem prvič zažene, dobite prazen delovni prostor z zgornjo vrstico in dokom, kliknete pa lahko aplikacijo v doku ali logotip Omarchy v zgornji vrstici. Toda hitra pot je, da pritisnete `Super + Space`, da prikažete meni Omarchy, in od tu lahko naredite skoraj vse.

![Prazen delovni prostor z zgornjo vrstico zgoraj in dokom pripetih aplikacij spodaj](images/navigation-dock.webp)

Toda meni Omarchy niti ni namenjen temu, da bi bil večino časa glavni način upravljanja sistema. Lahko ste še hitrejši! Vse najpomembnejše aplikacije so neposredno vezane na posamezne bližnjice. Terminal zaženete s `Super + Return`, brskalnik pa s `Super + Shift + Return`. Poskusite narediti eno za drugim in videli boste čarobnost ploščičnega razporejanja v Hyprlandu v akciji:

![Brskalnik in terminal, ploščično razporejena drug ob drugem](images/navigation-browser-terminal.webp)

Nato lahko pritisnete `Super + J`, da ju zložite enega na drugega namesto drugega ob drugem:

![Brskalnik, zložen na vrhu terminala](images/navigation-stacked.webp)

Znova pritisnite `Super + J`, da ju vrnete v položaj drug ob drugem. Nato v brskalniku poskusite `Super + Shift + Arrow Right`, da zamenjate okni.

Zdaj poskusite `Super + Shift + T`, da zaženete Nadzornik dejavnosti. Pojavil se bo kot lebdeče okno z naslovno vrstico, za katero ga lahko vlečete, in gumbi za minimiziranje, maksimiziranje, ploščično razporeditev in zapiranje. Vsako lebdeče okno jo dobi, kjerkoli je. Ploščično ga lahko razporedite z njegovim gumbom za ploščično razporeditev ali s `Super + T` (in to pritisnete znova, da znova postane lebdeče, saj ploščično razporejeno okno nima naslovne vrstice). Zdaj pritisnite `Super + Shift + F`, da odprete upravitelja datotek. Imeli boste urejeno štirismerno postavitev:

![Štiri ploščično razporejena okna: brskalnik, terminal, nadzornik dejavnosti in upravitelj datotek](images/navigation-fourway-tiling.webp)

### Premikanje naokoli

To so bližnjice, ki jih boste uporabljali ves dan. Celoten seznam je v [bližnjicah](10-hotkeys.md), `Super + K` pa ga prikaže na zaslonu.

| Bližnjica | Funkcija |
| --- | --- |
| `Super + Arrow` | Premakne fokus na okno v tisti smeri. Kazalec se premakne v njegovo središče, na robu zaslona pa se fokus nadaljuje na monitor na tisti strani |
| `Super + Shift + Arrow` | Zamenja okno z oknom v tisti smeri |
| `Super + 2` | Gre na drugi delovni prostor |
| `Super + Shift + 2` | Premakne fokusirano okno na drugi delovni prostor (`Super + Shift + 1` ga premakne nazaj) |
| `Super + Shift + Alt + 2` | Premakne fokusirano okno na drugi delovni prostor, ne da bi preklopili nanj |
| `Super + W` or `Super + Q` | Zapre okno |
| `Ctrl + Alt + Delete` | Zapre vsa okna |
| `Super + F` | Cel zaslon |
| `Super + Alt + F` | Celotna širina, obdrži zgornjo vrstico |
| `Super + Ctrl + F` | Cel zaslon znotraj okna (dobro za YouTube!) |

Če držite `Super` in z miško kliknete okno, boste lahko preuredili, kje sedi. Če držite `Super` in uporabite desni gumb miške, lahko oknu prosto spreminjate velikost.

### Več kot en monitor

Pri več kot enem monitorju ima vsak monitor svoje delovne prostore od 1 do 10, zgornja vrstica vsakega monitorja pa prikazuje njegove delovne prostore in tistega, ki ga prikazuje.

- `Super + 2` gre na drugi delovni prostor monitorja, na katerem ste.
- `Super + Tab` kroži med delovnimi prostori na monitorju, na katerem ste.
- `Super + Shift + Ctrl + Arrows` premakne okno, na katerem ste, na monitor v tisti smeri, na delovni prostor, ki ga prikazuje.
- `Super + Shift + Alt + Arrows` premakne delovni prostor, na katerem ste, na monitor v tisti smeri, kjer prevzame isto številko, če je prosta.

Monitor obdrži svoje delovne prostore, ko ga izključite: pridružijo se delovnim prostorom drugega zaslona, oštevilčeni za tistimi, ki jih že ima, in se vrnejo pod stare številke, ko se monitor vrne.

### Postavitev dwindle v primerjavi s pomično postavitvijo

Privzeta postavitev sistema Omarchy se imenuje dwindle. Vsa okna, ki jih odprete na enem delovnem prostoru, ves čas ohranja vidna, tudi če jih mora skrčiti.

![Postavitev dwindle s tremi okni, ki si delijo en delovni prostor](images/navigation-dwindle-layout.webp)

Lahko pa se tudi odločite, da delovni prostor spremenite v pomično postavitev, kjer so okna postavljena drugo ob drugem, onkraj vidnega roba zaslona. Ali pa ga naredite lebdečega, kjer se okna prosto prekrivajo in jih postavljate sami.

![Pomična postavitev z dvema oknoma v polni višini in obvestilom, da je postavitev delovnega prostora nastavljena na pomično](images/navigation-scrolling-layout.webp)

S pritiskom na `Super + L` en delovni prostor postane lebdeč, z vnovičnim pritiskom postane pomičen, s tretjim pritiskom pa se vrne na dwindle. `Super + Alt + L` gre skozi njih v nasprotno smer.

Zgornja vrstica delovni prostor, na katerem ste, označi z njegovo postavitvijo: kvadrat za dwindle, trikotnik za lebdečo in krog za pomično. Klik na to oznako prav tako kroži med postavitvami, prav tako pa tipka za zaslon na prenosnikih, ki jo imajo.

Izbira velja za posamezen delovni prostor in ostane. Tako lahko delovni prostor 1 obdržite na dwindle za brskanje in delovni prostor 2 na pomični za kodo in vrnila se bosta tako tudi po ponovnem zagonu.

Okno, ki tako ali tako lebdi (takšno, ki ste ga izvlekli s `Super + T`, ali aplikacija, ki se vedno odpre lebdeče), ostane lebdeče, ko se delovni prostor vrne na ploščično razporejanje.

### Privzeta postavitev

Novi delovni prostori in vsi, ki jim niste dali lastne postavitve s `Super + L`, uporabljajo privzeto postavitev. Izberite jo pod _Videz > Postavitev delovnega prostora_: Ploščično, Lebdeče ali Pomično. `omarchy hyprland workspace layout default scrolling` jo nastavi iz terminala.

Sprememba privzete postavitve ponastavi vsak delovni prostor brez oken nanjo, medtem ko tisti z okni obdrži postavitev, ki jo ima. Okno, minimizirano v dok, še vedno šteje kot okno na delovnem prostoru, ki ga je zapustilo.

### Lebdeči delovni prostori

Lebdeči delovni prostor deluje kot tradicionalno namizje: okna se prekrivajo, vi pa jih premikate in jim spreminjate velikost sami. Vsako okno dobi naslovno vrstico v barvah vaše teme z gumbi za minimiziranje, maksimiziranje, ploščično razporeditev in zapiranje.

![Lebdeči delovni prostor s prekrivajočimi se okni, vsako z naslovno vrstico in gumbi za minimiziranje, maksimiziranje, ploščično razporeditev in zapiranje](images/navigation-floating-workspace.webp)

- Kliknite okno, da ga prinesete v ospredje.
- Spremenite mu velikost s kateregakoli roba ali vogala.
- Dvokliknite naslovno vrstico, da maksimizirate okno, pri čemer zgornja vrstica ostane vidna, in znova, da dobite nazaj njegovo staro velikost.
- `Super + M` minimizira tudi fokusirano okno. Minimizirano okno čaka v doku; kliknite njegovo aplikacijo, da ga prinesete nazaj.

Chrome in drugi brskalniki na osnovi Chromiuma dobijo isto naslovno vrstico, ker jih Omarchy nastavi tako, da uporabljajo sistemsko naslovno vrstico. Brskalnik, ki ste ga preklopili nazaj na njegov lastni okvir, naslovno vrstico preskoči in namesto nje uporablja svojo glavo; `Super + Alt + F` ga maksimizira, `Super + M` pa ga minimizira.

### Dok

Vsak delovni prostor ima dok s pripetimi aplikacijami, vsem, kar se izvaja, in gumbom za aplikacije, ki odpre mrežo vseh aplikacij. `Super + Alt + Space` in _Aplikacije_ v meniju Omarchy odpreta tudi to mrežo. Dok ostane zunaj, dokler je delovni prostor prazen, ko pa ima delovni prostor okno, se skrije, dokler kazalec ne doseže njegovega roba. Celozaslonsko okno ga skrije v celoti.

![Dok, prikazan nad dvema ploščično razporejenima oknoma, upraviteljem datotek in Neovim](images/navigation-dock-windows.webp)

![Mreža aplikacij z iskalnim poljem in ikono za vsako nameščeno aplikacijo](images/navigation-apps-grid.webp)

| Naredite to | Da |
| --- | --- |
| Kliknite aplikacijo | Jo odprete ali prinesete njeno okno v ospredje. Kliknite znova, da krožite med njenimi okni |
| Sredinsko kliknite aplikacijo | Odprete novo okno |
| Desno kliknite aplikacijo | Jo obdržite v doku, jo vzamete iz njega ali jo končate |
| Povlecite ikono vzdolž doka | Jo premaknete. Če aplikacijo, ki se izvaja, povlečete med druge, tam ostane |
| Povlecite gumb za aplikacije proti drugemu robu zaslona | Premaknete dok tja |
| Desno kliknite gumb za aplikacije | Nastavite _Položaj_, _Postavitev_, _Vidnost_ in _Ozadje_ |
| Desno kliknite aplikacijo v mreži ali pritisnite `Delete` | Jo odstranite |

Nekaj aplikacij se na klik odzove drugače. Files vrne nazaj samo okno z delovnega prostora, na katerem ste, sicer pa odpre novega. Terminal in Agent vedno zaženeta drugo okno, čeprav se najprej vrne minimizirano okno. Aplikacije, ki jih obdržite v doku, so zbledele, medtem ko se ne izvajajo.

Meni gumba za aplikacije, _Videz_ v meniju Omarchy in ukazi v terminalu vsi spreminjajo iste nastavitve:

| Nastavitev | Kaj naredi | V meniju Omarchy | Iz terminala |
| --- | --- | --- | --- |
| _Položaj_ | Izbere rob zaslona, na katerem sedi dok | _Videz > Dok > Položaj_ | `omarchy dock position left` |
| _Postavitev_ | Nastavi [privzeto postavitev](#the-default-layout) | _Videz > Postavitev delovnega prostora_ | `omarchy hyprland workspace layout default scrolling` |
| _Vidnost_ | Dok ohranja vedno vklopljen, povzroči, da ga prva aplikacija skrije, ali ga ohranja vedno skritega | _Videz > Dok > Vidnost_ | `omarchy dock visibility always` |
| _Ozadje_ | Ikone ohranja vedno _Steklene_ ali _Prozorne_ | _Videz > Dok > Ozadje_ | `omarchy dock background glassy` |

Razen če nastavite ozadje, ikone na praznem delovnem prostoru stojijo gole, na stekleni polici, ki zamegli vse, kar je za njimi, ko ima delovni prostor okno.

Če želite dok izklopiti, uporabite _Videz > Dok > Vidnost > Onemogoči_ ali `omarchy dock visibility off`. Nato pride ven samo, medtem ko je okno minimizirano, da lahko to okno dobite nazaj, razen če ima vrstica [seznam oken ali menijsko vrstico](09-the-top-bar.md#a-taskbar-or-a-menu-bar).

### Ikone na namizju

Namizje je, kot pride, golo. _Videz > Ikone na namizju_ postavi ikone po levi ali desni strani, za vaš računalnik, domačo mapo, dokumente, disk, omrežje, brskalnik, terminal, nastavitve in smeti. Dvokliknite eno, da jo odprete.

Če želite imeti samo nekatere od njih, naštejte tiste, ki jih želite, po vrsti:

```bash
omarchy desktop icons left home documents trash
omarchy desktop icons off
```

### Združevanje oken v skupine

Skupina je več oken, ki si delijo eno ploščico, kot zavihki. Okna združite v skupino s `Super + G`. Ko ste enkrat v skupini, bo vsako okno, ki ga zaženete, medtem ko je ta aktivna, pripadalo skupini. Med temi združenimi okni se lahko premikate s `Super + Ctrl + Arrow Left/Right` ali s `Super + Alt + 1/2/3/4`, da greste neposredno na združena okna po vrsti.

Okno lahko premaknete iz skupine s `Super + Alt + G` ali razstavite celotno skupino tako, da znova pritisnete `Super + G`. Nazadnje lahko okna zunaj skupine premaknete vanjo s `Super + Alt + Arrows`.

### Izpenjanje oken

Okno lahko izpnete iz dodelitve njegovega delovnega prostora s `Super + O`. To ga bo pripelo kot lebdeče okno, ki vas spremlja, na katerikoli delovni prostor greste. Odlično za video predvajalnike in podobno.

![Nadzornik dejavnosti, izpet in lebdeč nad dvema ploščično razporejenima oknoma](images/navigation-popped-window.webp)

### Delovni prostor scratchpad

Obstaja poseben delovni prostor scratchpad v polni velikosti, ki prekriva katerikoli delovni prostor, na katerem ste trenutno. Do tega, kar je na njem, dostopate s `Super + S`, okna pa tja postavljate s `Super + Alt + S`.

Dobro se obnese za kontrolnike ali terminal, s katerim želite hitro komunicirati, ne da bi zapustili trenutni delovni prostor.

### Konzola Quake

Nazadnje je tu še konzola Quake v polovični višini, ki se spusti čez katerikoli delovni prostor, na katerem ste trenutno. Preklopite jo s `Super + the key above Tab` (grave na ameriških razporeditvah) in tja postavite okno s `Super + Shift + the key above Tab`.

Ko se prvič odpre, zažene terminal. Če bi tam raje imeli svojega privzetega [agenta](32-ai.md), ga izberite pod _Nastavitev > Tipkovnica > Qconsole_. Naprave, nameščene, preden je ta nastavitev obstajala, ostanejo na agentu, dokler je ne spremenite.

Medtem ko konzola drži eno samo okno, se spusti kot sredinsko poravnana plošča, namesto da bi obsegala zaslon. Postavite drugo aplikacijo nanjo in vrne se na polno širino, da imata obe prostor, da sedita drug ob drugi.

Če želite okno premakniti z delovnega prostora scratchpad ali s konzole, ga pošljite neposredno na drug delovni prostor z nečim, kot je `Super + Shift + 1`.

### Nekaj se je treba navaditi!

Traja nekaj časa, da se navadite tako krmariti po namizju, ko pa se, se boste težko vrnili na tradicionalno izkušnjo namizja, ki jo poganja miška!
