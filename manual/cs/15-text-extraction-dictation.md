# Extrakce textu a diktování

Dva způsoby, jak získat text bez psaní: vytáhnout ho z čehokoli na obrazovce, nebo ho namluvit.

### Extrakce textu

Stiskněte `Super + Ctrl + Print Screen` a vyberte oblast na obrazovce pro extrakci textu. Tesseract, open source OCR engine (pro rozpoznávání textu), pak tento výběr rychle převede na text a umístí ho do schránky. Pak už jen stisknete `Super + V` a vložíte ho. Najdete to také pod _Trigger > Capture_ v nabídce Omarchy, spolu s ostatními [nástroji pro zachytávání](14-screenshots-recording.md).

Hodí se to skvěle, když potřebujete vytáhnout adresy ze zápatí obrázků nebo telefonní čísla vložená do titulků na webech.

![Oznámení potvrzující, že text z výběru byl zkopírován do schránky](images/text-extraction.webp)

### Diktování

Podržte `Right Alt` a mluvte a nadiktovaný text se objeví v aktivním vstupním poli, jakmile klávesu pustíte. Nebo stiskněte `Alt + Space` pro zahájení diktování a znovu pro jeho ukončení.

Podporovány jsou čtyři backendy pro diktování (programy, které zajišťují přepis) a stejné klávesové zkratky fungují se všemi. Jeden si vyberete přes _Setup > Defaults > Dictation_ v nabídce Omarchy. Výběrem backendu ho v případě potřeby nainstalujete a nastavíte ho jako výchozí pro diktování.

| Backend | Jak funguje | Nastavení |
| --- | --- | --- |
| [Superwhisper](https://superwhisper.com/) | Výchozí při nových instalacích, používá zpracování v cloudu bez stahování offline modelů | Jeho vlastní okno nastavení, kde si vybíráte zpracování v cloudu nebo lokálně. Udržuje ho aktuální `omarchy update` |
| [Omarchy](https://github.com/omacom/omarchy-dictation) | Běží zcela na vašem počítači, bez účtu a bez služby na pozadí. Ke stažení má 430MB, plus přibližně 440MB na Intel Panther Lake, kde běží na NPU. Také odstraňuje „um“ a falešné začátky | Nic není potřeba nastavovat. Když naslouchá, v horní liště se zobrazuje ikona mikrofonu a podél spodní části okna sleduje váš hlas záře |
| [Voxtype](https://voxtype.io/) | Běží na vašem počítači. Načítá základní anglický model, který zabírá 150MB | Model změníte pomocí `voxtype setup model` a další nastavení najdete v `~/.config/voxtype/config.toml` |
| [Hex](https://anoma.ly/hex/) | Běží na vašem počítači. Během nastavení si stáhne svůj model řeči a běží jako uživatelská služba `hex.service` | Jeho okno otevřete z ikony v oznamovací oblasti v horní liště nebo spuštěním `hex`, kde změníte model a další nastavení |

Spuštěním `omarchy default dictation` zjistíte, který je vybraný.

Pár věcí, které byste měli o klávesách vědět:

- `Right Alt` spouští diktování také při použití společně s dalším modifikátorem, takže pro klávesové zkratky, které potřebují Alt, používejte `Left Alt`.
- Na rozloženích klávesnice, kde je `Right Alt` AltGr, včetně případů, kdy je takové rozložení jedním z těch, na která přepínáte, ho pro diktování na chvíli podržte samotné. AltGr stisknutý společně s jinou klávesou stále píše svůj znak.
- Výběr Superwhisperu deaktivuje jeho vlastní klávesovou zkratku pro podržení a jeho vlastní přepínač nastaví na `Ctrl + Alt + Space`, takže zůstává oddělený od nahrávacích kláves Omarchy. Superwhisper vyžaduje alespoň jednu vlastní klávesovou zkratku pro nahrávání a jeho klávesová zkratka pro zrušení zůstává k dispozici. V `~/.config/hypr/` není potřeba žádná konfigurace Superwhisperu.
- Pokud jste si diktování nastavili předtím, než se `Alt + Space` stalo výchozím, možná stále máte `F9` pro push-to-talk nebo `Super + Ctrl + X` pro přepínání diktování. Panel agentů také používá `Super + Ctrl + X`. Chcete-li tyto klávesy uvolnit pro aplikace a panel, odstraňte všechna starší přiřazení diktování pod _Setup > Keyboard > Keybindings_.

Pro vlastní klávesové zkratky a skripty používejte `omarchy dictation start`, `omarchy dictation stop` a `omarchy dictation toggle`. Vybraný backend se postará o nahrávání a přepis.

### Přidání dalšího backendu

Další backendy se mohou integrovat bez úprav Omarchy:

- Poskytněte spustitelný soubor s názvem `omarchy-dictation-<backend>` v `PATH`, který přijímá `start`, `stop` a `toggle`, rychle se vrací a při selhání vrací nenulový stav. `stop` musí uspět, když je poskytovatel nečinný nebo nedostupný.
- Pro nastavení poskytněte `omarchy-install-dictation-<backend>`; spouští ho `omarchy default dictation <backend>`. Nakonfiguruje poskytovatele a po úspěšném nastavení zavolá `omarchy-dictation-use <backend>`, což zastaví předchozí backend a uloží výběr.
- Názvy backendů používají malá písmena, číslice a spojovníky.
- Přidejte položku nabídky Defaults prostřednictvím rozšíření nabídky Omarchy, která tento selektor zavolá.
- Volitelná integrace s desktopem může být v `${XDG_CONFIG_HOME:-$HOME/.config}/<backend>/shortcuts.lua`.
