# Navigácia

Všetko v Omarchy sa deje cez klávesnicu — _VŠETKO!_ Keď sa systém prvýkrát spustí, myšou samotnou doslova nič neurobíte. Môžete však stlačiť `Super + Space`, čím zobrazíte Omarchy Menu, a odtiaľ môžete urobiť takmer všetko.

Ale Omarchy menu ani väčšinu času nemá byť hlavným spôsobom ovládania systému. Vieme to aj rýchlejšie! Všetky najdôležitejšie aplikácie sú naviazané priamo na jednotlivé klávesové skratky. Terminál spustíte pomocou `Super + Return` a prehliadač pomocou `Super + Shift + Return`. Skúste urobiť jedno po druhom a uvidíte kúzlo dlaždicového usporiadania Hyprland v akcii:

 ![navigation-browser-terminal](images/navigation-browser-terminal.webp)

Potom môžete stlačiť `Super + J`, aby ste ich uložili na seba namiesto vedľa seba:

 ![navigation-stacked](images/navigation-stacked.webp)

Znova stlačte `Super + J`, aby ste ich vrátili do pozícií vedľa seba. Potom v prehliadači skúste `Super + Shift + Arrow Right`, aby ste vymenili okná.

Teraz skúste `Super + Shift + T` na spustenie Activity monitor. Zobrazí sa ako plávajúce okno s titulným pruhom, za ktorý ho môžete ťahať, a s tlačidlami na minimalizáciu, maximalizáciu a zatvorenie. Každé plávajúce okno jeden dostane, kdekoľvek sa nachádza. Môžete ho zaradiť do dlaždicového usporiadania pomocou `Super + T` (a opätovným stlačením ho znova premeníte na plávajúce). Teraz stlačte `Super + Shift + F` na otvorenie správcu súborov. Budete mať pekné usporiadanie do štyroch častí:

 ![navigation-fourway-tiling](images/navigation-fourway-tiling.webp)

Medzi oknami, ktoré chcete mať aktívne, prechádzate pomocou `Super + Arrow`. Tým sa prepne zameranie a kurzor sa presunie do stredu novej aplikácie. Na okraji obrazovky pokračuje na monitor na danej strane.

Ak stlačíte `Super + Shift + 2`, presuniete aktuálne zameranú aplikáciu na druhý pracovný priestor. `Super + Shift + 1` ju presunie späť. (A `Super + Shift + Alt + 2` presunie aktuálne zameranú aplikáciu na druhý pracovný priestor bez prepnutia naň).

Pri viac ako jednom monitore má každý monitor svoje vlastné pracovné priestory 1 až 10. `Super + 2` prejde na druhý pracovný priestor monitora, na ktorom sa nachádzate, a horný panel každého monitora zobrazuje jeho vlastné pracovné priestory a ten, ktorý aktuálne zobrazuje. `Super + Tab` cykluje cez pracovné priestory na monitore, na ktorom sa nachádzate. `Super + Shift + Ctrl + Arrows` presunie okno, na ktorom ste, na monitor v danom smere, na pracovný priestor, ktorý zobrazuje, a `Super + Shift + Alt + Arrows` presunie pracovný priestor, na ktorom ste, na monitor v danom smere, kde prevezme rovnaké číslo, ak je voľné. Monitor si svoje pracovné priestory zachová, keď ho odpojíte: pripoja sa k pracovným priestorom inej obrazovky, očíslované až po tých, ktoré už má, a keď sa monitor vráti, vrátia sa pod svoje staré čísla.

Ak podržíte `Super` a myšou kliknete na okno, budete môcť zmeniť jeho umiestnenie. Ak podržíte `Super` a použijete pravé tlačidlo myši, môžete voľne meniť veľkosť okna.

Okno zatvoríte pomocou `Super + W` alebo `Super + Q` (a všetky okná zatvoríte pomocou `Ctrl + Alt + Delete`).

Môžete tiež prejsť na celú obrazovku pomocou `Super + F` alebo aj len na celú šírku (pri zachovaní horného panela) pomocou `Super + Alt + F` alebo na celú obrazovku v rámci okna pomocou `Super + Ctrl + F` (dobré pre YouTube!).

### Dwindle vs. posúvacie rozloženie

