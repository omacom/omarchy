# Okná a pracovné priestory

Omarchy je dlaždicová pracovná plocha: okná sa usporadúvajú tak, aby vyplnili obrazovku, namiesto toho, aby sa prekrývali, a vy sa medzi nimi a medzi pracovnými priestormi (virtuálnymi pracovnými plochami) presúvate z klávesnice. Všetko v Omarchy sa deje cez klávesnicu. _VŠETKO!_

Keď sa systém prvýkrát spustí, dostanete prázdny pracovný priestor s hornou lištou a dokom a môžete kliknúť na aplikáciu v doku alebo na logo Omarchy v hornej lište. Rýchly spôsob je však stlačiť `Super + Space`, čím zobrazíte ponuku Omarchy, a odtiaľ môžete robiť takmer všetko.

![Prázdny pracovný priestor s hornou lištou hore a dokom s pripnutými aplikáciami dole](images/navigation-dock.webp)

Ponuka Omarchy však väčšinou ani nie je určená ako hlavný spôsob ovládania systému. Môžete to zvládnuť ešte rýchlejšie! Všetky najdôležitejšie aplikácie sú naviazané priamo na jednotlivé klávesové skratky. Terminál spustíte pomocou `Super + Return` a prehliadač pomocou `Super + Shift + Return`. Skúste urobiť jedno po druhom a uvidíte kúzlo dlaždicového usporiadania v Hyprland v akcii:

![Prehliadač a terminál vydláždené vedľa seba](images/navigation-browser-terminal.webp)

Potom môžete stlačiť `Super + J`, aby ste ich naskladali na seba namiesto vedľa seba:

![Prehliadač naskladaný na termináli](images/navigation-stacked.webp)

Znova stlačte `Super + J`, aby ste ich vrátili do polohy vedľa seba. Potom skúste `Super + Shift + Arrow Right` v prehliadači, aby ste vymenili okná.

Teraz skúste `Super + Shift + T`, čím spustíte Activity Monitor. Ten sa zobrazí ako plávajúce okno s titulkovým pruhom, za ktorý ho môžete ťahať, a s tlačidlami na minimalizáciu, maximalizáciu, vydláždenie a zatvorenie. Každé plávajúce okno ho dostane, nech je kdekoľvek. Môžete ho vydláždiť pomocou jeho tlačidla na dlaždice alebo `Super + T` (a znova to stlačiť, aby opäť plávalo, pretože vydláždené okno nemá titulkový pruh). Teraz stlačte `Super + Shift + F`, čím otvoríte správcu súborov. Budete mať pekné usporiadanie štyroch okien:

![Štyri vydláždené okná: prehliadač, terminál, monitor aktivity a správca súborov](images/navigation-fourway-tiling.webp)

### Presúvanie sa

Toto sú klávesové skratky, ktoré budete používať celý deň. Úplný zoznam je v časti [klávesové skratky](10-hotkeys.md) a `Super + K` ho zobrazí na obrazovke.

| Klávesová skratka | Funkcia |
| --- | --- |
| `Super + Arrow` | Presunúť zameranie na okno v danom smere. Kurzor sa presunie do jeho stredu a na okraji obrazovky sa zameranie prenesie na monitor na tej strane |
| `Super + Shift + Arrow` | Vymeniť okno s oknom v danom smere |
| `Super + 2` | Prejsť na druhý pracovný priestor |
| `Super + Shift + 2` | Presunúť zamerané okno na druhý pracovný priestor (`Super + Shift + 1` ho presunie späť) |
| `Super + Shift + Alt + 2` | Presunúť zamerané okno na druhý pracovný priestor bez prepnutia naň |
| `Super + W` or `Super + Q` | Zatvoriť okno |
| `Ctrl + Alt + Delete` | Zatvoriť všetky okná |
| `Super + F` | Celá obrazovka |
| `Super + Alt + F` | Plná šírka, so zachovaním hornej lišty |
| `Super + Ctrl + F` | Celá obrazovka v rámci okna (skvelé pre YouTube!) |

Ak podržíte `Super` a myšou kliknete na okno, budete môcť zmeniť usporiadanie jeho umiestnenia. Ak podržíte `Super` a použijete pravé tlačidlo myši, môžete voľne meniť veľkosť okna.

