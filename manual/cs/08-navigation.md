# Okna a pracovní prostory

Omarchy je dlaždicová plocha: okna se sama uspořádají tak, aby vyplnila obrazovku, místo aby se překrývala, a mezi nimi i mezi pracovními prostory (virtuálními plochami) se pohybujete z klávesnice. Všechno v Omarchy se děje přes klávesnici. _VŠECHNO!_

Nejrychleji se to naučíte, když vám to ukáže Omi: vyberte v nabídce Omarchy _Naučit se > Prohlídka s Omi_, nebo klikněte na oznámení, které dostanete po nové instalaci. Otevře pár aplikací, popřesouvá je a pak vás nechá vyzkoušet si klávesové zkratky na vlastní kůži. Trvá to pár minut, zapne vám zvuk, pokud ho máte ztlumený, a skončí pomocí `Super + D`.

Když se systém poprvé spustí, dostanete prázdný pracovní prostor s horní lištou a dokem a můžete kliknout na aplikaci v doku nebo na logo Omarchy v horní liště. Rychlý způsob je ale stisknout `Super + Space`, čímž odkryjete nabídku Omarchy, a odtud uděláte skoro všechno.

![Prázdný pracovní prostor s horní lištou nahoře a dokem připnutých aplikací dole](images/navigation-dock.webp)

Nabídka Omarchy ale ani nemá být hlavním způsobem ovládání systému po většinu času. Můžete to zvládnout rychleji! Všechny nejdůležitější aplikace jsou vázané přímo na jednotlivé klávesové zkratky. Terminál spustíte pomocí `Super + Return` a prohlížeč pomocí `Super + Shift + Return`. Zkuste to jedno po druhém a uvidíte kouzlo dlaždicového uspořádání v Hyprlandu v akci:

![Prohlížeč a terminál v dlaždicích vedle sebe](images/navigation-browser-terminal.webp)

Pak můžete stisknout `Super + J`, abyste je poskládali na sebe místo vedle sebe:

![Prohlížeč poskládaný nad terminálem](images/navigation-stacked.webp)

Stiskněte `Super + J` znovu, abyste je vrátili do poloh vedle sebe. Pak v prohlížeči zkuste `Super + Shift + Arrow Right`, abyste okna prohodili.

Teď zkuste `Super + Shift + T`, abyste spustili Activity Monitor. Ten se objeví jako plovoucí okno s titulním pruhem, za který ho můžete táhnout, a s tlačítky pro minimalizaci, maximalizaci, dlaždičové umístění a zavření. Každé plovoucí okno jeden takový pruh dostane, ať je kdekoli. Můžete ho umístit do dlaždic pomocí jeho tlačítka pro dlaždice nebo pomocí `Super + T` (a stisknout to znovu, abyste ho znovu udělali plovoucím, protože dlaždicové okno titulní pruh nemá). Teď stiskněte `Super + Shift + F`, abyste otevřeli správce souborů. Budete mít úhledné čtyřčlenné uspořádání:

![Čtyři okna v dlaždicích: prohlížeč, terminál, monitor aktivit a správce souborů](images/navigation-fourway-tiling.webp)

### Pohyb po ploše

Tohle jsou klávesové zkratky, které budete používat celý den. Úplný seznam je v [klávesových zkratkách](10-hotkeys.md) a `Super + K` ho zobrazí na obrazovce.

| Klávesová zkratka | Funkce |
| --- | --- |
| `Super + Arrow` | Přesune zaměření na okno v daném směru. Kurzor se přesune do jeho středu a na okraji obrazovky zaměření pokračuje na monitor na dané straně |
| `Super + Shift + Arrow` | Prohodí okno s oknem v daném směru |
| `Super + 2` | Přejde na druhý pracovní prostor |
| `Super + Shift + 2` | Přesune zaměřené okno na druhý pracovní prostor (`Super + Shift + 1` ho přesune zpět) |
| `Super + Shift + Alt + 2` | Přesune zaměřené okno na druhý pracovní prostor, aniž byste na něj přepnuli |
| `Super + W` nebo `Super + Q` | Zavře okno |
| `Ctrl + Alt + Delete` | Zavře všechna okna |
| `Super + F` | Celá obrazovka |
| `Super + Alt + F` | Celá šířka, s ponechanou horní lištou |
| `Super + Ctrl + F` | Celá obrazovka uvnitř okna (dobré pro YouTube!) |

