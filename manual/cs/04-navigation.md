# Navigace

Všechno v Omarchy se děje přes klávesnici — _VŠECHNO!_ Když se systém poprvé spustí, doslova nemůžete udělat nic jen myší. Ale můžete stisknout `Super + Space` a zobrazit Omarchy Menu a odtud můžete dělat skoro všechno.

Ale nabídka Omarchy ani nemá být většinu času hlavním způsobem ovládání systému. Umíme to ještě rychleji! Všechny nejdůležitější aplikace jsou vázané přímo na jednotlivé klávesové zkratky. Terminál spustíte pomocí `Super + Return` a prohlížeč pomocí `Super + Shift + Return`. Zkuste jedno po druhém a uvidíte kouzlo dlaždicového uspořádání Hyprland v akci:

 ![navigation-browser-terminal](images/navigation-browser-terminal.webp)

Potom můžete stisknout `Super + J`, abyste je naskládali na sebe místo vedle sebe:

 ![navigation-stacked](images/navigation-stacked.webp)

Stiskněte `Super + J` znovu, abyste je vrátili do poloh vedle sebe. Potom v prohlížeči zkuste `Super + Shift + Arrow Right`, abyste okna prohodili.

Teď zkuste `Super + Shift + T` pro spuštění monitoru aktivity. Ten se objeví jako plovoucí okno s titulním pruhem, za který ho můžete přetahovat, a s tlačítky pro minimalizaci, maximalizaci a zavření. Každé plovoucí okno jeden dostane, ať je kdekoli. Můžete ho uspořádat do dlaždic pomocí `Super + T` (a stisknout to znovu, aby bylo zase plovoucí). Teď stiskněte `Super + Shift + F` pro otevření správce souborů. Budete mít úhledné čtyřcestné uspořádání:

 ![navigation-fourway-tiling](images/navigation-fourway-tiling.webp)

Mezi okny, které chcete mít aktivní, se pohybujete pomocí `Super + Arrow`. Tím přepnete zaměření a přesunete kurzor do středu nové aplikace. Na okraji obrazovky pokračuje na monitor na té straně.

Když stisknete `Super + Shift + 2`, přesunete aktuálně zaměřenou aplikaci na druhou pracovní plochu. `Super + Shift + 1` ji přesune zpět. (A `Super + Shift + Alt + 2` přesune aktuálně zaměřenou aplikaci na druhou pracovní plochu, aniž na ni přepne).

S více než jedním monitorem má každý monitor vlastní pracovní plochy 1 až 10. `Super + 2` přejde na druhou pracovní plochu monitoru, na kterém jste, a horní lišta každého monitoru ukazuje jeho vlastní pracovní plochy a tu, kterou zobrazuje. `Super + Tab` prochází pracovní plochy na monitoru, na kterém jste. `Super + Shift + Ctrl + Arrows` přesune okno, na kterém jste, na monitor v daném směru, na pracovní plochu, kterou zobrazuje, a `Super + Shift + Alt + Arrows` přesune pracovní plochu, na které jste, na monitor v daném směru, kde převezme stejné číslo, pokud je volné. Monitor si své pracovní plochy ponechá, když ho odpojíte: připojí se k jiné obrazovce, očíslované za těmi, které už má, a vrátí se pod svá stará čísla, když se monitor vrátí.

Když podržíte `Super` a myší kliknete na okno, budete moct změnit uspořádání toho, kde sedí. Když podržíte `Super` a použijete pravé tlačítko myši, můžete libovolně měnit velikost okna.

Okno zavřete pomocí `Super + W` nebo `Super + Q` (a všechna okna zavřete pomocí `Ctrl + Alt + Delete`).

Můžete také přejít na celou obrazovku pomocí `Super + F`, nebo dokonce jen na celou šířku (przy zachování horní lišty) pomocí `Super + Alt + F`, nebo na celou obrazovku v rámci okna pomocí `Super + Ctrl + F` (dobré pro YouTube!).

### Rozložení dwindle vs. scrolling

