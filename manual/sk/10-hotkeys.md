# Klávesové skratky

Toto je prehľad každej klávesovej skratky, ktorú Omarchy nastavuje. Nemusíte sa ju učiť naspamäť: `Super + K` zobrazí všetky hlavné klávesové skratky na obrazovke (`Super + Alt + K` pre Tmux a `Super + Ctrl + K` pre Herdr). Ak práve začínate, najprv si prečítajte [okná a pracovné priestory](08-navigation.md).

Super je kláves Windows na klávesnici PC a Command na klávesnici Mac.

## Ako sú klávesové skratky usporiadané

Každá klávesová skratka leží na jednej rovine, ktorú určujú jej modifikátory, a každá rovina má jednu úlohu. Práve to bráni tomu, aby sa klávesové skratky navzájom prelinali, a znamená to, že zvyčajne uhádnete, kde čo nájdete.

| Rovina | Čo tam patrí | Príklady |
| --- | --- | --- |
| `Super + key` | Systém: okná, pracovné priestory, rozloženia a hlavné ponuky | `Super + Space` ponuka Omarchy, `Super + W` zavrieť okno, `Super + F` celá obrazovka |
| `Super + Shift + key` | Aplikácie | `Super + Shift + B` prehliadač, `Super + Shift + E` e-mail, `Super + Shift + N` editor |
| `Super + Ctrl + key` | Panely a systémové ponuky | `Super + Ctrl + A` zvuk, `Super + Ctrl + N` sieť, `Super + Ctrl + C` ponuka snímania |
| `Super + Ctrl + Alt + key` | Rýchle akcie a oznámenia | `Super + Ctrl + Alt + T` zobraziť čas, `Super + Ctrl + Alt + B` batéria, `Super + Ctrl + Alt + C` snímka obrazovky |

Pridanie `Alt` ku klávesovej skratke vám dá variant tej istej veci, nikdy niečo nesúvisiace:

- `Super + Shift + B` otvára prehliadač; `Super + Shift + Alt + B` otvára súkromné okno
- `Super + Shift + E` otvára e-mail; `Super + Shift + Alt + E` začína nový
- `Super + F` prejde na celú obrazovku; `Super + Alt + F` prejde na celú šírku
- `Super + Ctrl + C` otvára ponuku snímania; `Super + Ctrl + Alt + C` ponuku preskočí a urobí snímku obrazovky

Pri pridávaní klávesovej skratky:

1. Najprv vyberte rovinu podľa toho, čo robí, potom vyberte kláves.
2. Nepremiestňujte existujúcu klávesovú skratku, aby ste uvoľnili miesto. Nájdite voľný kláves na správnej rovine.
3. `Alt` používajte len pre variant klávesovej skratky bez neho.

Niekoľko klávesových skratiek tieto pravidlá porušuje, pretože je to pohodlné. `Shift` so šípkou alebo s `Tab` presúva alebo obracia smer namiesto otvárania aplikácie a `Print`, mediálne klávesy, `Alt + Tab` a `Ctrl + Alt + Del` fungujú tak, ako všade inde. Sú to výnimky, nie vzory na kopírovanie.

Ak vám predvolená skratka nevyhovuje (povedzme, že chcete `Super + Shift + S` pre snímky obrazovky ako vo Windows), premapujte ju v ponuke Omarchy v časti _Setup > Keyboard > Keybindings_.

## Navigácia

Pozrite si [okná a pracovné priestory](08-navigation.md), kde nájdete prehľad týchto skratiek.

### Ponuky a pomoc

