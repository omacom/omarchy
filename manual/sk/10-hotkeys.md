# Klávesové skratky

Toto je prehľad každej klávesovej skratky, ktorú Omarchy nastavuje. Nemusíte sa ho učiť naspamäť: klávesová skratka `Super + K` zobrazí všetky hlavné klávesové skratky na obrazovke (`Super + Alt + K` pre skratky Tmux a `Super + Ctrl + K` pre skratky Herdr). Ak práve začínate, najskôr si prečítajte [okná a pracovné priestory](08-navigation.md).

Super je kláves Windows na klávesnici PC a kláves Command na klávesnici Mac.

## Ako sú klávesové skratky rozložené

Každá klávesová skratka je na jednej rovine, ktorú určujú jej modifikátory, a každá rovina má jednu úlohu. Vďaka tomu sa klávesové skratky navzájom nepletú a zvyčajne viete uhádnuť, kde niečo nájdete.

| Rovina | Čo tam nájdete | Príklady |
| --- | --- | --- |
| `Super + key` | Systém: okná, pracovné priestory, rozloženia a základné ponuky | `Super + Space` ponuka Omarchy, `Super + W` zatvoriť okno, `Super + F` celá obrazovka |
| `Super + Shift + key` | Aplikácie | `Super + Shift + B` prehliadač, `Super + Shift + E` e-mail, `Super + Shift + N` editor |
| `Super + Ctrl + key` | Panely a systémové ponuky | `Super + Ctrl + A` zvuk, `Super + Ctrl + N` sieť, `Super + Ctrl + C` ponuka zachytávania |
| `Super + Ctrl + Alt + key` | Rýchle akcie a hlásenia | `Super + Ctrl + Alt + T` zobraziť čas, `Super + Ctrl + Alt + B` batéria, `Super + Ctrl + Alt + C` snímka obrazovky |

Pridaním klávesu `Alt` ku klávesovej skratke získate variant toho istého, nikdy niečo nesúvisiace:

- `Super + Shift + B` otvorí prehliadač; `Super + Shift + Alt + B` otvorí súkromné okno
- `Super + Shift + E` otvorí e-mail; `Super + Shift + Alt + E` začne nový e-mail
- `Super + F` prejde na celú obrazovku; `Super + Alt + F` prejde na celú šírku
- `Super + Ctrl + C` otvorí ponuku zachytávania; `Super + Ctrl + Alt + C` preskočí ponuku a urobí snímku obrazovky

Pri pridávaní klávesovej skratky:

1. Najskôr vyberte rovinu podľa toho, čo robí, a potom vyberte kláves.
2. Nepremiestňujte existujúcu klávesovú skratku, aby ste uvoľnili miesto. Nájdite voľný kláves na správnej rovine.
3. Kláves `Alt` používajte len pre variant klávesovej skratky bez neho.

Niekoľko klávesových skratiek tieto pravidlá porušuje, pretože je to pohodlné. Kláves `Shift` so šípkou alebo klávesom `Tab` presúva alebo obracia smer namiesto otvárania aplikácie a klávesy `Print`, mediálne klávesy, `Alt + Tab` a `Ctrl + Alt + Del` fungujú rovnako ako všade inde. Sú to výnimky, nie vzory na kopírovanie.

Ak vám predvolená skratka nevyhovuje (povedzme, že chcete `Super + Shift + S` pre snímky obrazovky ako vo Windows), premapujte ju v ponuke Omarchy v časti _Setup > Keyboard > Keybindings_.

## Navigácia

Prechádzku týmito skratkami nájdete v časti [okná a pracovné priestory](08-navigation.md).

### Ponuky a pomoc

