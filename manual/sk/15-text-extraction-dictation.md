# Extrakcia textu a diktovanie

Dva spôsoby, ako získať text bez toho, aby ste ho písali: vytiahnuť ho z čohokoľvek na obrazovke, alebo ho vysloviť.

### Extrakcia textu

Stlačte `Super + Ctrl + Print Screen` a vyberte oblasť na obrazovke na extrakciu textu. Tesseract, open source OCR (rozpoznávanie textu) engine, potom tento výber rýchlo prevedie na text a umiestni ho do schránky. Potom už len stlačíte `Super + V` a vložíte ho. Nájdete to aj v ponuke Omarchy v časti _Trigger > Capture_, spolu so zvyškom [nástrojov na zachytávanie](14-screenshots-recording.md).

Je to veľmi užitočné na získavanie adries z pätičiek obrázkov alebo telefónnych čísel vložených do titulkov webových stránok.

![Oznámenie potvrdzujúce, že text z výberu bol skopírovaný do schránky](images/text-extraction.webp)

### Diktovanie

Podržte `Right Alt` a hovorte, a nadiktovaný text sa po pustení klávesu zobrazí vo zvýraznenom vstupnom poli. Alebo stlačte `Alt + Space`, čím diktovanie spustíte, a opätovným stlačením ho zastavíte.

Podporované sú štyri backendy diktovania (programy, ktoré vykonávajú prepis) a s každým z nich fungujú rovnaké klávesové skratky. Vyberte si jeden v ponuke Omarchy v časti _Setup > Defaults > Dictation_. Výber backendu ho v prípade potreby nainštaluje a nastaví ako predvolený pre diktovanie.

| Backend | Ako funguje | Nastavenia |
| --- | --- | --- |
| [Superwhisper](https://superwhisper.com/) | Predvolený pri čerstvých inštaláciách, využíva cloudové spracovanie bez sťahovania offline modelov | Vlastné okno nastavení, v ktorom si vyberiete cloudové alebo lokálne spracovanie. Aktuálnym ho udržiava `omarchy update` |
| [Omarchy](https://github.com/omacom/omarchy-dictation) | Beží výhradne na vašom počítači, bez účtu alebo služby na pozadí. Stiahnutie s veľkosťou 420MB. Odstraňuje aj „um“ a chybné začiatky viet, a to len v angličtine | Nie je potrebné nič nastavovať. Kým počúva, v hornom paneli sa zobrazuje ikona mikrofónu a pozdĺž spodnej časti okna vašim hlasom prechádza žiara |
| [Voxtype](https://voxtype.io/) | Beží na vašom počítači. Načíta základný anglický model, ktorý zaberá 150MB | Model zmeníte pomocou `voxtype setup model` a ďalšie nastavenia v `~/.config/voxtype/config.toml` |
| [Hex](https://anoma.ly/hex/) | Beží na vašom počítači. Počas nastavenia si stiahne svoj model reči a beží ako používateľská služba `hex.service` | Jeho okno otvoríte pomocou ikony na paneli úloh v hornom paneli alebo spustením `hex`, kde môžete zmeniť model a ďalšie nastavenia |

Spustite `omarchy default dictation`, aby ste zistili, ktorý je vybraný.

Niekoľko vecí, ktoré treba vedieť o klávesoch:

- `Right Alt` spustí diktovanie aj pri použití spolu s iným modifikátorom, preto pre klávesové skratky, ktoré vyžadujú Alt, používajte `Left Alt`.
- Pri rozloženiach klávesnice, pri ktorých je `Right Alt` klávesom AltGr, vrátane prípadu, keď je takéto rozloženie tým, na ktoré prepínate, ho chvíľu podržte samostatne, aby ste mohli diktovať. AltGr stlačený spolu s iným klávesom stále zapíše svoj znak.
- Výber Superwhisper vypne jeho vlastnú klávesovú skratku na podržanie a jeho vlastné prepínanie nastaví na `Ctrl + Alt + Space`, čím ho udrží oddelený od klávesov na nahrávanie v Omarchy. Superwhisper vyžaduje aspoň jednu vlastnú klávesovú skratku na nahrávanie a jeho klávesová skratka na zrušenie zostáva k dispozícii. V `~/.config/hypr/` nie je potrebná žiadna konfigurácia Superwhisper.
- Ak ste si diktovanie nastavili skôr, ako sa `Alt + Space` stalo predvoleným, stále môžete mať `F9` na push-to-talk alebo `Super + Ctrl + X` na prepínanie diktovania. Panel agentov používa aj `Super + Ctrl + X`. Ak chcete tieto klávesy uvoľniť pre aplikácie a panel, odstráňte všetky staršie priradenia klávesov diktovania v časti _Setup > Keyboard > Keybindings_.

Pre vlastné klávesové skratky a skripty používajte `omarchy dictation start`, `omarchy dictation stop` a `omarchy dictation toggle`. Vybraný backend sa postará o nahrávanie a prepis.

### Pridanie ďalšieho backendu

Ďalšie backendy sa môžu integrovať bez toho, aby bolo potrebné meniť Omarchy:

- Poskytnite spustiteľný súbor s názvom `omarchy-dictation-<backend>` v `PATH`, ktorý akceptuje `start`, `stop` a `toggle`, rýchlo sa vráti a pri zlyhaní vráti nenulový stav. `stop` musí uspieť, keď je poskytovateľ nečinný alebo nedostupný.
- Poskytnite `omarchy-install-dictation-<backend>` na nastavenie; `omarchy default dictation <backend>` ho spustí. Nakonfiguruje poskytovateľa a po úspešnom nastavení zavolá `omarchy-dictation-use <backend>`, čo zastaví predchádzajúci backend a uloží výber.
- Názvy backendov používajú malé písmená, číslice a spojovníky.
- Pridajte položku ponuky Defaults prostredníctvom rozšírenia ponuky Omarchy, aby volala tento nástroj na výber.
- Voliteľná integrácia s pracovnou plochou môže byť umiestnená v `${XDG_CONFIG_HOME:-$HOME/.config}/<backend>/shortcuts.lua`.
