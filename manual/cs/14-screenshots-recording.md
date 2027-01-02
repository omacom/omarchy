# Snímky obrazovky a nahrávání

Všechno, co můžete sejmout z obrazovky, visí na klávese `Print Screen`. Jedna klávesa sama pořídí snímek a modifikátory pořídí nahrávku, barvu nebo text uvnitř oblasti. Pokud vaše klávesnice klávesu `Print Screen` vůbec nemá, `Super + Ctrl + Alt + C` pořídí stejný snímek obrazovky a `Super + Ctrl + C` otevře celou sadu jako nabídku.

| Klávesová zkratka | Funkce |
| ------ | -------- |
| `Print Screen` | Snímek obrazovky |
| `Super + Ctrl + Alt + C` | Snímek obrazovky |
| `Alt + Print Screen` | Nahrávání obrazovky (nebo zastavení právě běžícího) |
| `Super + Shift + Ctrl + Alt + C` | Nahrávání obrazovky bez zvuku, bez nabídky (opětovným stiskem zastavíte) |
| `Super + Print Screen` | Výběr barvy |
| `Super + Ctrl + Print Screen` | Extrahovat text z oblasti |
| `Super + Ctrl + C` | Nabídka zachytávání |
| `Super + Ctrl + .` | Překódovat obrázek nebo video |

## Snímky obrazovky

Stiskněte `Print Screen` (nebo `Super + Ctrl + Alt + C`) a Omasnap, nástroj Omarchy pro snímky obrazovky, zachytí monitor, na kterém je fokus, ještě předtím, než se objeví jeho překryvná vrstva, takže se vám při míření nic neposune. Přetažením vyznačte libovolnou oblast, kliknutím na okno zachyťte okno, nebo kliknutím na volné místo zachyťte celý monitor. Stiskem `S` před kreslením zachytíte posouvající se oblast. Rozmysleli jste si to? Stejnou klávesou Omasnap zase zavřete.

Po výběru oblasti Omasnap snímek uloží, zkopíruje ho do schránky a zobrazí oznámení s jeho miniaturkou, stejně jako u uložené nahrávky obrazovky. Zvolte Open, chcete-li uložený snímek zobrazit v prohlížeči obrázků, nebo Edit, chcete-li ho opatřit poznámkami.

Editor poznámek umí kreslit šipky, čáry, tvary, zvýraznění, číslované značky, text a bezpečné redakce. Umí také obrázek oříznout nebo z něj část vystřihnout, extrahovat z něj text a přidat pozadí. V editoru stiskněte `Return` pro zkopírování a uložení hotového PNG, `Ctrl + C` pro zkopírování bez uložení, nebo `Ctrl + S` pro uložení bez kopírování.

Uložené snímky obrazovky končí ve výchozím nastavení v `~/Pictures/Screenshots`, s názvem jako `screenshot-2026-08-13_14-22-05-firefox.png`. Chcete-li použít jiný adresář, nastavte proměnnou prostředí `OMASNAP_SCREENSHOT_DIR`. Kam proměnné prostředí patří, najdete v [častých dotazech](51-faq.md). Omasnap adresář vytvoří, když ukládá první snímek. Automatické ukládání vypnete nastavením `[output] autosave = false` v `~/.config/omasnap/omasnap.conf`; snímky se pak jen kopírují a zobrazí se v náhledu na 7 sekund, který můžete nechat na obrazovce pomocí tlačítka připnutí nebo `Ctrl + P`.

Z terminálu otevře `omarchy screenshot` stejnou překryvnou vrstvu a můžete si zvolit její počáteční režim: `omarchy capture screenshot region`, `windows`, `fullscreen` nebo `scroll`. Druhý argument `copy` nebo `save` odešle snímek rovnou do daného cíle. Chcete-li před výstupem upravovat, použijte `omarchy screenshot --editor=overlay` pro editor přes celou obrazovku nebo `omarchy screenshot --editor=window` pro samostatné okno.

### Ovládání výběru z klávesnice

Dokud je výběr otevřený, nemusíte vůbec používat myš:

| Klávesa | Funkce |
| --- | -------- |
| `S` | Přepnout režim posouvající se oblasti |
| `Super + Arrow keys` | Pohyb mezi okny v režimu Window |
| `Return` | Zachytit zvýrazněné okno |
| `Ctrl + A` | Zachytit celý monitor, na kterém je fokus |
| `R` | Obnovit poslední oblast nakreslenou v této relaci |
| `Esc` | Zavřít Omasnap |

Tyto vazby existují jen po dobu, kdy je Omasnap otevřený, takže nemohou kolidovat s ničím ve vaší vlastní konfiguraci.

## Nahrávání obrazovky

`Alt + Print Screen` otevře _Trigger > Capture > Screenrecord_, kde se vás zeptá, co chcete mít na zvukové stopě: žádný zvuk, zvuk pracovní plochy, pracovní plochu plus mikrofon, nebo pracovní plochu plus mikrofon plus webkameru. Ta poslední možnost se zobrazí jen tehdy, pokud máte skutečně připojenou kameru. Jednu si vyberte a výběr nahrávání v Omarchy vám umožní přetažením vyznačit oblast nebo kliknout na okno či monitor. Chcete-li nabídku přeskočit a hned nahrávat bez zvuku, stiskněte `Super + Shift + Ctrl + Alt + C`.

Výsledkem je MP4 v `~/Videos` s názvem `screenrecording-2026-08-13_14-22-05.mp4`. To můžete změnit nastavením `OMARCHY_SCREENRECORD_DIR`, ale pozor: na rozdíl od adresáře pro snímky obrazovky musí tento adresář už existovat, jinak se nahrávání odmítne spustit.

Nahrávání běží na gpu-screen-recorder, který kóduje na GPU při 60fps a v případě potřeby se vrátí k CPU. Vše větší než 4K se nahrává ve 4K, takže se soubor přehraje všude. Na GPU, které nepodporuje, například na Apple Silicon, nahrává Omarchy místo toho pomocí wf-recorder.

Během nahrávání se v horní liště objeví malý indikátor. Nahrávání zastavíte kliknutím na něj. Zastavit můžete také opětovným stiskem `Alt + Print Screen`, nebo položkou _Stop Screenrecording_ v _Trigger > Capture > Screenrecord_, která se zobrazí jen tehdy, když se skutečně něco nahrává.

Zastavení před předáním souboru udělá trochu pořádku: ořízne první snímek a pokud je přítomen zvuk, vyrovná jeho hlasitost (na -14 LUFS) a ztlumí prasknutí hned na začátku. Poté se objeví oznámení s miniaturkou z nahrávky. Zvolte _Open_, chcete-li soubor přehrát v Omaview, nebo _Cut_, chcete-li ho oříznout v Omacut.

### Viditelné klávesové zkratky

Děláte screencast? Zapněte _Trigger > Toggle > Visible Hotkeys On_ (nebo spusťte `omarchy toggle visible-hotkeys`) a každá klávesová zkratka, kterou stisknete, se na obrazovce zobrazí jako řada kláves. Zobrazují se jen kombinace se `Super`, `Ctrl` nebo `Alt`, nikdy to, co píšete, takže heslo v nahrávce neskončí. _Visible Hotkeys Off_ na stejném místě to zase vypne.

### Překryvná vrstva webkamery

Když nahráváte s webkamerou, kamera se objeví jako připnuté, oříznuté okno s portrétem v pravém dolním rohu toho, co nahráváte. Pokud zakrývá něco, co potřebujete, změňte jeho velikost za chodu:

| Klávesová zkratka | Funkce |
| ------ | -------- |
| `Super + Alt + [` | Zmenšit překryvnou vrstvu webkamery |
| `Super + Alt + ]` | Zvětšit překryvnou vrstvu webkamery |

Existují tři velikosti (malá, střední a velká) a klávesové zkratky mezi nimi přepínají po krocích. Výchozí je střední. Jsou úměrné nahrávce, takže kamera zabírá stejnou část snímku, ať nahráváte monitor 1080p, nebo 6K. A pokud jste nahrávali oblast, a ne celý displej, překryvná vrstva se ukotví do rohu dané oblasti, a ne monitoru, takže zůstane uvnitř záběru.

