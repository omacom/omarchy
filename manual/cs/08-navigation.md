# Okna a pracovní plochy

Omarchy je dlaždicová plocha: okna se sama uspořádají tak, aby vyplnila obrazovku, místo aby se překrývala, a vy se mezi nimi i mezi pracovními plochami (virtuálními plochami) pohybujete z klávesnice. Všechno v Omarchy se děje přes klávesnici. _VŠECHNO!_

Když se systém poprvé spustí, dostanete prázdnou pracovní plochu s horní lištou a dockem a můžete kliknout na aplikaci v docku nebo na logo Omarchy v horní liště. Rychlý způsob je ale stisknout `Super + Space`, čímž zobrazíte nabídku Omarchy, a odtud můžete dělat skoro všechno.

![Prázdná pracovní plocha s horní lištou nahoře a dockem s připnutými aplikacemi dole](images/navigation-dock.webp)

Nabídka Omarchy ale většinu času ani nemá být hlavním způsobem, jak se systém ovládá. Můžete to zvládat ještě rychleji! Všechny nejdůležitější aplikace jsou vázané přímo na jednotlivé klávesové zkratky. Terminál spustíte pomocí `Super + Return` a prohlížeč pomocí `Super + Shift + Return`. Zkuste jedno po druhém a uvidíte kouzlo dlaždicového uspořádání v Hyprland v akci:

![Prohlížeč a terminál v dlaždicích vedle sebe](images/navigation-browser-terminal.webp)

Pak můžete stisknout `Super + J` a naskládat je na sebe místo vedle sebe:

![Prohlížeč naskládaný nad terminálem](images/navigation-stacked.webp)

Stiskněte `Super + J` znovu a vrátíte je do pozic vedle sebe. Pak v prohlížeči zkuste `Super + Shift + Arrow Right` a okna prohoďte.

Teď zkuste `Super + Shift + T` a spusťte Activity Monitor. Ten se objeví jako plovoucí okno s titulkovým pruhem, za který ho můžete táhnout, a s tlačítky pro minimalizaci, maximalizaci, dlaždicové umístění a zavření. Každé plovoucí okno jeden takový pruh dostane, ať je kdekoli. Můžete ho umístit do dlaždic pomocí jeho tlačítka pro dlaždice nebo pomocí `Super + T` (a stisknout to znovu, aby bylo zase plovoucí, protože dlaždicově umístěné okno nemá titulkový pruh). Teď stiskněte `Super + Shift + F` a otevřete správce souborů. Budete mít hezké uspořádání do čtyř částí:

![Čtyři okna v dlaždicích: prohlížeč, terminál, monitor aktivity a správce souborů](images/navigation-fourway-tiling.webp)

### Pohyb po ploše

Tohle jsou klávesové zkratky, které budete používat celý den. Úplný seznam je v [klávesových zkratkách](10-hotkeys.md) a `Super + K` ho zobrazí na obrazovce.

| Klávesová zkratka | Funkce |
| --- | --- |
| `Super + Arrow` | Přesune fokus na okno v daném směru. Kurzor se přesune do jeho středu a na okraji obrazovky fokus pokračuje na monitor na dané straně |
| `Super + Shift + Arrow` | Prohodí okno s oknem v daném směru |
| `Super + 2` | Přejde na druhou pracovní plochu |
| `Super + Shift + 2` | Přesune fokuskvané okno na druhou pracovní plochu (`Super + Shift + 1` ho přesune zpět) |
| `Super + Shift + Alt + 2` | Přesune fokuskvané okno na druhou pracovní plochu, aniž na ni přepne |
| `Super + W` nebo `Super + Q` | Zavře okno |
| `Ctrl + Alt + Delete` | Zavře všechna okna |
| `Super + F` | Celá obrazovka |
| `Super + Alt + F` | Celá šířka při zachování horní lišty |
| `Super + Ctrl + F` | Celá obrazovka uvnitř okna (skvělé pro YouTube!) |

