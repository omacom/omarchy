# Navigacija

Vse v Omarchyju se dogaja prek tipkovnice — _ČISTO VSE!_ Ko se sistem prvič zažene, z miško samo dobesedno ne moreš narediti ničesar. Lahko pa pritisneš `Super + Space`, da razkriješ meni Omarchy, in od tu lahko narediš skoraj vse.

Toda meni Omarchy večino časa sploh ni namenjen temu, da bi bil glavni način upravljanja sistema. Lahko smo hitrejši od tega! Vse najpomembnejše aplikacije so vezane neposredno na posamezne bližnjice. Terminal zaženeš s `Super + Return`, brskalnik pa s `Super + Shift + Return`. Poskusi eno za drugo in videl boš čarobnost ploščične postavitve Hyprlanda na delu:

 ![navigation-browser-terminal](images/navigation-browser-terminal.webp)

Nato lahko pritisneš `Super + J`, da ju zložiš eno na drugo namesto eno ob drugo:

 ![navigation-stacked](images/navigation-stacked.webp)

Znova pritisni `Super + J`, da ju vrneš v položaj eno ob drugo. Nato v brskalniku poskusi `Super + Shift + Arrow Right`, da zamenjaš okni.

Zdaj poskusi s `Super + Shift + T` zagnati monitor Activity. Ta se bo prikazal kot lebdeče okno z naslovno vrstico, za katero ga lahko vlečeš, in z gumbi za minimiziranje, maksimiziranje, postavitev v ploščice in zapiranje. Vsako lebdeče okno dobi eno, kjer koli je. V ploščice ga lahko postaviš z njegovim gumbom za ploščice ali s `Super + T` (in to pritisni znova, da spet postane lebdeče, saj okno v ploščicah nima naslovne vrstice). Zdaj pritisni `Super + Shift + F`, da odpreš upravitelja datotek. Dobil boš lično postavitev štirih oken:

 ![navigation-fourway-tiling](images/navigation-fourway-tiling.webp)

Med okni se premikaš do tistega, za katerega želiš, da je aktivno, s `Super + Arrow`. To bo preklopilo fokus in premaknilo kazalec v središče nove aplikacije. Na robu zaslona se nadaljuje na monitor na tisti strani.

Če pritisneš `Super + Shift + 2`, boš trenutno fokusirano aplikacijo premaknil na drugi delovni prostor. `Super + Shift + 1` jo premakne nazaj. (In `Super + Shift + Alt + 2` bo trenutno fokusirano aplikacijo premaknil na drugi delovni prostor, ne da bi preklopil nanj).

Pri več kot enem monitorju ima vsak monitor svojih delovnih prostorov od 1 do 10. `Super + 2` gre na drugi delovni prostor monitorja, na katerem si, zgornja vrstica vsakega monitorja pa prikazuje njegove delovne prostore in tistega, ki ga prikazuje. `Super + Tab` kroži med delovnimi prostori na monitorju, na katerem si. `Super + Shift + Ctrl + Arrows` premakne okno, na katerem si, na monitor v tisti smeri, na delovni prostor, ki ga ta prikazuje, `Super + Shift + Alt + Arrows` pa premakne delovni prostor, na katerem si, na monitor v tisti smeri, kjer prevzame isto številko, če je prosta. Monitor obdrži svoje delovne prostore, ko ga odklopiš: pridružijo se drugemu zaslonu, oštevilčeni za tistimi, ki jih ta že ima, in se vrnejo pod svoje stare številke, ko se monitor vrne.

Če držiš `Super` in z miško klikneš na okno, boš lahko prerazporedil, kje sedi. Če držiš `Super` in uporabiš desni gumb miške, lahko oknu prosto spreminjaš velikost.

Okno zapreš s `Super + W` ali `Super + Q` (vsa okna pa zapreš s `Ctrl + Alt + Delete`).

Lahko greš tudi na cel zaslon s `Super + F` ali celo samo na celo širino (pri čemer obdržiš zgornjo vrstico) s `Super + Alt + F` ali na cel zaslon znotraj okna s `Super + Ctrl + F` (dobro za YouTube!).

