# Snímky obrazovky a nahrávání

Vše, co můžete sebrat z obrazovky, visí na klávese Print Screen. Samotná klávesa pořídí snímek a modifikátory pořídí nahrávku, barvu nebo text uvnitř oblasti. Pokud vaše klávesnice klávesu Print Screen vůbec nemá, `Super + Ctrl + Alt + C` pořídí stejný snímek obrazovky a `Super + Ctrl + C` otevře celou sadu jako nabídku.

| Klávesová zkratka | Funkce |
| ------ | -------- |
| `Print Screen` | Snímek obrazovky |
| `Super + Ctrl + Alt + C` | Snímek obrazovky |
| `Alt + Print Screen` | Nahrávání obrazovky (nebo zastavení právě běžícího) |
| `Super + Shift + Ctrl + Alt + C` | Nahrávání obrazovky bez zvuku, s přeskočením nabídky (dalším stisknutím zastavíte) |
| `Super + Print Screen` | Výběr barvy |
| `Super + Ctrl + Print Screen` | Extrahovat text z oblasti |
| `Super + Ctrl + C` | Nabídka zachycení |
| `Super + Ctrl + .` | Překódovat obrázek nebo video |

## Snímky obrazovky

Stiskněte `Print Screen` (nebo `Super + Ctrl + Alt + C`) a Omasnap zachytí zaměřený monitor dřív, než se objeví jeho překryvná vrstva, takže se vám při míření nic neposune. Přetažením vyznačte libovolnou oblast, kliknutím na okno ho zachyťte, nebo kliknutím na volné místo zachyťte celý monitor. Stisknutím `S` před kreslením zachytíte posuvnou oblast. Změnili jste názor? Dalším stisknutím stejné klávesy Omasnap zavřete.

Po výběru oblasti Omasnap snímek uloží, zkopíruje ho do schránky a zobrazí oznámení s jeho miniaturou, stejně jako u uložené nahrávky obrazovky. Zvolte Open pro zobrazení uloženého snímku ve vašem prohlížeči obrázků, nebo Edit pro jeho anotaci.

Editor anotací umí kreslit šipky, čáry, tvary, zvýraznění, číslované značky, text a bezpečné redakce; oříznout nebo vyříznout část obrázku; provést OCR jeho textu; a přidat pozadí. V editoru stiskněte `Enter` pro zkopírování a uložení hotového PNG, `Ctrl + C` pro jeho zkopírování bez uložení, nebo `Ctrl + S` pro jeho uložení bez kopírování.

Uložené snímky obrazovky ve výchozím nastavení končí v `~/Pictures/Screenshots` s názvem jako `screenshot-2026-08-13_14-22-05-firefox.png`. Nastavte `OMASNAP_SCREENSHOT_DIR`, chcete-li použít jiný adresář — kde mají být proměnné prostředí relace, viz [časté dotazy](46-faq.md). Omasnap adresář vytvoří při uložení prvního snímku. Nastavte `[output] autosave = false` v `~/.config/omasnap/omasnap.conf`, chcete-li automatické ukládání vypnout; snímky se pak jen kopírují a zobrazují v náhledu po dobu 7 sekund, který můžete nechat na obrazovce jeho tlačítkem připnutí nebo `Ctrl + P`.

Z terminálu otevře `omarchy screenshot` stejnou překryvnou vrstvu a můžete si vybrat její výchozí režim: `omarchy capture screenshot region`, `windows`, `fullscreen` nebo `scroll`. Druhý argument `copy` nebo `save` odešle snímek rovnou do daného cíle. Chcete-li před výstupem upravovat, použijte `omarchy screenshot --editor=overlay` pro editor na celou obrazovku nebo `omarchy screenshot --editor=window` pro samostatné okno.

### Ovládání výběru z klávesnice

Když je výběr otevřený, vůbec nemusíte používat myš:

| Klávesa | Funkce |
| --- | -------- |
| `S` | Přepnout režim posuvné oblasti |
| `Super + Arrow keys` | Přesouvat se mezi okny v režimu oken |
| `Return` | Zachytit zvýrazněné okno |
| `Ctrl + A` | Zachytit celý zaměřený monitor |
| `R` | Obnovit poslední oblast nakreslenou v této relaci |
| `Esc` | Zavřít Omasnap |

Tyto vazby existují pouze po dobu, kdy je Omasnap otevřený, takže nemohou kolidovat s ničím ve vaší vlastní konfiguraci.

## Nahrávání obrazovky

`Alt + Print Screen` otevře _Trigger > Capture > Screenrecord_, kde se vás zeptá, co chcete mít na zvukové stopě: žádný zvuk, zvuk plochy, plochu plus mikrofon, nebo plochu plus mikrofon plus webkameru. Poslední možnost se zobrazí, jen pokud máte skutečně připojenou kameru. Vyberte jednu a výběr nahrávání v Omarchy vám umožní přetažením vyznačit oblast nebo kliknout na okno či monitor. Chcete-li nabídku přeskočit a hned nahrávat bez zvuku, stiskněte `Super + Shift + Ctrl + Alt + C`.