Pokud podržíte `Super` a myší kliknete na okno, budete moct přeuspořádat, kde sedí. Pokud podržíte `Super` a použijete pravé tlačítko myši, můžete okno volně měnit jeho velikost.

### Více než jeden monitor

S více než jedním monitorem má každý monitor vlastní pracovní plochy 1 až 10 a horní lišta každého monitoru ukazuje jeho vlastní pracovní plochy a tu, kterou právě zobrazuje.

- `Super + 2` přejde na druhou pracovní plochu monitoru, na kterém jste.
- `Super + Tab` prochází pracovní plochy na monitoru, na kterém jste.
- `Super + Shift + Ctrl + Arrows` přesune okno, na kterém jste, na monitor v daném směru, na pracovní plochu, kterou zobrazuje.
- `Super + Shift + Alt + Arrows` přesune pracovní plochu, na které jste, na monitor v daném směru, kde převezme stejné číslo, pokud je volné.

Monitor si své pracovní plochy ponechá, když ho odpojíte: připojí se k jiné obrazovce, očíslované až po těch, které už má, a když se monitor vrátí, vrátí se pod svými starými čísly.

### Rozložení dwindle vs. posuvné rozložení

Výchozí rozložení Omarchy se nazývá dwindle. Všechna okna, která otevřete na jedné pracovní ploše, udržuje neustále viditelná, i kdyby je kvůli tomu muselo zmenšit.

![Rozložení dwindle se třemi okny sdílejícími jednu pracovní plochu](images/navigation-dwindle-layout.webp)

Můžete se ale také rozhodnout změnit pracovní plochu na posuvné rozložení, kde jsou okna seřazená vedle sebe až za viditelný okraj displeje. Nebo z ní můžete udělat plovoucí, kde se okna volně překrývají a umísťujete je sami.

![Posuvné rozložení se dvěma okny na celou výšku a oznámením, že rozložení pracovní plochy je nastavené na posuvné](images/navigation-scrolling-layout.webp)

Stisknutí `Super + L` změní jednu pracovní plochu na plovoucí, další stisknutí ji změní na posuvnou a třetí stisknutí ji vrátí na dwindle. `Super + Alt + L` je prochází opačným směrem.

Horní lišta označuje pracovní plochu, na které jste, jejím rozložením: čtverec pro dwindle, trojúhelník pro plovoucí a kruh pro posuvné. Kliknutí na tuto značku rozložení také cyklicky přepíná a to samé dělá i klávesa displeje na laptopech, které ji mají.

Volba je pro každou pracovní plochu zvlášť a zústává. Takže pracovní plochu 1 si můžete nechat na dwindle pro prohlížení a pracovní plochu 2 na posuvném pro kód a po restartu se vrátí právě takto.

Okno, které plave tak jako tak (to, které jste vysunuli pomocí `Super + T`, nebo aplikace, která se vždy otevírá jako plovoucí), zůstane plovoucí, když se pracovní plocha vrátí k dlaždicím.

### Výchozí rozložení

Nové pracovní plochy a každá, které jste pomocí `Super + L` nedali vlastní rozložení, používají výchozí rozložení. Vyberete ho v _Vzhled > Rozložení pracovní plochy_: Dlaždicové, Plovoucí nebo Posuvné. `omarchy hyprland workspace layout default scrolling` ho nastaví z terminálu.

Změna výchozího rozložení na něj resetuje každou pracovní plochu bez oken, zatímco ta, která na sobě okna má, si ponechá rozložení, které má. Okno minimalizované do docku se stále počítá jako okno na pracovní ploše, kterou opustilo.

### Plovoucí pracovní plochy

Plovoucí pracovní plocha funguje jako tradiční plocha: okna se překrývají a sami je přesouváte a měníte jejich velikost. Každé okno dostane titulkový pruh v barvách vašeho motivu s tlačítky pro minimalizaci, maximalizaci, dlaždicové umístění a zavření.

