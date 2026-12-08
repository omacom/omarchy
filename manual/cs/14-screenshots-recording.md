# Snímky obrazovky a nahrávání

Všechno, co můžete sebrat z obrazovky, visí na klávese `Print Screen`. Samotná klávesa pořídí obrázek a modifikátory pořídí nahrávku, barvu nebo text uvnitř oblasti. Pokud vaše klávesnice klávesu `Print Screen` vůbec nemá, `Super + Ctrl + Alt + C` pořídí stejný snímek obrazovky a `Super + Ctrl + C` otevře celou sadu jako menu.

| Klávesová zkratka | Funkce |
| ------ | -------- |
| `Print Screen` | Snímek obrazovky |
| `Super + Ctrl + Alt + C` | Snímek obrazovky |
| `Alt + Print Screen` | Nahrávání obrazovky (nebo zastavení právě běžícího) |
| `Super + Shift + Ctrl + Alt + C` | Nahrávání obrazovky bez zvuku, bez menu (opětovným stisknutím zastavíte) |
| `Super + Print Screen` | Výběr barvy |
| `Super + Ctrl + Print Screen` | Extrakce textu z oblasti |
| `Super + Ctrl + C` | Menu zachytávání |
| `Super + Ctrl + .` | Překódování obrázku nebo videa |

## Snímky obrazovky

Stiskněte `Print Screen` (nebo `Super + Ctrl + Alt + C`) a Omasnap, nástroj Omarchy pro snímky obrazovky, zachytí monitor, který má fokus, ještě předtím, než se objeví jeho překryvná vrstva, takže se vám při míření nic neposune. Tažením vyberte libovolnou oblast, kliknutím na okno zachyťte toto okno, nebo kliknutím na volné místo zachyťte celý monitor. Stisknutím `S` před kreslením zachytíte posouvající se oblast. Rozmysleli jste si to? Stejnou klávesou Omasnap znovu zavřete.

Po výběru oblasti Omasnap zachycení uloží, zkopíruje ho do schránky a zobrazí oznámení s jeho náhledem, stejně jako u uloženého nahrávání obrazovky. Zvolte Otevřít, pokud si chcete uložený snímek prohlédnout v prohlížeči obrázků, nebo Upravit, pokud ho chcete opatřit poznámkami.

Editor poznámek umí kreslit šipky, čáry, tvary, zvýraznění, číslované značky, text a bezpečné redakce. Umí také oříznout nebo vyříznout část obrázku, extrahovat z něj text a přidat pozadí. V editoru stiskněte `Return`, pokud chcete hotové PNG zkopírovat a uložit, `Ctrl + C`, pokud ho chcete zkopírovat bez uložení, nebo `Ctrl + S`, pokud ho chcete uložit bez kopírování.

Uložené snímky obrazovky ve výchozím nastavení končí v `~/Pictures/Screenshots` s názvem jako `screenshot-2026-08-13_14-22-05-firefox.png`. Nastavením proměnné prostředí `OMASNAP_SCREENSHOT_DIR` použijete jiný adresář. Kam proměnné prostředí patří, najdete v [častých dotazech](51-faq.md). Omasnap adresář vytvoří, když ukládá první snímek. Nastavením `[output] autosave = false` v `~/.config/omasnap/omasnap.conf` automatické ukládání vypnete; zachycení se pak pouze kopírují a zobrazují v náhledu po dobu 7 sekund, který můžete nechat na obrazovce pomocí jeho tlačítka připnutí nebo `Ctrl + P`.

Z terminálu otevře `omarchy screenshot` stejnou překryvnou vrstvu a můžete si zvolit její počáteční režim: `omarchy capture screenshot region`, `windows`, `fullscreen` nebo `scroll`. Druhý argument `copy` nebo `save` pošle snímek rovnou do daného cíle. Pokud chcete před výstupem upravovat, použijte `omarchy screenshot --editor=overlay` pro editor přes celou obrazovku nebo `omarchy screenshot --editor=window` pro samostatné okno.

### Ovládání výběru z klávesnice

Když je výběr otevřený, myš vůbec nepotřebujete:

| Klávesa | Funkce |
| --- | -------- |
| `S` | Přepnutí režimu posouvající se oblasti |
| `Super + Arrow keys` | Přesun mezi okny v režimu oken |
| `Return` | Zachycení zvýrazněného okna |
| `Ctrl + A` | Zachycení celého monitoru, který má fokus |
| `R` | Obnovení poslední oblasti nakreslené v této relaci |
| `Esc` | Zavření Omasnap |

Tyto vazby existují pouze, když je Omasnap otevřený, takže nemohou kolidovat s ničím ve vaší vlastní konfiguraci.

## Nahrávání obrazovky

`Alt + Print Screen` otevře _Trigger > Zachytit > Nahrávání obrazovky_, které se zeptá, co chcete mít na zvukové stopě: žádný zvuk, zvuk plochy, plochu plus mikrofon, nebo plochu plus mikrofon plus webkameru. Ta poslední možnost se zobrazí, jen když máte skutečně připojenou kameru. Vyberte jednu možnost a výběr nahrávání Omarchy vám umožní táhnout oblast nebo kliknout na okno či monitor. Pokud chcete menu přeskočit a hned nahrávat bez zvuku, stiskněte `Super + Shift + Ctrl + Alt + C`.

Výsledkem je MP4 v `~/Videos` s názvem `screenrecording-2026-08-13_14-22-05.mp4`. Nastavením `OMARCHY_SCREENRECORD_DIR` to změníte, ale všimněte si, že na rozdíl od adresáře pro snímky obrazovky tenhle už musí existovat, jinak se nahrávání odmítne spustit.

