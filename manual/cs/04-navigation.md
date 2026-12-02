# Navigace

V Omarchy se všechno děje přes klávesnici — _VŠECHNO!_ Když se systém poprvé spustí, jen myší doslova nic nezmůžete. Můžete ale stisknout `Super + Space` a otevřít Omarchy Menu, odkud uděláte skoro všechno.

Ale menu Omarchy ani většinou nemá být hlavním způsobem ovládání systému. Můžeme to zvládnout rychleji! Všechny nejdůležitější aplikace jsou vázané přímo na jednotlivé klávesové zkratky. Terminál spustíte pomocí `Super + Return` a prohlížeč pomocí `Super + Shift + Return`. Zkuste jedno hned po druhém a uvidíte kouzlo dlaždicového uspořádání Hyprlandu v akci:

 ![navigation-browser-terminal](images/navigation-browser-terminal.webp)

Pak můžete stisknout `Super + J` a poskládat je na sebe místo vedle sebe:

 ![navigation-stacked](images/navigation-stacked.webp)

Dalším stisknutím `Super + J` je vrátíte vedle sebe. Pak v prohlížeči zkuste `Super + Shift + Arrow Right`, čímž okna prohodíte.

Teď zkuste `Super + Shift + T` a spusťte monitor Activity. Ten se objeví jako plovoucí okno s titulkovým pruhem, za který ho můžete táhnout, a s tlačítky pro minimalizaci, maximalizaci, dlaždicové zobrazení a zavření. Každé plovoucí okno jeden dostane, ať je kdekoli. Můžete ho zobrazit jako dlaždici pomocí jeho tlačítka pro dlaždice nebo `Super + T` (a dalším stisknutím ho zase vrátíte do plovoucí podoby, protože dlaždicové okno titulkový pruh nemá). Teď stiskněte `Super + Shift + F` a otevřete správce souborů. Budete mít přehledné čtyřdílné uspořádání:

 ![navigation-fourway-tiling](images/navigation-fourway-tiling.webp)

Mezi okny, která chcete mít aktivní, se pohybujete pomocí `Super + Arrow`. Tím přepnete fokus a přesunete kurzor do středu nové aplikace. Na okraji obrazovky pokračuje dál na monitor na té straně.

Pokud stisknete `Super + Shift + 2`, přesunete právě zaměřenou aplikaci na druhou pracovní plochu. `Super + Shift + 1` ji přesune zpět. (A `Super + Shift + Alt + 2` přesune právě zaměřenou aplikaci na druhou pracovní plochu, aniž na ni přepnete).

Při více monitorech má každý monitor vlastní pracovní plochy 1 až 10. `Super + 2` přejde na druhou pracovní plochu monitoru, na kterém právě jste, a horní lišta každého monitoru ukazuje jeho vlastní pracovní plochy a tu, kterou právě zobrazuje. `Super + Tab` prochází pracovní plochy na monitoru, na kterém jste. `Super + Shift + Ctrl + Arrows` přesune okno, na kterém jste, na monitor v daném směru, na pracovní plochu, kterou ten zobrazuje, a `Super + Shift + Alt + Arrows` přesune pracovní plochu, na které jste, na monitor v daném směru, kde převezme stejné číslo, pokud je volné. Monitor si své pracovní plochy ponechá, i když ho odpojíte: připojí se k jiné obrazovce, očíslované až za těmi, které už má, a když se monitor vrátí, vrátí se pod svá stará čísla.

Pokud podržíte `Super` a myší kliknete na okno, budete moci změnit, kde se nachází. Pokud podržíte `Super` a použijete pravé tlačítko myši, můžete okno libovolně měnit jeho velikost.

Okno zavřete pomocí `Super + W` nebo `Super + Q` (a všechna okna zavřete pomocí `Ctrl + Alt + Delete`).

Můžete také přejít na celou obrazovku pomocí `Super + F`, nebo jen na celou šířku (s ponecháním horní lišty) pomocí `Super + Alt + F`, případně na celou obrazovku uvnitř okna pomocí `Super + Ctrl + F` (hodí se pro YouTube!).

### Dwindle vs. posuvné rozvržení

