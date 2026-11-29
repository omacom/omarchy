# Navigácia

Všetko v Omarchy sa deje cez klávesnicu — _VŠETKO!_ Keď sa systém prvýkrát spustí, doslova nič neurobíte len myšou. Stlačením `Super + Space` však môžete zobraziť Omarchy Menu a odtiaľ môžete urobiť takmer všetko.

Omarchy menu však väčšinou ani nemá byť hlavným spôsobom ovládania systému. Dokážeme to ešte rýchlejšie! Všetky najdôležitejšie aplikácie sú viazané priamo na jednotlivé klávesové skratky. Terminál spustíte pomocou `Super + Return` a prehliadač pomocou `Super + Shift + Return`. Skúste urobiť jedno po druhom a uvidíte kúzlo dlaždicového usporiadania v Hyprland v akcii:

 ![navigation-browser-terminal](images/navigation-browser-terminal.webp)

Potom môžete stlačiť `Super + J`, aby ste ich naskladali na seba namiesto vedľa seba:

 ![navigation-stacked](images/navigation-stacked.webp)

Opätovným stlačením `Super + J` ich vrátite do pozícií vedľa seba. Potom skúste `Super + Shift + Arrow Right` v prehliadači, aby ste okná vymenili.

Teraz skúste `Super + Shift + T` na spustenie monitora aktivity. Zobrazí sa ako plávajúce okno s titulkovým pruhom, za ktorý ho môžete ťahať, a s tlačidlami na minimalizáciu, maximalizáciu, dlaždicové usporiadanie a zatvorenie. Každé plávajúce okno jeden dostane, nech je kdekoľvek. Môžete ho usporiadať ako dlaždicu pomocou jeho tlačidla na dlaždicové usporiadanie alebo `Super + T` (a opätovným stlačením ho znova premeníte na plávajúce, keďže dlaždicové okno nemá titulkový pruh). Teraz stlačte `Super + Shift + F` na otvorenie správcu súborov. Budete mať pekné štvorcestné usporiadanie:

 ![navigation-fourway-tiling](images/navigation-fourway-tiling.webp)

Medzi oknami, ktoré chcete mať aktívne, sa pohybujete pomocou `Super + Arrow`. Tým sa prepne zameranie a kurzor sa presunie do stredu novej aplikácie. Na okraji obrazovky pokračuje na monitor na tej strane.

Ak stlačíte `Super + Shift + 2`, presuniete aktuálne zameranú aplikáciu na druhú pracovnú plochu. `Super + Shift + 1` ju presunie späť. (A `Super + Shift + Alt + 2` presunie aktuálne zameranú aplikáciu na druhú pracovnú plochu bez prepnutia na ňu).

Pri viacerých monitoroch má každý monitor svoje vlastné pracovné plochy 1 až 10. `Super + 2` prejde na druhú pracovnú plochu monitora, na ktorom sa nachádzate, a horná lišta každého monitora zobrazuje jeho vlastné pracovné plochy a tú, ktorú zobrazuje. `Super + Tab` cykluje cez pracovné plochy na monitore, na ktorom sa nachádzate. `Super + Shift + Ctrl + Arrows` presunie okno, na ktorom sa nachádzate, na monitor v danom smere, na pracovnú plochu, ktorú zobrazuje, a `Super + Shift + Alt + Arrows` presunie pracovnú plochu, na ktorej sa nachádzate, na monitor v danom smere, kde prevezme rovnaké číslo, ak je voľné. Monitor si svoje pracovné plochy ponechá, keď ho odpojíte: pripoja sa k inej obrazovke, očíslované za tými, ktoré už má, a keď sa monitor vráti, vrátia sa pod svoje staré čísla.

Ak podržíte `Super` a myšou kliknete na okno, budete môcť presunúť miesto, kde sedí. Ak podržíte `Super` a použijete pravé tlačidlo myši, môžete okno voľne meniť jeho veľkosť.

Okno zatvoríte pomocou `Super + W` alebo `Super + Q` (a všetky okná zatvoríte pomocou `Ctrl + Alt + Delete`).

Môžete tiež prejsť na celú obrazovku pomocou `Super + F`, alebo dokonca len na celú šírku (pri zachovaní hornej lišty) pomocou `Super + Alt + F`, alebo na celú obrazovku v rámci okna pomocou `Super + Ctrl + F` (skvelé pre YouTube!).

### Dwindle vs. posúvacie usporiadanie

