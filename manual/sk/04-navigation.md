# Navigácia

Všetko v Omarchy sa deje cez klávesnicu — _ÚPLNE VŠETKO!_ Keď sa systém prvýkrát spustí, uvidíte prázdny pracovný priestor s hornou lištou a dokom a môžete kliknúť na aplikáciu v doku alebo na logo Omarchy v lište. Rýchla cesta je však stlačiť `Super + Space`, čím zobrazíte Omarchy Menu, a odtiaľ už zvládnete takmer všetko.

Ale Omarchy menu nemá byť väčšinu času ani hlavným spôsobom ovládania systému. Dá sa to ešte rýchlejšie! Všetky najdôležitejšie aplikácie sú naviazané priamo na samostatné klávesové skratky. Terminál spustíte pomocou `Super + Return` a prehliadač pomocou `Super + Shift + Return`. Skúste to jedno po druhom a uvidíte kúzlo dlaždicového usporiadania Hyprland v akcii:

 ![navigation-browser-terminal](images/navigation-browser-terminal.webp)

Potom môžete stlačiť `Super + J` a uložiť ich na seba namiesto vedľa seba:

 ![navigation-stacked](images/navigation-stacked.webp)

Stlačte `Super + J` znova, aby sa vrátili do polohy vedľa seba. Potom skúste `Super + Shift + Arrow Right`, keď ste v prehliadači, a vymeníte okná.

Teraz skúste `Super + Shift + T` na spustenie monitora Activity. Ten sa zobrazí ako plávajúce okno s titulkovou lištou, za ktorú ho môžete ťahať, a s tlačidlami na minimalizáciu, maximalizáciu, prepnutie do dlaždíc a zatvorenie. Každé plávajúce okno ju dostane, nech je kdekoľvek. Do dlaždíc ho prepnete jeho tlačidlom dlaždíc alebo pomocou `Super + T` (a ďalším stlačením ho znova urobíte plávajúcim, keďže dlaždicové okno titulkovú lištu nemá). Teraz stlačte `Super + Shift + F` na otvorenie správcu súborov. Budete mať pekné štvorstranné usporiadanie:

 ![navigation-fourway-tiling](images/navigation-fourway-tiling.webp)

Medzi oknami, ktoré chcete mať aktívne, sa pohybujete pomocou `Super + Arrow`. Tým sa prepne zameranie a kurzor sa presunie do stredu novej aplikácie. Na okraji obrazovky pokračuje na monitor na tej strane.

Ak stlačíte `Super + Shift + 2`, presuniete práve zameranú aplikáciu na druhý pracovný priestor. `Super + Shift + 1` ju presunie späť. (A `Super + Shift + Alt + 2` presunie práve zameranú aplikáciu na druhý pracovný priestor bez prepnutia naň.)

Pri viac ako jednom monitore má každý monitor vlastné pracovné priestory 1 až 10. `Super + 2` prejde na druhý pracovný priestor monitora, na ktorom ste, a horná lišta každého monitora zobrazuje jeho vlastné pracovné priestory a ten, ktorý práve zobrazuje. `Super + Tab` cyklicky prechádza pracovnými priestormi na monitore, na ktorom ste. `Super + Shift + Ctrl + Arrows` presunie okno, na ktorom ste, na monitor v danom smere, na pracovný priestor, ktorý zobrazuje, a `Super + Shift + Alt + Arrows` presunie pracovný priestor, na ktorom ste, na monitor v danom smere, kde prevezme rovnaké číslo, ak je voľné. Monitor si svoje pracovné priestory ponechá, aj keď ho odpojíte: pripoja sa k inej obrazovke, očíslované až po tých, ktoré už má, a keď sa monitor vráti, vrátia sa pod svoje staré čísla.

Ak podržíte `Super` a myšou kliknete na okno, budete môcť zmeniť usporiadanie toho, kde sedí. Ak podržíte `Super` a použijete pravé tlačidlo myši, môžete voľne meniť veľkosť okna.

Okno zatvoríte pomocou `Super + W` alebo `Super + Q` (a všetky okná zatvoríte pomocou `Ctrl + Alt + Delete`).

Môžete tiež prejsť na celú obrazovku pomocou `Super + F` alebo dokonca len na celú šírku (pri zachovaní hornej lišty) pomocou `Super + Alt + F`, alebo na celú obrazovku v rámci okna pomocou `Super + Ctrl + F` (vhodné pre YouTube!).

### Rozloženie dwindle vs. rolovacie rozloženie

