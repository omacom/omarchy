# Navigace

Vše v Omarchy se děje přes klávesnici — _VŠECHNO!_ Když systém poprvé nastartuje, doslova nemůžete s pouhou myší udělat vůbec nic. Můžete ale stisknout `Super + Space` a zobrazit Omarchy Menu a odtud můžete dělat skoro všechno.

Ale Omarchy menu ani nemá být většinu času hlavním způsobem ovládání systému. Umíme to rychleji! Všechny nejdůležitější aplikace jsou vázané přímo na jednotlivé klávesové zkratky. Terminál spustíte pomocí `Super + Return` a prohlížeč pomocí `Super + Shift + Return`. Zkuste jedno po druhém a uvidíte kouzlo dlaždicového uspořádání Hyprlandu v akci:

 ![navigation-browser-terminal](images/navigation-browser-terminal.webp)

Pak můžete stisknout `Super + J` a naskládat je na sebe místo vedle sebe:

 ![navigation-stacked](images/navigation-stacked.webp)

Stiskněte `Super + J` znovu a vrátí se do pozic vedle sebe. Pak zkuste v prohlížeči `Super + Shift + Arrow Right` a okna se prohodí.

Teď zkuste `Super + Shift + T` a spusťte Activity monitor. Zobrazí se jako plovoucí okno s titulním pruhem, za který ho můžete táhnout, a s tlačítky pro minimalizaci, maximalizaci, dlaždicové uspořádání a zavření. Každé plovoucí okno jeden dostane, ať je kdekoli. Můžete ho uspořádat do dlaždic pomocí jeho tlačítka pro dlaždice nebo pomocí `Super + T` (a stisknutím znovu ho zase uděláte plovoucím, protože dlaždicové okno titulní pruh nemá). Teď stiskněte `Super + Shift + F` a otevřete správce souborů. Budete mít hezké uspořádání do čtyř:

 ![navigation-fourway-tiling](images/navigation-fourway-tiling.webp)

Mezi okny, která chcete mít aktivní, se pohybujete pomocí `Super + Arrow`. Tím se přepne zaměření a kurzor se přesune do středu nové aplikace. Na okraji obrazovky pokračuje na monitor na dané straně.

Pokud stisknete `Super + Shift + 2`, přesunete právě zaměřenou aplikaci na druhou pracovní plochu. `Super + Shift + 1` ji přesune zpět. (A `Super + Shift + Alt + 2` přesune právě zaměřenou aplikaci na druhou pracovní plochu, aniž na ni přepne).

Při použití více než jednoho monitoru má každý monitor své vlastní pracovní plochy 1 až 10. `Super + 2` přejde na druhou pracovní plochu monitoru, na kterém jste, a horní lišta každého monitoru ukazuje jeho vlastní pracovní plochy a tu, kterou zobrazuje. `Super + Tab` prochází pracovní plochy na monitoru, na kterém jste. `Super + Shift + Ctrl + Arrows` přesune okno, na kterém jste, na monitor v daném směru, na pracovní plochu, kterou zobrazuje, a `Super + Shift + Alt + Arrows` přesune pracovní plochu, na které jste, na monitor v daném směru, kde převezme stejné číslo, pokud je volné. Monitor si své pracovní plochy ponechá, když ho odpojíte: připojí se k jiné obrazovce, očíslované za těmi, které už má, a vrátí se pod svými starými čísly, když se monitor vrátí.

Pokud podržíte `Super` a myší kliknete na okno, budete ho moci přeuspořádat tam, kde sedí. Pokud podržíte `Super` a použijete pravé tlačítko myši, můžete okno volně zvětšovat a zmenšovat.

Okno zavřete pomocí `Super + W` nebo `Super + Q` (a všechna okna zavřete pomocí `Ctrl + Alt + Delete`).

Můžete také přejít na celou obrazovku pomocí `Super + F`, nebo dokonce jen na celou šířku (przy zachování horní lišty) pomocí `Super + Alt + F`, nebo na celou obrazovku uvnitř okna pomocí `Super + Ctrl + F` (dobré pro YouTube!).

