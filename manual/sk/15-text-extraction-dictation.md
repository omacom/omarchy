# Extrakcia textu a diktovanie

Dva spôsoby, ako získať text bez písania: vytiahnuť ho z čohokoľvek na obrazovke alebo ho povedať nahlas.

### Extrakcia textu

Stlačte `Super + Ctrl + Print Screen` a vyberte oblasť na obrazovke na extrakciu textu. Tesseract, open source nástroj OCR (rozpoznávanie textu), potom tento výber rýchlo premení na text a umiestni ho do schránky. Potom už len stlačíte `Super + V` a vložíte ho. Nájdete to aj v _Trigger > Capture_ v ponuke Omarchy, spolu so zvyškom [nástrojov na zachytávanie](14-screenshots-recording.md).

Veľmi to pomôže pri získavaní adries z pätičiek obrázkov alebo telefónnych čísel zakomponovaných v titulkoch webových stránok.

![Oznámenie potvrdzujúce, že text z výberu bol skopírovaný do schránky](images/text-extraction.webp)

### Diktovanie

Podržte `Right Alt` a hovorte, a nadiktovaný text sa objaví vo zameranom vstupnom poli, keď kláves pustíte. Alebo stlačte `Alt + Space` na spustenie diktovania a ďalším stlačením ho zastavíte.

Podporované sú štyri backendy diktovania (programy, ktoré robia prepis) a s každým z nich fungujú rovnaké klávesové skratky. Jeden si vyberiete cez _Setup > Defaults > Dictation_ v ponuke Omarchy. Výber backendu ho v prípade potreby nainštaluje a nastaví ako predvolený pre diktovanie.

| Backend | Ako funguje | Nastavenia |
| --- | --- | --- |
| [Superwhisper](https://superwhisper.com/) | Predvolený pri čerstvých inštaláciách, využíva cloudové spracovanie bez sťahovania offline modelov | Vlastné okno nastavení, kde si vyberiete cloudové alebo lokálne spracovanie. Aktualizuje ho `omarchy update` |
| [Omarchy](https://github.com/omacom/omarchy-dictation) | Beží výhradne na vašom počítači, bez účtu a bez služby na pozadí. Stiahnutie má 420MB. Odstraňuje aj výplnkové „um“ a falošné začiatky, len v angličtine | Netreba nič nastavovať. Kým počúva, v hornom paneli sa zobrazuje ikona mikrofónu |
| [Voxtype](https://voxtype.io/) | Beží na vašom počítači. Načíta základný anglický model, ktorý zaberá 150MB | Model zmeníte príkazom `voxtype setup model` a ďalšie nastavenia nájdete v `~/.config/voxtype/config.toml` |
| [Hex](https://anoma.ly/hex/) | Beží na vašom počítači. Počas nastavenia si stiahne svoj model reči a beží ako používateľská služba `hex.service` | Jeho okno otvoríte z ikony v systémovej lište v hornom paneli alebo spustením príkazu `hex`, kde zmeníte model a ďalšie nastavenia |

Spustením `omarchy default dictation` zistíte, ktorý backend je vybraný.

Pár vecí, ktoré treba vedieť o klávesoch:

- `Right Alt` spustí diktovanie aj pri použití spolu s iným modifikátorom, preto pre klávesové skratky, ktoré potrebujú Alt, používajte `Left Alt`.
- Na rozloženiach klávesnice, kde je `Right Alt` AltGr, vrátane prípadov, keď je takéto rozloženie jedným z tých, na ktoré prepínate, ho na diktovanie na chvíľu podržte samostatne. AltGr stlačený spolu s iným klávesom stále napíše svoj znak.
- Výber Superwhisper vypne jeho vlastnú skratku na podržanie a nastaví jeho vlastné prepínanie na `Ctrl + Alt + Space`, takže zostane oddelené od klávesov na nahrávanie v Omarchy. Superwhisper vyžaduje aspoň jednu vlastnú skratku na nahrávanie a jeho skratka na zrušenie zostáva dostupná. V `~/.config/hypr/` nie je potrebná žiadna konfigurácia Superwhisper.
- Ak ste si diktovanie nastavili skôr, ako sa `Alt + Space` stalo predvoleným, stále môžete mať `F9` na push-to-talk alebo `Super + Ctrl + X` na prepínanie diktovania. Panel agentov používa aj `Super + Ctrl + X`. Ak chcete tieto klávesy uvoľniť pre aplikácie a panel, odstráňte všetky staršie väzby diktovania v _Setup > Keyboard > Keybindings_.

Pre vlastné klávesové skratky a skripty použite `omarchy dictation start`, `omarchy dictation stop` a `omarchy dictation toggle`. Vybraný backend sa postará o nahrávanie a prepis.

### Pridanie ďalšieho backendu

Ďalšie backendy sa môžu integrovať bez zmien v Omarchy:

- Poskytnite spustiteľný súbor s názvom `omarchy-dictation-<backend>` v `PATH`, ktorý prijíma `start`, `stop` a `toggle` a vracia sa promptne, pri zlyhaní s nenulovým stavom. `stop` musí uspieť, keď je poskytovateľ nečinný alebo nedostupný.
- Poskytnite `omarchy-install-dictation-<backend>` na nastavenie; spustí ho `omarchy default dictation <backend>`. Nakonfiguruje poskytovateľa a po úspešnom nastavení zavolá `omarchy-dictation-use <backend>`, čo zastaví predchádzajúci backend a uloží výber.
- Názvy backendov používajú malé písmená, číslice a spojovníky.
- Pridajte položku do ponuky Defaults cez rozšírenie ponuky Omarchy, ktorá zavolá daný selektor.
- Voliteľná integrácia s desktopom môže byť v `${XDG_CONFIG_HOME:-$HOME/.config}/<backend>/shortcuts.lua`.