Predvolené usporiadanie v Omarchy sa volá dwindle. Všetky okná, ktoré otvoríte na jednej pracovnej ploche, zostávajú neustále viditeľné, aj keď ich musí zmenšiť.

 ![navigation-dwindle-layout](images/navigation-dwindle-layout.webp)

Môžete sa však tiež rozhodnúť zmeniť pracovnú plochu na posúvacie usporiadanie, v ktorom sú okná zoradené vedľa seba až za viditeľný okraj displeja. Alebo z nej môžete urobiť plávajúcu, v ktorej sa okná voľne prekrývajú a umiestňujete ich sami.

Stlačením `Super + L` sa jedna pracovná plocha zmení na plávajúcu, opätovným stlačením sa zmení na posúvaciu a tretím stlačením sa vráti na dwindle. `Super + Alt + L` ich prechádza opačným smerom. Okno, ktoré aj tak pláva — také, ktoré ste vyňali pomocou `Super + T`, alebo aplikácia, ktorá sa vždy otvára ako plávajúca — zostane plávajúce, keď sa pracovná plocha vráti k dlaždicovému usporiadaniu. Horná lišta označuje pracovnú plochu, na ktorej sa nachádzate, jej usporiadaním: štvorcom pre dwindle, trojuholníkom pre plávajúce a kruhom pre posúvacie. Kliknutím na túto značku sa usporiadanie tiež prepína, rovnako ako klávesom displeja na notebookoch, ktoré ho majú.

 ![navigation-scrolling-layout](images/navigation-scrolling-layout.webp)

Voľba je určená pre každú pracovnú plochu a zostáva zachovaná. Môžete si teda nechať pracovnú plochu 1 na dwindle na prehliadanie a pracovnú plochu 2 na posúvacom usporiadaní na kód a po reštarte sa vrátia rovnako.

Ak chcete ako predvolené používať posúvacie usporiadanie, môžete to nastaviť v `~/.config/hypr/looknfeel.lua`:

```lua
hl.config({
  general = {
    layout = "scrolling",
  },
})
```

### Plávajúce pracovné plochy

Plávajúca pracovná plocha funguje ako tradičná pracovná plocha: okná sa prekrývajú a presúvate a meníte ich veľkosť sami. Každé okno dostane titulkový pruh vo farbách vašej témy s tlačidlami na minimalizáciu, maximalizáciu, dlaždicové usporiadanie a zatvorenie. `Super + M` tiež minimalizuje zamerané okno. Minimalizované okno čaká v doku; kliknite na jeho aplikáciu, aby ste ho priniesli späť. Kliknite na okno, aby ste ho priniesli dopredu. Jeho veľkosť meníte z ktoréhokoľvek okraja alebo rohu. Dvojitým kliknutím na titulkový pruh maximalizujete okno pri zachovaní viditeľnej hornej lišty a opätovným dvojitým kliknutím získate späť jeho starú veľkosť. Chrome a iné prehliadače založené na Chromium, Disks a Document Viewer titulkový pruh vynechávajú a namiesto toho používajú vlastné záhlavie; `Super + Alt + F` ich maximalizuje a `Super + M` ich minimalizuje.

Každá pracovná plocha má dok s vašimi pripnutými aplikáciami, všetkým, čo je spustené, a mriežkou každej aplikácie za tlačidlom aplikácií, ktoré otvára aj `Super + Alt + Space` a _Apps_ v Omarchy menu. Kliknite pravým tlačidlom myši na aplikáciu v mriežke alebo stlačte `Delete`, ak ju chcete odinštalovať. Kliknite na aplikáciu, ak ju chcete otvoriť alebo priniesť jej okno dopredu; opätovným kliknutím budete cyklovať cez jej okná. Files prináša späť len okno z pracovnej plochy, na ktorej sa nachádzate, a inak otvára nové, a Terminal a Agent vždy spúšťajú ďalšie, hoci minimalizované okno sa vráti ako prvé. Kliknutie stredným tlačidlom otvára nové okno. Ikony presúvajte po doku potiahnutím; potiahnutím spustenej aplikácie medzi ostatné ju tam ponecháte. Kliknutím pravým tlačidlom myši aplikáciu ponecháte v doku, odstránite ju z neho alebo ju ukončíte. Dok zostáva viditeľný, kým je pracovná plocha prázdna, a keď už má pracovná plocha okno, skryje sa, kým ukazovateľ nedosiahne jej okraj. Okno na celú obrazovku ho úplne skryje. Potiahnite tlačidlo aplikácií k inému okraju obrazovky, ak chcete dok presunúť tam. Kliknite naň pravým tlačidlom myši a vyberte _Position_, ak chcete vybrať okraj, _Layout_, ak chcete nastaviť predvolené usporiadanie tak, ako to robí _Appearance > Workspace Layout_, a _Visibility_, ak chcete dok nechať vždy zapnutý, nechať ho skryť po prvej aplikácii alebo ho nechať vždy skrytý. `omarchy dock visibility always` to nastaví z terminálu. Pozícia je tiež v časti _Appearance > Dock > Dock Position_ a `omarchy dock position left` ju nastaví z terminálu. Aplikácie, ktoré máte v doku, sú vyblednuté, keď nie sú spustené. Ak chcete dok ponechať len na plávajúcich pracovných plochách, použite _Appearance > Dock > Dock Only on Floating_ alebo `omarchy dock tiling off`.

