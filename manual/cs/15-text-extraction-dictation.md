# Extrakce textu a diktování

Dva způsoby, jak získat text bez psaní: vytáhnout ho z čehokoli na obrazovce, nebo ho namluvit.

### Extrakce textu

Stiskněte `Super + Ctrl + Print Screen` a vyberte oblast na obrazovce pro extrakci textu. Tesseract, open source OCR (nástroj pro rozpoznávání textu), pak tento výběr rychle převede na text a umístí ho do schránky. Potom stačí stisknout `Super + V` a text vložíte. Najdete to také pod _Trigger > Capture_ v menu Omarchy, spolu s ostatními [nástroji pro zachytávání](14-screenshots-recording.md).

To se velmi hodí, když potřebujete vytáhnout adresy ze zápatí obrázků nebo telefonní čísla vložená do titulků webových stránek.

![Oznámení potvrzující, že text z výběru byl zkopírován do schránky](images/text-extraction.webp)

### Diktování

Podržte `Right Alt` a mluvte a nadiktovaný text se objeví v aktivním poli pro zadávání textu. Nebo stiskněte `Alt + Space`, abyste diktování spustili, a opětovným stisknutím ho ukončíte.

Podporovány jsou čtyři backendy pro diktování (programy, které zajišťují přepis) a u všech fungují stejné klávesové zkratky. Jeden si vyberete přes _Setup > Dictation > Engine_ v menu Omarchy. Výběrem backendu se backend v případě potřeby nainstaluje a stane se výchozím pro diktování.

| Backend | Jak funguje | Nastavení |
| --- | --- | --- |
| [Superwhisper](https://superwhisper.com/) | Výchozí při čerstvých instalacích ve všech ostatních jazycích, používá cloudové zpracování bez stahování offline modelů | Má vlastní okno nastavení, kde si zvolíte cloudové nebo lokální zpracování. Aktualizace zajišťuje `omarchy update` |
| [Omarchy](https://github.com/omacom/omarchy-dictation) | Výchozí při čerstvých instalacích v arabštině, čínštině, nizozemštině, angličtině, francouzštině, němčině, řečtině, italštině, japonštině, korejštině, polštině, portugalštině, španělštině a vietnamštině a sám pozná, kterým z nich mluvíte. Běží zcela na vašem počítači, bez účtu a bez služby na pozadí. Stáhne se 430MB a na Intel Panther Lake, kde běží na NPU, přibližně dalších 440MB. Odstraňuje také „ehm“ a falešné začátky | Není potřeba nic nastavovat. Text napíše najednou, když domluvíte, nebo průběžně během mluvení s _Setup > Dictation > Live_. Jména a výrazy, které přepisuje špatně, vypište do _Setup > Dictation > Words_, po jednom na řádek. Když poslouchá, hudba a videa se pozastaví, v horní liště se zobrazí ikona mikrofonu a podél spodní části okna váš hlas sleduje záře |
| [Voxtype](https://voxtype.io/) | Běží na vašem počítači. Načítá základní anglický model, který zabírá 150MB | Model změníte pomocí `voxtype setup model` a další nastavení najdete v `~/.config/voxtype/config.toml` |
| [Hex](https://anoma.ly/hex/) | Běží na vašem počítači. Během nastavení si stáhne svůj model řeči a běží jako uživatelská služba `hex.service` | Jeho okno otevřete z ikony v oznamovací oblasti v horní liště nebo spuštěním `hex`, kde změníte model a další nastavení |

Spuštěním `omarchy default dictation` zjistíte, který backend je vybraný.

Pár věcí, které je dobré vědět o klávesách:

- `Right Alt` spustí diktování i tehdy, když ho použijete spolu s dalším modifikátorem, takže pro klávesové zkratky, které Alt potřebují, používejte `Left Alt`.
- Na rozloženích klávesnice, kde je `Right Alt` AltGr, včetně případů, kdy je takové rozložení jedním z rozložení, na která přepínáte, ho pro diktování na chvíli podržte samotné. AltGr stisknutý spolu s další klávesou stále zapíše svůj znak.
- Výběr Superwhisper deaktivuje jeho vlastní klávesovou zkratku pro podržení a jeho vlastní přepínač nastaví na `Ctrl + Alt + Space`, aby zůstal oddělený od nahrávacích kláves Omarchy. Superwhisper vyžaduje alespoň jednu vlastní nahrávací klávesovou zkratku a jeho klávesová zkratka pro zrušení zůstává dostupná. V `~/.config/hypr/` není potřeba žádná konfigurace Superwhisper.
- Pokud jste si diktování nastavili předtím, než se výchozí zkratkou stalo `Alt + Space`, možná stále máte `F9` pro push-to-talk nebo `Super + Ctrl + X` pro přepínání diktování. Panel agentů používá také `Super + Ctrl + X`. Chcete-li tyto klávesy uvolnit pro aplikace a panel, odeberte všechna starší přiřazení kláves pro diktování pod _Setup > Keyboard > Keybindings_.

Pro vlastní klávesové zkratky a skripty používejte `omarchy dictation start`, `omarchy dictation stop` a `omarchy dictation toggle`. Vybraný backend zajistí nahrávání a přepis.

### Přidání dalšího backendu

Další backendy se mohou integrovat bez nutnosti měnit Omarchy:

- Poskytněte spustitelný soubor pojmenovaný `omarchy-dictation-<backend>` dostupný v `PATH`, který přijímá `start`, `stop` a `toggle`, rychle se ukončí a při selhání vrátí nenulový stav. `stop` musí uspět, i když je poskytovatel nečinný nebo nedostupný.
- Pro nastavení poskytněte `omarchy-install-dictation-<backend>`; spouští ho `omarchy default dictation <backend>`. Poskytovatele nakonfiguruje a po úspěšném nastavení zavolá `omarchy-dictation-use <backend>`, což zastaví předchozí backend a uloží vybranou volbu.
- Názvy backendů používají malá písmena, číslice a spojovníky.
- Přidejte položku menu pod `setup.dictation.engine` prostřednictvím rozšíření menu Omarchy, která bude volat tento výběr.
- Volitelná integrace s desktopem může být umístěna v `${XDG_CONFIG_HOME:-$HOME/.config}/<backend>/shortcuts.lua`.
