# Navigace

Všechno v Omarchy se děje přes klávesnici — _VŠECHNO!_ Když se systém poprvé spustí, samotnou myší doslova nic nezmůžeš. Můžeš ale stisknout `Super + Space`, tím vyvoláš nabídku Omarchy, a odtud zvládneš skoro všechno.

Nabídka Omarchy ale ani nemá být většinu času hlavním způsobem ovládání systému. Umíme to rychleji! Všechny nejdůležitější aplikace jsou navázané přímo na jednotlivé klávesové zkratky. Terminál spustíš pomocí `Super + Return` a prohlížeč pomocí `Super + Shift + Return`. Zkus jedno po druhém a uvidíš kouzlo dlaždicového uspořádání Hyprlandu v akci:

 ![navigation-browser-terminal](images/navigation-browser-terminal.webp)

Pak můžeš stisknout `Super + J` a naskládat je na sebe místo vedle sebe:

 ![navigation-stacked](images/navigation-stacked.webp)

Stiskni `Super + J` znovu a vrátí se vedle sebe. Pak v prohlížeči zkus `Super + Shift + Arrow Right` a okna se prohodí.

Teď zkus `Super + Shift + T` a spusť monitor aktivity. Objeví se jako plovoucí okno s titulkovým pruhem, za který ho můžeš přetahovat, a s tlačítky pro minimalizaci, maximalizaci, ukotvení do dlaždic a zavření. Každé plovoucí okno ho dostane, ať je kdekoli. Do dlaždic ho dostaneš jeho tlačítkem pro dlaždice nebo pomocí `Super + T` (a dalším stisknutím ho zase uvolníš do plovoucího režimu, protože okno v dlaždicích titulkový pruh nemá). Teď stiskni `Super + Shift + F` a otevři správce souborů. Budeš mít pěkné uspořádání do čtyř:

 ![navigation-fourway-tiling](images/navigation-fourway-tiling.webp)

Mezi okny, které chceš mít aktivní, se pohybuješ pomocí `Super + Arrow`. Tím se přepne fokus a kurzor se přesune doprostřed nové aplikace. Na okraji obrazovky pokračuje na monitor na dané straně.

Když stiskneš `Super + Shift + 2`, přesuneš právě aktivní aplikaci na druhou pracovní plochu. `Super + Shift + 1` ji přesune zpět. (A `Super + Shift + Alt + 2` přesune právě aktivní aplikaci na druhou pracovní plochu, aniž bys na ni přepnul.)

S více monitory má každý monitor vlastní pracovní plochy 1 až 10. `Super + 2` přejde na druhou pracovní plochu monitoru, na kterém právě jsi, a horní lišta každého monitoru ukazuje jeho vlastní pracovní plochy a tu, kterou právě zobrazuje. `Super + Tab` cykluje pracovními plochami na monitoru, na kterém právě jsi. `Super + Shift + Ctrl + Arrows` přesune okno, na kterém právě jsi, na monitor v daném směru, na pracovní plochu, kterou právě zobrazuje, a `Super + Shift + Alt + Arrows` přesune pracovní plochu, na které právě jsi, na monitor v daném směru, kde získá stejné číslo, pokud je volné. Monitor si své pracovní plochy zachová, i když ho odpojíš: připojí se k jiné obrazovce, očíslované za těmi, které už má, a když se monitor vrátí, vrátí se pod svými starými čísly.

Když podržíš `Super` a myší klikneš na okno, můžeš měnit jeho umístění. Když podržíš `Super` a použiješ pravé tlačítko myši, můžeš oknu volně měnit velikost.

Okno zavřeš pomocí `Super + W` nebo `Super + Q` (a všechna okna pomocí `Ctrl + Alt + Delete`).

Můžeš také přejít na celou obrazovku pomocí `Super + F`, nebo jen na celou šířku (při zachování horní lišty) pomocí `Super + Alt + F`, anebo na celou obrazovku uvnitř okna pomocí `Super + Ctrl + F` (hodí se na YouTube!).

### Rozložení dwindle vs. posuvné rozložení