Nahrávání běží na gpu-screen-recorder, který kóduje na GPU při 60fps a v případě potřeby se vrátí k CPU. Cokoli většího než 4K se nahrává ve 4K, takže soubor přehrajete všude. Na GPU, které nepodporuje, jako je Apple Silicon, Omarchy místo toho nahrává pomocí wf-recorder. Výsledkem je MP4 v `~/Videos` s názvem `screenrecording-2026-08-13_14-22-05.mp4`. Nastavte `OMARCHY_SCREENRECORD_DIR`, chcete-li to změnit — ale všimněte si, že na rozdíl od adresáře pro snímky obrazovky musí tento již existovat, jinak nahrávání odmítne začít.

Během nahrávání se v liště objeví malý indikátor. Kliknutím na něj nahrávání zastavíte. Zastavit můžete také opětovným stisknutím `Alt + Print Screen` nebo položkou _Stop Screenrecording_ v _Trigger > Capture > Screenrecord_, která se zobrazí pouze tehdy, když se skutečně něco nahrává.

Zastavení před předáním souboru provede trochu úklidu: první snímek se ořízne a pokud je přítomen zvuk, normalizuje se na -14 LUFS, přičemž lupnutí zachycení PipeWire na samém začátku se ztlumí. Poté se objeví oznámení s miniaturou z nahrávky. Zvolte _Open_ pro přehrání souboru v Omaview, nebo _Cut_ pro jeho oříznutí v Omacut.

### Překryvná vrstva webkamery

Když nahráváte s webkamerou, kamera se objeví jako připnuté, oříznuté okno na výšku v pravém dolním rohu toho, co nahráváte. Pokud zakrývá něco, co potřebujete, změňte jeho velikost za běhu:

| Klávesová zkratka | Funkce |
| ------ | -------- |
| `Super + Alt + [` | Zmenšit překryvnou vrstvu webkamery |
| `Super + Alt + ]` | Zvětšit překryvnou vrstvu webkamery |

K dispozici jsou tři velikosti — malá, střední a velká — a klávesové zkratky mezi nimi přepínají. Střední je výchozí. Jsou úměrné nahrávce, takže kamera zabírá stejný podíl snímku, ať nahráváte 1080p monitor, nebo 6K monitor. A pokud jste nahrávali oblast, a ne celý displej, překryvná vrstva se ukotví k rohu dané oblasti, a ne monitoru, takže zůstane uvnitř záběru.

Můžete ji také volat přímo pomocí `omarchy-capture-webcam-resize small`, nebo `reset` pro návrat ke střední velikosti.

## Text, QR kódy a barvy

`Super + Ctrl + Print Screen` vybere oblast a provede její OCR do schránky. Tomu se řádně věnuje [Extrakce textu a diktování](11-text-extraction-dictation.md).

_Trigger > Capture > QR Code_ dělá stejný trik pro QR kódy. Vyberte oblast s kódem a dekódovaná hodnota se dostane do schránky. Hledá pouze QR kódy — hustý obsah obrazovky má jinak ve zvyku falešně pozitivně vycházet jako čárový kód. Stojí za to vědět: dekódovaná hodnota jde do schránky a nikam jinam. Nevytiskne se, není v oznámení a je označená jako citlivá, takže nezůstane v [historii schránky](08-unified-clipboard-history.md). QR kódy běžně nesou tajemství — například URI `otpauth://` za nastavovacím kódem 2FA — a to v logu nechcete. Vkládání přesto funguje bez problémů.

`Super + Print Screen` (nebo _Trigger > Capture > Color_) promění kurzor v kapátko. Klikněte na cokoli na obrazovce a barva skončí ve schránce. Dalším stisknutím klávesové zkratky výběr opustíte, aniž byste něco vybrali.

## Překódování před sdílením

Nahrávka obrazovky ve 4K nebo syrové HEIC z telefonu je často příliš velká na to, aby se dala jen tak poslat. `Super + Ctrl + .` (nebo _Trigger > Transcode_) to řeší. Nabídne vám fuzzy výběr souborů nad `~/Pictures` a `~/Videos`, poté se zeptá na formát a velikost.

Obrázky jdou do jpg nebo png ve vysoké, střední nebo nízké kvalitě, které omezují šířku na 3160, 2160 a 1080 pixelů. Videa jdou do mp4 nebo animovaného gifu ve 4k, 1080p nebo 720p. Převedený soubor se zapíše vedle originálu s rozlišením v názvu — `demo-1080p.mp4` — a cesta se zkopíruje do schránky jako URI souboru, takže ho můžete vložit přímo do aplikace, která přijímá soubory přetažením.

Funguje to i z terminálu, pokud už víte, co chcete: `omarchy transcode ~/Videos/demo.mov mp4 1080p`. Existuje také `omarchy transcode ascii`, které promění obrázek v ASCII art — to je hlavně pro [budování značky](41-branding.md).

## Poslání někam dál

Jakmile máte soubor, `Super + Ctrl + S` otevře nabídku Share a odešle ho na jiné zařízení ve vaší síti přes LocalSend. K tomu viz [GUIs](22-guis.md).
