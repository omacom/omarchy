# Navigácia

Všetko v Omarchy sa deje cez klávesnicu — _VŠETKO!_ Keď sa systém prvýkrát spustí, doslova nedokážete urobiť nič len myšou. Môžete však stlačiť `Super + Space`, čím zobrazíte Omarchy Menu, a odtiaľ dokážete urobiť takmer všetko.

Omarchy menu však väčšinou ani nemá byť hlavným spôsobom ovládania systému. Dokážeme to aj rýchlejšie! Všetky najdôležitejšie aplikácie sú viazané priamo na jednotlivé klávesové skratky. Terminál spustíte pomocou `Super + Return` a prehliadač pomocou `Super + Shift + Return`. Skúste urobiť jedno po druhom a uvidíte kúzlo dlaždicového usporiadania v Hyprland v akcii:

 ![navigation-browser-terminal](images/navigation-browser-terminal.webp)

Potom môžete stlačiť `Super + J` a naskladať ich na seba namiesto vedľa seba:

 ![navigation-stacked](images/navigation-stacked.webp)

Znova stlačte `Super + J`, aby sa vrátili do pozícií vedľa seba. Potom v prehliadači skúste `Super + Shift + Arrow Right`, čím okná vymeníte.

Teraz skúste `Super + Shift + T` na spustenie monitora aktivity. Ten sa zobrazí ako plávajúce okno s titulkovým pruhom, za ktorý ho môžete ťahať, a s tlačidlami na minimalizáciu, maximalizáciu, dlaždicové umiestnenie a zatvorenie. Každé plávajúce okno ho dostane, nech je kdekoľvek. Môžete ho umiestniť ako dlaždicu pomocou jeho tlačidla na dlaždicové umiestnenie alebo pomocou `Super + T` (a opätovným stlačením ho znova urobíte plávajúcim, pretože dlaždicovo umiestnené okno nemá titulkový pruh). Teraz stlačte `Super + Shift + F` na otvorenie správcu súborov. Budete mať pekné štvorcestné usporiadanie:

 ![navigation-fourway-tiling](images/navigation-fourway-tiling.webp)

Medzi oknami, ktoré chcete mať aktívne, prechádzate pomocou `Super + Arrow`. Tým sa prepne zameranie a kurzor sa presunie do stredu novej aplikácie. Na okraji obrazovky pokračuje na monitor na tej strane.

Ak stlačíte `Super + Shift + 2`, presuniete aktuálne zameranú aplikáciu na druhú pracovnú plochu. `Super + Shift + 1` ju presunie späť. (A `Super + Shift + Alt + 2` presunie aktuálne zameranú aplikáciu na druhú pracovnú plochu bez prepnutia na ňu).

Pri viac než jednom monitore má každý monitor svoje vlastné pracovné plochy 1 až 10. `Super + 2` prejde na druhú pracovnú plochu monitora, na ktorom sa nachádzate, a horný panel každého monitora zobrazuje jeho vlastné pracovné plochy aj tú, ktorú práve ukazuje. `Super + Tab` cyklicky prechádza pracovnými plochami na monitore, na ktorom sa nachádzate. `Super + Shift + Ctrl + Arrows` presunie okno, na ktorom sa nachádzate, na monitor v danom smere, na pracovnú plochu, ktorú práve ukazuje, a `Super + Shift + Alt + Arrows` presunie pracovnú plochu, na ktorej sa nachádzate, na monitor v danom smere, kde získa rovnaké číslo, ak je voľné. Monitor si svoje pracovné plochy ponechá, keď ho odpojíte: pripoja sa k inej obrazovke, očíslované za tými, ktoré už má, a keď sa monitor vráti, vrátia sa pod svojimi starými číslami.

Ak podržíte `Super` a myšou kliknete na okno, budete môcť zmeniť jeho umiestnenie. Ak podržíte `Super` a použijete pravé tlačidlo myši, môžete voľne meniť veľkosť okna.

Okno zatvoríte pomocou `Super + W` alebo `Super + Q` (a všetky okná zatvoríte pomocou `Ctrl + Alt + Delete`).

Môžete tiež prejsť na celú obrazovku pomocou `Super + F`, alebo dokonca len na celú šírku (pri zachovaní horného panela) pomocou `Super + Alt + F`, alebo na celú obrazovku v rámci okna pomocou `Super + Ctrl + F` (dobré pre YouTube!).

### Rozloženie dwindle vs. posúvacie rozloženie

