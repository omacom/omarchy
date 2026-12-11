# Okna a pracovní plochy

Omarchy je dlaždicová plocha: okna se sama uspořádají tak, aby vyplnila obrazovku, místo aby se překrývala, a mezi nimi i mezi pracovními plochami (virtuálními plochami) se pohybujete z klávesnice. Vše v Omarchy se děje přes klávesnici. _VŠECHNO!_

Když se systém poprvé spustí, dostanete prázdnou pracovní plochu s horní lištou a dokem a můžete kliknout na aplikaci v doku nebo na logo Omarchy v horní liště. Rychlá cesta je ale stisknout `Super + Space` a vyvolat tak nabídku Omarchy, odkud zvládnete skoro všechno.

![Prázdná pracovní plocha s horní lištou nahoře a dokem připnutých aplikací dole](images/navigation-dock.webp)

Nabídka Omarchy ale ani nemá být hlavním způsobem ovládání systému po většinu času. Můžete být ještě rychlejší! Všechny nejdůležitější aplikace jsou vázané přímo na jednotlivé klávesové zkratky. Terminál spustíte pomocí `Super + Return` a prohlížeč pomocí `Super + Shift + Return`. Zkuste jedno po druhém a uvidíte kouzlo dlaždicového uspořádání Hyprland v akci:

![Prohlížeč a terminál jako dlaždice vedle sebe](images/navigation-browser-terminal.webp)

Pak můžete stisknout `Super + J` a naskládat je na sebe místo vedle sebe:

![Prohlížeč naskládaný na terminálu](images/navigation-stacked.webp)

Znovu stiskněte `Super + J` a vrátíte je do pozic vedle sebe. Pak zkuste `Super + Shift + Arrow Right`, když jste v prohlížeči, a okna prohoďte.

Teď zkuste `Super + Shift + T` a spusťte Sledování aktivity. Objeví se jako plovoucí okno s titulním pruhem, za který ho můžete táhnout, a s tlačítky pro minimalizaci, maximalizaci, dlaždicové umístění a zavření. Každé plovoucí okno ho dostane, ať je kdekoli. Můžete ho umístit jako dlaždici pomocí jeho tlačítka pro dlaždice nebo `Super + T` (a stisknout totéž znovu, aby bylo zase plovoucí, protože dlaždicové okno titulní pruh nemá). Teď stiskněte `Super + Shift + F` a otevřete správce souborů. Budete mít pěkné rozložení do čtyř:

![Čtyři okna jako dlaždice: prohlížeč, terminál, sledování aktivity a správce souborů](images/navigation-fourway-tiling.webp)

### Pohyb po ploše

Toto jsou klávesové zkratky, které budete používat celý den. Úplný seznam je v [klávesových zkratkách](10-hotkeys.md) a `Super + K` ho zobrazí na obrazovce.

| Klávesová zkratka | Funkce |
| --- | --- |
| `Super + Arrow` | Přesune zaměření na okno v daném směru. Kurzor se přesune do jeho středu a na okraji obrazovky zaměření pokračuje na monitor na dané straně |
| `Super + Shift + Arrow` | Prohodí okno s oknem v daném směru |
| `Super + 2` | Přejde na druhou pracovní plochu |
| `Super + Shift + 2` | Přesune zaměřené okno na druhou pracovní plochu (`Super + Shift + 1` ho přesune zpět) |
| `Super + Shift + Alt + 2` | Přesune zaměřené okno na druhou pracovní plochu, aniž na ni přepne |
| `Super + W` nebo `Super + Q` | Zavře okno |
| `Ctrl + Alt + Delete` | Zavře všechna okna |
| `Super + F` | Celá obrazovka |
| `Super + Alt + F` | Celá šířka, horní lišta zůstane |
| `Super + Ctrl + F` | Celá obrazovka uvnitř okna (skvělé pro YouTube!) |

Když podržíte `Super` a myší kliknete na okno, budete moct změnit, kde sedí. Když podržíte `Super` a použijete pravé tlačítko myši, můžete okno libovolně měnit velikost.

### Více než jeden monitor

U více monitorů má každý monitor své vlastní pracovní plochy 1 až 10 a horní lišta každého monitoru zobrazuje jeho vlastní pracovní plochy a tu, kterou právě zobrazuje.

- `Super + 2` přejde na druhou pracovní plochu monitoru, na kterém jste.
- `Super + Tab` prochází pracovní plochy na monitoru, na kterém jste.
- `Super + Shift + Ctrl + Arrows` přesune okno, na kterém jste, na monitor v daném směru, na pracovní plochu, kterou zobrazuje.
- `Super + Shift + Alt + Arrows` přesune pracovní plochu, na které jste, na monitor v daném směru, kde získá stejné číslo, pokud je volné.

Monitor si své pracovní plochy ponechá, když ho odpojíte: připojí se k jiné obrazovce, očíslované až za těmi, které už má, a když se monitor vrátí, vrátí se pod svá stará čísla.