### Viac ako jeden monitor

Pri viac ako jednom monitore má každý monitor svoje vlastné pracovné priestory 1 až 10 a horná lišta každého monitora zobrazuje jeho vlastné pracovné priestory a ten, ktorý práve zobrazuje.

- `Super + 2` prejde na druhý pracovný priestor monitora, na ktorom ste.
- `Super + Tab` prechádza pracovnými priestormi na monitore, na ktorom ste.
- `Super + Shift + Ctrl + Arrows` presunie okno, na ktorom ste, na monitor v danom smere, na pracovný priestor, ktorý zobrazuje.
- `Super + Shift + Alt + Arrows` presunie pracovný priestor, na ktorom ste, na monitor v danom smere, kde prevezme rovnaké číslo, ak je voľné.

Monitor si zachová svoje pracovné priestory, keď ho odpojíte: pripoja sa k inej obrazovke, očíslované po tých, ktoré už má, a keď sa monitor vráti, vrátia sa pod svoje staré čísla.

### Rozloženie dwindle verzus posúvacie rozloženie

Predvolené rozloženie Omarchy sa volá dwindle. Všetky okná, ktoré otvoríte na jednom pracovnom priestore, udržiava neustále viditeľné, aj keď ich musí zmenšiť.

![Rozloženie dwindle s tromi oknami zdieľajúcimi jeden pracovný priestor](images/navigation-dwindle-layout.webp)

Môžete sa však tiež rozhodnúť zmeniť pracovný priestor na posúvacie rozloženie, kde sú okná zoradené vedľa seba až za viditeľný okraj displeja. Alebo z neho môžete urobiť plávajúci, kde sa okná voľne prekrývajú a umiestňujete ich sami.

![Posúvacie rozloženie s dvomi oknami v plnej výške a oznámením, že rozloženie pracovného priestoru je nastavené na posúvacie](images/navigation-scrolling-layout.webp)

Stlačením `Super + L` sa jeden pracovný priestor zmení na plávajúci, ďalším stlačením na posúvací a tretím stlačením sa vráti na dwindle. `Super + Alt + L` nimi prechádza opačným smerom.

Horná lišta označuje pracovný priestor, na ktorom ste, jeho rozložením: štvorec pre dwindle, trojuholník pre plávajúce a kruh pre posúvacie. Kliknutím na túto značku sa tiež prepína rozloženie a rovnako funguje aj kláves displeja na laptopoch, ktoré ho majú.

Výber platí pre každý pracovný priestor zvlášť a zostáva zachovaný. Môžete si tak nechať pracovný priestor 1 na dwindle na prehliadanie a pracovný priestor 2 na posúvacom rozložení na kód a po reštarte sa vrátia presne tak.

Okno, ktoré pláva tak či tak (také, ktoré ste vysunuli pomocou `Super + T`, alebo aplikácia, ktorá sa vždy otvára ako plávajúca), zostane plávať, aj keď sa pracovný priestor vráti k dlaždicovému usporiadaniu.

### Predvolené rozloženie

Nové pracovné priestory a všetky, ktorým ste nedali vlastné rozloženie pomocou `Super + L`, používajú predvolené rozloženie. Vyberiete ho v časti _Vzhľad > Rozloženie pracovného priestoru_: Dlaždicové, Plávajúce alebo Posúvacie. Z terminálu ho nastavíte príkazom `omarchy hyprland workspace layout default scrolling`.

Zmena predvoleného rozloženia obnoví naň každý pracovný priestor bez okien, zatiaľ čo pracovný priestor s oknami si zachová rozloženie, ktoré má. Okno minimalizované do doku sa stále počíta ako okno na pracovnom priestore, ktorý opustilo.

### Plávajúce pracovné priestory

Plávajúci pracovný priestor funguje ako tradičná pracovná plocha: okná sa prekrývajú a presúvate ich a meníte ich veľkosť sami. Každé okno dostane titulkový pruh vo farbách vašej témy s tlačidlami na minimalizáciu, maximalizáciu, vydláždenie a zatvorenie.

![Plávajúci pracovný priestor s prekrývajúcimi sa oknami, každé s titulkovým pruhom a tlačidlami na minimalizáciu, maximalizáciu, vydláždenie a zatvorenie](images/navigation-floating-workspace.webp)

