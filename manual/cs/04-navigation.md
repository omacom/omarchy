# Navigace

Všechno v Omarchy se dělá přes klávesnici — _VŠECHNO!_ Když se systém poprvé spustí, dostaneš prázdnou pracovní plochu s horní lištou a dockem a můžeš kliknout na aplikaci v docku nebo na logo Omarchy v liště. Rychlá cesta je ale stisknout `Super + Space`, čímž otevřeš nabídku Omarchy, a odtud zvládneš skoro všechno.

Jenže nabídka Omarchy většinou ani nemá být hlavním způsobem, jak systém ovládat. Umíme to ještě rychleji! Všechny nejdůležitější aplikace jsou navázané přímo na jednotlivé klávesové zkratky. Terminál spustíš pomocí `Super + Return` a prohlížeč pomocí `Super + Shift + Return`. Zkus jedno po druhém a uvidíš kouzlo dlaždicového uspořádání Hyprlandu v akci:

 ![navigation-browser-terminal](images/navigation-browser-terminal.webp)

Pak můžeš stisknout `Super + J` a naskládat je na sebe místo vedle sebe:

 ![navigation-stacked](images/navigation-stacked.webp)

Dalším stiskem `Super + J` je vrátíš zpět vedle sebe. Pak v prohlížeči zkus `Super + Shift + Arrow Right` a okna se prohodí.

Teď zkus `Super + Shift + T` a spusť monitor aktivity. Objeví se jako plovoucí okno s titulkovým pruhem, za který ho můžeš táhnout, a s tlačítky pro minimalizaci, maximalizaci, přepnutí do dlaždic a zavření. Každé plovoucí okno ho dostane, ať je kdekoli. Do dlaždic ho přepneš jeho tlačítkem pro dlaždice nebo pomocí `Super + T` (a dalším stiskem ho zase vrátíš do plovoucího režimu, protože dlaždicové okno titulkový pruh nemá). Teď stiskni `Super + Shift + F` a otevři správce souborů. Budeš mít pěkné uspořádání do čtyř:

 ![navigation-fourway-tiling](images/navigation-fourway-tiling.webp)

Mezi okny, které chceš mít aktivní, se pohybuješ pomocí `Super + Arrow`. Tím přepneš aktivní okno a přesuneš kurzor do středu nové aplikace. Na okraji obrazovky pokračuješ dál na monitor na dané straně.

Pokud stiskneš `Super + Shift + 2`, přesuneš právě aktivní aplikaci na druhou pracovní plochu. `Super + Shift + 1` ji přesune zpět. (A `Super + Shift + Alt + 2` přesune právě aktivní aplikaci na druhou pracovní plochu, aniž by na ni přepnulo.)

S více monitory má každý monitor svých vlastních pracovních ploch 1 až 10. `Super + 2` přejde na druhou pracovní plochu monitoru, na kterém právě jsi, a horní lišta každého monitoru ukazuje jeho vlastní pracovní plochy i tu, kterou právě zobrazuje. `Super + Tab` prochází pracovní plochy na monitoru, na kterém právě jsi. `Super + Shift + Ctrl + Arrows` přesune okno, ve kterém právě jsi, na monitor v daném směru, na pracovní plochu, kterou právě zobrazuje, a `Super + Shift + Alt + Arrows` přesune pracovní plochu, na které právě jsi, na monitor v daném směru, kde převezme stejné číslo, pokud je volné. Monitor si své pracovní plochy ponechá, i když ho odpojíš: připojí se k jiné obrazovce, očíslované až za těmi, které už má, a když se monitor vrátí, vrátí se pod svými původními čísly.

Když podržíš `Super` a klikneš myší na okno, můžeš změnit, kde se nachází. Když podržíš `Super` a použiješ pravé tlačítko myši, můžeš oknu volně měnit velikost.

Okno zavřeš pomocí `Super + W` nebo `Super + Q` (a všechna okna pomocí `Ctrl + Alt + Delete`).

Můžeš také přejít na celou obrazovku pomocí `Super + F`, nebo jen na celou šířku (s ponecháním horní lišty) pomocí `Super + Alt + F`, anebo na celou obrazovku uvnitř okna pomocí `Super + Ctrl + F` (skvělé pro YouTube!).

### Rozložení dwindle vs. posuvné rozložení