| Klávesová skratka | Funkcia |
| --- | --- |
| `Super + Space` | Ponuka Omarchy (aplikácie a všetko ostatné) |
| `Super + Alt + Space` | Mriežka aplikácií |
| `Super + D` | Spustiť alebo zastaviť dialóg s agentom (povedzte "stop" na ukončenie) |
| `Super + Escape` | Systémová ponuka (uspanie, reštart atď.) |
| `Super + Ctrl + L` | Zamknúť počítač |
| `Super + K` | Zobraziť všetky klávesové skratky |
| `Super + Alt + K` | Zobraziť klávesové skratky tmux |
| `Super + Ctrl + K` | Zobraziť klávesové skratky herdr |
| `Super + I` | Prepnúť vstupný jazyk (pri viac ako jednom rozložení alebo metóde vstupu) |
| `Super + Shift + I` | Prepnúť vstupný jazyk späť |

### Okná a zameranie

| Klávesová skratka | Funkcia |
| --- | --- |
| `Super + W` alebo `Super + Q` | Zatvoriť okno |
| `Ctrl + Alt + Del` | Zatvoriť všetky okná |
| `Super + M` | Minimalizovať okno do doku |
| `Super + T` | Prepnúť okno medzi dlaždicovým a plávajúcim režimom |
| `Super + J` | Prepnúť polohu okna (horizontálna/vertikálna) |
| `Super + O` | Prepnúť vyskakovanie okna do režimu sticky'n'floating |
| `Super + F` | Prejsť na celú obrazovku |
| `Super + Alt + F` | Prejsť na celú šírku |
| `Super + Ctrl + F` | Prejsť na celú obrazovku vnútri okna |
| `Super + Arrow` | Presunúť zameranie na okno v smere šípky, na okraji obrazovky prejsť na monitor na tej strane |
| `Super + Shift + Arrow` | Vymeniť okno s iným oknom v smere šípky, vrátane okna na monitore na tej strane |
| `Super + Left Mouse` | Ťahať okno |
| `Super + Right Mouse` | Meniť veľkosť okna |
| `Alt + Tab` | Prechádzať dopredu oknami na aktívnom pracovnom priestore |
| `Alt + Shift + Tab` | Prechádzať dozadu oknami na aktívnom pracovnom priestore |

### Rozloženia

| Klávesová skratka | Funkcia |
| --- | --- |
| `Super + L` | Prechádzať rozloženiami dwindle, floating a scrolling |
| `Super + Alt + L` | Prechádzať rozloženiami v opačnom poradí |

### Pracovné priestory

| Klávesová skratka | Funkcia |
| --- | --- |
| `Super + 1…9/0` | Prejsť na konkrétny pracovný priestor (0 je 10) na zameranom monitore |
| `Super + Tab` | Prejsť na ďalší pracovný priestor na zameranom monitore |
| `Super + Shift + Tab` | Prejsť na predchádzajúci pracovný priestor na zameranom monitore |
| `Super + Ctrl + Tab` | Prejsť na bývalý pracovný priestor na zameranom monitore |
| `Super + Shift + 1…9/0` | Presunúť okno na pracovný priestor na zameranom monitore |
| `Super + Shift + Alt + 1…9/0` | Presunúť okno na pracovný priestor na zameranom monitore bez nasledovania |
| `Super + Scroll Wheel` | Rolovať pracovnými priestormi na zameranom monitore |
| `Super + S` | Prepnúť úplný scratchpad |
| `Super + Alt + S` | Presunúť okno do úplného scratchpadu |
| `Super + the key above Tab` (grave na rozloženiach US) | Prepnúť konzolu Quake |
| `Super + Shift + the key above Tab` (grave na rozloženiach US) | Presunúť okno do konzoly Quake |

Na touchpade prepínajú pracovné priestory, presúvajú okná a otvárajú ponuku a konzolu Quake potiahnutia tromi a štyrmi prstami; gestá nájdete v časti [klávesnica, myš a trackpad](35-keyboard-mouse-trackpad.md).

### Monitory a priblíženie

| Klávesová skratka | Funkcia |
| --- | --- |
| `Super + Shift + Ctrl + Arrows` | Presunúť okno na monitor v danom smere |
| `Super + Shift + Alt + Arrows` | Presunúť pracovný priestor na monitor v danom smere |
| `Ctrl + Alt + Tab`| Prechádzať zameraním dopredu cez monitory |
| `Ctrl + Alt + Shift + Tab`| Prechádzať zameraním dozadu cez monitory |
| `Super + /` | Krokovať dopredu možnosťami mierky monitora |
| `Super + Alt + /` | Krokovať dozadu možnosťami mierky monitora |
| `Super + Ctrl + Z` | Priblížiť obrazovku (opakovaním priblížite viac) |
| `Super + Ctrl + Alt + Z` | Úplne oddialiť obrazovku |

