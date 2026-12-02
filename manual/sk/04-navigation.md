# Navigácia

Všetko v Omarchy sa deje cez klávesnicu — _VŠETKO!_ Keď sa systém prvýkrát spustí, doslova nemôžete urobiť nič len myšou. Ale môžete stlačiť `Super + Space` a zobraziť Omarchy Menu a odtiaľ môžete urobiť takmer všetko.

Ale Omarchy menu ani nie je určené na to, aby bolo hlavným spôsobom ovládania systému väčšinu času. Môžeme byť rýchlejší než to! Všetky najdôležitejšie aplikácie sú priamo naviazané na jednotlivé klávesové skratky. Terminál spustíte pomocou `Super + Return` a prehliadač pomocou `Super + Shift + Return`. Skúste urobiť jedno po druhom a uvidíte kúzlo dlaždicového usporiadania Hyprlandu v akcii:

 ![navigation-browser-terminal](images/navigation-browser-terminal.webp)

Potom môžete stlačiť `Super + J` a naskladať ich na seba namiesto vedľa seba:

 ![navigation-stacked](images/navigation-stacked.webp)

Opätovným stlačením `Super + J` ich vrátite do pozícií vedľa seba. Potom skúste v prehliadači stlačiť `Super + Shift + Arrow Right` a vymeniť okná.

Teraz skúste `Super + Shift + T` a spustite Activity monitor. Ten sa zobrazí ako plávajúce okno s titulným pruhom, za ktorý ho môžete ťahať, a s tlačidlami na minimalizáciu, maximalizáciu, dlaždicové usporiadanie a zatvorenie. Každé plávajúce okno ho dostane, nech je kdekoľvek. Môžete ho usporiadať ako dlaždicu pomocou jeho tlačidla na dlaždicové usporiadanie alebo pomocou `Super + T` (a opätovným stlačením ho znova urobíte plávajúcim, keďže dlaždicovo usporiadané okno nemá titulný pruh). Teraz stlačte `Super + Shift + F` a otvorte správcu súborov. Budete mať pekné štvorité usporiadanie:

 ![navigation-fourway-tiling](images/navigation-fourway-tiling.webp)

Medzi oknami, ktoré chcete mať aktívne, sa pohybujete pomocou `Super + Arrow`. Tým sa prepne zameranie a kurzor sa presunie do stredu novej aplikácie. Na okraji obrazovky pokračuje na monitor na tej strane.

Ak stlačíte `Super + Shift + 2`, presuniete aktuálne zameranú aplikáciu na druhý pracovný priestor. `Super + Shift + 1` ju presunie späť. (A `Super + Shift + Alt + 2` presunie aktuálne zameranú aplikáciu na druhý pracovný priestor bez prepnutia naň).

Pri viac ako jednom monitore má každý monitor svoje vlastné pracovné priestory 1 až 10. `Super + 2` prejde na druhý pracovný priestor monitora, na ktorom sa nachádzate, a horný panel každého monitora zobrazuje jeho vlastné pracovné priestory a ten, ktorý práve zobrazuje. `Super + Tab` cykluje cez pracovné priestory na monitore, na ktorom sa nachádzate. `Super + Shift + Ctrl + Arrows` presunie okno, na ktorom sa nachádzate, na monitor v danom smere, na pracovný priestor, ktorý zobrazuje, a `Super + Shift + Alt + Arrows` presunie pracovný priestor, na ktorom sa nachádzate, na monitor v danom smere, kde prevezme rovnaké číslo, ak je voľné. Monitor si svoje pracovné priestory zachová, keď ho odpojíte: pripoja sa k inej obrazovke, očíslované za tými, ktoré už má, a keď sa monitor vráti, vrátia sa pod svoje staré čísla.

Ak podržíte `Super` a myšou kliknete na okno, budete môcť zmeniť jeho umiestnenie. Ak podržíte `Super` a použijete pravé tlačidlo myši, môžete voľne meniť veľkosť okna.

Okno zatvoríte pomocou `Super + W` alebo `Super + Q` (a všetky okná zatvoríte pomocou `Ctrl + Alt + Delete`).

Môžete tiež prejsť na celú obrazovku pomocou `Super + F` alebo dokonca len na celú šírku (pri zachovaní horného panela) pomocou `Super + Alt + F` alebo na celú obrazovku v rámci okna pomocou `Super + Ctrl + F` (dobré pre YouTube!).

### Rozloženie dwindle vs. rolujúce rozloženie