### Postavitev dwindle proti drseči postavitvi

Privzeta postavitev Omarchyja se imenuje dwindle. Vsa okna, ki jih odpreš na enem delovnem prostoru, ves čas ohranja vidna, tudi če jih mora zaradi tega skrčiti.

 ![navigation-dwindle-layout](images/navigation-dwindle-layout.webp)

Toda delovni prostor lahko spremeniš tudi v drsečo postavitev, kjer so okna poravnana eno ob drugem onkraj vidnega roba zaslona. Lahko pa ga narediš lebdečega, kjer se okna prosto prekrivajo in jih postavljaš sam.

S pritiskom na `Super + L` en delovni prostor postane lebdeč, z vnovičnim pritiskom postane drseč, s tretjim pritiskom pa se vrne na dwindle. `Super + Alt + L` gre skozi njih v drugo smer. Okno, ki tako ali tako lebdi — tisto, ki si ga izpel s `Super + T`, ali aplikacija, ki se vedno odpre lebdeča — ostane lebdeče, ko se delovni prostor vrne na ploščično postavitev. Zgornja vrstica delovni prostor, na katerem si, označi z njegovo postavitvijo: kvadrat za dwindle, trikotnik za lebdečo in krog za drsečo. Klik na to oznako prav tako kroži med postavitvami, prav tako pa to naredi tipka za zaslon na prenosnikih, ki jo imajo.

 ![navigation-scrolling-layout](images/navigation-scrolling-layout.webp)

Izbira velja za vsak delovni prostor posebej in ostane. Tako lahko delovni prostor 1 obdržiš na dwindle za brskanje, delovni prostor 2 pa na drseči za kodo, in po ponovnem zagonu se bosta vrnila takšna.

Če želiš drsečo postavitev uporabljati kot privzeto, lahko to nastaviš v `~/.config/hypr/looknfeel.lua`:

```lua
hl.config({
  general = {
    layout = "scrolling",
  },
})
```

### Lebdeči delovni prostori

Lebdeči delovni prostor deluje kot tradicionalno namizje: okna se prekrivajo, premikaš jih in velikost jim spreminjaš sam. Vsako okno dobi naslovno vrstico v barvah tvoje teme, z gumbi za minimiziranje, maksimiziranje, postavitev v ploščice in zapiranje. `Super + M` minimizira tudi fokusirano okno. Minimizirano okno čaka v doku; klikni njegovo aplikacijo, da ga vrneš. Klikni okno, da ga pripelješ v ospredje. Velikost mu spreminjaj s katerega koli roba ali vogala. Dvoklikni naslovno vrstico, da maksimiziraš okno, pri čemer zgornja vrstica ostane vidna, in znova, da dobiš nazaj njegovo staro velikost. Chrome in drugi brskalniki, ki temeljijo na Chromiumu, Disks in Document Viewer preskočijo naslovno vrstico in namesto nje uporabljajo svojo lastno glavo; `Super + Alt + F` jih maksimizira, `Super + M` pa jih minimizira.

Vsak delovni prostor ima dok s tvojimi pripetimi aplikacijami, vsem, kar se izvaja, in mrežo vseh aplikacij za gumbom za aplikacije, ki ga odpreta tudi `Super + Alt + Space` in _Aplikacije_ v meniju Omarchy. Z desno tipko klikni aplikacijo na mreži ali pritisni `Delete`, da jo odstraniš. Klikni aplikacijo, da jo odpreš ali da njeno okno pripelješ v ospredje; klikni znova, da krožiš med njenimi okni. Files vrne samo okno z delovnega prostora, na katerem si, sicer pa odpre novo, Terminal in Agent pa vedno zaženeta še en primerek, čeprav se minimizirano okno vrne najprej. Srednji klik odpre novo okno. Ikono povleci vzdolž doka, da jo premakneš; če aplikacijo, ki se izvaja, povlečeš med druge, tam ostane. Z desno tipko klikni, da aplikacijo obdržiš v doku, jo vzameš iz njega ali jo zapreš. Dok ostane zunaj, dokler je delovni prostor prazen, in ko delovni prostor dobi okno, se skrije, dokler kazalec ne doseže njegovega roba. Okno na cel zaslon ga skrije v celoti. Gumb za aplikacije povleci proti drugemu robu zaslona, da dok premakneš tja. Z desno tipko ga klikni za _Položaj_, da izbereš rob, _Postavitev_, da nastaviš privzeto postavitev, kot to naredi _Videz > Postavitev delovnega prostora_, in _Vidnost_, da dok ostane vedno vklopljen, da ga prva aplikacija skrije ali da ostane vedno skrit. `omarchy dock visibility always` to nastavi iz terminala. Položaj je tudi pod _Videz > Dok > Položaj doka_, `omarchy dock position left` pa ga nastavi iz terminala. Aplikacije, ki jih obdržiš v doku, so zbledele, dokler se ne izvajajo. Da dok obdržiš samo za lebdeče delovne prostore, uporabi _Videz > Dok > Dok samo na lebdečih_ ali `omarchy dock tiling off`.