### Rozložení dwindle vs. scrolling

Výchozí rozložení Omarchy se nazývá dwindle. Udržuje všechna okna, která otevřete na jedné pracovní ploše, neustále viditelná, i kdyby je měla zmenšit.

![Rozložení dwindle se třemi okny sdílejícími jednu pracovní plochu](images/navigation-dwindle-layout.webp)

Ale můžete se také rozhodnout změnit pracovní plochu na posuvné rozložení, kde jsou okna seřazená vedle sebe až za viditelný okraj displeje. Nebo z ní můžete udělat plovoucí, kde se okna volně překrývají a umisťujete je sami.

![Posuvné rozložení se dvěma okny na celou výšku a upozorněním, že rozložení pracovní plochy je nastavené na posuvné](images/navigation-scrolling-layout.webp)

Stisknutí `Super + L` změní jednu pracovní plochu na plovoucí, další stisknutí ji změní na posuvnou a třetí stisknutí ji vrátí na dwindle. `Super + Alt + L` je prochází opačným směrem.

Horní lišta označuje pracovní plochu, na které jste, jejím rozložením: čtverec pro dwindle, trojúhelník pro plovoucí a kruh pro posuvné. Kliknutí na tuto značku také přepíná rozložení, stejně jako klávesa displeje na noteboocích, které ji mají.

Volba je pro každou pracovní plochu zvlášť a zůstává. Můžete si tak nechat plochu 1 na dwindle pro prohlížení webu a plochu 2 na scrolling pro kód a po restartu se vrátí právě tak.

Okno, které plave tak jako tak (to, které jste vysunuli ven pomocí `Super + T`, nebo aplikace, která se vždy otevírá jako plovoucí), zůstane plovoucí, i když se pracovní plocha vrátí k dlaždicím.

### Výchozí rozložení

Nové pracovní plochy a všechny, kterým jste pomocí `Super + L` nedali vlastní rozložení, používají výchozí rozložení. Vyberete ho v _Appearance > Workspace Layout_: Tiling, Floating nebo Scrolling. `omarchy hyprland workspace layout default scrolling` ho nastaví z terminálu.

Změna výchozího rozložení resetuje každou pracovní plochu bez oken na něj, zatímco plocha s okny si zachová rozložení, které má. Okno minimalizované do doku se stále počítá jako okno na pracovní ploše, kterou opustilo.

### Plovoucí pracovní plochy

Plovoucí pracovní plocha funguje jako tradiční plocha: okna se překrývají a sami je přesouváte a měníte jejich velikost. Každé okno dostane titulní pruh v barvách vašeho motivu s tlačítky pro minimalizaci, maximalizaci, dlaždicové umístění a zavření.

![Plovoucí pracovní plocha s překrývajícími se okny, každé s titulním pruhem a tlačítky pro minimalizaci, maximalizaci, dlaždicové umístění a zavření](images/navigation-floating-workspace.webp)

- Klikněte na okno a přeneste ho dopředu.
- Měňte jeho velikost z libovolné hrany nebo rohu.
- Dvojklikem na titulní pruh okno maximalizujete, přičemž horní lišta zůstane vidět, a dalším dvojklikem mu vrátíte jeho starou velikost.
- `Super + M` také minimalizuje zaměřené okno. Minimalizované okno čeká v doku; klikněte na jeho aplikaci a přinesete ho zpět.

Chrome a další prohlížeče založené na Chromium dostanou stejný titulní pruh, protože je Omarchy nastaví tak, aby používaly systémový titulní pruh. Prohlížeč, který jste přepnuli zpět na jeho vlastní rám, titulní pruh přeskočí a místo něj používá vlastní záhlaví; `Super + Alt + F` ho maximalizuje a `Super + M` ho minimalizuje.

### Dok

Každá pracovní plocha má dok s vašimi připnutými aplikacemi, vším, co běží, a tlačítkem aplikací, které otevírá mřížku všech aplikací. `Super + Alt + Space` a _Apps_ v nabídce Omarchy tuto mřížku otevírají také. Dok zůstává venku, když je pracovní plocha prázdná, a jakmile má pracovní plocha okno, skryje se, dokud ukazatel nedosáhne její hrany. Okno přes celou obrazovku ho skryje úplně.

![Dok zobrazený přes dvě okna jako dlaždice, správce souborů a Neovim](images/navigation-dock-windows.webp)

![Mřížka aplikací s vyhledávacím polem a ikonou pro každou nainstalovanou aplikaci](images/navigation-apps-grid.webp)

