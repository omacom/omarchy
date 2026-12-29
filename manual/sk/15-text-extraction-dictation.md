# Extrakcia textu a diktovanie

Dva spôsoby, ako získať text bez písania: vytiahnuť ho z čohokoľvek na obrazovke, alebo ho nadiktovať.

### Extrakcia textu

Stlačte `Super + Ctrl + Print Screen` a vyberte oblasť na obrazovke na extrakciu textu. Tesseract, open source OCR (rozpoznávanie textu) engine, potom rýchlo prevedie tento výber na text a umiestni ho do schránky. Potom už len stlačíte `Super + V` a vložíte ho. Nájdete ho aj v ponuke Omarchy v časti _Trigger > Capture_, spolu so zvyškom [nástrojov na snímanie](14-screenshots-recording.md).

Je to veľmi užitočné na získavanie adries z pätičiek obrázkov alebo telefónnych čísel vložených do nadpisov webových stránok.

![Oznámenie potvrdzujúce, že text z výberu bol skopírovaný do schránky](images/text-extraction.webp)

### Diktovanie

Podržte `Right Alt` a hovorte a nadiktovaný text sa zobrazí vo zvýraznenom vstupnom poli. Alebo stlačte `Alt + Space`, čím spustíte diktovanie, a opätovným stlačením ho zastavíte.

Podporované sú štyri backendy diktovania (programy, ktoré vykonávajú prepis) a rovnaké klávesové skratky fungujú so všetkými. Vyberte si jeden v ponuke Omarchy v časti _Setup > Defaults > Dictation_. Výber backendu ho v prípade potreby nainštaluje a nastaví ako predvolený pre diktovanie.

| Backend | Ako funguje | Nastavenia |
| --- | --- | --- |
| [Superwhisper](https://superwhisper.com/) | Predvolený pri nových inštaláciách vo všetkých ostatných jazykoch, využíva cloudové spracovanie bez sťahovania offline modelov | Vlastné okno nastavení, kde si vyberiete cloudové alebo lokálne spracovanie. Udržiava sa aktuálny pomocou `omarchy update` |
| [Omarchy](https://github.com/omacom/omarchy-dictation) | Predvolený pri nových inštaláciách v arabčine, čínštine, holandčine, angličtine, francúzštine, nemčine, gréčtine, taliančine, japončine, kórejčine, poľštine, portugalčine, španielčine a vietnamčine a sám rozpozná, ktorým z nich hovoríte. Beží výhradne na vašom počítači, bez účtu alebo služby na pozadí. Stiahnutie s veľkosťou 430MB, plus približne 440MB na Intel Panther Lake, kde beží na NPU. Odstraňuje aj výplnkové „ehm“ a falošné začiatky | Netreba nič nastavovať. Píše pri každej pauze počas hovorenia. Počas počúvania sa hudba a videá pozastavia, v hornom paneli sa zobrazí ikona mikrofónu a pozdĺž spodnej časti okna vás sleduje žiara podľa vášho hlasu |
| [Voxtype](https://voxtype.io/) | Beží na vašom počítači. Načíta základný anglický model, ktorý zaberá 150MB | Model zmeníte pomocou `voxtype setup model` a ďalšie nastavenia v `~/.config/voxtype/config.toml` |
| [Hex](https://anoma.ly/hex/) | Beží na vašom počítači. Počas nastavenia stiahne svoj rečový model a beží ako používateľská služba `hex.service` | Jeho okno otvoríte pomocou ikony v systémovej lište v hornom paneli alebo spustením príkazu `hex`, kde môžete zmeniť model a ďalšie nastavenia |

Spustite `omarchy default dictation`, aby ste zistili, ktorý je vybraný.

Pár vecí, ktoré treba vedieť o klávesoch:

- `Right Alt` spustí diktovanie aj pri použití spolu s iným modifikátorom, preto pre klávesové skratky, ktoré potrebujú Alt, používajte `Left Alt`.
- Na rozloženiach klávesnice, kde je `Right Alt` AltGr, vrátane prípadov, keď je takéto rozloženie jedno z tých, na ktoré prepínate, ho na diktovanie podržte samostatne na chvíľu. AltGr stlačený spolu s iným klávesom stále napíše príslušný znak.
- Výber Superwhisper vypne jeho vlastnú skratku na podržanie a nastaví jeho prepínač na `Ctrl + Alt + Space`, takže zostane oddelený od klávesov na nahrávanie v Omarchy. Superwhisper vyžaduje aspoň jednu vlastnú skratku na nahrávanie a jeho skratka na zrušenie zostáva dostupná. V `~/.config/hypr/` nie je potrebná žiadna konfigurácia Superwhisper.
- Ak ste si diktovanie nastavili predtým, než sa predvolenou stala skratka `Alt + Space`, možno stále máte `F9` pre push-to-talk alebo `Super + Ctrl + X` na prepínanie diktovania. Panel agentov tiež používa `Super + Ctrl + X`. Ak chcete tieto klávesy uvoľniť pre aplikácie a panel, odstráňte všetky staršie väzby diktovania v časti _Setup > Keyboard > Keybindings_.

Pre vlastné klávesové skratky a skripty použite `omarchy dictation start`, `omarchy dictation stop` a `omarchy dictation toggle`. Vybraný backend sa postará o nahrávanie a prepis.

### Pridanie ďalšieho backendu

Ďalšie backendy sa môžu integrovať bez zmeny Omarchy:

- Poskytnite spustiteľný súbor s názvom `omarchy-dictation-<backend>` na `PATH`, ktorý prijíma `start`, `stop` a `toggle` a okamžite sa ukončí, pri zlyhaní s nenulovým stavom. `stop` musí uspieť, keď je poskytovateľ nečinný alebo nedostupný.
- Poskytnite `omarchy-install-dictation-<backend>` na nastavenie; `omarchy default dictation <backend>` ho spustí. Nakonfiguruje poskytovateľa a po úspešnom nastavení zavolá `omarchy-dictation-use <backend>`, čím zastaví predchádzajúci backend a uloží výber.
- Názvy backendov používajú malé písmená, číslice a spojovníky.
- Pridajte položku do ponuky Defaults prostredníctvom rozšírenia ponuky Omarchy, ktorá zavolá daný selektor.
- Voliteľná integrácia s desktopom môže byť v `${XDG_CONFIG_HOME:-$HOME/.config}/<backend>/shortcuts.lua`.
