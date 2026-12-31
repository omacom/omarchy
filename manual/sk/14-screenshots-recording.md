# Snímky obrazovky a nahrávanie

Všetko, čo môžete zachytiť z obrazovky, visí na klávese `Print Screen`. Samotný kláves urobí snímku a modifikátory urobia nahrávku, vyberú farbu alebo text vnútri oblasti. Ak vaša klávesnica kláves `Print Screen` vôbec nemá, `Super + Ctrl + Alt + C` urobí rovnakú snímku obrazovky a `Super + Ctrl + C` otvorí celú sadu ako menu.

| Klávesová skratka | Funkcia |
| ------ | -------- |
| `Print Screen` | Snímka obrazovky |
| `Super + Ctrl + Alt + C` | Snímka obrazovky |
| `Alt + Print Screen` | Nahrávanie obrazovky (alebo zastavenie práve prebiehajúceho) |
| `Super + Shift + Ctrl + Alt + C` | Nahrávanie obrazovky bez zvuku, bez menu (opätovným stlačením zastavíte) |
| `Super + Print Screen` | Výber farby |
| `Super + Ctrl + Print Screen` | Extrahovať text z oblasti |
| `Super + Ctrl + C` | Menu zachytávania |
| `Super + Ctrl + .` | Prekódovať obrázok alebo video |

## Snímky obrazovky

Stlačte `Print Screen` (alebo `Super + Ctrl + Alt + C`) a Omasnap, nástroj Omarchy na snímky obrazovky, zachytí zameraný monitor ešte predtým, než sa objaví jeho prekrytie, takže sa vám pri mierení nič neposunie. Ťahaním vyznačte voľnú oblasť, kliknutím na okno ho zachytíte alebo kliknutím na prázdne miesto zachytíte celý monitor. Pred kreslením stlačte `S`, ak chcete zachytiť rolujúcu oblasť. Rozmysleli ste si to? Opätovným stlačením rovnakého klávesu Omasnap zavriete.

Po výbere oblasti Omasnap snímku uloží, skopíruje ju do schránky a zobrazí upozornenie s jej miniatúrou, rovnako ako pri uloženej nahrávke obrazovky. Zvoľte Open, ak si chcete uloženú snímku pozrieť vo svojom prehliadači obrázkov, alebo Edit, ak ju chcete anotovať.

Editor anotácií dokáže kresliť šípky, čiary, tvary, zvýraznenia, číslované značky, text a bezpečné začiernenia. Dokáže tiež orezať alebo vystrihnúť časť obrázka, extrahovať z neho text a pridať pozadie. V editore stlačte `Return` na skopírovanie a uloženie hotového PNG, `Ctrl + C` na skopírovanie bez uloženia alebo `Ctrl + S` na uloženie bez kopírovania.

Uložené snímky obrazovky predvolene končia v `~/Pictures/Screenshots` s názvom ako `screenshot-2026-08-13_14-22-05-firefox.png`. Ak chcete použiť iný adresár, nastavte premennú prostredia `OMASNAP_SCREENSHOT_DIR`. Kam umiestniť premenné prostredia, nájdete v [častých otázkach](51-faq.md). Omasnap adresár vytvorí, keď ukladá prvú snímku. Ak chcete automatické ukladanie vypnúť, nastavte `[output] autosave = false` v `~/.config/omasnap/omasnap.conf`; snímky sa potom iba skopírujú a zobrazia v náhľade na 7 sekúnd, ktorý môžete nechať na obrazovke jeho tlačidlom pripnutia alebo pomocou `Ctrl + P`.

Z terminálu otvorí `omarchy screenshot` rovnaké prekrytie a môžete si zvoliť jeho počiatočný režim: `omarchy capture screenshot region`, `windows`, `fullscreen` alebo `scroll`. Druhý argument `copy` alebo `save` pošle snímku priamo do daného cieľa. Ak chcete pred výstupom upravovať, použite `omarchy screenshot --editor=overlay` pre editor na celú obrazovku alebo `omarchy screenshot --editor=window` pre samostatné okno.

### Ovládanie výberu z klávesnice

