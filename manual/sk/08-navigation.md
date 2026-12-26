# Okná a pracovné priestory

Omarchy je dlaždicový desktop: okná sa samy usporiadajú tak, aby vyplnili obrazovku, namiesto toho, aby sa prekrývali, a medzi nimi, aj medzi pracovnými priestormi (virtuálnymi plochami), sa pohybujete z klávesnice. Všetko v Omarchy sa deje cez klávesnicu. _VŠETKO!_

Keď sa systém prvýkrát spustí, dostanete prázdny pracovný priestor s horným panelom a dokom a môžete kliknúť na aplikáciu v doku alebo na logo Omarchy v hornom paneli. Rýchly spôsob je však stlačiť `Super + Space`, čím zobrazíte ponuku Omarchy, a odtiaľ môžete robiť takmer všetko.

![Prázdny pracovný priestor s horným panelom hore a dokom pripnutých aplikácií dole](images/navigation-dock.webp)

Ponuka Omarchy však väčšinou ani nie je určená ako hlavný spôsob ovládania systému. Môžete to robiť ešte rýchlejšie! Všetky najdôležitejšie aplikácie sú naviazané priamo na jednotlivé klávesové skratky. Terminál spustíte pomocou `Super + Return` a prehliadač pomocou `Super + Shift + Return`. Skúste urobiť jedno po druhom a uvidíte kúzlo dlaždicového usporiadania v Hyprland v akcii:

![Prehliadač a terminál usporiadané dlaždicovo vedľa seba](images/navigation-browser-terminal.webp)

Potom môžete stlačiť `Super + J` a usporiadať ich na seba namiesto vedľa seba:

![Prehliadač usporiadaný na termináli](images/navigation-stacked.webp)

Opätovným stlačením `Super + J` ich vrátite do pozícií vedľa seba. Potom skúste v prehliadači stlačiť `Super + Shift + Arrow Right` a vymeniť okná.

Teraz skúste pomocou `Super + Shift + T` spustiť Activity Monitor. Zobrazí sa ako plávajúce okno s titulkovým pruhom, za ktorý ho môžete ťahať, a tlačidlami na minimalizáciu, maximalizáciu, dlaždicové usporiadanie a zatvorenie. Každé plávajúce okno ho dostane, nech je kdekoľvek. Môžete ho usporiadať dlaždicovo pomocou jeho tlačidla na dlaždicové usporiadanie alebo pomocou `Super + T` (a opätovným stlačením ho znova urobíte plávajúcim, pretože dlaždicovo usporiadané okno nemá titulkový pruh). Teraz stlačte `Super + Shift + F` a otvorte správcu súborov. Budete mať pekné štvorcestné usporiadanie:

![Štyri dlaždicovo usporiadané okná: prehliadač, terminál, monitor aktivity a správca súborov](images/navigation-fourway-tiling.webp)

### Pohyb po systéme

Toto sú klávesové skratky, ktoré budete používať celý deň. Úplný zoznam je v časti [klávesové skratky](10-hotkeys.md) a `Super + K` ho zobrazí na obrazovke.

| Klávesová skratka | Funkcia |
| --- | --- |
| `Super + Arrow` | Presunie zameranie na okno v danom smere. Kurzor sa presunie do jeho stredu a na okraji obrazovky zameranie pokračuje na monitor na danej strane |
| `Super + Shift + Arrow` | Vymení okno s oknom v danom smere |
| `Super + 2` | Prejde na druhý pracovný priestor |
| `Super + Shift + 2` | Presunie zamerané okno na druhý pracovný priestor (`Super + Shift + 1` ho presunie späť) |
| `Super + Shift + Alt + 2` | Presunie zamerané okno na druhý pracovný priestor bez prepnutia naň |
| `Super + W` or `Super + Q` | Zatvorí okno |
| `Ctrl + Alt + Delete` | Zatvorí všetky okná |
| `Super + F` | Celá obrazovka |
| `Super + Alt + F` | Celá šírka, s ponechaním horného panela |
| `Super + Ctrl + F` | Celá obrazovka vnútri okna (vhodné pre YouTube!) |

