# Okná a pracovné plochy

Omarchy je dlaždicová pracovná plocha: okná sa usporiadajú tak, aby vyplnili obrazovku, namiesto toho, aby sa prekrývali, a medzi nimi a medzi pracovnými plochami (virtuálnymi pracovnými plochami) sa pohybujete z klávesnice. Všetko v Omarchy sa deje cez klávesnicu. _VŠETKO!_

Keď sa systém prvýkrát spustí, dostanete prázdnu pracovnú plochu s hornou lištou a dokom a môžete kliknúť na aplikáciu v doku alebo na logo Omarchy v hornej lište. Rýchly spôsob je však stlačiť `Super + Space`, čím zobrazíte ponuku Omarchy, a odtiaľ môžete robiť takmer všetko.

![Prázdna pracovná plocha s hornou lištou hore a dokom s pripnutými aplikáciami dole](images/navigation-dock.webp)

Ponuka Omarchy však väčšinu času ani nemá byť hlavným spôsobom ovládania systému. Dá sa to aj rýchlejšie! Všetky najdôležitejšie aplikácie sú viazané priamo na jednotlivé klávesové skratky. Terminál spustíte pomocou `Super + Return` a prehliadač pomocou `Super + Shift + Return`. Skúste urobiť jedno po druhom a uvidíte kúzlo dlaždicového usporiadania Hyprland v akcii:

![Prehliadač a terminál dlaždicovo vedľa seba](images/navigation-browser-terminal.webp)

Potom môžete stlačiť `Super + J`, aby ste ich naskladali na seba namiesto vedľa seba:

![Prehliadač naskladaný na termináli](images/navigation-stacked.webp)

Znova stlačte `Super + J`, aby ste ich vrátili do polohy vedľa seba. Potom skúste `Super + Shift + Arrow Right` v prehliadači, aby ste okná vymenili.

Teraz skúste `Super + Shift + T` na spustenie Activity Monitor. Zobrazí sa ako plávajúce okno s titulkovým pruhom, za ktorý ho môžete ťahať, a tlačidlami na minimalizáciu, maximalizáciu, dlaždicové usporiadanie a zatvorenie. Každé plávajúce okno ho dostane, kdekoľvek je. Môžete ho usporiadať dlaždicovo pomocou jeho tlačidla na dlaždicové usporiadanie alebo `Super + T` (a opätovným stlačením ho znova premeníte na plávajúce, pretože dlaždicové okno nemá titulkový pruh). Teraz stlačte `Super + Shift + F`, aby ste otvorili správcu súborov. Budete mať pekné štvorité usporiadanie:

![Štyri dlaždicové okná: prehliadač, terminál, monitor aktivity a správca súborov](images/navigation-fourway-tiling.webp)

### Pohybovanie sa

Toto sú klávesové skratky, ktoré budete používať celý deň. Úplný zoznam je v [klávesových skratkách](10-hotkeys.md) a `Super + K` ho zobrazí na obrazovke.

| Klávesová skratka | Funkcia |
| --- | --- |
| `Super + Arrow` | Presunie zameranie na okno v danom smere. Kurzor sa presunie do jeho stredu a na okraji obrazovky sa zameranie prenesie na monitor na tej strane |
| `Super + Shift + Arrow` | Vymení okno s oknom v danom smere |
| `Super + 2` | Prejde na druhú pracovnú plochu |
| `Super + Shift + 2` | Presunie zamerané okno na druhú pracovnú plochu (`Super + Shift + 1` ho presunie späť) |
| `Super + Shift + Alt + 2` | Presunie zamerané okno na druhú pracovnú plochu bez prepnutia na ňu |
| `Super + W` alebo `Super + Q` | Zatvorí okno |
| `Ctrl + Alt + Delete` | Zatvorí všetky okná |
| `Super + F` | Celá obrazovka |
| `Super + Alt + F` | Celá šírka, pričom horná lišta zostane |
| `Super + Ctrl + F` | Celá obrazovka v rámci okna (skvelé pre YouTube!) |

