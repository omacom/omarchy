# Okna a pracovní plochy

Omarchy je dlaždicový desktop: okna se uspořádávají tak, aby vyplnila obrazovku, místo aby se překrývala, a vy se mezi nimi a mezi pracovními plochami (virtuálními plochami) pohybujete z klávesnice. Všechno v Omarchy probíhá přes klávesnici. _VŠECHNO!_

Když se systém poprvé spustí, dostanete prázdnou pracovní plochu s horní lištou a dockem a můžete kliknout na aplikaci v docku nebo na logo Omarchy v horní liště. Rychlý způsob je ale stisknout `Super + Space`, čímž otevřete nabídku Omarchy, a odtud uděláte skoro všechno.

![Prázdná pracovní plocha s horní lištou nahoře a dockem s připnutými aplikacemi dole](images/navigation-dock.webp)

Nabídka Omarchy ale většinu času ani nemá být hlavním způsobem, jak systém ovládat. Můžete být ještě rychlejší! Všechny nejdůležitější aplikace jsou vázané přímo na jednotlivé klávesové zkratky. Terminál spustíte pomocí `Super + Return` a prohlížeč pomocí `Super + Shift + Return`. Zkuste jedno po druhém a uvidíte kouzlo dlaždicového uspořádání Hyprlandu v akci:

![Prohlížeč a terminál vydlážděné vedle sebe](images/navigation-browser-terminal.webp)

Pak můžete stisknout `Super + J` a naskládat je na sebe místo vedle sebe:

![Prohlížeč naskládaný nad terminálem](images/navigation-stacked.webp)

Stiskněte `Super + J` znovu a vrátíte je do pozic vedle sebe. Pak zkuste `Super + Shift + Arrow Right`, když jste v prohlížeči, a okna prohodíte.

Teď zkuste `Super + Shift + T` a spusťte Activity Monitor. Ten se objeví jako plovoucí okno s titulkovým pruhem, za který ho můžete přetahovat, a s tlačítky pro minimalizaci, maximalizaci, vydláždění a zavření. Každé plovoucí okno jeden takový pruh dostane, ať je kdekoli. Vydláždit ho můžete jeho tlačítkem pro vydláždění nebo pomocí `Super + T` (a dalším stisknutím ho zase uděláte plovoucím, protože vydlážděné okno titulkový pruh nemá). Teď stiskněte `Super + Shift + F` a otevřete správce souborů. Budete mít pěkné čtyřcestné uspořádání:

![Čtyři vydlážděná okna: prohlížeč, terminál, Activity Monitor a správce souborů](images/navigation-fourway-tiling.webp)

### Pohyb po systému

Tohle jsou klávesové zkratky, které budete používat celý den. Úplný seznam je v [klávesových zkratkách](10-hotkeys.md) a `Super + K` ho zobrazí na obrazovce.

| Klávesová zkratka | Funkce |
| --- | --- |
| `Super + Arrow` | Přesune fokus na okno v daném směru. Kurzor se přesune do jeho středu a na okraji obrazovky fokus pokračuje na monitor na dané straně |
| `Super + Shift + Arrow` | Prohodí okno s oknem v daném směru |
| `Super + 2` | Přejde na druhou pracovní plochu |
| `Super + Shift + 2` | Přesune zaostřené okno na druhou pracovní plochu (`Super + Shift + 1` ho přesune zpět) |
| `Super + Shift + Alt + 2` | Přesune zaostřené okno na druhou pracovní plochu, aniž by na ni přepnulo |
| `Super + W` nebo `Super + Q` | Zavře okno |
| `Ctrl + Alt + Delete` | Zavře všechna okna |
| `Super + F` | Celá obrazovka |
| `Super + Alt + F` | Celá šířka, horní lišta zůstane zachovaná |
| `Super + Ctrl + F` | Celá obrazovka uvnitř okna (dobré pro YouTube!) |