### Zmena veľkosti okien

| Klávesová skratka | Funkcia |
| --- | --- |
| `Super + Minus` | Rozšíriť okno doľava |
| `Super + Equal` | Zúžiť okno doľava |
| `Super + Shift + Minus` | Zúžiť okno nahor |
| `Super + Shift + Equal` | Rozšíriť okno nadol |
| `Super + Alt + Minus/Equal` | Rovnaká zmena veľkosti v menších krokoch |
| `Super + Ctrl + Minus/Equal` | Rovnaká zmena veľkosti vo väčších krokoch |
| `Super + Alt + Home` | Uložiť šírku okna |
| `Super + Home` | Obnoviť uloženú šírku okna |

Pri zmene veľkosti sa používajú dva klávesy napravo od klávesu 0, nech je na nich na vašej klávesnici vytlačené čokoľvek: `-` a `=` na klávesniciach US, `+` a `´` na dánskych a švédskych, `+` a `\` na nórskych, `ß` a `´` na nemeckých, `'` a `¡` na španielskych a `-` a `^` na japonských (JIS). Klávesová skratka `Super + K` ich uvádza tak, ako sú vytlačené na vašej klávesnici. Na rozložení JIS je `Super + ^` klávesová skratka `Super + Equal`, zatiaľ čo `Super + Shift + -` (ktorá napíše `=`) je `Super + Shift + Minus`. Mierka monitora a správca hesiel používajú kláves `/`; na rozloženiach, ktoré píšu `/` len s klávesom Shift, ako väčšina európskych, používajú namiesto toho kláves naľavo od pravého klávesu Shift (`-` na dánskych a nemeckých).

### Skupiny okien

| Klávesová skratka | Funkcia |
| --- | --- |
| `Super + G` | Prepnúť zoskupovanie okien |
| `Super + Alt + G` | Presunúť okno von zo skupiny |
| `Super + Alt + Tab` | Prechádzať oknami v skupine |
| `Super + Alt + Shift + Tab` | Prechádzať oknami v skupine dozadu |
| `Super + Alt + Scroll Wheel` | Prechádzať oknami v skupine |
| `Super + Alt + 1/2/3/4/5` | Prejsť na konkrétne okno v skupine |
| `Super + Alt + Arrow` | Presunúť okno do skupiny v smere šípky, vrátane okna na monitore na tej strane |
| `Super + Ctrl + Left/Right` | Presúvať sa medzi oknami vnútri dlaždicovej skupiny |

## Systémové ovládanie

| Klávesová skratka                  | Funkcia              |
| ----------------------- | --------------------- |
| `Super + Ctrl + A`           | Panel zvuku    |
| `Super + Ctrl + B`           | Panel Bluetooth    |
| `Super + Ctrl + N`           | Panel Wi-Fi/siete    |
| `Super + Ctrl + D`           | Panel displeja    |
| `Super + Ctrl + P`           | Panel napájania    |
| `Super + Ctrl + X`           | Panel agentov    |
| `Super + Ctrl + Alt + D`           | Panel kalendára    |
| `Super + Ctrl + Alt + E`           | Panel svetových hodín    |
| `Super + Ctrl + 1-9`           | Prepnúť panel lišty podľa pozície    |
| `Super + Ctrl + S` | Ponuka zdieľania (cez LocalSend) |
| `Super + Ctrl + C` | Ponuka zachytávania (snímka obrazovky, nahrávanie, výber farby) |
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
| `Alt + Brightness Up/Down` | Presné zmeny jasu o 1 % |
| `Alt + Volume Up/Down` | Presné zmeny hlasitosti o 1 % |
| `Keyboard Brightness Up/Down` | Jasnejšie/tlmenejšie podsvietenie klávesnice |
| `Keyboard Backlight` | Prechádzať úrovňami podsvietenia klávesnice |
| `Ctrl + Brightness Up/Down` | Jasnejšie/tlmenejšie podsvietenie klávesnice na klávesniciach bez vlastných klávesov |
| `Mic Mute` | Stlmiť mikrofón |
| `Shift + Mute` | Prepnúť výstup zvuku |
| `Touchpad Toggle` | Zapnúť alebo vypnúť touchpad |
| `Display` key | Prechádzať rozložením pracovného priestoru |
| `Alt + Play` | Ďalšia skladba |
| `Alt + Shift + Play` | Predchádzajúca skladba |

