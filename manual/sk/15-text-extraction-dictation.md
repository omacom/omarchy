# Extrakcia textu a diktovanie

Dva spôsoby, ako získať text bez písania: vytiahnuť ho z čohokoľvek na obrazovke alebo ho vysloviť.

### Extrakcia textu

Stlačte `Super + Ctrl + Print Screen` a vyberte oblasť na obrazovke na extrakciu textu. Tesseract, open source OCR (nástroj na rozpoznávanie textu), potom výber rýchlo prevedie na text a umiestni ho do schránky. Potom už len stlačíte `Super + V` a vložíte ho. Nájdete to aj v ponuke Omarchy pod _Spúšťač > Zachytenie_, spolu so zvyškom [nástrojov na zachytávanie](14-screenshots-recording.md).

Je to veľmi užitočné na získavanie adries z pätičiek obrázkov alebo telefónnych čísel vložených do titulkov na webových stránkach.

![Oznámenie potvrdzujúce, že text z výberu bol skopírovaný do schránky](images/text-extraction.webp)

### Diktovanie

Podržte `Right Alt` a hovorte a nadiktovaný text sa zobrazí v zameranej vstupnej oblasti. Alebo stlačením `Alt + Space` diktovanie spustíte a opätovným stlačením ho zastavíte.

Podporované sú štyri backendy diktovania (programy, ktoré vykonávajú prepis) a s každým z nich fungujú rovnaké klávesové skratky. Jeden si vyberiete v ponuke Omarchy cez _Nastavenie > Diktovanie > Engine_. Výber backendu ho v prípade potreby nainštaluje a nastaví ako predvolený pre diktovanie.

| Backend | Ako funguje | Nastavenia |
| --- | --- | --- |
| [Superwhisper](https://superwhisper.com/) | Predvolený pri čerstvých inštaláciách v každom inom jazyku, kde ho prvým stlačením `Alt + Space` nainštalujete (stiahnutie s veľkosťou 65MB). Používa cloudové spracovanie bez sťahovania offline modelov | Vlastné okno s nastaveniami, kde si vyberiete cloudové alebo lokálne spracovanie. Aktualizuje ho `omarchy update` |
| [Omarchy](https://github.com/omacom/omarchy-dictation) | Predvolený pri čerstvých inštaláciách v arabčine, čínštine, holandčine, angličtine, francúzštine, nemčine, gréčtine, taliančine, japončine, kórejčine, poľštine, portugalčine, španielčine a vietnamčine a sám rozozná, ktorým z nich hovoríte. Beží výhradne na vašom počítači, bez účtu alebo služby na pozadí. Stiahnutie s veľkosťou 430MB, plus približne 440MB na Intel Panther Lake, kde beží na NPU. Odstraňuje aj „um“ a falošné začiatky | Nič netreba nastavovať. Píše všetko naraz, keď prestanete, alebo priebežne počas hovorenia s _Nastavenie > Diktovanie > Live_. Názvy v okne, do ktorého diktujete, vyjdú správne, pretože počas hovorenia okno číta bez toho, aby čokoľvek ukladal alebo odosielal. Ďalšie mená a výrazy, v ktorých sa mýli, uveďte pod _Nastavenie > Diktovanie > Words_, jeden na riadok. Počas počúvania sa hudba a videá pozastavia, v hornom paneli sa zobrazí ikona mikrofónu a pozdĺž spodnej časti okna sleduje váš hlas žiara |
| [Voxtype](https://voxtype.io/) | Beží na vašom počítači. Načíta základný anglický model, ktorý zaberá 150MB | Model zmeníte pomocou `voxtype setup model` a ďalšie nastavenia v `~/.config/voxtype/config.toml` |
| [Hex](https://anoma.ly/hex/) | Beží na vašom počítači. Počas nastavenia stiahne svoj model reči a beží ako používateľská služba `hex.service` | Jeho okno otvoríte z ikony v systémovej lište v hornom paneli alebo spustením `hex`, kde zmeníte model a ďalšie nastavenia |

Spustite `omarchy default dictation` a zistíte, ktorý je vybraný.

Pár vecí, ktoré treba vedieť o klávesoch:

- `Right Alt` spustí diktovanie aj pri použití spolu s iným modifikátorom, preto pre klávesové skratky, ktoré potrebujú Alt, používajte `Left Alt`.
- Na rozloženiach klávesnice, kde je `Right Alt` AltGr, vrátane prípadov, keď na také rozloženie prepnete, ho na chvíľu podržte samostatne, aby ste mohli diktovať. AltGr stlačený spolu s iným klávesom stále napíše svoj znak.
- Výber Superwhisper vypne jeho vlastnú klávesovú skratku na podržanie a nastaví jeho vlastné prepínanie na `Ctrl + Alt + Space`, takže zostane oddelený od klávesov na nahrávanie v Omarchy. Superwhisper vyžaduje aspoň jednu vlastnú klávesovú skratku na nahrávanie a jeho klávesová skratka na zrušenie zostáva k dispozícii. V `~/.config/hypr/` nie je potrebná žiadna konfigurácia Superwhisper.
- Ak ste si diktovanie nastavili predtým, než sa `Alt + Space` stalo predvoleným, možno stále máte `F9` na push-to-talk alebo `Super + Ctrl + X` na prepínanie diktovania. Panel agentov používa aj `Super + Ctrl + X`. Ak chcete tieto klávesy uvoľniť pre aplikácie a panel, odstráňte všetky staršie väzby diktovania pod _Nastavenie > Klávesnica > Klávesové skratky_.

Pre vlastné klávesové skratky a skripty použite `omarchy dictation start`, `omarchy dictation stop` a `omarchy dictation toggle`. Vybraný backend zabezpečí nahrávanie a prepis.

### Pridanie ďalšieho backendu

Ďalšie backendy sa môžu integrovať bez zmeny Omarchy:

- Poskytnite spustiteľný súbor s názvom `omarchy-dictation-<backend>` v `PATH`, ktorý prijíma `start`, `stop` a `toggle` a okamžite sa vráti, pri zlyhaní s nenulovým stavom. `stop` musí uspieť, keď je poskytovateľ nečinný alebo nedostupný.
- Poskytnite `omarchy-install-dictation-<backend>` na nastavenie; spustí ho `omarchy default dictation <backend>`. Nakonfiguruje poskytovateľa a po úspešnom nastavení zavolá `omarchy-dictation-use <backend>`, čo zastaví predchádzajúci backend a uloží výber.
- Názvy backendov používajú malé písmená, číslice a spojovníky.
- Pridajte položku ponuky pod `setup.dictation.engine` prostredníctvom rozšírenia ponuky Omarchy na zavolanie daného nástroja na výber.
- Voliteľná integrácia s pracovnou plochou môže byť v `${XDG_CONFIG_HOME:-$HOME/.config}/<backend>/shortcuts.lua`.
