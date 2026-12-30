# Extrakcia textu a diktovanie

Dva spôsoby, ako získať text bez písania: vytiahnuť ho z čohokoľvek na obrazovke alebo ho vysloviť.

### Extrakcia textu

Stlačte `Super + Ctrl + Print Screen` a vyberte oblasť na obrazovke na extrakciu textu. Tesseract, open source nástroj OCR (rozpoznávanie textu), potom tento výber rýchlo prevedie na text a umiestni ho do schránky. Potom už len stlačíte `Super + V` a text vložíte. Nájdete to aj v menu Omarchy pod _Spustiť > Zachytiť_, spolu so zvyškom [nástrojov na zachytávanie](14-screenshots-recording.md).

Je to veľmi užitočné na získavanie adries z pätičiek obrázkov alebo telefónnych čísel vložených do nadpisov na webových stránkach.

![Upozornenie potvrdzujúce, že text z výberu bol skopírovaný do schránky](images/text-extraction.webp)

### Diktovanie

Podržte `Right Alt` a hovorte a nadiktovaný text sa objaví vo vybratom vstupnom poli. Alebo stlačte `Alt + Space` na spustenie diktovania a opätovným stlačením ho zastavíte.

Podporované sú štyri backendy diktovania (programy, ktoré vykonávajú prepis) a s každým z nich fungujú rovnaké klávesové skratky. Jeden si vyberiete v menu Omarchy cez _Nastavenie > Predvolené > Diktovanie_. Výber backendu ho v prípade potreby nainštaluje a nastaví ako predvolený pre diktovanie.

| Backend | Ako funguje | Nastavenia |
| --- | --- | --- |
| [Superwhisper](https://superwhisper.com/) | Predvolený pri nových inštaláciách vo všetkých ostatných jazykoch, používa cloudové spracovanie bez sťahovania offline modelov | Vlastné okno nastavení, v ktorom si vyberiete cloudové alebo lokálne spracovanie. Udržiava ho aktuálny príkaz `omarchy update` |
| [Omarchy](https://github.com/omacom/omarchy-dictation) | Predvolený pri nových inštaláciách v arabčine, čínštine, holandčine, angličtine, francúzštine, nemčine, gréčtine, taliančine, japončine, kórejčine, poľštine, portugalčine, španielčine a vietnamčine a sám rozpozná, ktorým z týchto jazykov hovoríte. Beží výhradne na vašom počítači, bez účtu a bez služby na pozadí. Na stiahnutie má 430MB a na Intel Panther Lake ďalších približne 440MB, kde beží na NPU. Odstraňuje aj „ehm“ a falošné začiatky | Nie je čo nastavovať. Píše počas toho, ako hovoríte, alebo všetko naraz, keď skončíte príkazom `omarchy dictation live off`. Počas počúvania sa hudba a videá pozastavia, v hornom paneli sa zobrazí ikona mikrofónu a pozdĺž spodnej časti okna sa za vaším hlasom pohybuje žiara |
| [Voxtype](https://voxtype.io/) | Beží na vašom počítači. Načíta základný anglický model, ktorý zaberá 150MB | Model zmeníte príkazom `voxtype setup model` a ďalšie nastavenia v súbore `~/.config/voxtype/config.toml` |
| [Hex](https://anoma.ly/hex/) | Beží na vašom počítači. Počas nastavenia stiahne svoj model reči a beží ako používateľská služba `hex.service` | Jeho okno otvoríte z ikony v zásobníku v hornom paneli alebo spustením príkazu `hex`, kde zmeníte model a ďalšie nastavenia |

Spustite `omarchy default dictation` a uvidíte, ktorý je vybratý.

Pár vecí, ktoré by ste mali vedieť o klávesoch:

- `Right Alt` spustí diktovanie aj pri použití spolu s iným modifikátorom, takže pre klávesové skratky, ktoré potrebujú Alt, používajte `Left Alt`.
- Pri rozloženiach klávesnice, kde je `Right Alt` AltGr, vrátane prípadov, keď je takéto rozloženie jedným z tých, na ktoré prepínate, ho na diktovanie chvíľu podržte samostatne. AltGr stlačený spolu s iným klávesom stále napíše príslušný znak.
- Výber Superwhisper vypne jeho vlastnú skratku na podržanie a nastaví jeho vlastné prepínanie na `Ctrl + Alt + Space`, takže zostane oddelené od klávesov na nahrávanie v Omarchy. Superwhisper vyžaduje aspoň jednu vlastnú skratku na nahrávanie a jeho skratka na zrušenie zostáva k dispozícii. V `~/.config/hypr/` nie je potrebná žiadna konfigurácia Superwhisper.
- Ak ste diktovanie nastavili predtým, než sa z `Alt + Space` stala predvolená skratka, možno stále máte `F9` na diktovanie podržaním klávesu alebo `Super + Ctrl + X` na prepínanie diktovania. Panel agentov používa tiež `Super + Ctrl + X`. Ak chcete tieto klávesy uvoľniť pre aplikácie a panel, odstráňte všetky staršie väzby diktovania v _Nastavenie > Klávesnica > Klávesové skratky_.

Pre vlastné klávesové skratky a skripty použite `omarchy dictation start`, `omarchy dictation stop` a `omarchy dictation toggle`. Vybratý backend sa postará o nahrávanie a prepis.

### Pridanie ďalšieho backendu

Ďalšie backendy sa môžu integrovať bez úprav Omarchy:

- Poskytnite spustiteľný súbor s názvom `omarchy-dictation-<backend>` v `PATH`, ktorý prijíma `start`, `stop` a `toggle`, promptne sa vracia a pri zlyhaní vráti nenulový stav. `stop` musí uspieť, keď je poskytovateľ nečinný alebo nedostupný.
- Poskytnite `omarchy-install-dictation-<backend>` na nastavenie; spustí ho `omarchy default dictation <backend>`. Nakonfiguruje poskytovateľa a po úspešnom nastavení zavolá `omarchy-dictation-use <backend>`, čo zastaví predchádzajúci backend a uloží výber.
- Názvy backendov používajú malé písmená, číslice a spojovníky.
- Pridajte položku menu Predvolené prostredníctvom rozšírenia menu Omarchy, ktorá zavolá daný výber.
- Voliteľná integrácia pracovnej plochy môže byť v `${XDG_CONFIG_HOME:-$HOME/.config}/<backend>/shortcuts.lua`.
