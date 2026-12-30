# Extrakce textu a diktování

Dva způsoby, jak získat text bez psaní: vytáhnout ho z čehokoli na obrazovce, nebo ho namluvit.

### Extrakce textu

Stiskněte `Super + Ctrl + Print Screen` a vyberte oblast na obrazovce pro extrakci textu. Tesseract, open source engine pro OCR (rozpoznávání textu), pak výběr rychle převede na text a umístí ho do schránky. Pak už jen stisknete `Super + V` a vložíte ho. Najdete to také pod _Trigger > Capture_ v nabídce Omarchy, spolu s ostatními [nástroji pro zachycení](14-screenshots-recording.md).

Hodí se to třeba na získávání adres z patiček obrázků nebo telefonních čísel vložených do titulků na webech.

![Oznámení potvrzující, že text z výběru byl zkopírován do schránky](images/text-extraction.webp)

### Diktování

Podržte `Right Alt` a mluvte, a nadiktovaný text se objeví ve vybraném vstupním poli. Nebo diktování spusťte stisknutím `Alt + Space` a opětovným stisknutím ho zastavte.

Podporovány jsou čtyři backendy pro diktování (programy, které zajišťují přepis) a stejné klávesové zkratky fungují s každým z nich. Vyberte si jeden přes _Setup > Defaults > Dictation_ v nabídce Omarchy. Výběrem backendu se backend v případě potřeby nainstaluje a nastaví jako výchozí pro diktování.

| Backend | Jak funguje | Nastavení |
| --- | --- | --- |
| [Superwhisper](https://superwhisper.com/) | Výchozí při nových instalacích ve všech ostatních jazycích, používá zpracování v cloudu bez stahování offline modelů | Vlastní okno nastavení, kde si vyberete zpracování v cloudu nebo lokálně. Aktuální ho udržuje `omarchy update` |
| [Omarchy](https://github.com/omacom/omarchy-dictation) | Výchozí při nových instalacích v arabštině, čínštině, nizozemštině, angličtině, francouzštině, němčině, řečtině, italštině, japonštině, korejštině, polštině, portugalštině, španělštině a vietnamštině, a sám pozná, kterým z nich mluvíte. Běží zcela na vašem počítači, bez účtu i bez služby na pozadí. Ke stažení má 430MB, plus asi 440MB na Intel Panther Lake, kde běží na NPU. Odstraňuje také výplňová „um“ a falešné začátky | Není potřeba nic nastavovat. Píše vše najednou, když přestanete, nebo průběžně při mluvení s `omarchy dictation live on`. Během poslechu se pozastaví hudba a videa, v horní liště se zobrazuje ikona mikrofonu a podél spodní části okna váš hlas sleduje záře |
| [Voxtype](https://voxtype.io/) | Běží na vašem počítači. Načte základní anglický model, který zabírá 150MB | Model změníte příkazem `voxtype setup model` a další nastavení v `~/.config/voxtype/config.toml` |
| [Hex](https://anoma.ly/hex/) | Běží na vašem počítači. Během nastavení si stáhne svůj model řeči a běží jako uživatelská služba `hex.service` | Jeho okno otevřete kliknutím na ikonu v zásobníku v horní liště nebo spuštěním `hex`, kde můžete změnit model a další nastavení |

Spuštěním `omarchy default dictation` zjistíte, který je vybraný.

Pár věcí, které se o klávesách vyplatí vědět:

- `Right Alt` spustí diktování i při použití s jiným modifikátorem, proto pro klávesové zkratky, které potřebují Alt, používejte `Left Alt`.
- Na rozloženích klávesnice, kde je `Right Alt` AltGr, včetně případů, kdy je takové rozložení jedním z těch, na která přepínáte, ho pro diktování na chvíli podržte samostatně. AltGr stisknutý spolu s jinou klávesou dál píše svůj znak.
- Výběr Superwhisper vypne jeho vlastní klávesovou zkratku pro podržení a nastaví jeho vlastní přepínač na `Ctrl + Alt + Space`, takže zůstává oddělený od kláves Omarchy pro nahrávání. Superwhisper vyžaduje alespoň jednu vlastní klávesovou zkratku pro nahrávání a jeho klávesová zkratka pro zrušení zůstává k dispozici. V `~/.config/hypr/` není potřeba žádná konfigurace Superwhisper.
- Pokud jste diktování nastavovali předtím, než se výchozím stalo `Alt + Space`, možná máte pro push-to-talk pořád `F9` nebo pro přepínání diktování `Super + Ctrl + X`. Panel agentů používá také `Super + Ctrl + X`. Chcete-li tyto klávesy uvolnit pro aplikace a pro panel, odstraňte všechny starší vazby diktování pod _Setup > Keyboard > Keybindings_.

Pro vlastní klávesové zkratky a skripty používejte `omarchy dictation start`, `omarchy dictation stop` a `omarchy dictation toggle`. Vybraný backend se postará o nahrávání a přepis.

### Přidání dalšího backendu

Další backendy se mohou integrovat bez změn v Omarchy:

- Poskytněte spustitelný soubor s názvem `omarchy-dictation-<backend>` na `PATH`, který přijímá `start`, `stop` a `toggle` a neprodleně se vrací, při selhání s nenulovým stavem. `stop` musí uspět, když je poskytovatel nečinný nebo nedostupný.
- Pro nastavení poskytněte `omarchy-install-dictation-<backend>`; spouští ho `omarchy default dictation <backend>`. Nakonfiguruje poskytovatele a po úspěšném nastavení zavolá `omarchy-dictation-use <backend>`, čímž zastaví předchozí backend a uloží výběr.
- Názvy backendů používají malá písmena, číslice a spojovníky.
- Přidejte položku do nabídky Defaults prostřednictvím rozšíření nabídky Omarchy, která tento výběr zavolá.
- Volitelná integrace s desktopem může žít v `${XDG_CONFIG_HOME:-$HOME/.config}/<backend>/shortcuts.lua`.