Pokud podržíte `Super` a myší kliknete na okno, budete moci přeuspořádat, kde má své místo. Pokud podržíte `Super` a použijete pravé tlačítko myši, můžete okno volně zvětšovat a zmenšovat.

### Více než jeden monitor

S více než jedním monitorem má každý monitor své vlastní pracovní prostory 1 až 10 a horní lišta každého monitoru ukazuje jeho vlastní pracovní prostory a ten, který právě zobrazuje.

- `Super + 2` přejde na druhý pracovní prostor monitoru, na kterém jste.
- `Super + Tab` prochází pracovní prostory na monitoru, na kterém jste.
- `Super + Shift + Ctrl + Arrows` přesune okno, na kterém jste, na monitor v daném směru, na pracovní prostor, který právě zobrazuje.
- `Super + Shift + Alt + Arrows` přesune pracovní prostor, na kterém jste, na monitor v daném směru, kde převezme stejné číslo, pokud je volné.

Monitor si své pracovní prostory podrží, když ho odpojíte: připojí se k jiné obrazovce, očíslované po těch, které už má, a vrátí se pod svými starými čísly, když se monitor vrátí.

### Rozložení dwindle vs. posuvné rozložení

Výchozí rozložení Omarchy se jmenuje dwindle. Všechna okna, která otevřete na jednom pracovním prostoru, udržuje neustále viditelná, i kdyby je muselo zmenšit.

![Rozložení dwindle se třemi okny sdílejícími jeden pracovní prostor](images/navigation-dwindle-layout.webp)

Můžete se ale také rozhodnout proměnit pracovní prostor na posuvné rozložení, kde jsou okna seřazená vedle sebe, až za viditelný okraj displeje. Nebo ho můžete udělat plovoucím, kde se okna volně překrývají a umísťujete je sami.

![Posuvné rozložení se dvěma okny na celou výšku a oznámením, že rozložení pracovního prostoru je nastaveno na posuvné](images/navigation-scrolling-layout.webp)

Stisknutí `Super + L` udělá z jednoho pracovního prostoru plovoucí, další stisknutí ho udělá posuvným a třetí stisknutí ho vrátí na dwindle. `Super + Alt + L` jimi prochází opačným směrem.

Horní lišta označuje pracovní prostor, na kterém jste, jeho rozložením: čtverec pro dwindle, trojúhelník pro plovoucí a kruh pro posuvné. Kliknutí na tuto značku také prochází rozložení a stejně tak klávesa displeje na laptopech, které ji mají.

Volba platí pro každý pracovní prostor zvlášť a drží. Můžete si tedy nechat pracovní prostor 1 na dwindle pro prohlížení a pracovní prostor 2 na posuvném pro kód a po restartu se vrátí právě takhle.

Okno, které plove tak jako tak (jedno, které jste vyjmuli pomocí `Super + T`, nebo aplikace, která se vždy otevře plovoucí), zůstane plovoucí, když se pracovní prostor vrátí k dlaždicovému uspořádání.

### Výchozí rozložení

Nové pracovní prostory a všechny, kterým jste pomocí `Super + L` nedali jejich vlastní rozložení, používají výchozí rozložení. Vyberete ho pod _Vzhled > Rozložení pracovních prostorů_: Dlaždicové, Plovoucí nebo Posuvné. `omarchy hyprland workspace layout default scrolling` ho nastaví z terminálu.

Změna výchozího rozložení resetuje na něj každý pracovní prostor bez oken, zatímco prostor s okny si zachová rozložení, které má. Okno minimalizované do doku se stále počítá jako okno na pracovním prostoru, který opustilo.

### Plovoucí pracovní prostory

Plovoucí pracovní prostor funguje jako tradiční plocha: okna se překrývají a sami je přesouváte a měníte jejich velikost. Každé okno dostane titulní pruh v barvách vašeho motivu s tlačítky pro minimalizaci, maximalizaci, dlaždicové umístění a zavření.