Nahrávání běží na gpu-screen-recorder, který kóduje na GPU při 60fps a v případě potřeby se vrátí k CPU. Cokoli větší než 4K se nahrává ve 4K, takže soubor přehrajete všude. Na GPU, které nepodporuje, jako jsou ty v Apple Silicon, Omarchy místo toho nahrává pomocí wf-recorder.

Během nahrávání se v horní liště objeví malý indikátor. Kliknutím na něj nahrávání zastavíte. Zastavit můžete také opětovným stisknutím `Alt + Print Screen` nebo pomocí položky _Zastavit nahrávání obrazovky_ v _Trigger > Zachytit > Nahrávání obrazovky_, která se zobrazí, jen když se skutečně něco nahrává.

Zastavení před předáním souboru udělá trochu pořádku: první snímek se ořízne, a pokud je přítomen zvuk, jeho hlasitost se vyrovná (na -14 LUFS) a lupnutí na úplném začátku se ztlumí. Poté se objeví oznámení s náhledem z nahrávky. Zvolte _Otevřít_, pokud chcete soubor přehrát v Omaview, nebo _Střih_, pokud ho chcete sestříhat v Omacut.

### Překryvná vrstva webkamery

Když nahráváte s webkamerou, kamera se objeví jako připnuté, oříznuté okno na výšku v pravém dolním rohu čehokoli, co nahráváte. Pokud sedí na něčem, co potřebujete, změňte jeho velikost za chodu:

| Klávesová zkratka | Funkce |
| ------ | -------- |
| `Super + Alt + [` | Zmenšení překryvné vrstvy webkamery |
| `Super + Alt + ]` | Zvětšení překryvné vrstvy webkamery |

K dispozici jsou tři velikosti (malá, střední a velká) a klávesové zkratky mezi nimi přepínají po krocích. Střední je výchozí. Jsou úměrné nahrávce, takže kamera zabírá stejnou část záběru, ať nahráváte 1080p monitor, nebo 6K monitor. A pokud jste nahrávali oblast, a ne celý displej, překryvná vrstva se ukotví do rohu této oblasti, a ne monitoru, takže zůstane uvnitř záběru.

Můžete ji také vyvolat přímo pomocí `omarchy capture webcam resize small`, nebo pomocí `reset` pro návrat ke střední velikosti.

## Sdílení obrazovky při hovoru

Když při videohovoru stisknete tlačítko pro sdílení, ať už je to v Google Meet, Zoom, Teams nebo Slack v prohlížeči nebo jako webová aplikace, Omarchy otevře vlastní výběr a zeptá se, co má druhá strana vidět. Řídí se vaším tématem a ukazuje náhled každé volby.

1. Začněte sdílet z hovoru, stejně jako na jakémkoli jiném systému.
2. Vyberte, co sdílet: jednu z vašich obrazovek (to je karta, na které se výběr otevře), jedno okno, nebo oblast, kterou vytáhnete tažením.
3. Klikněte na náhled. Stačí jedno kliknutí.

Sdílení ukončíte ze samotného hovoru.

Stejný výběr se zobrazí pro jakoukoli jinou aplikaci, která požádá o zachycení vaší obrazovky.

## Text, QR kódy a barvy

`Super + Ctrl + Print Screen` vybere oblast a vloží text v ní do schránky. Tomu se věnuje [extrakce textu](15-text-extraction-dictation.md#text-extraction).

_Trigger > Zachytit > QR kód_ dělá stejný trik pro QR kódy. Vyberte oblast s kódem a dekódovaná hodnota se dostane do schránky. Hledá pouze QR kódy, ne jiné čárové kódy.

Dekódovaná hodnota jde do schránky a nikam jinam. Nevypisuje se, není v oznámení a nezůstává v [historii schránky](11-unified-clipboard-history.md#clipboard-history). QR kódy běžně nesou tajemství, jako je nastavovací kód pro dvoufaktorové ověřování, a to v logu nechcete. Vkládání stále funguje bez problémů.

`Super + Print Screen` (nebo _Trigger > Zachytit > Barva_) promění kurzor v kapátko. Klikněte na cokoli na obrazovce a barva se dostane do schránky. Opětovným stisknutím klávesové zkratky akci zrušíte, aniž byste něco vybrali.

## Překódování před sdílením

Nahrávka obrazovky ve 4K nebo surový HEIC z telefonu je často příliš velký na to, abyste ho prostě poslali. `Super + Ctrl + .` (nebo _Trigger > Překódovat_) to řeší. Nabídne vám fuzzy výběr souborů nad `~/Pictures` a `~/Videos`, pak se zeptá na formát a velikost.

Obrázky jdou do jpg nebo png ve vysoké, střední nebo nízké kvalitě, které omezují šířku na 3160, 2160 a 1080 pixelů. Videa jdou do mp4 nebo animovaného gif v 4k, 1080p nebo 720p. Převedený soubor se zapíše vedle originálu s rozlišením v názvu (`demo-1080p.mp4`) a cesta se zkopíruje do schránky jako URI souboru, takže ho můžete vložit přímo do aplikace, která přijímá soubory přetažením.

Funguje to i z terminálu, pokud už víte, co chcete: `omarchy transcode ~/Videos/demo.mov mp4 1080p`. Existuje také `omarchy transcode ascii`, který promění obrázek v ASCII art. Ten je hlavně pro [branding](42-branding.md).

## Poslání někam dál

Jakmile máte soubor, `Super + Ctrl + S` otevře menu Sdílení a pošle ho na jiné zařízení ve vaší síti přes LocalSend. Podrobnosti najdete v [LocalSend](20-guis.md#localsend).
