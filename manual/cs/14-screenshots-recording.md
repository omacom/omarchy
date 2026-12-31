# Snímky obrazovky a nahrávání

Vše, co můžete sebrat z obrazovky, visí na klávese `Print Screen`. Jedna klávesa sama pořídí obrázek a modifikátory pořídí nahrávku, barvu nebo text uvnitř oblasti. Pokud vaše klávesnice klávesu `Print Screen` vůbec nemá, `Super + Ctrl + Alt + C` pořídí stejný snímek obrazovky a `Super + Ctrl + C` otevře celou sadu jako nabídku.

| Klávesová zkratka | Funkce |
| ------ | -------- |
| `Print Screen` | Snímek obrazovky |
| `Super + Ctrl + Alt + C` | Snímek obrazovky |
| `Alt + Print Screen` | Nahrávání obrazovky (nebo zastavení právě běžícího) |
| `Super + Shift + Ctrl + Alt + C` | Nahrávání obrazovky bez zvuku, bez nabídky (opětovným stisknutím zastavíte) |
| `Super + Print Screen` | Výběr barvy |
| `Super + Ctrl + Print Screen` | Extrahovat text z oblasti |
| `Super + Ctrl + C` | Nabídka zachytávání |
| `Super + Ctrl + .` | Překódovat obrázek nebo video |

## Snímky obrazovky

Stiskněte `Print Screen` (nebo `Super + Ctrl + Alt + C`) a Omasnap, nástroj Omarchy pro snímky obrazovky, zachytí zaměřený monitor dřív, než se objeví jeho překryvná vrstva, takže se vám při míření nic neposune. Přetáhnutím vyznačte libovolnou oblast, kliknutím na okno ho zachyťte, nebo kliknutím na volné místo zachyťte celý monitor. Pokud chcete zachytit posouvající se oblast, stiskněte před kreslením `S`. Rozmysleli jste si to? Stejnou klávesou Omasnap zase zavřete.

Jakmile oblast vyberete, Omasnap snímek uloží, zkopíruje ho do schránky a zobrazí oznámení s jeho miniaturu, stejně jako u uložené nahrávky obrazovky. Zvolte Open, pokud si chcete uložený snímek prohlédnout v prohlížeči obrázků, nebo Edit, pokud ho chcete opatřit poznámkami.

Editor poznámek umí kreslit šipky, čáry, tvary, zvýraznění, číslované značky, text a bezpečné redakce. Umí také obrázek oříznout nebo z něj část vyříznout, extrahovat z něj text a přidat pozadí. V editoru stiskněte `Return`, pokud chcete hotové PNG zkopírovat a uložit, `Ctrl + C`, pokud ho chcete zkopírovat bez uložení, nebo `Ctrl + S`, pokud ho chcete uložit bez kopírování.

Uložené snímky obrazovky ve výchozím nastavení končí v `~/Pictures/Screenshots` pod názvem, jako je `screenshot-2026-08-13_14-22-05-firefox.png`. Pokud chcete použít jiný adresář, nastavte proměnnou prostředí `OMASNAP_SCREENSHOT_DIR`. Kde se proměnné prostředí nastavují, najdete v [častých dotazech](51-faq.md). Omasnap adresář vytvoří při uložení prvního snímku. Automatické ukládání vypnete nastavením `[output] autosave = false` v `~/.config/omasnap/omasnap.conf`; snímky se pak pouze kopírují a zobrazují se v náhledu na 7 sekund, který si můžete na obrazovce nechat pomocí tlačítka připnutí nebo `Ctrl + P`.

Z terminálu otevře stejnou překryvnou vrstvu `omarchy screenshot` a můžete si zvolit její výchozí režim: `omarchy capture screenshot region`, `windows`, `fullscreen` nebo `scroll`. Druhý argument `copy` nebo `save` pošle snímek rovnou do daného cíle. Pokud chcete před výstupem upravovat, použijte `omarchy screenshot --editor=overlay` pro editor přes celou obrazovku nebo `omarchy screenshot --editor=window` pro samostatné okno.