![Plovoucí pracovní prostor s překrývajícími se okny, každé s titulním pruhem a tlačítky pro minimalizaci, maximalizaci, dlaždicové umístění a zavření](images/navigation-floating-workspace.webp)

- Kliknutím na okno ho přenesete dopředu.
- Měníte jeho velikost z libovolné hrany nebo rohu.
- Dvojitým kliknutím na titulní pruh okno maximalizujete, přičemž horní lišta zůstane na očích, a znovu ho vrátíte do staré velikosti.
- `Super + M` také minimalizuje zaměřené okno. Minimalizované okno čeká v doku; kliknutím na jeho aplikaci ho přivedete zpět.

Chrome a další prohlížeče založené na Chromiu dostanou stejný titulní pruh, protože jim Omarchy nastavuje používání systémového titulního pruhu. Prohlížeč, který jste přepnuli zpět na jeho vlastní rám, titulní pruh přeskočí a místo něj použije svou vlastní hlavičku; `Super + Alt + F` ho maximalizuje a `Super + M` ho minimalizuje.

### Dok

Každý pracovní prostor má dok s vašimi připnutými aplikacemi, vším, co právě běží, a tlačítkem aplikací, které otevře mřížku všech aplikací. `Super + Alt + Space` a _Aplikace_ v nabídce Omarchy otevřou tuto mřížku také. Dok zůstává venku, dokud je pracovní prostor prázdný, a jakmile má pracovní prostor okno, schová se, dokud ukazatel nedosáhne jeho hrany. Okno na celou obrazovku ho skryje úplně.

![Dok zobrazený přes dvě okna v dlaždicích, správce souborů a Neovim](images/navigation-dock-windows.webp)

![Mřížka aplikací s vyhledávacím polem a ikonou pro každou nainstalovanou aplikaci](images/navigation-apps-grid.webp)

| Udělejte toto | K čemu |
| --- | --- |
| Klikněte na aplikaci | Otevřete ji, nebo přenesete její okno dopředu. Klikněte znovu, abyste procházeli její okna |
| Klikněte na aplikaci prostředním tlačítkem | Otevřete nové okno |
| Klikněte na aplikaci pravým tlačítkem | Necháte ji v doku, vyjmete ji z něj, nebo ji ukončíte |
| Táhněte ikonu podél doku | Přesunete ji. Přetažení běžící aplikace mezi ostatní ji tam nechá |
| Táhněte tlačítko aplikací k jinému okraji obrazovky | Přesunete tam dok |
| Klikněte pravým tlačítkem na tlačítko aplikací | Nastavíte _Poloha_, _Rozložení_, _Viditelnost_ a _Pozadí_ |
| Klikněte pravým tlačítkem na aplikaci v mřížce, nebo stiskněte `Delete` | Odinstalujete ji |

Několik aplikací odpovídá na kliknutí jinak. Files přivede zpět pouze okno z pracovního prostoru, na kterém jste, a jinak otevře nové. Terminal a Agent vždy spustí další okno, i když minimalizované okno se vrátí jako první. Aplikace, které si necháváte v doku, jsou vybledlé, dokud neběží.

Nabídka tlačítka aplikací, _Vzhled_ v nabídce Omarchy a příkazy v terminálu mění všechna stejná nastavení:

| Nastavení | Co dělá | V nabídce Omarchy | Z terminálu |
| --- | --- | --- | --- |
| _Poloha_ | Vybere okraj obrazovky, na kterém dok sedí | _Vzhled > Dok > Poloha_ | `omarchy dock position left` |
| _Rozložení_ | Nastaví [výchozí rozložení](#the-default-layout) | _Vzhled > Rozložení pracovních prostorů_ | `omarchy hyprland workspace layout default scrolling` |
| _Viditelnost_ | Nechá dok vždy zapnutý, nechá ho první aplikací skrýt, nebo ho nechá vždy skrytý | _Vzhled > Dok > Viditelnost_ | `omarchy dock visibility always` |
| _Pozadí_ | Nechá ikony vždy _Glassy_ nebo _Clear_ | _Vzhled > Dok > Pozadí_ | `omarchy dock background glassy` |

Pokud nenastavíte pozadí, ikony stojí holé na prázdném pracovním prostoru a na skleněné podložce, která rozmaže vše, co je za nimi, jakmile má pracovní prostor okno.

Dok vypnete pomocí _Vzhled > Dok > Viditelnost > Vypnout_ nebo `omarchy dock visibility off`. Pak se objeví jen tehdy, když je okno minimalizované, abyste to okno mohli dostat zpět, pokud lišta nemá [seznam oken nebo lištu nabídky](09-the-top-bar.md#a-taskbar-or-a-menu-bar).

### Ikony na ploše

Plocha je tak, jak přijde, holá. _Vzhled > Ikony na ploše_ umístí ikony podél její levé nebo pravé strany, pro váš počítač, domovskou složku, dokumenty, disk, síť, prohlížeč, terminál, nastavení a koš. Poklepáním jednu otevřete.

Abyste jich měli jen některé, pojmenujte ty, které chcete, v pořadí:

```bash
omarchy desktop icons left home documents trash
omarchy desktop icons off
```

### Seskupování oken

Skupina je několik oken sdílejících jednu dlaždici, jako karty. Okna seskupujete pomocí `Super + G`. Jakmile jste ve skupině, každé okno, které spustíte, když je aktivní, bude do skupiny patřit. Mezi těmito seskupenými okny se můžete pohybovat pomocí `Super + Ctrl + Arrow Left/Right` nebo `Super + Alt + 1/2/3/4`, abyste přešli přímo na seskupená okna v pořadí.

Okno můžete ze seskupení vyjmout pomocí `Super + Alt + G` nebo celou skupinu rozebrat opětovným stisknutím `Super + G`. Nakonec můžete okna mimo skupinu přesunout do ní pomocí `Super + Alt + Arrows`.

### Vyčleňování oken

Okno můžete vyjmout z jeho přidělení na pracovní prostor pomocí `Super + O`. Tím ho připnete jako plovoucí okno, které vás následuje, na kterýkoli pracovní prostor přejdete. Skvělé pro přehrávače videa a podobně.

![Monitor aktivit vyjmutý a plovoucí nad dvěma okny v dlaždicích](images/navigation-popped-window.webp)

### Pracovní prostor scratchpad

Existuje speciální pracovní prostor scratchpad v plné velikosti, který překrývá jakýkoli pracovní prostor, na kterém právě jste. K tomu, co je na něm, se dostanete pomocí `Super + S` a okna tam umísťujete pomocí `Super + Alt + S`.

Dobře funguje pro ovládací prvky nebo terminál, se kterým chcete rychle pracovat, aniž byste opustili aktuální pracovní prostor.

### Konzole Quake

Nakonec je tu konzole Quake v poloviční výšce, která se snese dolů přes jakýkoli pracovní prostor, na kterém právě jste. Přepínáte ji pomocí `Super + the key above Tab` (grave na amerických rozloženích) a okno tam umísťujete pomocí `Super + Shift + the key above Tab`.

Když se poprvé otevře, spustí terminál. Pokud byste tam raději měli svého výchozího [agenta](32-ai.md), vyberte ho pod _Nastavení > Klávesnice > Qconsole_. Stroje nainstalované předtím, než toto nastavení existovalo, zůstanou u agenta, dokud ho nezměníte.

Dokud konzole drží jediné okno, snáší se dolů jako středový panel, místo aby se táhla přes obrazovku. Umístěte na ni druhou aplikaci a vrátí se na plnou šířku, aby ty dvě měly prostor sedět vedle sebe.

Okno přesunete ze scratchpadu nebo z konzole tak, že ho pošlete přímo na jiný pracovní prostor něčím jako `Super + Shift + 1`.

### Chce to trochu zvyku!

Chce to chvilku, abyste si zvykli pohybovat se po ploše tímhle způsobem, ale jakmile to uděláte, bude těžké vrátit se k tradičnímu desktopovému zážitku poháněnému myší!
