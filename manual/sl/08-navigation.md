# Okna in delovni prostori

Omarchy je namizje z zlaganjem oken: okna se sama razporedijo tako, da zapolnijo zaslon, namesto da bi se prekrivala, ti pa se med njimi in med delovnimi prostori (navideznimi namizji) premikaš s tipkovnico. Vse v Omarchyju poteka prek tipkovnice. _VSE!_

Ko se sistem prvič zažene, dobiš prazen delovni prostor z zgornjo vrstico in dockom, klikneš pa lahko aplikacijo v docku ali logotip Omarchy v zgornji vrstici. A hitra pot je, da pritisneš `Super + Space`, da razkriješ meni Omarchy, od tam pa lahko narediš skoraj vse.

![Prazen delovni prostor z zgornjo vrstico zgoraj in dockom s pripetimi aplikacijami spodaj](images/navigation-dock.webp)

Toda meni Omarchy večinoma sploh ni namenjen kot glavni način upravljanja sistema. Lahko si še hitrejši! Vse najpomembnejše aplikacije so vezane neposredno na posamezne bližnjice. Terminal zaženeš z `Super + Return`, brskalnik pa z `Super + Shift + Return`. Poskusi enega za drugim in videl boš čarobnost zlaganja Hyprlanda v akciji:

![Brskalnik in terminal zložena drug ob drugem](images/navigation-browser-terminal.webp)

Nato lahko pritisneš `Super + J`, da ju zložiš enega na drugega namesto drug ob drugem:

![Brskalnik zložen nad terminalom](images/navigation-stacked.webp)

Znova pritisni `Super + J`, da ju vrneš v položaj drug ob drugem. Nato v brskalniku poskusi `Super + Shift + Arrow Right`, da zamenjaš okni.

Zdaj poskusi `Super + Shift + T`, da zaženeš Activity Monitor. Ta se bo prikazal kot lebdeče okno z naslovno vrstico, za katero ga lahko vlečeš, in gumbi za minimiziranje, maksimiziranje, zlaganje in zapiranje. Vsako lebdeče okno dobi eno, kjerkoli je. Zložiš ga lahko z njegovim gumbom za zlaganje ali z `Super + T` (in to znova pritisneš, da spet postane lebdeče, saj zloženo okno nima naslovne vrstice). Zdaj pritisni `Super + Shift + F`, da odpreš upravitelja datotek. Imel boš urejeno postavitev s štirimi okni:

![Štiri zložena okna: brskalnik, terminal, Activity Monitor in upravitelj datotek](images/navigation-fourway-tiling.webp)

### Premikanje

To so bližnjice, ki jih boš uporabljal ves dan. Celoten seznam je v [bližnjicah](10-hotkeys.md), `Super + K` pa ga pokaže na zaslonu.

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
| `Super + Alt + F` | Celotna širina, z ohranjeno zgornjo vrstico |
| `Super + Ctrl + F` | Cel zaslon znotraj okna (dobro za YouTube!) |

Če držiš `Super` in z miško klikneš okno, boš lahko spremenil, kje je postavljeno. Če držiš `Super` in uporabiš desni gumb miške, lahko oknu prosto spreminjaš velikost.

### Več kot en monitor

Z več kot enim monitorjem ima vsak monitor svoje delovne prostore od 1 do 10, zgornja vrstica vsakega monitorja pa pokaže njegove delovne prostore in tistega, ki ga prikazuje.

- `Super + 2` gre na drugi delovni prostor monitorja, na katerem si.
- `Super + Tab` kroži med delovnimi prostori na monitorju, na katerem si.
- `Super + Shift + Ctrl + Arrows` premakne okno, na katerem si, na monitor v tisti smeri, na delovni prostor, ki ga ta prikazuje.
- `Super + Shift + Alt + Arrows` premakne delovni prostor, na katerem si, na monitor v tisti smeri, kjer prevzame isto številko, če je prosta.

Monitor obdrži svoje delovne prostore, ko ga izklopiš: pridružijo se drugemu zaslonu, oštevilčeni za tistimi, ki jih ta že ima, in se vrnejo pod svoje stare številke, ko se monitor vrne.

### Postavitev dwindle in drsna postavitev

Privzeta postavitev Omarchyja se imenuje dwindle. Vsa okna, ki jih odpreš na enem delovnem prostoru, ohranja vidna ves čas, tudi če jih mora zaradi tega pomanjšati.

![Postavitev dwindle s tremi okni, ki si delijo en delovni prostor](images/navigation-dwindle-layout.webp)

Lahko pa se odločiš tudi, da delovni prostor spremeniš v drsno postavitev, kjer so okna poravnana drug ob drugem, onkraj vidnega roba zaslona. Ali pa ga narediš lebdečega, kjer se okna prosto prekrivajo in jih postavljaš sam.

