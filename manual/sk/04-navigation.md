# Navigácia

Všetko v Omarchy sa deje cez klávesnicu — _VŠETKO!_ Keď sa systém prvýkrát spustí, doslova nedokážete urobiť nič len s myšou. Môžete však stlačiť `Super + Space`, čím zobrazíte Omarchy Menu, a odtiaľ zvládnete takmer všetko.

Ale menu Omarchy ani nie je určené na to, aby bolo väčšinu času hlavným spôsobom ovládania systému. Dokážeme to aj rýchlejšie! Všetky najdôležitejšie aplikácie sú naviazané priamo na jednotlivé klávesové skratky. Terminál spustíte pomocou `Super + Return` a prehliadač pomocou `Super + Shift + Return`. Skúste urobiť jedno po druhom a uvidíte kúzlo dlaždicového usporiadania v Hyprland v akcii:

 ![navigation-browser-terminal](images/navigation-browser-terminal.webp)

Potom môžete stlačiť `Super + J`, aby ste ich namiesto vedľa seba naskladali na seba:

 ![navigation-stacked](images/navigation-stacked.webp)

Znova stlačte `Super + J`, aby ste ich vrátili do pozícií vedľa seba. Potom v prehliadači skúste `Super + Shift + Arrow Right` na výmenu okien.

Teraz skúste `Super + Shift + T` na spustenie monitora aktivity. Ten sa zobrazí ako plávajúce okno s titulným pruhom, za ktorý ho môžete ťahať, a s tlačidlami na minimalizáciu, maximalizáciu, dlaždicové usporiadanie a zatvorenie. Každé plávajúce okno jeden dostane, nech je kdekoľvek. Môžete ho usporiadať do dlaždíc pomocou jeho tlačidla na dlaždicové usporiadanie alebo pomocou `Super + T` (a opätovným stlačením ho znova urobíte plávajúcim, pretože dlaždicovo usporiadané okno nemá titulný pruh). Teraz stlačte `Super + Shift + F` na otvorenie správcu súborov. Budete mať pekné štvorcestné usporiadanie:

 ![navigation-fourway-tiling](images/navigation-fourway-tiling.webp)

Medzi oknami, ktoré chcete mať aktívne, sa pohybujete pomocou `Super + Arrow`. Tým sa prepne zameranie a kurzor sa presunie do stredu novej aplikácie. Na okraji obrazovky pokračuje na monitor na tej strane.

Ak stlačíte `Super + Shift + 2`, presuniete aktuálne zameranú aplikáciu na druhý pracovný priestor. `Super + Shift + 1` ju presunie späť. (A `Super + Shift + Alt + 2` presunie aktuálne zameranú aplikáciu na druhý pracovný priestor bez toho, aby naň prepol).

Pri viac než jednom monitore má každý monitor svoje vlastné pracovné priestory 1 až 10. `Super + 2` prejde na druhý pracovný priestor monitora, na ktorom ste, a horný panel každého monitora zobrazuje jeho vlastné pracovné priestory a ten, ktorý práve zobrazuje. `Super + Tab` cykluje cez pracovné priestory na monitore, na ktorom ste. `Super + Shift + Ctrl + Arrows` presunie okno, na ktorom ste, na monitor v danom smere, na pracovný priestor, ktorý zobrazuje, a `Super + Shift + Alt + Arrows` presunie pracovný priestor, na ktorom ste, na monitor v danom smere, kde prevezme rovnaké číslo, ak je voľné. Monitor si svoje pracovné priestory ponechá, keď ho odpojíte: pripoja sa k inej obrazovke, očíslované za tými, ktoré už má, a keď sa monitor vráti, vrátia sa pod svoje staré čísla.

Ak podržíte `Super` a myšou kliknete na okno, budete môcť zmeniť, kde sedí. Ak podržíte `Super` a použijete pravé tlačidlo myši, môžete voľne meniť veľkosť okna.

Okno zatvoríte pomocou `Super + W` alebo `Super + Q` (a všetky okná zatvoríte pomocou `Ctrl + Alt + Delete`).

Môžete tiež prejsť na celú obrazovku pomocou `Super + F` alebo dokonca len na celú šírku (pri zachovaní horného panela) pomocou `Super + Alt + F`, alebo na celú obrazovku v rámci okna pomocou `Super + Ctrl + F` (dobré na YouTube!).

### Rozloženie dwindle vs. scrolling

