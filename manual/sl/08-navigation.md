# Okna in delovni prostori

Omarchy je namizje s ploščičnim razporejanjem: okna se sama razporedijo tako, da zapolnijo zaslon, namesto da bi se prekrivala, med njimi in med delovnimi prostori (navideznimi namizji) pa se premikate s tipkovnico. V Omarchyju se vse dogaja prek tipkovnice. _VSE!_

Ko se sistem prvič zažene, dobite prazen delovni prostor z zgornjo vrstico in dokom, kliknete pa lahko aplikacijo v doku ali logotip Omarchyja v zgornji vrstici. A najhitreje gre tako, da pritisnete `Super + Space`, da odprete meni Omarchy, od tam pa lahko naredite skoraj vse.

![Prazen delovni prostor z zgornjo vrstico zgoraj in dokom s pripetimi aplikacijami spodaj](images/navigation-dock.webp)

A meni Omarchy večinoma sploh ni predviden kot glavni način upravljanja sistema. Gre še hitreje! Vse najpomembnejše aplikacije so neposredno vezane na posamezne bližnjice. Terminal zaženete s `Super + Return`, brskalnik pa s `Super + Shift + Return`. Poskusite eno za drugim in videli boste čarobnost ploščičnega razporejanja v Hyprlandu:

![Brskalnik in terminal, razporejena drug ob drugem kot ploščici](images/navigation-browser-terminal.webp)

Nato lahko pritisnete `Super + J`, da ju zložite enega na drugega namesto drug ob drugem:

![Brskalnik, zložen na terminal](images/navigation-stacked.webp)

Znova pritisnite `Super + J`, da ju vrnete v položaj drug ob drugem. Nato v brskalniku poskusite `Super + Shift + Arrow Right`, da zamenjate okni.

Zdaj poskusite `Super + Shift + T`, da zaženete Activity Monitor. Ta se bo prikazal kot lebdeče okno z naslovno vrstico, za katero ga lahko vlečete, in gumbi za minimiziranje, maksimiziranje, ploščično razporeditev in zapiranje. Vsako lebdeče okno jo dobi, kjerkoli je. Razporedite ga lahko kot ploščico z njegovim gumbom za ploščično razporeditev ali s `Super + T` (in to pritisnete znova, da spet postane lebdeče, saj okno, razporejeno kot ploščica, nima naslovne vrstice). Zdaj pritisnite `Super + Shift + F`, da odprete upravitelj datotek. Imeli boste lično razporeditev na štiri dele:

![Štiri okna, razporejena kot ploščice: brskalnik, terminal, Activity Monitor in upravitelj datotek](images/navigation-fourway-tiling.webp)

### Premikanje

To so bližnjice, ki jih boste uporabljali ves dan. Celoten seznam je v [bližnjicah](10-hotkeys.md), `Super + K` pa ga pokaže na zaslonu.

| Bližnjica | Funkcija |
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

Če držite `Super` in z miško kliknete okno, boste lahko preuredili, kje sedi. Če držite `Super` in uporabite desni gumb miške, lahko oknu prosto spreminjate velikost.

### Več kot en monitor

Z več kot enim monitorjem ima vsak monitor svoje delovne prostore od 1 do 10, zgornja vrstica vsakega monitorja pa pokaže njegove delovne prostore in tistega, ki ga prikazuje.

- `Super + 2` gre na drugi delovni prostor monitorja, na katerem ste.
- `Super + Tab` kroži med delovnimi prostori na monitorju, na katerem ste.
- `Super + Shift + Ctrl + Arrows` premakne okno, na katerem ste, na monitor v tisti smeri, na delovni prostor, ki ga ta prikazuje.
- `Super + Shift + Alt + Arrows` premakne delovni prostor, na katerem ste, na monitor v tisti smeri, kjer prevzame isto številko, če je prosta.

Monitor obdrži svoje delovne prostore, ko ga izključite: pridružijo se drugemu zaslonu, oštevilčeni za tistimi, ki jih ta že ima, in se vrnejo pod svoje stare številke, ko se monitor vrne.

### Postavitev dwindle v primerjavi s pomično postavitvijo

Privzeta postavitev v Omarchyju se imenuje dwindle. Vsa okna, ki jih odprete na enem delovnem prostoru, ves čas ohranja vidna, tudi če jih mora zaradi tega pomanjšati.

![Postavitev dwindle s tremi okni, ki si delijo en delovni prostor](images/navigation-dwindle-layout.webp)

Lahko pa se tudi odločite, da delovni prostor spremenite v pomično postavitev, kjer so okna postavljena drug ob drugem čez vidni rob zaslona. Lahko pa ga naredite lebdečega, kjer se okna prosto prekrivajo in jih postavite sami.

![Pomična postavitev z dvema oknoma v polni višini in obvestilom, da je postavitev delovnega prostora nastavljena na pomično](images/navigation-scrolling-layout.webp)

