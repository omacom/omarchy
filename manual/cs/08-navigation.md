# Okna a pracovní plochy

Omarchy je dlaždicová plocha: okna se sama uspořádají tak, aby vyplnila obrazovku, místo aby se překrývala, a mezi nimi i mezi pracovními plochami (virtuálními plochami) se pohybujete z klávesnice. Všechno v Omarchy se děje přes klávesnici. _VŠECHNO!_

Když se systém poprvé spustí, dostanete prázdnou pracovní plochu s horní lištou a dokem a můžete kliknout na aplikaci v doku nebo na logo Omarchy v horní liště. Rychlý způsob je ale stisknout `Super + Space`, tím vyvoláte nabídku Omarchy a odtud můžete dělat skoro všechno.

![Prázdná pracovní plocha s horní lištou nahoře a dokem s připnutými aplikacemi dole](images/navigation-dock.webp)

Ale nabídka Omarchy ani nemá být hlavním způsobem, jak systém většinu času ovládat. Můžete být ještě rychlejší! Všechny nejdůležitější aplikace jsou vázané přímo na jednotlivé klávesové zkratky. Terminál spustíte pomocí `Super + Return` a prohlížeč pomocí `Super + Shift + Return`. Zkuste jedno po druhém a uvidíte kouzlo dlaždicového uspořádání Hyprlandu v akci:

![Prohlížeč a terminál dlaždicově vedle sebe](images/navigation-browser-terminal.webp)

Pak můžete stisknout `Super + J` a naskládat je na sebe místo vedle sebe:

![Prohlížeč naskládaný na terminálu](images/navigation-stacked.webp)

Stiskněte `Super + J` znovu a vrátíte je do pozic vedle sebe. Pak zkuste `Super + Shift + Arrow Right` v prohlížeči a okna prohoďte.

Nyní zkuste `Super + Shift + T` a spusťte Monitor aktivity. Ten se objeví jako plovoucí okno s titulkovým pruhem, za který ho můžete táhnout, a s tlačítky pro minimalizaci, maximalizaci, dlaždicové uspořádání a zavření. Každé plovoucí okno ho dostane, ať je kdekoli. Můžete ho uspořádat jako dlaždici pomocí jeho tlačítka pro dlaždice nebo `Super + T` (a stisknout to znovu, aby bylo zase plovoucí, protože dlaždicové okno nemá titulkový pruh). Nyní stiskněte `Super + Shift + F` a otevřete správce souborů. Budete mít pěkné uspořádání do čtyř:

![Čtyři dlaždicová okna: prohlížeč, terminál, monitor aktivity a správce souborů](images/navigation-fourway-tiling.webp)

### Pohyb po ploše

Tohle jsou klávesové zkratky, které budete používat celý den. Úplný seznam je v [klávesové zkratky](10-hotkeys.md) a `Super + K` ho ukáže na obrazovce.

| Klávesová zkratka | Funkce |
| --- | --- |
| `Super + Arrow` | Přesunout zaměření na okno v daném směru. Kurzor se přesune do jeho středu a na okraji obrazovky zaměření pokračuje na monitor na dané straně |
| `Super + Shift + Arrow` | Prohodit okno s oknem v daném směru |
| `Super + 2` | Přejít na druhou pracovní plochu |
| `Super + Shift + 2` | Přesunout zaměřené okno na druhou pracovní plochu (`Super + Shift + 1` ho přesune zpět) |
| `Super + Shift + Alt + 2` | Přesunout zaměřené okno na druhou pracovní plochu bez přepnutí na ni |
| `Super + W` or `Super + Q` | Zavřít okno |
| `Ctrl + Alt + Delete` | Zavřít všechna okna |
| `Super + F` | Na celou obrazovku |
| `Super + Alt + F` | Na celou šířku, horní lišta zůstane |
| `Super + Ctrl + F` | Na celou obrazovku uvnitř okna (dobré pro YouTube!) |

