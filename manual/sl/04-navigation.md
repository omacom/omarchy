# Navigacija

Vse v Omarchyju se dogaja prek tipkovnice — _VSE!_ Ko se sistem prvič zažene, z miško samo dobesedno ne morete storiti ničesar. Lahko pa pritisnete `Super + Space`, da prikažete meni Omarchy, in od tam lahko storite skoraj vse.

Toda meni Omarchy večino časa niti ni namenjen temu, da bi bil glavni način upravljanja sistema. Lahko smo hitrejši od tega! Vse najpomembnejše aplikacije so vezane neposredno na posamezne bližnjične tipke. Terminal zaženete s `Super + Return`, brskalnik pa s `Super + Shift + Return`. Poskusite narediti eno za drugim in videli boste čarovnijo Hyprlandovega ploščičnega razporejanja v akciji:

 ![navigation-browser-terminal](images/navigation-browser-terminal.webp)

Nato lahko pritisnete `Super + J`, da ju zložite eno na drugo namesto eno ob drugo:

 ![navigation-stacked](images/navigation-stacked.webp)

Znova pritisnite `Super + J`, da ju vrnete v položaj eno ob drugi. Nato medtem, ko ste v brskalniku, poskusite `Super + Shift + Arrow Right`, da zamenjate okni.

Zdaj poskusite `Super + Shift + T`, da zaženete nadzornik dejavnosti Activity. Ta se bo prikazal kot plavajoče okno z naslovno vrstico, za katero ga lahko vlečete, in gumbi za minimiziranje, maksimiziranje, ploščično razporeditev in zapiranje. Vsako plavajoče okno jo dobi, kjerkoli je. Ploščično ga lahko razporedite z njegovim gumbom za ploščično razporeditev ali s `Super + T` (in znova pritisnete to kombinacijo, da spet postane plavajoče, saj ploščično razporejeno okno nima naslovne vrstice). Zdaj pritisnite `Super + Shift + F`, da odprete upravitelja datotek. Dobili boste lično štirismerno postavitev:

 ![navigation-fourway-tiling](images/navigation-fourway-tiling.webp)

Med okni, ki naj bodo aktivna, se premikate s `Super + Arrow`. To bo preklopilo fokus in premaknilo kazalec na sredino nove aplikacije. Na robu zaslona se nadaljuje na monitor na tisti strani.

Če pritisnete `Super + Shift + 2`, boste trenutno fokusirano aplikacijo premaknili na drugi delovni prostor. `Super + Shift + 1` jo premakne nazaj. (In `Super + Shift + Alt + 2` bo trenutno fokusirano aplikacijo premaknil na drugi delovni prostor, ne da bi preklopil nanj).

Pri več kot enem monitorju ima vsak monitor svoje delovne prostore od 1 do 10. `Super + 2` gre na drugi delovni prostor monitorja, na katerem ste, zgornja vrstica vsakega monitorja pa prikazuje njegove delovne prostore in tistega, ki ga prikazuje. `Super + Tab` kroži med delovnimi prostori na monitorju, na katerem ste. `Super + Shift + Ctrl + Arrows` premakne okno, na katerem ste, na monitor v tisti smeri, na delovni prostor, ki ga ta prikazuje, in `Super + Shift + Alt + Arrows` premakne delovni prostor, na katerem ste, na monitor v tisti smeri, kjer prevzame isto številko, če je prosta. Monitor obdrži svoje delovne prostore, ko ga odklopite: pridružijo se drugemu zaslonu, oštevilčeni za tistimi, ki jih ta že ima, in se vrnejo pod svoje stare številke, ko se monitor vrne.

Če pridržite `Super` in z miško kliknete na okno, boste lahko preuredili, kje sedi. Če pridržite `Super` in uporabite desni gumb miške, lahko oknu prosto spreminjate velikost.

Okno zaprete s `Super + W` ali `Super + Q` (vsa okna pa zaprete s `Ctrl + Alt + Delete`).

Lahko greste tudi na cel zaslon s `Super + F` ali celo samo na celotno širino (pri čemer obdržite zgornjo vrstico) s `Super + Alt + F` ali na cel zaslon znotraj okna s `Super + Ctrl + F` (dobro za YouTube!).

### Dwindle v primerjavi s postavitvijo s pomikanjem