Ak podržíte `Super` a myšou kliknete na okno, budete môcť preskupovať, kde sedí. Ak podržíte `Super` a použijete pravé tlačidlo myši, môžete okno voľne meniť jeho veľkosť.

### Viac než jeden monitor

Pri viac než jednom monitore má každý monitor svoje vlastné pracovné priestory 1 až 10 a horný panel každého monitora zobrazuje jeho vlastné pracovné priestory a ten, ktorý práve zobrazuje.

- `Super + 2` prejde na druhý pracovný priestor monitora, na ktorom ste.
- `Super + Tab` prechádza pracovnými priestormi na monitore, na ktorom ste.
- `Super + Shift + Ctrl + Arrows` presunie okno, na ktorom ste, na monitor v danom smere, na pracovný priestor, ktorý zobrazuje.
- `Super + Shift + Alt + Arrows` presunie pracovný priestor, na ktorom ste, na monitor v danom smere, kde prevezme rovnaké číslo, ak je voľné.

Monitor si svoje pracovné priestory zachová, keď ho odpojíte: pripoja sa k inej obrazovke, očíslované za tými, ktoré už má, a keď sa monitor vráti, vrátia sa pod svoje staré čísla.

### Rozloženie dwindle verzus posúvacie rozloženie

Predvolené rozloženie Omarchy sa volá dwindle. Všetky okná, ktoré otvoríte na jednom pracovnom priestore, udržiava po celý čas viditeľné, aj keď ich musí zmenšiť.

![Rozloženie dwindle s tromi oknami zdieľajúcimi jeden pracovný priestor](images/navigation-dwindle-layout.webp)

Môžete sa však tiež rozhodnúť zmeniť pracovný priestor na posúvacie rozloženie, kde sú okná zoradené vedľa seba, za viditeľným okrajom displeja. Alebo z neho môžete urobiť plávajúci, kde sa okná voľne prekrývajú a umiestňujete si ich sami.

![Posúvacie rozloženie s dvomi oknami v plnej výške a oznámením, že rozloženie pracovného priestoru je nastavené na posúvacie](images/navigation-scrolling-layout.webp)

Stlačením `Super + L` sa jeden pracovný priestor stane plávajúcim, opätovným stlačením sa stane posúvacím a tretím stlačením sa vráti na dwindle. `Super + Alt + L` nimi prechádza opačným smerom.

Horný panel označuje pracovný priestor, na ktorom ste, jeho rozložením: štvorec pre dwindle, trojuholník pre plávajúce a kruh pre posúvacie. Kliknutie na túto značku tiež prepína rozloženie a robí to aj kláves displeja na laptopoch, ktoré ho majú.

Výber je pre každý pracovný priestor a zostáva zachovaný. Takže pracovný priestor 1 môžete nechať na dwindle na prehliadanie a pracovný priestor 2 na posúvacom na kód a po reštarte sa vrátia takto.

Okno, ktoré aj tak pláva (to, ktoré ste vysunuli pomocou `Super + T`, alebo aplikácia, ktorá sa vždy otvára ako plávajúca), zostane plávať, keď sa pracovný priestor vráti na dlaždicové usporiadanie.

### Predvolené rozloženie

Nové pracovné priestory a všetky, ktorým ste nedali vlastné rozloženie pomocou `Super + L`, používajú predvolené rozloženie. Vyberiete ho v časti _Vzhľad > Rozloženie pracovného priestoru_: Dlaždicové, Plávajúce alebo Posúvacie. `omarchy hyprland workspace layout default scrolling` ho nastaví z terminálu.

Zmena predvoleného rozloženia obnoví naň každý pracovný priestor bez okien, zatiaľ čo ten, ktorý na sebe má okná, si zachová rozloženie, ktoré má. Okno minimalizované do doku sa stále počíta ako okno na pracovnom priestore, ktorý opustilo.

### Plávajúce pracovné priestory

Plávajúci pracovný priestor funguje ako tradičný desktop: okná sa prekrývajú a sami ich presúvate a meníte ich veľkosť. Každé okno dostane titulkový pruh vo farbách vašej témy s tlačidlami na minimalizáciu, maximalizáciu, dlaždicové usporiadanie a zatvorenie.