Kým je výber zobrazený, myš vôbec nemusíte používať:

| Kláves | Funkcia |
| --- | -------- |
| `S` | Prepnúť režim rolujúcej oblasti |
| `Super + Arrow keys` | Presúvať sa medzi oknami v režime okna |
| `Return` | Zachytiť zvýraznené okno |
| `Ctrl + A` | Zachytiť celý zameraný monitor |
| `R` | Obnoviť poslednú oblasť nakreslenú v tejto relácii |
| `Esc` | Zavrieť Omasnap |

Tieto väzby existujú iba vtedy, keď je Omasnap otvorený, takže nemôžu kolidovať s ničím vo vašej vlastnej konfigurácii.

## Nahrávanie obrazovky

`Alt + Print Screen` otvorí _Trigger > Capture > Screenrecord_, ktoré sa opýta, čo chcete mať na zvukovej stope: žiadny zvuk, zvuk pracovnej plochy, pracovnú plochu plus mikrofón alebo pracovnú plochu plus mikrofón plus webkameru. Tá posledná možnosť sa zobrazí iba vtedy, ak máte skutočne pripojenú kameru. Vyberte jednu možnosť a výber nahrávania Omarchy vám umožní ťahaním vyznačiť oblasť alebo kliknúť na okno či monitor. Ak chcete menu preskočiť a hneď nahrávať bez zvuku, stlačte `Super + Shift + Ctrl + Alt + C`.

Výsledkom je MP4 v `~/Videos` s názvom `screenrecording-2026-08-13_14-22-05.mp4`. Ak to chcete zmeniť, nastavte `OMARCHY_SCREENRECORD_DIR`, ale všimnite si, že na rozdiel od adresára snímok obrazovky tento už musí existovať, inak sa nahrávanie odmietne spustiť.

Nahrávanie beží na gpu-screen-recorder, ktorý kóduje na GPU pri 60fps a v prípade potreby sa vráti k CPU. Čokoľvek väčšie ako 4K sa nahráva v 4K, takže sa súbor prehrá všade. Na GPU, ktoré nepodporuje, ako je Apple Silicon, Omarchy namiesto toho nahráva pomocou wf-recorder.

Počas nahrávania sa v hornom paneli zobrazí malý indikátor. Kliknutím naň nahrávanie zastavíte. Zastaviť môžete aj opätovným stlačením `Alt + Print Screen` alebo položkou _Stop Screenrecording_ v _Trigger > Capture > Screenrecord_, ktorá sa zobrazí iba vtedy, keď sa niečo skutočne nahráva.

Zastavenie pred odovzdaním súboru urobí trochu poriadku: prvý snímok sa oreže a ak je prítomný zvuk, jeho hlasitosť sa vyrovná (na -14 LUFS) a prasknutie na úplnom začiatku sa stlmí. Potom sa zobrazí upozornenie s miniatúrou z nahrávky. Zvoľte _Open_, ak chcete súbor prehrať v Omaview, alebo _Cut_, ak ho chcete orezať v Omacut.

### Viditeľné klávesové skratky

Robíte screencast? Zapnite _Trigger > Toggle > Visible Hotkeys On_ (alebo spustite `omarchy toggle visible-hotkeys`) a každá klávesová skratka, ktorú stlačíte, sa na obrazovke zobrazí ako rad klávesov. Zobrazujú sa iba kombinácie so `Super`, `Ctrl` alebo `Alt`, nikdy to, čo píšete, takže heslo v nahrávke neskončí. _Visible Hotkeys Off_ na rovnakom mieste to znova vypne.

### Prekrytie webkamery

Keď nahrávate s webkamerou, kamera sa zobrazí ako pripnuté, orezané okno na výšku v pravom dolnom rohu toho, čo nahrávate. Ak sedí na niečom, čo potrebujete, zmeňte jej veľkosť za behu:

| Klávesová skratka | Funkcia |
| ------ | -------- |
| `Super + Alt + [` | Zmenšiť prekrytie webkamery |
| `Super + Alt + ]` | Zväčšiť prekrytie webkamery |

