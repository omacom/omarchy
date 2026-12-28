# Extrakce textu a diktování

Dva způsoby, jak získat text bez psaní: vytáhnout ho z čehokoli na obrazovce, nebo ho nadiktovat.

### Extrakce textu

Stiskněte `Super + Ctrl + Print Screen` a vyberte oblast na obrazovce pro extrakci textu. Tesseract, open source engine pro OCR (rozpoznávání textu), pak výběr rychle převede na text a umístí ho do schránky. Pak už jen stisknete `Super + V` a vložíte ho. Najdete to také v nabídce Omarchy pod _Trigger > Capture_, spolu se zbytkem [nástrojů pro snímání](14-screenshots-recording.md).

Je to velmi užitečné pro získávání adres z patiček obrázků nebo telefonních čísel vložených do titulků webových stránek.

![Oznámení potvrzující, že text z výběru byl zkopírován do schránky](images/text-extraction.webp)

### Diktování

Podržte `Right Alt` a mluvte, a nadiktovaný text se po uvolnění objeví v aktivní oblasti pro zadávání. Nebo stiskněte `Alt + Space` pro zahájení diktování a znovu pro jeho zastavení.

Podporovány jsou čtyři backendy pro diktování (programy, které provádějí přepis) a stejné klávesové zkratky fungují s každým z nich. Jeden si vyberete v nabídce Omarchy přes _Setup > Defaults > Dictation_. Výběr backendu ho v případě potřeby nainstaluje a nastaví jako výchozí pro diktování.

| Backend | Jak funguje | Nastavení |
| --- | --- | --- |
| [Superwhisper](https://superwhisper.com/) | Výchozí při nových instalacích, používá cloudové zpracování bez stahování offline modelů | Jeho vlastní okno nastavení, kde si vybíráte cloudové nebo lokální zpracování. Aktualizuje ho `omarchy update` |
| [Omarchy](https://github.com/omacom/omarchy-dictation) | Běží zcela na vašem počítači, bez účtu nebo služby na pozadí. Stažení o velikosti 420MB. Odstraňuje také „ehm“ a falešné začátky, pouze v angličtině | Není co nastavovat. Ikona mikrofonu se zobrazuje v horní liště, zatímco poslouchá |
| [Voxtype](https://voxtype.io/) | Běží na vašem počítači. Načte základní anglický model, který zabírá 150MB | Model změníte pomocí `voxtype setup model` a další nastavení v `~/.config/voxtype/config.toml` |
| [Hex](https://anoma.ly/hex/) | Běží na vašem počítači. Při nastavení si stáhne svůj model řeči a běží jako uživatelská služba `hex.service` | Jeho okno otevřete z ikony v oznamovací oblasti v horní liště nebo spuštěním `hex` a změníte model a další nastavení |

Spuštěním `omarchy default dictation` zjistíte, který je vybraný.

Několik věcí, které je dobré vědět o klávesách:

- `Right Alt` také spustí diktování, když se použije spolu s jiným modifikátorem, takže pro klávesové zkratky, které potřebují Alt, používejte `Left Alt`.
- Na rozloženích klávesnice, kde je `Right Alt` AltGr, včetně případů, kdy je takové rozložení jedním z těch, na která přepínáte, ho pro diktování na okamžik podržte samotné. AltGr stisknutý spolu s jinou klávesou stále napíše svůj znak.
- Výběr Superwhisper zakáže jeho vlastní klávesovou zkratku pro podržení a nastaví jeho vlastní přepínač na `Ctrl + Alt + Space`, takže zůstane oddělený od kláves Omarchy pro nahrávání. Superwhisper vyžaduje alespoň jednu vlastní klávesovou zkratku pro nahrávání a jeho klávesová zkratka pro zrušení zůstává k dispozici. V `~/.config/hypr/` není potřeba žádná konfigurace Superwhisper.
- Pokud jste diktování nastavili předtím, než se `Alt + Space` stalo výchozím, možná stále máte `F9` pro mluvení při podržení klávesy nebo `Super + Ctrl + X` pro přepínání diktování. Panel agentů také používá `Super + Ctrl + X`. Abyste tyto klávesy uvolnili pro aplikace a panel, odstraňte všechna starší přiřazení kláves pro diktování pod _Setup > Keyboard > Keybindings_.

Pro vlastní klávesové zkratky a skripty použijte `omarchy dictation start`, `omarchy dictation stop` a `omarchy dictation toggle`. Vybraný backend se postará o nahrávání a přepis.

### Přidání dalšího backendu

Další backendy se mohou integrovat bez změny Omarchy:

- Poskytněte spustitelný soubor s názvem `omarchy-dictation-<backend>` v `PATH`, který přijímá `start`, `stop` a `toggle` a okamžitě se vrací, při selhání s nenulovým stavem. `stop` musí uspět, když je poskytovatel nečinný nebo nedostupný.
- Pro nastavení poskytněte `omarchy-install-dictation-<backend>`; spustí ho `omarchy default dictation <backend>`. Nakonfiguruje poskytovatele a po úspěšném nastavení zavolá `omarchy-dictation-use <backend>`, což zastaví předchozí backend a uloží výběr.
- Názvy backendů používají malá písmena, číslice a pomlčky.
- Přidejte položku nabídky Defaults prostřednictvím rozšíření nabídky Omarchy, která bude volat tento selektor.
- Volitelná integrace s plochou může být v `${XDG_CONFIG_HOME:-$HOME/.config}/<backend>/shortcuts.lua`.