| Klávesová skratka | Funkcia |
| --- | --- |
| `Super + Space` | Ponuka Omarchy (aplikácie a všetko ostatné) |
| `Super + Alt + Space` | Mriežka aplikácií |
| `Super + D` | Spustiť alebo zastaviť dialóg s agentom (na ukončenie povedzte „stop“) |
| `Super + Escape` | Systémová ponuka (uspať, reštartovať atď.) |
| `Super + Ctrl + L` | Zamknúť počítač |
| `Super + K` | Zobraziť všetky klávesové skratky |
| `Super + Alt + K` | Zobraziť klávesové skratky pre tmux |
| `Super + Ctrl + K` | Zobraziť klávesové skratky pre herdr |
| `Super + I` | Prepnúť jazyk vstupu (pri viac ako jednom rozložení alebo metóde vstupu) |
| `Super + Shift + I` | Prepnúť jazyk vstupu späť |

### Okná a zameranie

| Klávesová skratka | Funkcia |
| --- | --- |
| `Super + W` or `Super + Q` | Zavrieť okno |
| `Ctrl + Alt + Del` | Zavrieť všetky okná |
| `Super + M` | Minimalizovať okno do doku |
| `Super + T` | Prepnúť okno medzi dlaždicovým a plávajúcim režimom |
| `Super + J` | Prepnúť polohu okna (vodorovná/zvislá) |
| `Super + O` | Prepnúť okno do režimu sticky'n'floating |
| `Super + F` | Prejsť na celú obrazovku |
| `Super + Alt + F` | Prejsť na celú šírku |
| `Super + Ctrl + F` | Prejsť na celú obrazovku vo vnútri okna |
| `Super + Arrow` | Presunúť zameranie na okno v smere šípky, na okraji obrazovky prejsť na monitor na tej strane |
| `Super + Shift + Arrow` | Vymeniť okno s iným oknom v smere šípky vrátane okna na monitore na tej strane |
| `Super + Left Mouse` | Ťahať okno |
| `Super + Right Mouse` | Meniť veľkosť okna |
| `Alt + Tab` | Cyklicky prechádzať dopredu oknami na aktívnom pracovnom priestore |
| `Alt + Shift + Tab` | Cyklicky prechádzať dozadu oknami na aktívnom pracovnom priestore |

### Rozloženia

| Klávesová skratka | Funkcia |
| --- | --- |
| `Super + L` | Cyklicky prechádzať rozloženiami dwindle, floating a scrolling |
| `Super + Alt + L` | Cyklicky prechádzať rozloženiami v opačnom poradí |

### Pracovné priestory

| Klávesová skratka | Funkcia |
| --- | --- |
| `Super + 1…9/0` | Prejsť na konkrétny pracovný priestor (0 je 10) na zameranom monitore |
| `Super + Tab` | Prejsť na ďalší pracovný priestor na zameranom monitore |
| `Super + Shift + Tab` | Prejsť na predchádzajúci pracovný priestor na zameranom monitore |
| `Super + Ctrl + Tab` | Prejsť na naposledy používaný pracovný priestor na zameranom monitore |
| `Super + Shift + 1…9/0` | Presunúť okno na pracovný priestor na zameranom monitore |
| `Super + Shift + Alt + 1…9/0` | Presunúť okno na pracovný priestor na zameranom monitore bez prechodu za ním |
| `Super + Scroll Wheel` | Posúvať sa pracovnými priestormi na zameranom monitore |
| `Super + S` | Prepnúť úplný scratchpad |
| `Super + Alt + S` | Presunúť okno do úplného scratchpadu |
| `Super + U` | Zobraziť alebo skryť pracovný priestor agentov, kde vám agenti nezavadzajú |
| `Super + the key above Tab` (grave on US layouts) | Prepnúť konzolu Quake |
| `Super + Shift + the key above Tab` (grave on US layouts) | Presunúť okno do konzoly Quake |

Na touchpade prepínajú troj- a štvorprstové gestá pracovné priestory, presúvajú okná a otvárajú ponuku a konzolu Quake; gestá nájdete v časti [klávesnica, myš a trackpad](35-keyboard-mouse-trackpad.md).

### Monitory a priblíženie