K dispozícii sú tri veľkosti (malá, stredná a veľká) a klávesové skratky medzi nimi krokovo prepínajú. Stredná je predvolená. Sú úmerné nahrávke, takže kamera zaberá rovnaký podiel záberu, či už nahrávate 1080p monitor alebo 6K monitor. A ak ste nahrali oblasť namiesto celého displeja, prekrytie sa ukotví do rohu tejto oblasti namiesto rohu monitora, takže zostane vnútri záberu.

Môžete to tiež vyvolať priamo pomocou `omarchy capture webcam resize small` alebo `reset`, ak sa chcete vrátiť na strednú veľkosť.

## Zdieľanie obrazovky počas hovoru

Keď vo videohovore stlačíte tlačidlo zdieľania, či už je to v Google Meet, Zoom, Teams alebo Slack v prehliadači alebo ako webová aplikácia, Omarchy otvorí svoj vlastný výber a opýta sa, čo má druhá strana vidieť. Riadí sa vašou témou a zobrazuje náhľad každej možnosti.

1. Začnite zdieľať z hovoru, rovnako ako na akomkoľvek inom systéme.
2. Vyberte, čo chcete zdieľať: jednu z vašich obrazoviek (to je karta, na ktorej sa výber otvorí), jedno okno alebo oblasť, ktorú vyznačíte ťahaním.
3. Kliknite na náhľad. Stačí jedno kliknutie.

Zdieľanie zastavíte zo samotného hovoru.

Rovnaký výber sa zobrazí pre každú inú aplikáciu, ktorá požiada o zachytenie vašej obrazovky.

## Text, QR kódy a farby

`Super + Ctrl + Print Screen` vyberie oblasť a vloží text v nej do schránky. To je popísané v [extrakcii textu](15-text-extraction-dictation.md#text-extraction).

_Trigger > Capture > QR Code_ robí rovnaký trik pre QR kódy. Vyberte oblasť s kódom a dekódovaná hodnota sa dostane do schránky. Hľadá iba QR kódy, nie iné čiarové kódy.

Dekódovaná hodnota ide do schránky a nikam inam. Nevytlačí sa, nie je v upozornení a nezostáva v [histórii schránky](11-unified-clipboard-history.md#clipboard-history). QR kódy bežne nesú tajomstvá, ako je nastavovací kód pre dvojfaktorové overovanie, a to v protokole nechcete. Vkladanie stále funguje bez problémov.

`Super + Print Screen` (alebo _Trigger > Capture > Color_) zmení kurzor na kvapkadlo. Kliknite na čokoľvek na obrazovke a farba skončí v schránke. Opätovným stlačením klávesovej skratky ustúpite bez výberu.

## Prekódovanie pred zdieľaním

Nahrávka obrazovky v 4K alebo surové HEIC z vášho telefónu je často príliš veľké na to, aby ste ho len tak poslali. `Super + Ctrl + .` (alebo _Trigger > Transcode_) to napraví. Ponúkne vám fuzzy výber súborov nad `~/Pictures` a `~/Videos` a potom sa opýta na formát a veľkosť.

Obrázky idú do jpg alebo png vo vysokej, strednej alebo nízkej kvalite, ktoré obmedzujú šírku na 3160, 2160 a 1080 pixelov. Videá idú do mp4 alebo animovaného gif v 4k, 1080p alebo 720p. Prevedený súbor sa zapíše vedľa originálu s rozlíšením v názve (`demo-1080p.mp4`) a cesta sa skopíruje do schránky ako URI súboru, takže ho môžete vložiť priamo do aplikácie, ktorá prijíma presunutie súborov.

Funguje to aj z terminálu, ak už viete, čo chcete: `omarchy transcode ~/Videos/demo.mov mp4 1080p`. K dispozícii je tiež `omarchy transcode ascii`, ktorý premení obrázok na ASCII art. Ten je hlavne na [značku](42-branding.md).

## Odoslanie niekam

Keď máte súbor, `Super + Ctrl + S` otvorí menu Share a odošle ho na iné zariadenie vo vašej sieti cez LocalSend. Pozrite si na to [LocalSend](20-guis.md#localsend).
