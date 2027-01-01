# Extrakcia textu a diktovanie

Dva spôsoby, ako získať text bez písania: vytiahnuť ho z čohokoľvek na obrazovke alebo ho jednoducho povedať.

### Extrakcia textu

Stlačte `Super + Ctrl + Print Screen` a vyberte oblasť na obrazovke na extrakciu textu. Tesseract, open source nástroj na OCR (rozpoznávanie textu), potom tento výber rýchlo prevedie na text a umiestni ho do schránky. Potom už len stlačíte `Super + V` a vložíte ho. Nájdete ho aj v ponuke Omarchy pod položkou _Spúšťač > Zachytávanie_, spolu so zvyškom [nástrojov na zachytávanie](14-screenshots-recording.md).

Veľmi sa to hodí, keď potrebujete získať adresy z pätičiek obrázkov alebo telefónne čísla vložené do nadpisov na webových stránkach.

![Oznámenie potvrdzujúce, že text z výberu bol skopírovaný do schránky](images/text-extraction.webp)

### Diktovanie

Podržte `Right Alt` a hovorte a nadiktovaný text sa zobrazí vo vybranom vstupnom poli. Alebo stlačte `Alt + Space`, čím diktovanie spustíte, a opätovným stlačením ho zastavíte.

Podporované sú dva backendy na diktovanie (programy, ktoré vykonávajú prepis) a s oboma fungujú rovnaké klávesové skratky. Jeden si vyberiete v ponuke Omarchy pod položkou _Nastavenie > Diktovanie > Engine_. Výber backendu ho v prípade potreby nainštaluje a nastaví ako predvolený na diktovanie.

| Backend | Ako funguje | Nastavenia |
| --- | --- | --- |
| [Superwhisper](https://superwhisper.com/) | Predvolený pri čerstvých inštaláciách vo všetkých ostatných jazykoch, kde ho prvé stlačenie `Alt + Space` nainštaluje (sťahovanie s veľkosťou 65MB). Používa cloudové spracovanie bez sťahovania offline modelov | Vlastné okno s nastaveniami, v ktorom si vyberiete cloudové alebo lokálne spracovanie. Aktualizuje ho príkaz `omarchy update` |
| [Omarchy](https://github.com/omacom/omarchy-dictation) | Predvolený pri čerstvých inštaláciách v arabčine, čínštine, holandčine, angličtine, francúzštine, nemčine, gréčtine, taliančine, japončine, kórejčine, poľštine, portugalčine, španielčine a vietnamčine a sám rozozná, ktorým z nich hovoríte. Beží výhradne na vašom počítači, bez účtu a bez služby na pozadí. Sťahovanie s veľkosťou 430MB a ďalších približne 440MB na Intel Panther Lake, kde beží na NPU. Odstraňuje aj „ehm“ a falošné začiatky | Netreba nič nastavovať. Text napíše naraz, keď prestanete hovoriť, alebo priebežne počas hovorenia pomocou _Nastavenie > Diktovanie > Naživo_. Mená v okne, do ktorého diktujete, vyjdú správne, pretože počas vášho hovorenia číta obsah okna bez toho, aby čokoľvek ukladal alebo odosielal. Ďalšie mená a výrazy, ktoré píše nesprávne, uveďte v časti _Nastavenie > Diktovanie > Slová_, vždy jeden na riadok. Kým počúva, hudba a videá sa pozastavia, v hornom paneli sa zobrazí ikona mikrofónu a pozdĺž spodnej časti okna sleduje váš hlas žiara |

Spustením príkazu `omarchy default dictation` zistíte, ktorý z nich je vybraný.

Pár vecí, ktoré by ste mali vedieť o klávesoch:

- `Right Alt` tiež spustí diktovanie, keď sa použije spolu s ďalším modifikátorom, preto na klávesové skratky, ktoré potrebujú Alt, používajte `Left Alt`.
- Na rozloženiach klávesnice, kde je `Right Alt` klávesom AltGr, vrátane prípadov, keď na takéto rozloženie prepnete, ho na chvíľu podržte samostatne, ak chcete diktovať. AltGr stlačený spolu s iným klávesom naďalej píše svoj znak.
- Výber nástroja Superwhisper zakáže jeho vlastnú skratku na podržanie a nastaví jeho vlastné prepínanie na `Ctrl + Alt + Space`, takže zostane oddelené od klávesov na nahrávanie v Omarchy. Superwhisper vyžaduje aspoň jednu vlastnú skratku na nahrávanie a jeho skratka na zrušenie zostáva k dispozícii. V adresári `~/.config/hypr/` nie je potrebná žiadna konfigurácia nástroja Superwhisper.
- Ak ste si diktovanie nastavili predtým, než sa `Alt + Space` stalo predvolenou skratkou, možno stále máte `F9` na diktovanie podržaním klávesu alebo `Super + Ctrl + X` na prepínanie diktovania. Panel agentov tiež používa `Super + Ctrl + X`. Ak chcete tieto klávesy uvoľniť pre aplikácie a panel, odstráňte všetky staršie väzby diktovania v časti _Nastavenie > Klávesnica > Klávesové skratky_.

Na vlastné klávesové skratky a skripty použite `omarchy dictation start`, `omarchy dictation stop` a `omarchy dictation toggle`. Vybraný backend zabezpečí nahrávanie a prepis.

### Pridanie ďalšieho backendu

Ďalšie backendy sa môžu integrovať bez zmien v Omarchy:

- Poskytnite spustiteľný súbor s názvom `omarchy-dictation-<backend>` v `PATH`, ktorý prijíma príkazy `start`, `stop` a `toggle`, rýchlo sa ukončí a pri zlyhaní vráti nenulový stav. Príkaz `stop` musí uspieť, aj keď je poskytovateľ nečinný alebo nedostupný.
- Poskytnite `omarchy-install-dictation-<backend>` na nastavenie; spustí ho príkaz `omarchy default dictation <backend>`. Nakonfiguruje poskytovateľa a po úspešnom nastavení zavolá `omarchy-dictation-use <backend>`, čo zastaví predchádzajúci backend a uloží výber.
- Názvy backendov používajú malé písmená, číslice a spojovníky.
- Pridajte položku ponuky pod `setup.dictation.engine` prostredníctvom rozšírenia ponuky Omarchy, ktorá bude volať tento nástroj na výber.
- Voliteľná integrácia s desktopom môže byť v súbore `${XDG_CONFIG_HOME:-$HOME/.config}/<backend>/shortcuts.lua`.
