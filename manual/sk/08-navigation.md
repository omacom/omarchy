# Okná a pracovné priestory

Omarchy je dlaždicová pracovná plocha: okná sa usporiadajú tak, aby vyplnili obrazovku, namiesto toho, aby sa prekrývali, a medzi nimi aj medzi pracovnými priestormi (virtuálnymi plochami) sa presúvate z klávesnice. Všetko v Omarchy sa deje cez klávesnicu. _VŠETKO!_

Pri prvom spustení systému dostanete prázdny pracovný priestor s hornou lištou a dokom a môžete kliknúť na aplikáciu v doku alebo na logo Omarchy v hornej lište. Rýchly spôsob je však stlačiť `Super + Space`, čím zobrazíte ponuku Omarchy, a odtiaľ môžete robiť takmer všetko.

![Prázdny pracovný priestor s hornou lištou hore a dokom pripnutých aplikácií dole](images/navigation-dock.webp)

Ponuka Omarchy však väčšinou ani nie je určená ako hlavný spôsob ovládania systému. Môžete to zvládnuť ešte rýchlejšie! Všetky najdôležitejšie aplikácie sú viazané priamo na jednotlivé klávesové skratky. Terminál spustíte pomocou `Super + Return` a prehliadač pomocou `Super + Shift + Return`. Skúste urobiť jedno po druhom a uvidíte kúzlo dlaždicového usporiadania Hyprland v akcii:

![Prehliadač a terminál usporiadané ako dlaždice vedľa seba](images/navigation-browser-terminal.webp)

Potom môžete stlačiť `Super + J` a naskladať ich na seba namiesto vedľa seba:

![Prehliadač naskladaný na termináli](images/navigation-stacked.webp)

Znova stlačte `Super + J`, čím ich vrátite do polohy vedľa seba. Potom v prehliadači skúste `Super + Shift + Arrow Right`, čím okná vymeníte.

Teraz skúste `Super + Shift + T` na spustenie Activity Monitor. Zobrazí sa ako plávajúce okno s titulkovým pruhom, za ktorý ho môžete ťahať, a s tlačidlami na minimalizáciu, maximalizáciu, dlaždicové usporiadanie a zatvorenie. Každé plávajúce okno ho dostane, nech je kdekoľvek. Môžete ho usporiadať ako dlaždicu pomocou jeho tlačidla na dlaždicové usporiadanie alebo pomocou `Super + T` (a opätovným stlačením ho znova urobíte plávajúcim, pretože dlaždicové okno nemá titulkový pruh). Teraz stlačte `Super + Shift + F` na otvorenie správcu súborov. Budete mať pekné usporiadanie so štyrmi oknami:

![Štyri dlaždicové okná: prehliadač, terminál, monitor aktivity a správca súborov](images/navigation-fourway-tiling.webp)

### Presúvanie sa

Toto sú klávesové skratky, ktoré budete používať celý deň. Úplný zoznam je v časti [klávesové skratky](10-hotkeys.md) a `Super + K` ho zobrazí na obrazovke.

| Klávesová skratka | Funkcia |
| --- | --- |
| `Super + Arrow` | Presunúť zameranie na okno v danom smere. Kurzor sa presunie do jeho stredu a na okraji obrazovky sa zameranie prenesie na monitor na tej strane |
| `Super + Shift + Arrow` | Vymeniť okno s oknom v danom smere |
| `Super + 2` | Prejsť na druhý pracovný priestor |
| `Super + Shift + 2` | Presunúť zamerané okno na druhý pracovný priestor (`Super + Shift + 1` ho presunie späť) |
| `Super + Shift + Alt + 2` | Presunúť zamerané okno na druhý pracovný priestor bez prepnutia naň |
| `Super + W` alebo `Super + Q` | Zatvoriť okno |
| `Ctrl + Alt + Delete` | Zatvoriť všetky okná |
| `Super + F` | Na celú obrazovku |
| `Super + Alt + F` | Na celú šírku, so zachovaním hornej lišty |
| `Super + Ctrl + F` | Na celú obrazovku v rámci okna (skvelé pre YouTube!) |

Ak podržíte `Super` a myšou kliknete na okno, budete môcť zmeniť jeho umiestnenie. Ak podržíte `Super` a použijete pravé tlačidlo myši, môžete voľne meniť veľkosť okna.