Nové pracovné plochy a všetky, ktorým ste pomocou `Super + L` neurčili vlastné usporiadanie, používajú predvolené usporiadanie. Zmena predvoleného usporiadania obnoví všetky pracovné plochy bez okien na toto usporiadanie, zatiaľ čo plocha s oknami si ponechá usporiadanie, ktoré má. Okno minimalizované do doku sa stále počíta ako okno na pracovnej ploche, z ktorej odišlo. Vyberte ho v časti _Appearance > Workspace Layout_: Tiling, Floating alebo Scrolling. `omarchy hyprland workspace layout default scrolling` to nastaví z terminálu.

### Zoskupovanie okien

Okná možno zoskupiť pomocou `Super + G`. Keď ste v skupine, každé okno, ktoré spustíte, kým je skupina aktívna, bude patriť do skupiny. Medzi týmito zoskupenými oknami sa môžete presúvať pomocou `Super + Ctrl + Arrow Left/Right` alebo `Super + Alt + 1/2/3/4`, ak chcete prejsť priamo na zoskupené okná v poradí.

Okno môžete zo zoskupenia presunúť pomocou `Super + Alt + G` alebo celú skupinu rozobrať opätovným stlačením `Super + G`. Nakoniec môžete okná mimo skupiny presunúť do nej pomocou `Super + Alt + Arrows`.

### Vynímanie okien

Pomocou `Super + O` môžete okno vyňať z jeho priradenia k pracovnej ploche. Tým ho pripnete ako plávajúce okno, ktoré vás nasleduje na ktorúkoľvek pracovnú plochu, na ktorú prejdete. Skvelé pre prehrávače videa a podobne.

 ![navigation-popped-window](images/navigation-popped-window.webp)

### Pracovná plocha scratchpad

Existuje špeciálna pracovná plocha scratchpad v plnej veľkosti, ktorá prekrýva ktorúkoľvek pracovnú plochu, na ktorej sa práve nachádzate. K tomu, čo je na nej, sa dostanete pomocou `Super + S` a okná tam umiestňujete pomocou `Super + Alt + S`.

Dobre sa hodí na ovládacie prvky alebo terminál, s ktorým chcete rýchlo pracovať bez opustenia aktuálnej pracovnej plochy.

### Konzola Quake

Napokon je tu konzola Quake s polovičnou výškou, ktorá sa vysúva cez ktorúkoľvek pracovnú plochu, na ktorej sa práve nachádzate. Prepínate ju pomocou `Super + the key above Tab` (na rozloženiach US grave) a okno tam umiestnite pomocou `Super + Shift + the key above Tab`.

Pri prvom otvorení spustí vášho predvoleného agenta, alebo vás požiada, aby ste si jedného vybrali, ak ste si ešte žiadneho nevybrali. Kým je v konzole jediné okno, vysúva sa ako panel na stred namiesto toho, aby zaberala celú šírku obrazovky. Umiestnite na ňu druhú aplikáciu a vráti sa do plnej šírky, aby mali obe miesto vedľa seba.

Ak chcete okno presunúť z plochy scratchpad alebo z konzoly, pošlite ho priamo na inú pracovnú plochu napríklad pomocou `Super + Shift + 1`.

### Chce to trochu zvyku!

Chvíľu trvá, kým si na takúto navigáciu pracovnej plochy zvyknete, ale keď sa vám to podarí, bude ťažké vrátiť sa k tradičnému zážitku z pracovnej plochy ovládanej myšou!
