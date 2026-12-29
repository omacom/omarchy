# Extrakce textu a diktování

Dva způsoby, jak získat text bez psaní: vytáhnout ho z čehokoli na obrazovce, nebo ho prostě nadiktovat.

### Extrakce textu

Stiskněte `Super + Ctrl + Print Screen` a vyberte oblast na obrazovce pro extrakci textu. Tesseract, open source OCR (rozpoznávání textu) engine, pak výběr rychle převede na text a umístí ho do schránky. Pak už jen stisknete `Super + V` pro vložení. Najdete to také pod _Trigger > Capture_ v menu Omarchy, spolu s ostatními [nástroji pro zachycení](14-screenshots-recording.md).

Je to velmi užitečné pro získávání adres ze zápatí obrázků nebo telefonních čísel vložených do nadpisů na webových stránkách.

![Oznámení potvrzující, že text z výběru byl zkopírován do schránky](images/text-extraction.webp)

### Diktování

Podržte `Right Alt` a mluvte, a nadiktovaný text se objeví ve zaměřeném vstupním poli. Nebo stiskněte `Alt + Space` pro zahájení diktování a znovu pro jeho ukončení.

Podporovány jsou čtyři backendy pro diktování (programy, které provádějí přepis) a stejné klávesové zkratky fungují s každým z nich. Jeden si vyberete přes _Setup > Defaults > Dictation_ v menu Omarchy. Výběr backendu ho v případě potřeby nainstaluje a nastaví jako výchozí pro diktování.

| Backend | Jak funguje | Nastavení |
| --- | --- | --- |
| [Superwhisper](https://superwhisper.com/) | Výchozí při nových instalacích ve všech ostatních jazycích, používá cloudové zpracování bez stahování offline modelů | Jeho vlastní okno nastavení, ve kterém si zvolíte cloudové nebo lokální zpracování. Aktuální ho udržuje `omarchy update` |
| [Omarchy](https://github.com/omacom/omarchy-dictation) | Výchozí při nových instalacích v arabštině, čínštině, nizozemštině, angličtině, francouzštině, němčině, řečtině, italštině, japonštině, korejštině, polštině, portugalštině, španělštině a vietnamštině a sám pozná, kterým z nich mluvíte. Běží výhradně na vašem počítači, bez účtu nebo služby na pozadí. Stahování o velikosti 430MB, plus asi 440MB na Intel Panther Lake, kde běží na NPU. Odstraňuje také „hm“ a falešné začátky | Není co nastavovat. Píše při každé pauze, když mluvíte. Když poslouchá, hudba a videa se pozastaví, v horním panelu se zobrazí ikona mikrofonu a podél spodního okraje okna se pohybuje záře podle vašeho hlasu |
| [Voxtype](https://voxtype.io/) | Běží na vašem počítači. Načte základní anglický model, který zabírá 150MB | Model změníte pomocí `voxtype setup model` a další nastavení najdete v `~/.config/voxtype/config.toml` |
| [Hex](https://anoma.ly/hex/) | Běží na vašem počítači. Během nastavení si stáhne svůj model řeči a běží jako uživatelská služba `hex.service` | Jeho okno otevřete z ikony v oznamovací oblasti v horním panelu nebo spuštěním `hex`, kde můžete změnit model a další nastavení |

Spusťte `omarchy default dictation`, abyste zjistili, který je vybraný.

Pár věcí, které je dobré vědět o klávesách:

- `Right Alt` také zahájí diktování, když se použije spolu s jiným modifikátorem, takže pro klávesové zkratky, které potřebují Alt, používejte `Left Alt`.
- Na rozloženích klávesnice, kde je `Right Alt` AltGr, včetně případů, kdy je takové rozložení jedním z těch, na které přepínáte, ho pro diktování na chvíli podržte samotné. AltGr stisknutý spolu s jinou klávesou stále napíše svůj znak.
- Výběr Superwhisper deaktivuje jeho vlastní klávesovou zkratku pro podržení a nastaví jeho vlastní přepínač na `Ctrl + Alt + Space`, takže zůstane oddělený od kláves pro nahrávání v Omarchy. Superwhisper vyžaduje alespoň jednu vlastní klávesovou zkratku pro nahrávání a jeho klávesová zkratka pro zrušení zůstává k dispozici. V `~/.config/hypr/` není potřeba žádná konfigurace Superwhisper.
- Pokud jste diktování nastavili předtím, než se `Alt + Space` stalo výchozím, můžete stále mít `F9` pro mluvení při podržení klávesy nebo `Super + Ctrl + X` pro přepínání diktování. Panel agentů také používá `Super + Ctrl + X`. Chcete-li tyto klávesy uvolnit pro aplikace a panel, odeberte všechny starší vazby diktování pod _Setup > Keyboard > Keybindings_.

Pro vlastní klávesové zkratky a skripty používejte `omarchy dictation start`, `omarchy dictation stop` a `omarchy dictation toggle`. Vybraný backend se postará o nahrávání a přepis.

### Přidání dalšího backendu

Další backendy se mohou integrovat bez změny Omarchy:

- Poskytněte spustitelný soubor s názvem `omarchy-dictation-<backend>` na `PATH`, který přijímá `start`, `stop` a `toggle` a rychle se ukončí, při selhání s nenulovým stavovým kódem. `stop` musí uspět, když je poskytovatel nečinný nebo nedostupný.
- Poskytněte `omarchy-install-dictation-<backend>` pro nastavení; spouští ho `omarchy default dictation <backend>`. Nakonfiguruje poskytovatele a po úspěšném nastavení zavolá `omarchy-dictation-use <backend>`, čímž zastaví předchozí backend a uloží výběr.
- Názvy backendů používají malá písmena, číslice a spojovníky.
- Přidejte položku menu Defaults prostřednictvím rozšíření menu Omarchy, která bude volat tento volič.
- Volitelná integrace s desktopem může žít v `${XDG_CONFIG_HOME:-$HOME/.config}/<backend>/shortcuts.lua`.