Ak podržíte `Super` a myšou kliknete na okno, budete môcť zmeniť, kde sa nachádza. Ak podržíte `Super` a použijete pravé tlačidlo myši, môžete voľne meniť veľkosť okna.

### Viac než jeden monitor

Pri viac než jednom monitore má každý monitor svoje vlastné pracovné plochy 1 až 10 a horná lišta každého monitora zobrazuje jeho vlastné pracovné plochy a tú, ktorú práve zobrazuje.

- `Super + 2` prejde na druhú pracovnú plochu monitora, na ktorom ste.
- `Super + Tab` cykluje cez pracovné plochy na monitore, na ktorom ste.
- `Super + Shift + Ctrl + Arrows` presunie okno, na ktorom ste, na monitor v danom smere, na pracovnú plochu, ktorú zobrazuje.
- `Super + Shift + Alt + Arrows` presunie pracovnú plochu, na ktorej ste, na monitor v danom smere, kde prevezme rovnaké číslo, ak je voľné.

Monitor si zachová svoje pracovné plochy, keď ho odpojíte: pripoja sa k inej obrazovke, očíslované po tých, ktoré už má, a keď sa monitor vráti, vrátia sa pod svoje staré čísla.

### Rozloženie dwindle vs. rolujúce rozloženie

Predvolené rozloženie Omarchy sa nazýva dwindle. Všetky okná, ktoré otvoríte na jednej pracovnej ploche, udržiava stále viditeľné, aj keď ich musí zmenšiť.

![Rozloženie dwindle s tromi oknami zdieľajúcimi jednu pracovnú plochu](images/navigation-dwindle-layout.webp)

Môžete sa však tiež rozhodnúť zmeniť pracovnú plochu na rolujúce rozloženie, kde sú okná zoradené vedľa seba až za viditeľný okraj displeja. Alebo ju môžete urobiť plávajúcou, kde sa okná voľne prekrývajú a umiestňujete si ich sami.

![Rolujúce rozloženie s dvoma oknami na celú výšku a upozornením, že rozloženie pracovnej plochy je nastavené na rolujúce](images/navigation-scrolling-layout.webp)

Stlačením `Super + L` sa jedna pracovná plocha zmení na plávajúcu, ďalším stlačením na rolujúcu a tretím stlačením sa vráti na dwindle. `Super + Alt + L` nimi prechádza opačným smerom.

Horná lišta označuje pracovnú plochu, na ktorej ste, jej rozložením: štvorec pre dwindle, trojuholník pre plávajúce a kruh pre rolujúce. Kliknutím na túto značku sa rozloženie tiež cykluje, rovnako ako kláves displeja na laptopoch, ktoré ho majú.

Voľba je pre každú pracovnú plochu samostatná a zostáva zachovaná. Takže pracovnú plochu 1 môžete nechať na dwindle na prehliadanie a pracovnú plochu 2 na rolujúcom na kód a po reštarte sa vrátia takto.

Okno, ktoré pláva aj tak (také, ktoré ste vysunuli pomocou `Super + T`, alebo aplikácia, ktorá sa vždy otvára ako plávajúca), zostane plávajúce, keď sa pracovná plocha vráti na dlaždicové usporiadanie.

### Predvolené rozloženie

Nové pracovné plochy a všetky, ktorým ste nedali vlastné rozloženie pomocou `Super + L`, používajú predvolené rozloženie. Vyberte ho v časti _Vzhľad > Rozloženie pracovnej plochy_: Dlaždicové, Plávajúce alebo Rolujúce. `omarchy hyprland workspace layout default scrolling` ho nastaví z terminálu.

Zmena predvoleného rozloženia obnoví naň každú pracovnú plochu bez okien, zatiaľ čo tá s oknami si zachová rozloženie, ktoré má. Okno minimalizované do doku sa stále počíta ako okno na pracovnej ploche, ktorú opustilo.

### Plávajúce pracovné plochy