Výchozí rozložení Omarchy se jmenuje dwindle. Všechna okna, která otevřeš na jedné pracovní ploše, udržuje neustále viditelná, i kdyby je kvůli tomu muselo zmenšit.

 ![navigation-dwindle-layout](images/navigation-dwindle-layout.webp)

Můžeš si ale pracovní plochu přepnout i do posuvného rozložení, kde jsou okna seřazená vedle sebe až za viditelný okraj displeje. Nebo ji můžeš udělat plovoucí, kde se okna volně překrývají a umisťuješ si je sám.

Stisknutím `Super + L` přepneš jednu pracovní plochu na plovoucí, dalším stisknutím na posuvnou a třetím stisknutím ji vrátíš na dwindle. `Super + Alt + L` jimi prochází opačným směrem. Okno, které plove tak jako tak — takové, které jsi vyčlenil pomocí `Super + T`, nebo aplikace, která se vždy otevírá jako plovoucí — zůstane plovoucí, i když se pracovní plocha vrátí k dlaždicím. Horní lišta označuje pracovní plochu, na které právě jsi, jejím rozložením: čtvercem pro dwindle, trojúhelníkem pro plovoucí a kruhem pro posuvné. Kliknutí na tuto značku rozložení také cykluje, stejně jako klávesa displeje na noteboocích, které ji mají.

 ![navigation-scrolling-layout](images/navigation-scrolling-layout.webp)

Volba platí pro každou pracovní plochu zvlášť a zůstává zachovaná. Můžeš tak mít pracovní plochu 1 na dwindle pro prohlížení webu a pracovní plochu 2 na posuvném rozložení pro kód a po restartu se vrátí přesně tak.

Pokud chceš posuvné rozložení používat jako výchozí, můžeš to nastavit v `~/.config/hypr/looknfeel.lua`:

```lua
hl.config({
  general = {
    layout = "scrolling",
  },
})
```

### Plovoucí pracovní plochy

Plovoucí pracovní plocha funguje jako tradiční desktop: okna se překrývají a přesouváš si je a měníš jejich velikost sám. Každé okno dostane titulkový pruh v barvách tvého motivu s tlačítky pro minimalizaci, maximalizaci, ukotvení do dlaždic a zavření. `Super + M` minimalizuje i právě aktivní okno. Minimalizované okno čeká v docku; kliknutím na jeho aplikaci ho přivedeš zpět. Kliknutím na okno ho přeneseš do popředí. Velikost mu změníš z kterékoli hrany nebo rohu. Dvojklikem na titulkový pruh okno maximalizuješ tak, aby horní lišta zůstala vidět, a dalším dvojklikem mu vrátíš původní velikost. Chrome a další prohlížeče založené na Chromiu, Disks a Document Viewer titulkový pruh vynechávají a místo něj používají vlastní hlavičku; `Super + Alt + F` je maximalizuje a `Super + M` je minimalizuje.

Každá pracovní plocha má dock s tvými připnutými aplikacemi, vším, co právě běží, a mřížkou všech aplikací za tlačítkem aplikací, kterou otevírá i `Super + Alt + Space` a _Apps_ v nabídce Omarchy. Kliknutím pravým tlačítkem na aplikaci v mřížce, nebo stisknutím `Delete`, ji odinstaluješ. Kliknutím na aplikaci ji otevřeš, nebo přeneseš její okno do popředí; dalším kliknutím cykluješ jejími okny. Files přivede zpět jen okno z pracovní plochy, na které právě jsi, a jinak otevře nové, a Terminal a Agent vždy spustí další, i když minimalizované okno se vrátí jako první. Kliknutí prostředním tlačítkem otevře nové okno. Přetažením ikony podél docku ji přesuneš; přetažením běžící aplikace mezi ostatní ji tam zachováš. Kliknutím pravým tlačítkem aplikaci v docku ponecháš, odebereš ji z něj, nebo ji ukončíš. Dock zůstává zobrazený, dokud je pracovní plocha prázdná, a jakmile má pracovní plocha okno, skryje se, dokud ukazatel nedosáhne jejího okraje. Okno na celou obrazovku ho skryje úplně. Přetažením tlačítka aplikací k jinému okraji obrazovky tam dock přesuneš. Klikni na něj pravým tlačítkem pro _Position_, kde vybereš okraj, _Layout_, kde nastavíš výchozí rozložení stejně jako _Appearance > Workspace Layout_, a _Visibility_, kde dock necháš stále zobrazený, necháš ho skrýt první aplikací, nebo ho necháš stále skrytý. `omarchy dock visibility always` to nastaví z terminálu. Ikony stojí holé na tom, co je za nimi; _Backdrop_ ve stejné nabídce pod ně vloží rozmazanou polici, stejně jako _Appearance > Dock > Dock Backdrop_ a `omarchy dock backdrop on`. Pozice je také pod _Appearance > Dock > Dock Position_ a `omarchy dock position left` ji nastaví z terminálu. Aplikace, které si v docku ponecháš, jsou vybledlé, dokud neběží. Dock vypneš pomocí _Appearance > Dock > Dock Visibility > Disable Dock_ nebo `omarchy dock visibility off`.