### Viac ako jeden monitor

Pri viac ako jednom monitore má každý monitor svoje vlastné pracovné priestory 1 až 10 a horná lišta každého monitora zobrazuje jeho vlastné pracovné priestory a ten, ktorý práve zobrazuje.

- `Super + 2` prejde na druhý pracovný priestor monitora, na ktorom sa nachádzate.
- `Super + Tab` cyklicky prechádza pracovnými priestormi na monitore, na ktorom sa nachádzate.
- `Super + Shift + Ctrl + Arrows` presunie okno, na ktorom sa nachádzate, na monitor v danom smere, na pracovný priestor, ktorý zobrazuje.
- `Super + Shift + Alt + Arrows` presunie pracovný priestor, na ktorom sa nachádzate, na monitor v danom smere, kde prevezme rovnaké číslo, ak je voľné.

Monitor si zachová svoje pracovné priestory, keď ho odpojíte: pripoja sa k inej obrazovke, očíslované za tými, ktoré už má, a keď sa monitor vráti, vrátia sa pod svoje staré čísla.

### Rozloženie dwindle verzus posúvacie rozloženie

Predvolené rozloženie Omarchy sa volá dwindle. Všetky okná, ktoré otvoríte na jednom pracovnom priestore, udržiava neustále viditeľné, aj keď ich musí zmenšiť.

![Rozloženie dwindle s tromi oknami zdieľajúcimi jeden pracovný priestor](images/navigation-dwindle-layout.webp)

Môžete sa však tiež rozhodnúť zmeniť pracovný priestor na posúvacie rozloženie, kde sú okná zoradené vedľa seba za viditeľným okrajom displeja. Alebo ho môžete urobiť plávajúcim, kde sa okná voľne prekrývajú a umiestňujete ich sami.

![Posúvacie rozloženie s dvomi oknami na celú výšku a upozornením, že rozloženie pracovného priestoru je nastavené na posúvacie](images/navigation-scrolling-layout.webp)

Stlačením `Super + L` sa jeden pracovný priestor stane plávajúcim, opätovným stlačením sa stane posúvacím a tretím stlačením sa vráti na dwindle. `Super + Alt + L` nimi prechádza opačným smerom.

Horná lišta označuje pracovný priestor, na ktorom sa nachádzate, jeho rozložením: štvorec pre dwindle, trojuholník pre plávajúce a kruh pre posúvacie. Kliknutím na túto značku sa tiež cyklicky mení rozloženie, rovnako ako klávesom displeja na notebookoch, ktoré ho majú.

Voľba je pre každý pracovný priestor zvlášť a zostáva zachovaná. Môžete si teda nechať pracovný priestor 1 na dwindle na prehliadanie a pracovný priestor 2 na posúvacom rozložení na kód a po reštarte sa vrátia presne tak.

Okno, ktoré je plávajúce tak či onak (také, ktoré ste vyskočili pomocou `Super + T`, alebo aplikácia, ktorá sa vždy otvára ako plávajúca), zostane plávajúce, keď sa pracovný priestor vráti na dlaždicové usporiadanie.

### Predvolené rozloženie

Nové pracovné priestory a všetky, ktorým ste pomocou `Super + L` nedali vlastné rozloženie, používajú predvolené rozloženie. Vyberiete ho v časti _Vzhľad > Rozloženie pracovného priestoru_: Dlaždicové, Plávajúce alebo Posúvacie. Príkaz `omarchy hyprland workspace layout default scrolling` ho nastaví z terminálu.

Zmena predvoleného rozloženia obnoví naň každý pracovný priestor bez okien, zatiaľ čo ten, na ktorom sú okná, si zachová rozloženie, ktoré má. Okno minimalizované do doku sa stále počíta ako okno na pracovnom priestore, ktorý opustilo.

### Plávajúce pracovné priestory

Plávajúci pracovný priestor funguje ako tradičná pracovná plocha: okná sa prekrývajú a sami ich presúvate a meníte ich veľkosť. Každé okno dostane titulkový pruh vo farbách vašej témy s tlačidlami na minimalizáciu, maximalizáciu, dlaždicové usporiadanie a zatvorenie.