Pokud podržíte `Super` a myší kliknete na okno, budete moci přeuspořádat, kde sedí. Pokud podržíte `Super` a použijete pravé tlačítko myši, můžete okno volně měnit velikost.

### Více než jeden monitor

S více než jedním monitorem má každý monitor své vlastní pracovní plochy 1 až 10 a horní lišta každého monitoru ukazuje jeho vlastní pracovní plochy a tu, kterou právě zobrazuje.

- `Super + 2` přejde na druhou pracovní plochu monitoru, na kterém jste.
- `Super + Tab` prochází pracovní plochy na monitoru, na kterém jste.
- `Super + Shift + Ctrl + Arrows` přesune okno, na kterém jste, na monitor v daném směru, na pracovní plochu, kterou zobrazuje.
- `Super + Shift + Alt + Arrows` přesune pracovní plochu, na které jste, na monitor v daném směru, kde získá stejné číslo, pokud je volné.

Monitor si své pracovní plochy ponechá, když ho odpojíte: připojí se k jiné obrazovce, očíslované za těmi, které už má, a když se monitor vrátí, vrátí se pod svá stará čísla.

### Dwindle vs. posuvné rozložení

Výchozí rozložení Omarchy se nazývá dwindle. Udržuje všechna okna, která otevřete na jedné pracovní ploše, neustále viditelná, i kdyby je muselo zmenšit.

![Rozložení dwindle se třemi okny sdílejícími jednu pracovní plochu](images/navigation-dwindle-layout.webp)

Můžete se ale také rozhodnout změnit pracovní plochu na posuvné rozložení, kde jsou okna seřazená vedle sebe za viditelným okrajem displeje. Nebo ji můžete udělat plovoucí, kde se okna volně překrývají a umisťujete je sami.

![Posuvné rozložení se dvěma okny na celou výšku a upozorněním, že rozložení pracovní plochy je nastavené na posuvné](images/navigation-scrolling-layout.webp)

Stisknutí `Super + L` změní jednu pracovní plochu na plovoucí, dalším stisknutím na posuvnou a třetím stisknutím ji vrátí na dwindle. `Super + Alt + L` je prochází opačným směrem.

Horní lišta označuje pracovní plochu, na které jste, jejím rozložením: čtverec pro dwindle, trojúhelník pro plovoucí a kruh pro posuvné. Kliknutí na tuto značku také přepíná rozložení, stejně jako klávesa displeje na noteboocích, které ji mají.

Volba je pro každou pracovní plochu zvlášť a zůstává. Můžete si tedy nechat pracovní plochu 1 na dwindle pro prohlížení a pracovní plochu 2 na posuvném rozložení pro kód a po restartu se vrátí tak, jak byly.

Okno, které pluje tak jako tak (to, které jste vysunuli pomocí `Super + T`, nebo aplikace, která se vždy otevírá jako plovoucí), zůstává plovoucí, když se pracovní plocha vrátí k dlaždicovému uspořádání.

### Výchozí rozložení

Nové pracovní plochy a každá, které jste nedali vlastní rozložení pomocí `Super + L`, používají výchozí rozložení. Vyberte ho pod _Vzhled > Rozložení pracovní plochy_: Dlaždicové, Plovoucí nebo Posuvné. `omarchy hyprland workspace layout default scrolling` ho nastaví z terminálu.

Změna výchozího rozložení na něj resetuje každou pracovní plochu bez oken, zatímco ta, na které jsou okna, si ponechá rozložení, které má. Okno minimalizované do doku se stále počítá jako okno na pracovní ploše, kterou opustilo.

### Plovoucí pracovní plochy

Plovoucí pracovní plocha funguje jako tradiční plocha: okna se překrývají a přesouváte je a měníte jejich velikost sami. Každé okno dostane titulkový pruh v barvách vašeho motivu s tlačítky pro minimalizaci, maximalizaci, dlaždicové uspořádání a zavření.

![Plovoucí pracovní plocha s překrývajícími se okny, každé s titulkovým pruhem a tlačítky pro minimalizaci, maximalizaci, dlaždicové uspořádání a zavření](images/navigation-floating-workspace.webp)

