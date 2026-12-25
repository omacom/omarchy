# Okna in delovni prostori

Omarchy je namizje s ploščicami: okna se razporedijo tako, da zapolnijo zaslon, namesto da bi se prekrivala, med njimi in med delovnimi prostori (navideznimi namizji) pa se premikate s tipkovnico. Vse v Omarchyju se dogaja prek tipkovnice. _VSE!_

Ko se sistem prvič zažene, dobite prazen delovni prostor z zgornjo vrstico in dokom, kliknete pa lahko aplikacijo v doku ali logotip Omarchyja v zgornji vrstici. Toda hiter način je, da pritisnete `Super + Space`, da razkrijete meni Omarchy, od tu pa lahko naredite skoraj vse.

![Prazen delovni prostor z zgornjo vrstico zgoraj in dokom pripetih aplikacij spodaj](images/navigation-dock.webp)

Toda meni Omarchy večino časa niti ni namenjen kot glavni način upravljanja sistema. Lahko ste še hitrejši! Vse najpomembnejše aplikacije so neposredno vezane na posamezne bližnjice. Terminal zaženete s `Super + Return`, brskalnik pa s `Super + Shift + Return`. Poskusite narediti eno za drugim in videli boste čarobnost ploščic v Hyprlandu pri delu:

![Brskalnik in terminal v ploščicah drug ob drugem](images/navigation-browser-terminal.webp)

Nato lahko pritisnete `Super + J`, da ju zložite enega na drugega namesto drug ob drugem:

![Brskalnik, zložen na vrhu terminala](images/navigation-stacked.webp)

Znova pritisnite `Super + J`, da ju vrnete v položaj drug ob drugem. Nato poskusite `Super + Shift + Arrow Right`, ko ste v brskalniku, da zamenjate okni.

Zdaj poskusite `Super + Shift + T`, da zaženete Nadzornik aktivnosti. Pojavil se bo kot lebdeče okno z naslovno vrstico, za katero ga lahko vlečete, in gumbi za pomanjšanje, povečanje, postavitev v ploščice in zaprtje. Vsako lebdeče okno jo dobi, kjerkoli je. V ploščice ga lahko postavite z njegovim gumbom za ploščice ali s `Super + T` (in to znova pritisnete, da spet postane lebdeče, saj ploščično okno nima naslovne vrstice). Zdaj pritisnite `Super + Shift + F`, da odprete upravitelja datotek. Imeli boste urejeno štirismerno postavitev:

![Štiri okna v ploščicah: brskalnik, terminal, nadzornik aktivnosti in upravitelj datotek](images/navigation-fourway-tiling.webp)

### Premikanje naokoli

To so bližnjice, ki jih boste uporabljali ves dan. Celoten seznam je v [bližnjicah](10-hotkeys.md), `Super + K` pa ga pokaže na zaslonu.

| Bližnjica | Funkcija |
| --- | --- |
| `Super + Arrow` | Premakni fokus na okno v tisti smeri. Kazalec se premakne v njegovo središče, na robu zaslona pa se fokus nadaljuje na monitor na tisti strani |
| `Super + Shift + Arrow` | Zamenjaj okno z oknom v tisti smeri |
| `Super + 2` | Pojdi na drugi delovni prostor |
| `Super + Shift + 2` | Premakni fokusirano okno na drugi delovni prostor (`Super + Shift + 1` ga premakne nazaj) |
| `Super + Shift + Alt + 2` | Premakni fokusirano okno na drugi delovni prostor, ne da bi preklopil nanj |
| `Super + W` ali `Super + Q` | Zapri okno |
| `Ctrl + Alt + Delete` | Zapri vsa okna |
| `Super + F` | Cel zaslon |
| `Super + Alt + F` | Polna širina, pri čemer se ohrani zgornja vrstica |
| `Super + Ctrl + F` | Cel zaslon znotraj okna (dobro za YouTube!) |

Če držite `Super` in z miško kliknete na okno, ga boste lahko prerazporedili, kjer sedi. Če držite `Super` in uporabite desni gumb na miški, lahko oknu prosto spreminjate velikost.

### Več kot en monitor

Z več kot enim monitorjem ima vsak monitor svoje delovne prostore od 1 do 10, zgornja vrstica vsakega monitorja pa prikazuje svoje delovne prostore in tistega, ki ga prikazuje.

- `Super + 2` gre na drugi delovni prostor monitorja, na katerem ste.
- `Super + Tab` kroži skozi delovne prostore na monitorju, na katerem ste.
- `Super + Shift + Ctrl + Arrows` premakne okno, na katerem ste, na monitor v tisti smeri, na delovni prostor, ki ga prikazuje.
- `Super + Shift + Alt + Arrows` premakne delovni prostor, na katerem ste, na monitor v tisti smeri, kjer prevzame isto številko, če je prosta.

Monitor obdrži svoje delovne prostore, ko ga izključite: pridružijo se delovnim prostorom drugega zaslona, oštevilčeni za tistimi, ki jih že ima, in se vrnejo pod svoje stare številke, ko se monitor vrne.

