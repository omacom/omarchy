# Extrakce textu a diktování

Dva způsoby, jak získat text bez psaní: vytáhněte ho z čehokoli na obrazovce, nebo ho prostě řekněte.

### Extrakce textu

Stiskněte `Super + Ctrl + Print Screen` a vyberte oblast na obrazovce pro extrakci textu. Tesseract, open source OCR (nástroj pro rozpoznávání textu), pak výběr rychle převede na text a umístí ho do schránky. Pak už jen stisknete `Super + V` pro vložení. Najdete to také v _Trigger > Capture_ v nabídce Omarchy spolu se zbytkem [nástrojů pro zachytávání](14-screenshots-recording.md).

To se velmi hodí, když potřebujete vytáhnout adresy ze zápatí obrázků nebo telefonní čísla zakomponovaná do titulků webů.

![Oznámení potvrzující, že text z výběru byl zkopírován do schránky](images/text-extraction.webp)

### Diktování

Podržte `Right Alt` a mluvte a nadiktovaný text se po puštění objeví v zaměřeném vstupním poli. Nebo stiskněte `Alt + Space` pro zahájení diktování a znovu pro jeho ukončení.

Podporovány jsou čtyři backendy pro diktování (programy, které provádějí přepis) a stejné klávesové zkratky fungují s každým z nich. Jeden vyberete přes _Setup > Defaults > Dictation_ v nabídce Omarchy. Výběr backendu ho v případě potřeby nainstaluje a nastaví jako výchozí pro diktování.

| Backend | Jak funguje | Nastavení |
| --- | --- | --- |
| [Superwhisper](https://superwhisper.com/) | Výchozí při nových instalacích, používá cloudové zpracování bez stahování offline modelů | Vlastní okno nastavení, kde si vybíráte cloudové nebo lokální zpracování. Aktualizuje ho `omarchy update` |
| [Omarchy](https://github.com/omacom/omarchy-dictation) | Běží celé na vašem počítači, bez účtu a bez služby na pozadí. Stahuje se 430MB, plus asi 440MB na Intel Panther Lake, kde běží na NPU. Odstraňuje také „um“ a falešné začátky vět | Není co nastavovat. Když poslouchá, hudba a videa se pozastaví, v horní liště se zobrazí ikona mikrofonu a podél spodního okraje okna váš hlas sleduje záře |
| [Voxtype](https://voxtype.io/) | Běží na vašem počítači. Načte základní anglický model, který zabírá 150MB | Model změníte příkazem `voxtype setup model` a další nastavení v `~/.config/voxtype/config.toml` |
| [Hex](https://anoma.ly/hex/) | Běží na vašem počítači. Během nastavení si stáhne svůj model řeči a běží jako uživatelská služba `hex.service` | Jeho okno otevřete z ikony v systémové liště v horní liště nebo spuštěním `hex`, kde změníte model a další nastavení |

Spuštěním `omarchy default dictation` zjistíte, který je vybraný.

Pár věcí, které byste měli o klávesách vědět:

- `Right Alt` spouští diktování i při použití spolu s dalším modifikátorem, takže pro klávesové zkratky, které potřebují Alt, používejte `Left Alt`.
- Na rozloženích klávesnice, kde je `Right Alt` AltGr, včetně případů, kdy je takové rozložení jedním z těch, na která přepínáte, ho pro diktování chvíli podržte samotné. AltGr stisknutý spolu s jinou klávesou dál zapisuje svůj znak.
- Výběr Superwhisper vypne jeho vlastní klávesovou zkratku pro podržení a nastaví jeho vlastní přepínač na `Ctrl + Alt + Space`, takže zůstane oddělený od nahrávacích kláves Omarchy. Superwhisper vyžaduje alespoň jednu vlastní nahrávací klávesovou zkratku a jeho klávesová zkratka pro zrušení zůstává k dispozici. V `~/.config/hypr/` není potřeba žádná konfigurace Superwhisper.
- Pokud jste si diktování nastavili předtím, než se `Alt + Space` stalo výchozím, možná stále máte `F9` pro push-to-talk nebo `Super + Ctrl + X` pro přepínání diktování. Panel agentů používá také `Super + Ctrl + X`. Chcete-li tyto klávesy uvolnit pro aplikace a panel, odstraňte všechna starší přiřazení diktování v _Setup > Keyboard > Keybindings_.

Pro vlastní klávesové zkratky a skripty používejte `omarchy dictation start`, `omarchy dictation stop` a `omarchy dictation toggle`. Vybraný backend se postará o nahrávání a přepis.

### Přidání dalšího backendu

Další backendy se mohou integrovat bez úprav Omarchy:

- Poskytněte spustitelný soubor s názvem `omarchy-dictation-<backend>` na `PATH`, který přijímá `start`, `stop` a `toggle`, vrací se okamžitě a při selhání vrací nenulový stav. `stop` musí uspět, i když je poskytovatel nečinný nebo nedostupný.
- Poskytněte `omarchy-install-dictation-<backend>` pro nastavení; spouští ho `omarchy default dictation <backend>`. Nakonfiguruje poskytovatele a po úspěšném nastavení zavolá `omarchy-dictation-use <backend>`, což zastaví předchozí backend a uloží výběr.
- Názvy backendů používají malá písmena, číslice a spojovníky.
- Přidejte položku nabídky Defaults prostřednictvím rozšíření nabídky Omarchy, která tento volič zavolá.
- Volitelná integrace s desktopem může žít v `${XDG_CONFIG_HOME:-$HOME/.config}/<backend>/shortcuts.lua`.
