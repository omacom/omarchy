# Extrakcia textu a diktovanie

Dva spôsoby, ako získať text bez písania: vytiahnuť ho z čohokoľvek na obrazovke alebo ho vysloviť.

### Extrakcia textu

Stlačte `Super + Ctrl + Print Screen`, ak chcete vybrať oblasť na obrazovke na extrakciu textu. Tesseract, open source OCR (rozpoznávanie textu) nástroj, potom tento výber rýchlo prevedie na text a umiestni ho do schránky. Potom už len stlačíte `Super + V` na vloženie. Nachádza sa tiež v časti _Trigger > Capture_ v ponuke Omarchy spolu so zvyškom [nástrojov na zachytávanie](14-screenshots-recording.md).

Je to veľmi užitočné na získavanie adries z pätičiek obrázkov alebo telefónnych čísel vložených do nadpisov na webových stránkach.

![Oznámenie potvrdzujúce, že text z výberu bol skopírovaný do schránky](images/text-extraction.webp)

### Diktovanie

Podržte `Right Alt` a hovorte a nadiktovaný text sa zobrazí v zameranej vstupnej oblasti, keď kláves pustíte. Alebo stlačte `Alt + Space`, ak chcete začať diktovať, a znova, ak chcete skončiť.

Podporované sú štyri backendy diktovania (programy, ktoré vykonávajú prepis) a s každým z nich fungujú rovnaké klávesové skratky. Jeden si vyberiete v časti _Setup > Defaults > Dictation_ v ponuke Omarchy. Výber backendu ho v prípade potreby nainštaluje a nastaví ako predvolený na diktovanie.

| Backend | Ako funguje | Nastavenia |
| --- | --- | --- |
| [Superwhisper](https://superwhisper.com/) | Predvolený pri čerstvých inštaláciách, používa cloudové spracovanie bez sťahovania offline modelov | Jeho vlastné okno nastavení, v ktorom si vyberiete cloudové alebo lokálne spracovanie. Aktualizuje ho `omarchy update` |
| [Omarchy](https://github.com/omacom/omarchy-dictation) | Beží výhradne vo vašom počítači, bez účtu alebo služby na pozadí. Stiahnutie s veľkosťou 430MB plus približne 440MB na Intel Panther Lake, kde beží na NPU. Odstraňuje aj „um“ a falošné začiatky | Nie je potrebné nič nastavovať. Počas počúvania sa hudba a videá pozastavia, v hornom paneli sa zobrazí ikona mikrofónu a pozdĺž spodnej časti okna sa za vaším hlasom pohybuje žiara |
| [Voxtype](https://voxtype.io/) | Beží vo vašom počítači. Načíta základný anglický model, ktorý zaberá 150MB | Model zmeníte pomocou `voxtype setup model` a ďalšie nastavenia nájdete v `~/.config/voxtype/config.toml` |
| [Hex](https://anoma.ly/hex/) | Beží vo vašom počítači. Počas nastavenia stiahne svoj rečový model a beží ako používateľská služba `hex.service` | Jeho okno otvoríte z ikony v systémovej lište v hornom paneli alebo spustením `hex`, ak chcete zmeniť model a ďalšie nastavenia |

Spustite `omarchy default dictation`, ak chcete zistiť, ktorý je vybraný.

Niekoľko vecí, ktoré treba vedieť o klávesoch:

- `Right Alt` spustí diktovanie aj pri použití spolu s ďalším modifikátorom, preto na klávesové skratky, ktoré vyžadujú Alt, používajte `Left Alt`.
- Pri rozloženiach klávesnice, kde je `Right Alt` klávesom AltGr, vrátane prípadov, keď je takéto rozloženie jedným z tých, na ktoré prepínate, ho na chvíľu podržte samostatne, ak chcete diktovať. AltGr stlačený spolu s iným klávesom stále napíše príslušný znak.
- Výber Superwhisper zakáže jeho vlastnú klávesovú skratku na podržanie a nastaví jeho vlastné prepínanie na `Ctrl + Alt + Space`, čím ho udrží oddelene od klávesov Omarchy na nahrávanie. Superwhisper vyžaduje aspoň jednu vlastnú klávesovú skratku na nahrávanie a jeho klávesová skratka na zrušenie zostáva dostupná. V `~/.config/hypr/` nie je potrebná žiadna konfigurácia Superwhisper.
- Ak ste si diktovanie nastavili predtým, než sa predvolenou možnosťou stalo `Alt + Space`, možno stále máte `F9` na push-to-talk alebo `Super + Ctrl + X` na prepínanie diktovania. Panel agentov tiež používa `Super + Ctrl + X`. Ak chcete tieto klávesy uvoľniť pre aplikácie a panel, odstráňte všetky staršie väzby diktovania v časti _Setup > Keyboard > Keybindings_.

Na vlastné klávesové skratky a skripty použite `omarchy dictation start`, `omarchy dictation stop` a `omarchy dictation toggle`. Vybraný backend zabezpečí nahrávanie a prepis.

### Pridanie ďalšieho backendu

Ďalšie backendy sa môžu integrovať bez zmien v Omarchy:

- Poskytnite spustiteľný súbor s názvom `omarchy-dictation-<backend>` v `PATH`, ktorý prijíma `start`, `stop` a `toggle`, promptne sa vracia a pri zlyhaní vracia nenulový stav. `stop` musí uspieť, keď je poskytovateľ nečinný alebo nedostupný.
- Poskytnite `omarchy-install-dictation-<backend>` na nastavenie; `omarchy default dictation <backend>` ho spustí. Nakonfiguruje poskytovateľa a po úspešnom nastavení zavolá `omarchy-dictation-use <backend>`, čím zastaví predchádzajúci backend a uloží výber.
- Názvy backendov používajú malé písmená, číslice a spojovníky.
- Pridajte položku do ponuky Defaults prostredníctvom rozšírenia ponuky Omarchy, ktoré zavolá daný nástroj na výber.
- Voliteľná integrácia s desktopom môže byť v `${XDG_CONFIG_HOME:-$HOME/.config}/<backend>/shortcuts.lua`.