| Udělejte toto | K čemu |
| --- | --- |
| Klikněte na aplikaci | Otevře ji nebo přenese její okno dopředu. Dalším kliknutím procházíte její okna |
| Klikněte prostředním tlačítkem na aplikaci | Otevře nové okno |
| Klikněte pravým tlačítkem na aplikaci | Ponecháte ji v doku, vyndáte ji z něj nebo ji ukončíte |
| Přetáhněte ikonu podél doku | Přesune ji. Přetažením běžící aplikace mezi ostatní ji tam ponecháte |
| Přetáhněte tlačítko aplikací směrem k jinému okraji obrazovky | Přesune tam dok |
| Klikněte pravým tlačítkem na tlačítko aplikací | Nastavíte _Position_, _Layout_, _Visibility_ a _Background_ |
| Klikněte pravým tlačítkem na aplikaci v mřížce nebo stiskněte `Delete` | Odinstalujete ji |

Několik aplikací odpovídá na kliknutí jinak. Files přinese zpět pouze okno z pracovní plochy, na které jste, a jinak otevře nové. Terminal a Agent vždy spustí další okno, i když minimalizované okno se vrátí jako první. Aplikace, které si necháváte v doku, jsou vybledlé, dokud neběží.

Nabídka tlačítka aplikací, _Appearance_ v nabídce Omarchy a příkazy v terminálu mění všechna stejná nastavení:

| Nastavení | Co dělá | V nabídce Omarchy | Z terminálu |
| --- | --- | --- | --- |
| _Position_ | Vybírá okraj obrazovky, u kterého dok sedí | _Appearance > Dock > Dock Position_ | `omarchy dock position left` |
| _Layout_ | Nastavuje [výchozí rozložení](#the-default-layout) | _Appearance > Workspace Layout_ | `omarchy hyprland workspace layout default scrolling` |
| _Visibility_ | Udržuje dok stále zapnutý, nechá ho skrýt první aplikací, nebo ho udržuje stále skrytý | _Appearance > Dock > Dock Visibility_ | `omarchy dock visibility always` |
| _Background_ | Udržuje ikony vždy _Glassy_ nebo _Clear_ | _Appearance > Dock > Dock Background_ | `omarchy dock background glassy` |

Pokud nenastavíte pozadí, stojí ikony na prázdné pracovní ploše jen tak, a jakmile má pracovní plocha okno, na skleněné polici, která rozostří vše, co je za nimi.

Dok vypnete pomocí _Appearance > Dock > Dock Visibility > Disable Dock_ nebo `omarchy dock visibility off`.

### Seskupování oken

Skupina je několik oken sdílejících jednu dlaždici, jako karty. Okna seskupíte pomocí `Super + G`. Jakmile jste ve skupině, každé okno, které spustíte, když je aktivní, bude do skupiny patřit. Mezi těmito seskupenými okny se můžete pohybovat pomocí `Super + Ctrl + Arrow Left/Right` nebo `Super + Alt + 1/2/3/4` a přejít přímo na seskupená okna v pořadí.

Okno můžete ze seskupení přesunout ven pomocí `Super + Alt + G` nebo celou skupinu rozebrat dalším stisknutím `Super + G`. Nakonec můžete okna mimo skupinu přesunout do ní pomocí `Super + Alt + Arrows`.

### Vysunutí oken

Okno můžete pomocí `Super + O` vysunout z jeho přiřazení k pracovní ploše. Tím ho připnete jako plovoucí okno, které vás následuje, na kteroukoli pracovní plochu přejdete. Skvělé pro přehrávače videa a podobně.

![Sledování aktivity vysunuté ven a plovoucí nad dvěma okny jako dlaždicemi](images/navigation-popped-window.webp)

### Pracovní plocha scratchpad

Existuje speciální pracovní plocha scratchpad v plné velikosti, která překryje kteroukoli pracovní plochu, na které právě jste. K tomu, co je na ní, se dostanete pomocí `Super + S` a okna tam umisťujete pomocí `Super + Alt + S`.

Dobře se hodí pro ovládací prvky nebo terminál, se kterým chcete rychle pracovat, aniž opustíte aktuální pracovní plochu.

### Konzole Quake

Nakonec je tu konzole Quake s poloviční výškou, která se vysune dolů přes kteroukoli pracovní plochu, na které právě jste. Přepínáte ji pomocí `Super + the key above Tab` (na amerických rozloženích grave) a okno tam umístíte pomocí `Super + Shift + the key above Tab`.

Poprvé, když se otevře, spustí vašeho výchozího [agenta](32-ai.md), nebo vás požádá, abyste si jednoho vybrali, pokud jste si ještě žádného nezvolili. Dokud konzole drží jediné okno, vysouvá se jako vycentrovaný panel, místo aby se táhla přes celou obrazovku. Umístěte na ni druhou aplikaci a vrátí se na plnou šířku, aby ty dvě měly místo sedět vedle sebe.

Chcete-li okno přesunout pryč ze scratchpadu nebo z konzole, pošlete ho přímo na jinou pracovní plochu něčím jako `Super + Shift + 1`.

### Chce to trochu zvyku!

Chvíli trvá, než si zvyknete pohybovat se po ploše takto, ale jakmile si zvyknete, bude těžké vrátit se k tradiční ploše ovládané myší!