Predvolené rozloženie v Omarchy sa nazýva dwindle. Všetky okná, ktoré otvoríte na jednom pracovnom priestore, udržiava stále viditeľné, aj keď ich na to musí zmenšiť.

 ![navigation-dwindle-layout](images/navigation-dwindle-layout.webp)

Ale môžete si tiež zvoliť, že pracovný priestor zmeníte na rolujúce rozloženie, kde sú okná zoradené vedľa seba za viditeľným okrajom displeja. Alebo ho môžete urobiť plávajúcim, kde sa okná voľne prekrývajú a umiestňujete ich sami.

Stlačením `Super + L` sa jeden pracovný priestor stane plávajúcim, opätovným stlačením sa stane rolujúcim a tretím stlačením sa vráti na dwindle. `Super + Alt + L` nimi prechádza opačným smerom. Okno, ktoré aj tak pláva — také, ktoré ste vytiahli pomocou `Super + T`, alebo aplikácia, ktorá sa vždy otvára ako plávajúca — zostane plávajúce, keď sa pracovný priestor vráti na dlaždicové usporiadanie. Horný panel označuje pracovný priestor, na ktorom sa nachádzate, jeho rozložením: štvorec pre dwindle, trojuholník pre plávajúce a kruh pre rolujúce. Kliknutím na túto značku sa rozloženie tiež cykluje a rovnako to robí aj kláves displeja na laptopoch, ktoré ho majú.

 ![navigation-scrolling-layout](images/navigation-scrolling-layout.webp)

Voľba je pre každý pracovný priestor osobitne a zachováva sa. Takže pracovný priestor 1 môžete mať na dwindle na prehliadanie a pracovný priestor 2 na rolujúcom rozložení na kód a po reštarte sa vrátia takto.

Ak chcete rolujúce rozloženie používať ako predvolené, môžete to nastaviť v `~/.config/hypr/looknfeel.lua`:

```lua
hl.config({
  general = {
    layout = "scrolling",
  },
})
```

### Plávajúce pracovné priestory

Plávajúci pracovný priestor funguje ako tradičná pracovná plocha: okná sa prekrývajú a sami ich presúvate a meníte ich veľkosť. Každé okno dostane titulný pruh vo farbách vašej témy s tlačidlami na minimalizáciu, maximalizáciu, dlaždicové usporiadanie a zatvorenie. `Super + M` minimalizuje aj zamerané okno. Minimalizované okno čaká v docku; kliknutím na jeho aplikáciu ho vrátite späť. Kliknutím na okno ho prenesiete dopredu. Jeho veľkosť môžete zmeniť z ktoréhokoľvek okraja alebo rohu. Dvojitým kliknutím na titulný pruh okno maximalizujete pri zachovaní horného panela v dohľade a opätovným dvojitým kliknutím mu vrátite starú veľkosť. Chrome a iné prehliadače založené na Chromium, Disks a Document Viewer titulný pruh vynechávajú a namiesto neho používajú vlastnú hlavičku; `Super + Alt + F` ich maximalizuje a `Super + M` ich minimalizuje.

Každý pracovný priestor má dock s vašimi pripnutými aplikáciami, všetkým, čo beží, a mriežkou všetkých aplikácií za tlačidlom aplikácií, ktoré otvárajú aj `Super + Alt + Space` a _Apps_ v Omarchy menu. Kliknutím pravým tlačidlom na aplikáciu v mriežke alebo stlačením `Delete` ju odinštalujete. Kliknutím na aplikáciu ju otvoríte alebo prenesiete jej okno dopredu; opätovným kliknutím cyklite cez jej okná. Files vráti späť len okno z pracovného priestoru, na ktorom sa nachádzate, a inak otvorí nové a Terminal a Agent vždy spustia ďalšie, hoci minimalizované okno sa vráti ako prvé. Kliknutím stredným tlačidlom otvoríte nové okno. Potiahnutím ikony pozdĺž docku ju presuniete; vtiahnutím bežiacej aplikácie medzi ostatné ju tam zachováte. Kliknutím pravým tlačidlom aplikáciu v docku zachováte, vyberiete ju z neho alebo ju ukončíte. Dock zostáva vonku, keď je pracovný priestor prázdny, a keď už pracovný priestor má okno, skryje sa, kým ukazovateľ nedosiahne jeho okraj. Okno na celú obrazovku ho skryje úplne. Potiahnutím tlačidla aplikácií smerom k inému okraju obrazovky tam dock presuniete. Kliknite naň pravým tlačidlom pre _Position_, kde vyberiete okraj, _Layout_, kde nastavíte predvolené rozloženie tak, ako to robí _Appearance > Workspace Layout_, a _Visibility_, kde dock necháte vždy zapnutý, necháte ho skryť prvou aplikáciou alebo ho necháte vždy skrytý. `omarchy dock visibility always` to nastaví z terminálu. Ikony stoja na sklenenej poličke, ktorá rozmazáva všetko za nimi; _Background > Clear_ v tom istom menu ich namiesto toho nechá holé, ako to robia _Appearance > Dock > Dock Background > Clear Dock_ a `omarchy dock background none`. Pozícia je aj pod _Appearance > Dock > Dock Position_ a `omarchy dock position left` ju nastaví z terminálu. Aplikácie, ktoré máte v docku, sú vyblednuté, keď nebežia. Ak chcete dock vypnúť, použite _Appearance > Dock > Dock Visibility > Disable Dock_ alebo `omarchy dock visibility off`.

