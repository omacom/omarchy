# Snímky obrazovky a nahrávanie

Všetko, čo môžete zachytiť z obrazovky, visí na klávese `Print Screen`. Samotný kláves urobí snímku a modifikátory urobia nahrávku, vyberú farbu alebo text vnútri oblasti. Ak vaša klávesnica kláves `Print Screen` vôbec nemá, `Super + Ctrl + Alt + C` urobí rovnakú snímku obrazovky a `Super + Ctrl + C` otvorí celú sadu ako ponuku.

| Klávesová skratka | Funkcia |
| ------ | -------- |
| `Print Screen` | Snímka obrazovky |
| `Super + Ctrl + Alt + C` | Snímka obrazovky |
| `Alt + Print Screen` | Nahrávanie obrazovky (alebo zastavenie toho, ktoré beží) |
| `Super + Shift + Ctrl + Alt + C` | Nahrávanie obrazovky bez zvuku, bez ponuky (opätovným stlačením zastavíte) |
| `Super + Print Screen` | Výber farby |
| `Super + Ctrl + Print Screen` | Extrahovať text z oblasti |
| `Super + Ctrl + C` | Ponuka zachytávania |
| `Super + Ctrl + .` | Prekódovať obrázok alebo video |

## Snímky obrazovky

Stlačte `Print Screen` (alebo `Super + Ctrl + Alt + C`) a Omasnap, nástroj Omarchy na snímky obrazovky, zachytí zameraný monitor skôr, než sa zobrazí jeho prekrytie, takže sa pod vami nič neposunie, kým mierite. Potiahnutím vyberte voľnú oblasť, kliknutím na okno ho zachyťte alebo kliknutím na prázdne miesto zachyťte celý monitor. Stlačením `S` pred kreslením zachytíte posúvateľnú oblasť. Zmenili ste názor? Opätovným stlačením rovnakého klávesu Omasnap zatvoríte.

Po výbere oblasti Omasnap snímku uloží, skopíruje ju do schránky a zobrazí oznámenie s jej miniatúrou, podobne ako pri uloženej nahrávke obrazovky. Vyberte Open na zobrazenie uloženej snímky vo vašom prehliadači obrázkov alebo Edit na jej anotovanie.

Editor anotácií dokáže kresliť šípky, čiary, tvary, zvýraznenia, číslované značky, text a bezpečné redakcie. Dokáže tiež orezať alebo vystrihnúť časť obrázka, extrahovať z neho text a pridať pozadie. V editore stlačením `Return` skopírujete a uložíte hotové PNG, `Ctrl + C` ho skopírujete bez uloženia alebo `Ctrl + S` ho uložíte bez kopírovania.

Uložené snímky obrazovky sa predvolene ukladajú do `~/Pictures/Screenshots` s názvom ako `screenshot-2026-08-13_14-22-05-firefox.png`. Nastavte premennú prostredia `OMASNAP_SCREENSHOT_DIR`, ak chcete použiť iný adresár. Pozrite si [časté otázky](51-faq.md), kde nájdete, kam umiestniť premenné prostredia. Omasnap vytvorí adresár pri uložení prvej snímky. Nastavením `[output] autosave = false` v `~/.config/omasnap/omasnap.conf` zakážete automatické ukladanie; snímky sa potom iba skopírujú a zobrazia sa v náhľade na 7 sekúnd, ktorý môžete nechať na obrazovke pomocou jeho tlačidla pripnutia alebo `Ctrl + P`.

Z terminálu otvorí `omarchy screenshot` rovnaké prekrytie a môžete si vybrať jeho počiatočný režim: `omarchy capture screenshot region`, `windows`, `fullscreen` alebo `scroll`. Druhý argument `copy` alebo `save` odošle snímku priamo do daného cieľa. Ak chcete pred výstupom upravovať, použite `omarchy screenshot --editor=overlay` pre editor na celú obrazovku alebo `omarchy screenshot --editor=window` pre samostatné okno.

### Ovládanie výberu z klávesnice

Kým je výber zobrazený, myš vôbec nemusíte používať:

| Kláves | Funkcia |
| --- | -------- |
| `S` | Prepnúť režim posúvateľnej oblasti |
| `Super + Arrow keys` | Pohyb medzi oknami v režime Window |
| `Return` | Zachytiť zvýraznené okno |
| `Ctrl + A` | Zachytiť celý zameraný monitor |
| `R` | Obnoviť poslednú oblasť nakreslenú v tejto relácii |
| `Esc` | Zatvoriť Omasnap |

Tieto väzby existujú iba kým je Omasnap otvorený, takže nemôžu kolidovať s ničím vo vašej vlastnej konfigurácii.

## Nahrávanie obrazovky

`Alt + Print Screen` otvorí _Trigger > Capture > Screenrecord_, ktoré sa opýta, čo chcete na zvukovej stope: žiadny zvuk, zvuk pracovnej plochy, pracovnú plochu plus mikrofón alebo pracovnú plochu plus mikrofón plus webkameru. Tá posledná možnosť sa zobrazí iba vtedy, ak máte skutočne pripojenú kameru. Vyberte jednu a výber nahrávania v Omarchy vám umožní potiahnutím vybrať oblasť alebo kliknúť na okno či monitor. Ak chcete ponuku preskočiť a nahrávať hneď bez zvuku, stlačte `Super + Shift + Ctrl + Alt + C`.

Výsledkom je MP4 v `~/Videos` s názvom `screenrecording-2026-08-13_14-22-05.mp4`. Nastavením `OMARCHY_SCREENRECORD_DIR` to zmeníte, ale všimnite si, že na rozdiel od adresára snímok obrazovky musí tento už existovať, inak sa nahrávanie odmietne spustiť.

Nahrávanie beží na gpu-screen-recorder, ktorý kóduje na GPU pri 60fps a v prípade potreby prejde na CPU. Všetko väčšie ako 4K sa nahráva v 4K, takže sa súbor prehrá všade. Na GPU, ktoré nepodporuje, ako je Apple Silicon, Omarchy namiesto toho nahráva pomocou wf-recorder.

Počas nahrávania sa v hornom paneli zobrazí malý indikátor. Kliknutím naň nahrávanie zastavíte. Zastaviť môžete aj opätovným stlačením `Alt + Print Screen` alebo položkou _Stop Screenrecording_ v časti _Trigger > Capture > Screenrecord_, ktorá sa zobrazí iba vtedy, keď sa skutočne niečo nahráva.

Zastavenie pred odovzdaním súboru trochu uprace: prvá snímka sa oreže a ak je prítomný zvuk, jeho hlasitosť sa vyrovná (na -14 LUFS) a prasknutie na úplnom začiatku sa stlmí. Potom sa zobrazí oznámenie s miniatúrou z nahrávky. Vyberte _Open_ na prehranie súboru v Omaview alebo _Cut_ na jeho orezanie v Omacut.

### Viditeľné klávesové skratky

Robíte screencast? Zapnite _Trigger > Toggle > Visible Hotkeys On_ (alebo spustite `omarchy toggle visible-hotkeys`) a každá klávesová skratka, ktorú stlačíte, sa zobrazí na obrazovke ako rad klávesov. Zobrazujú sa iba kombinácie so `Super`, `Ctrl` alebo `Alt`, nikdy to, čo píšete, takže heslo neskončí v nahrávke. _Visible Hotkeys Off_ na rovnakom mieste to znova vypne.

### Prekrytie webkamery

Keď nahrávate s webkamerou, kamera sa zobrazí ako pripnuté, orezané okno na výšku v pravom dolnom rohu toho, čo nahrávate. Ak sedí na niečom, čo potrebujete, zmeňte jeho veľkosť za behu:

| Klávesová skratka | Funkcia |
| ------ | -------- |
| `Super + Alt + [` | Zmenšiť prekrytie webkamery |
| `Super + Alt + ]` | Zväčšiť prekrytie webkamery |

Existujú tri veľkosti (malá, stredná a veľká) a klávesové skratky medzi nimi prechádzajú. Stredná je predvolená. Sú úmerné nahrávke, takže kamera zaberá rovnaký podiel záberu, či nahrávate 1080p monitor alebo 6K monitor. A ak ste nahrali oblasť namiesto celého displeja, prekrytie sa ukotví do rohu tejto oblasti namiesto rohu monitora, takže zostane vnútri záberu.