![Plávajúci pracovný priestor s prekrývajúcimi sa oknami, každé s titulkovým pruhom a tlačidlami na minimalizáciu, maximalizáciu, dlaždicové usporiadanie a zatvorenie](images/navigation-floating-workspace.webp)

- Kliknutím na okno ho prenesiete dopredu.
- Zmeňte jeho veľkosť z ľubovoľného okraja alebo rohu.
- Dvojitým kliknutím na titulkový pruh maximalizujete okno, pričom horný panel zostane viditeľný, a opätovným dvojitým kliknutím získate späť jeho starú veľkosť.
- `Super + M` tiež minimalizuje zamerané okno. Minimalizované okno čaká v doku; kliknutím na jeho aplikáciu ho prinesiete späť.

Chrome a iné prehliadače založené na Chromium dostanú rovnaký titulkový pruh, pretože Omarchy ich nastavuje na používanie systémového titulkového pruhu. Prehliadač, ktorý ste prepli späť na jeho vlastný rám, titulkový pruh vynechá a namiesto toho použije vlastné záhlavie; `Super + Alt + F` ho maximalizuje a `Super + M` ho minimalizuje.

### Dok

Každý pracovný priestor má dok s vašimi pripnutými aplikáciami, všetkým, čo beží, a tlačidlom aplikácií, ktoré otvára mriežku každej aplikácie. Túto mriežku otvára aj `Super + Alt + Space` a _Apps_ v ponuke Omarchy. Dok zostáva vonku, pokiaľ je pracovný priestor prázdny, a keď už pracovný priestor má okno, skryje sa, kým ukazovateľ nedosiahne jeho okraj. Okno na celú obrazovku ho skryje úplne.

![Dok zobrazený nad dvomi dlaždicovo usporiadanými oknami, správcom súborov a Neovim](images/navigation-dock-windows.webp)

![Mriežka aplikácií s vyhľadávacím poľom a ikonou pre každú nainštalovanú aplikáciu](images/navigation-apps-grid.webp)

| Urobte toto | Na toto |
| --- | --- |
| Kliknite na aplikáciu | Otvoríte ju alebo prenesiete jej okno dopredu. Opätovným kliknutím prechádzate jej oknami |
| Kliknite stredným tlačidlom na aplikáciu | Otvoríte nové okno |
| Kliknite pravým tlačidlom na aplikáciu | Ponecháte ju v doku, vyberiete ju z neho alebo ju ukončíte |
| Potiahnite ikonu pozdĺž doku | Presuniete ju. Potiahnutie bežiacej aplikácie medzi ostatné ju tam ponechá |
| Potiahnite tlačidlo aplikácií smerom k inému okraju obrazovky | Presuniete tam dok |
| Kliknite pravým tlačidlom na tlačidlo aplikácií | Nastavíte _Poloha_, _Rozloženie_, _Viditeľnosť_ a _Pozadie_ |
| Kliknite pravým tlačidlom na aplikáciu v mriežke alebo stlačte `Delete` | Odinštalujete ju |

Niekoľko aplikácií na kliknutie reaguje inak. Files prinesie späť iba okno z pracovného priestoru, na ktorom ste, a inak otvorí nové. Terminal a Agent vždy spustia ďalšie okno, hoci minimalizované okno sa vráti ako prvé. Aplikácie, ktoré si necháte v doku, sú vyblednuté, pokiaľ nebežia.

Ponuka tlačidla aplikácií, _Vzhľad_ v ponuke Omarchy a príkazy v termináli menia všetky rovnaké nastavenia:

| Nastavenie | Čo robí | V ponuke Omarchy | Z terminálu |
| --- | --- | --- | --- |
| _Poloha_ | Vyberie okraj obrazovky, pri ktorom dok sedí | _Vzhľad > Dok > Poloha_ | `omarchy dock position left` |
| _Rozloženie_ | Nastaví [predvolené rozloženie](#the-default-layout) | _Vzhľad > Rozloženie pracovného priestoru_ | `omarchy hyprland workspace layout default scrolling` |
| _Viditeľnosť_ | Nechá dok stále zapnutý, nechá ho skryť prvou aplikáciou alebo ho nechá stále skrytý | _Vzhľad > Dok > Viditeľnosť_ | `omarchy dock visibility always` |
| _Pozadie_ | Nechá ikony stále _Sklené_ alebo _Priehľadné_ | _Vzhľad > Dok > Pozadie_ | `omarchy dock background glassy` |

Ak nenastavíte pozadie, ikony stoja holé na prázdnom pracovnom priestore a na sklenenej poličke, ktorá rozmaže čokoľvek za nimi, keď už pracovný priestor má okno.

Ak chcete dok vypnúť, použite _Vzhľad > Dok > Viditeľnosť > Vypnúť_ alebo `omarchy dock visibility off`.

### Ikony na ploche

Plocha je tak, ako príde, holá. _Vzhľad > Ikony na ploche_ umiestni ikony po ľavej alebo pravej strane plochy pre váš počítač, domovský priečinok, dokumenty, disk, sieť, prehliadač, terminál, nastavenia a kôš. Dvojitým kliknutím na jednu ju otvoríte.

Ak chcete mať iba niektoré z nich, pomenujte tie, ktoré chcete, v poradí:

```bash
omarchy desktop icons left home documents trash
omarchy desktop icons off
```

### Zoskupovanie okien

Skupina je niekoľko okien zdieľajúcich jednu dlaždicu, ako karty. Okná zoskupujete pomocou `Super + G`. Keď ste už v skupine, každé okno, ktoré spustíte, pokiaľ je táto aktívna, bude patriť do skupiny. Medzi týmito zoskupenými oknami sa môžete pohybovať pomocou `Super + Ctrl + Arrow Left/Right` alebo `Super + Alt + 1/2/3/4`, čím prejdete priamo na zoskupené okná v poradí.

Okno môžete zo zoskupenia presunúť von pomocou `Super + Alt + G` alebo celú skupinu rozobrať opätovným stlačením `Super + G`. Nakoniec môžete okná mimo skupiny presunúť do nej pomocou `Super + Alt + Arrows`.

### Vysúvanie okien

Okno môžete pomocou `Super + O` vysunúť z jeho pridelenia pracovnému priestoru. Tým ho pripnete ako plávajúce okno, ktoré vás nasleduje na každý pracovný priestor, na ktorý prejdete. Skvelé pre videoprehrávače a podobne.

![Monitor aktivity vysunutý a plávajúci nad dvomi dlaždicovo usporiadanými oknami](images/navigation-popped-window.webp)

### Pracovný priestor scratchpad

Existuje špeciálny pracovný priestor scratchpad v plnej veľkosti, ktorý prekrýva každý pracovný priestor, na ktorom práve ste. K tomu, čo je na ňom, sa dostanete pomocou `Super + S` a okná tam umiestňujete pomocou `Super + Alt + S`.

Dobre funguje pre ovládacie prvky alebo terminál, s ktorým chcete rýchlo interagovať bez opustenia aktuálneho pracovného priestoru.

### Konzola Quake

Nakoniec existuje konzola Quake v polovičnej výške, ktorá sa vysunie nad každý pracovný priestor, na ktorom práve ste. Prepínate ju pomocou `Super + the key above Tab` (na rozloženiach US kláves grave) a okno tam umiestnite pomocou `Super + Shift + the key above Tab`.

Pri prvom otvorení spustí vášho predvoleného [agenta](32-ai.md) alebo vás požiada, aby ste si jedného vybrali, ak ste si ešte žiadneho nevybrali. Pokiaľ konzola drží jedno okno, vysunie sa ako centrovaný panel, namiesto toho, aby sa rozprestierala cez obrazovku. Vložte na ňu druhú aplikáciu a vráti sa do plnej šírky, aby mali obe priestor sedieť vedľa seba.

Ak chcete okno presunúť buď zo scratchpad, alebo z konzoly, pošlite ho priamo na iný pracovný priestor niečím ako `Super + Shift + 1`.

### Chce to trochu zvyku!

Chce to chvíľu, kým si zvyknete pohybovať sa po svojom desktope takto, ale keď si zvyknete, bude ťažké vrátiť sa k tradičnému zážitku z desktopu ovládaného myšou!
