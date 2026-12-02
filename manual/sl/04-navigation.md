# Navigacija

Vse v Omarchyju se dogaja prek tipkovnice — _VSE!_ Ko se sistem prvič zažene, z miško samo dobesedno ne morete storiti ničesar. Lahko pa pritisnete `Super + Space`, da razkrijete meni Omarchy, in od tu lahko storite skoraj vse.

Vendar meni Omarchy večino časa niti ni namenjen kot glavni način upravljanja sistema. Lahko smo hitrejši od tega! Vse najpomembnejše aplikacije so neposredno vezane na posamezne bližnjice. Terminal zaženete s `Super + Return`, brskalnik pa s `Super + Shift + Return`. Poskusite storiti eno za drugim in videli boste čarovnijo Hyprlandovega polaganja ploščic v akciji:

 ![navigation-browser-terminal](images/navigation-browser-terminal.webp)

Nato lahko pritisnete `Super + J`, da ju zložite eno na drugo namesto eno ob drugo:

 ![navigation-stacked](images/navigation-stacked.webp)

Pritisnite `Super + J` znova, da ju vrnete v položaj drug ob drugem. Nato medtem ko ste v brskalniku, poskusite `Super + Shift + Arrow Right`, da zamenjate okni.

Zdaj poskusite `Super + Shift + T`, da zaženete nadzornik Activity. Ta se bo prikazal kot plavajoče okno z naslovno vrstico, za katero ga lahko vlečete, in gumbi za minimiziranje, maksimiziranje, polaganje kot ploščico in zapiranje. Vsako plavajoče okno dobi eno, kjer koli je. Lahko ga položite kot ploščico z njegovim gumbom za ploščice ali s `Super + T` (in to pritisnete znova, da spet postane plavajoče, saj okno, položeno kot ploščica, nima naslovne vrstice). Zdaj pritisnite `Super + Shift + F`, da odprete upravitelja datotek. Imeli boste urejeno štiridelno postavitev:

 ![navigation-fourway-tiling](images/navigation-fourway-tiling.webp)

Med okni, ki naj bodo aktivna, se pomikate s `Super + Arrow`. To bo preklopilo fokus in premaknilo kazalec v središče nove aplikacije. Na robu zaslona se nadaljuje na monitor na tisti strani.

Če pritisnete `Super + Shift + 2`, boste trenutno fokusirano aplikacijo premaknili na drugi delovni prostor. `Super + Shift + 1` jo premakne nazaj. (In `Super + Shift + Alt + 2` bo trenutno fokusirano aplikacijo premaknil na drugi delovni prostor, ne da bi preklopil nanj).

Pri več kot enem monitorju ima vsak monitor svoje delovne prostore od 1 do 10. `Super + 2` gre na drugi delovni prostor monitorja, na katerem ste, zgornja vrstica vsakega monitorja pa prikazuje njegove delovne prostore in tistega, ki ga prikazuje. `Super + Tab` kroži med delovnimi prostori na monitorju, na katerem ste. `Super + Shift + Ctrl + Arrows` premakne okno, na katerem ste, na monitor v tisti smeri, na delovni prostor, ki ga ta prikazuje, `Super + Shift + Alt + Arrows` pa premakne delovni prostor, na katerem ste, na monitor v tisti smeri, kjer prevzame isto številko, če je prosta. Monitor obdrži svoje delovne prostore, ko ga izključite: pridružijo se drugemu zaslonu, oštevilčeni za tistimi, ki jih že ima, in se vrnejo pod svoje stare številke, ko se monitor vrne.

Če držite `Super` in z miško kliknete okno, boste lahko preuredili, kje sedi. Če držite `Super` in uporabite desni gumb miške, lahko oknu prosto spreminjate velikost.

Okno zaprete s `Super + W` ali `Super + Q` (in vsa okna zaprete s `Ctrl + Alt + Delete`).

Prav tako lahko greste v celozaslonski način s `Super + F` ali celo samo v polno širino (pri čemer ohranite zgornjo vrstico) s `Super + Alt + F` ali v celozaslonski način znotraj okna s `Super + Ctrl + F` (dobro za YouTube!).

