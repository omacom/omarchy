# Klávesové skratky

Všetky hlavné klávesové skratky si môžete pozrieť pomocou `Super + K` (skratky Tmux pomocou `Super + Alt + K` a skratky Herdr pomocou `Super + Ctrl + K`).

## Ako sú klávesové skratky usporiadané

Každá klávesová skratka sedí na rovine, ktorú určujú jej modifikátory, a každá rovina má jednu úlohu. Vďaka tomu sa klávesové skratky navzájom nepletú a zvyčajne viete uhádnuť, kde čo nájdete.

| Rovina | Čo tam patrí | Príklady |
| --- | --- | --- |
| `Super + key` | Systém: okná, pracovné plochy, rozloženia a hlavné ponuky | `Super + Space` ponuka Omarchy, `Super + W` zavrieť okno, `Super + F` celá obrazovka |
| `Super + Shift + key` | Aplikácie | `Super + Shift + B` prehliadač, `Super + Shift + E` e-mail, `Super + Shift + N` editor |
| `Super + Ctrl + key` | Panely a systémové ponuky | `Super + Ctrl + A` zvuk, `Super + Ctrl + N` sieť, `Super + Ctrl + C` ponuka snímania |
| `Super + Ctrl + Alt + key` | Rýchle akcie a oznámenia | `Super + Ctrl + Alt + T` zobraziť čas, `Super + Ctrl + Alt + B` batéria, `Super + Ctrl + Alt + C` snímka obrazovky |

Pridanie `Alt` ku klávesovej skratke vám dá variant toho istého, nikdy niečo nesúvisiace:

- `Super + Shift + B` otvorí prehliadač; `Super + Shift + Alt + B` otvorí súkromné okno
- `Super + Shift + E` otvorí e-mail; `Super + Shift + Alt + E` začne nový
- `Super + F` prejde na celú obrazovku; `Super + Alt + F` prejde na celú šírku
- `Super + Ctrl + C` otvorí ponuku snímania; `Super + Ctrl + Alt + C` ponuku preskočí a urobí snímku obrazovky

Pri pridávaní klávesovej skratky:

1. Vyberte rovinu podľa toho, čo robí, potom vyberte kláves.
2. Nepremiestňujte existujúcu klávesovú skratku, aby ste urobili miesto. Nájdite voľný kláves na správnej rovine.
3. `Alt` používajte len pre variant klávesovej skratky bez neho.

Pár klávesových skratiek tieto pravidlá porušuje, lebo je to pohodlné. `Shift` so šípkou alebo `Tab` presúva alebo obracia smer namiesto otvárania aplikácie a `Print`, multimediálne klávesy, `Alt + Tab` a `Ctrl + Alt + Del` fungujú tak ako všade inde. Sú to výnimky, nie vzory na kopírovanie.

Ak vám predvolená skratka nevyhovuje (povedzme chcete `Super + Shift + S` na snímky obrazovky ako vo Windows), premapujte ju v `~/.config/hypr/bindings.lua`.

## Navigácia