![Plovoucí pracovní plocha s překrývajícími se okny, každé s titulkovým pruhem a tlačítky pro minimalizaci, maximalizaci, dlaždicové umístění a zavření](images/navigation-floating-workspace.webp)

- Klikněte na okno a přeneste ho dopředu.
- Měňte jeho velikost z libovolné hrany nebo rohu.
- Dvojitým kliknutím na titulkový pruh okno maximalizujete a přitom ponecháte horní lištu na očích a znovu dvojitým kliknutím získáte zpět jeho starou velikost.
- `Super + M` minimalizuje fokuskvané okno také. Minimalizované okno čeká v docku; klikněte na jeho aplikaci a přivedete ho zpět.

Chrome a další prohlížeče založené na Chromium dostanou stejný titulkový pruh, protože Omarchy je nastavuje tak, aby používaly systémový titulkový pruh. Prohlížeč, který jste přepnuli zpět na jeho vlastní rám, titulkový pruh přeskočí a místo něj použije vlastní záhlaví; `Super + Alt + F` ho maximalizuje a `Super + M` ho minimalizuje.

### Dock

Každá pracovní plocha má dock s vašimi připnutými aplikacemi, vším, co právě běží, a tlačítkem aplikací, které otevře mřížku všech aplikací. `Super + Alt + Space` a _Aplikace_ v nabídce Omarchy tuto mřížku otevřou také. Dock zůstává venku, dokud je pracovní plocha prázdná, a jakmile má pracovní plocha okno, skryje se, dokud ukazatel nedosáhne její hrany. Okno na celou obrazovku ho skryje úplně.

![Dock zobrazený přes dvě okna v dlaždicích, správce souborů a Neovim](images/navigation-dock-windows.webp)

![Mřížka aplikací s vyhledávacím polem a ikonou pro každou nainstalovanou aplikaci](images/navigation-apps-grid.webp)

| Udělejte toto | K tomuto |
| --- | --- |
| Klikněte na aplikaci | Otevřete ji nebo přeneste její okno dopředu. Klikněte znovu a procházejte její okna |
| Klikněte prostředním tlačítkem na aplikaci | Otevřete nové okno |
| Klikněte pravým tlačítkem na aplikaci | Nechte ji v docku, vyjměte ji z něj nebo ji ukončete |
| Táhněte ikonu podél docku | Přesuňte ji. Přetažení běžící aplikace mezi ostatní ji tam ponechá |
| Táhněte tlačítko aplikací k jiné hraně obrazovky | Přesuňte dock tam |
| Klikněte pravým tlačítkem na tlačítko aplikací | Nastavte _Pozice_, _Rozložení_, _Viditelnost_ a _Pozadí_ |
| Klikněte pravým tlačítkem na aplikaci v mřížce nebo stiskněte `Delete` | Odinstalujte ji |

Několik aplikací na kliknutí odpovídá jinak. Files přivede zpět pouze okno z pracovní plochy, na které jste, a jinak otevře nové. Terminal a Agent vždy spustí další okno, i když minimalizované okno se vrátí jako první. Aplikace, které si necháváte v docku, jsou vybledlé, dokud neběží.

Nabídka tlačítka aplikací, _Vzhled_ v nabídce Omarchy a příkazy v terminálu mění všechna stejná nastavení:

| Nastavení | Co dělá | V nabídce Omarchy | Z terminálu |
| --- | --- | --- | --- |
| _Pozice_ | Vybere hranu obrazovky, na které dock sedí | _Vzhled > Dock > Pozice_ | `omarchy dock position left` |
| _Rozložení_ | Nastaví [výchozí rozložení](#the-default-layout) | _Vzhled > Rozložení pracovní plochy_ | `omarchy hyprland workspace layout default scrolling` |
| _Viditelnost_ | Ponechá dock vždy zapnutý, nechá ho první aplikací skrýt nebo ho ponechá vždy skrytý | _Vzhled > Dock > Viditelnost_ | `omarchy dock visibility always` |
| _Pozadí_ | Ponechá ikony vždy _Glassy_ nebo _Clear_ | _Vzhled > Dock > Pozadí_ | `omarchy dock background glassy` |

Pokud nenastavíte pozadí, ikony stojí holé na prázdné pracovní ploše a na skleněné poličce, která rozmaže cokoli za nimi, jakmile má pracovní plocha okno.

Dock vypnete pomocí _Vzhled > Dock > Viditelnost > Vypnout_ nebo `omarchy dock visibility off`.

### Ikony na ploše

Plocha je tak, jak přichází, holá. _Vzhled > Ikony na ploše_ umístí ikony podél její levé nebo pravé strany, pro váš počítač, domovskou složku, dokumenty, disk, síť, prohlížeč, terminál, nastavení a koš. Dvojitým kliknutím jednu otevřete.

Pokud chcete mít jen některé z nich, pojmenujte ty, které chcete, v daném pořadí:

```bash
omarchy desktop icons left home documents trash
omarchy desktop icons off
```

### Seskupování oken

Skupina je několik oken sdílejících jednu dlaždici, jako karty. Okna seskupujete pomocí `Super + G`. Jakmile jste ve skupině, každé okno, které spustíte, dokud je to aktivní, bude do skupiny patřit. Mezi těmito seskupenými okny se můžete pohybovat pomocí `Super + Ctrl + Arrow Left/Right` nebo `Super + Alt + 1/2/3/4`, čímž přejdete přímo na seskupená okna v pořadí.

Okno můžete ze seskupení přesunout ven pomocí `Super + Alt + G` nebo celou skupinu rozebrat opětovným stisknutím `Super + G`. Nakonec můžete okna mimo skupinu přesunout do ní pomocí `Super + Alt + Arrows`.

### Vyjímání oken

Okno můžete vyjmout z jeho přiřazení pracovní ploše pomocí `Super + O`. Tím ho připnete jako plovoucí okno, které vás následuje na jakoukoli pracovní plochu, na kterou přejdete. Skvělé pro přehrávače videa a podobné věci.

![Monitor aktivity vyjmutý a plovoucí nad dvěma okny v dlaždicích](images/navigation-popped-window.webp)

### Pracovní plocha scratchpad

Existuje speciální pracovní plocha scratchpad v plné velikosti, která překrývá jakoukoli pracovní plochu, na které právě jste. K tomu, co je na ní, se dostanete pomocí `Super + S` a okna tam umísťujete pomocí `Super + Alt + S`.

Hodí se dobře pro ovládací prvky nebo terminál, se kterým chcete rychle pracovat, aniž opustíte aktuální pracovní plochu.

### Konzole Quake

Nakonec je tu konzole Quake s poloviční výškou, která se spustí dolů přes jakoukoli pracovní plochu, na které právě jste. Přepínáte ji pomocí `Super + the key above Tab` (grave na rozloženích US) a okno tam umístíte pomocí `Super + Shift + the key above Tab`.

Když se poprvé otevře, spustí vašeho výchozího [agenta](32-ai.md), nebo vás požádá, abyste si jednoho vybrali, pokud jste si ještě žádného nezvolili. Dokud konzole drží jediné okno, spustí se dolů jako vystředěný panel místo toho, aby zabírala celou obrazovku. Umístěte na ni druhou aplikaci a vrátí se do plné šířky, aby ty dvě měly místo sedět vedle sebe.

Pokud chcete okno přesunout pryč ze scratchpadu nebo z konzole, pošlete ho přímo na jinou pracovní plochu něčím jako `Super + Shift + 1`.

### Chce to trochu zvyku!

Chvíli trvá, než si na takovou navigaci po ploše zvyknete, ale jakmile to zvládnete, bude těžké vrátit se k tradičnímu zážitku plochy ovládané myší!
