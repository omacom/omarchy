# Okná a pracovné plochy

Omarchy je dlaždicová pracovná plocha: okná sa samy usporiadajú tak, aby vyplnili obrazovku, namiesto toho, aby sa prekrývali, a pohybujete sa medzi nimi a medzi pracovnými plochami (virtuálnymi pracovnými plochami) z klávesnice. Všetko v Omarchy sa deje cez klávesnicu. _VŠETKO!_

Pri prvom spustení systému získate prázdnu pracovnú plochu s horným panelom a dokom a môžete kliknúť na aplikáciu v doku alebo na logo Omarchy v hornom paneli. Rýchly spôsob je však stlačiť `Super + Space`, čím zobrazíte ponuku Omarchy, a odtiaľ môžete robiť takmer všetko.

![Prázdna pracovná plocha s horným panelom hore a dokom s pripnutými aplikáciami dole](images/navigation-dock.webp)

Ponuka Omarchy však väčšinou ani nemá byť hlavným spôsobom ovládania systému. Môžete to robiť ešte rýchlejšie! Všetky najdôležitejšie aplikácie sú priamo viazané na jednotlivé klávesové skratky. Terminál spustíte pomocou `Super + Return` a prehliadač pomocou `Super + Shift + Return`. Skúste urobiť jedno po druhom a uvidíte kúzlo dlaždicového usporiadania v Hyprland v akcii:

![Prehliadač a terminál usporiadané dlaždicovo vedľa seba](images/navigation-browser-terminal.webp)

Potom môžete stlačiť `Super + J`, čím ich naskladáte na seba namiesto vedľa seba:

![Prehliadač naskladaný na termináli](images/navigation-stacked.webp)

Znova stlačte `Super + J`, čím ich vrátite do polohy vedľa seba. Potom skúste `Super + Shift + Arrow Right` v prehliadači, čím okná vymeníte.

Teraz skúste `Super + Shift + T`, čím spustíte Monitor aktivity. Zobrazí sa ako plávajúce okno s titulkovým pruhom, za ktorý ho môžete ťahať, a s tlačidlami na minimalizáciu, maximalizáciu, dlaždicové usporiadanie a zatvorenie. Každé plávajúce okno ho dostane, nech je kdekoľvek. Môžete ho usporiadať dlaždicovo pomocou jeho tlačidla na dlaždicové usporiadanie alebo `Super + T` (a opätovným stlačením ho znova urobíte plávajúcim, pretože dlaždicovo usporiadané okno nemá titulkový pruh). Teraz stlačte `Super + Shift + F`, čím otvoríte správcu súborov. Budete mať pekné štvorité usporiadanie:

![Štyri dlaždicovo usporiadané okná: prehliadač, terminál, monitor aktivity a správca súborov](images/navigation-fourway-tiling.webp)

### Pohyb po ploche

Toto sú klávesové skratky, ktoré budete používať celý deň. Úplný zoznam je v časti [klávesové skratky](10-hotkeys.md) a `Super + K` ho zobrazí na obrazovke.

| Klávesová skratka | Funkcia |
| --- | --- |
| `Super + Arrow` | Presunúť zameranie na okno v danom smere. Kurzor sa presunie do jeho stredu a na okraji obrazovky sa zameranie prenesie na monitor na tej strane |
| `Super + Shift + Arrow` | Vymeniť okno s oknom v danom smere |
| `Super + 2` | Prejsť na druhú pracovnú plochu |
| `Super + Shift + 2` | Presunúť zamerané okno na druhú pracovnú plochu (`Super + Shift + 1` ho presunie späť) |
| `Super + Shift + Alt + 2` | Presunúť zamerané okno na druhú pracovnú plochu bez prepnutia na ňu |
| `Super + W` alebo `Super + Q` | Zatvoriť okno |
| `Ctrl + Alt + Delete` | Zatvoriť všetky okná |
| `Super + F` | Na celú obrazovku |
| `Super + Alt + F` | Na celú šírku, s ponechaním horného panela |
| `Super + Ctrl + F` | Na celú obrazovku v rámci okna (skvelé pre YouTube!) |

