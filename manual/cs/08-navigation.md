# Okna a pracovní plochy

Omarchy je dlaždicová plocha: okna se sama uspořádávají tak, aby vyplnila obrazovku, místo aby se překrývala, a vy se mezi nimi a mezi pracovními plochami (virtuálními plochami) pohybujete z klávesnice. Všechno v Omarchy probíhá přes klávesnici. _VŠECHNO!_

Když se systém poprvé spustí, dostanete prázdnou pracovní plochu s horní lištou a dockem a můžete kliknout na aplikaci v docku nebo na logo Omarchy v horní liště. Rychlý způsob je ale stisknout `Super + Space`, čímž odkryjete nabídku Omarchy, a odtud můžete dělat skoro všechno.

![Prázdná pracovní plocha s horní lištou nahoře a dockem připnutých aplikací dole](images/navigation-dock.webp)

Ale nabídka Omarchy ani nemá být hlavním způsobem ovládání systému po většinu času. Můžete být ještě rychlejší! Všechny nejdůležitější aplikace jsou vázané přímo na jednotlivé klávesové zkratky. Terminál spustíte pomocí `Super + Return` a prohlížeč pomocí `Super + Shift + Return`. Zkuste jedno po druhém a uvidíte kouzlo dlaždicování Hyprlandu v akci:

![Prohlížeč a terminál v dlaždicích vedle sebe](images/navigation-browser-terminal.webp)

Pak můžete stisknout `Super + J` a naskládat je na sebe místo vedle sebe:

![Prohlížeč naskládaný na terminálu](images/navigation-stacked.webp)

Dalším stisknutím `Super + J` je vrátíte do pozic vedle sebe. Pak zkuste `Super + Shift + Arrow Right` v prohlížeči a prohoďte okna.

Nyní zkuste `Super + Shift + T` a spusťte Activity Monitor. Objeví se jako plovoucí okno s titulkovým pruhem, za který ho můžete přetahovat, a s tlačítky pro minimalizaci, maximalizaci, přepnutí na dlaždice a zavření. Každé plovoucí okno jeden takový pruh dostane, ať je kdekoli. Můžete ho přepnout na dlaždici pomocí jeho tlačítka pro dlaždice nebo `Super + T` (a dalším stisknutím ho zase uděláte plovoucím, protože dlaždicové okno titulkový pruh nemá). Nyní stiskněte `Super + Shift + F` a otevřete správce souborů. Budete mít pěkné uspořádání do čtyř:

![Čtyři okna v dlaždicích: prohlížeč, terminál, Activity Monitor a správce souborů](images/navigation-fourway-tiling.webp)

### Pohyb po ploše

Toto jsou klávesové zkratky, které budete používat celý den. Úplný seznam je v [klávesových zkratkách](10-hotkeys.md) a `Super + K` ho zobrazí na obrazovce.

| Klávesová zkratka | Funkce |
| --- | --- |
| `Super + Arrow` | Přesune zaměření na okno v daném směru. Kurzor se přesune do jeho středu a na okraji obrazovky zaměření pokračuje na monitor na dané straně |
| `Super + Shift + Arrow` | Prohodí okno s oknem v daném směru |
| `Super + 2` | Přejde na druhou pracovní plochu |
| `Super + Shift + 2` | Přesune zaměřené okno na druhou pracovní plochu (`Super + Shift + 1` ho přesune zpět) |
| `Super + Shift + Alt + 2` | Přesune zaměřené okno na druhou pracovní plochu, aniž by na ni přepnulo |
| `Super + W` nebo `Super + Q` | Zavře okno |
| `Ctrl + Alt + Delete` | Zavře všechna okna |
| `Super + F` | Celá obrazovka |
| `Super + Alt + F` | Plná šířka při zachování horní lišty |
| `Super + Ctrl + F` | Celá obrazovka uvnitř okna (skvělé pro YouTube!) |

Pokud podržíte `Super` a myší kliknete na okno, budete moct změnit, kde okno sedí. Pokud podržíte `Super` a použijete pravé tlačítko myši, můžete okno libovolně měnit velikost.

### Více než jeden monitor

S více než jedním monitorem má každý monitor svých vlastních pracovních ploch 1 až 10 a horní lišta každého monitoru ukazuje jeho vlastní pracovní plochy a tu, kterou právě zobrazuje.

- `Super + 2` přejde na druhou pracovní plochu monitoru, na kterém jste.
- `Super + Tab` prochází pracovní plochy na monitoru, na kterém jste.
- `Super + Shift + Ctrl + Arrows` přesune okno, na kterém jste, na monitor v daném směru, na pracovní plochu, kterou tento monitor zobrazuje.
- `Super + Shift + Alt + Arrows` přesune pracovní plochu, na které jste, na monitor v daném směru, kde získá stejné číslo, pokud je volné.

Monitor si své pracovní plochy zachová, i když ho odpojíte: připojí se k jiné obrazovce, očíslované až za těmi, které už má, a když se monitor vrátí, vrátí se pod svými starými čísly.

### Rozložení dwindle versus posuvné rozložení