Výchozí rozložení Omarchy se nazývá dwindle. Udržuje všechna okna, která otevřete na jedné pracovní ploše, neustále viditelná, i kdyby je muselo zmenšit.

 ![navigation-dwindle-layout](images/navigation-dwindle-layout.webp)

Ale můžete se také rozhodnout změnit pracovní plochu na rozložení scrolling, kde jsou okna seřazená vedle sebe za viditelným okrajem displeje. Nebo ji můžete udělat plovoucí, kde se okna volně překrývají a umisťujete si je sami.

Stisknutí `Super + L` změní jednu pracovní plochu na plovoucí, další stisknutí ji změní na scrolling a třetí stisknutí ji vrátí na dwindle. `Super + Alt + L` jimi prochází opačným směrem. Okno, které plove tak jako tak — takové, které jste vysunuli pomocí `Super + T`, nebo aplikace, která se vždy otevírá jako plovoucí — zůstane plovoucí, když se pracovní plocha vrátí do dlaždicového uspořádání. Horní lišta označuje pracovní plochu, na které jste, jejím rozložením: čtverec pro dwindle, trojúhelník pro plovoucí a kruh pro scrolling. Kliknutí na tuto značku rozložení také cykluje, stejně jako klávesa displeje na laptopech, které ji mají.

 ![navigation-scrolling-layout](images/navigation-scrolling-layout.webp)

Volba je pro každou pracovní plochu zvlášť a zůstává. Můžete si tedy ponechat pracovní plochu 1 na dwindle pro prohlížení a pracovní plochu 2 na scrolling pro kód a po restartu se vrátí takhle.

Pokud chcete rozložení scrolling používat jako výchozí, můžete to nastavit v `~/.config/hypr/looknfeel.lua`:

```lua
hl.config({
  general = {
    layout = "scrolling",
  },
})
```

### Plovoucí pracovní plochy

Plovoucí pracovní plocha funguje jako tradiční desktop: okna se překrývají a sami je přesouváte a měníte jejich velikost. Každé okno dostane titulní pruh v barvách vašeho motivu s tlačítky pro minimalizaci, maximalizaci a zavření. `Super + M` také minimalizuje zaměřené okno. Minimalizované okno čeká v docku; klikněte na jeho aplikaci, abyste ho přivedli zpět. Klikněte na okno, abyste ho přivedli dopředu. Měňte jeho velikost z libovolné hrany nebo rohu. Dvakrát klikněte na titulní pruh, abyste okno maximalizovali při zachování horní lišty na dohled, a znovu, abyste získali zpět jeho starou velikost. Chrome a další prohlížeče založené na Chromium, Disks a Document Viewer titulní pruh vynechávají a místo něj používají vlastní záhlaví; `Super + Alt + F` je maximalizuje a `Super + M` je minimalizuje.

Každá pracovní plocha má dock s vašimi připnutými aplikacemi, vším, co právě běží, a mřížkou každé aplikace za tlačítkem aplikací, které otevírá také `Super + Alt + Space` a _Apps_ v nabídce Omarchy. Klikněte pravým tlačítkem na aplikaci v mřížce, nebo stiskněte `Delete`, abyste ji odinstalovali. Klikněte na aplikaci, abyste ji otevřeli, nebo abyste přivedli její okno dopředu; klikněte znovu pro procházení jejích oken. Files přivede zpět pouze okno z pracovní plochy, na které jste, a jinak otevře nové, a Terminal a Agent vždy spustí další, i když minimalizované okno se vrátí jako první. Kliknutí prostředním tlačítkem otevře nové okno. Přetáhněte ikonu podél docku, abyste ji přesunuli; přetažení běžící aplikace mezi ostatní ji tam ponechá. Klikněte pravým tlačítkem, abyste aplikaci ponechali v docku, vyndali ji z něj nebo ji ukončili. Dock zůstává venku, dokud je pracovní plocha prázdná, a jakmile má pracovní plocha okno, skryje se, dokud ukazatel nedosáhne jejího okraje. Okno na celou obrazovku ho skryje úplně. Přetáhněte tlačítko aplikací směrem k jinému okraji obrazovky, abyste dock přesunuli tam. Klikněte na něj pravým tlačítkem pro _Position_, abyste vybrali okraj, _Layout_, abyste nastavili výchozí rozložení tak, jako to dělá _Appearance > Workspace Layout_, a _Visibility_, abyste dock ponechali vždy zapnutý, nechali ho skrýt první aplikací, nebo ho ponechali vždy skrytý. `omarchy dock visibility always` to nastaví z terminálu. Pozice je také pod _Appearance > Dock > Dock Position_ a `omarchy dock position left` ji nastaví z terminálu. Aplikace, které si ponecháte v docku, jsou vybledlé, dokud neběží. Chcete-li dock omezit na plovoucí pracovní plochy, použijte _Appearance > Dock > Dock Only on Floating_ nebo `omarchy dock tiling off`.