Pritisk na `Super + L` en delovni prostor spremeni v lebdečega, ponovni pritisk ga spremeni v pomičnega, tretji pritisk pa ga vrne v dwindle. `Super + Alt + L` gre skozi njiju v obratno smer.

Zgornja vrstica delovni prostor, na katerem ste, označi z njegovo postavitvijo: kvadrat za dwindle, trikotnik za lebdečo in krog za pomično. Klik na to oznako prav tako kroži med postavitvami, prav tako pa tudi tipka za zaslon na prenosnikih, ki jo imajo.

Izbira velja za vsak delovni prostor posebej in ostane. Tako lahko delovni prostor 1 obdržite na dwindle za brskanje, delovni prostor 2 pa na pomični postavitvi za kodo, in po ponovnem zagonu se bosta vrnila prav taka.

Okno, ki tako ali tako lebdi (takšno, ki ste ga izločili s `Super + T`, ali aplikacija, ki se vedno odpre lebdeča), ostane lebdeče, ko se delovni prostor vrne na ploščično razporejanje.

### Privzeta postavitev

Novi delovni prostori in vsi, ki jim s `Super + L` niste dali lastne postavitve, uporabljajo privzeto postavitev. Izberete jo pod _Videz > Postavitev delovnega prostora_: Ploščična, Lebdeča ali Pomična. `omarchy hyprland workspace layout default scrolling` jo nastavi iz terminala.

Sprememba privzete postavitve ponastavi vsak delovni prostor brez oken nanjo, medtem ko tisti z okni na njem obdrži postavitev, ki jo ima. Okno, minimizirano v dok, še vedno šteje kot okno na delovnem prostoru, ki ga je zapustilo.

### Lebdeči delovni prostori

Lebdeči delovni prostor deluje kot tradicionalno namizje: okna se prekrivajo, premikate in spreminjate pa jih po velikosti sami. Vsako okno dobi naslovno vrstico v barvah vaše teme z gumbi za minimiziranje, maksimiziranje, ploščično razporeditev in zapiranje.

![Lebdeči delovni prostor s prekrivajočimi se okni, od katerih ima vsako naslovno vrstico ter gumbe za minimiziranje, maksimiziranje, ploščično razporeditev in zapiranje](images/navigation-floating-workspace.webp)

- Kliknite okno, da ga prinesete v ospredje.
- Velikost mu spreminjajte s kateregakoli roba ali vogala.
- Dvokliknite naslovno vrstico, da maksimizirate okno, zgornja vrstica pa ostane vidna, in znova, da dobite nazaj njegovo staro velikost.
- Tudi `Super + M` minimizira fokusirano okno. Minimizirano okno čaka v doku; kliknite njegovo aplikacijo, da ga prinesete nazaj.

Chrome in drugi brskalniki, ki temeljijo na Chromiumu, dobijo isto naslovno vrstico, ker jih Omarchy nastavi tako, da uporabljajo sistemsko naslovno vrstico. Brskalnik, ki ste ga preklopili nazaj na njegov lastni okvir, naslovno vrstico preskoči in namesto nje uporablja svojo lastno glavo; `Super + Alt + F` ga maksimizira, `Super + M` pa ga minimizira.

### Dok

Vsak delovni prostor ima dok s pripetimi aplikacijami, vsem, kar se izvaja, in gumbom za aplikacije, ki odpre mrežo vseh aplikacij. `Super + Alt + Space` in _Aplikacije_ v meniju Omarchy odpreta tudi to mrežo. Dok ostane zunaj, dokler je delovni prostor prazen, ko pa ima delovni prostor okno, se skrije, dokler kazalec ne doseže njegovega roba. Celozaslonsko okno ga skrije v celoti.

![Dok, prikazan nad dvema oknoma, razporejenima kot ploščici, upraviteljem datotek in Neovimom](images/navigation-dock-windows.webp)

![Mreža aplikacij z iskalnim poljem in ikono za vsako nameščeno aplikacijo](images/navigation-apps-grid.webp)

| Naredite to | Za to |
| --- | --- |
| Kliknite aplikacijo | Jo odprete ali prinesete njeno okno v ospredje. Kliknite znova, da krožite med njenimi okni |
| Srednje kliknite aplikacijo | Odprete novo okno |
| Z desno tipko kliknite aplikacijo | Jo obdržite v doku, vzamete ven ali zaprete |
| Povlecite ikono vzdolž doka | Jo premaknete. Če aplikacijo, ki se izvaja, povlečete med druge, tam ostane |
| Povlecite gumb za aplikacije proti drugemu robu zaslona | Tja premaknete dok |
| Z desno tipko kliknite gumb za aplikacije | Nastavite _Položaj_, _Postavitev_, _Vidnost_ in _Ozadje_ |
| Z desno tipko kliknite aplikacijo na mreži ali pritisnite `Delete` | Jo odstranite |

Nekaj aplikacij se na klik odzove drugače. Files prinese nazaj samo okno z delovnega prostora, na katerem ste, sicer pa odpre novo. Terminal in Agent vedno zaženeta še eno okno, čeprav se minimizirano okno vrne najprej. Aplikacije, ki jih obdržite v doku, so zbledele, ko se ne izvajajo.