| Klávesová skratka | Funkcia |
| ----------------------- | --------------------- |
| `Super + Space` | Ponuka Omarchy (aplikácie a všetko ostatné) |
| `Super + Alt + Space` | Mriežka aplikácií |
| `Super + Escape` | Systémová ponuka (uspanie, reštart atď.) |
| `Super + Ctrl + L` | Zamknúť počítač |
| `Super + W` alebo `Super + Q` | Zavrieť okno |
| `Ctrl + Alt + Del` | Zavrieť všetky okná |
| `Super + K` | Zobraziť všetky klávesové skratky |
| `Super + Alt + K` | Zobraziť klávesové skratky tmux |
| `Super + Ctrl + K` | Zobraziť klávesové skratky herdr |
| `Super + M` | Minimalizovať okno do doku |
| `Super + T` | Prepnúť okno medzi dlaždicovým/plávajúcim režimom |
| `Super + J` | Prepnúť polohu okna (horizontálna/vertikálna) |
| `Super + O` | Prepnúť vyskakovanie okna do režimu sticky'n'floating |
| `Super + L` | Cyklicky prepínať medzi rozloženiami dwindle, floating a scrolling |
| `Super + Alt + L` | Cyklicky prepínať medzi rozloženiami v opačnom poradí |
| `Super + P` | Prepnúť štýl pseudo okna (natural v stretch) |
| `Super + F` | Prejsť na celú obrazovku |
| `Super + Alt + F` | Prejsť na celú šírku |
| `Super + Ctrl + F` | Prejsť na celú obrazovku vnútri okna |
| `Super + 1…9/0` | Prejsť na konkrétnu pracovnú plochu (0 je 10) na zameranom monitore |
| `Super + Tab` | Prejsť na ďalšiu pracovnú plochu na zameranom monitore |
| `Super + Shift + Tab` | Prejsť na predchádzajúcu pracovnú plochu na zameranom monitore |
| `Super + Ctrl + Tab` | Prejsť na bývalú pracovnú plochu na zameranom monitore |
| `Super + Shift + 1…9/0` | Presunúť okno na pracovnú plochu na zameranom monitore |
| `Super + Shift + Alt + 1…9/0` | Presunúť okno na pracovnú plochu na zameranom monitore bez nasledovania |
| `Super + S` | Prepnúť celý scratchpad |
| `Super + Alt + S` | Presunúť okno do celého scratchpadu |
| `Super + the key above Tab` (na amerických rozloženiach grave) | Prepnúť konzolu Quake |
| `Super + Shift + the key above Tab` (na amerických rozloženiach grave) | Presunúť okno do konzoly Quake |
| `Super + Shift + Ctrl + Arrows` | Presunúť okno na monitor v danom smere |
| `Super + Shift + Alt + Arrows` | Presunúť pracovnú plochu na monitor v danom smere |
| `Super + Arrow` | Presunúť zameranie na okno v smere šípky, na okraji obrazovky prejde na monitor na tej strane |
| `Super + Shift + Arrow` | Vymeniť okno s iným v smere šípky, vrátane okna na monitore na tej strane |
| `Super + Minus` | Rozšíriť okno doľava |
| `Super + Equal` | Zúžiť okno zľava |
| `Super + Shift + Minus` | Zmenšiť okno zhora |
| `Super + Shift + Equal` | Rozšíriť okno nadol |
| `Super + Alt + Minus/Equal` | To isté menenie veľkosti v menších krokoch |
| `Super + Ctrl + Minus/Equal` | To isté menenie veľkosti vo väčších krokoch |
| `Super + Alt + Home` | Uložiť šírku okna |
| `Super + Home` | Obnoviť uloženú šírku okna |
| `Super + Left Mouse` | Ťahať okno |
| `Super + Right Mouse` | Meniť veľkosť okna |
| `Super + Scroll Wheel` | Prechádzať pracovnými plochami na zameranom monitore |
| `Super + G` | Prepnúť zoskupovanie okien |
| `Super + Alt + G` | Presunúť okno zo skupiny von |
| `Super + Alt + Tab` | Cyklicky prepínať medzi oknami v skupine |
| `Super + Alt + Shift + Tab` | Cyklicky prepínať späť medzi oknami v skupine |
| `Super + Alt + Scroll Wheel` | Cyklicky prepínať medzi oknami v skupine |
| `Super + Alt + 1/2/3/4/5` | Prejsť na konkrétne okno v skupine |
| `Super + Alt + Arrow` | Presunúť okno do skupiny v smere šípky, vrátane okna na monitore na tej strane |
| `Super + Ctrl + Left/Right` | Presúvať sa medzi oknami vnútri dlaždicovej skupiny |
| `Super + Ctrl + Z` | Priblížiť obrazovku (opakovaním priblížite viac) |
| `Super + Ctrl + Alt + Z` | Úplne oddialiť obrazovku |
| `Super + /` | Prejsť dopredu možnosťami škálovania monitora |
| `Super + Alt + /` | Prejsť dozadu možnosťami škálovania monitora |
| `Alt + Tab` | Cyklicky prechádzať dopredu oknami na aktívnej pracovnej ploche |
| `Alt + Shift + Tab` | Cyklicky prechádzať späť oknami na aktívnej pracovnej ploche |
| `Ctrl + Alt + Tab` | Cyklicky presúvať zameranie dopredu medzi monitormi |
| `Ctrl + Alt + Shift + Tab` | Cyklicky presúvať zameranie späť medzi monitormi |
| `Super + I` | Prepnúť jazyk vstupu (pri viac než jednom rozložení alebo metóde vstupu) |
| `Super + Shift + I` | Prepnúť jazyk vstupu späť |

