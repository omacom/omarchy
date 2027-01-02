# Okná a pracovné plochy

Omarchy je dlaždicová plocha: okná sa usporiadajú tak, aby vyplnili obrazovku, namiesto toho, aby sa prekrývali, a medzi nimi aj medzi pracovnými plochami (virtuálnymi plochami) sa presúvate z klávesnice. Všetko v Omarchy sa deje cez klávesnicu. _VŠETKO!_

Najrýchlejšie sa to naučíte, keď vám to ukáže Omi: vyberte _Učiť sa > Prehliadka s Omi_ v ponuke Omarchy alebo kliknite na oznámenie, ktoré dostanete pri novej inštalácii. Otvorí pár aplikácií, popresúva ich a potom vás nechá vyskúšať si klávesové skratky na vlastnej koži. Trvá to pár minút, zapne vám zvuk, ak ho máte stlmený, a končí sa skratkou `Super + D`.

Keď sa systém prvýkrát spustí, dostanete prázdnu pracovnú plochu s horným panelom a dokom a môžete kliknúť na aplikáciu v doku alebo na logo Omarchy v hornom paneli. Rýchly spôsob je však stlačiť `Super + Space`, čím zobrazíte ponuku Omarchy, a odtiaľ zvládnete takmer všetko.

![Prázdna pracovná plocha s horným panelom hore a dokom pripnutých aplikácií dole](images/navigation-dock.webp)

Ponuka Omarchy však väčšinou ani nemá byť hlavným spôsobom ovládania systému. Dá sa to aj rýchlejšie! Všetky najdôležitejšie aplikácie sú naviazané priamo na jednotlivé klávesové skratky. Terminál spustíte skratkou `Super + Return` a prehliadač skratkou `Super + Shift + Return`. Skúste urobiť jedno po druhom a uvidíte kúzlo dlaždicového usporiadania v Hyprland v akcii:

![Prehliadač a terminál vydláždené vedľa seba](images/navigation-browser-terminal.webp)

Potom môžete stlačiť `Super + J` a naskladať ich na seba namiesto vedľa seba:

![Prehliadač naskladaný na termináli](images/navigation-stacked.webp)

Stlačte `Super + J` znova, čím ich vrátite do polohy vedľa seba. Potom skúste `Super + Shift + Arrow Right`, keď ste v prehliadači, a okná sa vymenia.

Teraz skúste `Super + Shift + T` a spustite Activity Monitor. Zobrazí sa ako plávajúce okno s titulkovým pruhom, za ktorý ho môžete ťahať, a s tlačidlami na minimalizáciu, maximalizáciu, vydláždenie a zatvorenie. Každé plávajúce okno ho dostane, nech je kdekoľvek. Vydláždiť ho môžete jeho tlačidlom na vydláždenie alebo skratkou `Super + T` (a opätovným stlačením ho znova urobíte plávajúcim, pretože vydláždené okno nemá titulkový pruh). Teraz stlačte `Super + Shift + F` a otvorte správcu súborov. Budete mať pekné usporiadanie štyroch okien:

![Štyri vydláždené okná: prehliadač, terminál, activity monitor a správca súborov](images/navigation-fourway-tiling.webp)

### Presúvanie sa

Toto sú klávesové skratky, ktoré budete používať celý deň. Úplný zoznam je v časti [klávesové skratky](10-hotkeys.md) a skratka `Super + K` ho zobrazí na obrazovke.

| Klávesová skratka | Funkcia |
| --- | --- |
| `Super + Arrow` | Presunúť zameranie na okno v danom smere. Kurzor sa presunie do jeho stredu a na okraji obrazovky sa zameranie prenesie na monitor na tej strane |
| `Super + Shift + Arrow` | Vymeniť okno s oknom v danom smere |
| `Super + 2` | Prejsť na druhú pracovnú plochu |
| `Super + Shift + 2` | Presunúť zamerané okno na druhú pracovnú plochu (`Super + Shift + 1` ho presunie späť) |
| `Super + Shift + Alt + 2` | Presunúť zamerané okno na druhú pracovnú plochu bez prepnutia na ňu |
| `Super + W` alebo `Super + Q` | Zatvoriť okno |
| `Ctrl + Alt + Delete` | Zatvoriť všetky okná |
| `Super + F` | Celá obrazovka |
| `Super + Alt + F` | Plná šírka pri zachovaní horného panela |
| `Super + Ctrl + F` | Celá obrazovka v rámci okna (skvelé pre YouTube!) |