Nové pracovní plochy a všechny, kterým jsi pomocí `Super + L` nedal vlastní rozložení, používají výchozí rozložení. Změna výchozího rozložení na něj resetuje každou pracovní plochu bez oken, zatímco plocha s okny si zachová rozložení, které má. Okno minimalizované do docku se stále počítá jako okno na pracovní ploše, kterou opustilo. Vyber ho pod _Appearance > Workspace Layout_: Tiling, Floating, nebo Scrolling. `omarchy hyprland workspace layout default scrolling` to nastaví z terminálu.

### Seskupování oken

Okna můžeš seskupovat pomocí `Super + G`. Jakmile jsi ve skupině, každé okno, které spustíš, dokud je aktivní, bude do skupiny patřit. Mezi těmito seskupenými okny se můžeš pohybovat pomocí `Super + Ctrl + Arrow Left/Right` nebo `Super + Alt + 1/2/3/4` a přejít přímo na seskupená okna v pořadí.

Okno můžeš ze skupiny vyjmout pomocí `Super + Alt + G`, nebo celou skupinu rozložit dalším stisknutím `Super + G`. A nakonec můžeš okna mimo skupinu přesunout do ní pomocí `Super + Alt + Arrows`.

### Vyčleňování oken

Okno můžeš vyčlenit z jeho přiřazení k pracovní ploše pomocí `Super + O`. Tím ho připneš jako plovoucí okno, které tě následuje na kteroukoli pracovní plochu, kam přejdeš. Skvělé pro videopřehrávače a podobně.

 ![navigation-popped-window](images/navigation-popped-window.webp)

### Pracovní plocha scratchpad

Existuje speciální pracovní plocha scratchpad v plné velikosti, která překrývá pracovní plochu, na které právě jsi. K tomu, co na ní je, se dostaneš pomocí `Super + S` a okna tam umisťuješ pomocí `Super + Alt + S`.

Hodí se pro ovládací prvky nebo terminál, se kterým chceš rychle pracovat, aniž bys opustil aktuální pracovní plochu.

### Konzole Quake

Nakonec je tu konzole Quake s poloviční výškou, která sjede dolů přes pracovní plochu, na které právě jsi. Přepínáš ji pomocí `Super + the key above Tab` (na amerických rozloženích grave) a okno tam umístíš pomocí `Super + Shift + the key above Tab`.

Při prvním otevření spustí tvého výchozího agenta, nebo tě požádá, abys si jednoho vybral, pokud sis ještě žádného nezvolil. Dokud konzole drží jediné okno, sjede dolů jako vycentrovaný panel, místo aby se roztáhla přes celou obrazovku. Přidej na ni druhou aplikaci a vrátí se na celou šířku, aby měly obě místo vedle sebe.

Okno ze scratchpadu i z konzole přesuneš tak, že ho pošleš přímo na jinou pracovní plochu, třeba pomocí `Super + Shift + 1`.

### Chce to trochu zvyku!

Chvíli trvá, než si na takovou navigaci desktopem zvykneš, ale jakmile se to stane, bude těžké vracet se k tradičnímu desktopu ovládanému myší!