Na touchpade prepínajú potiahnutia tromi a štyrmi prstami pracovné plochy, presúvajú okná a otvárajú ponuku a konzolu Quake; gestá nájdete v časti [klávesnica, myš a trackpad](34-keyboard-mouse-trackpad.md).

Na zmenu veľkosti slúžia dva klávesy vpravo od 0, nech už na nich vaša klávesnica tlačí čokoľvek: `-` a `=` na amerických klávesniciach, `+` a `´` na dánskych a švédskych, `+` a `\` na nórskych, `ß` a `´` na nemeckých, `'` a `¡` na španielskych a `-` a `^` na japonských (JIS). `Super + K` ich uvádza tak, ako ich tlačí vaša klávesnica. Na JIS je `Super + ^` to isté ako `Super + Equal`, zatiaľ čo `Super + Shift + -` (ktoré píše `=`) je `Super + Shift + Minus`. Škálovanie monitora a správca hesiel používajú `/`; na rozloženiach, ktoré píšu `/` len so Shiftom, ako väčšina európskych, používajú namiesto toho kláves vľavo od pravého Shiftu (`-` na dánskych a nemeckých).

## Ovládanie systému

| Klávesová skratka | Funkcia |
| ----------------------- | --------------------- |
| `Super + Ctrl + A` | Panel zvuku |
| `Super + Ctrl + B` | Panel Bluetooth |
| `Super + Ctrl + N` | Panel Wi-Fi/siete |
| `Super + Ctrl + D` | Panel displeja |
| `Super + Ctrl + P` | Panel napájania |
| `Super + Ctrl + X` | Panel agentov |
| `Super + Ctrl + Alt + D` | Panel kalendára |
| `Super + Ctrl + Alt + E` | Panel svetových hodín |
| `Super + Ctrl + 1-9` | Prepnúť panel lišty podľa pozície |
| `Super + Ctrl + S` | Ponuka zdieľania (cez LocalSend) |
| `Super + Ctrl + C` | Ovládanie snímania (snímka obrazovky/-nahrávanie/výber) |
| `Super + Ctrl + O` | Prepnúť ponuku |
| `Super + Ctrl + H` | Ponuka hardvéru |
| `Super + Ctrl + E` | Výber emoji |
| `Super + Ctrl + .` | Prekódovať médiá |
| `Super + Shift + Ctrl + A` | Spustiť predvoleného agenta |
| `Power` kláves | Systémová ponuka |
| `Super + Shift + Copilot` kláves | Ponuka Omarchy |

## Úpravy

| Klávesová skratka | Funkcia |
| ----------------------- | --------------------- |
| `Shift + Brightness Up` | Maximálny jas obrazovky |
| `Shift + Brightness Down` | Minimálny jas obrazovky |
| `Alt + Brightness Up/Down` | Presné zmeny jasu po 1 % |
| `Alt + Volume Up/Down` | Presné zmeny hlasitosti po 1 % |
| `Keyboard Brightness Up/Down` | Podsvietenie klávesnice jasnejšie/tmavšie |
| `Keyboard Backlight` | Cyklicky prepínať úrovne podsvietenia klávesnice |
| `Ctrl + Brightness Up/Down` | Podsvietenie klávesnice jasnejšie/tmavšie, na klávesniciach bez vlastných klávesov |
| `Mic Mute` | Vypnúť mikrofón |
| `Shift + Mute` | Prepnúť výstup zvuku |
| `Touchpad Toggle` | Zapnúť alebo vypnúť touchpad |
| `Display` kláves | Cyklicky prepínať rozloženie pracovnej plochy |
| `Alt + Play` | Ďalšia skladba |
| `Alt + Shift + Play` | Predchádzajúca skladba |