### Dwindle v primerjavi z drsečo postavitvijo

Privzeta postavitev Omarchyja se imenuje dwindle. Vsa okna, ki jih odprete na enem delovnem prostoru, ohranja vidna ves čas, tudi če jih mora zaradi tega skrčiti.

 ![navigation-dwindle-layout](images/navigation-dwindle-layout.webp)

Lahko pa se odločite tudi, da delovni prostor spremenite v drsečo postavitev, kjer so okna postavljena drugo ob drugem onkraj vidnega roba zaslona. Ali pa ga naredite plavajočega, kjer se okna prosto prekrivajo in jih postavljate sami.

Pritisk na `Super + L` en sam delovni prostor spremeni v plavajočega, ponovni pritisk ga spremeni v drsečega, tretji pritisk pa ga vrne v dwindle. `Super + Alt + L` gre skozi njih v drugo smer. Okno, ki tako ali tako plava — tisto, ki ste ga izskočili s `Super + T`, ali aplikacija, ki se vedno odpre plavajoče — ostane plavajoče, ko se delovni prostor vrne na polaganje ploščic. Zgornja vrstica delovni prostor, na katerem ste, označi z njegovo postavitvijo: kvadrat za dwindle, trikotnik za plavajočo in krog za drsečo. Klik na to oznako prav tako kroži med postavitvami, enako pa tudi tipka za zaslon na prenosnikih, ki jo imajo.

 ![navigation-scrolling-layout](images/navigation-scrolling-layout.webp)

Izbira velja na delovni prostor in se ohrani. Tako lahko delovni prostor 1 ohranite na dwindle za brskanje in delovni prostor 2 na drseči za kodo in vrnila se bosta tako tudi po ponovnem zagonu.

Če želite drsečo postavitev uporabljati kot privzeto, lahko to nastavite v `~/.config/hypr/looknfeel.lua`:

```lua
hl.config({
  general = {
    layout = "scrolling",
  },
})
```

### Plavajoči delovni prostori

Plavajoči delovni prostor deluje kot tradicionalno namizje: okna se prekrivajo, vi pa jih premikate in jim spreminjate velikost sami. Vsako okno dobi naslovno vrstico v barvah vaše teme, z gumbi za minimiziranje, maksimiziranje, polaganje kot ploščico in zapiranje. Tudi `Super + M` minimizira fokusirano okno. Minimizirano okno čaka v doku; kliknite njegovo aplikacijo, da ga prinesete nazaj. Kliknite okno, da ga prinesete v ospredje. Velikost mu spreminjajte s katerega koli roba ali vogala. Dvokliknite naslovno vrstico, da okno maksimizirate, pri čemer zgornja vrstica ostane vidna, in znova, da dobite nazaj njegovo staro velikost. Chrome in drugi brskalniki, ki temeljijo na Chromiumu, Disks in Document Viewer preskočijo naslovno vrstico in namesto nje uporabijo svojo lastno glavo; `Super + Alt + F` jih maksimizira, `Super + M` pa jih minimizira.

Vsak delovni prostor ima dok, z vašimi pripetimi aplikacijami, vsem, kar se izvaja, in mrežo vseh aplikacij za gumbom za aplikacije, ki ga odpreta tudi `Super + Alt + Space` in _Apps_ v meniju Omarchy. Z desno tipko kliknite aplikacijo na mreži ali pritisnite `Delete`, da jo odstranite. Kliknite aplikacijo, da jo odprete ali da njeno okno prinesete v ospredje; kliknite znova, da krožite med njenimi okni. Files prinese nazaj le okno z delovnega prostora, na katerem ste, sicer pa odpre novega, Terminal in Agent pa vedno zaženeta še enega, čeprav se minimizirano okno vrne prvo. Srednji klik odpre novo okno. Ikono povlecite vzdolž doka, da jo premaknete; če aplikacijo, ki se izvaja, povlečete med druge, tam ostane. Z desno tipko kliknite, da aplikacijo obdržite v doku, jo vzamete iz njega ali jo zaprete. Dok ostane zunaj, dokler je delovni prostor prazen, ko pa ima delovni prostor okno, se skrije, dokler kazalec ne doseže njegovega roba. Celozaslonsko okno ga skrije v celoti. Gumb za aplikacije povlecite proti drugemu robu zaslona, da dok premaknete tja. Z desno tipko ga kliknite za _Position_, da izberete rob, _Layout_, da nastavite privzeto postavitev, kot to stori _Appearance > Workspace Layout_, in _Visibility_, da dok ohranite vedno vklopljen, da ga prva aplikacija skrije ali da ostane vedno skrit. `omarchy dock visibility always` to nastavi iz terminala. Ikone stojijo na stekleni polici, ki zamegli vse, kar je za njimi; _Background > Clear_ v istem meniju jih namesto tega pusti gole, kot to storita _Appearance > Dock > Dock Background > Clear Dock_ in `omarchy dock background none`. Položaj je tudi pod _Appearance > Dock > Dock Position_, `omarchy dock position left` pa ga nastavi iz terminala. Aplikacije, ki jih obdržite v doku, so zbledele, dokler se ne izvajajo. Da dok izklopite, uporabite _Appearance > Dock > Dock Visibility > Disable Dock_ ali `omarchy dock visibility off`.

