# Extrakcia textu a diktovanie

Dva spôsoby, ako získať text bez písania: vytiahnuť ho z čohokoľvek na obrazovke alebo ho nadiktovať.

### Extrakcia textu

Stlačte `Super + Ctrl + Print Screen` a vyberte oblasť na obrazovke na extrakciu textu. Tesseract, open source OCR (rozpoznávanie textu) nástroj, potom túto vybranú oblasť rýchlo prevedie na text a umiestni ho do schránky. Potom už len stlačíte `Super + V` na vloženie. Nachádza sa aj v ponuke Omarchy pod _Trigger > Capture_ spolu so zvyškom [nástrojov na zachytávanie](14-screenshots-recording.md).

Veľmi sa to hodí na získavanie adries z pätičiek obrázkov alebo telefónnych čísel vložených do nadpisov na webových stránkach.

![Oznámenie potvrdzujúce, že text z výberu bol skopírovaný do schránky](images/text-extraction.webp)

### Diktovanie

Podržte `Right Alt` a hovorte a nadiktovaný text sa po pustení klávesu zobrazí v zameranom vstupnom poli. Alebo stlačte `Alt + Space` na spustenie diktovania a opätovným stlačením ho zastavíte.

Podporované sú tri backendy diktovania (programy, ktoré robia prepis) a s každým z nich fungujú rovnaké klávesové skratky. Jeden si vyberte cez _Setup > Defaults > Dictation_ v ponuke Omarchy. Výber backendu ho v prípade potreby nainštaluje a nastaví ako predvolený pre diktovanie.

| Backend | Ako funguje | Nastavenia |
| --- | --- | --- |
| [Superwhisper](https://superwhisper.com/) | Predvolený pri nových inštaláciách, využíva cloudové spracovanie bez sťahovania offline modelov | Vlastné okno nastavení, kde si vyberiete cloudové alebo lokálne spracovanie. Aktualizuje sa pomocou `omarchy update` |
| [Voxtype](https://voxtype.io/) | Beží na vašom počítači. Načíta základný anglický model, ktorý zaberá 150MB | Model zmeníte pomocou `voxtype setup model` a ďalšie nastavenia v `~/.config/voxtype/config.toml` |
| [Hex](https://anoma.ly/hex/) | Beží na vašom počítači. Počas nastavenia si stiahne svoj rečový model a beží ako používateľská služba `hex.service` | Jeho okno otvoríte z ikony v systémovej lište na hornom paneli alebo spustením `hex`, kde zmeníte model a ďalšie nastavenia |

Spustite `omarchy default dictation`, aby ste zistili, ktorý je vybraný.

Niekoľko vecí, ktoré treba vedieť o klávesoch:

- `Right Alt` spustí diktovanie aj pri použití spolu s iným modifikátorom, takže pre klávesové skratky, ktoré potrebujú Alt, používajte `Left Alt`.
- Na rozloženiach klávesnice, kde je `Right Alt` AltGr, vrátane prípadov, keď je takéto rozloženie jedným z tých, na ktoré prepínate, ho na chvíľu podržte samostatne, aby ste mohli diktovať. AltGr stlačený spolu s iným klávesom stále napíše svoj znak.
- Výber Superwhisper vypne jeho vlastnú skratku na podržanie a nastaví jeho vlastné prepínanie na `Ctrl + Alt + Space`, čím zostane oddelená od nahrávacích klávesov Omarchy. Superwhisper vyžaduje aspoň jednu vlastnú nahrávaciu skratku a jeho skratka na zrušenie zostáva k dispozícii. V `~/.config/hypr/` nie je potrebná žiadna konfigurácia Superwhisper.
- Ak ste si diktovanie nastavili predtým, než sa predvolenou stala skratka `Alt + Space`, možno stále máte `F9` na push-to-talk alebo `Super + Ctrl + X` na prepínanie diktovania. Panel agentov tiež používa `Super + Ctrl + X`. Ak chcete tieto klávesy uvoľniť pre aplikácie a panel, odstráňte všetky staršie väzby diktovania v _Setup > Keyboard > Keybindings_.

Pre vlastné klávesové skratky a skripty používajte `omarchy dictation start`, `omarchy dictation stop` a `omarchy dictation toggle`. Vybraný backend zabezpečí nahrávanie a prepis.

### Pridanie ďalšieho backendu

Ďalšie backendy sa dajú integrovať bez zmien v Omarchy:

- Poskytnite spustiteľný súbor s názvom `omarchy-dictation-<backend>` v `PATH`, ktorý prijíma `start`, `stop` a `toggle` a rýchlo sa ukončí, pričom pri zlyhaní vráti nenulový stav. `stop` musí uspieť, keď je poskytovateľ nečinný alebo nedostupný.
- Poskytnite `omarchy-install-dictation-<backend>` na nastavenie; spustí ho `omarchy default dictation <backend>`. Nakonfiguruje poskytovateľa a po úspešnom nastavení zavolá `omarchy-dictation-use <backend>`, čím zastaví predchádzajúci backend a uloží výber.
- Názvy backendov používajú malé písmená, číslice a spojovníky.
- Pridajte položku do ponuky Defaults prostredníctvom rozšírenia ponuky Omarchy, ktorá zavolá daný selektor.
- Voliteľná integrácia s desktopom môže byť v `${XDG_CONFIG_HOME:-$HOME/.config}/<backend>/shortcuts.lua`.