## Spúšťanie aplikácií

| Klávesová skratka | Funkcia |
| ----------------------- | --------------------- |
| `Super + Return` | Terminál |
| `Super + Alt + Return` | Terminál Tmux |
| `Super + Ctrl + Return` | Herdr (správca agentov) |
| `Super + Shift + Return` alebo `Super + Shift + B` | Prehliadač |
| `Super + Shift + Alt + B` | Prehliadač (súkromný/inkognito) |
| `Super + Shift + F` | Správca súborov |
| `Super + Shift + Alt + F` | Správca súborov v cwd terminálu |
| `Super + Shift + M` | Hudba (Spotify) |
| `Super + Shift + Alt + M` | Hudba (cliamp) |
| `Super + Shift + /` | Správca hesiel (1password) |
| `Super + Shift + Q` alebo kláves `Calculator` | Kalkulačka (Omacalc) |
| `Super + Shift + D` | Docker (lazydocker, po nainštalovaní) |
| `Super + Shift + T` | Aktivita (btop) |
| `Super + Shift + N` | Editor (Plain alebo váš zvolený predvolený) |
| `Super + Shift + C` | Kalendár ([HEY](https://hey.com/)) |
| `Super + Shift + E` | E-mail ([HEY](https://hey.com/)) |
| `Super + Shift + Alt + E` | Nový e-mail ([HEY](https://hey.com/)) |
| `Super + Shift + A` | AI (ChatGPT) |
| `Super + Shift + Alt + A` | AI (Grok) |
| `Super + Shift + G` | Komunikátor (Signal) |
| `Super + Shift + P` | Google Photos |
| `Super + Shift + S` | Google Maps |
| `Super + Shift + Alt + G` | Komunikátor (WhatsApp) |
| `Super + Shift + Ctrl + G` | Komunikátor (Google) |
| `Super + Shift + O` | Obsidian |
| `Super + Shift + W` | Písanie (Omawrite) |
| `Super + Shift + X` | X |
| `Super + Shift + Alt + X` | X (nový príspevok) |
| `Super + Shift + Y` | YouTube |

Zmeňte/pridajte väzby v `~/.config/hypr/bindings.lua`.

## Univerzálna schránka

| Klávesová skratka | Funkcia |
| ----------------------- | --------------------- |
| `Super + A` | Vybrať všetko v aplikáciách, ktoré podporujú `Ctrl + A` |
| `Super + C` | Kopírovať |
| `Super + X` | Vystrihnúť (nie v termináli) |
| `Super + V` | Prilepiť |
| `Super + Ctrl + V` | Správca schránky |

Na Linuxe zvyčajne potrebujete `Ctrl + Shift + C/V` na kopírovanie a prilepovanie v termináli a `Ctrl + C/V` všade inde. Tieto zjednotené klávesové skratky schránky v Omarchy fungujú všade.

## Snímanie

| Klávesová skratka | Funkcia |
| ------------------- | ------------------------------ |
| `Print Screen` | Snímka obrazovky |
| `Super + Ctrl + Alt + C` | Snímka obrazovky (ten istý záber, pre klávesnice bez klávesu Print Screen) |
| `Super + Ctrl + C` | Ponuka snímania |
| `Alt + Print Screen` | Nahrávanie obrazovky |
| `Super + Shift + Ctrl + Alt + C` | Nahrávanie obrazovky bez zvuku, bez ponuky (opätovným stlačením zastavíte) |
| `Super + Print Screen` | Výber farieb |
| `Super + Ctrl + Print Screen` | Extrakcia textu do schránky |
| `Super + Alt + [` | Zmenšiť prekrytie webkamery počas nahrávania |
| `Super + Alt + ]` | Zväčšiť prekrytie webkamery počas nahrávania |
| `Alt + Shift + L` | Kopírovať aktuálnu URL z webovej aplikácie alebo prehliadača |
| `Alt + Shift + D` | Stiahnuť video na aktuálnej stránke do `~/Videos` |
| `Alt + Space` | Spustiť/zastaviť diktovanie (vyžaduje _Setup > Defaults > Dictation_) |
| `Right Alt` | Podržaním diktovať (vyžaduje _Setup > Defaults > Dictation_) |

Pri nahrávaní obrazovky sa skratka najprv spýta, ktorý zvuk chcete, potom začne nahrávať. Opätovným stlačením nahrávanie zastavíte. Podrobnosti nájdete v časti [snímky obrazovky a nahrávanie](12-screenshots-recording.md).

Všetky možnosti snímania sú dostupné aj v ponuke Omarchy (`Super + Space`) v časti _Trigger > Capture_.

## Notifikácie

| Klávesová skratka | Funkcia |
| ----------------------- | --------------------- |
| `Super + ,` | Vykonať akciu s najnovšou notifikáciou: otvoriť ju alebo stlačiť jej jediné tlačidlo, vybrať z jej možností, alebo ju zrušiť, keď žiadne nemá |
| `Super + Shift + ,` | Zrušiť všetky notifikácie |
| `Super + Ctrl + ,` | Ovládať notifikácie klávesnicou |
| `Super + Alt + ,` | Zrušiť najnovšiu notifikáciu |
| `Super + Shift + Alt + ,` | Otvoriť históriu notifikácií |
| `Super + Ctrl + Alt + ,` | Prepnúť stíšenie notifikácií |

## Štýl

| Klávesová skratka | Funkcia |
| ----------------------- | --------------------- |
| `Super + Ctrl + T` | Vybrať novú tému (tiež `Super + Ctrl + Shift + Space`) |
| `Super + Ctrl + W` | Vybrať pozadie témy (tiež `Super + Ctrl + Space`) |
| `Super + Backspace` | Prepnúť priehľadnosť okna |
| `Super + Ctrl + Backspace` | Prepnúť štvorcový pomer strán jedného okna |

Ďalšie obrázky pozadia sa nachádzajú v `~/.config/omarchy/backgrounds/<theme name>`. Dostupné aj cez _Install > Style > Background_ v ponuke Omarchy.

Všetky možnosti štýlu sú dostupné aj v ponuke Omarchy (`Super + Space`) v časti _Appearance_.

## Prepínače

| Klávesová skratka | Funkcia |
| ----------------------- | --------------------- |
| `Super + Ctrl + I` | Prepnúť zamykanie pri nečinnosti |
| `Super + Ctrl + Delete` | Zapnúť/vypnúť displej notebooku |
| `Super + Ctrl + Alt + Delete` | Prepnúť zrkadlenie displeja notebooku |
| `Super + Shift + Space` | Prepnúť hornú lištu |
| `Shift + Mute` | Prepnúť na ďalší výstup zvuku |
| `Shift + Play` | Prepnúť na ďalší zdroj médií |
| `Super + Shift + Backspace` | Prepnúť medzery medzi oknami |
| `Super + Ctrl + Alt + F` | Prepnúť pracovnú plochu na celú obrazovku (horná lišta + medzery medzi oknami) |

## Pripomienky

| Klávesová skratka | Funkcia |
| ----------------------- | --------------------- |
| `Super + Ctrl + R` | Nastaviť pripomienku |
| `Super + Ctrl + Alt + R` | Zobraziť všetky pripomienky |
| `Super + Ctrl + Shift + R` | Vymazať všetky pripomienky |

## Oznámenia

| Klávesová skratka | Funkcia |
| ----------------------- | --------------------- |
| `Super + Ctrl + Alt + T` | Zobraziť čas ako oznámenie |
| `Super + Ctrl + Alt + B` | Zobraziť batériu ako oznámenie |
| `Super + Ctrl + Alt + W` | Prepnúť počasie ako oznámenie |

## Tmux

Kláves prefixu je `Ctrl + Space` (funguje aj `Ctrl + B`). Tieto väzby môžete zmeniť v `~/.config/tmux/tmux.conf`.

### Panely

| Klávesová skratka | Funkcia |
| ----------------------- | --------------------- |
| `Prefix + v` | Rozdeliť panel vedľa (vertikálne) |
| `Prefix + h` | Rozdeliť panel nižšie (horizontálne) |
| `Prefix + x` | Ukončiť panel |
| `Prefix + z` | Prepnúť priblíženie panela (celá obrazovka) |
| `Alt + Enter` | Rozdeliť panel nižšie (bez prefixu) |
| `Alt + Shift + Enter` | Rozdeliť panel vedľa (bez prefixu) |
| `Alt + Escape` | Ukončiť panel (bez prefixu) |
| `Ctrl + Alt + Arrows` | Presúvať sa medzi panelmi |
| `Ctrl + Alt + Shift + Arrows` | Meniť veľkosť panelov |

### Okná

| Klávesová skratka | Funkcia |
| ----------------------- | --------------------- |
| `Prefix + c` | Nové okno |
| `Prefix + k` | Ukončiť okno |
| `Prefix + r` | Premenovať okno |
| `Alt + 1-9` | Prejsť na konkrétne okno |
| `Alt + Arrow Left/Right` | Presúvať sa medzi oknami |
| `Alt + Shift + Arrow Left/Right` | Presunúť okno doľava/doprava |

### Relácie

| Klávesová skratka | Funkcia |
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

| Klávesová skratka | Funkcia |
| ----------------------- | --------------------- |
| `Prefix + [` | Vstúpiť do režimu kopírovania |
| `v` | Začať výber (v režime kopírovania) |
| `y` | Kopírovať výber (v režime kopírovania) |

### Všeobecné

| Klávesová skratka | Funkcia |
| ----------------------- | --------------------- |
| `Prefix + q` | Znovu načítať konfiguráciu |
| `Prefix + ?` | Zobraziť klávesové skratky Tmux |
| `Prefix + :` | Príkazový riadok |

### Funkcie rozloženia Tmux

Tieto funkcie musíte spustiť vnútri relácie Tmux.

| Príkaz | Funkcia |
| ------- | -------- |
| `tdl <ai> [<second_ai>]` | Vytvoriť vývojové rozloženie s editorom, AI a terminálom |
| `tdlm <ai> [<second_ai>]` | Vytvoriť vývojové rozloženie pre každý podadresár |
| `tsl <count> <command>` | Vytvoriť viacpanelové rozloženie swarm |

## Terminál Ghostty

Terminál Ghostty sa inštaluje pomocou _Install > Terminal_ cez ponuku Omarchy.

| Klávesová skratka | Funkcia |
| ----------------------- | --------------------- |
| `Ctrl + Shift + E` | Nové rozdelenie nižšie |
| `Ctrl + Shift + O` | Nové rozdelenie vedľa |
| `Ctrl + Alt + Arrows` | Presúvať sa medzi rozdeleniami |
| `Super + Ctrl + Shift + Arrows` | Zmeniť veľkosť rozdelenia o 10 riadkov |
| `Super + Ctrl + Shift + Alt + Arrows` | Zmeniť veľkosť rozdelenia o 100 riadkov |
| `Ctrl + Shift + T` | Nová karta |
| `Ctrl + Shift + Arrows` | Presúvať sa medzi kartami |
| `Alt + Numbers` | Prejsť na konkrétnu kartu |
| `Shift + Pg Up/Down` | Prechádzať históriou |
| `Ctrl + Left mouse` | Otvoriť odkaz v prehliadači |

## Správca súborov

| Klávesová skratka | Funkcia |
| ------------------- | ------------------------------ |
| `Ctrl + L` | Prejsť na cestu |
| `Space` | Náhľad súboru (navigácia šípkami) |
| `Alt + Up` | Prejsť do nadradeného priečinka |

## Neovim (w/ lazyvim)

### Navigácia

| Klávesová skratka | Funkcia |
| ------------------------ | ------------------------------- |
| `Space` | Zobraziť možnosti príkazov |
| `Space Space` | Otvoriť súbor cez fuzzy vyhľadávanie |
| `Space E` | Prepnúť bočný panel |
| `Space G G` | Zobraziť ovládanie gitu |
| `Space S G` | Vyhľadať obsah súboru |
| `Ctrl + W W` | Preskakovať medzi bočným panelom a editorom |
| `Ctrl + Left/right arrow` | Zmeniť veľkosť bočného panela |
| `Shift + H` | Prejsť na ľavú kartu súboru |
| `Shift + L` | Prejsť na pravú kartu súboru |
| `Space B D` | Zavrieť kartu súboru |

### V bočnom paneli

| Klávesová skratka | Funkcia |
| ------------------------ | ------------------------------- |
| `A` | Pridať nový súbor v nadradenom adresári |
| `Shift + A` | Pridať nový podadresár v nadradenom adresári |
| `D` | Odstrániť zvýraznený súbor/adresár |
| `M` | Presunúť zvýraznený súbor/adresár |
| `R` | Premenovať zvýraznený súbor/adresár |
| `?` | Zobraziť pomoc pre všetky príkazy |

[Pozrite si všetky klávesové skratky Neovim nakonfigurované LazyVim](https://www.lazyvim.org/keymaps).

## Rýchle emoji

Pomocou `Super + Ctrl + E` zobrazíte kompletný výber emoji, ktorý vloží výber do schránky, alebo môžete použiť tieto možnosti rýchleho prístupu.

| Klávesová skratka | EM | Nápoveda |
| ------------ | -- | ---------- |
| `Shift + CapsLock M S` | 😄 | úsmev |
| `Shift + CapsLock M C` | 😂 | plač |
| `Shift + CapsLock M L` | 😍 | láska |
| `Shift + CapsLock M V` | ✌️ | víťazstvo |
| `Shift + CapsLock M H` | ❤️ | srdce |
| `Shift + CapsLock M Y` | 👍 | áno |
| `Shift + CapsLock M N` | 👎 | nie |
| `Shift + CapsLock M F` | 🖕 | fuck |
| `Shift + CapsLock M W` | 🤞 | želanie |
| `Shift + CapsLock M R` | 🤘 | rock |
| `Shift + CapsLock M K` | 😘 | bozk |
| `Shift + CapsLock M E` | 🙄 | prevrátenie očí |
| `Shift + CapsLock M I` | 😉 | žmurknutie |
| `Shift + CapsLock M P` | 🙏 | modlitba |
| `Shift + CapsLock M D` | 🤤 | slintanie |
| `Shift + CapsLock M M` | 💰 | peniaze |
| `Shift + CapsLock M X` | 🎉 | xellebrate |
| `Shift + CapsLock M 1` | 💯 | 100% |
| `Shift + CapsLock M T` | 🥂 | prípitok |
| `Shift + CapsLock M O` |👌 | ok |
| `Shift + CapsLock M G` |👋 | pozdrav |
| `Shift + CapsLock M A` |💪 | paža |
| `Shift + CapsLock M B` |🤯 | vybuchujúci |

## Rýchle dokončovania

| Klávesová skratka | Dokončenie |
| ------------ |  ---------- |
| `Shift + CapsLock Space Space` | — (mdash) |
| `Shift + CapsLock Space N` | Vaše meno (ako bolo zadané pri nastavení) |
| `Shift + CapsLock Space E` | Váš e-mail (ako bol zadaný pri nastavení) |

Ďalšie vlastné môžete pridať úpravou `~/.XCompose`, potom spustite v termináli `omarchy restart xcompose`, aby sa zmeny načítali.