Výchozí rozložení Omarchy se jmenuje dwindle. Všechna okna, která otevřeš na jedné pracovní ploše, nechává pořád viditelná, i kdyby je kvůli tomu muselo zmenšit.

 ![navigation-dwindle-layout](images/navigation-dwindle-layout.webp)

Můžeš se ale také rozhodnout přepnout pracovní plochu do posuvného rozložení, kde jsou okna seřazená vedle sebe až za viditelný okraj displeje. Anebo z ní můžeš udělat plovoucí, kde se okna volně překrývají a umisťuješ je sám.

Stisk `Super + L` přepne jednu pracovní plochu do plovoucího režimu, další stisk ji přepne do posuvného a třetí stisk ji vrátí do dwindle. `Super + Alt + L` jimi prochází opačným směrem. Okno, které je plovoucí tak jako tak — takové, které jsi vyjmul pomocí `Super + T`, nebo aplikace, která se vždy otevírá jako plovoucí — zůstane plovoucí, i když se pracovní plocha vrátí do dlaždicového režimu. Horní lišta na pracovní ploše, na které právě jsi, vyznačuje její rozložení: čtvercem pro dwindle, trojúhelníkem pro plovoucí a kruhem pro posuvné. Kliknutí na tuto značku rozložení také cyklicky přepíná a totéž dělá i klávesa displeje na noteboocích, které ji mají.

 ![navigation-scrolling-layout](images/navigation-scrolling-layout.webp)

Volba platí pro každou pracovní plochu zvlášť a zůstává zachovaná. Pracovní plochu 1 si tak můžeš nechat v dwindle na prohlížení webu a pracovní plochu 2 v posuvném rozložení na kód a po restartu se vrátí přesně takhle.

Pokud chceš posuvné rozložení používat jako výchozí, můžeš to nastavit v `~/.config/hypr/looknfeel.lua`:

```lua
hl.config({
  general = {
    layout = "scrolling",
  },
})
```

### Plovoucí pracovní plochy

Plovoucí pracovní plocha funguje jako tradiční desktop: okna se překrývají a přesouváš je a měníš jejich velikost sám. Každé okno dostane titulkový pruh v barvách tvého motivu s tlačítky pro minimalizaci, maximalizaci, přepnutí do dlaždic a zavření. `Super + M` také minimalizuje aktivní okno. Minimalizované okno čeká v docku; kliknutím na jeho aplikaci ho přivedeš zpět. Kliknutím na okno ho přeneseš do popředí. Velikost mu změníš z kterékoli hrany nebo rohu. Dvojitým kliknutím na titulkový pruh okno maximalizuješ tak, aby horní lišta zůstala vidět, a dalším dvojklikem mu vrátíš původní velikost. Chrome a ostatní prohlížeče založené na Chromiu dostanou stejný titulkový pruh, protože je Omarchy nastavuje tak, aby používaly systémový titulkový pruh. Prohlížeč, který jsi přepnul zpět na jeho vlastní rám, titulkový pruh přeskočí a místo něj použije vlastní záhlaví; `Super + Alt + F` ho maximalizuje a `Super + M` ho minimalizuje.

Každá pracovní plocha má dock s tvými připnutými aplikacemi, vším, co právě běží, a s mřížkou všech aplikací za tlačítkem aplikací, kterou otevře také `Super + Alt + Space` a _Aplikace_ v nabídce Omarchy. Kliknutím pravým tlačítkem na aplikaci v mřížce, nebo stiskem `Delete`, ji odinstaluješ. Kliknutím na aplikaci ji otevřeš, nebo přeneseš její okno do popředí; dalším kliknutím cyklicky procházíš její okna. Files přivede zpět pouze okno z pracovní plochy, na které právě jsi, a jinak otevře nové, a Terminal a Agent vždy spustí další, přičemž minimalizované okno se vrátí jako první. Kliknutí prostředním tlačítkem otevře nové okno. Přetažením ikony podél docku ji přesuneš; přetažením běžící aplikace mezi ostatní ji tam ponecháš. Pravým kliknutím aplikaci v docku ponecháš, vyjmeš ji z něj, nebo ji ukončíš. Dock zůstává viditelný, dokud je pracovní plocha prázdná, a jakmile má pracovní plocha okno, skryje se, dokud ukazatel nedosáhne jejího okraje. Okno na celou obrazovku ho skryje úplně. Přetažením tlačítka aplikací směrem k jinému okraji obrazovky tam dock přesuneš. Klikni na něj pravým tlačítkem pro _Pozice_, kde vybereš okraj, _Rozložení_, kde nastavíš výchozí rozložení stejně jako _Vzhled > Rozložení pracovní plochy_, a _Viditelnost_, kde dock necháš vždy zapnutý, skrytý při první aplikaci, nebo vždy skrytý. `omarchy dock visibility always` to nastaví z terminálu. Ikony stojí na prázdné pracovní ploše jen tak, a jakmile má pracovní plocha okno, na skleněné poličce, která rozostří vše, co je za nimi; _Pozadí_ ve stejné nabídce je místo toho nechá vždy _Skleněné_ nebo _Čiré_, stejně jako to dělají _Vzhled > Dock > Pozadí docku_ a `omarchy dock background glassy`. Pozice je také pod _Vzhled > Dock > Pozice docku_ a `omarchy dock position left` ji nastaví z terminálu. Aplikace, které si necháváš v docku, jsou vybledlé, dokud neběží. Chceš-li dock vypnout, použij _Vzhled > Dock > Viditelnost docku > Vypnout dock_ nebo `omarchy dock visibility off`.