Ak podržíte `Super` a kliknete myšou na okno, budete môcť zmeniť, kde sa nachádza. Ak podržíte `Super` a použijete pravé tlačidlo myši, môžete voľne meniť veľkosť okna.

### Viac než jeden monitor

Pri viacerých monitoroch má každý monitor vlastné pracovné plochy 1 až 10 a horný panel každého monitora zobrazuje jeho vlastné pracovné plochy a tú, ktorú práve zobrazuje.

- `Super + 2` prejde na druhú pracovnú plochu monitora, na ktorom ste.
- `Super + Tab` prepína medzi pracovnými plochami na monitore, na ktorom ste.
- `Super + Shift + Ctrl + Arrows` presunie okno, na ktorom ste, na monitor v danom smere, na pracovnú plochu, ktorú zobrazuje.
- `Super + Shift + Alt + Arrows` presunie pracovnú plochu, na ktorej ste, na monitor v danom smere, kde získa rovnaké číslo, ak je voľné.

Monitor si svoje pracovné plochy zachová, keď ho odpojíte: pripoja sa k inej obrazovke, očíslované za tými, ktoré už má, a keď sa monitor vráti, vrátia sa pod svoje staré čísla.

### Rozloženie dwindle verzus posúvateľné rozloženie

Predvolené rozloženie v Omarchy sa volá dwindle. Všetky okná, ktoré otvoríte na jednej pracovnej ploche, udržiava neustále viditeľné, aj keby ich malo zmenšiť.

![Rozloženie dwindle s tromi oknami, ktoré zdieľajú jednu pracovnú plochu](images/navigation-dwindle-layout.webp)

Ale môžete si tiež zvoliť premeniť pracovnú plochu na posúvateľné rozloženie, kde sú okná zoradené vedľa seba až za viditeľný okraj displeja. Alebo z nej môžete urobiť plávajúcu, kde sa okná voľne prekrývajú a umiestňujete ich sami.

![Posúvateľné rozloženie s dvomi oknami v plnej výške a oznámením, že rozloženie pracovnej plochy je nastavené na posúvateľné](images/navigation-scrolling-layout.webp)

Stlačením `Super + L` sa jedna pracovná plocha stane plávajúcou, ďalším stlačením sa stane posúvateľnou a tretím stlačením sa vráti na dwindle. `Super + Alt + L` nimi prechádza opačným smerom.

Horný panel označuje pracovnú plochu, na ktorej ste, jej rozložením: štvorec pre dwindle, trojuholník pre plávajúce a kruh pre posúvateľné. Kliknutím na túto značku sa rozloženie tiež prepína a rovnako to robí aj kláves displeja na notebookoch, ktoré ho majú.

Voľba platí pre každú pracovnú plochu zvlášť a zostáva zachovaná. Môžete si teda nechať pracovnú plochu 1 na dwindle na prehliadanie a pracovnú plochu 2 na posúvateľnom rozložení na kód a po reštarte sa vrátia presne tak.

Okno, ktoré je plávajúce tak či tak (také, ktoré ste vysunuli pomocou `Super + T`, alebo aplikácia, ktorá sa vždy otvára ako plávajúca), zostane plávajúce, aj keď sa pracovná plocha vráti na dlaždicové usporiadanie.

### Predvolené rozloženie

Nové pracovné plochy a všetky, ktorým ste pomocou `Super + L` nedali vlastné rozloženie, používajú predvolené rozloženie. Vyberiete ho v časti _Appearance > Workspace Layout_: Tiling, Floating alebo Scrolling. `omarchy hyprland workspace layout default scrolling` ho nastaví z terminálu.

Zmena predvoleného rozloženia obnoví naň každú pracovnú plochu bez okien, zatiaľ čo plocha s oknami si zachová rozloženie, ktoré má. Okno minimalizované do doku sa stále počíta ako okno na pracovnej ploche, ktorú opustilo.

### Plávajúce pracovné plochy