![Plávajúci pracovný priestor s prekrývajúcimi sa oknami, každé s titulkovým pruhom a tlačidlami na minimalizáciu, maximalizáciu, dlaždicové usporiadanie a zatvorenie](images/navigation-floating-workspace.webp)

- Kliknutím na okno ho prenesiete dopredu.
- Jeho veľkosť zmeníte z ktoréhokoľvek okraja alebo rohu.
- Dvojitým kliknutím na titulkový pruh maximalizujete okno, pričom horná lišta zostane viditeľná, a opätovným dvojitým kliknutím získate späť jeho starú veľkosť.
- `Super + M` tiež minimalizuje zamerané okno. Minimalizované okno čaká v doku; kliknutím na jeho aplikáciu ho prinesiete späť.

Chrome a ďalšie prehliadače založené na Chromium dostanú rovnaký titulkový pruh, pretože Omarchy ich nastavuje na používanie systémového titulkového pruhu. Prehliadač, ktorý ste prepli späť na jeho vlastný rám, titulkový pruh preskočí a namiesto toho použije vlastné záhlavie; `Super + Alt + F` ho maximalizuje a `Super + M` ho minimalizuje.

### Dok

Každý pracovný priestor má dok s vašimi pripnutými aplikáciami, všetkým, čo beží, a tlačidlom aplikácií, ktoré otvára mriežku všetkých aplikácií. Túto mriežku otvára aj `Super + Alt + Space` a _Aplikácie_ v ponuke Omarchy. Dok zostáva vonku, kým je pracovný priestor prázdny, a keď už má pracovný priestor okno, skrýva sa, kým ukazovateľ nedosiahne jeho okraj. Okno na celú obrazovku ho skrýva úplne.

![Dok zobrazený nad dvomi dlaždicovými oknami, správcom súborov a Neovim](images/navigation-dock-windows.webp)

![Mriežka aplikácií s vyhľadávacím poľom a ikonou pre každú nainštalovanú aplikáciu](images/navigation-apps-grid.webp)

| Urobte toto | Aby ste |
| --- | --- |
| Kliknúť na aplikáciu | Ju otvorili alebo preniesli jej okno dopredu. Opätovným kliknutím cyklicky prechádzate jej oknami |
| Kliknúť stredným tlačidlom na aplikáciu | Otvorili nové okno |
| Kliknúť pravým tlačidlom na aplikáciu | Ju ponechali v doku, vybrali ju z neho alebo ju ukončili |
| Potiahnuť ikonu pozdĺž doku | Ju presunuli. Potiahnutím bežiacej aplikácie medzi ostatné ju tam ponecháte |
| Potiahnuť tlačidlo aplikácií k inému okraju obrazovky | Tam presunuli dok |
| Kliknúť pravým tlačidlom na tlačidlo aplikácií | Nastavili _Poloha_, _Rozloženie_, _Viditeľnosť_ a _Pozadie_ |
| Kliknúť pravým tlačidlom na aplikáciu v mriežke alebo stlačiť `Delete` | Ju odinštalovali |

Niekoľko aplikácií na kliknutie reaguje inak. Files prinesie späť iba okno z pracovného priestoru, na ktorom sa nachádzate, a inak otvorí nové. Terminal a Agent vždy spustia ďalšie okno, hoci minimalizované okno sa vráti ako prvé. Aplikácie, ktoré si ponecháte v doku, sú vyblednuté, kým nebežia.

Ponuka tlačidla aplikácií, _Vzhľad_ v ponuke Omarchy a príkazy v termináli menia tie isté nastavenia:

| Nastavenie | Čo robí | V ponuke Omarchy | Z terminálu |
| --- | --- | --- | --- |
| _Poloha_ | Vyberie okraj obrazovky, na ktorom dok sedí | _Vzhľad > Dok > Poloha_ | `omarchy dock position left` |
| _Rozloženie_ | Nastaví [predvolené rozloženie](#the-default-layout) | _Vzhľad > Rozloženie pracovného priestoru_ | `omarchy hyprland workspace layout default scrolling` |
| _Viditeľnosť_ | Ponechá dok vždy zapnutý, nechá ho skryť prvou aplikáciou alebo ho ponechá vždy skrytý | _Vzhľad > Dok > Viditeľnosť_ | `omarchy dock visibility always` |
| _Pozadie_ | Ponechá ikony vždy _Glassy_ alebo _Clear_ | _Vzhľad > Dok > Pozadie_ | `omarchy dock background glassy` |

Pokiaľ nenastavíte pozadie, ikony stoja holé na prázdnom pracovnom priestore a na sklenenej poličke, ktorá rozmaže čokoľvek za nimi, keď už má pracovný priestor okno.

Ak chcete dok vypnúť, použite _Vzhľad > Dok > Viditeľnosť > Vypnúť_ alebo `omarchy dock visibility off`.

### Ikony na pracovnej ploche

Pracovná plocha je tak, ako príde, holá. _Vzhľad > Ikony na pracovnej ploche_ umiestni ikony po jej ľavej alebo pravej strane, pre váš počítač, domovský priečinok, dokumenty, disk, sieť, prehliadač, terminál, nastavenia a kôš. Dvojitým kliknutím na jednu ju otvoríte.

Ak chcete mať iba niektoré z nich, pomenujte tie, ktoré chcete, v poradí:

```bash
omarchy desktop icons left home documents trash
omarchy desktop icons off
```

### Zoskupovanie okien

Skupina je niekoľko okien zdieľajúcich jednu dlaždicu, ako karty. Okná zoskupujete pomocou `Super + G`. Keď ste už v skupine, každé okno, ktoré spustíte, kým je aktívna, bude patriť do skupiny. Medzi týmito zoskupenými oknami sa môžete presúvať pomocou `Super + Ctrl + Arrow Left/Right` alebo `Super + Alt + 1/2/3/4`, čím prejdete priamo na zoskupené okná v poradí.

Okno môžete zo zoskupenia presunúť von pomocou `Super + Alt + G` alebo rozobrať celú skupinu opätovným stlačením `Super + G`. Nakoniec môžete okná mimo skupiny presunúť do nej pomocou `Super + Alt + Arrows`.

### Vyskakovanie okien

Okno môžete vyskočiť z jeho priradenia k pracovnému priestoru pomocou `Super + O`. Tým ho pripnete ako plávajúce okno, ktoré vás nasleduje na ktorýkoľvek pracovný priestor, na ktorý prejdete. Skvelé pre prehrávače videa a podobne.

![Monitor aktivity vyskočený a plávajúci nad dvomi dlaždicovými oknami](images/navigation-popped-window.webp)

### Pracovný priestor scratchpad

Existuje špeciálny pracovný priestor scratchpad v plnej veľkosti, ktorý prekrýva ktorýkoľvek pracovný priestor, na ktorom sa práve nachádzate. K tomu, čo je na ňom, sa dostanete pomocou `Super + S` a okná tam umiestňujete pomocou `Super + Alt + S`.

Dobre funguje pre ovládacie prvky alebo terminál, s ktorým chcete rýchlo pracovať bez opustenia aktuálneho pracovného priestoru.

### Konzola Quake

Nakoniec existuje konzola Quake s polovičnou výškou, ktorá sa vysunie nad ktorýkoľvek pracovný priestor, na ktorom sa práve nachádzate. Prepínate ju pomocou `Super + the key above Tab` (grave na rozloženiach US) a okno tam umiestnite pomocou `Super + Shift + the key above Tab`.

Pri prvom otvorení spustí terminál. Ak by ste tam radšej mali svojho predvoleného [agenta](32-ai.md), vyberte ho v časti _Nastavenie > Klávesnica > Qconsole_. Stroje nainštalované predtým, ako toto nastavenie existovalo, zostanú na agentovi, kým ho nezmeníte.

Kým konzola drží jedno okno, vysúva sa ako vycentrovaný panel, namiesto toho, aby zaberala celú obrazovku. Umiestnite na ňu druhú aplikáciu a vráti sa na plnú šírku, aby tie dve mali miesto sedieť vedľa seba.

Ak chcete okno presunúť preč zo scratchpadu alebo z konzoly, pošlite ho priamo na iný pracovný priestor pomocou niečoho ako `Super + Shift + 1`.

### Chce to trochu zvyku!

Chvíľu trvá, kým si zvyknete na takúto navigáciu po pracovnej ploche, ale keď si zvyknete, bude ťažké vrátiť sa k tradičnému zážitku z pracovnej plochy ovládanej myšou!