Omarchyjeva privzeta postavitev se imenuje dwindle. Vsa okna, ki jih odprete na enem delovnem prostoru, ves čas ohranja vidna, tudi če jih mora zaradi tega skrčiti.

 ![navigation-dwindle-layout](images/navigation-dwindle-layout.webp)

Lahko pa se odločite tudi, da delovni prostor spremenite v postavitev s pomikanjem, kjer so okna poravnana eno ob drugem, onkraj vidnega roba zaslona. Ali pa ga naredite plavajočega, kjer se okna prosto prekrivajo in jih postavite sami.

Pritisk na `Super + L` en delovni prostor spremeni v plavajočega, ponovni pritisk ga spremeni v pomikajočega, tretji pritisk pa ga vrne v dwindle. `Super + Alt + L` gre skozi njih v nasprotno smer. Okno, ki tako ali tako plava — tisto, ki ste ga izločili s `Super + T`, ali aplikacija, ki se vedno odpre plavajoče — ostane plavajoče, ko se delovni prostor vrne na ploščično razporejanje. Zgornja vrstica delovni prostor, na katerem ste, označi z njegovo postavitvijo: kvadrat za dwindle, trikotnik za plavajočo in krog za pomikajočo. Klik na to oznako prav tako kroži med postavitvami, prav tako tudi prikazna tipka na prenosnikih, ki jo imajo.

 ![navigation-scrolling-layout](images/navigation-scrolling-layout.webp)

Izbira velja za vsak delovni prostor posebej in ostane. Tako lahko delovni prostor 1 obdržite na dwindle za brskanje in delovni prostor 2 na pomikajoči za kodo, in po ponovnem zagonu se bosta vrnila takšna.

Če želite postavitev s pomikanjem uporabljati kot privzeto, lahko to nastavite v `~/.config/hypr/looknfeel.lua`:

```lua
hl.config({
  general = {
    layout = "scrolling",
  },
})
```

### Plavajoči delovni prostori

Plavajoči delovni prostor deluje kot tradicionalno namizje: okna se prekrivajo, vi pa jih premikate in jim spreminjate velikost sami. Vsako okno dobi naslovno vrstico v barvah vaše teme, z gumbi za minimiziranje, maksimiziranje, ploščično razporeditev in zapiranje. `Super + M` minimizira tudi fokusirano okno. Minimizirano okno čaka v doku; kliknite njegovo aplikacijo, da ga pripeljete nazaj. Kliknite okno, da ga pripeljete v ospredje. Velikost mu spreminjajte s kateregakoli roba ali kota. Dvokliknite naslovno vrstico, da maksimizirate okno, pri čemer zgornja vrstica ostane vidna, in znova, da dobite nazaj njegovo staro velikost. Chrome in drugi brskalniki, ki temeljijo na Chromiumu, Disks in Document Viewer preskočijo naslovno vrstico in namesto nje uporabljajo svojo lastno glavo; `Super + Alt + F` jih maksimizira, `Super + M` pa jih minimizira.

Vsak delovni prostor ima dok, z vašimi pripetimi aplikacijami, vsem, kar se izvaja, in mrežo vseh aplikacij za gumbom za aplikacije, ki ga odpreta tudi `Super + Alt + Space` in _Aplikacije_ v meniju Omarchy. Z desno tipko miške kliknite aplikacijo na mreži ali pritisnite `Delete`, da jo odstranite. Kliknite aplikacijo, da jo odprete ali da pripeljete njeno okno v ospredje; znova kliknite, da krožite med njenimi okni. Files pripelje nazaj samo okno z delovnega prostora, na katerem ste, sicer pa odpre novo, Terminal in Agent pa vedno zaženeta novo, čeprav se najprej vrne minimizirano okno. S srednjim klikom odprete novo okno. Povlecite ikono vzdolž doka, da jo premaknete; če aplikacijo, ki se izvaja, povlečete med druge, tam ostane. Kliknite z desno tipko miške, da aplikacijo obdržite v doku, jo odstranite iz njega ali jo zaprete. Dok ostane zunaj, dokler je delovni prostor prazen, in ko delovni prostor dobi okno, se skrije, dokler kazalec ne doseže njegovega roba. Celozaslonsko okno ga skrije v celoti. Gumb za aplikacije povlecite proti drugemu robu zaslona, da dok premaknete tja. Kliknite ga z desno tipko miške za _Položaj_, da izberete rob, _Postavitev_, da nastavite privzeto postavitev, kot to naredi _Videz > Postavitev delovnega prostora_, in _Vidnost_, da dok ostane vedno vklopljen, da ga prva aplikacija skrije ali da ostane vedno skrit. `omarchy dock visibility always` to nastavi iz terminala. Ikone stojijo gole na praznem delovnem prostoru, na stekleni polici, ki zamegli vse, kar je za njimi, pa, ko delovni prostor dobi okno; _Ozadje_ v istem meniju jih namesto tega vedno ohrani _Steklene_ ali _Prozorne_, kot to naredita _Videz > Dok > Ozadje doka_ in `omarchy dock background glassy`. Položaj je tudi pod _Videz > Dok > Položaj doka_, `omarchy dock position left` pa ga nastavi iz terminala. Aplikacije, ki jih obdržite v doku, so zbledele, dokler se ne izvajajo. Če želite dok izklopiti, uporabite _Videz > Dok > Vidnost doka > Onemogoči dok_ ali `omarchy dock visibility off`.

