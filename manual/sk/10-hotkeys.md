# Klávesové skratky

Toto je prehľad každej klávesovej skratky, ktorú Omarchy nastavuje. Nemusíte sa ju učiť naspamäť: `Super + K` zobrazí všetky hlavné klávesové skratky na obrazovke (`Super + Alt + K` pre tie pre Tmux a `Super + Ctrl + K` pre tie pre Herdr). Ak práve začínate, najprv si prečítajte [okná a pracovné plochy](08-navigation.md).

Super je kláves Windows na klávesnici PC a Command na klávesnici Mac.

## Ako sú klávesové skratky usporiadané

Každá klávesová skratka sedí na rovine určenej jej modifikátormi a každá rovina má jednu úlohu. Práve to bráni tomu, aby sa klávesové skratky navzájom miešali, a znamená to, že zvyčajne uhádnete, kde čo žije.

| Rovina | Čo tam žije | Príklady |
| --- | --- | --- |
| `Super + key` | Systém: okná, pracovné plochy, rozloženia a hlavné ponuky | `Super + Space` ponuka Omarchy, `Super + W` zatvoriť okno, `Super + F` celá obrazovka |
| `Super + Shift + key` | Aplikácie | `Super + Shift + B` prehliadač, `Super + Shift + E` e-mail, `Super + Shift + N` editor |
| `Super + Ctrl + key` | Panely a systémové ponuky | `Super + Ctrl + A` zvuk, `Super + Ctrl + N` sieť, `Super + Ctrl + C` ponuka snímania |
| `Super + Ctrl + Alt + key` | Rýchle akcie a upozornenia | `Super + Ctrl + Alt + T` zobraziť čas, `Super + Ctrl + Alt + B` batéria, `Super + Ctrl + Alt + C` snímka obrazovky |

Pridaním `Alt` ku klávesovej skratke získate variant toho istého, nikdy niečo nesúvisiace:

- `Super + Shift + B` otvára prehliadač; `Super + Shift + Alt + B` otvára súkromné okno
- `Super + Shift + E` otvára e-mail; `Super + Shift + Alt + E` začína nový
- `Super + F` prejde na celú obrazovku; `Super + Alt + F` prejde na celú šírku
- `Super + Ctrl + C` otvára ponuku snímania; `Super + Ctrl + Alt + C` ponuku preskočí a urobí snímku obrazovky

Pri pridávaní klávesovej skratky:

1. Vyberte rovinu podľa toho, čo robí, potom vyberte kláves.
2. Nepremiestňujte existujúcu klávesovú skratku, aby ste urobili miesto. Nájdite voľný kláves na správnej rovine.
3. `Alt` používajte len pre variant klávesovej skratky bez neho.

Niekoľko klávesových skratiek tieto pravidlá porušuje, pretože je to pohodlné. `Shift` so šípkou alebo `Tab` presúva alebo obracia smer namiesto otvárania aplikácie a `Print`, multimediálne klávesy, `Alt + Tab` a `Ctrl + Alt + Del` fungujú tak, ako fungujú všade inde. Sú to výnimky, nie vzory na kopírovanie.

Ak vám predvolená skratka nevyhovuje (povedzme, že chcete `Super + Shift + S` pre snímky obrazovky ako vo Windows), premapujte ju pod _Setup > Keyboard > Keybindings_ v ponuke Omarchy.

## Navigácia

Prehľad týchto skratiek nájdete v [okná a pracovné plochy](08-navigation.md).

### Ponuky a pomoc

| Klávesová skratka | Funkcia |
| --- | --- |
| `Super + Space` | Ponuka Omarchy (aplikácie a všetko ostatné) |
| `Super + Alt + Space` | Mriežka aplikácií |
| `Super + D` | Začať alebo zastaviť rozhovor s Omavoice (povedzte „stop“ na ukončenie) |
| `Super + Escape` | Systémová ponuka (uspať, reštartovať atď.) |
| `Super + Ctrl + L` | Zamknúť počítač |
| `Super + K` | Zobraziť všetky klávesové skratky |
| `Super + Alt + K` | Zobraziť klávesové skratky tmux |
| `Super + Ctrl + K` | Zobraziť klávesové skratky herdr |
| `Super + I` | Prepnúť jazyk vstupu (pri viac než jednom rozložení alebo metóde vstupu) |
| `Super + Shift + I` | Prepnúť jazyk vstupu späť |