![Drsna postavitev z dvema oknoma v polni višini in obvestilom, da je postavitev delovnega prostora nastavljena na drsno](images/navigation-scrolling-layout.webp)

S pritiskom na `Super + L` en delovni prostor postane lebdeč, z drugim pritiskom postane drsen, s tretjim pa se vrne v dwindle. `Super + Alt + L` gre skozi njih v nasprotno smer.

Zgornja vrstica delovni prostor, na katerem si, označi z njegovo postavitvijo: kvadrat za dwindle, trikotnik za lebdečo in krog za drsno. Klik na to oznako prav tako kroži med postavitvami, enako pa naredi tudi tipka za zaslon na prenosnikih, ki jo imajo.

Izbira je na delovni prostor in ostane. Tako lahko delovni prostor 1 obdržiš na dwindle za brskanje in delovni prostor 2 na drsni za kodo, po ponovnem zagonu pa se bosta vrnila takšna.

Okno, ki tako ali tako lebdi (tisto, ki si ga izskočil z `Super + T`, ali aplikacija, ki se vedno odpre lebdeča), ostane lebdeče, ko se delovni prostor vrne na zlaganje.

### Privzeta postavitev

Novi delovni prostori in vsi, ki jim z `Super + L` nisi dal lastne postavitve, uporabljajo privzeto postavitev. Izberi jo pod _Videz > Postavitev delovnega prostora_: Zlaganje, Lebdeča ali Drsna. `omarchy hyprland workspace layout default scrolling` jo nastavi iz terminala.

Sprememba privzete postavitve ponastavi vsak delovni prostor brez oken nanjo, medtem ko tisti z okni na njem obdrži postavitev, ki jo ima. Okno, minimizirano v dock, še vedno šteje kot okno na delovnem prostoru, ki ga je zapustilo.

### Lebdeči delovni prostori

Lebdeči delovni prostor deluje kot tradicionalno namizje: okna se prekrivajo, ti pa jih premikaš in jim spreminjaš velikost sam. Vsako okno dobi naslovno vrstico v barvah tvoje teme, z gumbi za minimiziranje, maksimiziranje, zlaganje in zapiranje.

![Lebdeči delovni prostor s prekrivajočimi se okni, vsako z naslovno vrstico in gumbi za minimiziranje, maksimiziranje, zlaganje in zapiranje](images/navigation-floating-workspace.webp)

- Klikni okno, da ga prineseš v ospredje.
- Spremeni mu velikost z kateregakoli roba ali vogala.
- Dvoklikni naslovno vrstico, da maksimiziraš okno, pri čemer zgornja vrstica ostane vidna, in znova, da dobiš nazaj njegovo staro velikost.
- `Super + M` minimizira tudi fokusirano okno. Minimizirano okno čaka v docku; klikni njegovo aplikacijo, da ga prineseš nazaj.

Chrome in drugi brskalniki, ki temeljijo na Chromiumu, dobijo isto naslovno vrstico, ker jih Omarchy nastavi tako, da uporabljajo sistemsko naslovno vrstico. Brskalnik, ki si ga preklopil nazaj na njegov lastni okvir, preskoči naslovno vrstico in namesto nje uporablja svojo glavo; `Super + Alt + F` ga maksimizira, `Super + M` pa ga minimizira.

### Dock

Vsak delovni prostor ima dock, s tvojimi pripetimi aplikacijami, vsem, kar teče, in gumbom za aplikacije, ki odpre mrežo vseh aplikacij. `Super + Alt + Space` in _Aplikacije_ v meniju Omarchy odpreta tudi to mrežo. Dock ostane viden, ko je delovni prostor prazen, ko pa delovni prostor dobi okno, se skrije, dokler kazalec ne doseže njegovega roba. Celozaslonsko okno ga skrije v celoti.

![Dock prikazan nad dvema zloženima oknoma, upraviteljem datotek in Neovimom](images/navigation-dock-windows.webp)

![Mreža aplikacij z iskalnim poljem in ikono za vsako nameščeno aplikacijo](images/navigation-apps-grid.webp)

| Naredi to | Za |
| --- | --- |
| Klikni aplikacijo | Odpri jo ali prinesi njeno okno v ospredje. Znova klikni, da krožiš med njenimi okni |
| Srednje klikni aplikacijo | Odpri novo okno |
| Z desno tipko klikni aplikacijo | Obdrži jo v docku, vzemi jo iz njega ali jo zapri |
| Vleci ikono vzdolž docka | Premakni jo. Če tekočo aplikacijo povlečeš med druge, ostane tam |
| Povleci gumb za aplikacije proti drugemu robu zaslona | Premakni dock tja |
| Z desno tipko klikni gumb za aplikacije | Nastavi _Položaj_, _Postavitev_, _Vidnost_ in _Ozadje_ |
| Z desno tipko klikni aplikacijo na mreži ali pritisni `Delete` | Odstrani jo |