- Kliknutím na okno ho přenesete dopředu.
- Měňte jeho velikost z libovolného okraje nebo rohu.
- Dvojitým kliknutím na titulkový pruh okno maximalizujete, přičemž horní lišta zůstane vidět, a dalším ho vrátíte do staré velikosti.
- `Super + M` také minimalizuje zaměřené okno. Minimalizované okno čeká v doku; kliknutím na jeho aplikaci ho přivedete zpět.

Chrome a další prohlížeče založené na Chromiu dostanou stejný titulkový pruh, protože Omarchy je nastavuje tak, aby používaly systémový titulkový pruh. Prohlížeč, který jste přepnuli zpět na jeho vlastní rám, titulkový pruh přeskočí a místo něj používá vlastní hlavičku; `Super + Alt + F` ho maximalizuje a `Super + M` ho minimalizuje.

### Dok

Každá pracovní plocha má dok s vašimi připnutými aplikacemi, vším, co právě běží, a tlačítkem aplikací, které otevře mřížku všech aplikací. `Super + Alt + Space` a _Aplikace_ v nabídce Omarchy tuto mřížku také otevřou. Dok zůstává stranou, dokud je pracovní plocha prázdná, a jakmile má pracovní plocha okno, skrývá se, dokud ukazatel nedosáhne jejího okraje. Okno na celou obrazovku ho skrývá úplně.

![Dok zobrazený přes dvě dlaždicová okna, správce souborů a Neovim](images/navigation-dock-windows.webp)

![Mřížka aplikací s vyhledávacím polem a ikonou pro každou nainstalovanou aplikaci](images/navigation-apps-grid.webp)

| Udělejte toto | K čemu |
| --- | --- |
| Klikněte na aplikaci | Otevřít ji, nebo přenést její okno dopředu. Klikněte znovu pro procházení jejích oken |
| Klikněte na aplikaci prostředním tlačítkem | Otevřít nové okno |
| Klikněte na aplikaci pravým tlačítkem | Ponechat ji v doku, vyjmout ji, nebo ji ukončit |
| Přetáhněte ikonu podél doku | Přesunout ji. Přetažením běžící aplikace mezi ostatní ji tam ponecháte |
| Přetáhněte tlačítko aplikací směrem k jinému okraji obrazovky | Přesunout tam dok |
| Klikněte pravým tlačítkem na tlačítko aplikací | Nastavit _Poloha_, _Rozložení_, _Viditelnost_ a _Pozadí_ |
| Klikněte pravým tlačítkem na aplikaci v mřížce, nebo stiskněte `Delete` | Odinstalovat ji |

Několik aplikací odpovídá na kliknutí jinak. Files přivede zpět pouze okno z pracovní plochy, na které jste, a jinak otevře nové. Terminal a Agent vždy spustí další okno, i když minimalizované okno se vrátí jako první. Aplikace, které si necháváte v doku, jsou vybledlé, dokud neběží.

Nabídka tlačítka aplikací, _Vzhled_ v nabídce Omarchy a příkazy v terminálu mění všechna stejná nastavení:

| Nastavení | Co dělá | V nabídce Omarchy | Z terminálu |
| --- | --- | --- | --- |
| _Poloha_ | Vybere okraj obrazovky, na kterém dok sedí | _Vzhled > Dok > Poloha_ | `omarchy dock position left` |
| _Rozložení_ | Nastaví [výchozí rozložení](#the-default-layout) | _Vzhled > Rozložení pracovní plochy_ | `omarchy hyprland workspace layout default scrolling` |
| _Viditelnost_ | Nechá dok vždy zapnutý, první aplikace ho skryje, nebo ho nechá vždy skrytý | _Vzhled > Dok > Viditelnost_ | `omarchy dock visibility always` |
| _Pozadí_ | Nechá ikony vždy _Skleněné_ nebo _Průhledné_ | _Vzhled > Dok > Pozadí_ | `omarchy dock background glassy` |

Pokud nenastavíte pozadí, ikony stojí holé na prázdné pracovní ploše a na skleněné poličce, která rozmazává vše za nimi, jakmile má pracovní plocha okno.

Chcete-li dok vypnout, použijte _Vzhled > Dok > Viditelnost > Vypnout_ nebo `omarchy dock visibility off`. Pak vychází pouze, dokud je okno minimalizované, abyste to okno mohli dostat zpět, pokud lišta nemá [seznam oken nebo lištu nabídek](09-the-top-bar.md#a-taskbar-or-a-menu-bar).

### Ikony na ploše

Plocha je tak, jak přijde, holá. _Vzhled > Ikony na ploše_ umístí ikony podél její levé nebo pravé strany pro váš počítač, domovskou složku, dokumenty, disk, síť, prohlížeč, terminál, nastavení a koš. Dvojitým kliknutím na jednu ji otevřete.

Chcete-li mít jen některé z nich, pojmenujte ty, které chcete, v pořadí:

```bash
omarchy desktop icons left home documents trash
omarchy desktop icons off
```

### Seskupování oken

Skupina je několik oken sdílejících jednu dlaždici, jako karty. Okna seskupujete pomocí `Super + G`. Jakmile jste ve skupině, každé okno, které spustíte, dokud je aktivní, bude patřit do skupiny. Mezi těmito seskupenými okny se můžete pohybovat pomocí `Super + Ctrl + Arrow Left/Right` nebo `Super + Alt + 1/2/3/4`, abyste přešli přímo na seskupená okna v pořadí.

Okno můžete ze seskupení přesunout pomocí `Super + Alt + G` nebo celou skupinu rozebrat opětovným stisknutím `Super + G`. Nakonec můžete okna mimo skupinu přesunout do ní pomocí `Super + Alt + Arrows`.

### Vysouvání oken

Okno můžete vysunout z jeho přidělení pracovní ploše pomocí `Super + O`. Tím ho připnete jako plovoucí okno, které vás následuje na jakoukoli pracovní plochu, na kterou přejdete. Skvělé pro videopřehrávače a podobně.

![Monitor aktivity vysunutý a plovoucí nad dvěma dlaždicovými okny](images/navigation-popped-window.webp)

### Pracovní plocha scratchpad

Existuje speciální pracovní plocha scratchpad v plné velikosti, která překrývá jakoukoli pracovní plochu, na které právě jste. K tomu, co je na ní, se dostanete pomocí `Super + S` a okna tam umisťujete pomocí `Super + Alt + S`.

Dobře se hodí pro ovládací prvky nebo terminál, se kterým chcete rychle pracovat, aniž byste opustili aktuální pracovní plochu.

### Quake konzole

Nakonec je tu Quake konzole o poloviční výšce, která se spouští přes jakoukoli pracovní plochu, na které právě jste. Přepnete ji pomocí `Super + the key above Tab` (grave na amerických rozloženích) a okno tam umístíte pomocí `Super + Shift + the key above Tab`.

Když se poprvé otevře, spustí terminál. Pokud byste tam raději měli svého výchozího [agent](32-ai.md), vyberte ho pod _Nastavení > Klávesnice > Qconsole_. Počítače nainstalované před tím, než toto nastavení existovalo, zůstávají na agentovi, dokud to nezměníte.

Dokud konzole obsahuje jediné okno, spouští se jako vycentrovaný panel, místo aby se rozprostírala přes obrazovku. Umístěte na ni druhou aplikaci a vrátí se na plnou šířku, aby ty dvě měly prostor sedět vedle sebe.

Chcete-li okno přesunout ze scratchpadu nebo z konzole, pošlete ho přímo na jinou pracovní plochu pomocí něčeho jako `Super + Shift + 1`.

### Chce to trochu zvyku!

Chvíli trvá, než si zvyknete takto navigovat svou plochu, ale jakmile si zvyknete, bude těžké se vrátit k tradičnímu zážitku s plochou ovládanou myší!
