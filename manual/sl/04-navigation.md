# Navigacija

V Omarchyju se vse dogaja prek tipkovnice — _VSE!_ Ob prvem zagonu sistema z miško samo dobesedno ne morete narediti ničesar. Lahko pa pritisnete `Super + Space`, da odprete meni Omarchy, od tu pa lahko naredite skoraj vse.

Toda meni Omarchy večinoma sploh ni namenjen glavnemu načinu upravljanja sistema. Lahko smo hitrejši od tega! Vse najpomembnejše aplikacije so vezane neposredno na posamezne bližnjice. Terminal zaženete s `Super + Return`, brskalnik pa s `Super + Shift + Return`. Poskusite drugega za drugim in videli boste čarovnijo Hyprlandovega ploščičnega razporejanja v akciji:

 ![navigation-browser-terminal](images/navigation-browser-terminal.webp)

Nato lahko pritisnete `Super + J`, da ju zložite enega na drugega namesto drugega ob drugem:

 ![navigation-stacked](images/navigation-stacked.webp)

Znova pritisnite `Super + J`, da ju vrnete v položaj drug ob drugem. Nato v brskalniku poskusite `Super + Shift + Arrow Right`, da zamenjate okni.

Poskusite zdaj `Super + Shift + T`, da zaženete monitor Activity. Pojavil se bo kot lebdeče okno z naslovno vrstico, za katero ga lahko vlečete, in gumbi za minimiziranje, maksimiranje, ploščično razporeditev in zapiranje. Vsako lebdeče okno dobi eno, kjerkoli je. Ploščično ga lahko razporedite z njegovim gumbom za ploščično razporeditev ali s `Super + T` (in to pritisnete znova, da spet postane lebdeče, saj ploščično razporejeno okno nima naslovne vrstice). Zdaj pritisnite `Super + Shift + F`, da odprete upravitelja datotek. Imeli boste lepo štirismerno postavitev:

 ![navigation-fourway-tiling](images/navigation-fourway-tiling.webp)

Med okni, ki naj bodo aktivna, se pomikate s `Super + Arrow`. To preklopi fokus in premakne kazalec na sredino nove aplikacije. Na robu zaslona se nadaljuje na monitor na tisti strani.

Če pritisnete `Super + Shift + 2`, boste trenutno fokusirano aplikacijo premaknili na drugi delovni prostor. `Super + Shift + 1` jo premakne nazaj. (In `Super + Shift + Alt + 2` premakne trenutno fokusirano aplikacijo na drugi delovni prostor, ne da bi preklopili nanj).

Z več kot enim monitorjem ima vsak monitor svoje delovne prostore od 1 do 10. `Super + 2` gre na drugi delovni prostor monitorja, na katerem ste, zgornja vrstica vsakega monitorja pa prikazuje njegove delovne prostore in tistega, ki ga prikazuje. `Super + Tab` kroži med delovnimi prostori na monitorju, na katerem ste. `Super + Shift + Ctrl + Arrows` premakne okno, na katerem ste, na monitor v tisti smeri, na delovni prostor, ki ga prikazuje, `Super + Shift + Alt + Arrows` pa premakne delovni prostor, na katerem ste, na monitor v tisti smeri, kjer prevzame isto številko, če je prosta. Monitor obdrži svoje delovne prostore, ko ga izključite: pridružijo se drugemu zaslonu, oštevilčeni za tistimi, ki jih že ima, in se vrnejo pod svoje stare številke, ko se monitor vrne.

Če držite `Super` in z miško kliknete okno, ga boste lahko prestavili tja, kjer sedi. Če držite `Super` in uporabite desni gumb miške, lahko oknu prosto spreminjate velikost.

Okno zaprete s `Super + W` ali `Super + Q` (vsa okna pa zaprete s `Ctrl + Alt + Delete`).

Prav tako lahko greste čez cel zaslon s `Super + F` ali celo samo čez celo širino (pri čemer obdržite zgornjo vrstico) s `Super + Alt + F` ali čez cel zaslon znotraj okna s `Super + Ctrl + F` (dobro za YouTube!).

### Postavitev dwindle v primerjavi s pomikajočo postavitvijo