### Rozložení dwindle vs. posouvací rozložení

Výchozí rozložení Omarchy se nazývá dwindle. Udržuje všechna okna, která otevřete na jedné pracovní ploše, neustále viditelná, i kdyby je kvůli tomu mělo zmenšit.

 ![navigation-dwindle-layout](images/navigation-dwindle-layout.webp)

Můžete si ale také zvolit, že pracovní plochu změníte na posouvací rozložení, kde jsou okna seřazená vedle sebe za viditelným okrajem displeje. Nebo ji můžete udělat plovoucí, kde se okna volně překrývají a umisťujete je sami.

Stisknutí `Super + L` udělá z jedné pracovní plochy plovoucí, dalším stisknutím ji udělá posouvací a třetím stisknutím ji vrátí na dwindle. `Super + Alt + L` jimi prochází opačným směrem. Okno, které plove tak jako tak — jedno, které jste vysunuli pomocí `Super + T`, nebo aplikace, která se vždy otevírá jako plovoucí — zůstane plovoucí, když se pracovní plocha vrátí do dlaždicového uspořádání. Horní lišta označuje pracovní plochu, na které jste, jejím rozložením: čtverec pro dwindle, trojúhelník pro plovoucí a kruh pro posouvací. Kliknutí na tuto značku také prochází rozložení a stejně tak klávesa displeje na laptopech, které ji mají.

 ![navigation-scrolling-layout](images/navigation-scrolling-layout.webp)

Volba je pro každou pracovní plochu zvlášť a zůstává zachovaná. Takže můžete mít pracovní plochu 1 na dwindle pro prohlížení a pracovní plochu 2 na posouvacím rozložení pro kód a po restartu se vrátí právě takto.

Pokud chcete posouvací rozložení používat jako výchozí, můžete to nastavit v `~/.config/hypr/looknfeel.lua`:

```lua
hl.config({
  general = {
    layout = "scrolling",
  },
})
```

### Plovoucí pracovní plochy

Plovoucí pracovní plocha funguje jako tradiční desktop: okna se překrývají a přesouváte a měníte jejich velikost sami. Každé okno dostane titulní pruh v barvách vašeho motivu s tlačítky pro minimalizaci, maximalizaci, dlaždicové uspořádání a zavření. `Super + M` také minimalizuje zaměřené okno. Minimalizované okno čeká v doku; kliknutím na jeho aplikaci ho přivedete zpět. Kliknutím na okno ho přivedete do popředí. Jeho velikost změníte z jakékoli hrany nebo rohu. Poklepáním na titulní pruh okno maximalizujete a přitom ponecháte horní lištu v dohledu, a dalším poklepáním získáte zpět jeho starou velikost. Chrome a další prohlížeče založené na Chromium, Disks a Document Viewer titulní pruh přeskakují a místo něj používají vlastní hlavičku; `Super + Alt + F` je maximalizuje a `Super + M` je minimalizuje.

Každá pracovní plocha má dok s vašimi připnutými aplikacemi, vším, co právě běží, a mřížkou všech aplikací za tlačítkem aplikací, kterou otevírá také `Super + Alt + Space` a _Apps_ v Omarchy menu. Kliknutím pravým tlačítkem na aplikaci na mřížce nebo stisknutím `Delete` ji odinstalujete. Kliknutím na aplikaci ji otevřete, nebo přivedete její okno do popředí; dalším kliknutím procházíte její okna. Files přivede zpět pouze okno z pracovní plochy, na které jste, a jinak otevře nové, a Terminal a Agent vždy spustí další, i když minimalizované okno se vrátí jako první. Kliknutí prostředním tlačítkem otevře nové okno. Tažením ikony podél doku ji přesunete; tažením běžící aplikace mezi ostatní ji tam ponecháte. Kliknutím pravým tlačítkem aplikaci v doku ponecháte, vyjmete ji z něj nebo ji ukončíte. Dok zůstává venku, dokud je pracovní plocha prázdná, a jakmile má pracovní plocha okno, skryje se, dokud ukazatel nedosáhne její hrany. Okno na celou obrazovku ho skryje úplně. Tažením tlačítka aplikací směrem k jiné hraně obrazovky tam dok přesunete. Klikněte na něj pravým tlačítkem pro _Position_, kde vyberete hranu, _Layout_, kde nastavíte výchozí rozložení stejně jako _Appearance > Workspace Layout_, a _Visibility_, kde dok ponecháte vždy zapnutý, necháte ho skrýt první aplikací, nebo ho ponecháte vždy skrytý. `omarchy dock visibility always` to nastaví z terminálu. Pozice je také pod _Appearance > Dock > Dock Position_ a `omarchy dock position left` ji nastaví z terminálu. Aplikace, které si necháte v doku, jsou vybledlé, dokud neběží. Chcete-li dok omezit na plovoucí pracovní plochy, použijte _Appearance > Dock > Dock Only on Floating_ nebo `omarchy dock tiling off`.

