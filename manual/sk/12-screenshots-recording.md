# Snímky obrazovky a záznam

Všetko, čo sa dá zachytiť z obrazovky, visí na klávese Print Screen. Samotný kláves urobí snímku a modifikátory urobia záznam, vyberú farbu alebo text vnútri oblasti. Ak vaša klávesnica kláves Print Screen vôbec nemá, `Super + Ctrl + Alt + C` urobí rovnakú snímku obrazovky a `Super + Ctrl + C` otvorí celú sadu ako ponuku.

| Hotkey | Function |
| ------ | -------- |
| `Print Screen` | Snímka obrazovky |
| `Super + Ctrl + Alt + C` | Snímka obrazovky |
| `Alt + Print Screen` | Záznam obrazovky (alebo zastavenie toho, ktorý beží) |
| `Super + Shift + Ctrl + Alt + C` | Záznam obrazovky bez zvuku, s vynechaním ponuky (opätovným stlačením zastavíte) |
| `Super + Print Screen` | Výber farby |
| `Super + Ctrl + Print Screen` | Extrahovanie textu z oblasti |
| `Super + Ctrl + C` | Ponuka zachytávania |
| `Super + Ctrl + .` | Prekódovanie obrázka alebo videa |

## Snímky obrazovky

Stlačte `Print Screen` (alebo `Super + Ctrl + Alt + C`) a Omasnap zachytí zameraný monitor skôr, ako sa objaví jeho prekrytie, takže sa vám pri mierení nič neposunie. Potiahnite voľnú oblasť, kliknite na okno a zachyťte ho, alebo kliknite na voľné miesto a zachyťte celý monitor. Stlačte `S` pred kreslením, ak chcete zachytiť posúvateľnú oblasť. Zmenili ste názor? Stlačte ten istý kláves znova a Omasnap zavriete.

Po výbere oblasti Omasnap snímku uloží, skopíruje ju do schránky a zobrazí oznámenie s jej miniatúrou, rovnako ako pri uloženom zázname obrazovky. Vyberte Open, ak si chcete uloženú snímku pozrieť v prehliadači obrázkov, alebo Edit, ak ju chcete okomentovať.

Editor anotácií dokáže kresliť šípky, čiary, tvary, zvýraznenia, číslované značky, text a bezpečné redakcie; orezať alebo vystrihnúť časť obrázka; urobiť OCR jeho textu; a pridať pozadie. V editore stlačte `Enter` na skopírovanie a uloženie hotového PNG, `Ctrl + C` na skopírovanie bez uloženia alebo `Ctrl + S` na uloženie bez kopírovania.

Uložené snímky obrazovky predvolene končia v `~/Pictures/Screenshots` s názvom ako `screenshot-2026-08-13_14-22-05-firefox.png`. Nastavte `OMASNAP_SCREENSHOT_DIR`, ak chcete použiť iný adresár — pozri [časté otázky](46-faq.md), kam patria premenné prostredia relácie. Omasnap adresár vytvorí, keď ukladá prvú snímku. Nastavte `[output] autosave = false` v `~/.config/omasnap/omasnap.conf`, ak chcete automatické ukladanie vypnúť; snímky sa vtedy len kopírujú a zobrazujú v náhľade na 7 sekúnd, ktorý môžete nechať na obrazovke jeho tlačidlom pripnutia alebo pomocou `Ctrl + P`.

Z terminálu `omarchy screenshot` otvorí rovnaké prekrytie a môžete si vybrať jeho počiatočný režim: `omarchy capture screenshot region`, `windows`, `fullscreen` alebo `scroll`. Druhý argument `copy` alebo `save` pošle snímku priamo do daného cieľa. Ak chcete pred výstupom upravovať, použite `omarchy screenshot --editor=overlay` pre editor na celú obrazovku alebo `omarchy screenshot --editor=window` pre samostatné okno.

### Ovládanie výberu z klávesnice

Kým je výber hore, myš vôbec nemusíte používať:

| Key | Function |
| --- | -------- |
| `S` | Prepnúť režim posúvateľnej oblasti |
| `Super + Arrow keys` | Pohyb medzi oknami v režime Window |
| `Return` | Zachytiť zvýraznené okno |
| `Ctrl + A` | Zachytiť celý zameraný monitor |
| `R` | Obnoviť poslednú oblasť nakreslenú v tejto relácii |
| `Esc` | Zavrieť Omasnap |

Tieto väzby existujú len vtedy, keď je Omasnap otvorený, takže nemôžu kolidovať s ničím vo vašej vlastnej konfigurácii.

## Záznam obrazovky

`Alt + Print Screen` otvorí _Trigger > Capture > Screenrecord_, ktoré sa spýta, čo chcete mať na zvukovej stope: žiadny zvuk, zvuk pracovnej plochy, pracovnú plochu plus mikrofón alebo pracovnú plochu plus mikrofón plus webkameru. Tá posledná možnosť sa zobrazí len vtedy, ak máte skutočne pripojenú kameru. Vyberte jednu a výber záznamu v Omarchy vám umožní potiahnuť oblasť alebo kliknúť na okno či monitor. Ak chcete ponuku vynechať a hneď nahrávať bez zvuku, stlačte `Super + Shift + Ctrl + Alt + C`.

