# Extrakcia textu a diktovanie

Dva spôsoby, ako získať text bez písania: vytiahnuť ho z čohokoľvek na obrazovke alebo ho nadiktovať.

### Extrakcia textu

Stlačte `Super + Ctrl + Print Screen` a vyberte oblasť na obrazovke na extrakciu textu. Tesseract, open source nástroj OCR (rozpoznávanie textu), potom tento výber rýchlo prevedie na text a umiestni ho do schránky. Potom stačí stlačiť `Super + V` na vloženie. Nachádza sa aj v časti _Trigger > Capture_ v ponuke Omarchy, spolu so zvyškom [nástrojov na zachytávanie](14-screenshots-recording.md).

To je veľmi užitočné pri získavaní adries z pätičiek obrázkov alebo telefónnych čísel vložených do nadpisov webových stránok.

![Oznámenie potvrdzujúce, že text z výberu bol skopírovaný do schránky](images/text-extraction.webp)

### Diktovanie

Podržte `Right Alt` a hovorte a nadiktovaný text sa zobrazí v zameranej vstupnej oblasti. Alebo stlačte `Alt + Space` na spustenie diktovania a znova na jeho zastavenie.

Podporované sú štyri backendy diktovania (programy, ktoré vykonávajú prepis) a rovnaké klávesové skratky fungujú s každým z nich. Jeden si vyberiete cez _Setup > Defaults > Dictation_ v ponuke Omarchy. Výber backendu ho v prípade potreby nainštaluje a nastaví ako predvolený pre diktovanie.

| Backend | Ako funguje | Nastavenia |
| --- | --- | --- |
| [Superwhisper](https://superwhisper.com/) | Predvolený pri čerstvých inštaláciách vo všetkých ostatných jazykoch, využíva cloudové spracovanie bez sťahovania offline modelov | Vlastné okno nastavení, v ktorom si vyberiete cloudové alebo lokálne spracovanie. Aktuálnym ho udržiava `omarchy update` |
| [Omarchy](https://github.com/omacom/omarchy-dictation) | Predvolený pri čerstvých inštaláciách v arabčine, čínštine, holandčine, angličtine, francúzštine, nemčine, gréčtine, taliančine, japončine, kórejčine, poľštine, portugalčine, španielčine a vietnamčine a sám rozpozná, ktorým z nich hovoríte. Beží výhradne na vašom počítači, bez účtu alebo služby na pozadí. Stiahnutie s veľkosťou 430MB, plus približne 440MB na Intel Panther Lake, kde beží na NPU. Odstraňuje aj „hm“ a falošné začiatky viet | Nie je potrebné nič nastavovať. Píše všetko naraz, keď skončíte, alebo priebežne počas hovorenia pomocou `omarchy dictation live on`. Počas počúvania sa hudba a videá pozastavia, v hornom paneli sa zobrazí ikona mikrofónu a pozdĺž spodného okraja okna nasleduje váš hlas žiara |
| [Voxtype](https://voxtype.io/) | Beží na vašom počítači. Načíta základný anglický model, ktorý zaberá 150MB | Model zmeníte pomocou `voxtype setup model` a ďalšie nastavenia v `~/.config/voxtype/config.toml` |
| [Hex](https://anoma.ly/hex/) | Beží na vašom počítači. Počas nastavenia si stiahne svoj rečový model a beží ako používateľská služba `hex.service` | Jeho okno otvoríte z ikony v systémovej lište v hornom paneli alebo spustením `hex`, kde môžete zmeniť model a ďalšie nastavenia |

Spustite `omarchy default dictation` a uvidíte, ktorý je vybraný.

Pár vecí, ktoré by ste mali vedieť o klávesoch:

- `Right Alt` spustí diktovanie aj pri použití spolu s iným modifikátorom, preto pre klávesové skratky, ktoré potrebujú Alt, používajte `Left Alt`.
- Na rozloženiach klávesnice, kde je `Right Alt` AltGr, vrátane prípadov, keď je takéto rozloženie jedným z tých, na ktoré prepínate, ho na diktovanie na chvíľu podržte samostatne. AltGr stlačený spolu s iným klávesom stále napíše svoj znak.
- Výber Superwhisper vypne jeho vlastnú skratku na podržanie a nastaví jeho vlastné prepínanie na `Ctrl + Alt + Space`, čím ho udrží oddelený od klávesov Omarchy na nahrávanie. Superwhisper vyžaduje aspoň jednu vlastnú skratku na nahrávanie a jeho skratka na zrušenie zostáva dostupná. V `~/.config/hypr/` nie je potrebná žiadna konfigurácia Superwhisper.
- Ak ste si diktovanie nastavili predtým, než sa `Alt + Space` stalo predvoleným, stále môžete mať `F9` na push-to-talk alebo `Super + Ctrl + X` na prepínanie diktovania. Panel agentov tiež používa `Super + Ctrl + X`. Ak chcete tieto klávesy uvoľniť pre aplikácie a panel, odstráňte všetky staršie väzby diktovania v časti _Setup > Keyboard > Keybindings_.

Pre vlastné klávesové skratky a skripty používajte `omarchy dictation start`, `omarchy dictation stop` a `omarchy dictation toggle`. Vybraný backend sa postará o nahrávanie a prepis.

### Pridanie ďalšieho backendu

Ďalšie backendy sa môžu integrovať bez zmien v Omarchy:

- Poskytnite spustiteľný súbor s názvom `omarchy-dictation-<backend>` v `PATH`, ktorý prijíma `start`, `stop` a `toggle` a okamžite sa vráti, pri zlyhaní s nenulovým stavom. `stop` musí uspieť, keď je poskytovateľ nečinný alebo nedostupný.
- Poskytnite `omarchy-install-dictation-<backend>` na nastavenie; spustí ho `omarchy default dictation <backend>`. Nakonfiguruje poskytovateľa a po úspešnom nastavení zavolá `omarchy-dictation-use <backend>`, čím zastaví predchádzajúci backend a uloží výber.
- Názvy backendov používajú malé písmená, číslice a spojovníky.
- Pridajte položku do ponuky Defaults prostredníctvom rozšírenia ponuky Omarchy, ktorá zavolá daný selektor.
- Voliteľná integrácia s desktopom môže byť v `${XDG_CONFIG_HOME:-$HOME/.config}/<backend>/shortcuts.lua`.