Novi delovni prostori in vsi, ki jim s `Super + L` niste dali lastne postavitve, uporabljajo privzeto postavitev. Sprememba privzete ponastavi vsak delovni prostor brez oken nanjo, tisti z okni na njem pa ohrani postavitev, ki jo ima. Okno, minimizirano v dok, še vedno šteje kot okno na delovnem prostoru, ki ga je zapustilo. Izberite jo pod _Videz > Postavitev delovnega prostora_: Ploščična, Plavajoča ali Pomikajoča. `omarchy hyprland workspace layout default scrolling` jo nastavi iz terminala.

### Združevanje oken v skupine

Okna je mogoče združiti v skupino s `Super + G`. Ko ste v skupini, bo vsako okno, ki ga zaženete, medtem ko je ta aktivna, pripadalo skupini. Med temi združenimi okni se lahko premikate s `Super + Ctrl + Arrow Left/Right` ali `Super + Alt + 1/2/3/4`, da greste neposredno na združena okna po vrsti.

Okno lahko premaknete iz skupine s `Super + Alt + G` ali razstavite celotno skupino tako, da znova pritisnete `Super + G`. Nazadnje lahko okna zunaj skupine premaknete vanjo s `Super + Alt + Arrows`.

### Izločanje oken

Okno lahko izločite iz njegove dodelitve delovnemu prostoru s `Super + O`. To ga bo pripelo kot plavajoče okno, ki vas spremlja na katerikoli delovni prostor greste. Odlično za predvajalnike videa in podobne stvari.

 ![navigation-popped-window](images/navigation-popped-window.webp)

### Delovni prostor scratchpad

Obstaja poseben delovni prostor scratchpad v polni velikosti, ki prekriva katerikoli delovni prostor, na katerem ste trenutno. Do tega, kar je na njem, dostopate s `Super + S`, okna pa tja postavite s `Super + Alt + S`.

Dobro deluje za kontrole ali terminal, s katerim želite hitro interagirati, ne da bi zapustili trenutni delovni prostor.

### Konzola Quake

Nazadnje obstaja konzola Quake v polovični višini, ki se spusti čez katerikoli delovni prostor, na katerem ste trenutno. Preklopite jo s `Super + the key above Tab` (naglas na ameriških postavitvah), okno pa tja postavite s `Super + Shift + the key above Tab`.

Ko se prvič odpre, zažene vašega privzetega agenta ali vas prosi, da enega izberete, če ga še niste izbrali. Medtem ko konzola vsebuje eno samo okno, se spusti kot osredinjena plošča, namesto da bi segla čez zaslon. Postavite nanjo drugo aplikacijo in vrne se na polno širino, da imata obe prostor, da sedita ena ob drugi.

Če želite okno premakniti z odložišča ali konzole, ga pošljite neposredno na drug delovni prostor z nečim, kot je `Super + Shift + 1`.

### Treba se je malo privaditi!

Traja malo časa, da se privadite na takšno navigacijo po namizju, toda ko se, se bo težko vrniti k tradicionalni izkušnji namizja, ki ga poganja miška!