Predvolené rozloženie v Omarchy sa nazýva dwindle. Všetky okná, ktoré otvoríte na jednom pracovnom priestore, udržiava vždy viditeľné, aj keby ich malo zmenšiť.

 ![navigation-dwindle-layout](images/navigation-dwindle-layout.webp)

Ale môžete si tiež zvoliť premeniť pracovný priestor na rozloženie scrolling, kde sú okná zoradené vedľa seba za viditeľným okrajom displeja. Alebo ho môžete urobiť plávajúcim, kde sa okná voľne prekrývajú a umiestňujete si ich sami.

Stlačením `Super + L` sa jeden pracovný priestor zmení na plávajúci, opätovným stlačením na scrolling a tretím stlačením sa vráti na dwindle. `Super + Alt + L` nimi prechádza opačným smerom. Okno, ktoré aj tak pláva — také, ktoré ste vyčlenili pomocou `Super + T`, alebo aplikácia, ktorá sa vždy otvára ako plávajúca — zostane plávajúce, keď sa pracovný priestor vráti k dlaždicovému usporiadaniu. Horný panel označuje pracovný priestor, na ktorom ste, jeho rozložením: štvorec pre dwindle, trojuholník pre plávajúce a kruh pre scrolling. Kliknutím na túto značku sa rozloženie tiež cykluje, a rovnako aj kláves displeja na laptopoch, ktoré ho majú.

 ![navigation-scrolling-layout](images/navigation-scrolling-layout.webp)

Táto voľba je pre každý pracovný priestor zvlášť a zostáva zachovaná. Takže si môžete pracovný priestor 1 ponechať na dwindle na prehliadanie a pracovný priestor 2 na scrolling na kód, a po reštarte sa vrátia presne tak.

Ak si želáte používať rozloženie scrolling ako predvolené, môžete to nastaviť v `~/.config/hypr/looknfeel.lua`:

```lua
hl.config({
  general = {
    layout = "scrolling",
  },
})
```

### Plávajúce pracovné priestory

Plávajúci pracovný priestor funguje ako tradičná pracovná plocha: okná sa prekrývajú a vy sami ich presúvate a meníte ich veľkosť. Každé okno dostane titulný pruh vo farbách vašej témy s tlačidlami na minimalizáciu, maximalizáciu, dlaždicové usporiadanie a zatvorenie. `Super + M` minimalizuje aj zamerané okno. Minimalizované okno čaká v docku; kliknutím na jeho aplikáciu ho privediete späť. Kliknutím na okno ho prinesiete dopredu. Jeho veľkosť môžete meniť z ktoréhokoľvek okraja alebo rohu. Dvojitým kliknutím na titulný pruh okno maximalizujete, pričom horný panel zostane na dohľad, a opätovným dvojitým kliknutím mu vrátite jeho starú veľkosť. Chrome a ďalšie prehliadače založené na Chromium, Disks a Document Viewer titulný pruh vynechávajú a namiesto neho používajú vlastnú hlavičku; `Super + Alt + F` ich maximalizuje a `Super + M` ich minimalizuje.

Každý pracovný priestor má dock s vašimi pripnutými aplikáciami, všetkým, čo beží, a mriežkou každej aplikácie za tlačidlom aplikácií, ktoré otvárajú aj `Super + Alt + Space` a _Apps_ v menu Omarchy. Pravým kliknutím na aplikáciu v mriežke alebo stlačením `Delete` ju odinštalujete. Kliknutím na aplikáciu ju otvoríte alebo prinesiete jej okno dopredu; opätovným kliknutím cyklujete cez jej okná. Files privedie späť len okno z pracovného priestoru, na ktorom ste, a inak otvorí nové, a Terminal a Agent vždy spustia ďalšie, hoci minimalizované okno sa vráti ako prvé. Stredným kliknutím otvoríte nové okno. Potiahnutím ikony pozdĺž docku ju presuniete; potiahnutím bežiacej aplikácie medzi ostatné ju tam ponecháte. Pravým kliknutím aplikáciu ponecháte v docku, vyberiete ju z neho alebo ju ukončíte. Dock zostáva vonku, kým je pracovný priestor prázdny, a keď už pracovný priestor má okno, skrýva sa, kým ukazovateľ nedosiahne jeho okraj. Okno na celú obrazovku ho skryje úplne. Potiahnutím tlačidla aplikácií smerom k inému okraju obrazovky tam dock presuniete. Kliknite naň pravým tlačidlom pre _Position_, kde vyberiete okraj, _Layout_, kde nastavíte predvolené rozloženie tak, ako to robí _Appearance > Workspace Layout_, a _Visibility_, kde dock ponecháte vždy zapnutý, necháte ho skryť prvou aplikáciou alebo ho ponecháte vždy skrytý. `omarchy dock visibility always` to nastaví z terminálu. Ikony stoja holé na tom, čo je za nimi; _Backdrop_ v tom istom menu pod ne umiestni rozmazanú poličku, ako to robia _Appearance > Dock > Dock Backdrop_ a `omarchy dock backdrop on`. Pozícia je tiež pod _Appearance > Dock > Dock Position_ a `omarchy dock position left` ju nastaví z terminálu. Aplikácie, ktoré si ponechávate v docku, sú vyblednuté, kým nebežia. Ak chcete dock vypnúť, použite _Appearance > Dock > Dock Visibility > Disable Dock_ alebo `omarchy dock visibility off`.

