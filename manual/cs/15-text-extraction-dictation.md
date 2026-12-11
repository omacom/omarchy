# Extrakce textu a diktování

Dva způsoby, jak získat text bez psaní: vytáhnout ho z čehokoli na obrazovce, nebo ho vyslovit.

### Extrakce textu

Stisknutím `Super + Ctrl + Print Screen` vyberete oblast na obrazovce pro extrakci textu. Tesseract, open source OCR (nástroj pro rozpoznávání textu), pak výběr rychle převede na text a umístí ho do schránky. Pak už jen stisknete `Super + V` pro vložení. Najdete to také v _Trigger > Capture_ v nabídce Omarchy, spolu se zbytkem [nástrojů pro zachytávání](14-screenshots-recording.md).

Hodí se to skvěle pro získávání adres z patiček obrázků nebo telefonních čísel vložených do titulků webových stránek.

![Oznámení potvrzující, že text z výběru byl zkopírován do schránky](images/text-extraction.webp)

### Diktování

Podržte `Right Alt` a mluvte, a nadiktovaný text se po puštění objeví v zaměřené vstupní oblasti. Nebo stisknutím `Alt + Space` diktování spustíte a dalším stisknutím ho zastavíte.

Podporovány jsou tři backendy pro diktování (programy, které zajišťují přepis) a stejné klávesové zkratky fungují se všemi. Jeden si vyberete přes _Setup > Defaults > Dictation_ v nabídce Omarchy. Výběr backendu ho v případě potřeby nainstaluje a nastaví jako výchozí pro diktování.

| Backend | Jak funguje | Nastavení |
| --- | --- | --- |
| [Superwhisper](https://superwhisper.com/) | Výchozí při nových instalacích, využívá cloudové zpracování bez stahování offline modelů | Vlastní okno nastavení, kde si zvolíte cloudové nebo místní zpracování. Aktualizuje se pomocí `omarchy update` |
| [Voxtype](https://voxtype.io/) | Běží na vašem počítači. Načte základní anglický model, který zabírá 150MB | Model změníte pomocí `voxtype setup model` a další nastavení v `~/.config/voxtype/config.toml` |
| [Hex](https://anoma.ly/hex/) | Běží na vašem počítači. Během nastavení si stáhne svůj model řeči a běží jako uživatelská služba `hex.service` | Jeho okno otevřete z ikony v oznamovací oblasti v horní liště nebo spuštěním `hex`, kde můžete změnit model a další nastavení |

Spuštěním `omarchy default dictation` zjistíte, který je vybraný.

Pár věcí, které byste o klávesách měli vědět:

- `Right Alt` spustí diktování i při použití spolu s dalším modifikátorem, takže pro klávesové zkratky, které potřebují Alt, používejte `Left Alt`.
- Na rozloženích klávesnice, kde je `Right Alt` AltGr, včetně případů, kdy je takové rozložení jedním z těch, na která přepínáte, ho pro diktování chvíli podržte samostatně. AltGr stisknutý spolu s jinou klávesou stále napíše svůj znak.
- Výběr Superwhisper deaktivuje jeho vlastní zkratku pro podržení a nastaví jeho vlastní přepínač na `Ctrl + Alt + Space`, takže zůstává oddělený od nahrávacích kláves Omarchy. Superwhisper vyžaduje alespoň jednu vlastní nahrávací zkratku a jeho zkratka pro zrušení zůstává k dispozici. V `~/.config/hypr/` není potřeba žádná konfigurace Superwhisper.
- Pokud jste si diktování nastavili dříve, než se `Alt + Space` stalo výchozím, možná stále máte `F9` pro push-to-talk nebo `Super + Ctrl + X` pro přepínání diktování. Panel agentů také používá `Super + Ctrl + X`. Chcete-li tyto klávesy uvolnit pro aplikace a panel, odstraňte všechna zastaralá přiřazení diktování v _Setup > Keyboard > Keybindings_.

Pro vlastní klávesové zkratky a skripty používejte `omarchy dictation start`, `omarchy dictation stop` a `omarchy dictation toggle`. Vybraný backend se postará o nahrávání a přepis.

### Přidání dalšího backendu

Další backendy se mohou integrovat bez nutnosti měnit Omarchy:

- Poskytněte spustitelný soubor s názvem `omarchy-dictation-<backend>` v `PATH`, který přijímá `start`, `stop` a `toggle`, rychle se ukončí a při selhání vrátí nenulový stav. `stop` musí uspět, když je poskytovatel nečinný nebo nedostupný.
- Pro nastavení poskytněte `omarchy-install-dictation-<backend>`; spouští ho `omarchy default dictation <backend>`. Nakonfiguruje poskytovatele a po úspěšném nastavení zavolá `omarchy-dictation-use <backend>`, což zastaví předchozí backend a uloží výběr.
- Názvy backendů používají malá písmena, číslice a spojovníky.
- Přidejte položku do nabídky Defaults prostřednictvím rozšíření nabídky Omarchy, která bude volat tento volič.
- Volitelná integrace s desktopem může sídlit v `${XDG_CONFIG_HOME:-$HOME/.config}/<backend>/shortcuts.lua`.
