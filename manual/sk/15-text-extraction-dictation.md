# Extrahovanie textu a diktovanie

Dva spôsoby, ako získať text bez písania: vytiahnuť ho z čohokoľvek na obrazovke, alebo ho nadiktovať.

### Extrahovanie textu

Stlačte `Super + Ctrl + Print Screen` a vyberte oblasť na obrazovke na extrahovanie textu. Tesseract, open source OCR (rozpoznávanie textu) engine, potom rýchlo premení tento výber na text a umiestni ho do schránky. Potom už len stlačíte `Super + V` a vložíte ho. Nájdete to aj v časti _Spúšťač > Zachytávanie_ v menu Omarchy, spolu s ostatnými [nástrojmi na zachytávanie](14-screenshots-recording.md).

Je to veľmi užitočné na získavanie adries z pätičiek obrázkov alebo telefónnych čísel vložených do nadpisov na webových stránkach.

![Upozornenie potvrdzujúce, že text z výberu bol skopírovaný do schránky](images/text-extraction.webp)

### Diktovanie

Podržte `Right Alt` a hovorte a nadiktovaný text sa zobrazí v zaostrenom vstupnom poli. Alebo stlačte `Alt + Space`, čím diktovanie spustíte, a opätovným stlačením ho zastavíte.

Podporované sú štyri backendy diktovania (programy, ktoré vykonávajú prepis) a rovnaké klávesové skratky fungujú so všetkými. Jeden si vyberiete v menu Omarchy v časti _Nastavenie > Diktovanie > Engine_. Výber backendu ho v prípade potreby nainštaluje a nastaví ako predvolený pre diktovanie.

| Backend | Ako funguje | Nastavenia |
| --- | --- | --- |
| [Superwhisper](https://superwhisper.com/) | Predvolený pri nových inštaláciách vo všetkých ostatných jazykoch, používa cloudové spracovanie bez sťahovania offline modelov | Vlastné okno s nastaveniami, kde si vyberiete cloudové alebo lokálne spracovanie. Udržiava ho aktuálny príkaz `omarchy update` |
| [Omarchy](https://github.com/omacom/omarchy-dictation) | Predvolený pri nových inštaláciách v arabčine, čínštine, holandčine, angličtine, francúzštine, nemčine, gréčtine, taliančine, japončine, kórejčine, poľštine, portugalčine, španielčine a vietnamčine a sám rozpozná, ktorým z nich hovoríte. Beží výhradne na vašom počítači, bez účtu alebo služby na pozadí. Stiahnutie má 430MB, plus približne 440MB na Intel Panther Lake, kde beží na NPU. Odstraňuje aj „ehm“ a falošné začiatky | Netreba nič nastavovať. Píše všetko naraz, keď skončíte, alebo priebežne, ako hovoríte, s _Nastavenie > Diktovanie > Naživo_. Mená v okne, do ktorého diktujete, vychádzajú správne, pretože počas vášho rozprávania číta okno bez toho, aby čokoľvek ukladal alebo odosielal. Ďalšie mená a výrazy, ktoré rozpoznáva nesprávne, uveďte v časti _Nastavenie > Diktovanie > Slová_, jedno na riadok. Počas počúvania sa hudba a videá pozastavia, v hornom paneli sa zobrazí ikona mikrofónu a pozdĺž spodného okraja okna sleduje váš hlas žiara |
| [Voxtype](https://voxtype.io/) | Beží na vašom počítači. Načíta základný anglický model, ktorý zaberá 150MB | Model zmeníte príkazom `voxtype setup model` a ďalšie nastavenia v súbore `~/.config/voxtype/config.toml` |
| [Hex](https://anoma.ly/hex/) | Beží na vašom počítači. Počas nastavenia si stiahne svoj model reči a beží ako používateľská služba `hex.service` | Jeho okno otvoríte z ikony v systémovej lište v hornom paneli alebo spustením príkazu `hex`, kde môžete zmeniť model a ďalšie nastavenia |

Spustite `omarchy default dictation`, aby ste zistili, ktorý je vybraný.

Niekoľko vecí, ktoré treba vedieť o klávesoch:

- `Right Alt` spúšťa diktovanie aj pri použití spolu s iným modifikátorom, preto pre klávesové skratky, ktoré potrebujú Alt, používajte `Left Alt`.
- Na rozloženiach klávesnice, kde je `Right Alt` AltGr, vrátane prípadov, keď je takéto rozloženie jedným z tých, na ktoré prepínate, ho na chvíľu podržte samostatne, aby ste mohli diktovať. AltGr stlačený spolu s iným klávesom stále napíše svoj znak.
- Výber Superwhisper zakáže jeho vlastnú skratku na podržanie a nastaví jeho vlastné prepínanie na `Ctrl + Alt + Space`, čím ho oddelí od klávesov na nahrávanie v Omarchy. Superwhisper vyžaduje aspoň jednu vlastnú skratku na nahrávanie a jeho skratka na zrušenie zostáva k dispozícii. V `~/.config/hypr/` nie je potrebná žiadna konfigurácia Superwhisper.
- Ak ste si diktovanie nastavili predtým, ako sa `Alt + Space` stalo predvoleným, možno stále máte `F9` pre push-to-talk alebo `Super + Ctrl + X` na prepínanie diktovania. Panel agentov tiež používa `Super + Ctrl + X`. Ak chcete tieto klávesy uvoľniť pre aplikácie a panel, odstráňte všetky staršie väzby diktovania v časti _Nastavenie > Klávesnica > Klávesové skratky_.

Pre vlastné klávesové skratky a skripty použite `omarchy dictation start`, `omarchy dictation stop` a `omarchy dictation toggle`. Vybraný backend sa postará o nahrávanie a prepis.

### Pridanie ďalšieho backendu

Ďalšie backendy sa môžu integrovať bez zmeny Omarchy:

- Poskytnite spustiteľný súbor s názvom `omarchy-dictation-<backend>` v `PATH`, ktorý prijíma `start`, `stop` a `toggle` a vracia sa okamžite, pri zlyhaní s nenulovým stavom. `stop` musí uspieť, keď je poskytovateľ nečinný alebo nedostupný.
- Poskytnite `omarchy-install-dictation-<backend>` na nastavenie; spustí ho `omarchy default dictation <backend>`. Nakonfiguruje poskytovateľa a po úspešnom nastavení zavolá `omarchy-dictation-use <backend>`, čím zastaví predchádzajúci backend a uloží výber.
- Názvy backendov používajú malé písmená, číslice a spojovníky.
- Pridajte položku menu v `setup.dictation.engine` prostredníctvom rozšírenia menu Omarchy, ktorá zavolá tento selektor.
- Voliteľná integrácia s desktopom môže byť v `${XDG_CONFIG_HOME:-$HOME/.config}/<backend>/shortcuts.lua`.
