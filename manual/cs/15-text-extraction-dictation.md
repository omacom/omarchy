# Extrakce textu a diktování

Dva způsoby, jak získat text bez psaní: vytáhnout ho z čehokoli na obrazovce, nebo ho nadiktovat.

### Extrakce textu

Stiskněte `Super + Ctrl + Print Screen` a vyberte oblast na obrazovce pro extrakci textu. Tesseract, open source OCR modul (pro rozpoznávání textu), pak výběr rychle převede na text a umístí ho do schránky. Pak už jen stisknete `Super + V` a vložíte ho. Najdete to také pod _Trigger > Capture_ v nabídce Omarchy, spolu se zbytkem [nástrojů pro zachytávání](14-screenshots-recording.md).

Je to velmi užitečné pro získávání adres ze zápatí obrázků nebo telefonních čísel vložených do titulků webových stránek.

![Oznámení potvrzující, že text z výběru byl zkopírován do schránky](images/text-extraction.webp)

### Diktování

Držte `Right Alt` a mluvte, a nadiktovaný text se po puštění klávesy objeví v aktivním vstupním poli. Nebo diktování zahájíte a opět zastavíte stisknutím `Alt + Space`.

Podporovány jsou čtyři backendy pro diktování (programy, které provádějí přepis) a u všech fungují stejné klávesové zkratky. Jeden si vyberete přes _Setup > Defaults > Dictation_ v nabídce Omarchy. Výběrem backendu se backend v případě potřeby nainstaluje a nastaví jako výchozí pro diktování.

| Backend | Jak funguje | Nastavení |
| --- | --- | --- |
| [Superwhisper](https://superwhisper.com/) | Výchozí při čerstvých instalacích ve všech ostatních jazycích, používá cloudové zpracování bez stahování offline modelů | Vlastní okno nastavení, kde si zvolíte cloudové nebo lokální zpracování. Aktualizuje ho `omarchy update` |
| [Omarchy](https://github.com/omacom/omarchy-dictation) | Výchozí při čerstvých instalacích v arabštině, čínštině, nizozemštině, angličtině, francouzštině, němčině, řečtině, italštině, japonštině, korejštině, polštině, portugalštině, španělštině a vietnamštině, a sám pozná, kterým z těchto jazyků mluvíte. Běží výhradně na vašem počítači, bez účtu i bez služby na pozadí. Stahování o velikosti 430MB, plus přibližně 440MB na Intel Panther Lake, kde běží na NPU. Také odstraňuje „ehm“ a falešné začátky | Není co nastavovat. Když naslouchá, hudba a videa se pozastaví, v horní liště se zobrazí ikona mikrofonu a ve spodní části okna váš hlas sleduje záře |
| [Voxtype](https://voxtype.io/) | Běží na vašem počítači. Načte základní anglický model, který zabírá 150MB | Model změníte pomocí `voxtype setup model` a další nastavení v `~/.config/voxtype/config.toml` |
| [Hex](https://anoma.ly/hex/) | Běží na vašem počítači. Během nastavení si stáhne svůj model řeči a běží jako uživatelská služba `hex.service` | Jeho okno otevřete přes ikonu v systémové liště v horní liště nebo spuštěním `hex`, kde změníte model a další nastavení |

Spusťte `omarchy default dictation` a uvidíte, který backend je vybraný.

Několik věcí, které byste měli vědět o klávesách:

- `Right Alt` spouští diktování i při použití spolu s jiným modifikátorem, takže pro klávesové zkratky, které potřebují Alt, používejte `Left Alt`.
- V rozloženích klávesnice, kde je `Right Alt` klávesou AltGr, včetně případů, kdy je takové rozložení jedním z těch, na která přepínáte, ho pro diktování chvíli podržte samostatně. AltGr stisknutá spolu s jinou klávesou stále zapisuje svůj znak.
- Výběr Superwhisper zakáže jeho vlastní klávesovou zkratku pro držení a jeho vlastní přepínač nastaví na `Ctrl + Alt + Space`, takže zůstane oddělený od nahrávacích kláves Omarchy. Superwhisper vyžaduje alespoň jednu vlastní klávesovou zkratku pro nahrávání a jeho klávesová zkratka pro zrušení zůstává dostupná. V `~/.config/hypr/` není potřeba žádná konfigurace Superwhisper.
- Pokud jste diktování nastavili předtím, než se `Alt + Space` stala výchozí zkratkou, možná stále máte `F9` pro diktování při držení klávesy nebo `Super + Ctrl + X` pro přepínání diktování. Panel agentů také používá `Super + Ctrl + X`. Chcete-li tyto klávesy uvolnit pro aplikace a panel, odstraňte všechna starší přiřazení kláves pro diktování pod _Setup > Keyboard > Keybindings_.

Pro vlastní klávesové zkratky a skripty používejte `omarchy dictation start`, `omarchy dictation stop` a `omarchy dictation toggle`. Vybraný backend se postará o nahrávání a přepis.

### Přidání dalšího backendu

Další backendy se mohou integrovat bez zásahu do Omarchy:

- Poskytněte spustitelný soubor s názvem `omarchy-dictation-<backend>` v `PATH`, který přijímá `start`, `stop` a `toggle`, vrací se okamžitě a při selhání vrací nenulový stav. `stop` musí uspět, když je poskytovatel nečinný nebo nedostupný.
- Pro nastavení poskytněte `omarchy-install-dictation-<backend>`; spouští ho `omarchy default dictation <backend>`. Nakonfiguruje poskytovatele a po úspěšném nastavení zavolá `omarchy-dictation-use <backend>`, čímž zastaví předchozí backend a uloží výběr.
- Názvy backendů používají malá písmena, číslice a spojovníky.
- Přidejte položku do nabídky Defaults prostřednictvím rozšíření nabídky Omarchy, která bude volat daný výběr.
- Volitelná integrace s desktopem může být umístěna v `${XDG_CONFIG_HOME:-$HOME/.config}/<backend>/shortcuts.lua`.
