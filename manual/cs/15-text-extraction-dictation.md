# Extrakce textu a diktování

Dva způsoby, jak získat text bez psaní: vytáhnout ho z čehokoli na obrazovce, nebo ho nadiktovat.

### Extrakce textu

Stisknutím `Super + Ctrl + Print Screen` vyberete oblast na obrazovce pro extrakci textu. Tesseract, open source OCR (rozpoznávání textu) engine, pak výběr rychle převede na text a umístí ho do schránky. Pak už jen stisknete `Super + V` pro vložení. Najdete to také pod _Trigger > Capture_ v nabídce Omarchy, spolu s ostatními [nástroji pro zachytávání](14-screenshots-recording.md).

Hodí se to třeba na získávání adres ze zápatí obrázků nebo telefonních čísel vložených do nadpisů webových stránek.

![Oznámení potvrzující, že text z výběru byl zkopírován do schránky](images/text-extraction.webp)

### Diktování

Podržte `Right Alt` a mluvte a nadiktovaný text se objeví ve fokusu vstupního pole. Nebo stiskněte `Alt + Space` pro zahájení diktování a znovu pro jeho ukončení.

Podporovány jsou čtyři backendy pro diktování (programy, které provádějí přepis) a stejné klávesové zkratky fungují s každým z nich. Vyberete si jeden prostřednictvím _Setup > Defaults > Dictation_ v nabídce Omarchy. Výběr backendu jej v případě potřeby nainstaluje a nastaví jako výchozí pro diktování.

| Backend | Jak funguje | Nastavení |
| --- | --- | --- |
| [Superwhisper](https://superwhisper.com/) | Výchozí při čerstvých instalacích ve všech ostatních jazycích, využívá cloudové zpracování bez stahování offline modelů | Vlastní okno nastavení, kde si vybíráte cloudové nebo místní zpracování. Udržuje jej aktuální `omarchy update` |
| [Omarchy](https://github.com/omacom/omarchy-dictation) | Výchozí při čerstvých instalacích v arabštině, čínštině, nizozemštině, angličtině, francouzštině, němčině, řečtině, italštině, japonštině, korejštině, polštině, portugalštině, španělštině a vietnamštině a sám pozná, kterým z nich mluvíte. Běží výhradně na vašem počítači, bez účtu a bez služby na pozadí. Ke stažení má 430MB, plus zhruba 440MB na Intel Panther Lake, kde běží na NPU. Odstraňuje také „ehm“ a falešné začátky vět | Není třeba nic nastavovat. Píše, jak mluvíte, nebo vše najednou, když skončíte pomocí `omarchy dictation live off`. Když poslouchá, hudba a videa se pozastaví, v horní liště se zobrazí ikona mikrofonu a podél dolního okraje okna se pohybuje záře podle vašeho hlasu |
| [Voxtype](https://voxtype.io/) | Běží na vašem počítači. Načte základní anglický model, který zabírá 150MB | Model změníte pomocí `voxtype setup model` a další nastavení v `~/.config/voxtype/config.toml` |
| [Hex](https://anoma.ly/hex/) | Běží na vašem počítači. Během nastavení si stáhne svůj řečový model a běží jako uživatelská služba `hex.service` | Jeho okno pro změnu modelu a další nastavení otevřete z ikony v systémové oblasti v horní liště nebo spuštěním `hex` |

Spuštěním `omarchy default dictation` zjistíte, který je vybraný.

Pár věcí, které je dobré o klávesách vědět:

- `Right Alt` spouští diktování i při použití spolu s jiným modifikátorem, proto pro klávesové zkratky, které potřebují Alt, používejte `Left Alt`.
- Na rozloženích klávesnice, kde je `Right Alt` AltGr, včetně případů, kdy je takové rozložení jedním z těch, na která přepínáte, ho pro diktování chvíli podržte samostatně. AltGr stisknutý spolu s jinou klávesou stále píše svůj znak.
- Výběr Superwhisper vypne jeho vlastní klávesovou zkratku pro podržení a nastaví jeho vlastní přepínač na `Ctrl + Alt + Space`, takže zůstane oddělený od kláves Omarchy pro nahrávání. Superwhisper vyžaduje alespoň jednu vlastní klávesovou zkratku pro nahrávání a jeho klávesová zkratka pro zrušení zůstává dostupná. V `~/.config/hypr/` není potřeba žádná konfigurace Superwhisper.
- Pokud jste si diktování nastavili předtím, než se `Alt + Space` stalo výchozím, možná stále máte `F9` pro push-to-talk nebo `Super + Ctrl + X` pro přepínání diktování. Panel agents také používá `Super + Ctrl + X`. Abyste tyto klávesy uvolnili pro aplikace a panel, odstraňte všechna starší přiřazení diktování pod _Setup > Keyboard > Keybindings_.

Pro vlastní klávesové zkratky a skripty používejte `omarchy dictation start`, `omarchy dictation stop` a `omarchy dictation toggle`. Vybraný backend se postará o nahrávání a přepis.

### Přidání dalšího backendu

Další backendy se mohou integrovat bez změny Omarchy:

- Poskytněte spustitelný soubor s názvem `omarchy-dictation-<backend>` na `PATH`, který přijímá `start`, `stop` a `toggle` a vrací se rychle, při selhání s nenulovým stavem. `stop` musí uspět, když je provider nečinný nebo nedostupný.
- Pro nastavení poskytněte `omarchy-install-dictation-<backend>`; spouští ho `omarchy default dictation <backend>`. Nakonfiguruje providera a po úspěšném nastavení zavolá `omarchy-dictation-use <backend>`, což zastaví předchozí backend a uloží výběr.
- Názvy backendů používají malá písmena, číslice a spojovníky.
- Prostřednictvím rozšíření nabídky Omarchy přidejte položku nabídky Defaults pro volání tohoto voliče.
- Volitelná integrace s desktopem může žít v `${XDG_CONFIG_HOME:-$HOME/.config}/<backend>/shortcuts.lua`.