Predvolené rozloženie v Omarchy sa nazýva dwindle. Všetky okná, ktoré otvoríte na jednej pracovnej ploche, udržiava stále viditeľné, aj keď ich musí zmenšiť.

 ![navigation-dwindle-layout](images/navigation-dwindle-layout.webp)

Môžete sa však tiež rozhodnúť zmeniť pracovnú plochu na posúvacie rozloženie, kde sú okná zoradené vedľa seba až za viditeľný okraj displeja. Alebo z nej môžete urobiť plávajúcu, kde sa okná voľne prekrývajú a umiestňujete ich sami.

Stlačením `Super + L` sa jedna pracovná plocha zmení na plávajúcu, opätovným stlačením sa zmení na posúvaciu a tretím stlačením sa vráti na dwindle. `Super + Alt + L` nimi prechádza opačným smerom. Okno, ktoré pláva tak či tak — také, ktoré ste vysunuli pomocou `Super + T`, alebo aplikácia, ktorá sa vždy otvára ako plávajúca — zostane plávajúce, keď sa pracovná plocha vráti na dlaždicové usporiadanie. Horný panel označuje pracovnú plochu, na ktorej sa nachádzate, jej rozložením: štvorcom pre dwindle, trojuholníkom pre plávajúce a kruhom pre posúvacie. Kliknutím na túto značku sa rozloženie tiež cyklicky mení, a rovnako aj klávesom displeja na laptopoch, ktoré ho majú.

 ![navigation-scrolling-layout](images/navigation-scrolling-layout.webp)

Voľba je pre každú pracovnú plochu zvlášť a zostáva zachovaná. Takže pracovnú plochu 1 si môžete nechať na dwindle na prehliadanie a pracovnú plochu 2 na posúvacom rozložení na kód, a po reštarte sa vrátia presne tak.

Ak si želáte používať posúvacie rozloženie ako predvolené, môžete to nastaviť v `~/.config/hypr/looknfeel.lua`:

```lua
hl.config({
  general = {
    layout = "scrolling",
  },
})
```

### Plávajúce pracovné plochy

Plávajúca pracovná plocha funguje ako tradičná pracovná plocha: okná sa prekrývajú a sami ich presúvate a meníte ich veľkosť. Každé okno dostane titulkový pruh vo farbách vašej témy s tlačidlami na minimalizáciu, maximalizáciu, dlaždicové umiestnenie a zatvorenie. `Super + M` tiež minimalizuje zamerané okno. Minimalizované okno čaká v docku; kliknutím na jeho aplikáciu ho privediete späť. Kliknutím na okno ho privediete do popredia. Jeho veľkosť zmeníte z ktoréhokoľvek okraja alebo rohu. Dvojitým kliknutím na titulkový pruh maximalizujete okno pri zachovaní horného panela v dohľade a opätovným dvojitým kliknutím získate späť jeho starú veľkosť. Chrome a ďalšie prehliadače založené na Chromium, Disks a Document Viewer titulkový pruh vynechávajú a namiesto neho používajú svoje vlastné záhlavie; `Super + Alt + F` ich maximalizuje a `Super + M` ich minimalizuje.

Každá pracovná plocha má dock s vašimi pripnutými aplikáciami, všetkým, čo práve beží, a mriežkou každej aplikácie za tlačidlom aplikácií, ktoré otvárajú aj `Super + Alt + Space` a _Apps_ v Omarchy menu. Kliknutím pravým tlačidlom na aplikáciu v mriežke, alebo stlačením `Delete`, ju odinštalujete. Kliknutím na aplikáciu ju otvoríte, alebo privediete jej okno do popredia; opätovným kliknutím cyklicky prechádzate jej oknami. Files privedie späť len okno z pracovnej plochy, na ktorej sa nachádzate, a inak otvorí nové, a Terminal a Agent vždy spustia ďalšie, hoci minimalizované okno sa vráti ako prvé. Kliknutím stredným tlačidlom otvoríte nové okno. Potiahnutím ikony pozdĺž docku ju presuniete; potiahnutím bežiacej aplikácie medzi ostatné ju tam ponechá. Kliknutím pravým tlačidlom aplikáciu v docku ponecháte, vyberiete ju z neho, alebo ju ukončíte. Dock zostáva vonku, kým je pracovná plocha prázdna, a keď už má pracovná plocha okno, skrýva sa, až kým ukazovateľ nedosiahne jej okraj. Okno na celú obrazovku ho skrýva úplne. Potiahnutím tlačidla aplikácií smerom k inému okraju obrazovky tam dock presuniete. Kliknite naň pravým tlačidlom pre _Position_, na výber okraja, _Layout_, na nastavenie predvoleného rozloženia tak, ako to robí _Appearance > Workspace Layout_, a _Visibility_, na ponechanie docku stále zapnutého, na to, aby ho prvá aplikácia skryla, alebo na jeho trvalé skrytie. `omarchy dock visibility always` to nastaví z terminálu. Ikony stoja holé na prázdnej pracovnej ploche a na sklenenej poličke, ktorá rozmazáva všetko za nimi, keď už má pracovná plocha okno; _Background_ v tom istom menu ich namiesto toho ponechá vždy _Glassy_ alebo _Clear_, ako to robia _Appearance > Dock > Dock Background_ a `omarchy dock background glassy`. Pozícia je tiež pod _Appearance > Dock > Dock Position_ a `omarchy dock position left` ju nastaví z terminálu. Aplikácie, ktoré si ponecháte v docku, sú vyblednuté, kým nebežia. Na vypnutie docku použite _Appearance > Dock > Dock Visibility > Disable Dock_ alebo `omarchy dock visibility off`.