| Klávesová skratka | Funkcia |
| --- | --- |
| `Super + Shift + Ctrl + Arrows` | Presunúť okno na monitor v danom smere |
| `Super + Shift + Alt + Arrows` | Presunúť pracovný priestor na monitor v danom smere |
| `Ctrl + Alt + Tab`| Cyklicky presúvať zameranie dopredu cez monitory |
| `Ctrl + Alt + Shift + Tab`| Cyklicky presúvať zameranie dozadu cez monitory |
| `Super + /` | Prechádzať dopredu možnosťami škálovania monitora |
| `Super + Alt + /` | Prechádzať dozadu možnosťami škálovania monitora |
| `Super + Ctrl + Z` | Priblížiť obrazovku (opakovaním priblížite viac) |
| `Super + Ctrl + Alt + Z` | Úplne oddialiť obrazovku |

### Zmena veľkosti okien

| Klávesová skratka | Funkcia |
| --- | --- |
| `Super + Minus` | Rozšíriť okno doľava |
| `Super + Equal` | Zúžiť okno zľava |
| `Super + Shift + Minus` | Zúžiť okno zhora |
| `Super + Shift + Equal` | Rozšíriť okno nadol |
| `Super + Alt + Minus/Equal` | Rovnaká zmena veľkosti v menších krokoch |
| `Super + Ctrl + Minus/Equal` | Rovnaká zmena veľkosti vo väčších krokoch |
| `Super + Alt + Home` | Uložiť šírku okna |
| `Super + Home` | Obnoviť uloženú šírku okna |

Zmena veľkosti používa dva klávesy napravo od 0, nech už na nich vaša klávesnica tlačí čokoľvek: `-` a `=` na amerických klávesniciach, `+` a `´` na dánskych a švédskych, `+` a `\` na nórskych, `ß` a `´` na nemeckých, `'` a `¡` na španielskych a `-` a `^` na japonských (JIS). `Super + K` ich uvádza tak, ako ich tlačí vaša klávesnica. Na JIS je `Super + ^` vlastne `Super + Equal`, zatiaľ čo `Super + Shift + -` (ktoré píše `=`) je `Super + Shift + Minus`. Škálovanie monitora a správca hesiel používajú `/`; na rozloženiach, ktoré píšu `/` len so Shiftom, ako väčšina európskych, používajú namiesto toho kláves naľavo od pravého Shiftu (`-` na dánskych a nemeckých).

### Skupiny okien

| Klávesová skratka | Funkcia |
| --- | --- |
| `Super + G` | Prepnúť zoskupovanie okien |
| `Super + Alt + G` | Presunúť okno zo skupiny |
| `Super + Alt + Tab` | Cyklicky prechádzať oknami v skupine |
| `Super + Alt + Shift + Tab` | Cyklicky prechádzať dozadu oknami v skupine |
| `Super + Alt + Scroll Wheel` | Cyklicky prechádzať oknami v skupine |
| `Super + Alt + 1/2/3/4/5` | Prejsť na konkrétne okno v skupine |
| `Super + Alt + Arrow` | Presunúť okno do skupiny v smere šípky vrátane okna na monitore na tej strane |
| `Super + Ctrl + Left/Right` | Presúvať sa medzi oknami vnútri dlaždicovej skupiny |

## Systémové ovládanie