- Kliknutím na okno ho prenesiete dopredu.
- Jeho veľkosť zmeníte z ktoréhokoľvek okraja alebo rohu.
- Dvojitým kliknutím na titulkový pruh okno maximalizujete, pričom horná lišta zostane viditeľná, a ďalším dvojitým kliknutím získate späť jeho starú veľkosť.
- `Super + M` tiež minimalizuje zamerané okno. Minimalizované okno čaká v doku; kliknutím na jeho aplikáciu ho prinesiete späť.

Chrome a ďalšie prehliadače založené na Chromium dostanú rovnaký titulkový pruh, pretože Omarchy ich nastavuje tak, aby používali systémový titulkový pruh. Prehliadač, ktorý ste prepli späť na jeho vlastný rám, titulkový pruh preskočí a namiesto toho použije vlastnú hlavičku; `Super + Alt + F` ho maximalizuje a `Super + M` ho minimalizuje.

### Dok

Každý pracovný priestor má dok s vašimi pripnutými aplikáciami, všetkým, čo práve beží, a tlačidlom aplikácií, ktoré otvára mriežku všetkých aplikácií. Túto mriežku otvára aj `Super + Alt + Space` a položka _Aplikácie_ v ponuke Omarchy. Dok zostáva vonku, kým je pracovný priestor prázdny, a keď už má pracovný priestor okno, skryje sa, kým ukazovateľ nedosiahne jeho okraj. Okno na celú obrazovku ho skryje úplne.

![Dok zobrazený cez dve vydláždené okná, správcu súborov a Neovim](images/navigation-dock-windows.webp)

![Mriežka aplikácií s vyhľadávacím poľom a ikonou pre každú nainštalovanú aplikáciu](images/navigation-apps-grid.webp)

| Urobte toto | Ak chcete |
| --- | --- |
| Kliknúť na aplikáciu | Otvoriť ju alebo preniesť jej okno dopredu. Ďalším kliknutím budete prechádzať jej oknami |
| Kliknúť stredným tlačidlom na aplikáciu | Otvoriť nové okno |
| Kliknúť pravým tlačidlom na aplikáciu | Nechať ju v doku, vybrať ju z neho alebo ju ukončiť |
| Potiahnuť ikonu pozdĺž doku | Presunúť ju. Potiahnutím bežiacej aplikácie medzi ostatné ju tam ponecháte |
| Potiahnuť tlačidlo aplikácií smerom k inému okraju obrazovky | Presunúť tam dok |
| Kliknúť pravým tlačidlom na tlačidlo aplikácií | Nastaviť _Polohu_, _Rozloženie_, _Viditeľnosť_ a _Pozadie_ |
| Kliknúť pravým tlačidlom na aplikáciu v mriežke alebo stlačiť `Delete` | Odinštalovať ju |

Niekoľko aplikácií reaguje na kliknutie inak. Files prinesie späť iba okno z pracovného priestoru, na ktorom ste, a inak otvorí nové. Terminal a Agent vždy spustia ďalšie okno, hoci minimalizované okno sa vráti ako prvé. Aplikácie, ktoré máte v doku, sú vyblednuté, kým nebežia.

Ponuka tlačidla aplikácií, časť _Vzhľad_ v ponuke Omarchy a príkazy v termináli menia všetky tie isté nastavenia:

| Nastavenie | Čo robí | V ponuke Omarchy | Z terminálu |
| --- | --- | --- | --- |
| _Poloha_ | Vyberie okraj obrazovky, na ktorom dok sedí | _Vzhľad > Dok > Poloha_ | `omarchy dock position left` |
| _Rozloženie_ | Nastaví [predvolené rozloženie](#the-default-layout) | _Vzhľad > Rozloženie pracovného priestoru_ | `omarchy hyprland workspace layout default scrolling` |
| _Viditeľnosť_ | Nechá dok vždy zapnutý, nechá ho skryť prvou aplikáciou alebo ho nechá vždy skrytý | _Vzhľad > Dok > Viditeľnosť_ | `omarchy dock visibility always` |
| _Pozadie_ | Nechá ikony vždy _Sklené_ alebo _Priehľadné_ | _Vzhľad > Dok > Pozadie_ | `omarchy dock background glassy` |

Ak nenastavíte pozadie, ikony stoja holé na prázdnom pracovnom priestore a na sklenenej poličke, ktorá rozmaže všetko za nimi, keď už má pracovný priestor okno.

Ak chcete dok vypnúť, použite _Vzhľad > Dok > Viditeľnosť > Vypnúť_ alebo `omarchy dock visibility off`. Potom sa ukáže len vtedy, keď je okno minimalizované, aby ste ho mohli dostať späť, ibaže má lišta [zoznam okien alebo panel ponúk](09-the-top-bar.md#a-taskbar-or-a-menu-bar).

### Ikony na pracovnej ploche

Pracovná plocha je tak, ako príde, holá. Časť _Vzhľad > Ikony na pracovnej ploche_ umiestni ikony na jej ľavú alebo pravú stranu pre váš počítač, domovský priečinok, dokumenty, disk, sieť, prehliadač, terminál, nastavenia a kôš. Dvojitým kliknutím na ikonu ju otvoríte.

Ak chcete mať len niektoré z nich, pomenujte tie, ktoré chcete, v poradí:

```bash
omarchy desktop icons left home documents trash
omarchy desktop icons off
```

### Zoskupovanie okien

Skupina je niekoľko okien, ktoré zdieľajú jednu dlaždicu, ako karty. Okná zoskupujete pomocou `Super + G`. Keď ste raz v skupine, každé okno, ktoré spustíte, kým je aktívna, bude patriť do skupiny. Medzi týmito zoskupenými oknami sa môžete presúvať pomocou `Super + Ctrl + Arrow Left/Right` alebo `Super + Alt + 1/2/3/4`, čím prejdete priamo na zoskupené okná v poradí.

Okno môžete zo zoskupenia presunúť von pomocou `Super + Alt + G` alebo celú skupinu rozobrať opätovným stlačením `Super + G`. Nakoniec môžete okná mimo skupiny presunúť do nej pomocou `Super + Alt + Arrows`.

### Vysúvanie okien

Okno môžete vysunúť z jeho pridelenia pracovného priestoru pomocou `Super + O`. Tým ho pripnete ako plávajúce okno, ktoré vás nasleduje na ktorýkoľvek pracovný priestor, na ktorý prejdete. Skvelé pre prehrávače videa a podobné veci.

![Monitor aktivity vysunutý a plávajúci nad dvomi vydláždenými oknami](images/navigation-popped-window.webp)

### Pracovný priestor scratchpad

Existuje špeciálny pracovný priestor scratchpad v plnej veľkosti, ktorý prekrýva ktorýkoľvek pracovný priestor, na ktorom práve ste. K tomu, čo je na ňom, sa dostanete pomocou `Super + S` a okná tam umiestňujete pomocou `Super + Alt + S`.

Dobre funguje pre ovládacie prvky alebo terminál, s ktorým chcete rýchlo pracovať bez toho, aby ste opustili aktuálny pracovný priestor.

### Konzola Quake

Nakoniec je tu konzola Quake s polovičnou výškou, ktorá sa spustí cez ktorýkoľvek pracovný priestor, na ktorom práve ste. Prepínate ju pomocou `Super + the key above Tab` (grave na rozloženiach US) a okno tam umiestnite pomocou `Super + Shift + the key above Tab`.

Pri prvom otvorení spustí terminál. Ak tam radšej chcete mať svojho predvoleného [agent](32-ai.md), vyberte ho v časti _Nastavenie > Klávesnica > Qconsole_. Počítače nainštalované predtým, ako toto nastavenie existovalo, zostanú pri agentovi, kým ho nezmeníte.

Kým konzola obsahuje jedno okno, spúšťa sa ako vycentrovaný panel, namiesto toho, aby sa rozprestierala cez obrazovku. Dajte na ňu druhú aplikáciu a vráti sa na plnú šírku, aby mali obe miesto sedieť vedľa seba.

Ak chcete okno presunúť preč zo scratchpadu alebo z konzoly, pošlite ho priamo na iný pracovný priestor niečím ako `Super + Shift + 1`.

### Chce to trochu zvyku!

Chvíľu trvá, kým si zvyknete pohybovať sa po pracovnej ploche takto, ale keď si zvyknete, bude ťažké vrátiť sa k tradičnému používaniu pracovnej plochy ovládanej myšou!
