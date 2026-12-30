# Extrahovanie textu a diktovanie

Dva spôsoby, ako získať text bez písania: vytiahnuť ho z čohokoľvek na obrazovke alebo ho vysloviť.

### Extrahovanie textu

Stlačte `Super + Ctrl + Print Screen` na výber oblasti na obrazovke na extrahovanie textu. Tesseract, nástroj OCR (rozpoznávania textu) s otvoreným zdrojovým kódom, potom tento výber rýchlo premení na text a umiestni ho do schránky. Potom stačí stlačiť `Super + V` na vloženie. Nachádza sa aj pod _Trigger > Capture_ v ponuke Omarchy, spolu s ostatnými [nástrojmi na zachytávanie](14-screenshots-recording.md).

To je veľmi užitočné pri získavaní adries z pätičiek obrázkov alebo telefónnych čísel vložených do nadpisov webových stránok.

![Upozornenie potvrdzujúce, že text z výberu bol skopírovaný do schránky](images/text-extraction.webp)

### Diktovanie

Podržte `Right Alt` a hovorte a nadiktovaný text sa zobrazí v zaostrenej vstupnej oblasti. Alebo stlačte `Alt + Space` na spustenie diktovania a znova na zastavenie.

Podporované sú štyri backendy diktovania (programy, ktoré vykonávajú prepis) a rovnaké klávesové skratky fungujú s každým z nich. Jeden si vyberiete cez _Setup > Dictation > Engine_ v ponuke Omarchy. Výber backendu ho v prípade potreby nainštaluje a nastaví ako predvolený pre diktovanie.

| Backend | Ako funguje | Nastavenia |
| --- | --- | --- |
| [Superwhisper](https://superwhisper.com/) | Predvolený pri čerstvých inštaláciách v každom inom jazyku, využíva cloudové spracovanie bez sťahovania offline modelov | Vlastné okno nastavení, kde si vyberiete cloudové alebo lokálne spracovanie. Udržiava sa v aktuálnom stave pomocou `omarchy update` |
| [Omarchy](https://github.com/omacom/omarchy-dictation) | Predvolený pri čerstvých inštaláciách v arabčine, čínštine, holandčine, angličtine, francúzštine, nemčine, gréčtine, taliančine, japončine, kórejčine, poľštine, portugalčine, španielčine a vietnamčine a sám rozozná, ktorým z nich hovoríte. Beží výhradne na vašom počítači, bez účtu alebo služby na pozadí. Stiahnutie s veľkosťou 430MB, plus približne 440MB na Intel Panther Lake, kde beží na NPU. Odstraňuje aj „um“ a falošné začiatky | Netreba nič nastavovať. Píše všetko naraz, keď skončíte, alebo počas hovorenia pomocou _Setup > Dictation > Live_. Názvy a termíny, ktoré rozoznáva nesprávne, uveďte v zozname pod _Setup > Dictation > Words_, jeden na riadok. Počas počúvania sa hudba a videá pozastavia, v hornom paneli sa zobrazí ikona mikrofónu a žiara sleduje váš hlas pozdĺž spodnej časti okna |
| [Voxtype](https://voxtype.io/) | Beží na vašom počítači. Načíta základný anglický model, ktorý zaberá 150MB | Model zmeníte pomocou `voxtype setup model` a ďalšie nastavenia v `~/.config/voxtype/config.toml` |
| [Hex](https://anoma.ly/hex/) | Beží na vašom počítači. Počas nastavenia si stiahne svoj model reči a beží ako používateľská služba `hex.service` | Otvorte jeho okno z ikony v zásobníku v hornom paneli alebo spustením `hex`, ak chcete zmeniť model a ďalšie nastavenia |

Spustite `omarchy default dictation`, aby ste zistili, ktorý je vybraný.

Pár vecí, ktoré treba vedieť o klávesoch:

- `Right Alt` tiež spustí diktovanie, keď sa použije spolu s iným modifikátorom, preto pre klávesové skratky, ktoré potrebujú Alt, používajte `Left Alt`.
- Pri rozloženiach klávesnice, kde `Right Alt` je AltGr, vrátane prípadov, keď je takéto rozloženie jedným z tých, na ktoré prepínate, ho na chvíľu podržte samostatne, aby ste mohli diktovať. AltGr stlačený spolu s iným klávesom stále napíše svoj znak.
- Výber Superwhisper vypne jeho vlastnú klávesovú skratku na podržanie a nastaví jeho vlastné prepínanie na `Ctrl + Alt + Space`, čím ho udrží oddelene od nahrávacích klávesov Omarchy. Superwhisper vyžaduje aspoň jednu vlastnú nahrávaciu klávesovú skratku a jeho klávesová skratka na zrušenie zostáva k dispozícii. V `~/.config/hypr/` nie je potrebná žiadna konfigurácia Superwhisper.
- Ak ste diktovanie nastavili predtým, než sa `Alt + Space` stalo predvoleným, stále môžete mať `F9` pre push-to-talk alebo `Super + Ctrl + X` na prepínanie diktovania. Panel agentov tiež používa `Super + Ctrl + X`. Ak chcete tieto klávesy uvoľniť pre aplikácie a panel, odstráňte všetky staršie väzby diktovania pod _Setup > Keyboard > Keybindings_.

Pre vlastné klávesové skratky a skripty použite `omarchy dictation start`, `omarchy dictation stop` a `omarchy dictation toggle`. Vybraný backend spracuje nahrávanie a prepis.

### Pridanie ďalšieho backendu

Ďalšie backendy sa môžu integrovať bez zmeny Omarchy:

- Poskytnite spustiteľný súbor s názvom `omarchy-dictation-<backend>` v `PATH`, ktorý prijíma `start`, `stop` a `toggle` a vracia sa okamžite, pri zlyhaní s nenulovým stavom. `stop` musí uspieť, keď je poskytovateľ nečinný alebo nedostupný.
- Poskytnite `omarchy-install-dictation-<backend>` na nastavenie; spustí ho `omarchy default dictation <backend>`. Nakonfiguruje poskytovateľa a po úspešnom nastavení zavolá `omarchy-dictation-use <backend>`, čo zastaví predchádzajúci backend a uloží výber.
- Názvy backendov používajú malé písmená, číslice a spojovníky.
- Pridajte položku ponuky pod `setup.dictation.engine` prostredníctvom rozšírenia ponuky Omarchy na vyvolanie tohto výberu.
- Voliteľná integrácia s desktopom môže byť v `${XDG_CONFIG_HOME:-$HOME/.config}/<backend>/shortcuts.lua`.