### Ovládání výběru z klávesnice

Dokud je výběr otevřený, myš vůbec nemusíte používat:

| Klávesa | Funkce |
| --- | -------- |
| `S` | Přepnout režim posouvající se oblasti |
| `Super + Arrow keys` | Přesouvat se mezi okny v režimu oken |
| `Return` | Zachytit zvýrazněné okno |
| `Ctrl + A` | Zachytit celý zaměřený monitor |
| `R` | Obnovit poslední oblast nakreslenou v této relaci |
| `Esc` | Zavřít Omasnap |

Tyto vazby existují pouze, dokud je Omasnap otevřený, takže se nemohou střetnout s ničím ve vaší vlastní konfiguraci.

## Nahrávání obrazovky

`Alt + Print Screen` otevře _Trigger > Capture > Screenrecord_, kde se vás zeptá, co chcete mít na zvukové stopě: žádný zvuk, zvuk plochy, plochu plus mikrofon, nebo plochu plus mikrofon plus webkameru. Ta poslední možnost se zobrazí pouze tehdy, pokud máte skutečně připojenou kameru. Jednu možnost si vyberte a výběr nahrávání Omarchy vám umožní přetáhnutím vyznačit oblast nebo kliknout na okno či monitor. Pokud chcete nabídku přeskočit a hned nahrávat bez zvuku, stiskněte `Super + Shift + Ctrl + Alt + C`.

Výsledkem je MP4 v `~/Videos` s názvem `screenrecording-2026-08-13_14-22-05.mp4`. To můžete změnit nastavením `OMARCHY_SCREENRECORD_DIR`, ale všimněte si, že na rozdíl od adresáře pro snímky obrazovky musí tento adresář už existovat, jinak se nahrávání odmítne spustit.

Nahrávání běží na gpu-screen-recorder, který kóduje na GPU při 60fps a v případě potřeby se vrátí k CPU. Cokoli většího než 4K se nahrává ve 4K, takže se soubor přehraje všude. Na GPU, které nepodporuje, jako je Apple Silicon, Omarchy místo toho nahrává pomocí wf-recorder.

Během nahrávání se v horní liště objeví malý indikátor. Kliknutím na něj nahrávání zastavíte. Zastavit můžete také opětovným stisknutím `Alt + Print Screen` nebo pomocí položky _Stop Screenrecording_ v _Trigger > Capture > Screenrecord_, která se zobrazuje pouze tehdy, když se skutečně něco nahrává.

Zastavení před předáním souboru provede trochu úklidu: první snímek se ořízne a pokud je přítomen zvuk, jeho hlasitost se vyrovná (na -14 LUFS) a lupnutí na úplném začátku se ztlumí. Poté se objeví oznámení s miniaturou z nahrávky. Zvolte _Open_, pokud chcete soubor přehrát v Omaview, nebo _Cut_, pokud ho chcete sestříhat v Omacut.

### Viditelné klávesové zkratky

Natáčíte screencast? Zapněte _Trigger > Toggle > Visible Hotkeys On_ (nebo spusťte `omarchy toggle visible-hotkeys`) a každá klávesová zkratka, kterou stisknete, se na obrazovce zobrazí jako řada kláves. Zobrazují se pouze kombinace se `Super`, `Ctrl` nebo `Alt`, nikdy to, co píšete, takže heslo v nahrávce neskončí. _Visible Hotkeys Off_ na stejném místě to zase vypne.

### Překryvná vrstva webkamery

Když nahráváte s webkamerou, kamera se zobrazí jako připnuté, oříznuté okno na výšku v pravém dolním rohu toho, co nahráváte. Pokud vám překrývá něco, co potřebujete, za běhu ji změňte:

| Klávesová zkratka | Funkce |
| ------ | -------- |
| `Super + Alt + [` | Zmenšit překryvnou vrstvu webkamery |
| `Super + Alt + ]` | Zvětšit překryvnou vrstvu webkamery |

