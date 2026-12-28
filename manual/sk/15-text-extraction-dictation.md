# Extrahovanie textu a diktovanie

Dva spôsoby, ako získať text bez písania: vytiahnuť ho z čohokoľvek na obrazovke alebo ho nadiktovať.

### Extrahovanie textu

Stlačte `Super + Ctrl + Print Screen` a vyberte oblasť na obrazovke na extrahovanie textu. Tesseract, open source OCR (nástroj na rozpoznávanie textu), potom tento výber rýchlo prevedie na text a umiestni ho do schránky. Potom už len stlačíte `Super + V` a text vložíte. Nájdete to aj pod _Spúšťač > Zachytávanie_ v menu Omarchy, spolu so zvyškom [nástrojov na zachytávanie](14-screenshots-recording.md).

Je to veľmi užitočné na získavanie adries z pätičiek obrázkov alebo telefónnych čísel vložených do nadpisov na webových stránkach.

![Oznámenie potvrdzujúce, že text z výberu bol skopírovaný do schránky](images/text-extraction.webp)

### Diktovanie

Podržte `Right Alt` a hovorte, a nadiktovaný text sa po pustení klávesu objaví v zameranej vstupnej oblasti. Alebo stlačte `Alt + Space` na spustenie diktovania a opätovným stlačením ho zastavíte.

Podporované sú štyri backendy diktovania (programy, ktoré vykonávajú prepis) a s každým z nich fungujú rovnaké klávesové skratky. Jeden si vyberiete cez _Nastavenie > Predvolené > Diktovanie_ v menu Omarchy. Výber backendu ho v prípade potreby nainštaluje a nastaví ako predvolený na diktovanie.

| Backend | Ako funguje | Nastavenia |
| --- | --- | --- |
| [Superwhisper](https://superwhisper.com/) | Predvolený pri čerstvých inštaláciách, používa cloudové spracovanie bez sťahovania offline modelov | Jeho vlastné okno nastavení, kde si vyberiete cloudové alebo lokálne spracovanie. Aktualizuje ho `omarchy update` |
| [Omarchy](https://github.com/omacom/omarchy-dictation) | Beží výhradne na vašom počítači, bez účtu alebo služby na pozadí. Stiahnutie s veľkosťou 430MB, plus približne 440MB na Intel Panther Lake, kde beží na NPU. Odstraňuje aj „hm“ a falošné začiatky | Netreba nič nastavovať. Počas počúvania sa v hornom paneli zobrazuje ikona mikrofónu a žiara sleduje váš hlas pozdĺž spodnej časti okna |
| [Voxtype](https://voxtype.io/) | Beží na vašom počítači. Načítava základný anglický model, ktorý zaberá 150MB | Model zmeníte pomocou `voxtype setup model` a ďalšie nastavenia v `~/.config/voxtype/config.toml` |
| [Hex](https://anoma.ly/hex/) | Beží na vašom počítači. Počas nastavenia si stiahne svoj model reči a beží ako používateľská služba `hex.service` | Jeho okno otvoríte z ikony v systémovej lište v hornom paneli alebo spustením `hex`, kde zmeníte model a ďalšie nastavenia |

Spustite `omarchy default dictation` a uvidíte, ktorý je vybraný.

Pár vecí, ktoré treba vedieť o klávesoch:

- `Right Alt` spustí diktovanie aj pri použití spolu s iným modifikátorom, preto na klávesové skratky, ktoré potrebujú Alt, používajte `Left Alt`.
- Na rozloženiach klávesnice, kde je `Right Alt` AltGr, vrátane prípadu, keď je také rozloženie jedným z tých, na ktoré prepínate, ho na chvíľu podržte samostatne, aby ste diktovali. AltGr stlačený spolu s iným klávesom stále napíše svoj znak.
- Výber Superwhisper vypne jeho vlastnú skratku na podržanie a nastaví jeho vlastné prepínanie na `Ctrl + Alt + Space`, čím ho udrží oddelené od klávesov na nahrávanie v Omarchy. Superwhisper vyžaduje aspoň jednu vlastnú skratku na nahrávanie a jeho skratka na zrušenie zostáva k dispozícii. V `~/.config/hypr/` nie je potrebná žiadna konfigurácia Superwhisper.
- Ak ste si diktovanie nastavili skôr, ako sa `Alt + Space` stalo predvoleným, stále môžete mať `F9` na funkciu push-to-talk alebo `Super + Ctrl + X` na prepínanie diktovania. Panel agentov tiež používa `Super + Ctrl + X`. Ak chcete tieto klávesy uvoľniť pre aplikácie a panel, odstráňte všetky staršie väzby diktovania pod _Nastavenie > Klávesnica > Klávesové skratky_.

Pre vlastné klávesové skratky a skripty použite `omarchy dictation start`, `omarchy dictation stop` a `omarchy dictation toggle`. Vybraný backend zabezpečí nahrávanie a prepis.

### Pridanie ďalšieho backendu

Ďalšie backendy sa môžu integrovať bez zmeny Omarchy:

- Poskytnite spustiteľný súbor s názvom `omarchy-dictation-<backend>` v `PATH`, ktorý prijíma `start`, `stop` a `toggle` a okamžite sa vráti, pri zlyhaní s nenulovým stavom. `stop` musí uspieť, keď je poskytovateľ nečinný alebo nedostupný.
- Poskytnite `omarchy-install-dictation-<backend>` na nastavenie; spustí ho `omarchy default dictation <backend>`. Nakonfiguruje poskytovateľa a po úspešnom nastavení zavolá `omarchy-dictation-use <backend>`, čo zastaví predchádzajúci backend a uloží výber.
- Názvy backendov používajú malé písmená, číslice a spojovníky.
- Pridajte položku menu Predvolené prostredníctvom rozšírenia menu Omarchy, ktorá zavolá tento výber.
- Voliteľná integrácia s desktopom môže byť umiestnená v `${XDG_CONFIG_HOME:-$HOME/.config}/<backend>/shortcuts.lua`.