| Klávesová skratka                  | Funkcia              |
| ----------------------- | --------------------- |
| `Super + Ctrl + A`           | Panel zvuku    |
| `Super + Ctrl + B`           | Panel Bluetooth    |
| `Super + Ctrl + N`           | Panel Wi-Fi a siete    |
| `Super + Ctrl + D`           | Panel displeja    |
| `Super + Ctrl + P`           | Panel napájania    |
| `Super + Ctrl + X`           | Panel agentov    |
| `Super + Ctrl + Alt + D`           | Panel kalendára    |
| `Super + Ctrl + Alt + E`           | Panel svetového času    |
| `Super + Ctrl + 1-9`           | Prepnúť panel lišty podľa polohy    |
| `Super + Ctrl + S` | Ponuka zdieľania (cez LocalSend) |
| `Super + Ctrl + C` | Ponuka snímania (snímka obrazovky, nahrávanie, výber farby) |
| `Super + Ctrl + O` | Ponuka prepínačov |
| `Super + Ctrl + H` | Ponuka hardvéru |
| `Super + Ctrl + E` | Výber emoji |
| `Super + Ctrl + .` | Prekódovať médiá |
| `Super + Shift + Ctrl + A` | Spustiť predvoleného agenta |
| `Power` key | Systémová ponuka |
| `Super + Shift + Copilot` key | Ponuka Omarchy |

## Úpravy

| Klávesová skratka                  | Funkcia              |
| ----------------------- | --------------------- |
| `Shift + Brightness Up` | Maximálny jas obrazovky |
| `Shift + Brightness Down` | Minimálny jas obrazovky |
| `Alt + Brightness Up/Down` | Presné zmeny jasu po 1 % |
| `Alt + Volume Up/Down` | Presné zmeny hlasitosti po 1 % |
| `Keyboard Brightness Up/Down` | Podsvietenie klávesnice jasnejšie/tmavšie |
| `Keyboard Backlight` | Cyklicky prechádzať úrovňami podsvietenia klávesnice |
| `Ctrl + Brightness Up/Down` | Podsvietenie klávesnice jasnejšie/tmavšie na klávesniciach bez vlastných klávesov |
| `Mic Mute` | Stlmiť mikrofón |
| `Shift + Mute` | Prepnúť výstup zvuku |
| `Touchpad Toggle` | Zapnúť alebo vypnúť touchpad |
| `Display` key | Cyklicky prechádzať rozložením pracovného priestoru |
| `Alt + Play` | Ďalšia skladba |
| `Alt + Shift + Play` | Predchádzajúca skladba |

## Spúšťanie aplikácií