Nové pracovní plochy a všechny, kterým jsi pomocí `Super + L` nedal vlastní rozložení, používají výchozí rozložení. Změna výchozího rozložení na něj nastaví každou pracovní plochu bez oken, zatímco ta, která na sobě okna má, si ponechá rozložení, které má. Okno minimalizované do docku se pořád počítá jako okno na pracovní ploše, kterou opustilo. Vyber ho pod _Vzhled > Rozložení pracovní plochy_: Dlaždicové, Plovoucí nebo Posuvné. `omarchy hyprland workspace layout default scrolling` to nastaví z terminálu.

### Seskupování oken

Okna můžeš seskupit pomocí `Super + G`. Jakmile jsi ve skupině, každé okno, které spustíš, dokud je aktivní, bude do skupiny patřit. Mezi těmito seskupenými okny se můžeš pohybovat pomocí `Super + Ctrl + Arrow Left/Right` nebo pomocí `Super + Alt + 1/2/3/4` přejít přímo na seskupená okna v pořadí.

Okno můžeš ze skupiny vyjmout pomocí `Super + Alt + G` nebo celou skupinu rozebrat dalším stiskem `Super + G`. Nakonec můžeš okna mimo skupinu přesunout do ní pomocí `Super + Alt + Arrows`.

### Vyjímání oken

Okno můžeš vyjmout z jeho přiřazení k pracovní ploše pomocí `Super + O`. Tím ho připneš jako plovoucí okno, které tě následuje na kteroukoli pracovní plochu, na kterou přejdeš. Skvělé pro přehrávače videa a podobně.

 ![navigation-popped-window](images/navigation-popped-window.webp)

### Odkládací pracovní plocha

Existuje speciální odkládací pracovní plocha v plné velikosti, která překrývá kteroukoli pracovní plochu, na které právě jsi. K tomu, co na ní je, se dostaneš pomocí `Super + S` a okna tam umisťuješ pomocí `Super + Alt + S`.

Hodí se na ovládací prvky nebo terminál, se kterým chceš rychle pracovat, aniž bys opustil aktuální pracovní plochu.

### Konzole Quake

Nakonec je tu konzole Quake s poloviční výškou, která se vysune přes kteroukoli pracovní plochu, na které právě jsi. Přepínáš ji pomocí `Super + the key above Tab` (na rozloženích US klávesa grave) a okno tam umístíš pomocí `Super + Shift + the key above Tab`.

Při prvním otevření spustí tvého výchozího agenta, nebo tě vyzve, abys si jednoho vybral, pokud jsi si ještě žádného nezvolil. Dokud konzole obsahuje jediné okno, vysouvá se jako vystředěný panel, místo aby se roztáhla přes celou obrazovku. Přidej na ni druhou aplikaci a vrátí se na celou šířku, aby měly obě místo vedle sebe.

Chceš-li okno přesunout z odkládací plochy nebo z konzole, pošli ho rovnou na jinou pracovní plochu něčím jako `Super + Shift + 1`.

### Chce to trochu zvyku!

Chvíli trvá, než si na takovou navigaci po desktopu zvykneš, ale jakmile se to stane, bude těžké vracet se k tradičnímu desktopu ovládanému myší!