### Postavitev dwindle v primerjavi s pomično postavitvijo

Privzeta postavitev Omarchyja se imenuje dwindle. Vsa okna, ki jih odprete na enem delovnem prostoru, ohranja ves čas vidna, tudi če jih mora zaradi tega pomanjšati.

![Postavitev dwindle s tremi okni, ki si delijo en delovni prostor](images/navigation-dwindle-layout.webp)

Lahko pa se odločite tudi, da delovni prostor spremenite v pomično postavitev, kjer so okna poravnana drug ob drugem, onkraj vidnega roba zaslona. Ali pa ga naredite lebdečega, kjer se okna prosto prekrivajo in jih postavite sami.

![Pomična postavitev z dvema oknoma v polni višini in obvestilom, da je postavitev delovnega prostora nastavljena na pomično](images/navigation-scrolling-layout.webp)

Pritisk na `Super + L` spremeni posamezen delovni prostor v lebdečega, ponovni pritisk ga spremeni v pomičnega, tretji pritisk pa ga vrne v dwindle. `Super + Alt + L` gre skozi njih v drugo smer.

Zgornja vrstica označi delovni prostor, na katerem ste, z njegovo postavitvijo: kvadrat za dwindle, trikotnik za lebdečo in krog za pomično. Klik na to oznako prav tako kroži skozi postavitve, prav tako pa tipka za zaslon na prenosnikih, ki jo imajo.

Izbira velja za posamezen delovni prostor in ostane. Tako lahko delovni prostor 1 obdržite na dwindle za brskanje in delovni prostor 2 na pomični za kodo, po ponovnem zagonu pa se bosta vrnila takšna.

Okno, ki tako ali tako lebdi (tisto, ki ste ga iztaknili s `Super + T`, ali aplikacija, ki se vedno odpre lebdeče), ostane lebdeče, ko se delovni prostor vrne na ploščice.

### Privzeta postavitev

Novi delovni prostori in vsi, ki jim niste dali lastne postavitve s `Super + L`, uporabljajo privzeto postavitev. Izberete jo pod _Appearance > Workspace Layout_: Tiling, Floating ali Scrolling. `omarchy hyprland workspace layout default scrolling` jo nastavi iz terminala.

Sprememba privzete postavitve ponastavi vsak delovni prostor brez oken nanjo, medtem ko tisti z okni ohrani postavitev, ki jo ima. Okno, pomanjšano v dok, še vedno šteje kot okno na delovnem prostoru, ki ga je zapustilo.

### Lebdeči delovni prostori

Lebdeči delovni prostor deluje kot tradicionalno namizje: okna se prekrivajo, premikate in velikost jim spreminjate sami. Vsako okno dobi naslovno vrstico v barvah vaše teme, z gumbi za pomanjšanje, povečanje, postavitev v ploščice in zaprtje.

![Lebdeči delovni prostor s prekrivajočimi se okni, vsako z naslovno vrstico ter gumbi za pomanjšanje, povečanje, postavitev v ploščice in zaprtje](images/navigation-floating-workspace.webp)

- Kliknite okno, da ga prinesete v ospredje.
- Velikost mu spremenite s kateregakoli roba ali vogala.
- Dvokliknite naslovno vrstico, da povečate okno, pri čemer zgornja vrstica ostane vidna, in znova, da dobite nazaj njegovo staro velikost.
- `Super + M` prav tako pomanjša fokusirano okno. Pomanjšano okno čaka v doku; kliknite njegovo aplikacijo, da ga prinesete nazaj.

Chrome in drugi brskalniki, ki temeljijo na Chromiumu, dobijo isto naslovno vrstico, ker jih Omarchy nastavi tako, da uporabljajo sistemsko naslovno vrstico. Brskalnik, ki ste ga preklopili nazaj na njegov lasten okvir, preskoči naslovno vrstico in namesto nje uporablja svojo lastno glavo; `Super + Alt + F` ga poveča, `Super + M` pa ga pomanjša.

### Dok

Vsak delovni prostor ima dok s pripetimi aplikacijami, vsem, kar se izvaja, in gumbom za aplikacije, ki odpre mrežo vseh aplikacij. `Super + Alt + Space` in _Apps_ v meniju Omarchy odpreta tudi to mrežo. Dok ostane prikazan, ko je delovni prostor prazen, in ko delovni prostor dobi okno, se skrije, dokler kazalec ne doseže njegovega roba. Celozaslonsko okno ga popolnoma skrije.

![Dok, prikazan nad dvema oknoma v ploščicah, upraviteljem datotek in Neovimom](images/navigation-dock-windows.webp)

![Mreža aplikacij z iskalnim poljem in ikono za vsako nameščeno aplikacijo](images/navigation-apps-grid.webp)

