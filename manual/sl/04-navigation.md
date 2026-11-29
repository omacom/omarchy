# Navigacija

Vse v Omarchyju se dogaja prek tipkovnice — _VSE!_ Ko se sistem prvič zažene, z miško samo dobesedno ne moreš narediti ničesar. Lahko pa pritisneš `Super + Space`, da prikažeš meni Omarchy, in od tu lahko narediš skoraj vse.

Toda meni Omarchy večino časa niti ni namenjen temu, da bi bil glavni način upravljanja sistema. Lahko smo hitrejši od tega! Vse najpomembnejše aplikacije so neposredno vezane na posamezne bližnjice. Terminal zaženeš s `Super + Return`, brskalnik pa s `Super + Shift + Return`. Poskusi enega za drugim in videl boš čarobnost tlakovanja v Hyprlandu v akciji:

 ![navigation-browser-terminal](images/navigation-browser-terminal.webp)

Nato lahko pritisneš `Super + J`, da ju zložiš eno na drugo namesto eno ob drugo:

 ![navigation-stacked](images/navigation-stacked.webp)

Znova pritisni `Super + J`, da ju vrneš v položaj eno ob drugem. Nato v brskalniku poskusi `Super + Shift + Arrow Right`, da zamenjaš okni.

Zdaj poskusi `Super + Shift + T`, da zaženeš nadzor dejavnosti Activity. Ta se bo prikazal kot lebdeče okno z naslovno vrstico, za katero ga lahko vlečeš, in gumbi za minimiziranje, maksimiziranje in zapiranje. Vsako lebdeče okno jo dobi, kjerkoli je. Lahko ga preklopiš v tlakovanje s `Super + T` (in znova pritisneš, da spet postane lebdeče). Zdaj pritisni `Super + Shift + F`, da odpreš upravitelja datotek. Imel boš lepo štirismerno postavitev:

 ![navigation-fourway-tiling](images/navigation-fourway-tiling.webp)

Med okni, ki naj bodo aktivna, krmariš s `Super + Arrow`. To bo preklopilo fokus in premaknilo kazalec v središče nove aplikacije. Na robu zaslona se nadaljuje na monitor na tisti strani.

Če pritisneš `Super + Shift + 2`, boš trenutno fokusirano aplikacijo premaknil na drugi delovni prostor. `Super + Shift + 1` jo premakne nazaj. (In `Super + Shift + Alt + 2` bo trenutno fokusirano aplikacijo premaknil na drugi delovni prostor, ne da bi preklopil nanj).

Pri več kot enem monitorju ima vsak monitor svojih delovnih prostorov od 1 do 10. `Super + 2` gre na drugi delovni prostor monitorja, na katerem si, zgornja vrstica vsakega monitorja pa prikazuje njegove delovne prostore in tistega, ki ga prikazuje. `Super + Tab` kroži med delovnimi prostori na monitorju, na katerem si. `Super + Shift + Ctrl + Arrows` premakne okno, na katerem si, na monitor v tisti smeri, na delovni prostor, ki ga ta prikazuje, `Super + Shift + Alt + Arrows` pa premakne delovni prostor, na katerem si, na monitor v tisti smeri, kjer prevzame isto številko, če je prosta. Monitor obdrži svoje delovne prostore, ko ga odklopiš: pridružijo se tistim drugega zaslona, oštevilčeni za tistimi, ki jih že ima, in se vrnejo pod svoje stare številke, ko se monitor vrne.

Če držiš `Super` in z miško klikneš na okno, boš lahko spremenil, kje sedi. Če držiš `Super` in uporabiš desni gumb na miški, lahko oknu prosto spreminjaš velikost.

Okno zapreš s `Super + W` ali `Super + Q` (vsa okna pa zapreš s `Ctrl + Alt + Delete`).

Lahko greš tudi na cel zaslon s `Super + F` ali celo samo na celo širino (pri čemer obdržiš zgornjo vrstico) s `Super + Alt + F` ali na cel zaslon znotraj okna s `Super + Ctrl + F` (dobro za YouTube!).

