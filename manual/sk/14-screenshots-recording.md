# Snímky obrazovky a nahrávanie

Všetko, čo môžete zachytiť z obrazovky, visí na klávese `Print Screen`. Samotný kláves urobí snímku a modifikátory urobia nahrávku, vyberú farbu alebo text vnútri oblasti. Ak vaša klávesnica kláves `Print Screen` vôbec nemá, rovnakú snímku urobí `Super + Ctrl + Alt + C` a `Super + Ctrl + C` otvorí celú sadu ako ponuku.

| Klávesová skratka | Funkcia |
| ------ | -------- |
| `Print Screen` | Snímka obrazovky |
| `Super + Ctrl + Alt + C` | Snímka obrazovky |
| `Alt + Print Screen` | Nahrávanie obrazovky (alebo zastavenie práve bežiaceho) |
| `Super + Shift + Ctrl + Alt + C` | Nahrávanie obrazovky bez zvuku, s preskočením ponuky (opätovným stlačením zastavíte) |
| `Super + Print Screen` | Výber farby |
| `Super + Ctrl + Print Screen` | Extrakcia textu z oblasti |
| `Super + Ctrl + C` | Ponuka zachytávania |
| `Super + Ctrl + .` | Prekódovanie obrázka alebo videa |

## Snímky obrazovky

Stlačte `Print Screen` (alebo `Super + Ctrl + Alt + C`) a Omasnap, nástroj Omarchy na snímky obrazovky, zachytí zameraný monitor skôr, ako sa objaví jeho prekrytie, takže sa pod vami nič neposunie, kým mierite. Potiahnite voľnú oblasť, kliknite na okno, ak ho chcete zachytiť, alebo kliknite na prázdne miesto, ak chcete zachytiť celý monitor. Stlačte `S` pred kreslením, ak chcete zachytiť posúvateľnú oblasť. Zmenili ste názor? Opätovným stlačením toho istého klávesu Omasnap zatvoríte.

Po výbere oblasti Omasnap snímku uloží, skopíruje ju do schránky a zobrazí oznámenie s jej miniatúrou, rovnako ako pri uloženej nahrávke obrazovky. Vyberte Open, ak si chcete uloženú snímku pozrieť v prehliadači obrázkov, alebo Edit, ak ju chcete anotovať.

Editor anotácií dokáže kresliť šípky, čiary, tvary, zvýraznenia, číslované značky, text a bezpečné redakcie. Dokáže tiež orezať alebo vystrihnúť časť obrázka, extrahovať z neho text a pridať pozadie. V editore stlačte `Return`, ak chcete hotové PNG skopírovať a uložiť, `Ctrl + C`, ak ho chcete skopírovať bez uloženia, alebo `Ctrl + S`, ak ho chcete uložiť bez kopírovania.

Uložené snímky obrazovky končia predvolene v `~/Pictures/Screenshots` s názvom ako `screenshot-2026-08-13_14-22-05-firefox.png`. Nastavte premennú prostredia `OMASNAP_SCREENSHOT_DIR`, ak chcete použiť iný adresár. Kde umiestniť premenné prostredia, nájdete v [častých otázkach](51-faq.md). Omasnap adresár vytvorí, keď ukladá prvú snímku. Nastavte `[output] autosave = false` v `~/.config/omasnap/omasnap.conf`, ak chcete vypnúť automatické ukladanie; snímky sa potom iba skopírujú a zobrazia sa v náhľade na 7 sekúnd, ktorý môžete nechať na obrazovke jeho tlačidlom pripnutia alebo pomocou `Ctrl + P`.

Z terminálu otvorí `omarchy screenshot` rovnaké prekrytie a môžete si vybrať jeho počiatočný režim: `omarchy capture screenshot region`, `windows`, `fullscreen` alebo `scroll`. Druhý argument `copy` alebo `save` pošle snímku rovno do daného cieľa. Ak chcete pred výstupom upravovať, použite `omarchy screenshot --editor=overlay` pre editor na celú obrazovku alebo `omarchy screenshot --editor=window` pre samostatné okno.

