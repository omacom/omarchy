# Navigace

Všechno v Omarchy se děje přes klávesnici — _ÚPLNĚ VŠECHNO!_ Když systém poprvé nastartuje, myší samotnou doslova nic nezmůžeš. Ale můžeš stisknout `Super + Space`, tím vyvoláš Omarchy Menu a odtud zvládneš prakticky všechno.

Jenže Omarchy menu ani nemá být hlavním způsobem, jak systém většinu času ovládat. Umíme to rychleji! Všechny nejdůležitější aplikace jsou navázané přímo na jednotlivé klávesové zkratky. Terminál spustíš pomocí `Super + Return` a prohlížeč pomocí `Super + Shift + Return`. Zkus jedno hned po druhém a uvidíš kouzlo dlaždicového uspořádání Hyprlandu v akci:

 ![navigation-browser-terminal](images/navigation-browser-terminal.webp)

Pak můžeš stisknout `Super + J` a naskládat je na sebe místo vedle sebe:

 ![navigation-stacked](images/navigation-stacked.webp)

Stiskni `Super + J` znovu a vrátí se do pozic vedle sebe. Pak v prohlížeči zkus `Super + Shift + Arrow Right` a okna se prohodí.

Teď zkus pomocí `Super + Shift + T` spustit Activity monitor. Zobrazí se jako plovoucí okno s titulním pruhem, za který ho můžeš táhnout, a s tlačítky pro minimalizaci, maximalizaci, ukotvení do dlaždic a zavření. Každé plovoucí okno jeden takový dostane, ať je kdekoliv. Do dlaždic ho můžeš dostat jeho tlačítkem pro dlaždice nebo pomocí `Super + T` (a když to stiskneš znovu, uděláš z něj zase plovoucí okno, protože okno v dlaždicích žádný titulní pruh nemá). Teď stiskni `Super + Shift + F` a otevře se správce souborů. Budeš mít pěkné uspořádání do čtyř:

 ![navigation-fourway-tiling](images/navigation-fourway-tiling.webp)

Mezi okny, které chceš mít aktivní, se pohybuješ pomocí `Super + Arrow`. Tím se přepne fokus a kurzor se přesune do středu nové aplikace. Na okraji obrazovky pokračuje dál na monitor po té straně.

Když stiskneš `Super + Shift + 2`, přesuneš právě zaměřenou aplikaci na druhou pracovní plochu. `Super + Shift + 1` ji přesune zpět. (A `Super + Shift + Alt + 2` přesune právě zaměřenou aplikaci na druhou pracovní plochu, aniž bys na ni přepnul.)

Při více monitorech má každý monitor vlastní pracovní plochy 1 až 10. `Super + 2` přejde na druhou pracovní plochu monitoru, na kterém jsi, a horní lišta každého monitoru ukazuje jeho vlastní pracovní plochy a tu, kterou právě zobrazuje. `Super + Tab` cyklicky prochází pracovní plochy na monitoru, na kterém jsi. `Super + Shift + Ctrl + Arrows` přesune okno, na kterém jsi, na monitor v daném směru, na pracovní plochu, kterou zobrazuje, a `Super + Shift + Alt + Arrows` přesune pracovní plochu, na které jsi, na monitor v daném směru, kde převezme stejné číslo, pokud je volné. Monitor si své pracovní plochy podrží, i když ho odpojíš: připojí se k pracovním plochám jiné obrazovky, očíslované až za těmi, které už má, a když se monitor vrátí, vrátí se pod svými původními čísly.

Když podržíš `Super` a myší klikneš na okno, můžeš měnit, kde sedí. Když podržíš `Super` a použiješ pravé tlačítko myši, můžeš libovolně měnit velikost okna.

Okno zavřeš pomocí `Super + W` nebo `Super + Q` (a všechna okna pomocí `Ctrl + Alt + Delete`).

Můžeš taky přejít na celou obrazovku pomocí `Super + F`, nebo dokonce jen na plnou šířku (s ponechanou horní lištou) pomocí `Super + Alt + F`, nebo na celou obrazovku uvnitř okna pomocí `Super + Ctrl + F` (skvělé pro YouTube!).

