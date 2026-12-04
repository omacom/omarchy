# Navigacija

Vse v Omarchyju se dogaja prek tipkovnice — _VSE!_ Ko se sistem prvič zažene, dobite prazen delovni prostor z zgornjo vrstico in dokom, kliknete pa lahko aplikacijo v doku ali logotip Omarchy v vrstici. Toda hiter način je, da pritisnete `Super + Space` in prikažete meni Omarchy, od tam pa lahko naredite skoraj vse.

Toda meni Omarchy niti ni namenjen temu, da bi bil večino časa glavni način upravljanja sistema. Lahko smo še hitrejši od tega! Vse najpomembnejše aplikacije so neposredno vezane na posamezne bližnjice. Terminal zaženete s `Super + Return`, brskalnik pa s `Super + Shift + Return`. Poskusite narediti eno za drugim in videli boste čarovnijo Hyprlandovega ploščičnega razporejanja v akciji:

 ![navigation-browser-terminal](images/navigation-browser-terminal.webp)

Nato lahko pritisnete `Super + J`, da ju zložite eno na drugo namesto eno ob drugo:

 ![navigation-stacked](images/navigation-stacked.webp)

Znova pritisnite `Super + J`, da ju vrnete v položaj eno ob drugi. Nato medtem, ko ste v brskalniku, poskusite `Super + Shift + Arrow Right`, da zamenjate okni.

Zdaj poskusite `Super + Shift + T`, da zaženete nadzornik dejavnosti Activity. Ta se bo prikazal kot plavajoče okno z naslovno vrstico, za katero ga lahko vlečete, in gumbi za minimiziranje, maksimiziranje, ploščično razporejanje in zapiranje. Vsako plavajoče okno dobi eno, kjer koli že je. Ploščično ga lahko razporedite z njegovim gumbom za ploščično razporejanje ali s `Super + T` (in to pritisnete znova, da znova postane plavajoče, saj ploščično razporejeno okno nima naslovne vrstice). Zdaj pritisnite `Super + Shift + F`, da odprete upravitelja datotek. Imeli boste lepo štirismerno postavitev:

 ![navigation-fourway-tiling](images/navigation-fourway-tiling.webp)

Med okni, za katera želite, da so aktivna, se premikate s `Super + Arrow`. To bo preklopilo fokus in premaknilo kazalec v središče nove aplikacije. Na robu zaslona se nadaljuje na monitor na tisti strani.

Če pritisnete `Super + Shift + 2`, boste trenutno fokusirano aplikacijo premaknili na drugi delovni prostor. `Super + Shift + 1` jo premakne nazaj. (In `Super + Shift + Alt + 2` bo trenutno fokusirano aplikacijo premaknil na drugi delovni prostor, ne da bi preklopil nanj).

Pri več kot enem monitorju ima vsak monitor svojih delovnih prostorov od 1 do 10. `Super + 2` gre na drugi delovni prostor monitorja, na katerem ste, zgornja vrstica vsakega monitorja pa prikazuje njegove delovne prostore in tistega, ki ga prikazuje. `Super + Tab` kroži med delovnimi prostori na monitorju, na katerem ste. `Super + Shift + Ctrl + Arrows` premakne okno, na katerem ste, na monitor v tisti smeri, na delovni prostor, ki ga prikazuje, `Super + Shift + Alt + Arrows` pa premakne delovni prostor, na katerem ste, na monitor v tisti smeri, kjer prevzame isto številko, če je prosta. Monitor obdrži svoje delovne prostore, ko ga izključite: pridružijo se delovnim prostorom drugega zaslona, oštevilčeni za tistimi, ki jih že ima, in se vrnejo pod svoje stare številke, ko se monitor vrne.

Če držite `Super` in z miško kliknete okno, boste lahko preuredili, kje sedi. Če držite `Super` in uporabite desni gumb miške, lahko oknu prosto spreminjate velikost.

Okno zaprete s `Super + W` ali `Super + Q` (vsa okna pa zaprete s `Ctrl + Alt + Delete`).

Lahko greste tudi na cel zaslon s `Super + F` ali celo samo na celo širino (pri čemer obdržite zgornjo vrstico) s `Super + Alt + F` ali na cel zaslon znotraj okna s `Super + Ctrl + F` (dobro za YouTube!).