Predvolené rozloženie Omarchy sa nazýva dwindle. Všetky okná, ktoré otvoríte na jednom pracovnom priestore, zostávajú neustále viditeľné, aj keď ich musí zmenšiť.

 ![navigation-dwindle-layout](images/navigation-dwindle-layout.webp)

Môžete si však tiež zvoliť, že pracovný priestor premeníte na posúvacie rozloženie, kde sú okná zoradené vedľa seba až za viditeľný okraj displeja. Alebo z neho môžete urobiť plávajúci, kde sa okná voľne prekrývajú a umiestňujete ich sami.

Stlačením `Super + L` sa jednotlivý pracovný priestor stane plávajúcim, opätovným stlačením sa stane posúvacím a tretím stlačením sa vráti na dwindle. `Super + Alt + L` nimi prechádza opačným smerom. Okno, ktoré je aj tak plávajúce — také, ktoré ste vyňali pomocou `Super + T`, alebo aplikácia, ktorá sa vždy otvára ako plávajúca — zostane plávajúcim, keď sa pracovný priestor vráti k dlaždicovému usporiadaniu. Horný panel označuje pracovný priestor, na ktorom ste, jeho rozložením: štvorec pre dwindle, trojuholník pre plávajúce a kruh pre posúvacie. Kliknutie na túto značku rozloženie tiež cykluje, rovnako ako kláves displeja na laptopoch, ktoré ho majú.

 ![navigation-scrolling-layout](images/navigation-scrolling-layout.webp)

Voľba je pre každý pracovný priestor samostatná a zostáva zachovaná. Môžete si tak nechať pracovný priestor 1 na dwindle na prehliadanie a pracovný priestor 2 na posúvacom rozložení na kód a po reštarte sa vrátia v rovnakom stave.

Ak chcete posúvacie rozloženie používať ako predvolené, môžete to nastaviť v `~/.config/hypr/looknfeel.lua`:

```lua
hl.config({
  general = {
    layout = "scrolling",
  },
})
```

### Plávajúce pracovné priestory

Plávajúci pracovný priestor funguje ako tradičná pracovná plocha: okná sa prekrývajú a sami ich presúvate a meníte ich veľkosť. Každé okno dostane titulný pruh vo farbách vašej témy s tlačidlami na minimalizáciu, maximalizáciu a zatvorenie. `Super + M` minimalizuje aj zamerané okno. Minimalizované okno čaká v docku; kliknite na jeho aplikáciu, aby ste ho priniesli späť. Kliknite na okno, aby ste ho priniesli dopredu. Jeho veľkosť zmeníte z ktorejkoľvek hrany alebo rohu. Dvakrát kliknite na titulný pruh, aby ste okno maximalizovali pri zachovaní viditeľnosti horného panela, a znova, aby ste získali späť jeho starú veľkosť. Chrome a iné prehliadače založené na Chromium, Disks a Document Viewer titulný pruh vynechávajú a namiesto neho používajú vlastnú hlavičku; `Super + Alt + F` ich maximalizuje a `Super + M` ich minimalizuje.

Každý pracovný priestor má dock s vašimi pripnutými aplikáciami, všetkým, čo beží, a mriežkou každej aplikácie za tlačidlom aplikácií, ktoré otvára aj `Super + Alt + Space` a _Apps_ v Omarchy menu. Kliknite pravým tlačidlom na aplikáciu v mriežke alebo stlačte `Delete`, aby ste ju odinštalovali. Kliknite na aplikáciu, aby ste ju otvorili alebo priniesli jej okno dopredu; kliknite znova, aby ste cyklovali cez jej okná. Files prináša späť iba okno z pracovného priestoru, na ktorom ste, a inak otvára nové, a Terminal a Agent vždy spúšťajú ďalšie, hoci minimalizované okno sa vráti ako prvé. Kliknutie stredným tlačidlom otvorí nové okno. Potiahnite ikonu pozdĺž docku, aby ste ju presunuli; potiahnutie bežiacej aplikácie medzi ostatné ju tam zachová. Kliknite pravým tlačidlom, aby ste aplikáciu nechali v docku, vybrali ju z neho alebo ju ukončili. Dock zostáva vonku, kým je pracovný priestor prázdny, a keď už pracovný priestor má okno, skryje sa, kým ukazovateľ nedosiahne jeho okraj. Okno na celú obrazovku ho skryje úplne. Potiahnite tlačidlo aplikácií k inému okraju obrazovky, aby ste tam dock presunuli. Kliknite naň pravým tlačidlom pre _Position_, aby ste vybrali okraj, _Layout_, aby ste nastavili predvolené rozloženie tak, ako to robí _Appearance > Workspace Layout_, a _Visibility_, aby ste dock nechali vždy zapnutý, nechali ho skryť prvou aplikáciou alebo ho nechali vždy skrytý. `omarchy dock visibility always` to nastaví z terminálu. Pozícia je tiež pod _Appearance > Dock > Dock Position_ a `omarchy dock position left` ju nastaví z terminálu. Aplikácie, ktoré necháte v docku, sú vyblednuté, kým nebežia. Aby ste dock obmedzili iba na plávajúce pracovné priestory, použite _Appearance > Dock > Dock Only on Floating_ alebo `omarchy dock tiling off`.