Plávajúca pracovná plocha funguje ako tradičná pracovná plocha: okná sa prekrývajú a presúvate a meníte ich veľkosť sami. Každé okno dostane titulkový pruh vo farbách vašej témy s tlačidlami na minimalizáciu, maximalizáciu, dlaždicové usporiadanie a zatvorenie.

![Plávajúca pracovná plocha s prekrývajúcimi sa oknami, každé s titulkovým pruhom a tlačidlami na minimalizáciu, maximalizáciu, dlaždicové usporiadanie a zatvorenie](images/navigation-floating-workspace.webp)

- Kliknite na okno, aby ste ho priniesli dopredu.
- Meňte jeho veľkosť z ľubovoľného okraja alebo rohu.
- Dvakrát kliknite na titulkový pruh, aby ste okno maximalizovali, pričom horná lišta zostane viditeľná, a znova, aby ste získali späť jeho starú veľkosť.
- `Super + M` tiež minimalizuje zamerané okno. Minimalizované okno čaká v doku; kliknite na jeho aplikáciu, aby ste ho priniesli späť.

Chrome a iné prehliadače založené na Chromium dostanú rovnaký titulkový pruh, pretože Omarchy ich nastavuje na používanie systémového titulkového pruhu. Prehliadač, ktorý ste prepli späť na jeho vlastný rám, titulkový pruh preskočí a namiesto toho používa svoju vlastnú hlavičku; `Super + Alt + F` ho maximalizuje a `Super + M` ho minimalizuje.

### Dok

Každá pracovná plocha má dok s vašimi pripnutými aplikáciami, všetkým, čo beží, a tlačidlom aplikácií, ktoré otvára mriežku všetkých aplikácií. `Super + Alt + Space` a _Aplikácie_ v ponuke Omarchy otvárajú túto mriežku tiež. Dok zostáva vonku, kým je pracovná plocha prázdna, a keď má pracovná plocha okno, skryje sa, kým ukazovateľ nedosiahne jej okraj. Okno na celú obrazovku ho skryje úplne.

![Dok zobrazený cez dve dlaždicové okná, správcu súborov a Neovim](images/navigation-dock-windows.webp)

![Mriežka aplikácií s vyhľadávacím poľom a ikonou pre každú nainštalovanú aplikáciu](images/navigation-apps-grid.webp)

| Urobte toto | Aby ste |
| --- | --- |
| Kliknite na aplikáciu | Otvoríte ju alebo prinesiete jej okno dopredu. Opätovným kliknutím budete cyklovať cez jej okná |
| Kliknite na aplikáciu stredným tlačidlom | Otvoríte nové okno |
| Kliknite na aplikáciu pravým tlačidlom | Necháte ju v doku, odstránite ju z neho alebo ju ukončíte |
| Potiahnite ikonu pozdĺž doku | Presuniete ju. Potiahnutie bežiacej aplikácie medzi ostatné ju tam nechá |
| Potiahnite tlačidlo aplikácií smerom k inému okraju obrazovky | Presuniete dok tam |
| Kliknite pravým tlačidlom na tlačidlo aplikácií | Nastavíte _Pozíciu_, _Rozloženie_, _Viditeľnosť_ a _Pozadie_ |
| Kliknite pravým tlačidlom na aplikáciu v mriežke alebo stlačte `Delete` | Odinštalujete ju |

Niekoľko aplikácií reaguje na kliknutie inak. Files prináša späť iba okno z pracovnej plochy, na ktorej ste, a inak otvorí nové. Terminal a Agent vždy spustia ďalšie okno, hoci minimalizované okno sa vráti ako prvé. Aplikácie, ktoré necháte v doku, sú vyblednuté, keď nebežia.

Ponuka tlačidla aplikácií, _Vzhľad_ v ponuke Omarchy a príkazy v termináli menia všetky tie isté nastavenia:

| Nastavenie | Čo robí | V ponuke Omarchy | Z terminálu |
| --- | --- | --- | --- |
| _Pozícia_ | Vyberá okraj obrazovky, na ktorom dok sedí | _Vzhľad > Dok > Pozícia doku_ | `omarchy dock position left` |
| _Rozloženie_ | Nastavuje [predvolené rozloženie](#the-default-layout) | _Vzhľad > Rozloženie pracovnej plochy_ | `omarchy hyprland workspace layout default scrolling` |
| _Viditeľnosť_ | Necháva dok vždy zapnutý, nechá ho skryť prvou aplikáciou alebo ho nechá vždy skrytý | _Vzhľad > Dok > Viditeľnosť doku_ | `omarchy dock visibility always` |
| _Pozadie_ | Udržiava ikony vždy _Glassy_ alebo _Clear_ | _Vzhľad > Dok > Pozadie doku_ | `omarchy dock background glassy` |

Pokiaľ nenastavíte pozadie, ikony stoja holé na prázdnej pracovnej ploche a na sklenenej poličke, ktorá rozmaže čokoľvek za nimi, keď má pracovná plocha okno.

Ak chcete dok vypnúť, použite _Vzhľad > Dok > Viditeľnosť doku > Vypnúť dok_ alebo `omarchy dock visibility off`.

### Zoskupovanie okien

Skupina je niekoľko okien zdieľajúcich jednu dlaždicu, ako karty. Okná zoskupujete pomocou `Super + G`. Keď ste v skupine, každé okno, ktoré spustíte, kým je aktívna, bude patriť do skupiny. Medzi týmito zoskupenými oknami sa môžete pohybovať pomocou `Super + Ctrl + Arrow Left/Right` alebo `Super + Alt + 1/2/3/4`, aby ste prešli priamo na zoskupené okná v poradí.

Okno môžete presunúť zo zoskupenia pomocou `Super + Alt + G` alebo rozobrať celú skupinu opätovným stlačením `Super + G`. Nakoniec môžete okná mimo skupiny presunúť do nej pomocou `Super + Alt + Arrows`.

### Vysúvanie okien

Okno môžete vysunúť z jeho pridelenia pracovnej ploche pomocou `Super + O`. Tým ho pripnete ako plávajúce okno, ktoré vás nasleduje na ktorúkoľvek pracovnú plochu, na ktorú prejdete. Skvelé pre prehrávače videa a podobne.

![Monitor aktivity vysunutý a plávajúci nad dvoma dlaždicovými oknami](images/navigation-popped-window.webp)

### Pracovná plocha scratchpad

Existuje špeciálna pracovná plocha scratchpad v plnej veľkosti, ktorá prekrýva ktorúkoľvek pracovnú plochu, na ktorej práve ste. K tomu, čo je na nej, sa dostanete pomocou `Super + S` a okná tam umiestňujete pomocou `Super + Alt + S`.

Dobre funguje pre ovládacie prvky alebo terminál, s ktorým chcete rýchlo pracovať bez opustenia aktuálnej pracovnej plochy.

### Konzola Quake

Nakoniec je tu konzola Quake s polovičnou výškou, ktorá sa spustí cez ktorúkoľvek pracovnú plochu, na ktorej práve ste. Prepínate ju pomocou `Super + the key above Tab` (grave na rozloženiach US) a okno tam umiestnite pomocou `Super + Shift + the key above Tab`.

Pri prvom otvorení spustí vášho predvoleného [agent](32-ai.md) alebo vás požiada, aby ste si jedného vybrali, ak ste si ešte žiadneho nevybrali. Kým konzola obsahuje jedno okno, spustí sa ako centrovaný panel namiesto toho, aby sa roztiahla cez obrazovku. Dajte na ňu druhú aplikáciu a vráti sa na plnú šírku, aby mali obe miesto sedieť vedľa seba.

Ak chcete okno presunúť zo scratchpadu alebo z konzoly, pošlite ho priamo na inú pracovnú plochu napríklad pomocou `Super + Shift + 1`.

### Chce to trochu zvyku!

Chvíľu trvá, kým si zvyknete navigovať svoju pracovnú plochu takto, ale keď si zvyknete, bude ťažké vrátiť sa k tradičnému zážitku z pracovnej plochy ovládanej myšou!