Meni gumba za aplikacije, _Videz_ v meniju Omarchy in ukazi v terminalu vsi spreminjajo iste nastavitve:

| Nastavitev | Kaj naredi | V meniju Omarchy | Iz terminala |
| --- | --- | --- | --- |
| _Položaj_ | Izbere rob zaslona, na katerem sedi dok | _Videz > Dok > Položaj_ | `omarchy dock position left` |
| _Postavitev_ | Nastavi [privzeto postavitev](#the-default-layout) | _Videz > Postavitev delovnega prostora_ | `omarchy hyprland workspace layout default scrolling` |
| _Vidnost_ | Obdrži dok vedno vklopljen, poskrbi, da ga prva aplikacija skrije, ali ga obdrži vedno skritega | _Videz > Dok > Vidnost_ | `omarchy dock visibility always` |
| _Ozadje_ | Obdrži ikone vedno _Glassy_ ali _Clear_ | _Videz > Dok > Ozadje_ | `omarchy dock background glassy` |

Če ne nastavite ozadja, ikone stojijo gole na praznem delovnem prostoru, na stekleni polici, ki zamegli vse, kar je za njimi, pa, ko ima delovni prostor okno.

Če želite dok izklopiti, uporabite _Videz > Dok > Vidnost > Onemogoči_ ali `omarchy dock visibility off`. Nato pride ven samo, ko je okno minimizirano, da lahko to okno dobite nazaj, razen če ima vrstica [seznam oken ali menijsko vrstico](09-the-top-bar.md#a-taskbar-or-a-menu-bar).

### Ikone na namizju

Namizje je tako, kot pride, golo. _Videz > Ikone na namizju_ postavi ikone po levi ali desni strani namizja za vaš računalnik, domačo mapo, dokumente, disk, omrežje, brskalnik, terminal, nastavitve in smeti. Dvokliknite eno, da jo odprete.

Če želite imeti samo nekatere od njih, poimenujte tiste, ki jih želite, po vrsti:

```bash
omarchy desktop icons left home documents trash
omarchy desktop icons off
```

### Združevanje oken v skupine

Skupina je več oken, ki si delijo eno ploščico, kot zavihki. Okna združujete s `Super + G`. Ko ste v skupini, bo vsako okno, ki ga zaženete, ko je ta aktivna, pripadalo skupini. Med temi združenimi okni se lahko premikate s `Super + Ctrl + Arrow Left/Right` ali s `Super + Alt + 1/2/3/4`, da greste neposredno na združena okna po vrsti.

Okno lahko premaknete iz skupine s `Super + Alt + G` ali razstavite celotno skupino tako, da znova pritisnete `Super + G`. Nazadnje lahko okna zunaj skupine premaknete vanjo s `Super + Alt + Arrows`.

### Izločanje oken

Okno lahko izločite iz njegove dodelitve delovnemu prostoru s `Super + O`. To ga bo pripelo kot lebdeče okno, ki vam sledi, na kateri koli delovni prostor greste. Odlično za predvajalnike videa in podobno.

![Activity Monitor, izločen in lebdeč nad dvema oknoma, razporejenima kot ploščici](images/navigation-popped-window.webp)

### Delovni prostor scratchpad

Obstaja poseben delovni prostor scratchpad v polni velikosti, ki prekriva kateri koli delovni prostor, na katerem ste trenutno. Do tega, kar je na njem, dostopate s `Super + S`, okna pa tja postavite s `Super + Alt + S`.

Dobro deluje za kontrolnike ali terminal, s katerim želite hitro komunicirati, ne da bi zapustili trenutni delovni prostor.

### Konzola Quake

Nazadnje obstaja konzola Quake v polovični višini, ki se spusti nad kateri koli delovni prostor, na katerem ste trenutno. Preklopite jo s `Super + the key above Tab` (gravis na razporeditvah US), okno pa tja postavite s `Super + Shift + the key above Tab`.

Ko se prvič odpre, zažene terminal. Če bi tam raje imeli svojega privzetega [agenta](32-ai.md), ga izberite pod _Nastavitev > Tipkovnica > Qconsole_. Naprave, nameščene, preden je ta nastavitev obstajala, ostanejo na agentu, dokler je ne spremenite.

Ko ima konzola eno samo okno, se spusti kot osredinjena plošča, namesto da bi prekrivala zaslon. Nanjo postavite drugo aplikacijo in vrne se na celotno širino, da imata obe prostor, da sedita druga ob drugi.

Če želite okno premakniti z delovnega prostora scratchpad ali konzole, ga pošljite neposredno na drug delovni prostor z nečim, kot je `Super + Shift + 1`.

### Treba se je malo navaditi!

Malo traja, da se navadite tako krmariti po namizju, ko pa se, se boste težko vrnili k tradicionalni izkušnji namizja, ki ga poganja miška!