Nové pracovné plochy, a všetky, ktorým ste nedali vlastné rozloženie pomocou `Super + L`, používajú predvolené rozloženie. Zmena predvoleného rozloženia obnoví naň každú pracovnú plochu bez okien, zatiaľ čo tá s oknami si ponechá rozloženie, ktoré má. Okno minimalizované do docku sa stále počíta ako okno na pracovnej ploche, ktorú opustilo. Vyberte ho pod _Appearance > Workspace Layout_: Tiling, Floating alebo Scrolling. `omarchy hyprland workspace layout default scrolling` ho nastaví z terminálu.

### Zoskupovanie okien

Okná môžete zoskupiť pomocou `Super + G`. Keď ste raz v skupine, každé okno, ktoré spustíte, kým je aktívna, bude patriť do skupiny. Medzi týmito zoskupenými oknami sa môžete pohybovať pomocou `Super + Ctrl + Arrow Left/Right` alebo pomocou `Super + Alt + 1/2/3/4` prejdete priamo na zoskupené okná v poradí.

Okno môžete zo zoskupenia presunúť von pomocou `Super + Alt + G` alebo rozobrať celú skupinu opätovným stlačením `Super + G`. Napokon môžete okná mimo skupiny presunúť do nej pomocou `Super + Alt + Arrows`.

### Vysúvanie okien

Okno môžete vysunúť z jeho priradenia k pracovnej ploche pomocou `Super + O`. Tým ho pripnete ako plávajúce okno, ktoré vás nasleduje na ktorúkoľvek pracovnú plochu, na ktorú prejdete. Skvelé pre prehrávače videa a podobne.

 ![navigation-popped-window](images/navigation-popped-window.webp)

### Pracovná plocha scratchpad

Existuje špeciálna pracovná plocha scratchpad v plnej veľkosti, ktorá prekrýva ktorúkoľvek pracovnú plochu, na ktorej sa práve nachádzate. K tomu, čo je na nej, sa dostanete pomocou `Super + S` a okná tam umiestňujete pomocou `Super + Alt + S`.

Dobre funguje pre ovládacie prvky alebo terminál, s ktorým chcete rýchlo pracovať bez opustenia aktuálnej pracovnej plochy.

### Konzola Quake

Napokon existuje konzola Quake v polovičnej výške, ktorá sa vysunie cez ktorúkoľvek pracovnú plochu, na ktorej sa práve nachádzate. Prepínate ju pomocou `Super + the key above Tab` (grave na rozloženiach US) a okno tam umiestnite pomocou `Super + Shift + the key above Tab`.

Pri prvom otvorení spustí vášho predvoleného agenta, alebo vás požiada, aby ste si jedného vybrali, ak ste si ešte žiadneho nezvolili. Kým konzola obsahuje jediné okno, vysúva sa ako centrovaný panel namiesto toho, aby sa rozprestierala cez celú obrazovku. Dajte na ňu druhú aplikáciu a vráti sa na plnú šírku, aby tie dve mali miesto sedieť vedľa seba.

Na presunutie okna zo scratchpadu alebo z konzoly ho pošlite priamo na inú pracovnú plochu pomocou niečoho ako `Super + Shift + 1`.

### Chce to trochu zvyku!

Trvá chvíľu, kým si zvyknete takto navigovať svoju pracovnú plochu, ale keď sa vám to podarí, bude ťažké vrátiť sa k tradičnému zážitku z pracovnej plochy ovládanej myšou!