Ak podržíte `Super` a myšou kliknete na okno, budete môcť zmeniť usporiadanie toho, kde sedí. Ak podržíte `Super` a použijete pravé tlačidlo myši, môžete voľne meniť veľkosť okna.

### Viac než jeden monitor

Pri viac než jednom monitore má každý monitor vlastné pracovné plochy 1 až 10 a horný panel každého monitora zobrazuje jeho vlastné pracovné plochy aj tú, ktorú práve zobrazuje.

- `Super + 2` prejde na druhú pracovnú plochu monitora, na ktorom ste.
- `Super + Tab` cykluje cez pracovné plochy na monitore, na ktorom ste.
- `Super + Shift + Ctrl + Arrows` presunie okno, na ktorom ste, na monitor v danom smere, na pracovnú plochu, ktorú zobrazuje.
- `Super + Shift + Alt + Arrows` presunie pracovnú plochu, na ktorej ste, na monitor v danom smere, kde prevezme rovnaké číslo, ak je voľné.

Monitor si svoje pracovné plochy zachová, keď ho odpojíte: pripoja sa k inej obrazovke, očíslované za tými, ktoré už má, a keď sa monitor vráti, vrátia sa pod svoje staré čísla.

### Rozloženie dwindle vs. posúvateľné rozloženie

Predvolené rozloženie Omarchy sa nazýva dwindle. Všetky okná, ktoré otvoríte na jednej pracovnej ploche, udržiava neustále viditeľné, aj keby ich malo zmenšiť.

![Rozloženie dwindle s tromi oknami, ktoré zdieľajú jednu pracovnú plochu](images/navigation-dwindle-layout.webp)

Môžete si však tiež zvoliť premeniť pracovnú plochu na posúvateľné rozloženie, kde sú okná zoradené vedľa seba až za viditeľný okraj displeja. Alebo z nej môžete urobiť plávajúcu, kde sa okná voľne prekrývajú a umiestňujete si ich sami.

![Posúvateľné rozloženie s dvomi oknami v plnej výške a oznámením, že rozloženie pracovnej plochy je nastavené na posúvateľné](images/navigation-scrolling-layout.webp)

Stlačením `Super + L` zmeníte jednu pracovnú plochu na plávajúcu, ďalším stlačením na posúvateľnú a tretím stlačením ju vrátite na dwindle. `Super + Alt + L` prechádza nimi opačným smerom.

Horný panel označuje pracovnú plochu, na ktorej ste, jej rozložením: štvorec pre dwindle, trojuholník pre plávajúce a kruh pre posúvateľné. Kliknutie na túto značku tiež cykluje rozloženie a robí to aj kláves displeja na laptopoch, ktoré ho majú.

Voľba je pre každú pracovnú plochu zvlášť a zostáva zachovaná. Pracovnú plochu 1 si tak môžete nechať na dwindle na prehliadanie a pracovnú plochu 2 na posúvateľnom rozložení na kód a po reštarte sa vrátia presne tak.

Okno, ktoré pláva aj tak (také, ktoré ste vysunuli skratkou `Super + T`, alebo aplikácia, ktorá sa vždy otvára ako plávajúca), zostane plávajúce, aj keď sa pracovná plocha vráti k dlaždicovému usporiadaniu.

### Predvolené rozloženie

Nové pracovné plochy a všetky, ktorým ste skratkou `Super + L` nedali vlastné rozloženie, používajú predvolené rozloženie. Vyberte si ho v časti _Vzhľad > Rozloženie pracovnej plochy_: Dlaždicové, Plávajúce alebo Posúvateľné. `omarchy hyprland workspace layout default scrolling` ho nastaví z terminálu.

Zmena predvoleného rozloženia obnoví naň každú pracovnú plochu bez okien, zatiaľ čo tá, ktorá na sebe okná má, si zachová rozloženie, ktoré má. Okno minimalizované do doku sa stále počíta ako okno na pracovnej ploche, ktorú opustilo.

### Plávajúce pracovné plochy

Plávajúca pracovná plocha funguje ako tradičná plocha: okná sa prekrývajú a presúvate a meníte ich veľkosť sami. Každé okno dostane titulkový pruh vo farbách vašej témy s tlačidlami na minimalizáciu, maximalizáciu, vydláždenie a zatvorenie.