Výchozí rozložení Omarchy se nazývá dwindle. Všechna okna, která otevřete na jedné pracovní ploše, udržuje neustále viditelná, i kdyby je kvůli tomu muselo zmenšit.

![Rozložení dwindle se třemi okny sdílejícími jednu pracovní plochu](images/navigation-dwindle-layout.webp)

Ale můžete se také rozhodnout změnit pracovní plochu na posuvné rozložení, kde jsou okna seřazená vedle sebe až za viditelný okraj displeje. Nebo ji můžete udělat plovoucí, kde se okna volně překrývají a umisťujete je sami.

![Posuvné rozložení se dvěma okny na plnou výšku a upozorněním, že rozložení pracovní plochy je nastaveno na posuvné](images/navigation-scrolling-layout.webp)

Stisknutím `Super + L` jednu pracovní plochu přepnete na plovoucí, dalším stisknutím na posuvnou a třetím stisknutím ji vrátíte na dwindle. `Super + Alt + L` jimi prochází opačným směrem.

Horní lišta označuje pracovní plochu, na které jste, podle jejího rozložení: čtverec pro dwindle, trojúhelník pro plovoucí a kruh pro posuvné. Kliknutím na tuto značku rozložení také cyklicky přepnete a stejně funguje i klávesa displeje na noteboocích, které ji mají.

Volba platí pro každou pracovní plochu zvlášť a zůstává zachovaná. Můžete si tedy nechat pracovní plochu 1 na dwindle pro prohlížení webu a pracovní plochu 2 na posuvném rozložení pro kód a po restartu se vrátí právě takto.

Okno, které plave tak jako tak (to, které jste vysunuli ven pomocí `Super + T`, nebo aplikace, která se vždy otevírá jako plovoucí), zůstane plovoucí, i když se pracovní plocha vrátí k dlaždicování.

### Výchozí rozložení

Nové pracovní plochy a všechny, kterým jste pomocí `Super + L` nedali vlastní rozložení, používají výchozí rozložení. Vyberete ho v nabídce _Vzhled > Rozložení pracovní plochy_: Dlaždice, Plovoucí nebo Posuvné. Příkaz `omarchy hyprland workspace layout default scrolling` ho nastaví z terminálu.

Změna výchozího rozložení na něj resetuje každou pracovní plochu bez oken, zatímco plocha s okny si zachová rozložení, které má. Okno minimalizované do docku se stále počítá jako okno na pracovní ploše, kterou opustilo.

### Plovoucí pracovní plochy

Plovoucí pracovní plocha funguje jako tradiční desktop: okna se překrývají a sami je přesouváte a měníte jejich velikost. Každé okno dostane titulkový pruh v barvách vašeho motivu s tlačítky pro minimalizaci, maximalizaci, přepnutí na dlaždice a zavření.

![Plovoucí pracovní plocha s překrývajícími se okny, z nichž každé má titulkový pruh a tlačítka pro minimalizaci, maximalizaci, přepnutí na dlaždice a zavření](images/navigation-floating-workspace.webp)

- Kliknutím na okno ho přenesete dopředu.
- Měňte jeho velikost z libovolné hrany nebo rohu.
- Dvojklikem na titulkový pruh okno maximalizujete, přičemž horní lišta zůstane viditelná, a dalším dvojklikem mu vrátíte původní velikost.
- `Super + M` také minimalizuje zaměřené okno. Minimalizované okno čeká v docku; kliknutím na jeho aplikaci ho přivedete zpět.

Chrome a další prohlížeče založené na Chromiu dostanou stejný titulkový pruh, protože je Omarchy nastavuje tak, aby používaly systémový titulkový pruh. Prohlížeč, který jste přepnuli zpět na jeho vlastní rám, titulkový pruh přeskočí a místo něj použije vlastní záhlaví; `Super + Alt + F` ho maximalizuje a `Super + M` ho minimalizuje.

### Dock

Každá pracovní plocha má dock s vašimi připnutými aplikacemi, vším, co právě běží, a tlačítkem aplikací, které otevírá mřížku všech aplikací. Tuto mřížku otevře také `Super + Alt + Space` a položka _Aplikace_ v nabídce Omarchy. Dock zůstává venku, dokud je pracovní plocha prázdná, a jakmile má pracovní plocha okno, skryje se, dokud ukazatel nedosáhne její hrany. Okno na celou obrazovku ho skryje úplně.

![Dock zobrazený přes dvě okna v dlaždicích, správce souborů a Neovim](images/navigation-dock-windows.webp)

![Mřížka aplikací s vyhledávacím polem a ikonou pro každou nainstalovanou aplikaci](images/navigation-apps-grid.webp)

