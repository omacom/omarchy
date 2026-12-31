# Extrakce textu a diktování

Dva způsoby, jak získat text bez psaní: vytáhnout ho z čehokoli na obrazovce, nebo ho namluvit.

### Extrakce textu

Stiskněte `Super + Ctrl + Print Screen` a vyberte oblast na obrazovce pro extrakci textu. Tesseract, open source engine pro OCR (rozpoznávání textu), pak tento výběr rychle převede na text a umístí ho do schránky. Pak už jen stisknete `Super + V` pro vložení. Najdete to také pod _Trigger > Capture_ v menu Omarchy, spolu s ostatními [nástroji pro zachytávání](14-screenshots-recording.md).

Je to velmi užitečné pro získávání adres z patiček obrázků nebo telefonních čísel vložených do titulků webových stránek.

![Oznámení potvrzující, že text z výběru byl zkopírován do schránky](images/text-extraction.webp)

### Diktování

Podržte `Right Alt` a mluvte a nadiktovaný text se objeví v zaměřené vstupní oblasti. Nebo stisknutím `Alt + Space` diktování spusťte a opětovným stisknutím ho zastavte.

Podporovány jsou tři backendy pro diktování (programy, které provádějí přepis) a stejné klávesové zkratky fungují s každým z nich. Jeden si vyberte přes _Nastavení > Diktování > Engine_ v menu Omarchy. Výběr backendu ho v případě potřeby nainstaluje a nastaví jako výchozí pro diktování.

| Backend | Jak funguje | Nastavení |
| --- | --- | --- |
| [Superwhisper](https://superwhisper.com/) | Výchozí při čerstvých instalacích ve všech ostatních jazycích, kde ho první stisknutí `Alt + Space` nainstaluje (stažení 65MB). Používá cloudové zpracování bez stahování offline modelů | Jeho vlastní okno nastavení, ve kterém si zvolíte cloudové nebo lokální zpracování. Aktuální ho udržuje `omarchy update` |
| [Omarchy](https://github.com/omacom/omarchy-dictation) | Výchozí při čerstvých instalacích v arabštině, čínštině, nizozemštině, angličtině, francouzštině, němčině, řečtině, italštině, japonštině, korejštině, polštině, portugalštině, španělštině a vietnamštině a sám pozná, kterým z nich mluvíte. Běží zcela na vašem počítači, bez účtu nebo služby na pozadí. Stažení 430MB, plus asi 440MB na Intel Panther Lake, kde běží na NPU. Odstraňuje také „hm“ a falešné začátky | Není potřeba nic nastavovat. Zapíše vše naráz, když skončíte, nebo průběžně při mluvení s _Nastavení > Diktování > Živě_. Názvy v okně, do kterého diktujete, vyjdou správně, protože okno čte, zatímco mluvíte, aniž by cokoli ukládal nebo odesílal. Další názvy a termíny, ve kterých chybuje, uveďte pod _Nastavení > Diktování > Slova_, jeden na řádek. Když poslouchá, hudba a videa se pozastaví, v horní liště se zobrazí ikona mikrofonu a záře sleduje váš hlas podél spodního okraje okna |
| [Hex](https://anoma.ly/hex/) | Běží na vašem počítači. Během nastavení si stáhne svůj model řeči a běží jako uživatelská služba `hex.service` | Jeho okno otevřete přes ikonu v zásobníku v horní liště nebo spuštěním `hex` a změníte v něm model a další nastavení |

Spuštěním `omarchy default dictation` zjistíte, který je vybraný.

Pár věcí, které je dobré o klávesách vědět:

- `Right Alt` spustí diktování i při použití spolu s dalším modifikátorem, takže pro klávesové zkratky, které potřebují Alt, používejte `Left Alt`.
- Na rozloženích klávesnice, kde je `Right Alt` AltGr, včetně případů, kdy je takové rozložení jedním z těch, na které přepínáte, ho pro diktování na okamžik podržte samotné. AltGr stisknutý spolu s jinou klávesou stále zapíše svůj znak.
- Výběr Superwhisperu vypne jeho vlastní klávesovou zkratku pro podržení a nastaví jeho vlastní přepínač na `Ctrl + Alt + Space`, čímž ho udrží oddělený od nahrávacích kláves Omarchy. Superwhisper vyžaduje alespoň jednu vlastní nahrávací klávesovou zkratku a jeho klávesová zkratka pro zrušení zůstává k dispozici. V `~/.config/hypr/` není potřeba žádná konfigurace Superwhisperu.
- Pokud jste diktování nastavili předtím, než se `Alt + Space` stalo výchozím, možná stále máte `F9` pro push-to-talk nebo `Super + Ctrl + X` pro přepínání diktování. Panel agentů používá také `Super + Ctrl + X`. Chcete-li tyto klávesy uvolnit pro aplikace a panel, odstraňte všechny starší vazby diktování pod _Nastavení > Klávesnice > Klávesové zkratky_.

Pro vlastní klávesové zkratky a skripty používejte `omarchy dictation start`, `omarchy dictation stop` a `omarchy dictation toggle`. Vybraný backend se postará o nahrávání a přepis.

### Přidání dalšího backendu

Další backendy se mohou integrovat bez změn v Omarchy:

- Poskytněte spustitelný soubor s názvem `omarchy-dictation-<backend>` na `PATH`, který přijímá `start`, `stop` a `toggle`, rychle se vrací a při selhání vrací nenulový stav. `stop` musí uspět, když je poskytovatel nečinný nebo nedostupný.
- Poskytněte `omarchy-install-dictation-<backend>` pro nastavení; spouští ho `omarchy default dictation <backend>`. Nakonfiguruje poskytovatele a po úspěšném nastavení zavolá `omarchy-dictation-use <backend>`, což zastaví předchozí backend a uloží výběr.
- Názvy backendů používají malá písmena, číslice a spojovníky.
- Přidejte položku menu pod `setup.dictation.engine` prostřednictvím rozšíření menu Omarchy pro zavolání tohoto voliče.
- Volitelná integrace s plochou může být v `${XDG_CONFIG_HOME:-$HOME/.config}/<backend>/shortcuts.lua`.