| Klávesová skratka                  | Funkcia              |
| ----------------------- | --------------------- |
| `Super + Return`           | Terminál    |
| `Super + Alt + Return` | Terminál Tmux |
| `Super + Ctrl + Return` | Herdr (správca agentov) |
| `Super + Shift + Return` or `Super + Shift + B`  | Prehliadač    |
| `Super + Shift + Alt + B`           | Prehliadač (súkromný/inkognito)    |
| `Super + Shift + F`           | Správca súborov    |
| `Super + Shift + Alt + F`           | Správca súborov v cwd terminálu    |
| `Super + Shift + M`           | Hudba (Spotify)    |
| `Super + Shift + Alt + M`           | Hudba (cliamp)    |
| `Super + Shift + /`           | Správca hesiel (1password)    |
| `Super + Shift + Q` or `Calculator` key  | Kalkulačka (Omacalc)    |
| `Super + Shift + D`           | Docker (lazydocker, po nainštalovaní)    |
| `Super + Shift + T`           | Aktivita (btop)    |
| `Super + Shift + N`           | Editor (Plain alebo váš zvolený predvolený)  |
| `Super + Shift + C`           | Kalendár ([HEY](https://hey.com/))  |
| `Super + Shift + E`           | E-mail ([HEY](https://hey.com/))  |
| `Super + Shift + Alt + E`           | Nový e-mail ([HEY](https://hey.com/))  |
| `Super + Shift + A`           | AI (ChatGPT)  |
| `Super + Shift + Alt + A`           | AI (Grok)  |
| `Super + Shift + G`           | Správy (Signal)  |
| `Super + Shift + P`           | Google Photos  |
| `Super + Shift + S`           | Google Maps  |
| `Super + Shift + Alt + G`           | Správy (WhatsApp)  |
| `Super + Shift + Ctrl + G`           | Správy (Google)  |
| `Super + Shift + O`           | Obsidian  |
| `Super + Shift + W`           | Písanie (Omawrite)  |
| `Super + Shift + X`           | X |
| `Super + Shift + Alt + X`           | X (nový príspevok) |
| `Super + Shift + Y`           | YouTube |

Klávesové skratky zmeníte alebo pridáte v časti _Setup > Keyboard > Keybindings_.

V edícii pre Čínu vedú klávesové skratky pre služby, ktoré v pevninskej Číne nefungujú, na ich miestne náhrady: `Super + Shift + A` otvára DeepSeek, `Super + Shift + Alt + A` Qwen, `Super + Shift + Y` Bilibili, `Super + Shift + S` Amap a `Super + Shift + X` Weibo. Klávesové skratky pre Spotify, Signal, HEY, WhatsApp, Google Messages a Google Photos tam zostávajú nenaviazané.

## Univerzálna schránka

| Klávesová skratka                  | Funkcia              |
| ----------------------- | --------------------- |
| `Super + A`           | Vybrať všetko v aplikáciách, ktoré podporujú `Ctrl + A`    |
| `Super + C`           | Kopírovať    |
| `Super + X`           | Vystrihnúť (nie v termináli)    |
| `Super + V`           | Prilepiť    |
| `Super + Ctrl + V`           | Správca schránky    |

Fungujú všade vrátane terminálu. Pozrite si [schránku](11-unified-clipboard-history.md).

## Snímanie

| Klávesová skratka              | Funkcia                       |
| ------------------- | ------------------------------ |
| `Print Screen`            | Snímka obrazovky                      |
| `Super + Ctrl + Alt + C`            | Snímka obrazovky (tá istá snímka pre klávesnice bez klávesu Print Screen) |
| `Super + Ctrl + C` | Ponuka snímania |
| `Alt + Print Screen`            | Nahrávanie obrazovky                     |
| `Super + Shift + Ctrl + Alt + C` | Nahrávanie obrazovky bez zvuku bez ponuky (opätovným stlačením zastavíte) |
| `Super + Print Screen` | Výber farby |
| `Super + Ctrl + Print Screen` | Extrakcia textu do schránky |
| `Super + Alt + [` | Zmenšiť prekrytie webkamery počas nahrávania |
| `Super + Alt + ]` | Zväčšiť prekrytie webkamery počas nahrávania |
| `Alt + Shift + L` | Kopírovať aktuálnu URL z webovej aplikácie alebo prehliadača |
| `Alt + Shift + D` | Stiahnuť video na aktuálnej stránke do `~/Videos` |
| `Alt + Space` | Spustiť/zastaviť diktovanie (vyžaduje _Setup > Defaults > Dictation_) |
| `Right Alt` | Podržaním diktovať (vyžaduje _Setup > Defaults > Dictation_) |

Pri nahrávaní obrazovky sa klávesová skratka najprv spýta, aký zvuk chcete, a potom spustí nahrávanie. Opätovným stlačením ho zastavíte. Podrobnosti nájdete v časti [snímky obrazovky a nahrávanie](14-screenshots-recording.md).

Všetky možnosti snímania sú dostupné aj v časti _Trigger > Capture_ v ponuke Omarchy (`Super + Space`).

## Oznámenia

| Klávesová skratka                  | Funkcia              |
| ----------------------- | --------------------- |
| `Super + ,` | Vykonať akciu pri najnovšom oznámení: otvoriť ho alebo stlačiť jeho jediné tlačidlo, vybrať z jeho možností alebo ho zrušiť, keď žiadne nemá  |
| `Super + Shift + ,` | Zrušiť všetky oznámenia |
| `Super + Ctrl + ,` | Ovládať oznámenia klávesnicou  |
| `Super + Alt + ,` | Zrušiť najnovšie oznámenie  |
| `Super + Shift + Alt + ,` | Otvoriť históriu oznámení  |
| `Super + Ctrl + Alt + ,` | Prepnúť stíšenie oznámení  |

## Štýl

| Klávesová skratka                  | Funkcia              |
| ----------------------- | --------------------- |
| `Super + Ctrl + T` | Vybrať novú tému (aj `Super + Ctrl + Shift + Space`) |
| `Super + Ctrl + W` | Vybrať pozadie témy (aj `Super + Ctrl + Space`) |
| `Super + Backspace` | Prepnúť priehľadnosť okna |
| `Super + Ctrl + Backspace` | Prepnúť štvorcový pomer strán jedného okna |

Vlastné obrázky pozadia pridáte cez _Install > Style > Background_ v ponuke Omarchy.

Všetky možnosti štýlu sú dostupné aj v časti _Appearance_ v ponuke Omarchy (`Super + Space`).

## Prepínače

| Klávesová skratka                  | Funkcia              |
| ----------------------- | --------------------- |
| `Super + Ctrl + I` | Prepnúť zamykanie pri nečinnosti |
| `Super + Ctrl + Delete` | Prepnúť zapnutie/vypnutie displeja notebooku |
| `Super + Ctrl + Alt + Delete` | Prepnúť zrkadlenie displeja notebooku |
| `Super + Shift + Space` | Prepnúť hornú lištu  |
| `Shift + Play` | Prepnúť na ďalší zdroj médií |
| `Super + Shift + Backspace` | Prepnúť medzery medzi oknami |
| `Super + Ctrl + Alt + F` | Prepnúť celoobrazovkovú pracovnú plochu (horná lišta + medzery medzi oknami) |

## Pripomienky

| Klávesová skratka                  | Funkcia              |
| ----------------------- | --------------------- |
| `Super + Ctrl + R` | Nastaviť pripomienku  |
| `Super + Ctrl + Alt + R` | Zobraziť všetky pripomienky  |
| `Super + Ctrl + Shift + R` | Vymazať všetky pripomienky  |

## Upozornenia

| Klávesová skratka                  | Funkcia              |
| ----------------------- | --------------------- |
| `Super + Ctrl + Alt + T` | Zobraziť čas ako oznámenie  |
| `Super + Ctrl + Alt + B` | Zobraziť batériu ako oznámenie  |
| `Super + Ctrl + Alt + W` | Prepnúť počasie ako oznámenie  |

## Tmux

Väčšina klávesových skratiek Tmux začína prefixovým klávesom: stlačte ho, pustite ho a potom stlačte ďalší kláves. Prefix je `Ctrl + Space` (funguje aj `Ctrl + B`). Tieto klávesové skratky môžete zmeniť v súbore `~/.config/tmux/tmux.conf`. Čo je Tmux, nájdete v časti [terminál](25-terminal.md#tmux).

### Panely

| Klávesová skratka                  | Funkcia              |
| ----------------------- | --------------------- |
| `Prefix + v` | Rozdeliť panel vedľa (zvisle) |
| `Prefix + h` | Rozdeliť panel nižšie (vodorovne) |
| `Prefix + x` | Ukončiť panel |
| `Prefix + z` | Prepnúť priblíženie panela (celá obrazovka) |
| `Alt + Return` | Rozdeliť panel nižšie (bez prefixu) |
| `Alt + Shift + Return` | Rozdeliť panel vedľa (bez prefixu) |
| `Alt + Escape` | Ukončiť panel (bez prefixu) |
| `Ctrl + Alt + Arrows` | Presúvať sa medzi panelmi |
| `Ctrl + Alt + Shift + Arrows` | Meniť veľkosť panelov |

### Okná

| Klávesová skratka                  | Funkcia              |
| ----------------------- | --------------------- |
| `Prefix + c` | Nové okno |
| `Prefix + k` | Ukončiť okno |
| `Prefix + r` | Premenovať okno |
| `Alt + 1-9` | Prejsť na konkrétne okno |
| `Alt + Arrow Left/Right` | Presúvať sa medzi oknami |
| `Alt + Shift + Arrow Left/Right` | Presunúť okno doľava/doprava |

### Relácie

| Klávesová skratka                  | Funkcia              |
| ----------------------- | --------------------- |
| `Prefix + C` | Nová relácia |
| `Prefix + K` | Ukončiť reláciu |
| `Prefix + R` | Premenovať reláciu |
| `Prefix + N` | Ďalšia relácia |
| `Prefix + P` | Predchádzajúca relácia |
| `Alt + Arrow Up/Down` | Presúvať sa medzi reláciami |
| `Prefix + s` | Zobraziť zoznam relácií |
| `Prefix + d` | Odpojiť sa od relácie |

### Režim kopírovania (v štýle vi)

| Klávesová skratka                  | Funkcia              |
| ----------------------- | --------------------- |
| `Prefix + [` | Vstúpiť do režimu kopírovania |
| `v` | Začať výber (v režime kopírovania) |
| `y` | Kopírovať výber (v režime kopírovania) |

### Všeobecné

| Klávesová skratka                  | Funkcia              |
| ----------------------- | --------------------- |
| `Prefix + q` | Znovu načítať konfiguráciu |
| `Prefix + ?` | Zobraziť klávesové skratky Tmux |
| `Prefix + :` | Príkazový riadok |

### Funkcie rozloženia Tmux

Tieto funkcie musíte spustiť vnútri relácie Tmux. Ako každá z nich vyzerá, nájdete v časti [funkcie rozloženia Tmux](25-terminal.md#tmux-layout-functions).

| Príkaz | Funkcia |
| ------- | -------- |
| `tdl <ai> [<second_ai>]` | Vytvoriť vývojové rozloženie s editorom, AI a terminálom |
| `tdlm <ai> [<second_ai>]` | Vytvoriť vývojové rozloženie pre každý podadresár |
| `tds` | Vytvoriť vývojový štvorec s editorom, sledovaním rozdielov, terminálom a opencode |
| `tsl <count> <command>` | Vytvoriť viacpanelové rozloženie swarm |

## Terminál Ghostty

Ghostty je jeden z [terminálov](25-terminal.md), ktoré môžete nainštalovať cez _Install > Terminal_ v ponuke Omarchy.

| Klávesová skratka                  | Funkcia              |
| ----------------------- | --------------------- |
| `Ctrl + Shift + E` | Nové rozdelenie nižšie |
| `Ctrl + Shift + O` | Nové rozdelenie vedľa |
| `Ctrl + Alt + Arrows` | Presúvať sa medzi rozdeleniami |
| `Super + Ctrl + Shift + Arrows` | Zmeniť veľkosť rozdelenia o 10 riadkov |
| `Super + Ctrl + Shift + Alt + Arrows` | Zmeniť veľkosť rozdelenia o 100 riadkov |
| `Ctrl + Shift + T` | Nová karta  |
| `Ctrl + Shift + Arrows` | Presúvať sa medzi kartami |
| `Alt + Numbers` | Prejsť na konkrétnu kartu |
| `Shift + Pg Up/Down` | Posúvať históriu |
| `Ctrl + Left mouse` | Otvoriť odkaz v prehliadači |

## Správca súborov

| Klávesová skratka              | Funkcia                       |
| ------------------- | ------------------------------ |
| `Ctrl + L`            | Prejsť na cestu                     |
| `Space`               | Náhlad súboru (navigácia šípkami) |
| `Alt + Up`       | Prejsť do nadradeného priečinka        |

## Neovim (s lazyvim)

### Navigácia

| Klávesová skratka                   | Funkcia                        |
| ------------------------ | ------------------------------- |
| `Space`                    | Zobraziť možnosti príkazov            |
| `Space Space`              | Otvoriť súbor cez fuzzy vyhľadávanie      |
| `Space E`                  | Prepnúť bočný panel                  |
| `Space G G`                | Zobraziť ovládanie git               |
| `Space S G`                | Vyhľadať obsah súboru             |
| `Ctrl + W W`               | Preskakovať medzi bočným panelom a editorom |
| `Ctrl + Left/right arrow`  | Zmeniť veľkosť bočného panela          |
| `Shift + H`                      | Prejsť na ľavú kartu súboru             |
| `Shift + L`                      | Prejsť na pravú kartu súboru            |
| `Space B D`                | Zavrieť kartu súboru                  |

### V bočnom paneli

| Klávesová skratka                   | Funkcia                        |
| ------------------------ | ------------------------------- |
| `A`                        | Pridať nový súbor v nadradenom adresári      |
| `Shift + A`                | Pridať nový podadresár v nadradenom adresári    |
| `D`                        | Odstrániť zvýraznený súbor/adresár     |
| `M`                        | Presunúť zvýraznený súbor/adresár       |
| `R`                        | Premenovať zvýraznený súbor/adresár     |
| `?`                        | Zobraziť pomoc pre všetky príkazy      |

[Pozrite si všetky klávesové skratky Neovim nakonfigurované v LazyVim](https://www.lazyvim.org/keymaps).

## Rýchle emoji

Pomocou `Super + Ctrl + E` zobrazíte kompletný výber emoji, ktorý vašu voľbu napíše priamo do aplikácie, v ktorej ste, alebo môžete použiť tieto možnosti rýchleho prístupu. Stlačte `Shift + CapsLock`, pustite ho a potom napíšte dva nasledujúce klávesy.

| Klávesová skratka       | EM | Nápoveda       |
| ------------ | -- | ---------- |
| `Shift + CapsLock M S` | 😄 | úsmev      |
| `Shift + CapsLock M C` | 😂 | plač        |
| `Shift + CapsLock M L` | 😍 | láska       |
| `Shift + CapsLock M V` | ✌️ | víťazstvo    |
| `Shift + CapsLock M H` | ❤️ | srdce      |
| `Shift + CapsLock M Y` | 👍 | áno        |
| `Shift + CapsLock M N` | 👎 | nie         |
| `Shift + CapsLock M F` | 🖕 | fuck       |
| `Shift + CapsLock M W` | 🤞 | želanie       |
| `Shift + CapsLock M R` | 🤘 | rock       |
| `Shift + CapsLock M K` | 😘 | bozk       |
| `Shift + CapsLock M E` | 🙄 | prevrátenie očí    |
| `Shift + CapsLock M I` | 😉 | žmurknutie       |
| `Shift + CapsLock M P` | 🙏 | modlitba |
| `Shift + CapsLock M D` | 🤤 | slintanie      |
| `Shift + CapsLock M M` | 💰 | peniaze      |
| `Shift + CapsLock M X` | 🎉 | xellebrate |
| `Shift + CapsLock M 1` | 💯 | 100%       |
| `Shift + CapsLock M T` | 🥂 | prípitok      |
| `Shift + CapsLock M O` |👌 | ok |
| `Shift + CapsLock M G` |👋 | pozdrav |
| `Shift + CapsLock M A` |💪 | rameno |
| `Shift + CapsLock M B` |🤯 | výbuch |

## Rýchle dopĺňanie

| Klávesová skratka       | Dopĺňanie       |
| ------------ |  ---------- |
| `Shift + CapsLock Space Space` | — (mdash)   |
| `Shift + CapsLock Space N` | Vaše meno (ako ste ho zadali pri nastavení)  |
| `Shift + CapsLock Space E` | Váš e-mail (ako ste ho zadali pri nastavení)  |

Ďalšie vlastné môžete pridať úpravou súboru `~/.XCompose` a potom spustením príkazu `omarchy restart xcompose` v termináli, aby sa zmeny načítali.