### Okná a zameranie

| Klávesová skratka | Funkcia |
| --- | --- |
| `Super + W` or `Super + Q` | Zatvoriť okno |
| `Ctrl + Alt + Del` | Zatvoriť všetky okná |
| `Super + M` | Minimalizovať okno do doku |
| `Super + T` | Prepnúť okno medzi dlaždicovým/plávajúcim režimom |
| `Super + J` | Prepnúť polohu okna (vodorovne/zvislo) |
| `Super + O` | Prepnúť okno do režimu sticky'n'floating |
| `Super + F` | Prejsť na celú obrazovku |
| `Super + Alt + F` | Prejsť na celú šírku |
| `Super + Ctrl + F` | Prejsť na celú obrazovku vnútri okna |
| `Super + Arrow` | Presunúť zameranie na okno v smere šípky, na okraji obrazovky prejsť na monitor na tej strane |
| `Super + Shift + Arrow` | Vymeniť okno s iným v smere šípky, vrátane okna na monitore na tej strane |
| `Super + Left Mouse` | Ťahať okno |
| `Super + Right Mouse` | Meniť veľkosť okna |
| `Alt + Tab` | Cyklicky prechádzať dopredu oknami na aktívnej pracovnej ploche |
| `Alt + Shift + Tab` | Cyklicky prechádzať dozadu oknami na aktívnej pracovnej ploche |

### Rozloženia

| Klávesová skratka | Funkcia |
| --- | --- |
| `Super + L` | Cyklicky prechádzať rozloženiami dwindle, floating a scrolling |
| `Super + Alt + L` | Cyklicky prechádzať rozloženiami v opačnom poradí |

### Pracovné plochy

| Klávesová skratka | Funkcia |
| --- | --- |
| `Super + 1…9/0` | Prejsť na konkrétnu pracovnú plochu (0 je 10) na zameranom monitore |
| `Super + Tab` | Prejsť na ďalšiu pracovnú plochu na zameranom monitore |
| `Super + Shift + Tab` | Prejsť na predchádzajúcu pracovnú plochu na zameranom monitore |
| `Super + Ctrl + Tab` | Prejsť na predošlú pracovnú plochu na zameranom monitore |
| `Super + Shift + 1…9/0` | Presunúť okno na pracovnú plochu na zameranom monitore |
| `Super + Shift + Alt + 1…9/0` | Presunúť okno na pracovnú plochu na zameranom monitore bez nasledovania |
| `Super + Scroll Wheel` | Posúvať sa pracovnými plochami na zameranom monitore |
| `Super + S` | Prepnúť celoobrazovkový scratchpad |
| `Super + Alt + S` | Presunúť okno do celoobrazovkového scratchpadu |
| `Super + U` | Zobraziť alebo skryť pracovnú plochu agentov, kde agenti pracujú mimo vašej cesty |
| `Super + the key above Tab` (grave na amerických rozloženiach) | Prepnúť konzolu Quake |
| `Super + Shift + the key above Tab` (grave na amerických rozloženiach) | Presunúť okno do konzoly Quake |

Na touchpade troj- a štvorprstové potiahnutia prepínajú pracovné plochy, presúvajú okná a otvárajú ponuku a konzolu Quake; gestá nájdete v [klávesnica, myš a trackpad](35-keyboard-mouse-trackpad.md).

### Monitory a priblíženie

| Klávesová skratka | Funkcia |
| --- | --- |
| `Super + Shift + Ctrl + Arrows` | Presunúť okno na monitor v danom smere |
| `Super + Shift + Alt + Arrows` | Presunúť pracovnú plochu na monitor v danom smere |
| `Ctrl + Alt + Tab`| Cyklicky presúvať zameranie dopredu cez monitory |
| `Ctrl + Alt + Shift + Tab`| Cyklicky presúvať zameranie dozadu cez monitory |
| `Super + /` | Krokovať dopredu možnosťami škálovania monitora |
| `Super + Alt + /` | Krokovať dozadu možnosťami škálovania monitora |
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

