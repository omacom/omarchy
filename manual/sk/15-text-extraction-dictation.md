# Extrakcia textu a diktovanie

Dva spôsoby, ako získať text bez písania: vytiahnuť ho z čohokoľvek na obrazovke alebo ho nadiktovať.

### Extrakcia textu

Stlačte `Super + Ctrl + Print Screen`, čím vyberiete oblasť na obrazovke na extrakciu textu. Tesseract, open source OCR (rozpoznávanie textu) engine, potom rýchlo prevedie tento výber na text a vloží ho do schránky. Potom už len stlačíte `Super + V` a vložíte ho. Nájdete to aj v menu Omarchy pod _Spúšťač > Snímanie_, spolu so zvyškom [nástrojov na snímanie](14-screenshots-recording.md).

Je to veľmi užitočné pri získavaní adries z pätičiek na obrázkoch alebo telefónnych čísel vložených do nadpisov na webových stránkach.

![Oznámenie potvrdzujúce, že text z výberu bol skopírovaný do schránky](images/text-extraction.webp)

### Diktovanie

Podržte `Right Alt` a rozprávajte a nadiktovaný text sa po pustení zobrazí vo vybranom vstupnom poli. Alebo stlačte `Alt + Space`, čím spustíte diktovanie, a opätovným stlačením ho zastavíte.

Podporované sú štyri backendy diktovania (programy, ktoré vykonávajú prepis) a s každým z nich fungujú rovnaké klávesové skratky. Jeden si vyberiete v menu Omarchy cez _Nastavenie > Predvolené > Diktovanie_. Výber backendu ho v prípade potreby nainštaluje a nastaví ako predvolený na diktovanie.

| Backend | Ako funguje | Nastavenia |
| --- | --- | --- |
| [Superwhisper](https://superwhisper.com/) | Predvolený pri nových inštaláciách vo všetkých ostatných jazykoch, používa cloudové spracovanie bez sťahovania offline modelov | Jeho vlastné okno nastavení, v ktorom si vyberiete cloudové alebo lokálne spracovanie. Aktualizuje sa cez `omarchy update` |
| [Omarchy](https://github.com/omacom/omarchy-dictation) | Predvolený pri nových inštaláciách v arabčine, čínštine, holandčine, angličtine, francúzštine, nemčine, gréčtine, taliančine, japončine, kórejčine, poľštine, portugalčine, španielčine a vietnamčine a sám rozpozná, ktorým z nich hovoríte. Beží výhradne na vašom počítači, bez účtu alebo služby bežiacej na pozadí. Stiahnutie s veľkosťou 430MB a ďalších približne 440MB na Intel Panther Lake, kde beží na NPU. Odstraňuje aj „ehm“ a falošné začiatky | Nie je potrebné nič nastavovať. Kým počúva, pozastaví sa hudba a videá, v hornom paneli sa zobrazí ikona mikrofónu a pozdĺž spodnej časti okna sleduje váš hlas žiara |
| [Voxtype](https://voxtype.io/) | Beží na vašom počítači. Načítava základný anglický model, ktorý zaberá 150MB | Model zmeníte pomocou `voxtype setup model` a ďalšie nastavenia v `~/.config/voxtype/config.toml` |
| [Hex](https://anoma.ly/hex/) | Beží na vašom počítači. Počas nastavovania si stiahne svoj model reči a beží ako používateľská služba `hex.service` | Jeho okno otvoríte pomocou ikony v systémovej lište v hornom paneli alebo spustením `hex`, čím zmeníte model a ďalšie nastavenia |

Spustením `omarchy default dictation` zistíte, ktorý je vybraný.

Niekoľko vecí, ktoré treba vedieť o klávesoch:

- `Right Alt` spustí diktovanie aj vtedy, keď sa použije spolu s ďalším modifikátorom, preto na klávesové skratky, ktoré potrebujú Alt, používajte `Left Alt`.
- V rozloženiach klávesnice, v ktorých je `Right Alt` AltGr, vrátane prípadov, keď je takéto rozloženie jedným z tých, na ktoré prepínate, ho pri diktovaní na chvíľu podržte samostatne. AltGr stlačený spolu s iným klávesom stále napíše svoj znak.
- Výber Superwhisper vypne jeho vlastnú klávesovú skratku na podržanie a nastaví jeho vlastné prepínanie na `Ctrl + Alt + Space`, čím ho udrží oddelené od klávesov Omarchy na nahrávanie. Superwhisper vyžaduje aspoň jednu vlastnú klávesovú skratku na nahrávanie a jeho klávesová skratka na zrušenie zostáva k dispozícii. V `~/.config/hypr/` nie je potrebná žiadna konfigurácia Superwhisper.
- Ak ste si diktovanie nastavili skôr, ako sa `Alt + Space` stalo predvolenou možnosťou, stále môžete mať `F9` na push-to-talk alebo `Super + Ctrl + X` na prepínanie diktovania. Panel agentov používa aj `Super + Ctrl + X`. Ak chcete tieto klávesy uvoľniť pre aplikácie a panel, odstráňte všetky staršie väzby diktovania v časti _Nastavenie > Klávesnica > Klávesové skratky_.

Na vlastné klávesové skratky a skripty používajte `omarchy dictation start`, `omarchy dictation stop` a `omarchy dictation toggle`. Vybraný backend sa postará o nahrávanie a prepis.

### Pridanie ďalšieho backendu

Ďalšie backendy sa môžu integrovať bez zmeny Omarchy:

- Poskytnite spustiteľný súbor s názvom `omarchy-dictation-<backend>` v `PATH`, ktorý prijíma `start`, `stop` a `toggle` a bezodkladne sa vracia, pričom pri zlyhaní vracia nenulový stav. `stop` musí uspieť, keď je poskytovateľ nečinný alebo nedostupný.
- Poskytnite `omarchy-install-dictation-<backend>` na nastavenie; spúšťa ho `omarchy default dictation <backend>`. Nakonfiguruje poskytovateľa a po úspešnom nastavení zavolá `omarchy-dictation-use <backend>`, čím zastaví predchádzajúci backend a uloží výber.
- Názvy backendov používajú malé písmená, číslice a pomlčky.
- Pridajte položku ponuky Predvolené prostredníctvom rozšírenia menu Omarchy, ktorá zavolá tento selektor.
- Voliteľná integrácia pracovnej plochy môže byť v `${XDG_CONFIG_HOME:-$HOME/.config}/<backend>/shortcuts.lua`.