Nové pracovné priestory a všetky, ktorým ste nedali vlastné rozloženie pomocou `Super + L`, používajú predvolené rozloženie. Zmena predvoleného rozloženia naň resetuje každý pracovný priestor bez okien, zatiaľ čo ten s oknami si ponechá rozloženie, ktoré má. Okno minimalizované do docku sa stále počíta ako okno na pracovnom priestore, ktorý opustilo. Vyberte si ho pod _Appearance > Workspace Layout_: Tiling, Floating alebo Scrolling. `omarchy hyprland workspace layout default scrolling` ho nastaví z terminálu.

### Zoskupovanie okien

Okná môžete zoskupovať pomocou `Super + G`. Keď ste v skupine, každé okno, ktoré spustíte, kým je aktívna, bude patriť do tejto skupiny. Medzi týmito zoskupenými oknami sa môžete pohybovať pomocou `Super + Ctrl + Arrow Left/Right` alebo `Super + Alt + 1/2/3/4`, čím prejdete priamo na zoskupené okná v poradí.

Okno môžete zo zoskupenia vybrať pomocou `Super + Alt + G` alebo celú skupinu rozobrať opätovným stlačením `Super + G`. A napokon môžete okná mimo skupiny presunúť do nej pomocou `Super + Alt + Arrows`.

### Vyčleňovanie okien

Okno môžete vyčleniť z jeho priradenia k pracovnému priestoru pomocou `Super + O`. Tým ho pripnete ako plávajúce okno, ktoré vás nasleduje, na ktorýkoľvek pracovný priestor prejdete. Skvelé pre prehrávače videa a podobné veci.

 ![navigation-popped-window](images/navigation-popped-window.webp)

### Pracovný priestor scratchpad

Existuje špeciálny pracovný priestor scratchpad v plnej veľkosti, ktorý prekrýva ktorýkoľvek pracovný priestor, na ktorom práve ste. K tomu, čo je na ňom, sa dostanete pomocou `Super + S` a okná tam umiestnite pomocou `Super + Alt + S`.

Dobre funguje pre ovládacie prvky alebo terminál, s ktorým chcete rýchlo pracovať bez toho, aby ste opustili aktuálny pracovný priestor.

### Konzola Quake

A napokon je tu konzola Quake s polovičnou výškou, ktorá sa vysunie cez ktorýkoľvek pracovný priestor, na ktorom práve ste. Prepnete ju pomocou `Super + the key above Tab` (grave na rozloženiach US) a okno tam umiestnite pomocou `Super + Shift + the key above Tab`.

Pri prvom otvorení spustí vášho predvoleného agenta, alebo vás požiada, aby ste si jedného vybrali, ak ste si ho ešte nevybrali. Kým konzola obsahuje jediné okno, vysúva sa ako vycentrovaný panel, namiesto aby sa rozprestierala cez celú obrazovku. Umiestnite na ňu druhú aplikáciu a vráti sa na plnú šírku, aby mali obe miesto sedieť vedľa seba.

Ak chcete okno presunúť preč zo scratchpadu alebo z konzoly, pošlite ho priamo na iný pracovný priestor pomocou niečoho ako `Super + Shift + 1`.

### Chce to trochu zvyku!

Chvíľu trvá, kým si na takúto navigáciu po pracovnej ploche zvyknete, ale keď sa vám to podarí, bude ťažké vrátiť sa k tradičnému zážitku z pracovnej plochy ovládanej myšou!