Zmena veľkosti používa dva klávesy vpravo od 0, nech už na nich vaša klávesnica tlačí čokoľvek: `-` a `=` na amerických klávesniciach, `+` a `´` na dánskych a švédskych, `+` a `\` na nórskych, `ß` a `´` na nemeckých, `'` a `¡` na španielskych a `-` a `^` na japonských (JIS). `Super + K` ich uvádza tak, ako ich tlačí vaša klávesnica. Na JIS je `Super + ^` ako `Super + Equal`, zatiaľ čo `Super + Shift + -` (ktorý píše `=`) je `Super + Shift + Minus`. Škálovanie monitora a správca hesiel používajú `/`; na rozloženiach, ktoré píšu `/` len so Shiftom, ako väčšina európskych, používajú namiesto toho kláves vľavo od pravého Shiftu (`-` na dánskych a nemeckých).

### Skupiny okien

| Klávesová skratka | Funkcia |
| --- | --- |
| `Super + G` | Prepnúť zoskupovanie okien |
| `Super + Alt + G` | Presunúť okno von zo skupiny |
| `Super + Alt + Tab` | Cyklicky prechádzať oknami v skupine |
| `Super + Alt + Shift + Tab` | Cyklicky prechádzať dozadu oknami v skupine |
| `Super + Alt + Scroll Wheel` | Cyklicky prechádzať oknami v skupine |
| `Super + Alt + 1/2/3/4/5` | Prejsť na konkrétne okno v skupine |
| `Super + Alt + Arrow` | Presunúť okno do skupiny v smere šípky, vrátane okna na monitore na tej strane |
| `Super + Ctrl + Left/Right` | Presúvať sa medzi oknami vnútri dlaždicovej skupiny |

## Ovládanie systému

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
| `Super + Ctrl + 1-9`           | Prepnúť panel lišty podľa polohy    |
| `Super + Ctrl + S` | Ponuka zdieľania (cez LocalSend) |
| `Super + Ctrl + C` | Ponuka snímania (snímka obrazovky, nahrávanie, výber farby) |
| `Super + Ctrl + O` | Ponuka prepínačov |
| `Super + Ctrl + H` | Ponuka hardvéru |
| `Super + Ctrl + E` | Výber emoji |
| `Super + Ctrl + .` | Prekódovať médiá |
| `Super + Shift + Ctrl + A` | Spustiť vášho predvoleného agenta |
| `Power` kláves | Systémová ponuka |
| `Super + Shift + Copilot` kláves | Ponuka Omarchy |

## Úpravy

