# Navigace

Vše v Omarchy se děje přes klávesnici — _ÚPLNĚ VŠE!_ Když se systém poprvé spustí, doslova neuděláte nic jen myší. Ale můžete stisknout `Super + Space` a zobrazit Omarchy Menu a odtud můžete dělat skoro všechno.

Ale nabídka Omarchy ani není zamýšlena jako hlavní způsob ovládání systému po většinu času. Můžeme to zvládnout rychleji! Všechny nejdůležitější aplikace jsou vázány přímo na jednotlivé klávesové zkratky. Terminál spustíte pomocí `Super + Return` a prohlížeč pomocí `Super + Shift + Return`. Zkuste jedno po druhém a uvidíte kouzlo dlaždicového uspořádání Hyprland v akci:

 ![navigation-browser-terminal](images/navigation-browser-terminal.webp)

Pak můžete stisknout `Super + J` a naskládat je na sebe místo vedle sebe:

 ![navigation-stacked](images/navigation-stacked.webp)

Stiskněte `Super + J` znovu a vrátí se do pozic vedle sebe. Pak zkuste `Super + Shift + Arrow Right`, když jste v prohlížeči, a prohoďte okna.

Nyní zkuste `Super + Shift + T` a spusťte monitor aktivity Activity. Ten se objeví jako plovoucí okno, s titulkovým pruhem, za který ho můžete přetáhnout, a tlačítky pro minimalizaci, maximalizaci, dlaždicové uspořádání a zavření. Každé plovoucí okno jeden dostane, ať je kdekoli. Můžete ho uspořádat do dlaždic pomocí jeho tlačítka pro dlaždice nebo `Super + T` (a stisknout to znovu, aby opět plovalo, protože dlaždicově uspořádané okno nemá titulkový pruh). Nyní stiskněte `Super + Shift + F` a otevřete správce souborů. Budete mít přehledné čtyřsměrné uspořádání:

 ![navigation-fourway-tiling](images/navigation-fourway-tiling.webp)

Mezi okny, která chcete mít aktivní, se pohybujete pomocí `Super + Arrow`. Tím přepnete fokus a přesunete kurzor do středu nové aplikace. Na okraji obrazovky pokračuje na monitor na dané straně.

Když stisknete `Super + Shift + 2`, přesunete aktuálně zaměřenou aplikaci na druhou pracovní plochu. `Super + Shift + 1` ji přesune zpět. (A `Super + Shift + Alt + 2` přesune aktuálně zaměřenou aplikaci na druhou pracovní plochu, aniž by na ni přepnulo).

Když máte více než jeden monitor, každý monitor má své vlastní pracovní plochy 1 až 10. `Super + 2` přejde na druhou pracovní plochu monitoru, na kterém jste, a horní lišta každého monitoru ukazuje jeho vlastní pracovní plochy a tu, kterou zobrazuje. `Super + Tab` prochází pracovní plochy na monitoru, na kterém jste. `Super + Shift + Ctrl + Arrows` přesune okno, na kterém jste, na monitor v daném směru, na pracovní plochu, kterou zobrazuje, a `Super + Shift + Alt + Arrows` přesune pracovní plochu, na které jste, na monitor v daném směru, kde získá stejné číslo, pokud je volné. Monitor si své pracovní plochy zachová, když ho odpojíte: připojí se k jiné obrazovce, očíslované po těch, které už má, a když se monitor vrátí, vrátí se pod svými starými čísly.

Když podržíte `Super` a myší kliknete na okno, budete moci změnit uspořádání, kde sedí. Když podržíte `Super` a použijete pravé tlačítko myši, můžete okno libovolně měnit jeho velikost.

Okno zavřete pomocí `Super + W` nebo `Super + Q` (a všechna okna zavřete pomocí `Ctrl + Alt + Delete`).

Můžete také přejít na celou obrazovku pomocí `Super + F` nebo dokonce jen na celou šířku (se zachováním horní lišty) pomocí `Super + Alt + F` nebo na celou obrazovku uvnitř okna pomocí `Super + Ctrl + F` (skvělé pro YouTube!).

### Rozložení dwindle vs. scrolling