| Udělejte toto | Výsledek |
| --- | --- |
| Klikněte na aplikaci | Otevře ji, nebo přenese její okno dopředu. Dalším kliknutím procházíte její okna |
| Prostředním tlačítkem klikněte na aplikaci | Otevře nové okno |
| Klikněte pravým tlačítkem na aplikaci | Necháte ji v docku, odstraníte ji z něj, nebo ji ukončíte |
| Přetáhněte ikonu podél docku | Přesunete ji. Přetažením běžící aplikace mezi ostatní ji tam zachováte |
| Přetáhněte tlačítko aplikací směrem k jinému okraji obrazovky | Přesunete tam dock |
| Klikněte pravým tlačítkem na tlačítko aplikací | Nastavíte _Polohu_, _Rozložení_, _Viditelnost_ a _Pozadí_ |
| Klikněte pravým tlačítkem na aplikaci v mřížce, nebo stiskněte `Delete` | Odinstalujete ji |

Několik aplikací na kliknutí odpovídá jinak. Files přivede zpět pouze okno z pracovní plochy, na které jste, a jinak otevře nové. Terminal a Agent vždy spustí další okno, pokud se ovšem nejdřív nevrátí minimalizované okno. Aplikace, které si necháváte v docku, jsou vybledlé, dokud neběží.

Nabídka tlačítka aplikací, položka _Vzhled_ v nabídce Omarchy a příkazy v terminálu mění všechna stejná nastavení:

| Nastavení | Co dělá | V nabídce Omarchy | Z terminálu |
| --- | --- | --- | --- |
| _Poloha_ | Vybere okraj obrazovky, na kterém dock sedí | _Vzhled > Dock > Poloha_ | `omarchy dock position left` |
| _Rozložení_ | Nastaví [výchozí rozložení](#the-default-layout) | _Vzhled > Rozložení pracovní plochy_ | `omarchy hyprland workspace layout default scrolling` |
| _Viditelnost_ | Nechá dock stále zapnutý, nechá ho skrýt první aplikací, nebo ho nechá stále skrytý | _Vzhled > Dock > Viditelnost_ | `omarchy dock visibility always` |
| _Pozadí_ | Nechá ikony stále _Skleněné_ nebo _Průhledné_ | _Vzhled > Dock > Pozadí_ | `omarchy dock background glassy` |

Pokud nenastavíte pozadí, ikony stojí holé na prázdné pracovní ploše a na skleněné polici, která rozmaže vše za nimi, jakmile má pracovní plocha okno.

Chcete-li dock vypnout, použijte _Vzhled > Dock > Viditelnost > Vypnout_ nebo `omarchy dock visibility off`.

### Seskupování oken

Skupina je několik oken sdílejících jednu dlaždici, jako karty. Okna seskupíte pomocí `Super + G`. Jakmile jste ve skupině, každé okno, které spustíte, dokud je skupina aktivní, bude do skupiny patřit. Mezi těmito seskupenými okny se můžete pohybovat pomocí `Super + Ctrl + Arrow Left/Right` nebo `Super + Alt + 1/2/3/4`, čímž přejdete přímo na seskupená okna v pořadí.

Okno můžete ze seskupení přesunout ven pomocí `Super + Alt + G`, nebo celou skupinu rozebrat dalším stisknutím `Super + G`. Nakonec můžete okna mimo skupinu přesunout do ní pomocí `Super + Alt + Arrows`.

### Vysouvání oken ven

Okno můžete vysunout ven z jeho přiřazení k pracovní ploše pomocí `Super + O`. Tím ho připnete jako plovoucí okno, které vás následuje na každou pracovní plochu, na kterou přejdete. Skvělé pro přehrávače videa a podobně.

![Activity Monitor vysunutý ven a plovoucí nad dvěma okny v dlaždicích](images/navigation-popped-window.webp)

### Pracovní plocha scratchpad

Existuje speciální pracovní plocha scratchpad v plné velikosti, která překrývá pracovní plochu, na které právě jste. K tomu, co je na ní, se dostanete pomocí `Super + S` a okna tam umisťujete pomocí `Super + Alt + S`.

Dobře se hodí pro ovládací prvky nebo terminál, se kterými chcete rychle pracovat, aniž byste opustili aktuální pracovní plochu.

### Konzole Quake

Nakonec je tu konzole Quake s poloviční výškou, která se spustí dolů přes pracovní plochu, na které právě jste. Přepnete ji pomocí `Super + the key above Tab` (na amerických rozloženích grave) a okno tam umístíte pomocí `Super + Shift + the key above Tab`.

Když se otevře poprvé, spustí vašeho výchozího [agenta](32-ai.md), nebo vás vyzve, abyste si jednoho vybrali, pokud jste si ještě žádného nezvolili. Dokud konzole obsahuje jediné okno, spouští se dolů jako vycentrovaný panel, místo aby se rozprostírala přes celou obrazovku. Umístěte na ni druhou aplikaci a vrátí se na plnou šířku, aby obě měly místo sedět vedle sebe.

Chcete-li okno přesunout pryč ze scratchpadu nebo z konzole, pošlete ho přímo na jinou pracovní plochu něčím jako `Super + Shift + 1`.

### Chce to trochu zvyku!

Chvilku trvá, než si na takovou navigaci po ploše zvyknete, ale jakmile si zvyknete, bude těžké vrátit se k tradičnímu desktopu ovládanému myší!