| Naredite to | Za |
| --- | --- |
| Kliknite aplikacijo | Odprite jo ali prinesite njeno okno v ospredje. Znova kliknite, da krožite skozi njena okna |
| Srednje kliknite aplikacijo | Odprite novo okno |
| Z desno miškino tipko kliknite aplikacijo | Obdržite jo v doku, vzemite jo ven ali jo zaprite |
| Povlecite ikono vzdolž doka | Premaknite jo. Če izvajajočo se aplikacijo povlečete med druge, ostane tam |
| Povlecite gumb za aplikacije proti drugemu robu zaslona | Premaknite dok tja |
| Z desno miškino tipko kliknite gumb za aplikacije | Nastavite _Position_, _Layout_, _Visibility_ in _Background_ |
| Z desno miškino tipko kliknite aplikacijo na mreži ali pritisnite `Delete` | Odstranite jo |

Nekaj aplikacij se na klik odzove drugače. Files prinese nazaj le okno z delovnega prostora, na katerem ste, sicer pa odpre novega. Terminal in Agent vedno zaženeta drugo okno, čeprav pomanjšano okno pride najprej nazaj. Aplikacije, ki jih obdržite v doku, so zbledene, medtem ko se ne izvajajo.

Meni gumba za aplikacije, _Appearance_ v meniju Omarchy in ukazi v terminalu vsi spreminjajo iste nastavitve:

| Nastavitev | Kaj naredi | V meniju Omarchy | Iz terminala |
| --- | --- | --- | --- |
| _Position_ | Izbere rob zaslona, na katerem sedi dok | _Appearance > Dock > Position_ | `omarchy dock position left` |
| _Layout_ | Nastavi [privzeto postavitev](#the-default-layout) | _Appearance > Workspace Layout_ | `omarchy hyprland workspace layout default scrolling` |
| _Visibility_ | Obdrži dok vedno vklopljen, povzroči, da ga prva aplikacija skrije, ali ga obdrži vedno skritega | _Appearance > Dock > Visibility_ | `omarchy dock visibility always` |
| _Background_ | Obdrži ikone _Glassy_ ali _Clear_ vedno | _Appearance > Dock > Background_ | `omarchy dock background glassy` |

Razen če nastavite ozadje, ikone stojijo gole na praznem delovnem prostoru, na steklasti polici, ki zamegli vse, kar je za njimi, ko delovni prostor dobi okno.

Za izklop doka uporabite _Appearance > Dock > Visibility > Disable_ ali `omarchy dock visibility off`.

### Združevanje oken v skupine

Skupina je več oken, ki si delijo eno ploščico, kot zavihki. Okna združujete s `Super + G`. Ko ste enkrat v skupini, bo vsako okno, ki ga zaženete, medtem ko je ta aktivna, pripadalo skupini. Med temi združenimi okni se lahko premikate s `Super + Ctrl + Arrow Left/Right` ali s `Super + Alt + 1/2/3/4`, da greste neposredno na združena okna po vrstnem redu.

Okno lahko premaknete iz skupine s `Super + Alt + G` ali razstavite celotno skupino tako, da znova pritisnete `Super + G`. Nazadnje lahko okna zunaj skupine premaknete vanjo s `Super + Alt + Arrows`.

### Iztikanje oken

Okno lahko iztaknete iz njegove dodelitve delovnemu prostoru s `Super + O`. To ga bo pripelo kot lebdeče okno, ki vam sledi, na katerikoli delovni prostor greste. Odlično za predvajalnike videa in podobno.

![Nadzornik aktivnosti, iztaknjen in lebdeč nad dvema oknoma v ploščicah](images/navigation-popped-window.webp)

### Delovni prostor scratchpad

Obstaja poseben delovni prostor scratchpad v polni velikosti, ki prekriva katerikoli delovni prostor, na katerem ste trenutno. Do tega, kar je na njem, dostopate s `Super + S`, okna pa tja postavite s `Super + Alt + S`.

Dobro deluje za kontrole ali terminal, s katerim želite hitro komunicirati, ne da bi zapustili trenutni delovni prostor.

### Konzola Quake

Nazadnje obstaja konzola Quake v polovični višini, ki se spusti čez katerikoli delovni prostor, na katerem ste trenutno. Preklopite jo s `Super + the key above Tab` (grave na ameriških postavitvah), okno pa tja postavite s `Super + Shift + the key above Tab`.

Ko se prvič odpre, zažene vašega privzetega [agenta](32-ai.md) ali vas prosi, da izberete enega, če ga še niste izbrali. Medtem ko konzola vsebuje eno samo okno, se spusti kot osredinjena plošča, namesto da bi se raztezala čez zaslon. Nanjo postavite drugo aplikacijo in vrnila se bo na polno širino, tako da imata obe prostor, da sedita drug ob drugem.

Za premik okna s scratchpada ali konzole ga pošljite neposredno na drug delovni prostor z nečim, kot je `Super + Shift + 1`.

### Potrebno se je malo navaditi!

Traja malo časa, da se navadite na takšno krmarjenje po namizju, toda ko se, se bo težko vrniti na tradicionalno izkušnjo namizja, ki ga poganja miška!