Nové pracovné priestory a všetky, ktorým ste pomocou `Super + L` nedali vlastné rozloženie, používajú predvolené rozloženie. Zmena predvoleného rozloženia naň resetuje každý pracovný priestor bez okien, zatiaľ čo ten s oknami si zachová rozloženie, ktoré má. Okno minimalizované do docku sa stále počíta ako okno na pracovnom priestore, ktorý opustilo. Vyberte ho pod _Appearance > Workspace Layout_: Tiling, Floating alebo Scrolling. `omarchy hyprland workspace layout default scrolling` to nastaví z terminálu.

### Zoskupovanie okien

Okná môžete zoskupovať pomocou `Super + G`. Keď ste v skupine, každé okno, ktoré spustíte, kým je aktívna, bude patriť do skupiny. Medzi týmito zoskupenými oknami sa môžete pohybovať pomocou `Super + Ctrl + Arrow Left/Right` alebo `Super + Alt + 1/2/3/4`, aby ste prešli priamo na zoskupené okná v poradí.

Okno môžete zo zoskupenia presunúť von pomocou `Super + Alt + G` alebo celú skupinu rozobrať opätovným stlačením `Super + G`. Nakoniec môžete okná mimo skupiny presunúť do nej pomocou `Super + Alt + Arrows`.

### Vynímanie okien

Pomocou `Super + O` môžete okno vyňať z jeho priradenia k pracovnému priestoru. Tým ho pripnete ako plávajúce okno, ktoré vás nasleduje na ktorýkoľvek pracovný priestor, na ktorý prejdete. Skvelé pre prehrávače videa a podobne.

 ![navigation-popped-window](images/navigation-popped-window.webp)

### Pracovný priestor scratchpad

Existuje špeciálny pracovný priestor scratchpad v plnej veľkosti, ktorý prekrýva ktorýkoľvek pracovný priestor, na ktorom sa práve nachádzate. K tomu, čo je na ňom, sa dostanete pomocou `Super + S` a okná tam umiestňujete pomocou `Super + Alt + S`.

Dobre funguje pre ovládacie prvky alebo terminál, s ktorým chcete rýchlo interagovať bez opustenia aktuálneho pracovného priestoru.

### Konzola Quake

Nakoniec je tu konzola Quake s polovičnou výškou, ktorá sa vysunie cez ktorýkoľvek pracovný priestor, na ktorom sa práve nachádzate. Prepnete ju pomocou `Super + the key above Tab` (grave na rozloženiach US) a okno tam umiestnite pomocou `Super + Shift + the key above Tab`.

Pri prvom otvorení spustí vášho predvoleného agenta alebo vás požiada, aby ste si jedného vybrali, ak ste si ešte žiadneho nevybrali. Kým konzola obsahuje jediné okno, vysúva sa ako vycentrovaný panel namiesto toho, aby sa rozprestierala cez obrazovku. Dajte na ňu druhú aplikáciu a vráti sa na plnú šírku, takže obe majú priestor sedieť vedľa seba.

Ak chcete okno presunúť preč zo scratchpadu alebo z konzoly, pošlite ho priamo na iný pracovný priestor niečím ako `Super + Shift + 1`.

### Treba si na to trochu zvyknúť!

Chvíľu trvá, kým si zvyknete na takúto navigáciu pracovnej plochy, ale keď si zvyknete, bude ťažké vrátiť sa k tradičnej pracovnej ploche ovládanej myšou!