Plávajúca pracovná plocha funguje ako tradičná pracovná plocha: okná sa prekrývajú a presúvate ich a meníte ich veľkosť sami. Každé okno dostane titulkový pruh vo farbách vašej témy s tlačidlami na minimalizáciu, maximalizáciu, dlaždicové usporiadanie a zatvorenie.

![Plávajúca pracovná plocha s prekrývajúcimi sa oknami, každé s titulkovým pruhom a tlačidlami na minimalizáciu, maximalizáciu, dlaždicové usporiadanie a zatvorenie](images/navigation-floating-workspace.webp)

- Kliknutím na okno ho prenesiete dopredu.
- Jeho veľkosť môžete meniť z ktorejkoľvek hrany alebo rohu.
- Dvojitým kliknutím na titulkový pruh okno maximalizujete, pričom horný panel zostane viditeľný, a opätovným dvojitým kliknutím získate späť jeho starú veľkosť.
- `Super + M` minimalizuje aj zamerané okno. Minimalizované okno čaká v doku; kliknutím na jeho aplikáciu ho prinesiete späť.

Chrome a ďalšie prehliadače založené na prehliadači Chromium dostanú rovnaký titulkový pruh, pretože Omarchy ich nastavuje tak, aby používali systémový titulkový pruh. Prehliadač, ktorý ste prepli späť na jeho vlastný rám, titulkový pruh vynechá a namiesto neho použije vlastnú hlavičku; `Super + Alt + F` ho maximalizuje a `Super + M` ho minimalizuje.

### Dok

Každá pracovná plocha má dok s vašimi pripnutými aplikáciami, všetkým, čo práve beží, a tlačidlom aplikácií, ktoré otvára mriežku všetkých aplikácií. Túto mriežku otvára aj `Super + Alt + Space` a položka _Apps_ v ponuke Omarchy. Dok zostáva zobrazený, kým je pracovná plocha prázdna, a keď už má pracovná plocha okno, skrýva sa, kým ukazovateľ nedosiahne jej okraj. Okno na celú obrazovku ho skrýva úplne.

![Dok zobrazený cez dve dlaždicovo usporiadané okná, správcu súborov a Neovim](images/navigation-dock-windows.webp)

![Mriežka aplikácií s vyhľadávacím poľom a ikonou pre každú nainštalovanú aplikáciu](images/navigation-apps-grid.webp)

| Urobte toto | Ak chcete |
| --- | --- |
| Kliknúť na aplikáciu | Otvoriť ju alebo preniesť jej okno dopredu. Opätovným kliknutím prepínate medzi jej oknami |
| Kliknúť stredným tlačidlom na aplikáciu | Otvoriť nové okno |
| Kliknúť pravým tlačidlom na aplikáciu | Ponechať ju v doku, vybrať ju z neho alebo ju ukončiť |
| Potiahnuť ikonu pozdĺž doku | Presunúť ju. Potiahnutím bežiacej aplikácie medzi ostatné ju tam ponecháte |
| Potiahnuť tlačidlo aplikácií k inému okraju obrazovky | Presunúť tam dok |
| Kliknúť pravým tlačidlom na tlačidlo aplikácií | Nastaviť _Position_, _Layout_, _Visibility_ a _Background_ |
| Kliknúť pravým tlačidlom na aplikáciu v mriežke alebo stlačiť `Delete` | Odinštalovať ju |

Niekoľko aplikácií reaguje na kliknutie inak. Files prinesie späť len okno z pracovnej plochy, na ktorej ste, a inak otvorí nové. Terminal a Agent vždy spustia ďalšie okno, hoci minimalizované okno sa vráti ako prvé. Aplikácie, ktoré si nechávate v doku, sú vyblednuté, kým nebežia.

Ponuka tlačidla aplikácií, položka _Appearance_ v ponuke Omarchy a príkazy v termináli menia všetky tie isté nastavenia:

| Nastavenie | Čo robí | V ponuke Omarchy | Z terminálu |
| --- | --- | --- | --- |
| _Position_ | Vyberie okraj obrazovky, na ktorom dok sedí | _Appearance > Dock > Position_ | `omarchy dock position left` |
| _Layout_ | Nastaví [predvolené rozloženie](#the-default-layout) | _Appearance > Workspace Layout_ | `omarchy hyprland workspace layout default scrolling` |
| _Visibility_ | Ponechá dok vždy zapnutý, nechá ho skryť prvou aplikáciou alebo ho ponechá vždy skrytý | _Appearance > Dock > Visibility_ | `omarchy dock visibility always` |
| _Background_ | Ponechá ikony vždy _Glassy_ alebo _Clear_ | _Appearance > Dock > Background_ | `omarchy dock background glassy` |

Ak nenastavíte pozadie, ikony stoja holé na prázdnej pracovnej ploche a na sklenenej poličke, ktorá rozmaže všetko za nimi, keď už má pracovná plocha okno.

Ak chcete dok vypnúť, použite _Appearance > Dock > Visibility > Disable_ alebo `omarchy dock visibility off`.

### Zoskupovanie okien

Skupina je niekoľko okien, ktoré zdieľajú jednu dlaždicu, ako karty. Okná zoskupujete pomocou `Super + G`. Keď ste v skupine, každé okno, ktoré spustíte, kým je aktívna, bude patriť do skupiny. Medzi týmito zoskupenými oknami sa môžete pohybovať pomocou `Super + Ctrl + Arrow Left/Right` alebo `Super + Alt + 1/2/3/4`, čím prejdete priamo na zoskupené okná v poradí.

Okno môžete zo zoskupenia presunúť von pomocou `Super + Alt + G` alebo celú skupinu rozobrať opätovným stlačením `Super + G`. Nakoniec môžete okná mimo skupiny presunúť do nej pomocou `Super + Alt + Arrows`.

### Vysúvanie okien

Okno môžete vysunúť z jeho priradenia k pracovnej ploche pomocou `Super + O`. Tým ho pripnete ako plávajúce okno, ktoré vás nasleduje na ktorúkoľvek pracovnú plochu, na ktorú prejdete. Skvelé pre videoprehrávače a podobne.

![Monitor aktivity vysunutý a plávajúci nad dvomi dlaždicovo usporiadanými oknami](images/navigation-popped-window.webp)

### Pracovná plocha scratchpad

Existuje špeciálna pracovná plocha scratchpad v plnej veľkosti, ktorá prekrýva ktorúkoľvek pracovnú plochu, na ktorej práve ste. K tomu, čo je na nej, sa dostanete pomocou `Super + S` a okná tam umiestňujete pomocou `Super + Alt + S`.

Dobre funguje pre ovládacie prvky alebo terminál, s ktorým chcete rýchlo pracovať bez opustenia aktuálnej pracovnej plochy.

### Konzola Quake

Nakoniec je tu konzola Quake s polovičnou výškou, ktorá sa spustí cez ktorúkoľvek pracovnú plochu, na ktorej práve ste. Prepínate ju pomocou `Super + the key above Tab` (grave v amerických rozloženiach) a okno tam umiestnite pomocou `Super + Shift + the key above Tab`.

Pri prvom otvorení spustí vášho predvoleného [agenta](32-ai.md) alebo vás požiada, aby ste si jedného vybrali, ak ste si ešte žiadneho nezvolili. Kým konzola obsahuje jedno okno, spustí sa ako vycentrovaný panel, namiesto toho, aby sa rozprestierala cez celú obrazovku. Umiestnite na ňu druhú aplikáciu a vráti sa na celú šírku, aby mali obe miesto sedieť vedľa seba.

Ak chcete okno presunúť zo scratchpadu alebo z konzoly, pošlite ho priamo na inú pracovnú plochu napríklad pomocou `Super + Shift + 1`.

### Chce to trochu zvyku!

Chvíľu trvá, kým si zvyknete pohybovať sa po svojej pracovnej ploche takto, ale keď si zvyknete, bude ťažké vrátiť sa k tradičnému používaniu pracovnej plochy ovládanej myšou!