Výchozí rozvržení Omarchy se nazývá dwindle. Všechna okna, která otevřete na jedné pracovní ploše, udržuje neustále viditelná, i když je kvůli tomu musí zmenšit.

 ![navigation-dwindle-layout](images/navigation-dwindle-layout.webp)

Můžete ale pracovní plochu přepnout i do posuvného rozvržení, kde jsou okna seřazená vedle sebe až za viditelný okraj displeje. Nebo ji můžete přepnout do plovoucího rozvržení, kde se okna volně překrývají a umísťujete je sami.

Stisknutím `Super + L` přepnete jednu pracovní plochu do plovoucího režimu, dalším stisknutím do posuvného a třetím stisknutím ji vrátíte do dwindle. `Super + Alt + L` jimi prochází opačným směrem. Okno, které plave tak jako tak — takové, které jste vysunuli pomocí `Super + T`, nebo aplikace, která se vždy otevírá jako plovoucí — zůstane plovoucí, i když se pracovní plocha vrátí k dlaždicovému zobrazení. Horní lišta označuje pracovní plochu, na které jste, jejím rozvržením: čtverec pro dwindle, trojúhelník pro plovoucí a kruh pro posuvné. Kliknutím na tuto značku rozvržení také přepínáte a stejně funguje i klávesa displeje na noteboocích, které ji mají.

 ![navigation-scrolling-layout](images/navigation-scrolling-layout.webp)

Volba je pro každou pracovní plochu zvlášť a zůstává zachovaná. Můžete si tak nechat pracovní plochu 1 v dwindle na prohlížení a pracovní plochu 2 v posuvném rozvržení na kód a po restartu se vrátí přesně tak.

Pokud chcete jako výchozí používat posuvné rozvržení, můžete to nastavit v `~/.config/hypr/looknfeel.lua`:

```lua
hl.config({
  general = {
    layout = "scrolling",
  },
})
```

### Plovoucí pracovní plochy

Plovoucí pracovní plocha funguje jako tradiční desktop: okna se překrývají a sami je přesouváte a měníte jejich velikost. Každé okno dostane titulkový pruh v barvách vašeho motivu s tlačítky pro minimalizaci, maximalizaci, dlaždicové zobrazení a zavření. `Super + M` minimalizuje i zaměřené okno. Minimalizované okno čeká v doku; kliknutím na jeho aplikaci ho přivedete zpět. Kliknutím na okno ho přenesete do popředí. Jeho velikost změníte z libovolné hrany nebo rohu. Dvojklikem na titulkový pruh okno maximalizujete a přitom ponecháte horní lištu na očích a dalším dvojklikem mu vrátíte původní velikost. Chrome a další prohlížeče založené na Chromiu, Disks a Document Viewer titulkový pruh přeskakují a místo něj používají vlastní záhlaví; `Super + Alt + F` je maximalizuje a `Super + M` je minimalizuje.

Každá pracovní plocha má dok s vašimi připnutými aplikacemi, vším, co právě běží, a mřížkou všech aplikací za tlačítkem aplikací, které otevírá i `Super + Alt + Space` a _Apps_ v menu Omarchy. Kliknutím pravým tlačítkem na aplikaci v mřížce, nebo stisknutím `Delete`, ji odinstalujete. Kliknutím na aplikaci ji otevřete, nebo přenesete její okno do popředí; dalším kliknutím procházíte její okna. Files přivede zpět jen okno z pracovní plochy, na které právě jste, a jinak otevře nové, a Terminal a Agent vždy spustí další, i když minimalizované okno se vrátí jako první. Kliknutím prostředním tlačítkem otevřete nové okno. Přetažením ikony podél doku ji přesunete; přetažením běžící aplikace mezi ostatní ji tam ponecháte. Kliknutím pravým tlačítkem aplikaci v doku ponecháte, vyjmete ji z něj, nebo ji ukončíte. Dok zůstává venku, dokud je pracovní plocha prázdná, a jakmile má pracovní plocha okno, skryje se, dokud ukazatel nedosáhne její hrany. Okno na celé obrazovce ho skryje úplně. Přetažením tlačítka aplikací k jiné hraně obrazovky tam dok přesunete. Klikněte na něj pravým tlačítkem pro _Position_, kde vyberete hranu, _Layout_, kde nastavíte výchozí rozvržení stejně jako _Appearance > Workspace Layout_, a _Visibility_, kde můžete dok nechat vždy zapnutý, nechat ho skrýt první aplikací, nebo ho nechat vždy skrytý. `omarchy dock visibility always` to nastaví z terminálu. Ikony stojí na sklovité polici, která rozostřuje vše za nimi; _Background > Clear_ ve stejné nabídce je místo toho nechá holé, stejně jako _Appearance > Dock > Dock Background > Clear Dock_ a `omarchy dock background none`. Pozice je také pod _Appearance > Dock > Dock Position_ a `omarchy dock position left` ji nastaví z terminálu. Aplikace, které si v doku necháte, jsou vybledlé, dokud neběží. Dok vypnete pomocí _Appearance > Dock > Dock Visibility > Disable Dock_ nebo `omarchy dock visibility off`.