Výchozí rozložení Omarchy se nazývá dwindle. Udržuje všechna okna, která otevřete na jediné pracovní ploše, vždy viditelná, i když je musí zmenšit.

 ![navigation-dwindle-layout](images/navigation-dwindle-layout.webp)

Ale můžete se také rozhodnout změnit pracovní plochu na rozložení scrolling, kde jsou okna seřazena vedle sebe, za viditelným okrajem displeje. Nebo z ní můžete udělat plovoucí, kde se okna volně překrývají a umisťujete je sami.

Stisknutím `Super + L` se jedna pracovní plocha změní na plovoucí, dalším stisknutím se změní na scrolling a třetím stisknutím se vrátí na dwindle. `Super + Alt + L` jimi prochází opačným směrem. Okno, které stejně plave — okno, které jste vysunuli pomocí `Super + T`, nebo aplikace, která se vždy otevírá jako plovoucí — zůstane plovoucí, když se pracovní plocha vrátí k dlaždicovému uspořádání. Horní lišta označuje pracovní plochu, na které jste, jejím rozložením: čtverec pro dwindle, trojúhelník pro plovoucí a kruh pro scrolling. Kliknutí na tuto značku také cykluje rozložení a stejně tak klávesa displeje na laptopech, které ji mají.

 ![navigation-scrolling-layout](images/navigation-scrolling-layout.webp)

Volba je pro každou pracovní plochu zvlášť a zachovává se. Takže můžete mít pracovní plochu 1 na dwindle pro prohlížení a pracovní plochu 2 na scrolling pro kód a po restartu se vrátí právě tak.

Pokud si přejete používat rozložení scrolling jako výchozí, můžete to nastavit v `~/.config/hypr/looknfeel.lua`:

```lua
hl.config({
  general = {
    layout = "scrolling",
  },
})
```

### Plovoucí pracovní plochy

Plovoucí pracovní plocha funguje jako tradiční desktop: okna se překrývají a sami je přesouváte a měníte jejich velikost. Každé okno dostane titulkový pruh v barvách vašeho motivu, s tlačítky pro minimalizaci, maximalizaci, dlaždicové uspořádání a zavření. `Super + M` také minimalizuje zaměřené okno. Minimalizované okno čeká v docku; kliknutím na jeho aplikaci ho přivedete zpět. Kliknutím na okno ho přenesete do popředí. Jeho velikost můžete měnit z libovolného okraje nebo rohu. Dvojklikem na titulkový pruh maximalizujete okno a přitom necháte horní lištu na očích a znovu získáte zpět jeho starou velikost. Chrome a další prohlížeče založené na Chromium, Disks a Document Viewer titulkový pruh přeskočí a místo něj použijí vlastní hlavičku; `Super + Alt + F` je maximalizuje a `Super + M` je minimalizuje.

Každá pracovní plocha má dock s vašimi připnutými aplikacemi, vším, co právě běží, a mřížkou všech aplikací za tlačítkem aplikací, kterou otevírá také `Super + Alt + Space` a _Apps_ v nabídce Omarchy. Kliknutím pravým tlačítkem na aplikaci v mřížce, nebo stisknutím `Delete`, ji odinstalujete. Kliknutím na aplikaci ji otevřete, nebo přenesete její okno do popředí; dalším kliknutím procházíte její okna. Files vrátí pouze okno z pracovní plochy, na které jste, a jinak otevře nové, a Terminal a Agent vždy spustí další, i když se nejprve vrátí minimalizované okno. Kliknutí prostředním tlačítkem otevře nové okno. Přetažením ikony podél docku ji přesunete; přetažením běžící aplikace mezi ostatní ji tam ponecháte. Kliknutím pravým tlačítkem můžete aplikaci v docku ponechat, odebrat ji z něj, nebo ji ukončit. Dock zůstává zobrazený, dokud je pracovní plocha prázdná, a jakmile má pracovní plocha okno, skryje se, dokud ukazatel nedojede k jejímu okraji. Okno na celou obrazovku ho skryje úplně. Přetažením tlačítka aplikací k jinému okraji obrazovky tam dock přesunete. Kliknutím pravým tlačítkem na něj otevřete _Position_ pro výběr okraje, _Layout_ pro nastavení výchozího rozložení stejně jako v _Appearance > Workspace Layout_, a _Visibility_, abyste dock nechali vždy zapnutý, nechali ho první aplikací skrýt, nebo ho nechali vždy skrytý. `omarchy dock visibility always` to nastaví z terminálu. Ikony stojí na prázdné pracovní ploše holé a na skleněné poličce, která rozmaže vše za nimi, jakmile má pracovní plocha okno; _Background_ ve stejné nabídce je místo toho nechá vždy _Glassy_ nebo _Clear_, stejně jako _Appearance > Dock > Dock Background_ a `omarchy dock background glassy`. Pozice je také pod _Appearance > Dock > Dock Position_ a `omarchy dock position left` ji nastaví z terminálu. Aplikace, které si v docku ponecháte, jsou vybledlé, když neběží. Chcete-li dock vypnout, použijte _Appearance > Dock > Dock Visibility > Disable Dock_ nebo `omarchy dock visibility off`.