Novi delovni prostori in vsi, ki jim s `Super + L` nisi dal lastne postavitve, uporabljajo privzeto postavitev. Sprememba privzete postavitve ponastavi vsak delovni prostor brez oken nanjo, medtem ko tisti z okni obdrži postavitev, ki jo ima. Okno, minimizirano v dok, še vedno šteje kot okno na delovnem prostoru, ki ga je zapustilo. Izberi jo pod _Videz > Postavitev delovnega prostora_: Ploščična, Lebdeča ali Drsna. `omarchy hyprland workspace layout default scrolling` jo nastavi iz terminala.

### Združevanje oken v skupine

Okna lahko združiš s `Super + G`. Ko si enkrat v skupini, bo vsako okno, ki ga zaženeš, medtem ko je ta aktivna, pripadalo skupini. Med temi združenimi okni se lahko premikaš s `Super + Ctrl + Arrow Left/Right` ali s `Super + Alt + 1/2/3/4`, da greš neposredno na združena okna po vrsti.

Okno lahko premakneš iz skupine s `Super + Alt + G` ali razstaviš celotno skupino z vnovičnim pritiskom na `Super + G`. Nazadnje lahko okna zunaj skupine premakneš vanjo s `Super + Alt + Arrows`.

### Izpenjanje oken

Okno lahko s `Super + O` izpneš iz njegove dodelitve delovnemu prostoru. To ga bo pripelo kot lebdeče okno, ki ti sledi na kateri koli delovni prostor, na katerega greš. Odlično za predvajalnike videa in podobno.

 ![navigation-popped-window](images/navigation-popped-window.webp)

### Delovni prostor scratchpad

Obstaja poseben delovni prostor scratchpad v polni velikosti, ki prekriva kateri koli delovni prostor, na katerem si trenutno. Do tega, kar je na njem, dostopaš s `Super + S`, okna pa tja postavljaš s `Super + Alt + S`.

Dobro deluje za kontrole ali terminal, s katerim želiš hitro komunicirati, ne da bi zapustil trenutni delovni prostor.

### Konzola Quake

Nazadnje je tu še konzola Quake v polovični višini, ki se spusti čez kateri koli delovni prostor, na katerem si trenutno. Preklopiš jo s `Super + the key above Tab` (grave na postavitvah US), okno pa tja postaviš s `Super + Shift + the key above Tab`.

Prvič, ko se odpre, zažene tvojega privzetega agenta ali te prosi, da enega izbereš, če ga še nisi izbral. Medtem ko ima konzola eno samo okno, se spusti kot sredinski panel, namesto da bi se raztegnila čez zaslon. Postavi nanjo drugo aplikacijo in vrnila se bo na polno širino, tako da imata obe prostor, da sedita ena ob drugi.

Okno premakneš s scratchpada ali s konzole tako, da ga pošlješ neposredno na drug delovni prostor z nečim, kot je `Super + Shift + 1`.

### Malo se je treba navaditi!

Potrebuješ malo časa, da se navadiš takšnega krmarjenja po namizju, toda ko se, se bo težko vrniti na tradicionalno izkušnjo namizja, ki ga poganja miška!