### Dwindle vs. posuvné rozložení

Výchozí rozložení Omarchy se jmenuje dwindle. Všechna okna, která otevřeš na jedné pracovní ploše, nechává po celou dobu viditelná, i kdyby je kvůli tomu muselo zmenšit.

 ![navigation-dwindle-layout](images/navigation-dwindle-layout.webp)

Ale pracovní plochu si můžeš taky přepnout do posuvného rozložení, kde jsou okna seřazená vedle sebe až za viditelný okraj displeje. Nebo si ji můžeš udělat plovoucí, kde se okna volně překrývají a umisťuješ si je sám.

Stisknutí `Super + L` udělá z jedné pracovní plochy plovoucí, další stisknutí ji přepne na posuvnou a třetí stisknutí ji vrátí na dwindle. `Super + Alt + L` jimi prochází opačným směrem. Okno, které plove tak jako tak — takové, které jsi vyndal pomocí `Super + T`, nebo aplikace, která se vždy otevírá jako plovoucí — zůstane plovoucí, i když se pracovní plocha vrátí do dlaždic. Horní lišta označuje pracovní plochu, na které jsi, podle jejího rozložení: čtverec pro dwindle, trojúhelník pro plovoucí a kruh pro posuvné. Kliknutí na tu značku taky cyklicky přepíná rozložení, a stejně tak klávesa displeje na noteboocích, které ji mají.

 ![navigation-scrolling-layout](images/navigation-scrolling-layout.webp)

Volba platí pro každou pracovní plochu zvlášť a drží. Takže si můžeš nechat pracovní plochu 1 na dwindle na brouzdání a pracovní plochu 2 na posuvném rozložení na kód a po restartu se vrátí přesně tak.

Pokud chceš posuvné rozložení používat jako výchozí, můžeš to nastavit v `~/.config/hypr/looknfeel.lua`:

```lua
hl.config({
  general = {
    layout = "scrolling",
  },
})
```

### Plovoucí pracovní plochy

Plovoucí pracovní plocha funguje jako tradiční desktop: okna se překrývají a přesouváš a měníš jejich velikost sám. Každé okno dostane titulní pruh v barvách tvého motivu, s tlačítky pro minimalizaci, maximalizaci, ukotvení do dlaždic a zavření. `Super + M` taky minimalizuje zaměřené okno. Minimalizované okno čeká v doku; kliknutím na jeho aplikaci ho přivedeš zpět. Kliknutím na okno ho přeneseš dopředu. Jeho velikost můžeš měnit z libovolné hrany nebo rohu. Dvojitým kliknutím na titulní pruh okno maximalizuješ, přitom necháš horní lištu na očích, a dalším dvojklikem mu vrátíš jeho starou velikost. Chrome a další prohlížeče založené na Chromiu, Disks a Document Viewer titulní pruh vynechávají a místo něj používají vlastní záhlaví; `Super + Alt + F` je maximalizuje a `Super + M` je minimalizuje.

Každá pracovní plocha má dok s tvými připnutými aplikacemi, vším, co právě běží, a mřížkou všech aplikací za tlačítkem aplikací, kterou otevírá i `Super + Alt + Space` a _Apps_ v Omarchy menu. Klikni pravým tlačítkem na aplikaci v mřížce, nebo stiskni `Delete`, a odinstaluješ ji. Kliknutím na aplikaci ji otevřeš, nebo přeneseš její okno dopředu; dalším kliknutím cyklicky procházíš její okna. Files přivede zpět jen okno z pracovní plochy, na které jsi, a jinak otevře nové, a Terminal a Agent vždy spustí další, i když minimalizované okno se vrátí jako první. Kliknutí prostředním tlačítkem otevře nové okno. Tažením ikony podél doku ji přesuneš; přetažení běžící aplikace mezi ostatní ji tam nechá. Kliknutím pravým tlačítkem aplikaci v doku necháš, odebereš ji odtud, nebo ji ukončíš. Dok zůstává zobrazený, dokud je pracovní plocha prázdná, a jakmile je na pracovní ploše okno, skryje se, dokud ukazatel nedosáhne jejího okraje. Okno přes celou obrazovku ho skryje úplně. Přetažením tlačítka aplikací k jinému okraji obrazovky tam dok přesuneš. Klikni na něj pravým tlačítkem pro _Position_, kde vybereš okraj, _Layout_, kde nastavíš výchozí rozložení stejně jako v _Appearance > Workspace Layout_, a _Visibility_, kde dok necháš pořád zapnutý, necháš ho schovat první aplikací, nebo ho necháš pořád skrytý. `omarchy dock visibility always` to nastaví z terminálu. Pozice je taky pod _Appearance > Dock > Dock Position_ a `omarchy dock position left` ji nastaví z terminálu. Aplikace, které máš v doku, jsou vybledlé, dokud neběží. Dok vypneš pomocí _Appearance > Dock > Dock Visibility > Disable Dock_ nebo `omarchy dock visibility off`.