### Postavitev dwindle proti drsni postavitvi

Privzeta postavitev v Omarchyju se imenuje dwindle. Vsa okna, ki jih odpreš na enem delovnem prostoru, ves čas ohranja vidna, tudi če jih mora zaradi tega pomanjšati.

 ![navigation-dwindle-layout](images/navigation-dwindle-layout.webp)

Lahko pa se odločiš tudi, da delovni prostor spremeniš v drsno postavitev, kjer so okna zvrščena eno ob drugem, čez vidni rob zaslona. Ali pa ga narediš lebdečega, kjer se okna prosto prekrivajo in jih postaviš sam.

Pritisk na `Super + L` en delovni prostor naredi lebdeč, ponoven pritisk ga naredi drsnega, tretji pritisk pa ga vrne na dwindle. `Super + Alt + L` gre skozi njih v drugo smer. Okno, ki itak lebdi — tisto, ki si ga izskočil s `Super + T`, ali aplikacija, ki se vedno odpre lebdeče — ostane lebdeče, ko se delovni prostor vrne na tlakovanje. Zgornja vrstica delovni prostor, na katerem si, označi z njegovo postavitvijo: kvadrat za dwindle, trikotnik za lebdeče in krog za drsno. Klik na to oznako prav tako kroži med postavitvami, enako pa tudi tipka za zaslon na prenosnikih, ki jo imajo.

 ![navigation-scrolling-layout](images/navigation-scrolling-layout.webp)

Izbira velja za vsak delovni prostor posebej in ostane. Tako lahko delovni prostor 1 obdržiš na dwindle za brskanje in delovni prostor 2 na drsni za kodo, po ponovnem zagonu pa se bosta vrnila na tak način.

Če želiš drsno postavitev uporabljati kot privzeto, lahko to nastaviš v `~/.config/hypr/looknfeel.lua`:

```lua
hl.config({
  general = {
    layout = "scrolling",
  },
})
```

### Lebdeči delovni prostori

Lebdeči delovni prostor deluje kot tradicionalno namizje: okna se prekrivajo, ti pa jih premikaš in jim spreminjaš velikost sam. Vsako okno dobi naslovno vrstico v barvah tvoje teme, z gumbi za minimiziranje, maksimiziranje in zapiranje. Tudi `Super + M` minimizira fokusirano okno. Minimizirano okno čaka v doku; klikni njegovo aplikacijo, da ga pripelješ nazaj. Klikni okno, da ga pripelješ v ospredje. Velikost mu spreminjaj s kateregakoli roba ali kota. Dvoklikni naslovno vrstico, da maksimiziraš okno, pri čemer zgornja vrstica ostane vidna, in znova, da dobiš nazaj njegovo staro velikost. Chrome in drugi brskalniki, ki temeljijo na Chromiumu, Disks in Document Viewer preskočijo naslovno vrstico in namesto nje uporabljajo svojo glavo; `Super + Alt + F` jih maksimizira, `Super + M` pa jih minimizira.

Vsak delovni prostor ima dok s tvojimi pripetimi aplikacijami, vsem, kar teče, in mrežo vseh aplikacij za gumbom za aplikacije, ki ga odpreta tudi `Super + Alt + Space` in _Apps_ v meniju Omarchy. Z desno miškino tipko klikni aplikacijo na mreži ali pritisni `Delete`, da jo odstraniš. Klikni aplikacijo, da jo odpreš ali da njeno okno pripelješ v ospredje; klikni znova, da krožiš med njenimi okni. Files pripelje nazaj samo okno z delovnega prostora, na katerem si, sicer pa odpre novo, Terminal in Agent pa vedno zaženeta novo, čeprav se minimizirano okno vrne prvo. Klik s srednjim gumbom odpre novo okno. Ikono vleci vzdolž doka, da jo premakneš; če tekočo aplikacijo povlečeš med druge, tam ostane. Klikni z desno miškino tipko, da aplikacijo obdržiš v doku, jo vzameš iz njega ali jo zapreš. Dok ostane zunaj, dokler je delovni prostor prazen, ko pa ima delovni prostor okno, se skrije, dokler kazalec ne doseže njegovega roba. Celozaslonsko okno ga skrije v celoti. Gumb za aplikacije povleci proti drugemu robu zaslona, da dok premakneš tja. Klikni ga z desno miškino tipko za _Position_, da izbereš rob, _Layout_, da nastaviš privzeto postavitev, kot to naredi _Appearance > Workspace Layout_, in _Visibility_, da dok obdržiš vedno vklopljen, da ga prva aplikacija skrije ali da ostane vedno skrit. `omarchy dock visibility always` to nastavi iz terminala. Položaj je tudi pod _Appearance > Dock > Dock Position_, `omarchy dock position left` pa ga nastavi iz terminala. Aplikacije, ki jih obdržiš v doku, so zbledele, medtem ko ne tečejo. Če želiš dok obdržati samo za lebdeče delovne prostore, uporabi _Appearance > Dock > Dock Only on Floating_ ali `omarchy dock tiling off`.