Predvolené rozloženie Omarchy sa nazýva dwindle. Všetky okná, ktoré otvoríte na jednom pracovnom priestore, udržiava stále viditeľné, aj keď ich na to musí zmenšiť.

 ![navigation-dwindle-layout](images/navigation-dwindle-layout.webp)

Ale môžete si tiež zvoliť, že pracovný priestor zmeníte na rolovacie rozloženie, kde sú okná zoradené vedľa seba až za viditeľný okraj displeja. Alebo z neho môžete urobiť plávajúci priestor, kde sa okná voľne prekrývajú a umiestňujete si ich sami.

Stlačením `Super + L` sa jeden pracovný priestor zmení na plávajúci, ďalším stlačením na rolovací a tretím stlačením sa vráti na dwindle. `Super + Alt + L` prechádza nimi opačným smerom. Okno, ktoré je plávajúce tak či tak — také, ktoré ste vysunuli pomocou `Super + T`, alebo aplikácia, ktorá sa vždy otvára ako plávajúca — zostane plávajúce, aj keď sa pracovný priestor vráti k dlaždiciam. Horná lišta označuje pracovný priestor, na ktorom ste, jeho rozložením: štvorcom pre dwindle, trojuholníkom pre plávajúce a kruhom pre rolovacie. Kliknutím na túto značku sa rozloženie tiež cyklicky mení a robí to aj kláves displeja na notebookoch, ktoré ho majú.

 ![navigation-scrolling-layout](images/navigation-scrolling-layout.webp)

Výber platí pre každý pracovný priestor osobitne a zachováva sa. Takže pracovný priestor 1 si môžete nechať na dwindle na prehliadanie a pracovný priestor 2 na rolovacom rozložení na kód a po reštarte sa vrátia presne tak.

Ak chcete rolovacie rozloženie používať ako predvolené, môžete to nastaviť v `~/.config/hypr/looknfeel.lua`:

```lua
hl.config({
  general = {
    layout = "scrolling",
  },
})
```

### Plávajúce pracovné priestory

Plávajúci pracovný priestor funguje ako tradičná pracovná plocha: okná sa prekrývajú a sami si ich presúvate a meníte ich veľkosť. Každé okno dostane titulkovú lištu vo farbách vašej témy s tlačidlami na minimalizáciu, maximalizáciu, prepnutie do dlaždíc a zatvorenie. `Super + M` minimalizuje aj zamerané okno. Minimalizované okno čaká v doku; kliknite na jeho aplikáciu, aby ste ho priniesli späť. Kliknite na okno, aby ste ho priniesli do popredia. Veľkosť mu zmeníte z ľubovoľného okraja alebo rohu. Dvojitým kliknutím na titulkovú lištu okno maximalizujete pri zachovaní hornej lišty na dohľad a ďalším dvojitým kliknutím mu vrátite jeho starú veľkosť. Chrome a ostatné prehliadače založené na Chromium dostanú rovnakú titulkovú lištu, pretože Omarchy ich nastavuje tak, aby používali systémovú titulkovú lištu. Prehliadač, ktorý ste prepli späť na jeho vlastný rám, titulkovú lištu vynechá a namiesto nej použije vlastné záhlavie; `Super + Alt + F` ho maximalizuje a `Super + M` ho minimalizuje.

Každý pracovný priestor má dok s vašimi pripnutými aplikáciami, všetkým, čo práve beží, a mriežkou všetkých aplikácií za tlačidlom aplikácií, ktorú otvára aj `Super + Alt + Space` a _Apps_ v ponuke Omarchy. Kliknite pravým tlačidlom na aplikáciu v mriežke alebo stlačte `Delete`, ak ju chcete odinštalovať. Kliknite na aplikáciu, aby ste ju otvorili alebo priniesli jej okno do popredia; ďalším kliknutím cyklicky prechádzate jej oknami. Files prinesie späť iba okno z pracovného priestoru, na ktorom ste, inak otvorí nové, a Terminal a Agent vždy spustia ďalšie, hoci minimalizované okno sa vráti ako prvé. Kliknutie stredným tlačidlom otvorí nové okno. Potiahnutím ikony pozdĺž doku ju presuniete; potiahnutím bežiacej aplikácie medzi ostatné ju tam ponecháte. Kliknite pravým tlačidlom, ak chcete aplikáciu ponechať v doku, vybrať ju odtiaľ alebo ju ukončiť. Dok zostáva vonku, kým je pracovný priestor prázdny, a keď už má pracovný priestor okno, skryje sa, kým ukazovateľ nedosiahne jeho okraj. Okno na celú obrazovku ho skryje úplne. Potiahnutím tlačidla aplikácií k inému okraju obrazovky tam dok presuniete. Kliknite naň pravým tlačidlom pre _Position_, kde vyberiete okraj, _Layout_, kde nastavíte predvolené rozloženie tak, ako to robí _Appearance > Workspace Layout_, a _Visibility_, kde dok necháte vždy zapnutý, necháte ho skryť prvou aplikáciou alebo ho necháte vždy skrytý. `omarchy dock visibility always` to nastaví z terminálu. Ikony stoja na prázdnom pracovnom priestore bez podkladu a na sklenej poličke, ktorá rozmaže všetko za nimi, keď už má pracovný priestor okno; _Background_ v tej istej ponuke ich namiesto toho ponechá vždy _Glassy_ alebo _Clear_, tak ako to robia _Appearance > Dock > Dock Background_ a `omarchy dock background glassy`. Pozícia je aj pod _Appearance > Dock > Dock Position_ a `omarchy dock position left` ju nastaví z terminálu. Aplikácie, ktoré máte v doku, sú vyblednuté, kým nebežia. Ak chcete dok vypnúť, použite _Appearance > Dock > Dock Visibility > Disable Dock_ alebo `omarchy dock visibility off`.

