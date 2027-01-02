# Extrakce textu a diktování

Dva způsoby, jak získat text bez psaní: vytáhnout ho z čehokoli na obrazovce, nebo ho nadiktovat.

### Extrakce textu

Stiskni `Super + Ctrl + Print Screen` a vyber oblast na obrazovce pro extrakci textu. Tesseract, open source OCR (engine pro rozpoznávání textu), pak ten výběr rychle převede na text a vloží ho do schránky. Pak stačí stisknout `Super + V` a vložit ho. Najdeš to taky v nabídce Omarchy pod _Spouštěč > Zachycení_, spolu se zbytkem [nástrojů pro zachycení](14-screenshots-recording.md).

Tohle se hodně hodí na tahání adres z patiček obrázků nebo telefonních čísel zapuštěných do titulků webů.

![Oznámení potvrzující, že text z výběru byl zkopírován do schránky](images/text-extraction.webp)

### Diktování

Drž `Right Alt` a mluv, a nadiktovaný text se objeví ve zaměřené vstupní oblasti. Nebo stiskni `Alt + Space` pro zahájení diktování a znovu pro zastavení.

Podporované jsou dva backendy pro diktování (programy, které provádějí přepis) a s oběma fungují stejné klávesové zkratky. Jeden si vyber v nabídce Omarchy pod _Nastavení > Diktování > Engine_. Výběrem backendu ho nainstaluješ, pokud je to potřeba, a nastavíš ho jako výchozí pro diktování.

| Backend | Jak funguje | Nastavení |
| --- | --- | --- |
| [Superwhisper](https://superwhisper.com/) | Výchozí na čerstvých instalacích v každém jiném jazyce, kde ho první stisknutí `Alt + Space` nainstaluje (stáhne se 65MB). Používá cloudové zpracování bez stahování offline modelů | Jeho vlastní okno nastavení, kde si vybíráš cloudové nebo lokální zpracování. Aktualizuje ho `omarchy update` |
| [Omarchy](https://github.com/omacom/omarchy-dictation) | Výchozí na čerstvých instalacích v arabštině, čínštině, nizozemštině, angličtině, francouzštině, němčině, řečtině, italštině, japonštině, korejštině, polštině, portugalštině, španělštině a vietnamštině a sám pozná, kterým z nich mluvíš. Běží zcela na tvém počítači, bez účtu nebo služby na pozadí. Stáhne se 430MB, plus asi 440MB na Intel Panther Lake, kde běží na NPU. Taky vynechává „ehm“ a falešné začátky | Není potřeba nic nastavovat. Píše všechno najednou, když přestaneš, nebo průběžně během mluvení s _Nastavení > Diktování > Živě_. Jména v okně, do kterého diktuješ, vycházejí správně, protože během mluvení čte okno, aniž by cokoli ukládal nebo odesílal. Další jména a pojmy, které splete, uveď pod _Nastavení > Diktování > Slova_, jedno na řádek. Zatímco poslouchá, hudba a videa se pozastaví, v horní liště se ukáže ikona mikrofonu a podél spodní části okna sleduje tvůj hlas záře |

Spuštěním `omarchy default dictation` zjistíš, který je vybraný.

Několik věcí, které je dobré vědět o klávesách:

- `Right Alt` taky spouští diktování, když ho použiješ spolu s dalším modifikátorem, takže pro zkratky, které potřebují Alt, používej `Left Alt`.
- Na rozloženích klávesnice, kde je `Right Alt` AltGr, včetně případů, kdy je takové rozložení jedno z těch, na která přepínáš, ho na chvíli podrž samostatně, abys mohl diktovat. AltGr stisknutý spolu s jinou klávesou dál píše svůj znak.
- Výběr Superwhisper vypne jeho vlastní klávesovou zkratku pro držení a nastaví jeho vlastní přepínač na `Ctrl + Alt + Space`, takže zůstane oddělený od nahrávacích kláves Omarchy. Superwhisper vyžaduje aspoň jednu vlastní nahrávací klávesovou zkratku a jeho klávesová zkratka pro zrušení zůstává dostupná. V `~/.config/hypr/` není potřeba žádná konfigurace Superwhisper.
- Pokud jsi diktování nastavoval předtím, než se `Alt + Space` stalo výchozím, možná pořád máš `F9` pro push-to-talk nebo `Super + Ctrl + X` pro přepínání diktování. Panel agentů taky používá `Super + Ctrl + X`. Abys tyto klávesy uvolnil pro aplikace a panel, odstraň všechny staré vazby diktování pod _Nastavení > Klávesnice > Klávesové zkratky_.

Pro vlastní klávesové zkratky a skripty používej `omarchy dictation start`, `omarchy dictation stop` a `omarchy dictation toggle`. Vybraný backend se postará o nahrávání a přepis.

### Přidání dalšího backendu

Další backendy se můžou integrovat bez změn Omarchy:

- Poskytni spustitelný soubor s názvem `omarchy-dictation-<backend>` na `PATH`, který přijímá `start`, `stop` a `toggle` a okamžitě se vrací, při selhání s nenulovým stavem. `stop` musí uspět, když je poskytovatel nečinný nebo nedostupný.
- Poskytni `omarchy-install-dictation-<backend>` pro nastavení; spouští ho `omarchy default dictation <backend>`. Nakonfiguruje poskytovatele a po úspěšném nastavení zavolá `omarchy-dictation-use <backend>`, což zastaví předchozí backend a uloží výběr.
- Názvy backendů používají malá písmena, číslice a spojovníky.
- Přidej položku nabídky pod `setup.dictation.engine` prostřednictvím rozšíření nabídky Omarchy, která bude volat ten selektor.
- Volitelná integrace s desktopem může žít v `${XDG_CONFIG_HOME:-$HOME/.config}/<backend>/shortcuts.lua`.