### Postavitev dwindle v primerjavi z drsečo postavitvijo

Privzeta postavitev Omarchyja se imenuje dwindle. Vsa okna, ki jih odprete na enem delovnem prostoru, ves čas ohranja vidna, tudi če jih mora za to pomanjšati.

 ![navigation-dwindle-layout](images/navigation-dwindle-layout.webp)

Lahko pa se tudi odločite, da delovni prostor spremenite v drsečo postavitev, kjer so okna postavljena eno ob drugem onkraj vidnega roba zaslona. Ali pa ga naredite plavajočega, kjer se okna prosto prekrivajo in jih postavite sami.

Pritisk na `Super + L` spremeni en delovni prostor v plavajočega, ponovni pritisk ga spremeni v drsečega, tretji pritisk pa ga vrne v dwindle. `Super + Alt + L` gre skozi nje v drugo smer. Okno, ki tako ali tako plava — okno, ki ste ga izločili s `Super + T`, ali aplikacija, ki se vedno odpre plavajoča — ostane plavajoče, ko se delovni prostor vrne v ploščično razporejanje. Zgornja vrstica označi delovni prostor, na katerem ste, z njegovo postavitvijo: kvadrat za dwindle, trikotnik za plavajočo in krog za drsečo. Klik na to oznako prav tako kroži med postavitvami, prav tako pa to naredi tipka za zaslon na prenosnikih, ki jo imajo.

 ![navigation-scrolling-layout](images/navigation-scrolling-layout.webp)

Izbira velja za vsak delovni prostor posebej in ostane. Tako lahko delovni prostor 1 obdržite na dwindle za brskanje in delovni prostor 2 na drseči postavitvi za kodo in po ponovnem zagonu se bosta vrnila tako.

Če želite drsečo postavitev uporabiti kot privzeto, lahko to nastavite v `~/.config/hypr/looknfeel.lua`:

```lua
hl.config({
  general = {
    layout = "scrolling",
  },
})
```

### Plavajoči delovni prostori

Plavajoči delovni prostor deluje kot tradicionalno namizje: okna se prekrivajo, vi pa jih premikate in jim sami spreminjate velikost. Vsako okno dobi naslovno vrstico v barvah vaše teme z gumbi za minimiziranje, maksimiziranje, ploščično razporejanje in zapiranje. `Super + M` minimizira tudi fokusirano okno. Minimizirano okno čaka v doku; kliknite njegovo aplikacijo, da ga prikličete nazaj. Kliknite okno, da ga postavite v ospredje. Velikost mu spreminjate s katerega koli roba ali kota. Dvokliknite naslovno vrstico, da maksimizirate okno, pri čemer zgornja vrstica ostane vidna, in znova, da dobite nazaj njegovo staro velikost. Chrome in drugi brskalniki na osnovi Chromiuma dobijo isto naslovno vrstico, ker jih Omarchy nastavi tako, da uporabljajo sistemsko naslovno vrstico. Brskalnik, ki ste ga preklopili nazaj na njegov lasten okvir, preskoči naslovno vrstico in namesto tega uporablja svojo glavo; `Super + Alt + F` ga maksimizira, `Super + M` pa ga minimizira.