### Ovládanie výberu z klávesnice

Kým je výber otvorený, vôbec nemusíte používať myš:

| Kláves | Funkcia |
| --- | -------- |
| `S` | Prepnutie režimu posúvateľnej oblasti |
| `Super + Arrow keys` | Presun medzi oknami v režime Window |
| `Return` | Zachytenie zvýrazneného okna |
| `Ctrl + A` | Zachytenie celého zameraného monitora |
| `R` | Obnovenie poslednej oblasti nakreslenej v tejto relácii |
| `Esc` | Zatvorenie Omasnap |

Tieto väzby existujú iba kým je Omasnap otvorený, takže nemôžu kolidovať s ničím vo vašej vlastnej konfigurácii.

## Nahrávanie obrazovky

`Alt + Print Screen` otvorí _Trigger > Capture > Screenrecord_, ktoré sa spýta, čo chcete mať na zvukovej stope: žiadny zvuk, zvuk pracovnej plochy, pracovnú plochu plus mikrofón alebo pracovnú plochu plus mikrofón plus webkameru. Tá posledná možnosť sa zobrazí iba vtedy, ak máte skutočne pripojenú kameru. Vyberte jednu a výber nahrávania Omarchy vám umožní potiahnuť oblasť alebo kliknúť na okno či monitor. Ak chcete ponuku preskočiť a nahrávať bez zvuku rovno, stlačte `Super + Shift + Ctrl + Alt + C`.

Výsledkom je MP4 v `~/Videos` s názvom `screenrecording-2026-08-13_14-22-05.mp4`. Nastavte `OMARCHY_SCREENRECORD_DIR`, ak to chcete zmeniť, ale všimnite si, že na rozdiel od adresára snímok obrazovky tento už musí existovať, inak sa nahrávanie odmietne spustiť.

Nahrávanie beží na gpu-screen-recorder, ktorý kóduje na GPU pri 60fps a v prípade potreby sa vráti k CPU. Čokoľvek väčšie ako 4K sa nahráva v 4K, takže sa súbor prehrá všade. Na GPU, ktoré nepodporuje, ako napríklad Apple Silicon, Omarchy namiesto toho nahráva pomocou wf-recorder.

Kým nahrávate, v hornom paneli sa zobrazí malý indikátor. Kliknutím naň nahrávanie zastavíte. Zastaviť môžete aj opätovným stlačením `Alt + Print Screen` alebo položkou _Stop Screenrecording_ v časti _Trigger > Capture > Screenrecord_, ktorá sa zobrazí iba vtedy, kým niečo skutočne nahráva.

Zastavenie pred odovzdaním súboru urobí trochu poriadku: prvý snímok sa oreže a ak je prítomný zvuk, jeho hlasitosť sa vyrovná (na -14 LUFS) a prasknutie na úplnom začiatku sa stlmí. Potom sa zobrazí oznámenie s miniatúrou z nahrávky. Vyberte _Open_, ak chcete súbor prehrať v Omaview, alebo _Cut_, ak ho chcete orezať v Omacut.

### Prekrytie webkamery

Keď nahrávate s webkamerou, kamera sa zobrazí ako pripnuté, orezané portrétové okno v pravom dolnom rohu toho, čo nahrávate. Ak sedí na niečom, čo potrebujete, zmeňte jej veľkosť za behu:

| Klávesová skratka | Funkcia |
| ------ | -------- |
| `Super + Alt + [` | Zmenšenie prekrytia webkamery |
| `Super + Alt + ]` | Zväčšenie prekrytia webkamery |

