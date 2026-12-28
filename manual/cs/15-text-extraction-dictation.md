# Extrakce textu a diktování

Dva způsoby, jak získat text bez psaní na klávesnici: vytáhnout ho z čehokoli na obrazovce, nebo ho vyslovit.

### Extrakce textu

Stisknutím `Super + Ctrl + Print Screen` vyberete oblast na obrazovce pro extrakci textu. Tesseract, open source OCR (nástroj pro rozpoznávání textu), pak tento výběr rychle převede na text a umístí ho do schránky. Pak už jen stisknete `Super + V` pro vložení. Najdete to také pod _Spouštěč > Zachycení_ v nabídce Omarchy, spolu s ostatními [nástroji pro zachycení](14-screenshots-recording.md).

To je velmi užitečné pro získávání adres ze zápatí obrázků nebo telefonních čísel vložených do nadpisů na webových stránkách.

![Oznámení potvrzující, že text z výběru byl zkopírován do schránky](images/text-extraction.webp)

### Diktování

Podržte `Right Alt` a mluvte, a nadiktovaný text se po puštění klávesy objeví v aktivní oblasti pro zadávání textu. Nebo stiskněte `Alt + Space` pro zahájení diktování a znovu pro jeho ukončení.

Podporovány jsou čtyři backendy pro diktování (programy, které provádějí přepis) a stejné klávesové zkratky fungují se všemi. Jeden si vyberete přes _Nastavení > Výchozí > Diktování_ v nabídce Omarchy. Výběr backendu ho v případě potřeby nainstaluje a nastaví jako výchozí pro diktování.

| Backend | Jak funguje | Nastavení |
| --- | --- | --- |
| [Superwhisper](https://superwhisper.com/) | Výchozí při čerstvých instalacích, používá cloudové zpracování bez stahování offline modelů | Jeho vlastní okno nastavení, kde si zvolíte cloudové nebo lokální zpracování. Udržuje ho aktuální `omarchy update` |
| [Omarchy](https://github.com/omacom/omarchy-dictation) | Běží zcela na vašem počítači, bez účtu ani služby na pozadí. Stahování o velikosti 420MB. Také odstraňuje „um“ a falešné začátky, pouze v angličtině | Není potřeba nic nastavovat. Během poslechu se v horní liště zobrazuje ikona mikrofonu a podél dolní části okna proudí záře podle vašeho hlasu |
| [Voxtype](https://voxtype.io/) | Běží na vašem počítači. Načítá základní anglický model, který zabírá 150MB | Model změníte pomocí `voxtype setup model` a další nastavení v `~/.config/voxtype/config.toml` |
| [Hex](https://anoma.ly/hex/) | Běží na vašem počítači. Během nastavení si stáhne svůj model řeči a běží jako uživatelská služba `hex.service` | Jeho okno otevřete z ikony na systémové liště v horní liště nebo spuštěním `hex`, kde změníte model a další nastavení |

Spuštěním `omarchy default dictation` zjistíte, který backend je vybraný.

Několik věcí, které je dobré o klávesách vědět:

- `Right Alt` spustí diktování i při použití společně s jiným modifikátorem, takže pro klávesové zkratky, které potřebují Alt, používejte `Left Alt`.
- Na rozloženích klávesnice, kde je `Right Alt` AltGr, včetně případů, kdy je takové rozložení jedním z těch, na které přepínáte, ho pro diktování na chvíli podržte samostatně. AltGr stisknutý společně s jinou klávesou stále zapíše svůj znak.
- Výběr Superwhisperu vypne jeho vlastní klávesovou zkratku pro podržení a nastaví jeho vlastní přepínač na `Ctrl + Alt + Space`, takže zůstane oddělený od nahrávacích kláves Omarchy. Superwhisper vyžaduje alespoň jednu vlastní nahrávací klávesovou zkratku a jeho klávesová zkratka pro zrušení zůstává k dispozici. V `~/.config/hypr/` není potřeba žádná konfigurace Superwhisperu.
- Pokud jste si diktování nastavili dříve, než se `Alt + Space` stalo výchozím, možná stále máte `F9` pro push-to-talk nebo `Super + Ctrl + X` pro přepínání diktování. Panel agentů také používá `Super + Ctrl + X`. Chcete-li tyto klávesy uvolnit pro aplikace a panel, odstraňte všechny starší vazby diktování pod _Nastavení > Klávesnice > Klávesové zkratky_.

Pro vlastní klávesové zkratky a skripty používejte `omarchy dictation start`, `omarchy dictation stop` a `omarchy dictation toggle`. Vybraný backend se postará o nahrávání a přepis.

### Přidání dalšího backendu

Další backendy se mohou integrovat bez změny Omarchy:

- Poskytněte spustitelný soubor s názvem `omarchy-dictation-<backend>` v `PATH`, který přijímá `start`, `stop` a `toggle` a okamžitě se vrací, při selhání s nenulovým stavem. `stop` musí uspět, když je poskytovatel nečinný nebo nedostupný.
- Pro nastavení poskytněte `omarchy-install-dictation-<backend>`; spouští ho `omarchy default dictation <backend>`. Nakonfiguruje poskytovatele a po úspěšném nastavení zavolá `omarchy-dictation-use <backend>`, což zastaví předchozí backend a uloží výběr.
- Názvy backendů používají malá písmena, číslice a spojovníky.
- Přidejte položku do nabídky Výchozí prostřednictvím rozšíření nabídky Omarchy, která bude volat tento nástroj pro výběr.
- Volitelná integrace s pracovním prostředím může být umístěna v `${XDG_CONFIG_HOME:-$HOME/.config}/<backend>/shortcuts.lua`.