Nové pracovní plochy a všechny, kterým jste pomocí `Super + L` nedali vlastní rozvržení, používají výchozí rozvržení. Změna výchozího rozvržení na něj resetuje každou pracovní plochu bez oken, zatímco plocha s okny si zachová rozvržení, které má. Okno minimalizované do doku se stále počítá jako okno na pracovní ploše, kterou opustilo. Vyberete ho pod _Appearance > Workspace Layout_: Tiling, Floating nebo Scrolling. `omarchy hyprland workspace layout default scrolling` to nastaví z terminálu.

### Seskupování oken

Okna můžete seskupovat pomocí `Super + G`. Jakmile jste ve skupině, každé okno, které spustíte, zatímco je aktivní, bude do skupiny patřit. Mezi těmito seskupenými okny se můžete pohybovat pomocí `Super + Ctrl + Arrow Left/Right` nebo `Super + Alt + 1/2/3/4`, čímž přejdete přímo na seskupená okna v pořadí.

Okno můžete ze seskupení vyjmout pomocí `Super + Alt + G`, nebo celou skupinu rozložit dalším stisknutím `Super + G`. A konečně, okna mimo skupinu do ní můžete přesunout pomocí `Super + Alt + Arrows`.

### Vyjímání oken

Okno můžete vyjmout z jeho přiřazení pracovní ploše pomocí `Super + O`. Tím ho připnete jako plovoucí okno, které vás následuje na každou pracovní plochu, na kterou přejdete. Skvělé pro videopřehrávače a podobné.

 ![navigation-popped-window](images/navigation-popped-window.webp)

### Pracovní plocha Scratchpad

Existuje speciální pracovní plocha scratchpad v plné velikosti, která se překrývá přes pracovní plochu, na které právě jste. K tomu, co na ní je, se dostanete pomocí `Super + S` a okna na ni umísťujete pomocí `Super + Alt + S`.

Hodí se pro ovládací prvky nebo terminál, se kterými chcete rychle pracovat, aniž opustíte aktuální pracovní plochu.

### Konzole Quake

Nakonec je tu konzole Quake s poloviční výškou, která se vysune přes pracovní plochu, na které právě jste. Přepínáte ji pomocí `Super + the key above Tab` (na americkém rozložení grave) a okno na ni umístíte pomocí `Super + Shift + the key above Tab`.

Při prvním otevření spustí vašeho výchozího agenta, nebo vás požádá, abyste si jednoho vybrali, pokud jste si ještě žádného nezvolili. Když konzole drží jediné okno, vysune se jako vycentrovaný panel, místo aby se roztáhla přes celou obrazovku. Umístěte na ni druhou aplikaci a vrátí se na plnou šířku, aby měly obě místo vedle sebe.

Chcete-li okno přesunout ze scratchpadu nebo z konzole pryč, pošlete ho přímo na jinou pracovní plochu například pomocí `Super + Shift + 1`.

### Chce to trochu cviku!

Chvíli trvá, než si na takovou navigaci po desktopu zvyknete, ale jakmile se to stane, bude těžké vrátit se k tradičnímu desktopu ovládanému myší!