Existujú tri veľkosti (malá, stredná a veľká) a klávesové skratky medzi nimi krokovo prepínajú. Stredná je predvolená. Sú proporcionálne voči nahrávke, takže kamera zaberá rovnaký podiel snímky, či nahrávate 1080p monitor alebo 6K monitor. A ak ste nahrali oblasť namiesto celého displeja, prekrytie sa ukotví do rohu tej oblasti namiesto rohu monitora, takže zostane vnútri záberu.

Môžete ju tiež zavolať priamo pomocou `omarchy capture webcam resize small` alebo `reset`, ak sa chcete vrátiť k strednej.

## Zdieľanie obrazovky počas hovoru

Keď stlačíte tlačidlo zdieľania vo videohovore, či už je to v Google Meet, Zoom, Teams alebo Slack v prehliadači alebo ako webová aplikácia, Omarchy otvorí svoj vlastný výber a spýta sa, čo má druhá strana vidieť. Riadí sa vašou témou a zobrazuje náhľad každej možnosti.

1. Začnite zdieľať z hovoru, rovnako ako na akomkoľvek inom systéme.
2. Vyberte, čo zdieľať: jednu z vašich obrazoviek (to je karta, na ktorej sa výber otvorí), jedno okno alebo oblasť, ktorú potiahnete.
3. Kliknite na náhľad. Stačí jedno kliknutie.

Zdieľanie zastavte zo samotného hovoru.

Rovnaký výber sa zobrazí pre každú inú aplikáciu, ktorá požiada o zachytenie vašej obrazovky.

## Text, QR kódy a farby

`Super + Ctrl + Print Screen` vyberie oblasť a vloží text v nej do schránky. To je popísané v [extrakcii textu](15-text-extraction-dictation.md#text-extraction).

_Trigger > Capture > QR Code_ robí rovnaký trik pre QR kódy. Vyberte oblasť s kódom a dekódovaná hodnota prejde do schránky. Hľadá iba QR kódy, nie iné čiarové kódy.

Dekódovaná hodnota ide do schránky a nikam inam. Nevytlačí sa, nie je v oznámení a nezostane v [histórii schránky](11-unified-clipboard-history.md#clipboard-history). QR kódy bežne nesú tajomstvá, ako napríklad nastavovací kód pre dvojfaktorové overovanie, a také niečo v protokole nechcete. Vkladanie stále funguje v poriadku.

`Super + Print Screen` (alebo _Trigger > Capture > Color_) zmení kurzor na kvapkadlo. Kliknite na čokoľvek na obrazovke a farba skončí v schránke. Opätovným stlačením klávesovej skratky sa vrátite bez výberu.

## Prekódovanie pred zdieľaním

Nahrávka obrazovky v 4K alebo surové HEIC z telefónu je často príliš veľká na to, aby ste ju len tak poslali. `Super + Ctrl + .` (alebo _Trigger > Transcode_) to napraví. Ponúkne vám fuzzy výber súboru nad `~/Pictures` a `~/Videos`, potom sa spýta na formát a veľkosť.

Obrázky prejdú do jpg alebo png vo vysokej, strednej alebo nízkej, ktoré obmedzia šírku na 3160, 2160 a 1080 pixelov. Videá prejdú do mp4 alebo animovaného gif vo 4k, 1080p alebo 720p. Prevedený súbor sa zapíše vedľa originálu s rozlíšením v názve (`demo-1080p.mp4`) a cesta sa skopíruje do schránky ako URI súboru, takže ju môžete vložiť priamo do aplikácie, ktorá prijíma pretiahnuté súbory.

Funguje to aj z terminálu, ak už viete, čo chcete: `omarchy transcode ~/Videos/demo.mov mp4 1080p`. K dispozícii je tiež `omarchy transcode ascii`, ktoré zmení obrázok na ASCII art. To je najmä pre [branding](42-branding.md).

## Odoslanie niekam

Keď máte súbor, `Super + Ctrl + S` otvorí ponuku Share a pošle ho na iné zariadenie vo vašej sieti cez LocalSend. Pozrite si [LocalSend](20-guis.md#localsend) ohľadom toho.
