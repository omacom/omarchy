# Extrakce textu a diktování

Dva způsoby, jak získat text bez psaní: vytáhnout ho z čehokoli na obrazovce, nebo ho vyslovit.

### Extrakce textu

Stisknutím `Super + Ctrl + Print Screen` vyberete oblast na obrazovce pro extrakci textu. Tesseract, open source OCR (engine pro rozpoznávání textu), pak tento výběr rychle převede na text a umístí ho do schránky. Pak už jen stisknete `Super + V` pro vložení. Najdete to také pod _Spouštěč > Zachycení_ v nabídce Omarchy, spolu se zbytkem [nástrojů pro zachycení](14-screenshots-recording.md).

Je to velmi užitečné pro získávání adres ze zápatí obrázků nebo telefonních čísel vložených do titulků na webových stránkách.

![Oznámení potvrzující, že text z výběru byl zkopírován do schránky](images/text-extraction.webp)

### Diktování

Podržte `Right Alt` a mluvte a nadiktovaný text se objeví v aktivní vstupní oblasti. Nebo stisknutím `Alt + Space` diktování spustíte a opětovným stisknutím ho zastavíte.

Podporovány jsou čtyři backendy pro diktování (programy, které provádějí přepis) a stejné klávesové zkratky fungují s každým z nich. Jeden si vyberete přes _Nastavení > Diktování > Engine_ v nabídce Omarchy. Výběrem backendu ho v případě potřeby nainstalujete a nastavíte jako výchozí pro diktování.

| Backend | Jak funguje | Nastavení |
| --- | --- | --- |
| [Superwhisper](https://superwhisper.com/) | Výchozí při čerstvých instalacích ve všech ostatních jazycích, kde ho první stisknutí `Alt + Space` nainstaluje (stažení o velikosti 65MB). Používá cloudové zpracování bez stahování offline modelů | Vlastní okno nastavení, kde si vyberete cloudové nebo lokální zpracování. Aktualizuje ho `omarchy update` |
| [Omarchy](https://github.com/omacom/omarchy-dictation) | Výchozí při čerstvých instalacích v arabštině, čínštině, nizozemštině, angličtině, francouzštině, němčině, řečtině, italštině, japonštině, korejštině, polštině, portugalštině, španělštině a vietnamštině a sám pozná, kterým z těchto jazyků mluvíte. Běží výhradně na vašem počítači, bez účtu a bez služby na pozadí. Stažení o velikosti 430MB, na Intel Panther Lake navíc asi 440MB, kde běží na NPU. Odstraňuje také výplňová „hm“ a falešné začátky | Není potřeba nic nastavovat. Text zapíše najednou, jakmile domluvíte, nebo průběžně během mluvení pomocí _Nastavení > Diktování > Živě_. Jména v okně, do kterého diktujete, přepíše správně, protože během mluvení toto okno čte, aniž by cokoli ukládal nebo odesílal. Další jména a výrazy, které přepisuje špatně, uveďte pod _Nastavení > Diktování > Slova_, vždy jeden na řádek. Během poslechu se hudba a videa pozastaví, v horní liště se zobrazí ikona mikrofonu a podél spodního okraje okna se pohybuje záře podle vašeho hlasu |
| [Voxtype](https://voxtype.io/) | Běží na vašem počítači. Načte základní anglický model, který zabírá 150MB | Model změníte pomocí `voxtype setup model` a další nastavení v `~/.config/voxtype/config.toml` |
| [Hex](https://anoma.ly/hex/) | Běží na vašem počítači. Během nastavení si stáhne svůj model řeči a běží jako uživatelská služba `hex.service` | Jeho okno otevřete z ikony v systémové liště v horní liště nebo spuštěním `hex`, kde změníte model a další nastavení |

Spuštěním `omarchy default dictation` zjistíte, který backend je vybraný.

Několik věcí, které je dobré vědět o klávesách:

- `Right Alt` spustí diktování i při použití společně s jiným modifikátorem, proto pro klávesové zkratky, které potřebují Alt, používejte `Left Alt`.
- U rozložení klávesnice, kde je `Right Alt` AltGr, včetně případů, kdy je takové rozložení jedním z těch, na která přepínáte, ho pro diktování na chvíli podržte samostatně. AltGr stisknutý společně s jinou klávesou stále zapíše svůj znak.
- Výběr Superwhisper vypne jeho vlastní klávesovou zkratku pro držení a jeho vlastní přepínač nastaví na `Ctrl + Alt + Space`, takže zůstane oddělený od nahrávacích kláves Omarchy. Superwhisper vyžaduje alespoň jednu vlastní klávesovou zkratku pro nahrávání a jeho klávesová zkratka pro zrušení zůstává dostupná. V `~/.config/hypr/` není potřeba žádná konfigurace Superwhisper.
- Pokud jste diktování nastavili předtím, než se `Alt + Space` stalo výchozím, možná stále máte `F9` pro push-to-talk nebo `Super + Ctrl + X` pro přepínání diktování. Panel agentů také používá `Super + Ctrl + X`. Chcete-li tyto klávesy uvolnit pro aplikace a panel, odstraňte všechna starší přiřazení diktování pod _Nastavení > Klávesnice > Klávesové zkratky_.

Pro vlastní klávesové zkratky a skripty použijte `omarchy dictation start`, `omarchy dictation stop` a `omarchy dictation toggle`. Vybraný backend zajistí nahrávání a přepis.

### Přidání dalšího backendu

Další backendy se mohou integrovat bez změn v Omarchy:

- Poskytněte spustitelný soubor s názvem `omarchy-dictation-<backend>` v `PATH`, který přijímá `start`, `stop` a `toggle`, okamžitě se vrací a při selhání vrací nenulový stav. `stop` musí uspět, když je poskytovatel nečinný nebo nedostupný.
- Poskytněte `omarchy-install-dictation-<backend>` pro nastavení; spouští ho `omarchy default dictation <backend>`. Nakonfiguruje poskytovatele a po úspěšném nastavení zavolá `omarchy-dictation-use <backend>`, což zastaví předchozí backend a uloží výběr.
- Názvy backendů používají malá písmena, číslice a spojovníky.
- Přidejte položku nabídky pod `setup.dictation.engine` prostřednictvím rozšíření nabídky Omarchy, která bude volat tento volič.
- Volitelná integrace s desktopem může být v `${XDG_CONFIG_HOME:-$HOME/.config}/<backend>/shortcuts.lua`.