Privzeta postavitev Omarchyja se imenuje dwindle. Vsa okna, ki jih odprete na enem delovnem prostoru, ves čas ohranja vidna, tudi če jih mora zaradi tega zmanjšati.

 ![navigation-dwindle-layout](images/navigation-dwindle-layout.webp)

Lahko pa se odločite tudi, da delovni prostor spremenite v pomikajočo postavitev, kjer so okna postavljena drugo ob drugem, onkraj vidnega roba zaslona. Ali pa ga naredite lebdečega, kjer se okna prosto prekrivajo in jih postavljate sami.

Pritisk na `Super + L` naredi posamezen delovni prostor lebdeč, še en pritisk ga naredi pomikajočega, tretji pritisk pa ga vrne v dwindle. `Super + Alt + L` gre skozi njih v drugo smer. Okno, ki tako ali tako lebdi — takšno, ki ste ga izločili s `Super + T`, ali aplikacija, ki se vedno odpre lebdeča — ostane lebdeče, ko se delovni prostor vrne v ploščično razporejanje. Zgornja vrstica označi delovni prostor, na katerem ste, z njegovo postavitvijo: kvadrat za dwindle, trikotnik za lebdečo in krog za pomikajočo. Klik na to oznako prav tako kroži med postavitvami, enako pa tudi tipka za zaslon na prenosnikih, ki jo imajo.

 ![navigation-scrolling-layout](images/navigation-scrolling-layout.webp)

Izbira velja za vsak delovni prostor posebej in ostane. Tako lahko delovni prostor 1 obdržite na dwindle za brskanje in delovni prostor 2 na pomikajoči postavitvi za kodo, po ponovnem zagonu pa se bosta vrnila takšna.

Če želite pomikajočo postavitev uporabljati kot privzeto, lahko to nastavite v `~/.config/hypr/looknfeel.lua`:

```lua
hl.config({
  general = {
    layout = "scrolling",
  },
})
```

### Lebdeči delovni prostori

Lebdeči delovni prostor deluje kot tradicionalno namizje: okna se prekrivajo, vi pa jih premikate in jim sami določate velikost. Vsako okno dobi naslovno vrstico v barvah vaše teme, z gumbi za minimiziranje, maksimiranje, ploščično razporeditev in zapiranje. Tudi `Super + M` minimizira fokusirano okno. Minimizirano okno čaka v doku; kliknite njegovo aplikacijo, da ga vrnete. Kliknite okno, da ga prinesete v ospredje. Velikost mu spremenite s kateregakoli roba ali vogala. Dvokliknite naslovno vrstico, da maksimirate okno, pri čemer zgornja vrstica ostane vidna, in znova, da dobite nazaj njegovo staro velikost. Chrome in drugi brskalniki, ki temeljijo na Chromiumu, Disks in Document Viewer preskočijo naslovno vrstico in namesto nje uporabljajo svojo glavo; `Super + Alt + F` jih maksimira, `Super + M` pa jih minimizira.

Vsak delovni prostor ima dok s pripetimi aplikacijami, vsem, kar se izvaja, in mrežo vseh aplikacij za gumbom za aplikacije, ki ga odpreta tudi `Super + Alt + Space` in _Apps_ v meniju Omarchy. Z desno miškino tipko kliknite aplikacijo na mreži ali pritisnite `Delete`, da jo odstranite. Kliknite aplikacijo, da jo odprete ali da njeno okno prinesete v ospredje; kliknite znova, da krožite med njenimi okni. Files vrne samo okno z delovnega prostora, na katerem ste, sicer pa odpre novo, Terminal in Agent pa vedno zaženeta novo, čeprav se minimizirano okno vrne najprej. Klik s srednjo miškino tipko odpre novo okno. Ikono povlecite vzdolž doka, da jo premaknete; če zagnano aplikacijo povlečete med druge, tam ostane. Z desno miškino tipko aplikacijo obdržite v doku, jo vzamete iz njega ali jo zaprete. Dok ostane zunaj, dokler je delovni prostor prazen, ko ima delovni prostor okno, pa se skrije, dokler kazalec ne doseže njegovega roba. Okno čez cel zaslon ga skrije v celoti. Gumb za aplikacije povlecite proti drugemu robu zaslona, da tja premaknete dok. Kliknite ga z desno miškino tipko za _Position_, da izberete rob, _Layout_, da nastavite privzeto postavitev, kot to stori _Appearance > Workspace Layout_, in _Visibility_, da dok ostane vedno vklopljen, da ga prva aplikacija skrije ali da ostane vedno skrit. `omarchy dock visibility always` to nastavi iz terminala. Ikone stojijo gole na čemerkoli, kar je za njimi; _Backdrop_ v istem meniju podnje postavi zamegljeno polico, kot to storita _Appearance > Dock > Dock Backdrop_ in `omarchy dock backdrop on`. Položaj je tudi pod _Appearance > Dock > Dock Position_, `omarchy dock position left` pa ga nastavi iz terminala. Aplikacije, ki jih obdržite v doku, so zbledele, dokler se ne izvajajo. Če želite dok izklopiti, uporabite _Appearance > Dock > Dock Visibility > Disable Dock_ ali `omarchy dock visibility off`.