Pokud podržíte `Super` a myší kliknete na okno, budete moct změnit, kde sedí. Pokud podržíte `Super` a použijete pravé tlačítko myši, můžete okno libovolně měnit jeho velikost.

### Více než jeden monitor

S více než jedním monitorem má každý monitor své vlastní pracovní plochy 1 až 10 a horní lišta každého monitoru ukazuje jeho vlastní pracovní plochy a tu, kterou právě zobrazuje.

- `Super + 2` přejde na druhou pracovní plochu monitoru, na kterém jste.
- `Super + Tab` prochází pracovní plochy na monitoru, na kterém jste.
- `Super + Shift + Ctrl + Arrows` přesune okno, na kterém jste, na monitor v daném směru, na pracovní plochu, kterou právě zobrazuje.
- `Super + Shift + Alt + Arrows` přesune pracovní plochu, na které jste, na monitor v daném směru, kde získá stejné číslo, pokud je volné.

Monitor si své pracovní plochy zachová, když ho odpojíte: připojí se k jiné obrazovce, očíslované až za těmi, které už má, a vrátí se pod svá stará čísla, když se monitor vrátí.

### Rozložení dwindle vs. scrolling

Výchozí rozložení Omarchy se nazývá dwindle. Všechna okna, která otevřete na jedné pracovní ploše, udržuje neustále viditelná, i kdyby je muselo zmenšit.

![Rozložení dwindle se třemi okny sdílejícími jednu pracovní plochu](images/navigation-dwindle-layout.webp)

Můžete si ale také zvolit, že pracovní plochu přepnete do posuvného rozložení scrolling, kde jsou okna seřazená vedle sebe až za viditelný okraj displeje. Nebo ji můžete udělat plovoucí, kde se okna volně překrývají a umisťujete si je sami.

![Posuvné rozložení se dvěma okny na celou výšku a upozorněním, že rozložení pracovní plochy je nastavené na posuvné](images/navigation-scrolling-layout.webp)

Stisknutí `Super + L` přepne jednu pracovní plochu na plovoucí, další stisknutí ji přepne na posuvnou a třetí stisknutí ji vrátí na dwindle. `Super + Alt + L` jimi prochází opačným směrem.

Horní lišta označuje pracovní plochu, na které jste, jejím rozložením: čtverec pro dwindle, trojúhelník pro plovoucí a kruh pro posuvné. Kliknutí na tuto značku rozložení také cyklicky přepíná a totéž dělá i klávesa displeje na laptopech, které ji mají.

Volba je pro každou pracovní plochu zvlášť a zůstává zachovaná. Takže si můžete nechat pracovní plochu 1 na dwindle pro prohlížení a pracovní plochu 2 na posuvném rozložení pro kód a po restartu se vrátí přesně takhle.

Okno, které plave tak jako tak (takové, které jste vytrhli pomocí `Super + T`, nebo aplikace, která se vždy otevírá jako plovoucí), zůstane plovoucí, i když se pracovní plocha vrátí k dlaždicovému uspořádání.

### Výchozí rozložení

Nové pracovní plochy a všechny, kterým jste pomocí `Super + L` nedali vlastní rozložení, používají výchozí rozložení. Vyberete ho v _Appearance > Workspace Layout_: Tiling, Floating nebo Scrolling. `omarchy hyprland workspace layout default scrolling` ho nastaví z terminálu.

Změna výchozího rozložení resetuje každou pracovní plochu bez oken na nové výchozí, zatímco plocha, na které jsou okna, si zachová rozložení, které má. Okno minimalizované do docku se stále počítá jako okno na pracovní ploše, kterou opustilo.

### Plovoucí pracovní plochy

Plovoucí pracovní plocha funguje jako tradiční desktop: okna se překrývají a sami je přesouváte a měníte jejich velikost. Každé okno dostane titulkový pruh v barvách vašeho motivu s tlačítky pro minimalizaci, maximalizaci, vydláždění a zavření.