Nové pracovní plochy a všechny, kterým jste nedali vlastní rozložení pomocí `Super + L`, používají výchozí rozložení. Změna výchozího rozložení na něj resetuje každou pracovní plochu bez oken, zatímco ta s okny si zachová rozložení, které má. Okno minimalizované do doku se stále počítá jako okno na pracovní ploše, kterou opustilo. Vyberte ho pod _Appearance > Workspace Layout_: Tiling, Floating nebo Scrolling. `omarchy hyprland workspace layout default scrolling` to nastaví z terminálu.

### Seskupování oken

Okna lze seskupit pomocí `Super + G`. Jakmile jste ve skupině, každé okno, které spustíte, když je aktivní, bude do skupiny patřit. Mezi těmito seskupenými okny se můžete přesouvat pomocí `Super + Ctrl + Arrow Left/Right` nebo přímo na seskupená okna v pořadí pomocí `Super + Alt + 1/2/3/4`.

Okno můžete ze seskupení přesunout ven pomocí `Super + Alt + G` nebo celou skupinu rozložit dalším stisknutím `Super + G`. A konečně můžete okna mimo skupinu přesunout do ní pomocí `Super + Alt + Arrows`.

### Vysunutí oken

Okno můžete vysunout z jeho přiřazení pracovní ploše pomocí `Super + O`. Tím se připne jako plovoucí okno, které vás následuje, na kteroukoliv pracovní plochu přejdete. Skvělé pro přehrávače videa a podobně.

 ![navigation-popped-window](images/navigation-popped-window.webp)

### Pracovní plocha scratchpad

Existuje speciální pracovní plocha scratchpad v plné velikosti, která překrývá pracovní plochu, na které právě jste. K tomu, co je na ní, se dostanete pomocí `Super + S` a okna tam umístíte pomocí `Super + Alt + S`.

Dobře se hodí pro ovládací prvky nebo terminál, se kterým chcete rychle pracovat, aniž byste opustili aktuální pracovní plochu.

### Konzole Quake

A konečně existuje konzole Quake v poloviční výšce, která se vysune přes pracovní plochu, na které právě jste. Přepnete ji pomocí `Super + the key above Tab` (grave na amerických rozloženích) a okno tam umístíte pomocí `Super + Shift + the key above Tab`.

Když se otevře poprvé, spustí vašeho výchozího agenta, nebo vás požádá, abyste si jednoho vybrali, pokud jste si ještě žádného nezvolili. Zatímco konzole obsahuje jediné okno, vysune se jako vycentrovaný panel, místo aby se roztáhla přes obrazovku. Umístěte na ni druhou aplikaci a vrátí se do plné šířky, aby ty dvě měly prostor sedět vedle sebe.

Chcete-li okno přesunout pryč ze scratchpadu nebo z konzole, pošlete ho přímo na jinou pracovní plochu něčím jako `Super + Shift + 1`.

### Chce to trochu zvyku!

Chvilku trvá, než si zvyknete navigovat svůj desktop takto, ale jakmile si zvyknete, bude těžké vrátit se k tradičnímu desktopovému zážitku ovládanému myší!