| Klávesová skratka                  | Funkcia              |
| ----------------------- | --------------------- |
| `Shift + Brightness Up` | Maximálny jas obrazovky |
| `Shift + Brightness Down` | Minimálny jas obrazovky |
| `Alt + Brightness Up/Down` | Presné zmeny jasu o 1 % |
| `Alt + Volume Up/Down` | Presné zmeny hlasitosti o 1 % |
| `Keyboard Brightness Up/Down` | Podsvietenie klávesnice jasnejšie/tlmenejšie |
| `Keyboard Backlight` | Cyklicky prechádzať úrovňami podsvietenia klávesnice |
| `Ctrl + Brightness Up/Down` | Podsvietenie klávesnice jasnejšie/tlmenejšie, na klávesniciach bez vlastných klávesov |
| `Mic Mute` | Stlmiť mikrofón |
| `Shift + Mute` | Prepnúť výstup zvuku |
| `Touchpad Toggle` | Zapnúť alebo vypnúť touchpad |
| `Display` kláves | Cyklicky prechádzať rozložením pracovnej plochy |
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
| `Super + Shift + Q` or `Calculator` kláves  | Kalkulačka (Omacalc)    |
| `Super + Shift + D`           | Docker (lazydocker, po nainštalovaní)    |
| `Super + Shift + T`           | Aktivita (btop)    |
| `Super + Shift + N`           | Editor (Plain, alebo váš zvolený predvolený)  |
| `Super + Shift + C`           | Kalendár ([HEY](https://hey.com/))  |
| `Super + Shift + E`           | E-mail ([HEY](https://hey.com/))  |
| `Super + Shift + Alt + E`           | Nový e-mail ([HEY](https://hey.com/))  |
| `Super + Shift + A`           | AI (ChatGPT)  |
| `Super + Shift + Alt + A`           | AI (Grok)  |
| `Super + Shift + G`           | Komunikátor (Signal)  |
| `Super + Shift + P`           | Google Photos  |
| `Super + Shift + S`           | Google Maps  |
| `Super + Shift + Alt + G`           | Komunikátor (WhatsApp)  |
| `Super + Shift + Ctrl + G`           | Komunikátor (Google)  |
| `Super + Shift + O`           | Obsidian  |
| `Super + Shift + W`           | Písanie (Omawrite)  |
| `Super + Shift + X`           | X |
| `Super + Shift + Alt + X`           | X (nový príspevok) |
| `Super + Shift + Y`           | YouTube |

Klávesové skratky môžete zmeniť alebo pridať pod _Setup > Keyboard > Keybindings_.

V čínskej edícii vedú klávesové skratky pre služby, ktoré v pevninskej Číne nefungujú, k ich miestnym náhradám: `Super + Shift + A` otvára DeepSeek, `Super + Shift + Alt + A` Qwen, `Super + Shift + Y` Bilibili, `Super + Shift + S` Amap a `Super + Shift + X` Weibo. Klávesové skratky pre Spotify, Signal, HEY, WhatsApp, Google Messages a Google Photos tam zostávajú nenaviazané.

## Univerzálna schránka

| Klávesová skratka                  | Funkcia              |
| ----------------------- | --------------------- |
| `Super + A`           | Vybrať všetko v aplikáciách, ktoré podporujú `Ctrl + A`    |
| `Super + C`           | Kopírovať    |
| `Super + X`           | Vystrihnúť (nie v termináli)    |
| `Super + V`           | Prilepiť    |
| `Super + Ctrl + V`           | Správca schránky    |

Tieto fungujú všade, vrátane terminálu. Pozrite si [schránka](11-unified-clipboard-history.md).

## Snímanie

| Klávesová skratka              | Funkcia                       |
| ------------------- | ------------------------------ |
| `Print Screen`            | Snímka obrazovky                      |
| `Super + Ctrl + Alt + C`            | Snímka obrazovky (rovnaký záber, pre klávesnice bez klávesu Print Screen) |
| `Super + Ctrl + C` | Ponuka snímania |
| `Alt + Print Screen`            | Nahrávanie obrazovky                     |
| `Super + Shift + Ctrl + Alt + C` | Nahrávanie obrazovky bez zvuku, s preskočením ponuky (opätovným stlačením zastavíte) |
| `Super + Print Screen` | Výber farby |
| `Super + Ctrl + Print Screen` | Extrakcia textu do schránky |
| `Super + Alt + [` | Zmenšiť prekrytie webkamery počas nahrávania |
| `Super + Alt + ]` | Zväčšiť prekrytie webkamery počas nahrávania |
| `Alt + Shift + L` | Kopírovať aktuálnu URL z webovej aplikácie alebo prehliadača |
| `Alt + Shift + D` | Stiahnuť video na aktuálnej stránke do `~/Videos` |
| `Alt + Space` | Spustiť/zastaviť diktovanie (vyžaduje _Setup > Defaults > Dictation_) |
| `Right Alt` | Podržaním diktovať (vyžaduje _Setup > Defaults > Dictation_) |

Pri nahrávaní obrazovky sa klávesová skratka najprv spýta, ktorý zvuk chcete, potom spustí nahrávanie. Opätovným stlačením ho zastavíte. Podrobnosti nájdete v [snímky obrazovky a nahrávanie](14-screenshots-recording.md).

Všetky možnosti snímania sú dostupné aj pod _Trigger > Capture_ v ponuke Omarchy (`Super + Space`).

## Oznámenia

| Klávesová skratka                  | Funkcia              |
| ----------------------- | --------------------- |
| `Super + ,` | Vykonať akciu na najnovšom oznámení: otvoriť ho alebo stlačiť jeho jediné tlačidlo, vybrať z jeho možností, alebo ho zrušiť, keď žiadne nemá  |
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

Vlastné obrázky pozadia pridáte cez _Appearance > Background > Install_ v ponuke Omarchy.

Všetky možnosti štýlu sú dostupné aj pod _Appearance_ v ponuke Omarchy (`Super + Space`).

## Prepínače

| Klávesová skratka                  | Funkcia              |
| ----------------------- | --------------------- |
| `Super + Ctrl + I` | Prepnúť zamykanie pri nečinnosti |
| `Super + Ctrl + Delete` | Prepnúť displej notebooku zap./vyp. |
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

Väčšina klávesových skratiek Tmux sa začína klávesom prefixu: stlačte ho, pustite a potom stlačte ďalší kláves. Prefix je `Ctrl + Space` (`Ctrl + B` tiež funguje). Tieto klávesové skratky môžete zmeniť v `~/.config/tmux/tmux.conf`. Čo je Tmux, nájdete v [terminál](25-terminal.md#tmux).

### Panely

| Klávesová skratka                  | Funkcia              |
| ----------------------- | --------------------- |
| `Prefix + v` | Rozdeliť panel vedľa (zvislo) |
| `Prefix + h` | Rozdeliť panel pod (vodorovne) |
| `Prefix + x` | Ukončiť panel |
| `Prefix + z` | Prepnúť priblíženie panela (celá obrazovka) |
| `Alt + Return` | Rozdeliť panel pod (bez prefixu) |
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
| `Prefix + q` | Znova načítať konfiguráciu |
| `Prefix + ?` | Zobraziť klávesové skratky Tmux |
| `Prefix + :` | Príkazový riadok |

### Funkcie rozloženia Tmux

Tieto funkcie sa musia spúšťať vnútri relácie Tmux. Ako každá z nich vyzerá, nájdete v [funkcie rozloženia Tmux](25-terminal.md#tmux-layout-functions).

| Príkaz | Funkcia |
| ------- | -------- |
| `tdl <ai> [<second_ai>]` | Vytvoriť vývojárske rozloženie s editorom, AI a terminálom |
| `tdlm <ai> [<second_ai>]` | Vytvoriť vývojárske rozloženie pre každý podadresár |
| `tds` | Vytvoriť vývojársky štvorec s editorom, sledovačom diffu, terminálom a opencode |
| `tsl <count> <command>` | Vytvoriť rozloženie roja s viacerými panelmi |

## Terminál Ghostty

Ghostty je jeden z [terminálov](25-terminal.md), ktoré môžete nainštalovať cez _Install > Terminal_ v ponuke Omarchy.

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
| `Shift + Pg Up/Down` | Posúvať históriu |
| `Ctrl + Left mouse` | Otvoriť odkaz v prehliadači |

## Správca súborov

| Klávesová skratka              | Funkcia                       |
| ------------------- | ------------------------------ |
| `Ctrl + L`            | Prejsť na cestu                     |
| `Space`               | Náhľad súboru (navigácia šípkami) |
| `Alt + Up`       | Prejsť hore do nadradeného priečinka        |

## Neovim (w/ lazyvim)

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
| `Space B D`                | Zatvoriť kartu súboru                  |

### V bočnom paneli

| Klávesová skratka                   | Funkcia                        |
| ------------------------ | ------------------------------- |
| `A`                        | Pridať nový súbor v nadradenom adresári      |
| `Shift + A`                | Pridať nový podadresár v nadradenom adresári    |
| `D`                        | Odstrániť zvýraznený súbor/adresár     |
| `M`                        | Presunúť zvýraznený súbor/adresár       |
| `R`                        | Premenovať zvýraznený súbor/adresár     |
| `?`                        | Zobraziť pomoc pre všetky príkazy      |

[Pozrite si všetky klávesové skratky Neovimu nakonfigurované LazyVim](https://www.lazyvim.org/keymaps).

## Rýchle emoji

Pomocou `Super + Ctrl + E` môžete zobraziť kompletný výber emoji, ktorý váš výber napíše priamo do aplikácie, v ktorej ste, alebo môžete použiť tieto možnosti rýchleho prístupu. Stlačte `Shift + CapsLock`, pustite a potom napíšte dva nasledujúce klávesy.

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
| `Shift + CapsLock M W` | 🤞 | prianie       |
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
| `Shift + CapsLock M A` |💪 | paža |
| `Shift + CapsLock M B` |🤯 | vybuchujúca |

## Rýchle dopĺňania

| Klávesová skratka       | Dopĺňanie       |
| ------------ |  ---------- |
| `Shift + CapsLock Space Space` | — (mdash)   |
| `Shift + CapsLock Space N` | Vaše meno (ako bolo zadané pri nastavení)  |
| `Shift + CapsLock Space E` | Váš e-mail (ako bol zadaný pri nastavení)  |

Ďalšie vlastné môžete pridať úpravou `~/.XCompose` a následným spustením `omarchy restart xcompose` v termináli, aby sa zmeny načítali.