Nové pracovní plochy, a všechny, kterým jsi pomocí `Super + L` nedal vlastní rozložení, používají výchozí rozložení. Změna výchozího rozložení na něj přepne každou pracovní plochu bez oken, zatímco ta, která na sobě okna má, si nechá rozložení, které má. Okno minimalizované do doku se pořád počítá jako okno na pracovní ploše, kterou opustilo. Vybereš ho pod _Appearance > Workspace Layout_: Tiling, Floating, nebo Scrolling. `omarchy hyprland workspace layout default scrolling` to nastaví z terminálu.

### Seskupování oken

Okna můžeš seskupovat pomocí `Super + G`. Jakmile jsi ve skupině, každé okno, které spustíš, když je aktivní, bude do skupiny patřit. Mezi těmito seskupenými okny se můžeš pohybovat pomocí `Super + Ctrl + Arrow Left/Right` nebo pomocí `Super + Alt + 1/2/3/4` přejít přímo na seskupená okna v pořadí.

Okno můžeš ze seskupení vyjmout pomocí `Super + Alt + G`, nebo celou skupinu rozebrat dalším stisknutím `Super + G`. Nakonec můžeš okna mimo skupinu přesunout dovnitř pomocí `Super + Alt + Arrows`.

### Vyjímání oken

Okno můžeš pomocí `Super + O` vyjmout z jeho přiřazení k pracovní ploše. Tím ho připneš jako plovoucí okno, které tě následuje, na kteroukoliv pracovní plochu přejdeš. Skvělé pro videopřehrávače a podobné věci.

 ![navigation-popped-window](images/navigation-popped-window.webp)

### Pracovní plocha scratchpad

Existuje speciální scratchpadová pracovní plocha v plné velikosti, která překrývá pracovní plochu, na které právě jsi. K tomu, co je na ní, se dostaneš pomocí `Super + S` a okna tam umisťuješ pomocí `Super + Alt + S`.

Hodí se na ovládací prvky nebo terminál, se kterým chceš rychle pracovat, aniž bys opustil aktuální pracovní plochu.

### Konzole Quake

Nakonec je tu konzole Quake s poloviční výškou, která se vysune přes pracovní plochu, na které právě jsi. Přepínáš ji pomocí `Super + the key above Tab` (klávesa grave na rozloženích US) a okno tam umístíš pomocí `Super + Shift + the key above Tab`.

Když se otevře poprvé, spustí tvého výchozího agenta, nebo tě vyzve, abys si jednoho vybral, pokud sis ještě žádného nezvolil. Dokud konzole drží jediné okno, vysouvá se jako vycentrovaný panel, místo aby zabírala celou šířku obrazovky. Dej na ni druhou aplikaci a vrátí se na plnou šířku, aby ty dvě měly místo sedět vedle sebe.

Okno z odkládací plochy nebo z konzole přesuneš tak, že ho pošleš přímo na jinou pracovní plochu, třeba pomocí `Super + Shift + 1`.

### Chce to trochu zvyku!

Chvíli trvá, než si na takovou navigaci po desktopu zvykneš, ale jakmile si zvykneš, bude těžké vracet se k tradičnímu desktopovému zážitku ovládanému myší!
