# Extrakce textu a diktování

Dva způsoby, jak získat text bez psaní: vytáhnout ho z čehokoli na obrazovce, nebo ho vyslovit.

### Extrakce textu

Stiskněte `Super + Ctrl + Print Screen` a vyberte oblast na obrazovce pro extrakci textu. Tesseract, open source OCR (rozpoznávání textu) engine, pak výběr rychle převede na text a umístí ho do schránky. Pak už jen stisknete `Super + V` a vložíte ho. Najdete to také pod _Trigger > Capture_ v nabídce Omarchy, spolu se zbytkem [nástrojů pro zachytávání](14-screenshots-recording.md).

Je to velmi užitečné pro získávání adres z patiček obrázků nebo telefonních čísel vložených do nadpisů webových stránek.

![Oznámení potvrzující, že text z výběru byl zkopírován do schránky](images/text-extraction.webp)

### Diktování

Podržte `Right Alt` a mluvte, a nadiktovaný text se objeví ve vybrané vstupní oblasti. Nebo stiskněte `Alt + Space` pro spuštění diktování a znovu pro jeho zastavení.

Podporovány jsou čtyři backendy pro diktování (programy, které provádějí přepis) a stejné klávesové zkratky fungují s každým z nich. Jeden si vyberete přes _Setup > Dictation > Engine_ v nabídce Omarchy. Výběrem backendu se backend v případě potřeby nainstaluje a nastaví jako výchozí pro diktování.

| Backend | Jak funguje | Nastavení |
| --- | --- | --- |
| [Superwhisper](https://superwhisper.com/) | Výchozí při čerstvých instalacích ve všech ostatních jazycích, využívá cloudové zpracování bez stahování offline modelů | Vlastní okno nastavení, kde si zvolíte cloudové nebo lokální zpracování. Udržuje se v aktuálním stavu pomocí `omarchy update` |
| [Omarchy](https://github.com/omacom/omarchy-dictation) | Výchozí při čerstvých instalacích v arabštině, čínštině, nizozemštině, angličtině, francouzštině, němčině, řečtině, italštině, japonštině, korejštině, polštině, portugalštině, španělštině a vietnamštině, a sám pozná, kterým z nich mluvíte. Běží zcela na vašem počítači, bez účtu nebo služby na pozadí. Stahování o velikosti 430MB, plus asi 440MB na Intel Panther Lake, kde běží na NPU. Také odstraňuje „um“ a falešné začátky | Není potřeba nic nastavovat. Píše vše najednou, když přestanete mluvit, nebo průběžně během mluvení s _Setup > Dictation > Live_. Jména v okně, do kterého diktujete, vyjdou správně, protože během vašeho mluvení okno čte, aniž by cokoli ukládal nebo odesílal. Další jména a pojmy, ve kterých chybuje, uveďte pod _Setup > Dictation > Words_, jedno na řádek. Zatímco poslouchá, hudba a videa se pozastaví, v horní liště se zobrazí ikona mikrofonu a podél spodní části okna sleduje váš hlas záře |
| [Voxtype](https://voxtype.io/) | Běží na vašem počítači. Načítá základní anglický model, který zabírá 150MB | Model změníte pomocí `voxtype setup model` a další nastavení v `~/.config/voxtype/config.toml` |
| [Hex](https://anoma.ly/hex/) | Běží na vašem počítači. Během nastavení si stáhne svůj model řeči a běží jako uživatelská služba `hex.service` | Jeho okno otevřete z ikony v systémové liště v horní liště nebo spuštěním `hex`, kde změníte model a další nastavení |

Spuštěním `omarchy default dictation` zjistíte, který je vybraný.

Několik věcí, které je dobré vědět o klávesách:

- `Right Alt` také spustí diktování, když se použije společně s jiným modifikátorem, takže pro klávesové zkratky, které potřebují Alt, používejte `Left Alt`.
- Na rozloženích klávesnice, kde je `Right Alt` AltGr, včetně případů, kdy je takové rozložení jedním z těch, na které přepínáte, ho pro diktování chvíli podržte samostatně. AltGr stisknutý společně s jinou klávesou stále napíše svůj znak.
- Výběr Superwhisper deaktivuje jeho vlastní klávesovou zkratku pro držení a nastaví jeho vlastní přepínač na `Ctrl + Alt + Space`, aby zůstal oddělený od nahrávacích kláves Omarchy. Superwhisper vyžaduje alespoň jednu vlastní nahrávací klávesovou zkratku a jeho klávesová zkratka pro zrušení zůstává k dispozici. V `~/.config/hypr/` není potřeba žádná konfigurace Superwhisper.
- Pokud jste diktování nastavili předtím, než se `Alt + Space` stalo výchozím, můžete mít stále `F9` pro push-to-talk nebo `Super + Ctrl + X` pro přepínání diktování. Panel agentů také používá `Super + Ctrl + X`. Chcete-li tyto klávesy uvolnit pro aplikace a panel, odstraňte všechny starší vazby diktování pod _Setup > Keyboard > Keybindings_.

Pro vlastní klávesové zkratky a skripty používejte `omarchy dictation start`, `omarchy dictation stop` a `omarchy dictation toggle`. Vybraný backend zajistí nahrávání a přepis.

### Přidání dalšího backendu

Další backendy se mohou integrovat bez změny Omarchy:

- Poskytněte spustitelný soubor s názvem `omarchy-dictation-<backend>` na `PATH`, který přijímá `start`, `stop` a `toggle` a neprodleně se vrací, při selhání s nenulovým stavem. `stop` musí uspět, když je poskytovatel nečinný nebo nedostupný.
- Poskytněte `omarchy-install-dictation-<backend>` pro nastavení; `omarchy default dictation <backend>` ho spustí. Nakonfiguruje poskytovatele a po úspěšném nastavení zavolá `omarchy-dictation-use <backend>`, což zastaví předchozí backend a uloží výběr.
- Názvy backendů používají malá písmena, číslice a spojovníky.
- Přidejte položku nabídky pod `setup.dictation.engine` prostřednictvím rozšíření nabídky Omarchy, která bude volat daný selektor.
- Volitelná integrace s desktopem může žít v `${XDG_CONFIG_HOME:-$HOME/.config}/<backend>/shortcuts.lua`.