Nové pracovní plochy a všechny, kterým jste nedali vlastní rozložení pomocí `Super + L`, používají výchozí rozložení. Změna výchozího rozložení na něj resetuje každou pracovní plochu bez oken, zatímco ta s okny si ponechá rozložení, které má. Okno minimalizované do docku se stále počítá jako okno na pracovní ploše, kterou opustilo. Vyberte ho pod _Appearance > Workspace Layout_: Tiling, Floating, nebo Scrolling. `omarchy hyprland workspace layout default scrolling` to nastaví z terminálu.

### Seskupování oken

Okna lze seskupit pomocí `Super + G`. Jakmile jste ve skupině, každé okno, které spustíte, když je aktivní, bude patřit do skupiny. Mezi těmito seskupenými okny se můžete pohybovat pomocí `Super + Ctrl + Arrow Left/Right` nebo `Super + Alt + 1/2/3/4`, abyste přešli přímo na seskupená okna v pořadí.

Okno můžete ze seskupení přesunout ven pomocí `Super + Alt + G` nebo rozebrat celou skupinu opětovným stisknutím `Super + G`. Nakonec můžete okna mimo skupinu přesunout do ní pomocí `Super + Alt + Arrows`.

### Vysunování oken

Okno můžete vysunout z jeho přiřazení k pracovní ploše pomocí `Super + O`. Tím ho připnete jako plovoucí okno, které vás následuje na jakoukoli pracovní plochu, na kterou přejdete. Skvělé pro přehrávače videa a podobně.

 ![navigation-popped-window](images/navigation-popped-window.webp)

### Pracovní plocha scratchpad

Existuje speciální pracovní plocha scratchpad v plné velikosti, která překrývá jakoukoli pracovní plochu, na které právě jste. K tomu, co je na ní, se dostanete pomocí `Super + S` a okna tam umisťujete pomocí `Super + Alt + S`.

Funguje dobře pro ovládací prvky nebo terminál, se kterým chcete rychle pracovat, aniž byste opustili aktuální pracovní plochu.

### Konzole Quake

Nakonec je tu konzole Quake v poloviční výšce, která sjede dolů přes jakoukoli pracovní plochu, na které právě jste. Přepnete ji pomocí `Super + the key above Tab` (grave na amerických rozloženích) a okno tam umístíte pomocí `Super + Shift + the key above Tab`.

Při prvním otevření spustí vašeho výchozího agenta, nebo vás požádá, abyste si jednoho vybrali, pokud jste si ještě žádného nevybrali. Dokud konzole obsahuje jediné okno, sjede dolů jako centrovaný panel, místo aby se roztáhla přes obrazovku. Umístěte na ni druhou aplikaci a vrátí se na celou šířku, aby tyto dvě měly místo sedět vedle sebe.

Chcete-li okno přesunout pryč ze scratchpadu nebo konzole, pošlete ho přímo na jinou pracovní plochu něčím jako `Super + Shift + 1`.

### Chce to trochu zvyku!

Chvíli trvá, než si zvyknete takhle navigovat svůj desktop, ale jakmile si zvyknete, bude těžké vrátit se k tradičnímu desktopovému zážitku ovládanému myší!