![Plovoucí pracovní plocha s překrývajícími se okny, každé s titulkovým pruhem a tlačítky pro minimalizaci, maximalizaci, vydláždění a zavření](images/navigation-floating-workspace.webp)

- Klikněte na okno, abyste ho přenesli dopředu.
- Měňte jeho velikost z libovolné hrany nebo rohu.
- Dvojitým kliknutím na titulkový pruh okno maximalizujete, přičemž horní lišta zůstane vidět, a dalším dvojitým kliknutím vrátíte jeho starou velikost.
- `Super + M` minimalizuje i zaostřené okno. Minimalizované okno čeká v docku; kliknutím na jeho aplikaci ho přivedete zpět.

Chrome a další prohlížeče založené na Chromiu dostanou stejný titulkový pruh, protože je Omarchy nastaví tak, aby používaly systémový titulkový pruh. Prohlížeč, který jste přepnuli zpět na jeho vlastní rám, titulkový pruh přeskočí a místo něj použije vlastní hlavičku; `Super + Alt + F` ho maximalizuje a `Super + M` ho minimalizuje.

### Dock

Každá pracovní plocha má dock s vašimi připnutými aplikacemi, vším, co právě běží, a tlačítkem aplikací, které otevře mřížku všech aplikací. `Super + Alt + Space` a _Apps_ v nabídce Omarchy tuto mřížku otevřou také. Dock zůstává venku, dokud je pracovní plocha prázdná, a jakmile má pracovní plocha okno, skryje se, dokud ukazatel nedosáhne jejího okraje. Okno na celou obrazovku ho skryje úplně.

![Dock zobrazený nad dvěma vydlážděnými okny, správcem souborů a Neovimem](images/navigation-dock-windows.webp)

![Mřížka aplikací s vyhledávacím polem a ikonou pro každou nainstalovanou aplikaci](images/navigation-apps-grid.webp)

| Udělejte toto | K čemu |
| --- | --- |
| Klikněte na aplikaci | Otevřete ji, nebo přeneste její okno dopředu. Dalším kliknutím procházíte její okna |
| Klikněte prostředním tlačítkem na aplikaci | Otevřete nové okno |
| Klikněte pravým tlačítkem na aplikaci | Necháte ji v docku, odstraníte ji z něj, nebo ji ukončíte |
| Přetáhněte ikonu podél docku | Přesunete ji. Přetažením běžící aplikace mezi ostatní ji tam zachováte |
| Přetáhněte tlačítko aplikací k jiné hraně obrazovky | Přesunete tam dock |
| Klikněte pravým tlačítkem na tlačítko aplikací | Nastavíte _Position_, _Layout_, _Visibility_ a _Background_ |
| Klikněte pravým tlačítkem na aplikaci v mřížce, nebo stiskněte `Delete` | Odinstalujete ji |

Několik aplikací na kliknutí odpovídá jinak. Files přivede zpět pouze okno z pracovní plochy, na které jste, a jinak otevře nové. Terminal a Agent vždy spustí další okno, i když minimalizované okno se vrátí jako první. Aplikace, které si necháváte v docku, jsou vybledlé, dokud neběží.

Nabídka tlačítka aplikací, _Appearance_ v nabídce Omarchy a příkazy v terminálu mění všechna stejná nastavení:

| Nastavení | Co dělá | V nabídce Omarchy | Z terminálu |
| --- | --- | --- | --- |
| _Position_ | Vybírá hranu obrazovky, na které dock sedí | _Appearance > Dock > Position_ | `omarchy dock position left` |
| _Layout_ | Nastavuje [výchozí rozložení](#the-default-layout) | _Appearance > Workspace Layout_ | `omarchy hyprland workspace layout default scrolling` |
| _Visibility_ | Nechává dock vždy zapnutý, první aplikace ho skryje, nebo ho nechává vždy skrytý | _Appearance > Dock > Visibility_ | `omarchy dock visibility always` |
| _Background_ | Nechává ikony vždy _Glassy_ nebo _Clear_ | _Appearance > Dock > Background_ | `omarchy dock background glassy` |

Pokud nenastavíte pozadí, ikony stojí na prázdné pracovní ploše holé a na skleněné poličce, která rozmaže vše za nimi, jakmile má pracovní plocha okno.

Chcete-li dock vypnout, použijte _Appearance > Dock > Visibility > Disable_ nebo `omarchy dock visibility off`.

### Ikony na ploše

Plocha je v dodávaném stavu holá. _Appearance > Desktop Icons_ umístí ikony podél její levé nebo pravé strany, pro váš počítač, domovskou složku, dokumenty, disk, síť, prohlížeč, terminál, nastavení a koš. Dvojitým kliknutím na jednu z nich ji otevřete.

Chcete-li mít jen některé z nich, pojmenujte ty, které chcete, v daném pořadí:

```bash
omarchy desktop icons left home documents trash
omarchy desktop icons off
```

### Seskupování oken

Skupina je několik oken sdílejících jednu dlaždici, jako karty. Okna seskupujete pomocí `Super + G`. Jakmile jste ve skupině, každé okno, které spustíte, zatímco je aktivní, bude do skupiny patřit. Mezi těmito seskupenými okny se můžete pohybovat pomocí `Super + Ctrl + Arrow Left/Right` nebo `Super + Alt + 1/2/3/4`, čímž přejdete přímo na seskupená okna v pořadí.

Okno můžete ze seskupení přesunout ven pomocí `Super + Alt + G` nebo celou skupinu rozebrat dalším stisknutím `Super + G`. Nakonec můžete okna mimo skupinu přesunout do ní pomocí `Super + Alt + Arrows`.

### Vyjímání oken

Okno můžete vyjmout z jeho přiřazení pracovní ploše pomocí `Super + O`. Tím ho připnete jako plovoucí okno, které vás bude následovat, na kteroukoliv pracovní plochu přejdete. Skvělé pro přehrávače videa a podobně.

![Activity Monitor vyjmutý a plovoucí nad dvěma vydlážděnými okny](images/navigation-popped-window.webp)

### Pracovní plocha scratchpad

Existuje speciální pracovní plocha scratchpad v plné velikosti, která překrývá pracovní plochu, na které právě jste. K tomu, co na ní je, se dostanete pomocí `Super + S` a okna tam umisťujete pomocí `Super + Alt + S`.

Dobře se hodí pro ovládací prvky nebo terminál, se kterým chcete rychle pracovat, aniž byste opustili aktuální pracovní plochu.

### Konzole Quake

Nakonec je tu konzole Quake s poloviční výškou, která sjede dolů přes pracovní plochu, na které právě jste. Přepínáte ji pomocí `Super + the key above Tab` (na amerických rozloženích grave) a okno tam umístíte pomocí `Super + Shift + the key above Tab`.

Při prvním otevření spustí terminál. Pokud tam raději chcete mít svého výchozího [agenta](32-ai.md), vyberte ho v _Setup > Keyboard > Qconsole_. Počítače nainstalované předtím, než toto nastavení existovalo, zůstávají u agenta, dokud to nezměníte.

Dokud konzole obsahuje jedno okno, sjede dolů jako vystředěný panel místo toho, aby se roztáhla přes obrazovku. Umístěte na ni druhou aplikaci a vrátí se na plnou šířku, aby obě měly místo sedět vedle sebe.

Chcete-li okno přesunout pryč ze scratchpadu nebo z konzole, pošlete ho přímo na jinou pracovní plochu něčím jako `Super + Shift + 1`.

### Chce to trochu zvyku!

Chvíli trvá, než si na takovou navigaci po desktopu zvyknete, ale jakmile se to stane, bude těžké vrátit se k tradičnímu desktopu ovládanému myší!