Můžete ji také vyvolat přímo pomocí `omarchy capture webcam resize small` nebo `reset` pro návrat ke střední.

## Sdílení obrazovky při hovoru

Když v videohovoru stisknete tlačítko sdílení, ať už je to v Google Meet, Zoom, Teams nebo Slack v prohlížeči nebo jako webová aplikace, Omarchy otevře vlastní výběr a zeptá se, co má druhá strana vidět. Řídí se vaším motivem a zobrazuje náhled každé volby.

1. Začněte sdílet z hovoru, stejně jako na jakémkoli jiném systému.
2. Vyberte, co sdílet: jednu z vašich obrazovek (na této kartě se výběr otevírá), jedno okno, nebo oblast, kterou přetažením vyznačíte.
3. Klikněte na náhled. Stačí jedno kliknutí.

Sdílení zastavíte ze samotného hovoru.

Stejný výběr se objeví u každé další aplikace, která požádá o zachycení vaší obrazovky.

## Text, QR kódy a barvy

`Super + Ctrl + Print Screen` vybere oblast a text v ní vloží do schránky. Tomu se věnuje [extrakce textu](15-text-extraction-dictation.md#text-extraction).

_Trigger > Capture > QR Code_ dělá stejný trik pro QR kódy. Vyberte oblast s kódem a dekódovaná hodnota se dostane do schránky. Hledá jen QR kódy, ne jiné čárové kódy.

Dekódovaná hodnota jde do schránky a nikam jinam. Nevypisuje se, není v oznámení a nezůstává v [historii schránky](11-unified-clipboard-history.md#clipboard-history). QR kódy běžně nesou tajemství, jako je nastavovací kód pro dvoufaktorové ověřování, a to v logu nechcete. Vkládání přesto funguje bez problémů.

`Super + Print Screen` (nebo _Trigger > Capture > Color_) promění kurzor v kapátko. Klikněte na cokoli na obrazovce a barva skončí ve schránce. Opětovným stiskem klávesové zkratky se vrátíte zpět bez výběru.

## Překódování před sdílením

Nahrávka obrazovky ve 4K nebo surové HEIC z telefonu je často příliš velké na to, abyste ho jen tak poslali. `Super + Ctrl + .` (nebo _Trigger > Transcode_) to vyřeší. Nabídne vám fuzzy výběr souboru nad `~/Pictures` a `~/Videos` a pak se zeptá na formát a velikost.

Obrázky jdou do jpg nebo png ve vysoké, střední nebo nízké kvalitě, které omezují šířku na 3160, 2160 a 1080 pixelů. Videa jdou do mp4 nebo animovaného gif v 4k, 1080p nebo 720p. Převedený soubor se zapíše vedle originálu s rozlišením v názvu (`demo-1080p.mp4`) a cesta se zkopíruje do schránky jako souborové URI, takže ji můžete vložit přímo do aplikace, která přijímá přetažené soubory.

Funguje to i z terminálu, pokud už víte, co chcete: `omarchy transcode ~/Videos/demo.mov mp4 1080p`. Existuje také `omarchy transcode ascii`, který promění obrázek v ASCII art. Ten je hlavně pro [branding](42-branding.md).

### Zvětšování a přepis

Další dva příkazy používají [lokální modely](32-ai.md#local-models), takže nic neopustí váš počítač:

- `omarchy media upscale photo.png --5k` obrázek zvětší a uloží ho vedle originálu. Model si nejprve nastavte pomocí `omarchy models use best upscale`.
- `omarchy media transcribe meeting.m4a` vypíše, co se v nahrávce nebo videu říká, a `omarchy media transcribe talk.mp4 -o talk.srt` vytvoří titulky. Model si nejprve nastavte pomocí `omarchy models use best voice`.

## Odeslání někam jinam

Jakmile máte soubor, `Super + Ctrl + S` otevře nabídku Share a odešle ho na jiné zařízení ve vaší síti přes LocalSend. K tomu viz [LocalSend](20-guis.md#localsend).
