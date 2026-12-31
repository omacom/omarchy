# Extrakcia textu a diktovanie

Dva spôsoby, ako získať text bez písania: vytiahnuť ho z čohokoľvek na obrazovke alebo ho povedať nahlas.

### Extrakcia textu

Stlačte `Super + Ctrl + Print Screen` na výber oblasti na obrazovke na extrakciu textu. Tesseract, open source nástroj OCR (na rozpoznávanie textu), potom výber rýchlo prevedie na text a umiestni ho do schránky. Potom už len stlačíte `Super + V` na vloženie. Nájdete to aj v ponuke Omarchy pod _Trigger > Capture_, spolu so zvyšnými [nástrojmi na zachytávanie](14-screenshots-recording.md).

To je veľmi užitočné, keď potrebujete vytiahnuť adresy z pätičiek obrázkov alebo telefónne čísla vložené do nadpisov na webových stránkach.

![Oznámenie potvrdzujúce, že text z výberu bol skopírovaný do schránky](images/text-extraction.webp)

### Diktovanie

Podržte `Right Alt` a hovorte, a nadiktovaný text sa zobrazí v aktívnej oblasti na zadávanie textu. Alebo stlačte `Alt + Space` na spustenie diktovania a opätovným stlačením ho zastavíte.

Podporované sú tri backendy na diktovanie (programy, ktoré robia prepis) a rovnaké klávesové skratky fungujú s každým z nich. Jeden si vyberiete v ponuke Omarchy cez _Setup > Dictation > Engine_. Výber backendu ho v prípade potreby nainštaluje a nastaví ako predvolený na diktovanie.

| Backend | Ako funguje | Nastavenia |
| --- | --- | --- |
| [Superwhisper](https://superwhisper.com/) | Predvolený pri nových inštaláciách vo všetkých ostatných jazykoch, kde ho prvé stlačenie `Alt + Space` nainštaluje (stiahnutie s veľkosťou 65MB). Používa spracovanie v cloude bez sťahovania offline modelov | Vlastné okno s nastaveniami, kde si vyberiete spracovanie v cloude alebo lokálne. Aktualizuje ho `omarchy update` |
| [Omarchy](https://github.com/omacom/omarchy-dictation) | Predvolený pri nových inštaláciách v arabčine, čínštine, holandčine, angličtine, francúzštine, nemčine, gréčtine, taliančine, japončine, kórejčine, poľštine, portugalčine, španielčine a vietnamčine a sám rozozná, ktorým z nich hovoríte. Beží výhradne na vašom počítači, bez účtu alebo služby na pozadí. Stiahnutie s veľkosťou 430MB, plus približne 440MB na Intel Panther Lake, kde beží na NPU. Odstraňuje aj „ehm“ a falošné začiatky viet | Nič netreba nastavovať. Píše všetko naraz, keď skončíte, alebo priebežne počas hovorenia s _Setup > Dictation > Live_. Mená v okne, do ktorého diktujete, vyjdú správne, pretože počas hovorenia číta okno bez toho, aby čokoľvek ukladal alebo odosielal. Ďalšie mená a výrazy, ktoré kazí, uveďte v _Setup > Dictation > Words_, jedno na riadok. Počas počúvania sa hudba a videá pozastavia, v hornom paneli sa zobrazí ikona mikrofónu a pozdĺž spodného okraja okna nasleduje váš hlas žiara |
| [Hex](https://anoma.ly/hex/) | Beží na vašom počítači. Počas nastavenia si stiahne svoj model reči a beží ako používateľská služba `hex.service` | Jeho okno otvoríte z ikony v systémovej lište v hornom paneli alebo spustením `hex`, ak chcete zmeniť model a ďalšie nastavenia |

Spustite `omarchy default dictation`, ak chcete vidieť, ktorý je vybraný.

Pár vecí, ktoré treba vedieť o klávesoch:

- `Right Alt` spustí diktovanie aj pri použití spolu s iným modifikátorom, takže pri klávesových skratkách, ktoré potrebujú Alt, používajte `Left Alt`.
- Na rozloženiach klávesnice, kde je `Right Alt` AltGr, vrátane prípadov, keď je takéto rozloženie jedným z tých, na ktoré prepínate, ho na chvíľu podržte samostatne, ak chcete diktovať. AltGr stlačený spolu s iným klávesom stále napíše svoj znak.
- Výber Superwhisper vypne jeho vlastnú klávesovú skratku na podržanie a nastaví jeho vlastné prepínanie na `Ctrl + Alt + Space`, takže zostane oddelený od nahrávacích klávesov Omarchy. Superwhisper vyžaduje aspoň jednu vlastnú nahrávaciu klávesovú skratku a jeho klávesová skratka na zrušenie zostáva k dispozícii. V `~/.config/hypr/` netreba pre Superwhisper nič konfigurovať.
- Ak ste si diktovanie nastavili predtým, než sa `Alt + Space` stalo predvoleným, stále môžete mať `F9` na push-to-talk alebo `Super + Ctrl + X` na prepínanie diktovania. Panel agentov používa aj `Super + Ctrl + X`. Ak chcete tieto klávesy uvoľniť pre aplikácie a panel, odstráňte všetky staršie väzby diktovania v _Setup > Keyboard > Keybindings_.

Pre vlastné klávesové skratky a skripty použite `omarchy dictation start`, `omarchy dictation stop` a `omarchy dictation toggle`. Vybraný backend sa postará o nahrávanie a prepis.

### Pridanie ďalšieho backendu

Ďalšie backendy sa môžu integrovať bez zmien v Omarchy:

- Poskytnite spustiteľný súbor s názvom `omarchy-dictation-<backend>` v `PATH`, ktorý prijíma `start`, `stop` a `toggle` a vracia sa promptne, pri zlyhaní s nenulovým stavom. `stop` musí uspieť, keď je poskytovateľ nečinný alebo nedostupný.
- Poskytnite `omarchy-install-dictation-<backend>` na nastavenie; spustí ho `omarchy default dictation <backend>`. Nakonfiguruje poskytovateľa a po úspešnom nastavení zavolá `omarchy-dictation-use <backend>`, čím zastaví predchádzajúci backend a uloží výber.
- Názvy backendov používajú malé písmená, číslice a spojovníky.
- Pridajte položku ponuky pod `setup.dictation.engine` prostredníctvom rozšírenia ponuky Omarchy, ktorá zavolá daný selektor.
- Voliteľná integrácia s desktopom môže byť v `${XDG_CONFIG_HOME:-$HOME/.config}/<backend>/shortcuts.lua`.