Nové pracovní plochy a jakékoli, kterým jste nedali vlastní rozložení pomocí `Super + L`, používají výchozí rozložení. Změna výchozího rozložení obnoví na něj každou pracovní plochu bez oken, zatímco ta s okny si zachová rozložení, které má. Okno minimalizované do docku se stále počítá jako okno na pracovní ploše, kterou opustilo. Vyberte ho pod _Appearance > Workspace Layout_: Tiling, Floating, nebo Scrolling. `omarchy hyprland workspace layout default scrolling` to nastaví z terminálu.

### Seskupování oken

Okna lze seskupit pomocí `Super + G`. Jakmile jste ve skupině, každé okno, které spustíte, když je aktivní, bude patřit do skupiny. Mezi těmito seskupenými okny se můžete pohybovat pomocí `Super + Ctrl + Arrow Left/Right` nebo `Super + Alt + 1/2/3/4` a přejít přímo na seskupená okna v pořadí.

Okno můžete ze seskupení přesunout ven pomocí `Super + Alt + G` nebo rozebrat celou skupinu opětovným stisknutím `Super + G`. Nakonec můžete okna mimo skupinu přesunout do ní pomocí `Super + Alt + Arrows`.

### Vysouvání oken

Okno můžete vysunout z jeho přiřazení pracovní ploše pomocí `Super + O`. Tím ho připnete jako plovoucí okno, které vás následuje na jakoukoli pracovní plochu, na kterou přejdete. Skvělé pro přehrávače videa a podobně.

 ![navigation-popped-window](images/navigation-popped-window.webp)

### Pracovní plocha scratchpad

Existuje speciální pracovní plocha scratchpad v plné velikosti, která překrývá jakoukoli pracovní plochu, na které právě jste. K tomu, co je na ní, se dostanete pomocí `Super + S` a okna tam umisťujete pomocí `Super + Alt + S`.

Dobře funguje pro ovládací prvky nebo terminál, se kterými chcete rychle interagovat, aniž byste opustili aktuální pracovní plochu.

### Konzole Quake

Nakonec je tu konzole Quake v poloviční výšce, která se vysune přes jakoukoli pracovní plochu, na které právě jste. Přepnete ji pomocí `Super + the key above Tab` (grave na amerických rozloženích) a okno tam umístíte pomocí `Super + Shift + the key above Tab`.

Když se poprvé otevře, spustí vašeho výchozího agenta, nebo vás požádá, abyste si jednoho vybrali, pokud jste si ještě žádného nevybrali. Zatímco konzole obsahuje jediné okno, vysune se jako vycentrovaný panel, místo aby se táhla přes obrazovku. Umístěte na ni druhou aplikaci a vrátí se do plné šířky, aby ty dvě měly místo sedět vedle sebe.

Chcete-li okno přesunout buď ze scratchpadu, nebo z konzole, pošlete ho přímo na jinou pracovní plochu pomocí něčeho jako `Super + Shift + 1`.

### Chce to trochu cviku!

Chvíli trvá, než si zvyknete na navigaci po desktopu tímto způsobem, ale jakmile to zvládnete, bude těžké vrátit se k tradičnímu zážitku z desktopu ovládaného myší!