Nekaj aplikacij se na klik odzove drugače. Files prinese nazaj okno samo z delovnega prostora, na katerem si, sicer pa odpre novo. Terminal in Agent vedno zaženeta drugo okno, čeprav se minimizirano okno vrne najprej. Aplikacije, ki jih obdržiš v docku, so zbledele, ko ne tečejo.

Meni gumba za aplikacije, _Videz_ v meniju Omarchy in ukazi v terminalu vsi spreminjajo iste nastavitve:

| Nastavitev | Kaj naredi | V meniju Omarchy | Iz terminala |
| --- | --- | --- | --- |
| _Položaj_ | Izbere rob zaslona, na katerem je dock | _Videz > Dock > Položaj_ | `omarchy dock position left` |
| _Postavitev_ | Nastavi [privzeto postavitev](#the-default-layout) | _Videz > Postavitev delovnega prostora_ | `omarchy hyprland workspace layout default scrolling` |
| _Vidnost_ | Dock obdrži vedno viden, prva aplikacija ga skrije, ali ga obdrži vedno skritega | _Videz > Dock > Vidnost_ | `omarchy dock visibility always` |
| _Ozadje_ | Ikone obdrži vedno _Steklene_ ali _Prozorne_ | _Videz > Dock > Ozadje_ | `omarchy dock background glassy` |

Če ne nastaviš ozadja, ikone na praznem delovnem prostoru stojijo gole, ko pa ima delovni prostor okno, stojijo na stekleni polici, ki zamegli, kar je za njimi.

Če želiš dock izklopiti, uporabi _Videz > Dock > Vidnost > Onemogoči_ ali `omarchy dock visibility off`.

### Ikone na namizju

Namizje je, kot pride, golo. _Videz > Ikone na namizju_ postavi ikone po levi ali desni strani namizja, za tvoj računalnik, domačo mapo, dokumente, disk, omrežje, brskalnik, terminal, nastavitve in smeti. Dvoklikni eno, da jo odpreš.

Če želiš imeti samo nekatere od njih, poimenuj tiste, ki jih želiš, po vrsti:

```bash
omarchy desktop icons left home documents trash
omarchy desktop icons off
```

### Združevanje oken v skupine

Skupina je več oken, ki si delijo eno ploščico, kot zavihki. Okna združuješ z `Super + G`. Ko si enkrat v skupini, bo vsako okno, ki ga zaženeš, medtem ko je ta aktivna, pripadalo skupini. Med temi združenimi okni se lahko premikaš z `Super + Ctrl + Arrow Left/Right` ali z `Super + Alt + 1/2/3/4`, da greš neposredno na združena okna po vrsti.

Okno lahko premakneš iz skupine z `Super + Alt + G` ali razstaviš celotno skupino tako, da znova pritisneš `Super + G`. Nazadnje lahko okna zunaj skupine premakneš vanjo z `Super + Alt + Arrows`.

### Izskakovanje oken

Okno lahko z `Super + O` izskočiš iz njegove dodelitve delovnemu prostoru. To ga bo pripelo kot lebdeče okno, ki ti sledi na katerikoli delovni prostor greš. Odlično za video predvajalnike in podobno.

![Activity Monitor izskočen in lebdeč nad dvema zloženima oknoma](images/navigation-popped-window.webp)

### Delovni prostor scratchpad

Obstaja poseben delovni prostor scratchpad v polni velikosti, ki prekriva katerikoli delovni prostor, na katerem si trenutno. Do tega, kar je na njem, dostopaš z `Super + S`, okna pa tja postavljaš z `Super + Alt + S`.

Dobro deluje za kontrole ali terminal, ki ga želiš hitro uporabiti, ne da bi zapustil trenutni delovni prostor.

### Konzola Quake

Nazadnje obstaja konzola Quake v polovični višini, ki se spusti nad katerikoli delovni prostor, na katerem si trenutno. Preklopiš jo z `Super + the key above Tab` (grave na ameriških postavitvah), okno pa tja postaviš z `Super + Shift + the key above Tab`.

Ko se prvič odpre, zažene tvojega privzetega [agenta](32-ai.md) ali te prosi, da enega izbereš, če ga še nisi izbral. Medtem ko konzola drži eno samo okno, se spusti kot sredinska plošča, namesto da bi se raztegnila čez zaslon. Nanjo postavi drugo aplikacijo in vrnila se bo na polno širino, da imata obe prostor sedeti drug ob drugi.

Če želiš okno premakniti s scratchpada ali konzole, ga pošlji neposredno na drug delovni prostor z nečim, kot je `Super + Shift + 1`.

### Malo se je treba navaditi!

Traja malo časa, da se navadiš tako krmariti po namizju, ko pa se, se bo težko vrniti k tradicionalni izkušnji namizja, gnani z miško!
