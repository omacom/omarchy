# Navigácia

Všetko v Omarchy sa robí cez klávesnicu — _ÚPLNE VŠETKO!_ Keď sa systém prvýkrát spustí, len s myšou doslova nič neurobíte. Môžete však stlačiť `Super + Space`, čím zobrazíte Omarchy Menu, a odtiaľ už zvládnete takmer všetko.

Omarchy menu však väčšinu času ani nemá byť hlavným spôsobom ovládania systému. Vieme to aj rýchlejšie! Všetky najdôležitejšie aplikácie sú naviazané priamo na jednotlivé klávesové skratky. Terminál spustíte pomocou `Super + Return` a prehliadač pomocou `Super + Shift + Return`. Skúste to urobiť jedno po druhom a uvidíte kúzlo dlaždicového usporiadania v Hyprland v akcii:

 ![navigation-browser-terminal](images/navigation-browser-terminal.webp)

Potom môžete stlačiť `Super + J` a naskladať ich na seba namiesto vedľa seba:

 ![navigation-stacked](images/navigation-stacked.webp)

Znova stlačte `Super + J` a vrátite ich do polohy vedľa seba. Potom v prehliadači skúste `Super + Shift + Arrow Right` a okná si vymenia miesta.

Teraz skúste `Super + Shift + T` a spustite monitor aktivity. Zobrazí sa ako plávajúce okno s titulným pruhom, za ktorý ho môžete ťahať, a s tlačidlami na minimalizáciu, maximalizáciu, prepnutie na dlaždicu a zatvorenie. Každé plávajúce okno jeden dostane, nech je kdekoľvek. Na dlaždicu ho prepnete tlačidlom dlaždice alebo pomocou `Super + T` (a opätovným stlačením ho znova premeníte na plávajúce, pretože dlaždicové okno nemá titulný pruh). Teraz stlačte `Super + Shift + F` a otvorte správcu súborov. Budete mať pekné štvorité usporiadanie:

 ![navigation-fourway-tiling](images/navigation-fourway-tiling.webp)

Medzi oknami, ktoré chcete mať aktívne, prechádzate pomocou `Super + Arrow`. Tým sa prepne zameranie a kurzor sa presunie do stredu novej aplikácie. Na okraji obrazovky sa pokračuje na monitor na tej strane.

Ak stlačíte `Super + Shift + 2`, presuniete aktuálne zameranú aplikáciu na druhú pracovnú plochu. `Super + Shift + 1` ju presunie späť. (A `Super + Shift + Alt + 2` presunie aktuálne zameranú aplikáciu na druhú pracovnú plochu bez toho, aby ste na ňu prešli.)

Pri viacerých monitoroch má každý monitor vlastné pracovné plochy 1 až 10. `Super + 2` prejde na druhú pracovnú plochu monitora, na ktorom ste, a horný panel každého monitora zobrazuje jeho vlastné pracovné plochy a tú, ktorú práve zobrazuje. `Super + Tab` cykluje pracovnými plochami na monitore, na ktorom ste. `Super + Shift + Ctrl + Arrows` presunie okno, na ktorom ste, na monitor v danom smere, na pracovnú plochu, ktorú zobrazuje, a `Super + Shift + Alt + Arrows` presunie pracovnú plochu, na ktorej ste, na monitor v danom smere, kde prevezme rovnaké číslo, ak je voľné. Monitor si svoje pracovné plochy ponechá, aj keď ho odpojíte: pripoja sa k inej obrazovke, očíslované až za tými, ktoré už má, a keď sa monitor vráti, vrátia sa pod svojimi starými číslami.

Ak podržíte `Super` a myšou kliknete na okno, budete môcť zmeniť jeho umiestnenie. Ak podržíte `Super` a použijete pravé tlačidlo myši, môžete voľne meniť veľkosť okna.

Okno zatvoríte pomocou `Super + W` alebo `Super + Q` (a všetky okná pomocou `Ctrl + Alt + Delete`).

Môžete tiež prejsť na celú obrazovku pomocou `Super + F`, alebo len na celú šírku (pri zachovaní horného panela) pomocou `Super + Alt + F`, alebo na celú obrazovku v rámci okna pomocou `Super + Ctrl + F` (skvelé pre YouTube!).

### Dwindle vs. posúvacie rozloženie