Nahrávanie beží na gpu-screen-recorder, ktorý kóduje na GPU pri 60fps a v prípade potreby prejde na CPU. Čokoľvek väčšie ako 4K sa nahráva v 4K, takže sa súbor prehrá všade. Na GPU, ktoré nepodporuje, ako je Apple Silicon, Omarchy namiesto toho nahráva pomocou wf-recorder. Výsledkom je MP4 v `~/Videos` s názvom `screenrecording-2026-08-13_14-22-05.mp4`. Nastavte `OMARCHY_SCREENRECORD_DIR`, ak to chcete zmeniť — ale všimnite si, že na rozdiel od adresára snímok obrazovky tento už musí existovať, inak sa nahrávanie odmietne spustiť.

Počas nahrávania sa v lište objaví malý indikátor. Kliknutím naň nahrávanie zastavíte. Zastaviť môžete aj opätovným stlačením `Alt + Print Screen` alebo položkou _Stop Screenrecording_ v časti _Trigger > Capture > Screenrecord_, ktorá sa zobrazí len vtedy, keď sa niečo skutočne nahráva.

Zastavenie pred odovzdaním súboru urobí trochu poriadku: prvá snímka sa oreže a ak je prítomný zvuk, normalizuje sa na -14 LUFS, pričom prasknutie zachytávania PipeWire hneď na začiatku sa stlmí. Potom sa objaví oznámenie s miniatúrou zo záznamu. Vyberte _Open_, ak chcete súbor prehrať v Omaview, alebo _Cut_, ak ho chcete orezať v Omacut.

### Prekrytie webkamery

Keď nahrávate s webkamerou, kamera sa zobrazí ako pripnuté, orezané portrétové okno v pravom dolnom rohu toho, čo nahrávate. Ak sedí na niečom, čo potrebujete, za behu zmeňte jej veľkosť:

| Hotkey | Function |
| ------ | -------- |
| `Super + Alt + [` | Zmenšiť prekrytie webkamery |
| `Super + Alt + ]` | Zväčšiť prekrytie webkamery |

Existujú tri veľkosti — malá, stredná a veľká — a klávesové skratky medzi nimi krokovo prepínajú. Predvolená je stredná. Sú úmerné záznamu, takže kamera zaberá rovnaký podiel snímky, či nahrávate 1080p monitor alebo 6K monitor. A ak ste nahrali oblasť, a nie celú obrazovku, prekrytie sa ukotví do rohu tej oblasti, a nie monitora, takže zostane vnútri záberu.

Môžete ju tiež zavolať priamo pomocou `omarchy-capture-webcam-resize small` alebo `reset`, ak sa chcete vrátiť na strednú.

## Text, QR kódy a farby

`Super + Ctrl + Print Screen` vyberie oblasť a urobí OCR do schránky. Tomu sa riadne venuje [Extrahovanie textu a diktovanie](11-text-extraction-dictation.md).

_Trigger > Capture > QR Code_ robí rovnaký trik pre QR kódy. Vyberte oblasť s kódom a dekódovaná hodnota prejde do schránky. Hľadá len QR kódy — hustý obsah obrazovky má inak tendenciu falošne sa javiť ako čiarový kód. Stojí za to vedieť: dekódovaná hodnota ide do schránky a nikam inam. Nevytlačí sa, nie je v oznámení a je označená ako citlivá, takže nezostáva v [histórii schránky](08-unified-clipboard-history.md). QR kódy bežne nesú tajomstvá — napríklad `otpauth://` URI za nastavovacím kódom 2FA — a nechcete, aby to skončilo v logu. Vkladanie stále funguje bez problémov.

`Super + Print Screen` (alebo _Trigger > Capture > Color_) zmení kurzor na kvapkadlo. Kliknite na čokoľvek na obrazovke a farba skončí v schránke. Stlačte klávesovú skratku znova, ak chcete odísť bez výberu.

## Prekódovanie pred zdieľaním

4K záznam obrazovky alebo surové HEIC z telefónu je často príliš veľké na to, aby ste ho len tak poslali. `Super + Ctrl + .` (alebo _Trigger > Transcode_) to opraví. Ponúkne vám fuzzy výber súborov nad `~/Pictures` a `~/Videos` a potom sa spýta na formát a veľkosť.

Obrázky idú do jpg alebo png vo vysokej, strednej alebo nízkej kvalite, ktoré obmedzujú šírku na 3160, 2160 a 1080 pixelov. Videá idú do mp4 alebo animovaného gif v 4k, 1080p alebo 720p. Prevedený súbor sa zapíše vedľa originálu s rozlíšením v názve — `demo-1080p.mp4` — a cesta sa skopíruje do schránky ako URI súboru, takže ju môžete vložiť priamo do aplikácie, ktorá prijíma presunutie súborov.

Funguje to aj z terminálu, ak už viete, čo chcete: `omarchy transcode ~/Videos/demo.mov mp4 1080p`. Existuje aj `omarchy transcode ascii`, ktoré premení obrázok na ASCII art — to je väčšinou na [branding](41-branding.md).

## Poslanie niekam

Keď už máte súbor, `Super + Ctrl + S` otvorí ponuku Share a pošle ho na iné zariadenie vo vašej sieti cez LocalSend. Pozri [GUIs](22-guis.md).