Nové pracovné priestory a všetky, ktorým ste pomocou `Super + L` nedali vlastné rozloženie, používajú predvolené rozloženie. Zmena predvoleného rozloženia prestaví naň každý pracovný priestor bez okien, zatiaľ čo priestor s oknami si ponechá rozloženie, ktoré má. Okno minimalizované do doku sa stále počíta ako okno na pracovnom priestore, ktorý opustilo. Vyberiete ho pod _Appearance > Workspace Layout_: Tiling, Floating alebo Scrolling. `omarchy hyprland workspace layout default scrolling` to nastaví z terminálu.

### Zoskupovanie okien

Okná môžete zoskupiť pomocou `Super + G`. Keď už ste v skupine, každé okno, ktoré spustíte, kým je aktívna, bude patriť do skupiny. Medzi týmito zoskupenými oknami sa môžete pohybovať pomocou `Super + Ctrl + Arrow Left/Right` alebo `Super + Alt + 1/2/3/4`, čím prejdete priamo na zoskupené okná v poradí.

Okno môžete zo zoskupenia presunúť von pomocou `Super + Alt + G` alebo celú skupinu rozobrať ďalším stlačením `Super + G`. A nakoniec môžete okná mimo skupiny presunúť do nej pomocou `Super + Alt + Arrows`.

### Vysúvanie okien

Okno môžete vysunúť z jeho priradenia k pracovnému priestoru pomocou `Super + O`. Tým ho pripnete ako plávajúce okno, ktoré vás nasleduje na každý pracovný priestor, na ktorý prejdete. Skvelé pre prehrávače videa a podobne.

 ![navigation-popped-window](images/navigation-popped-window.webp)

### Pracovný priestor scratchpad

Existuje špeciálny pracovný priestor scratchpad v plnej veľkosti, ktorý prekrýva pracovný priestor, na ktorom práve ste. K tomu, čo je na ňom, sa dostanete pomocou `Super + S` a okná tam umiestnite pomocou `Super + Alt + S`.

Dobre funguje pre ovládacie prvky alebo terminál, s ktorým chcete rýchlo pracovať bez opustenia aktuálneho pracovného priestoru.

### Konzola Quake

Nakoniec je tu konzola Quake v polovičnej výške, ktorá sa vysunie ponad pracovný priestor, na ktorom práve ste. Prepnete ju pomocou `Super + the key above Tab` (grave na rozloženiach US) a okno tam umiestnite pomocou `Super + Shift + the key above Tab`.

Pri prvom otvorení spustí vášho predvoleného agenta alebo vás požiada, aby ste si jedného vybrali, ak ste si ešte žiadneho nezvolili. Kým konzola obsahuje jediné okno, vysunie sa ako vycentrovaný panel namiesto toho, aby zaberala celú obrazovku. Dajte na ňu druhú aplikáciu a vráti sa do plnej šírky, aby mali obe miesto sedieť vedľa seba.

Ak chcete okno presunúť preč zo scratchpadu alebo z konzoly, pošlite ho priamo na iný pracovný priestor napríklad pomocou `Super + Shift + 1`.

### Treba si na to trochu zvyknúť!

Chvíľu trvá, kým si na takúto navigáciu po pracovnej ploche zvyknete, ale keď sa vám to podarí, bude ťažké vrátiť sa k tradičnému používaniu pracovnej plochy ovládanej myšou!