Predvolené rozloženie v Omarchy sa nazýva dwindle. Všetky okná, ktoré otvoríte na jednej pracovnej ploche, udržuje stále viditeľné, aj keby ich malo zmenšiť.

 ![navigation-dwindle-layout](images/navigation-dwindle-layout.webp)

Môžete sa však tiež rozhodnúť premeniť pracovnú plochu na posúvacie rozloženie, kde sú okná zoradené vedľa seba až za viditeľný okraj displeja. Alebo z nej môžete urobiť plávajúcu, kde sa okná voľne prekrývajú a umiestňujete ich sami.

Stlačením `Super + L` sa jedna pracovná plocha zmení na plávajúcu, ďalším stlačením na posúvaciu a tretím stlačením sa vráti na dwindle. `Super + Alt + L` nimi prechádza opačným smerom. Okno, ktoré je aj tak plávajúce — také, ktoré ste vyčlenili pomocou `Super + T`, alebo aplikácia, ktorá sa vždy otvára ako plávajúca — zostane plávajúce, aj keď sa pracovná plocha vráti na dlaždicové rozloženie. Horný panel označuje pracovnú plochu, na ktorej ste, jej rozložením: štvorec pre dwindle, trojuholník pre plávajúce a kruh pre posúvacie. Kliknutím na túto značku sa rozloženie tiež cykluje a rovnako to robí aj kláves displeja na notebookoch, ktoré ho majú.

 ![navigation-scrolling-layout](images/navigation-scrolling-layout.webp)

Voľba je pre každú pracovnú plochu samostatná a zostáva zachovaná. Pracovnú plochu 1 si tak môžete nechať na dwindle na prehliadanie a pracovnú plochu 2 na posúvacom rozložení na kód a po reštarte sa vrátia presne tak.

Ak chcete posúvacie rozloženie používať ako predvolené, môžete to nastaviť v `~/.config/hypr/looknfeel.lua`:

```lua
hl.config({
  general = {
    layout = "scrolling",
  },
})
```

### Plávajúce pracovné plochy

Plávajúca pracovná plocha funguje ako tradičná pracovná plocha: okná sa prekrývajú a presúvate a meníte ich veľkosť sami. Každé okno dostane titulný pruh vo farbách vašej témy s tlačidlami na minimalizáciu, maximalizáciu, prepnutie na dlaždicu a zatvorenie. `Super + M` tiež minimalizuje zamerané okno. Minimalizované okno čaká v doku; kliknutím na jeho aplikáciu ho privediete späť. Kliknutím na okno ho privediete do popredia. Jeho veľkosť zmeníte z ktoréhokoľvek okraja alebo rohu. Dvojitým kliknutím na titulný pruh okno maximalizujete, pričom horný panel zostane viditeľný, a ďalším dvojitým kliknutím mu vrátite pôvodnú veľkosť. Chrome a ďalšie prehliadače založené na Chromium, Disks a Document Viewer titulný pruh vynechávajú a namiesto neho používajú vlastné záhlavie; `Super + Alt + F` ich maximalizuje a `Super + M` ich minimalizuje.

Každá pracovná plocha má dok s pripnutými aplikáciami, všetkým, čo práve beží, a mriežkou všetkých aplikácií za tlačidlom aplikácií, ktorú otvára aj `Super + Alt + Space` a _Apps_ v Omarchy menu. Kliknutím pravým tlačidlom na aplikáciu v mriežke, alebo stlačením `Delete`, ju odinštalujete. Kliknutím na aplikáciu ju otvoríte alebo privediete jej okno do popredia; ďalším kliknutím cyklujete jej oknami. Files privedie späť len okno z pracovnej plochy, na ktorej ste, a inak otvorí nové, a Terminal a Agent vždy spustia ďalšie, hoci minimalizované okno sa vráti ako prvé. Kliknutím stredným tlačidlom otvoríte nové okno. Potiahnutím ikony pozdĺž doku ju presuniete; potiahnutím bežiacej aplikácie medzi ostatné ju tam ponecháte. Kliknutím pravým tlačidlom aplikáciu v doku ponecháte, odstránite ju z neho alebo ju ukončíte. Dok zostáva zobrazený, kým je pracovná plocha prázdna, a keď už pracovná plocha má okno, skryje sa, kým ukazovateľ nedosiahne jeho okraj. Okno na celú obrazovku ho skryje úplne. Potiahnutím tlačidla aplikácií k inému okraju obrazovky tam dok presuniete. Kliknite naň pravým tlačidlom pre _Position_, kde vyberiete okraj, _Layout_, kde nastavíte predvolené rozloženie tak, ako to robí _Appearance > Workspace Layout_, a _Visibility_, kde dok ponecháte vždy zapnutý, necháte ho skryť prvou aplikáciou alebo ho ponecháte vždy skrytý. `omarchy dock visibility always` to nastaví z terminálu. Poloha je aj pod _Appearance > Dock > Dock Position_ a `omarchy dock position left` ju nastaví z terminálu. Aplikácie, ktoré si ponecháte v doku, sú vyblednuté, kým nebežia. Ak chcete dok vypnúť, použite _Appearance > Dock > Dock Visibility > Disable Dock_ alebo `omarchy dock visibility off`.