Novi delovni prostori in vsi, ki jim s `Super + L` niste dali lastne postavitve, uporabijo privzeto postavitev. Sprememba privzete postavitve ponastavi nanjo vsak delovni prostor brez oken, tisti z okni pa ohrani postavitev, ki jo ima. Okno, minimizirano v dok, še vedno šteje kot okno na delovnem prostoru, ki ga je zapustilo. Izberite jo pod _Appearance > Workspace Layout_: Tiling, Floating ali Scrolling. `omarchy hyprland workspace layout default scrolling` jo nastavi iz terminala.

### Združevanje oken v skupine

Okna lahko združite v skupino s `Super + G`. Ko ste enkrat v skupini, bo vsako okno, ki ga zaženete, medtem ko je ta aktivna, pripadalo skupini. Med temi združenimi okni se lahko premikate s `Super + Ctrl + Arrow Left/Right` ali s `Super + Alt + 1/2/3/4`, da greste neposredno na združena okna po vrsti.

Okno lahko iz združevanja premaknete s `Super + Alt + G` ali pa celotno skupino razstavite tako, da znova pritisnete `Super + G`. Na koncu lahko okna zunaj skupine premaknete vanjo s `Super + Alt + Arrows`.

### Izskakovanje oken

Okno lahko s `Super + O` izskočite iz njegove dodelitve delovnemu prostoru. To ga bo pripelo kot plavajoče okno, ki vam sledi na kateri koli delovni prostor greste. Odlično za predvajalnike videa in podobno.

 ![navigation-popped-window](images/navigation-popped-window.webp)

### Delovni prostor scratchpad

Obstaja poseben delovni prostor scratchpad v polni velikosti, ki prekriva kateri koli delovni prostor, na katerem ste trenutno. Do tega, kar je na njem, dostopate s `Super + S`, okna pa tja postavite s `Super + Alt + S`.

Dobro deluje za kontrole ali terminal, s katerim želite hitro komunicirati, ne da bi zapustili trenutni delovni prostor.

### Konzola Quake

Na koncu je tu še konzola Quake v polovični višini, ki se spusti čez kateri koli delovni prostor, na katerem ste trenutno. Preklopite jo s `Super + the key above Tab` (grave na postavitvah US), okno pa tja postavite s `Super + Shift + the key above Tab`.

Ko se prvič odpre, zažene vašega privzetega agenta ali vas prosi, da enega izberete, če ga še niste izbrali. Medtem ko konzola vsebuje eno samo okno, se spusti kot osredinjena plošča, namesto da bi se raztezala čez zaslon. Nanjo postavite drugo aplikacijo in vrne se na polno širino, da imata obe prostor, da sedita druga ob drugi.

Da okno premaknete s scratchpada ali s konzole, ga pošljite neposredno na drug delovni prostor z nečim, kot je `Super + Shift + 1`.

### Treba se je malo navaditi!

Traja malo časa, da se navadite tako krmariti po namizju, ko pa se, se bo težko vrniti k tradicionalni izkušnji namizja, ki ga poganja miška!