## Spúšťanie aplikácií

| Klávesová skratka                  | Funkcia              |
| ----------------------- | --------------------- |
| `Super + Return`           | Terminál    |
| `Super + Alt + Return` | Terminál Tmux |
| `Super + Ctrl + Return` | Herdr (správca agentov) |
| `Super + Shift + Return` alebo `Super + Shift + B`  | Prehliadač    |
| `Super + Shift + Alt + B`           | Prehliadač (súkromný/inkognito)    |
| `Super + Shift + F`           | Správca súborov    |
| `Super + Shift + Alt + F`           | Správca súborov v aktuálnom adresári terminálu    |
| `Super + Shift + M`           | Hudba (Spotify)    |
| `Super + Shift + Alt + M`           | Hudba (cliamp)    |
| `Super + Shift + /`           | Správca hesiel (1password)    |
| `Super + Shift + Q` alebo kláves `Calculator`  | Kalkulačka (Omacalc)    |
| `Super + Shift + D`           | Docker (lazydocker, po nainštalovaní)    |
| `Super + Shift + T`           | Aktivita (btop)    |
| `Super + Shift + N`           | Editor (Plain alebo váš zvolený predvolený editor)  |
| `Super + Shift + C`           | Kalendár ([HEY](https://hey.com/))  |
| `Super + Shift + E`           | E-mail ([HEY](https://hey.com/))  |
| `Super + Shift + Alt + E`           | Nový e-mail ([HEY](https://hey.com/))  |
| `Super + Shift + A`           | AI (ChatGPT)  |
| `Super + Shift + Alt + A`           | AI (Grok)  |
| `Super + Shift + G`           | Messenger (Signal)  |
| `Super + Shift + P`           | Google Photos  |
| `Super + Shift + S`           | Google Maps  |
| `Super + Shift + Alt + G`           | Messenger (WhatsApp)  |
| `Super + Shift + Ctrl + G`           | Messenger (Google)  |
| `Super + Shift + O`           | Obsidian  |
| `Super + Shift + W`           | Písanie (Omawrite)  |
| `Super + Shift + X`           | X |
| `Super + Shift + Alt + X`           | X (nový príspevok) |
| `Super + Shift + Y`           | YouTube |

Klávesové skratky môžete zmeniť alebo pridať v časti _Setup > Keyboard > Keybindings_.

Vo vydaní pre Čínu vedú klávesové skratky pre služby, ktoré v pevninskej Číne nefungujú, k ich miestnym náhradám: klávesová skratka `Super + Shift + A` otvorí DeepSeek, `Super + Shift + Alt + A` Qwen, `Super + Shift + Y` Bilibili, `Super + Shift + S` Amap a `Super + Shift + X` Weibo. Klávesové skratky pre Spotify, Signal, HEY, WhatsApp, Google Messages a Google Photos tam zostávajú nepriradené.

## Univerzálna schránka

| Klávesová skratka                  | Funkcia              |
| ----------------------- | --------------------- |
| `Super + A`           | Vybrať všetko v aplikáciách, ktoré podporujú `Ctrl + A`    |
| `Super + C`           | Kopírovať    |
| `Super + X`           | Vystrihnúť (nie v termináli)    |
| `Super + V`           | Prilepiť    |
| `Super + Ctrl + V`           | Správca schránky    |

Tieto skratky fungujú všade, vrátane terminálu. Pozrite si časť [schránka](11-unified-clipboard-history.md).

## Zachytávanie

| Klávesová skratka              | Funkcia                       |
| ------------------- | ------------------------------ |
| `Print Screen`            | Snímka obrazovky                      |
| `Super + Ctrl + Alt + C`            | Snímka obrazovky (rovnaká snímka, pre klávesnice bez klávesu Print Screen) |
| `Super + Ctrl + C` | Ponuka zachytávania |
| `Alt + Print Screen`            | Nahrávanie obrazovky                     |
| `Super + Shift + Ctrl + Alt + C` | Nahrávanie obrazovky bez zvuku, s preskočením ponuky (opätovným stlačením zastavíte) |
| `Super + Print Screen` | Výber farby |
| `Super + Ctrl + Print Screen` | Extrakcia textu do schránky |
| `Super + Alt + [` | Zmenšiť prekrytie webkamery počas nahrávania |
| `Super + Alt + ]` | Zväčšiť prekrytie webkamery počas nahrávania |
| `Alt + Shift + L` | Skopírovať aktuálnu URL z webovej aplikácie alebo prehliadača |
| `Alt + Shift + D` | Stiahnuť video na aktuálnej stránke do priečinka `~/Videos` |
| `Alt + Space` | Spustiť/zastaviť diktovanie (vyžaduje _Setup > Defaults > Dictation_) |
| `Right Alt` | Podržaním diktovať (vyžaduje _Setup > Defaults > Dictation_) |

Pri nahrávaní obrazovky sa klávesová skratka najskôr spýta, ktorý zvuk chcete, a potom spustí nahrávanie. Opätovným stlačením nahrávanie zastavíte. Podrobnosti nájdete v časti [snímky obrazovky a nahrávanie](14-screenshots-recording.md).

Všetky možnosti zachytávania sú dostupné aj v ponuke Omarchy (`Super + Space`) v časti _Trigger > Capture_.

## Oznámenia

| Klávesová skratka                  | Funkcia              |
| ----------------------- | --------------------- |
| `Super + ,` | Vykonať akciu pri najnovšom oznámení: otvoriť ho alebo stlačiť jeho jediné tlačidlo, vybrať z jeho možností, alebo ho zrušiť, keď žiadne nemá  |
| `Super + Shift + ,` | Zrušiť všetky oznámenia |
| `Super + Ctrl + ,` | Ovládať oznámenia klávesnicou  |
| `Super + Alt + ,` | Zrušiť najnovšie oznámenie  |
| `Super + Shift + Alt + ,` | Otvoriť históriu oznámení  |
| `Super + Ctrl + Alt + ,` | Prepnúť stíšenie oznámení  |

## Štýl

| Klávesová skratka                  | Funkcia              |
| ----------------------- | --------------------- |
| `Super + Ctrl + T` | Vybrať novú tému (tiež `Super + Ctrl + Shift + Space`) |
| `Super + Ctrl + W` | Vybrať pozadie témy (tiež `Super + Ctrl + Space`) |
| `Super + Backspace` | Prepnúť priehľadnosť okna |
| `Super + Ctrl + Backspace` | Prepnúť štvorcový pomer strán jedného okna |

Vlastné obrázky na pozadie pridáte v ponuke Omarchy v časti _Install > Style > Background_.

Všetky možnosti štýlu sú dostupné aj v ponuke Omarchy (`Super + Space`) v časti _Appearance_.

## Prepínače

| Klávesová skratka                  | Funkcia              |
| ----------------------- | --------------------- |
| `Super + Ctrl + I` | Prepnúť zamykanie pri nečinnosti |
| `Super + Ctrl + Delete` | Prepnúť zapnutie/vypnutie displeja notebooku |
| `Super + Ctrl + Alt + Delete` | Prepnúť zrkadlenie displeja notebooku |
| `Super + Shift + Space` | Prepnúť hornú lištu  |
| `Shift + Play` | Prepnúť na ďalší zdroj médií |
| `Super + Shift + Backspace` | Prepnúť medzery medzi oknami |
| `Super + Ctrl + Alt + F` | Prepnúť pracovnú plochu na celú obrazovku (horná lišta + medzery medzi oknami) |

## Pripomienky

| Klávesová skratka                  | Funkcia              |
| ----------------------- | --------------------- |
| `Super + Ctrl + R` | Nastaviť pripomienku  |
| `Super + Ctrl + Alt + R` | Zobraziť všetky pripomienky  |
| `Super + Ctrl + Shift + R` | Vymazať všetky pripomienky  |

## Hlásenia

| Klávesová skratka                  | Funkcia              |
| ----------------------- | --------------------- |
| `Super + Ctrl + Alt + T` | Zobraziť čas ako oznámenie  |
| `Super + Ctrl + Alt + B` | Zobraziť batériu ako oznámenie  |
| `Super + Ctrl + Alt + W` | Prepnúť počasie ako oznámenie  |

## Tmux

Väčšina klávesových skratiek Tmux začína prefixovým klávesom: stlačte ho, pustite a potom stlačte ďalší kláves. Prefix je `Ctrl + Space` (funguje aj `Ctrl + B`). Tieto klávesové skratky môžete zmeniť v súbore `~/.config/tmux/tmux.conf`. Čo je Tmux, nájdete v časti [terminál](25-terminal.md#tmux).

### Panely

| Klávesová skratka                  | Funkcia              |
| ----------------------- | --------------------- |
| `Prefix + v` | Rozdeliť panel vedľa (vertikálne) |
| `Prefix + h` | Rozdeliť panel pod (horizontálne) |
| `Prefix + x` | Zabiť panel |
| `Prefix + z` | Prepnúť priblíženie panela (celá obrazovka) |
| `Alt + Return` | Rozdeliť panel pod (bez prefixu) |
| `Alt + Shift + Return` | Rozdeliť panel vedľa (bez prefixu) |
| `Alt + Escape` | Zabiť panel (bez prefixu) |
| `Ctrl + Alt + Arrows` | Presúvať sa medzi panelmi |
| `Ctrl + Alt + Shift + Arrows` | Meniť veľkosť panelov |

### Okná

| Klávesová skratka                  | Funkcia              |
| ----------------------- | --------------------- |
| `Prefix + c` | Nové okno |
| `Prefix + k` | Zabiť okno |
| `Prefix + r` | Premenovať okno |
| `Alt + 1-9` | Prejsť na konkrétne okno |
| `Alt + Arrow Left/Right` | Presúvať sa medzi oknami |
| `Alt + Shift + Arrow Left/Right` | Presunúť okno doľava/doprava |

### Relácie

| Klávesová skratka                  | Funkcia              |
| ----------------------- | --------------------- |
| `Prefix + C` | Nová relácia |
| `Prefix + K` | Zabiť reláciu |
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
| `y` | Skopírovať výber (v režime kopírovania) |

### Všeobecné

| Klávesová skratka                  | Funkcia              |
| ----------------------- | --------------------- |
| `Prefix + q` | Znova načítať konfiguráciu |
| `Prefix + ?` | Zobraziť klávesové skratky Tmux |
| `Prefix + :` | Príkazový riadok |

### Funkcie rozloženia Tmux

Tieto funkcie sa musia spúšťať vnútri relácie Tmux. Ako každá z nich vyzerá, nájdete v časti [Funkcie rozloženia Tmux](25-terminal.md#tmux-layout-functions).

| Príkaz | Funkcia |
| ------- | -------- |
| `tdl <ai> [<second_ai>]` | Vytvoriť vývojové rozloženie s editorom, AI a terminálom |
| `tdlm <ai> [<second_ai>]` | Vytvoriť vývojové rozloženie pre každý podadresár |
| `tds` | Vytvoriť vývojový štvorec s editorom, sledovačom rozdielov, terminálom a opencode |
| `tsl <count> <command>` | Vytvoriť rozloženie roja s viacerými panelmi |

## Terminál Ghostty

Ghostty je jeden z [terminálov](25-terminal.md), ktoré môžete nainštalovať v ponuke Omarchy v časti _Install > Terminal_.

| Klávesová skratka                  | Funkcia              |
| ----------------------- | --------------------- |
| `Ctrl + Shift + E` | Nové rozdelenie pod |
| `Ctrl + Shift + O` | Nové rozdelenie vedľa |
| `Ctrl + Alt + Arrows` | Presúvať sa medzi rozdeleniami |
| `Super + Ctrl + Shift + Arrows` | Zmeniť veľkosť rozdelenia o 10 riadkov |
| `Super + Ctrl + Shift + Alt + Arrows` | Zmeniť veľkosť rozdelenia o 100 riadkov |
| `Ctrl + Shift + T` | Nová karta  |
| `Ctrl + Shift + Arrows` | Presúvať sa medzi kartami |
| `Alt + Numbers` | Prejsť na konkrétnu kartu |
| `Shift + Pg Up/Down` | Rolovať históriou |
| `Ctrl + Left mouse` | Otvoriť odkaz v prehliadači |

## Správca súborov

| Klávesová skratka              | Funkcia                       |
| ------------------- | ------------------------------ |
| `Ctrl + L`            | Prejsť na cestu                     |
| `Space`               | Zobraziť ukážku súboru (šípky slúžia na navigáciu) |
| `Alt + Up`       | Prejsť nahor do nadradeného priečinka        |

## Neovim (s lazyvim)

### Navigácia

| Klávesová skratka                   | Funkcia                        |
| ------------------------ | ------------------------------- |
| `Space`                    | Zobraziť možnosti príkazov            |
| `Space Space`              | Otvoriť súbor cez fuzzy vyhľadávanie      |
| `Space E`                  | Prepnúť bočný panel                  |
| `Space G G`                | Zobraziť ovládanie git               |
| `Space S G`                | Vyhľadávať v obsahu súboru             |
| `Ctrl + W W`               | Skočiť medzi bočným panelom a editorom |
| `Ctrl + Left/right arrow`  | Zmeniť veľkosť bočného panela          |
| `Shift + H`                      | Prejsť na ľavú kartu súboru             |
| `Shift + L`                      | Prejsť na pravú kartu súboru            |
| `Space B D`                | Zatvoriť kartu súboru                  |

### Keď ste v bočnom paneli

| Klávesová skratka                   | Funkcia                        |
| ------------------------ | ------------------------------- |
| `A`                        | Pridať nový súbor v nadradenom adresári      |
| `Shift + A`                | Pridať nový podadresár v nadradenom adresári    |
| `D`                        | Odstrániť zvýraznený súbor/adresár     |
| `M`                        | Presunúť zvýraznený súbor/adresár       |
| `R`                        | Premenovať zvýraznený súbor/adresár     |
| `?`                        | Zobraziť pomoc pre všetky príkazy      |

[Pozrite si všetky klávesové skratky Neovim nakonfigurované nástrojom LazyVim](https://www.lazyvim.org/keymaps).

## Rýchle emoji

Pomocou klávesovej skratky `Super + Ctrl + E` môžete zobraziť úplný výber emoji, ktorý váš výber napíše priamo do aplikácie, v ktorej sa nachádzate, alebo môžete použiť tieto možnosti rýchleho prístupu. Stlačte `Shift + CapsLock`, pustite ho a potom napíšte dva nasledujúce klávesy.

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
| `Shift + CapsLock M A` |💪 | ruka |
| `Shift + CapsLock M B` |🤯 | výbuch |

## Rýchle dopĺňanie

| Klávesová skratka       | Dopĺňanie       |
| ------------ |  ---------- |
| `Shift + CapsLock Space Space` | — (mdash)   |
| `Shift + CapsLock Space N` | Vaše meno (ako ste ho zadali pri nastavení)  |
| `Shift + CapsLock Space E` | Váš e-mail (ako ste ho zadali pri nastavení)  |

Ďalšie vlastné môžete pridať úpravou súboru `~/.XCompose` a následným spustením príkazu `omarchy restart xcompose` v termináli, aby sa zmeny načítali.