Nové pracovné plochy a všetky, ktorým ste pomocou `Super + L` nedali vlastné rozloženie, používajú predvolené rozloženie. Zmena predvoleného rozloženia resetuje naň každú pracovnú plochu bez okien, zatiaľ čo tá, ktorá na sebe okná má, si zachová rozloženie, ktoré má. Okno minimalizované do doku sa stále počíta ako okno na pracovnej ploche, ktorú opustilo. Vyberiete ho pod _Appearance > Workspace Layout_: Tiling, Floating alebo Scrolling. `omarchy hyprland workspace layout default scrolling` ho nastaví z terminálu.

### Zoskupovanie okien

Okná môžete zoskupovať pomocou `Super + G`. Keď ste v skupine, každé okno, ktoré spustíte, kým je aktívna, bude patriť do skupiny. Medzi týmito zoskupenými oknami sa môžete presúvať pomocou `Super + Ctrl + Arrow Left/Right` alebo `Super + Alt + 1/2/3/4` a prejsť priamo na zoskupené okná v poradí.

Okno môžete zo zoskupenia vybrať pomocou `Super + Alt + G` alebo celú skupinu rozobrať opätovným stlačením `Super + G`. Nakoniec môžete okná mimo skupiny presunúť do nej pomocou `Super + Alt + Arrows`.

### Vyčleňovanie okien

Okno môžete pomocou `Super + O` vyčleniť z jeho priradenia k pracovnej ploche. Tým sa pripne ako plávajúce okno, ktoré vás nasleduje na ktorúkoľvek pracovnú plochu, na ktorú prejdete. Skvelé pre prehrávače videa a podobne.

 ![navigation-popped-window](images/navigation-popped-window.webp)

### Pracovná plocha scratchpad

Existuje špeciálna pracovná plocha scratchpad v plnej veľkosti, ktorá prekrýva pracovnú plochu, na ktorej práve ste. K tomu, čo je na nej, sa dostanete pomocou `Super + S` a okná tam umiestňujete pomocou `Super + Alt + S`.

Dobre funguje pre ovládacie prvky alebo terminál, s ktorým chcete rýchlo pracovať bez opustenia aktuálnej pracovnej plochy.

### Konzola Quake

Nakoniec je tu konzola Quake s polovičnou výškou, ktorá sa vysunie cez pracovnú plochu, na ktorej práve ste. Prepínate ju pomocou `Super + the key above Tab` (grave na amerických rozloženiach) a okno tam umiestnite pomocou `Super + Shift + the key above Tab`.

Pri prvom otvorení spustí vášho predvoleného agenta, alebo vás požiada, aby ste si jedného vybrali, ak ste si ešte žiadneho nezvolili. Keď konzola obsahuje jedno okno, vysunie sa ako vycentrovaný panel namiesto toho, aby sa roztiahla cez celú obrazovku. Dajte na ňu druhú aplikáciu a vráti sa na plnú šírku, aby mali obe miesto sedieť vedľa seba.

Ak chcete okno presunúť zo scratchpadu alebo z konzoly preč, pošlite ho priamo na inú pracovnú plochu niečím ako `Super + Shift + 1`.

### Chvíľu trvá, kým si na to zvyknete!

Chvíľu trvá, kým si na takúto navigáciu po pracovnej ploche zvyknete, ale keď sa vám to podarí, bude ťažké vrátiť sa k tradičnému zážitku z pracovnej plochy ovládanej myšou!