Novi delovni prostori in vsi, ki jim s `Super + L` nisi dal lastne postavitve, uporabljajo privzeto postavitev. Sprememba privzete postavitve ponastavi vsak delovni prostor brez oken nanjo, tisti z okni na njem pa obdrži postavitev, ki jo ima. Okno, minimizirano v dok, še vedno šteje kot okno na delovnem prostoru, ki ga je zapustilo. Izberi jo pod _Appearance > Workspace Layout_: Tiling, Floating ali Scrolling. `omarchy hyprland workspace layout default scrolling` jo nastavi iz terminala.

### Združevanje oken v skupine

Okna je mogoče združiti v skupine s `Super + G`. Ko si enkrat v skupini, bo vsako okno, ki ga zaženeš, medtem ko je ta aktivna, pripadalo skupini. Med temi združenimi okni se lahko premikaš s `Super + Ctrl + Arrow Left/Right` ali s `Super + Alt + 1/2/3/4`, da greš neposredno na združena okna po vrsti.

Okno lahko premakneš iz skupine s `Super + Alt + G` ali razstaviš celo skupino, tako da znova pritisneš `Super + G`. Nazadnje lahko okna zunaj skupine premakneš vanjo s `Super + Alt + Arrows`.

### Izskakovanje oken

Okno lahko izskočiš iz njegove dodelitve delovnemu prostoru s `Super + O`. To ga bo pripelo kot lebdeče okno, ki ti sledi na katerikoli delovni prostor, na katerega greš. Odlično za video predvajalnike in podobno.

 ![navigation-popped-window](images/navigation-popped-window.webp)

### Delovni prostor scratchpad

Obstaja poseben delovni prostor scratchpad v polni velikosti, ki prekriva katerikoli delovni prostor, na katerem si trenutno. Do tega, kar je na njem, dostopaš s `Super + S`, okna pa tja postavljaš s `Super + Alt + S`.

Dobro deluje za kontrole ali terminal, s katerim želiš hitro komunicirati, ne da bi zapustil trenutni delovni prostor.

### Konzola Quake

Nazadnje je tu še konzola Quake v polovični višini, ki se spusti čez katerikoli delovni prostor, na katerem si trenutno. Preklopiš jo s `Super + the key above Tab` (grave na ameriških postavitvah), okno pa tja postaviš s `Super + Shift + the key above Tab`.

Ko se prvič odpre, zažene tvojega privzetega agenta ali te prosi, da enega izbereš, če ga še nisi izbral. Medtem ko ima konzola eno samo okno, se spusti kot osrediščen panel, namesto da bi segla čez zaslon. Postavi nanjo drugo aplikacijo in vrnila se bo na celo širino, tako da bosta obe imeli prostor, da sedita ena ob drugi.

Če želiš okno premakniti s scratchpada ali s konzole, ga pošlji neposredno na drug delovni prostor z nečim, kot je `Super + Shift + 1`.

### Treba se je malo navaditi!

Traja malo, da se navadiš takega krmarjenja po namizju, toda ko se, se bo težko vrniti na tradicionalno namizno izkušnjo, ki jo poganja miška!