Novi delovni prostori in vsi, ki jim s `Super + L` niste dali lastne postavitve, uporabljajo privzeto postavitev. Spreminjanje privzete postavitve ponastavi vsak delovni prostor brez oken nanjo, medtem ko tisti z okni na njem ohrani postavitev, ki jo ima. Okno, minimizirano v dok, še vedno šteje kot okno na delovnem prostoru, ki ga je zapustilo. Izberete jo pod _Appearance > Workspace Layout_: Tiling, Floating ali Scrolling. `omarchy hyprland workspace layout default scrolling` jo nastavi iz terminala.

### Združevanje oken v skupine

Okna lahko združite v skupino s `Super + G`. Ko ste v skupini, bo vsako okno, ki ga zaženete, medtem ko je ta aktivna, pripadalo skupini. Med temi združenimi okni se lahko premikate s `Super + Ctrl + Arrow Left/Right` ali s `Super + Alt + 1/2/3/4`, da greste neposredno na združena okna po vrsti.

Okno lahko premaknete iz skupine s `Super + Alt + G` ali razstavite celotno skupino tako, da znova pritisnete `Super + G`. Nazadnje lahko okna zunaj skupine premaknete vanjo s `Super + Alt + Arrows`.

### Izločanje oken

Okno lahko s `Super + O` izločite iz njegove dodelitve delovnemu prostoru. To ga pripne kot lebdeče okno, ki vas spremlja na katerikoli delovni prostor greste. Odlično za video predvajalnike in podobno.

 ![navigation-popped-window](images/navigation-popped-window.webp)

### Delovni prostor scratchpad

Obstaja poseben delovni prostor scratchpad v polni velikosti, ki prekriva katerikoli delovni prostor, na katerem ste trenutno. Do tega, kar je na njem, dostopate s `Super + S`, okna pa tja postavite s `Super + Alt + S`.

Dobro deluje za kontrole ali terminal, s katerim želite hitro delati, ne da bi zapustili trenutni delovni prostor.

### Konzola Quake

Nazadnje je tu še konzola Quake v polovični višini, ki se spusti čez katerikoli delovni prostor, na katerem ste trenutno. Preklopite jo s `Super + the key above Tab` (grave na razporeditvah US), okno pa tja postavite s `Super + Shift + the key above Tab`.

Ko se odpre prvič, zažene vašega privzetega agenta ali vas prosi, da enega izberete, če ga še niste izbrali. Medtem ko konzola vsebuje eno samo okno, se spusti kot sredinsko postavljena plošča, namesto da bi segala čez zaslon. Postavite nanjo drugo aplikacijo in vrnila se bo na polno širino, da imata obe prostor, da sedita druga ob drugi.

Če želite okno premakniti z delovnega prostora scratchpad ali s konzole, ga pošljite neposredno na drug delovni prostor z nečim, kot je `Super + Shift + 1`.

### Treba se je malo navaditi!

Traja nekaj časa, da se navadite na takšno krmarjenje po namizju, ko pa se, se bo težko vrniti k tradicionalni izkušnji namizja, ki ga poganja miška!