![Plávajúca pracovná plocha s prekrývajúcimi sa oknami, z ktorých každé má titulkový pruh a tlačidlá na minimalizáciu, maximalizáciu, vydláždenie a zatvorenie](images/navigation-floating-workspace.webp)

- Kliknutím na okno ho prenesiete dopredu.
- Zmeňte jeho veľkosť z ľubovoľného okraja alebo rohu.
- Dvojitým kliknutím na titulkový pruh okno maximalizujete, pričom horný panel zostane viditeľný, a opätovným dvojitým kliknutím mu vrátite starú veľkosť.
- `Super + M` tiež minimalizuje zamerané okno. Minimalizované okno čaká v doku; kliknite na jeho aplikáciu, čím ho prinesiete späť.

Chrome a ďalšie prehliadače založené na Chromium dostanú rovnaký titulkový pruh, pretože ich Omarchy nastavuje na používanie systémového titulkového pruhu. Prehliadač, ktorý ste prepli späť na vlastný rám, titulkový pruh preskočí a namiesto toho použije vlastnú hlavičku; `Super + Alt + F` ho maximalizuje a `Super + M` ho minimalizuje.

### Dok

Každá pracovná plocha má dok s vašimi pripnutými aplikáciami, všetkým, čo beží, a tlačidlom aplikácií, ktoré otvára mriežku všetkých aplikácií. `Super + Alt + Space` a _Aplikácie_ v ponuke Omarchy otvárajú túto mriežku tiež. Dok zostáva vonku, kým je pracovná plocha prázdna, a keď už má pracovná plocha okno, skryje sa, kým ukazovateľ nedosiahne jeho okraj. Okno na celú obrazovku ho skryje úplne.

![Dok zobrazený cez dve vydláždené okná, správcu súborov a Neovim](images/navigation-dock-windows.webp)

![Mriežka aplikácií s vyhľadávacím poľom a ikonou pre každú nainštalovanú aplikáciu](images/navigation-apps-grid.webp)

| Urobte toto | Aby ste |
| --- | --- |
| Kliknite na aplikáciu | Otvoríte ju alebo prinesiete jej okno dopredu. Opätovným kliknutím cyklujete cez jej okná |
| Kliknite stredným tlačidlom na aplikáciu | Otvoríte nové okno |
| Kliknite pravým tlačidlom na aplikáciu | Necháte ju v doku, vyberiete ju z neho alebo ju ukončíte |
| Potiahnite ikonu pozdĺž doku | Presuniete ju. Potiahnutie bežiacej aplikácie medzi ostatné ju tam ponechá |
| Potiahnite tlačidlo aplikácií smerom k inému okraju obrazovky | Presuniete dok tam |
| Kliknite pravým tlačidlom na tlačidlo aplikácií | Nastavíte _Pozíciu_, _Rozloženie_, _Viditeľnosť_ a _Pozadie_ |
| Kliknite pravým tlačidlom na aplikáciu v mriežke alebo stlačte `Delete` | Odinštalujete ju |

Pár aplikácií na kliknutie reaguje inak. Files prinesie späť okno len z pracovnej plochy, na ktorej ste, a inak otvorí nové. Terminal a Agent vždy spustia ďalšie okno, hoci minimalizované okno sa vráti ako prvé. Aplikácie, ktoré si nechávate v doku, sú vyblednuté, kým nebežia.

Ponuka tlačidla aplikácií, _Vzhľad_ v ponuke Omarchy aj príkazy v termináli menia tie isté nastavenia:

| Nastavenie | Čo robí | V ponuke Omarchy | Z terminálu |
| --- | --- | --- | --- |
| _Pozícia_ | Vyberie okraj obrazovky, na ktorom dok sedí | _Vzhľad > Dok > Pozícia_ | `omarchy dock position left` |
| _Rozloženie_ | Nastaví [predvolené rozloženie](#the-default-layout) | _Vzhľad > Rozloženie pracovnej plochy_ | `omarchy hyprland workspace layout default scrolling` |
| _Viditeľnosť_ | Nechá dok vždy zapnutý, nechá ho skryť prvou aplikáciou alebo ho nechá vždy skrytý | _Vzhľad > Dok > Viditeľnosť_ | `omarchy dock visibility always` |
| _Pozadie_ | Nechá ikony vždy _Glassy_ alebo _Clear_ | _Vzhľad > Dok > Pozadie_ | `omarchy dock background glassy` |

Ak nenastavíte pozadie, ikony stoja holé na prázdnej pracovnej ploche a na sklenenej poličke, ktorá rozmaže čokoľvek za nimi, keď už má pracovná plocha okno.

Ak chcete dok vypnúť, použite _Vzhľad > Dok > Viditeľnosť > Vypnúť_ alebo `omarchy dock visibility off`. Potom vyjde von len vtedy, keď je okno minimalizované, aby ste to okno mohli dostať späť, ibaže má panel [zoznam okien alebo panel ponúk](09-the-top-bar.md#a-taskbar-or-a-menu-bar).

### Ikony na ploche

Plocha je v dodanom stave holá. _Vzhľad > Ikony na ploche_ umiestni ikony po jej ľavej alebo pravej strane pre váš počítač, domovský priečinok, dokumenty, disk, sieť, prehliadač, terminál, nastavenia a kôš. Dvojitým kliknutím na jednu ju otvoríte.

Ak chcete mať len niektoré z nich, pomenujte tie, ktoré chcete, v poradí:

```bash
omarchy desktop icons left home documents trash
omarchy desktop icons off
```

### Zoskupovanie okien

Skupina je niekoľko okien, ktoré zdieľajú jednu dlaždicu, ako karty. Okná zoskupíte pomocou `Super + G`. Keď už ste v skupine, každé okno, ktoré spustíte, kým je aktívna, bude patriť do skupiny. Medzi týmito zoskupenými oknami sa môžete presúvať pomocou `Super + Ctrl + Arrow Left/Right` alebo `Super + Alt + 1/2/3/4`, čím prejdete priamo na zoskupené okná v poradí.

Okno môžete zo zoskupenia presunúť von skratkou `Super + Alt + G` alebo celú skupinu rozobrať opätovným stlačením `Super + G`. Nakoniec môžete okná mimo skupiny presunúť do nej skratkou `Super + Alt + Arrows`.

### Vysúvanie okien

Okno môžete vysunúť z jeho priradenia k pracovnej ploche skratkou `Super + O`. Tým ho pripnete ako plávajúce okno, ktoré vás nasleduje, na ktorúkoľvek pracovnú plochu prejdete. Skvelé pre prehrávače videa a podobne.

![Activity monitor vysunutý a plávajúci nad dvomi vydláždenými oknami](images/navigation-popped-window.webp)

### Pracovná plocha scratchpad

Existuje špeciálna pracovná plocha scratchpad v plnej veľkosti, ktorá prekrýva ktorúkoľvek pracovnú plochu, na ktorej práve ste. K tomu, čo je na nej, sa dostanete pomocou `Super + S` a okná tam umiestnite pomocou `Super + Alt + S`.

Dobre funguje pre ovládacie prvky alebo terminál, s ktorým chcete rýchlo pracovať bez opustenia aktuálnej pracovnej plochy.

### Konzola Quake

Nakoniec je tu konzola Quake s polovičnou výškou, ktorá sa spustí cez ktorúkoľvek pracovnú plochu, na ktorej práve ste. Prepnete ju skratkou `Super + the key above Tab` (grave na rozloženiach US) a okno tam umiestnite skratkou `Super + Shift + the key above Tab`.

Pri prvom otvorení spustí terminál. Ak tam radšej chcete mať svojho predvoleného [agenta](32-ai.md), vyberte si ho v časti _Nastavenie > Klávesnica > Qconsole_. Stroje nainštalované predtým, než toto nastavenie existovalo, zostanú na agentovi, kým ho nezmeníte.

Kým konzola drží jedno okno, spustí sa ako vycentrovaný panel, namiesto toho, aby sa tiahla cez obrazovku. Dajte na ňu druhú aplikáciu a vráti sa na plnú šírku, aby mali obe miesto sedieť vedľa seba.

Ak chcete okno presunúť preč zo scratchpadu alebo z konzoly, pošlite ho priamo na inú pracovnú plochu niečím ako `Super + Shift + 1`.

### Chvíľu trvá, kým si na to zvyknete!

Chvíľu trvá, kým si na takúto navigáciu po ploche zvyknete, ale keď sa vám to podarí, bude ťažké vrátiť sa k tradičnému zážitku z plochy ovládanej myšou!