Nové pracovné priestory a všetky, ktorým ste nedali vlastné rozloženie pomocou `Super + L`, používajú predvolené rozloženie. Zmena predvoleného rozloženia obnoví naň každý pracovný priestor bez okien, zatiaľ čo ten, ktorý na sebe okná má, si zachová rozloženie, ktoré má. Okno minimalizované do docku sa stále počíta ako okno na pracovnom priestore, ktorý opustilo. Vyberte ho pod _Appearance > Workspace Layout_: Tiling, Floating alebo Scrolling. `omarchy hyprland workspace layout default scrolling` ho nastaví z terminálu.

### Zoskupovanie okien

Okná je možné zoskupiť pomocou `Super + G`. Keď ste už v skupine, každé okno, ktoré spustíte, kým je aktívna, bude patriť do skupiny. Medzi týmito zoskupenými oknami sa môžete pohybovať pomocou `Super + Ctrl + Arrow Left/Right` alebo `Super + Alt + 1/2/3/4` a prejsť priamo na zoskupené okná v poradí.

Okno môžete zo zoskupenia presunúť von pomocou `Super + Alt + G` alebo celú skupinu rozobrať opätovným stlačením `Super + G`. Napokon môžete okná mimo skupiny presunúť do nej pomocou `Super + Alt + Arrows`.

### Vysúvanie okien

Okno môžete vysunúť z jeho priradenia k pracovnému priestoru pomocou `Super + O`. Tým ho pripnete ako plávajúce okno, ktoré vás nasleduje na každý pracovný priestor, na ktorý prejdete. Skvelé pre prehrávače videa a podobne.

 ![navigation-popped-window](images/navigation-popped-window.webp)

### Pracovný priestor scratchpad

Existuje špeciálny pracovný priestor scratchpad v plnej veľkosti, ktorý prekrýva pracovný priestor, na ktorom sa práve nachádzate. K tomu, čo je na ňom, sa dostanete pomocou `Super + S` a okná tam umiestnite pomocou `Super + Alt + S`.

Dobre funguje pre ovládacie prvky alebo terminál, s ktorým chcete rýchlo interagovať bez opustenia aktuálneho pracovného priestoru.

### Konzola Quake

Napokon existuje konzola Quake s polovičnou výškou, ktorá sa vysunie cez pracovný priestor, na ktorom sa práve nachádzate. Prepnete ju pomocou `Super + the key above Tab` (grave na US rozloženiach) a okno tam umiestnite pomocou `Super + Shift + the key above Tab`.

Pri prvom otvorení spustí vášho predvoleného agenta alebo vás požiada, aby ste si jedného vybrali, ak ste si ho ešte nevybrali. Keď konzola obsahuje jedno okno, vysunie sa ako vycentrovaný panel namiesto toho, aby zaberala celú obrazovku. Dajte na ňu druhú aplikáciu a vráti sa na plnú šírku, aby mali obe miesto sedieť vedľa seba.

Ak chcete okno presunúť zo scratchpadu alebo z konzoly, pošlite ho priamo na iný pracovný priestor niečím ako `Super + Shift + 1`.

### Chvíľu trvá, kým si na to zvyknete!

Chvíľu trvá, kým si zvyknete navigovať svoju pracovnú plochu takto, ale keď si zvyknete, bude ťažké vrátiť sa k tradičnému zážitku z pracovnej plochy ovládanej myšou!