K dispozici jsou tři velikosti (malá, střední a velká) a klávesové zkratky mezi nimi přepínají. Střední je výchozí. Jsou úměrné nahrávce, takže kamera zabírá stejný podíl záběru, ať už nahráváte monitor s rozlišením 1080p, nebo 6K. A pokud jste nahrávali oblast, a ne celý displej, překryvná vrstva se ukotví k rohu této oblasti, a ne monitoru, takže zůstane uvnitř záběru.

Můžete ji také vyvolat přímo pomocí `omarchy capture webcam resize small`, nebo pomocí `reset` se vrátit ke střední velikosti.

## Sdílení obrazovky při hovoru

Když při videohovoru stisknete tlačítko sdílení, ať už je to v Google Meet, Zoom, Teams nebo Slack v prohlížeči, nebo jako webová aplikace, Omarchy otevře vlastní výběr a zeptá se, co má druhá strana vidět. Řídí se vaším motivem a zobrazuje náhled každé volby.

1. Začněte sdílet z hovoru, stejně jako byste to udělali v jakémkoli jiném systému.
2. Vyberte, co chcete sdílet: jednu z vašich obrazovek (to je karta, na které se výběr otevře), jedno okno, nebo oblast, kterou přetáhnutím vyznačíte.
3. Klikněte na náhled. Stačí jedno kliknutí.

Sdílení zastavíte ze samotného hovoru.

Stejný výběr se zobrazí u jakékoli jiné aplikace, která chce zachytit vaši obrazovku.

## Text, QR kódy a barvy

`Super + Ctrl + Print Screen` vybere oblast a text v ní vloží do schránky. To je popsáno v [extrakci textu](15-text-extraction-dictation.md#text-extraction).

_Trigger > Capture > QR Code_ dělá stejný trik pro QR kódy. Vyberte oblast s kódem a dekódovaná hodnota se dostane do schránky. Hledá pouze QR kódy, ne jiné čárové kódy.

Dekódovaná hodnota jde do schránky a nikam jinam. Nevytiskne se, není v oznámení a nezůstane v [historii schránky](11-unified-clipboard-history.md#clipboard-history). QR kódy běžně nesou tajemství, jako je nastavovací kód pro dvoufaktorové ověřování, a to v logu nechcete. Vkládání přesto funguje bez problémů.

`Super + Print Screen` (nebo _Trigger > Capture > Color_) promění kurzor v kapátko. Klikněte na cokoli na obrazovce a barva skončí ve schránce. Opětovným stisknutím klávesové zkratky odejdete bez výběru.

## Překódování před sdílením

Nahrávka obrazovky ve 4K nebo surový HEIC z telefonu je často příliš velká na to, abyste ji jen tak poslali. `Super + Ctrl + .` (nebo _Trigger > Transcode_) to napraví. Nabídne vám fuzzy výběr souborů nad `~/Pictures` a `~/Videos` a poté se zeptá na formát a velikost.

Obrázky jdou do jpg nebo png ve vysoké, střední nebo nízké kvalitě, které omezují šířku na 3160, 2160 a 1080 pixelů. Videa jdou do mp4 nebo animovaného gif ve 4k, 1080p nebo 720p. Převedený soubor se zapíše vedle originálu s rozlišením v názvu (`demo-1080p.mp4`) a cesta se zkopíruje do schránky jako souborové URI, takže ji můžete vložit přímo do aplikace, která přijímá přetažení souborů.

Funguje to i z terminálu, pokud už víte, co chcete: `omarchy transcode ~/Videos/demo.mov mp4 1080p`. K dispozici je také `omarchy transcode ascii`, které promění obrázek v ASCII art. To je hlavně pro [budování značky](42-branding.md).

## Odeslání někam dál

Jakmile máte soubor, `Super + Ctrl + S` otevře nabídku Share a pošle ho do jiného zařízení ve vaší síti přes LocalSend. Více o tom najdete v [LocalSend](20-guis.md#localsend).