Môžete to tiež zavolať priamo pomocou `omarchy capture webcam resize small` alebo `reset` na návrat k strednej veľkosti.

## Zdieľanie obrazovky počas hovoru

Keď stlačíte tlačidlo zdieľania vo videohovore, či už je to v Google Meet, Zoom, Teams alebo Slack v prehliadači alebo ako webová aplikácia, Omarchy otvorí vlastný výber a opýta sa, čo má druhá strana vidieť. Riadí sa vašou témou a zobrazuje náhľad každej možnosti.

1. Začnite zdieľať z hovoru, rovnako ako na akomkoľvek inom systéme.
2. Vyberte, čo chcete zdieľať: jednu z vašich obrazoviek (to je karta, na ktorej sa výber otvorí), jedno okno alebo oblasť, ktorú vyberiete potiahnutím.
3. Kliknite na náhľad. Stačí jedno kliknutie.

Zdieľanie zastavíte z hovoru samotného.

Rovnaký výber sa zobrazí pre akúkoľvek inú aplikáciu, ktorá požiada o zachytenie vašej obrazovky.

## Text, QR kódy a farby

`Super + Ctrl + Print Screen` vyberie oblasť a umiestni text v nej do schránky. Tomu sa venuje [extrakcia textu](15-text-extraction-dictation.md#text-extraction).

_Trigger > Capture > QR Code_ robí rovnaký trik pre QR kódy. Vyberte oblasť s kódom a dekódovaná hodnota prejde do schránky. Hľadá iba QR kódy, nie iné čiarové kódy.

Dekódovaná hodnota ide do schránky a nikam inam. Nevytlačí sa, nie je v oznámení a nezostane v [histórii schránky](11-unified-clipboard-history.md#clipboard-history). QR kódy bežne nesú tajomstvá, ako je nastavovací kód pre dvojfaktorové overovanie, a to nechcete mať v logu. Vkladanie stále funguje bez problémov.

`Super + Print Screen` (alebo _Trigger > Capture > Color_) zmení kurzor na kvapkadlo. Kliknite na čokoľvek na obrazovke a farba skončí v schránke. Opätovným stlačením klávesovej skratky sa vrátite bez výberu.

## Prekódovanie pred zdieľaním

Nahrávka obrazovky v 4K alebo surové HEIC z vášho telefónu je často príliš veľké na to, aby ste ho len tak poslali. `Super + Ctrl + .` (alebo _Trigger > Transcode_) to vyrieši. Ponúkne vám fuzzy výber súborov nad `~/Pictures` a `~/Videos` a potom sa opýta na formát a veľkosť.

Obrázky idú do jpg alebo png vo vysokej, strednej alebo nízkej kvalite, ktoré obmedzujú šírku na 3160, 2160 a 1080 pixelov. Videá idú do mp4 alebo animovaného gif v 4k, 1080p alebo 720p. Prevedený súbor sa zapíše vedľa originálu s rozlíšením v názve (`demo-1080p.mp4`) a cesta sa skopíruje do schránky ako URI súboru, takže ju môžete vložiť priamo do aplikácie, ktorá prijíma súbory presunutím.

Funguje to aj z terminálu, ak už viete, čo chcete: `omarchy transcode ~/Videos/demo.mov mp4 1080p`. Existuje aj `omarchy transcode ascii`, ktoré premení obrázok na ASCII art. To je hlavne pre [branding](42-branding.md).

### Zväčšovanie a prepisovanie

Ďalšie dva príkazy používajú [lokálne modely](32-ai.md#local-models), takže nič neopustí váš počítač:

- `omarchy media upscale photo.png --5k` zväčší obrázok a uloží ho vedľa originálu. Model najprv nastavte pomocou `omarchy models use best upscale`.
- `omarchy media transcribe meeting.m4a` vypíše, čo sa hovorí v nahrávke alebo videu, a `omarchy media transcribe talk.mp4 -o talk.srt` vytvorí titulky. Model najprv nastavte pomocou `omarchy models use best voice`.

## Poslanie niekam

Keď máte súbor, `Super + Ctrl + S` otvorí ponuku Share a odošle ho na iné zariadenie vo vašej sieti cez LocalSend. Pozrite si [LocalSend](20-guis.md#localsend).