Vsak delovni prostor ima dok s pripetimi aplikacijami, vsem, kar se izvaja, in mrežo vseh aplikacij za gumbom za aplikacije, ki ga odpreta tudi `Super + Alt + Space` in _Apps_ v meniju Omarchy. Z desno tipko miške kliknite aplikacijo na mreži ali pritisnite `Delete`, da jo odstranite. Kliknite aplikacijo, da jo odprete ali da njeno okno postavite v ospredje; kliknite znova, da krožite med njenimi okni. Files prikliče nazaj samo okno z delovnega prostora, na katerem ste, sicer pa odpre novo, Terminal in Agent pa vedno zaženeta drugo, čeprav se najprej vrne minimizirano okno. S srednjim klikom odprete novo okno. Povlecite ikono po doku, da jo premaknete; če aplikacijo, ki se izvaja, povlečete med druge, tam ostane. Z desno tipko miške kliknite, da aplikacijo obdržite v doku, jo vzamete iz njega ali jo zaprete. Dok ostane viden, dokler je delovni prostor prazen, ko pa ima delovni prostor okno, se skrije, dokler kazalec ne doseže njegovega roba. Celozaslonsko okno ga skrije v celoti. Povlecite gumb za aplikacije proti drugemu robu zaslona, da tja premaknete dok. Z desno tipko miške ga kliknite za _Position_, da izberete rob, _Layout_, da nastavite privzeto postavitev, kot to naredi _Appearance > Workspace Layout_, in _Visibility_, da dok ostane vedno vklopljen, da ga prva aplikacija skrije ali da ostane vedno skrit. `omarchy dock visibility always` to nastavi iz terminala. Ikone stojijo gole na praznem delovnem prostoru, ko ima delovni prostor okno, pa na stekleni polici, ki zamegli vse, kar je za njimi; _Background_ v istem meniju jih namesto tega vedno ohrani kot _Glassy_ ali _Clear_, kot to naredita _Appearance > Dock > Dock Background_ in `omarchy dock background glassy`. Položaj je tudi pod _Appearance > Dock > Dock Position_, `omarchy dock position left` pa ga nastavi iz terminala. Aplikacije, ki jih obdržite v doku, so zbledele, dokler se ne izvajajo. Če želite dok izklopiti, uporabite _Appearance > Dock > Dock Visibility > Disable Dock_ ali `omarchy dock visibility off`.

Novi delovni prostori in vsi, ki jim s `Super + L` niste dali lastne postavitve, uporabijo privzeto postavitev. Sprememba privzete postavitve ponastavi nanjo vsak delovni prostor brez oken, tisti z okni pa obdrži postavitev, ki jo ima. Okno, minimizirano v dok, še vedno šteje kot okno na delovnem prostoru, ki ga je zapustilo. Izberite jo pod _Appearance > Workspace Layout_: Tiling, Floating ali Scrolling. `omarchy hyprland workspace layout default scrolling` jo nastavi iz terminala.

### Združevanje oken v skupine

Okna lahko združite v skupino s `Super + G`. Ko ste v skupini, bo vsako okno, ki ga zaženete, medtem ko je ta aktivna, pripadalo skupini. Med temi združenimi okni se lahko premikate s `Super + Ctrl + Arrow Left/Right` ali s `Super + Alt + 1/2/3/4`, da greste neposredno na združena okna po vrsti.

Okno lahko premaknete iz skupine s `Super + Alt + G` ali celotno skupino razstavite tako, da znova pritisnete `Super + G`. Na koncu lahko okna zunaj skupine premaknete vanjo s `Super + Alt + Arrows`.

### Izločanje oken

Okno lahko izločite iz njegove dodelitve delovnemu prostoru s `Super + O`. To ga bo pripelo kot plavajoče okno, ki vam sledi, na kateri koli delovni prostor greste. Odlično za predvajalnike videa in podobne stvari.

 ![navigation-popped-window](images/navigation-popped-window.webp)

### Delovni prostor scratchpad

Obstaja poseben delovni prostor scratchpad v polni velikosti, ki prekriva delovni prostor, na katerem ste trenutno. Do tega, kar je na njem, dostopate s `Super + S`, okna pa tja postavite s `Super + Alt + S`.

Dobro deluje za kontrole ali terminal, s katerim želite hitro komunicirati, ne da bi zapustili trenutni delovni prostor.

### Konzola Quake

Na koncu je tu še konzola Quake v polovični višini, ki se spusti čez delovni prostor, na katerem ste trenutno. Preklopite jo s `Super + the key above Tab` (grave na postavitvah US), okno pa tja postavite s `Super + Shift + the key above Tab`.

Ko se prvič odpre, zažene vašega privzetega agenta ali vas prosi, da enega izberete, če ga še niste izbrali. Medtem ko je v konzoli eno samo okno, se spusti kot osredinjen panel, namesto da bi se raztezala čez zaslon. Nanjo postavite drugo aplikacijo in vrne se na polno širino, tako da imata obe prostor, da sedita ena ob drugi.

Če želite okno premakniti s scratchpada ali s konzole, ga pošljite neposredno na drug delovni prostor z nečim, kot je `Super + Shift + 1`.

### Treba se je malo navaditi!

Traja malo časa, da se navadite tako krmariti po namizju, toda ko se, se bo težko vrniti k tradicionalni izkušnji namizja, ki ga poganja miška!
