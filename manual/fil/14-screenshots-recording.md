# Mga Screenshot at Recording

Lahat ng makukuha mo mula sa screen ay nakadepende sa `Print Screen` key. Ang key na ito nang mag-isa ay kukuha ng larawan, at ang mga modifier ay kukuha ng recording, ng isang kulay, o ng teksto sa loob ng isang region. Kung wala talagang `Print Screen` key ang keyboard mo, kukuha ng parehong screenshot ang `Super + Ctrl + Alt + C`, at bubuksan ng `Super + Ctrl + C` ang buong set bilang isang menu.

| Hotkey | Gamit |
| ------ | -------- |
| `Print Screen` | Screenshot |
| `Super + Ctrl + Alt + C` | Screenshot |
| `Alt + Print Screen` | Screenrecord (o ihinto ang tumatakbong isa) |
| `Super + Shift + Ctrl + Alt + C` | Screenrecord nang walang audio, nilalaktawan ang menu (pindutin ulit para ihinto) |
| `Super + Print Screen` | Tagapili ng kulay |
| `Super + Ctrl + Print Screen` | Kunin ang teksto mula sa isang region |
| `Super + Ctrl + C` | Menu ng pag-capture |
| `Super + Ctrl + .` | I-transcode ang isang larawan o video |

## Mga Screenshot

Pindutin ang `Print Screen` (o `Super + Ctrl + Alt + C`) at kukunan ng Omasnap, ang screenshot tool ng Omarchy, ang nakatuong monitor bago lumabas ang overlay nito, kaya walang gagalaw sa ilalim mo habang pumupuntirya ka. I-drag ang isang freeform na region, i-click ang isang window para kunan ito, o i-click ang bakanteng espasyo para kunan ang buong monitor. Pindutin ang `S` bago gumuhit para kunan ang isang scrolling na region. Nagbago ang isip mo? Pindutin ulit ang parehong key para i-dismiss ang Omasnap.

Pagkapili mo ng isang area, ise-save ng Omasnap ang capture, kokopyahin ito sa clipboard, at magpapakita ng notification kasama ang thumbnail nito, tulad ng ginagawa ng isang naka-save na screen recording. Piliin ang Open para tingnan ang naka-save na shot sa image viewer mo, o ang Edit para lagyan ito ng annotation.

Puwedeng gumuhit ang annotation editor ng mga arrow, linya, hugis, highlight, mga numeradong marker, teksto, at mga secure na redaction. Puwede rin nitong i-crop o putulin ang bahagi ng larawan, kunin ang teksto nito, at magdagdag ng backdrop. Sa editor, pindutin ang `Return` para kopyahin at i-save ang natapos na PNG, ang `Ctrl + C` para kopyahin ito nang hindi sine-save, o ang `Ctrl + S` para i-save ito nang hindi kinokopya.

Sa `~/Pictures/Screenshots` ang default na bagsakan ng mga naka-save na screenshot, na may pangalang tulad ng `screenshot-2026-08-13_14-22-05-firefox.png`. Itakda ang `OMASNAP_SCREENSHOT_DIR` environment variable para gumamit ng ibang directory. Tingnan [ang FAQ](51-faq.md) para sa kung saan ilalagay ang mga environment variable. Ginagawa ng Omasnap ang directory kapag sine-save nito ang unang shot. Itakda ang `[output] autosave = false` sa `~/.config/omasnap/omasnap.conf` para i-disable ang awtomatikong pag-save; kokopyahin na lang ang mga capture, at ipapakita sa isang preview sa loob ng 7 segundo na puwede mong panatilihin sa screen gamit ang pin button nito o ang `Ctrl + P`.

Mula sa terminal, bubuksan ng `omarchy screenshot` ang parehong overlay, at puwede mong piliin ang panimulang mode nito: `omarchy capture screenshot region`, `windows`, `fullscreen`, o `scroll`. Ang pangalawang argument na `copy` o `save` ay direktang magpapadala ng shot sa destinasyong iyon. Para mag-edit bago ang output, gamitin ang `omarchy screenshot --editor=overlay` para sa isang fullscreen na editor o ang `omarchy screenshot --editor=window` para sa isang hiwalay na window.

### Pagmamaniobra sa picker gamit ang keyboard

Habang nakabukas ang selection, hindi mo na kailangang gumamit ng mouse kahit kailan:

| Key | Gamit |
| --- | -------- |
| `S` | I-toggle ang scrolling-region mode |
| `Super + Arrow keys` | Gumalaw sa pagitan ng mga window sa Window mode |
| `Return` | Kunan ang naka-highlight na window |
| `Ctrl + A` | Kunan ang buong nakatuong monitor |
| `R` | Ibalik ang huling region na iginuhit sa session na ito |
| `Esc` | I-dismiss ang Omasnap |

Ang mga binding na ito ay umiiral lang habang bukas ang Omasnap, kaya hindi sila makakabangga ng kahit ano sa sarili mong config.

## Pag-record ng screen

Bubuksan ng `Alt + Print Screen` ang _Trigger > Capture > Screenrecord_, na magtatanong kung ano ang gusto mo sa soundtrack: walang audio, desktop audio, desktop plus microphone, o desktop plus microphone plus webcam. Lalabas lang ang huling iyon kung may camera ka talagang nakasaksak. Pumili ng isa at hahayaan ka ng recording picker ng Omarchy na mag-drag ng isang region o mag-click ng isang window o monitor. Para laktawan ang menu at mag-record agad nang walang audio, pindutin ang `Super + Shift + Ctrl + Alt + C`.

MP4 sa `~/Videos` ang resulta, na pinangalanang `screenrecording-2026-08-13_14-22-05.mp4`. Itakda ang `OMARCHY_SCREENRECORD_DIR` para baguhin iyon, pero tandaan na hindi tulad ng screenshot directory, kailangan nang umiral ito, kung hindi ay tatangging magsimula ang recording.

Tumatakbo ang pag-record sa gpu-screen-recorder, na nag-e-encode sa GPU sa 60fps at bumabalik sa CPU kung kailangan. Anumang mas malaki sa 4K ay nire-record sa 4K, kaya nagpe-play ang file kahit saan. Sa mga GPU na hindi nito sinusuportahan, tulad ng sa Apple Silicon, nagre-record ang Omarchy gamit ang wf-recorder sa halip.

Habang nagre-record ka, may lalabas na maliit na indicator sa top bar. I-click ito para huminto. Puwede ka ring huminto gamit ang `Alt + Print Screen` ulit, o gamit ang _Stop Screenrecording_ entry sa ilalim ng _Trigger > Capture > Screenrecord_, na lumalabas lang habang may aktwal na nagre-record.

May kaunting paglilinis na ginagawa ang paghinto bago nito ibigay sa iyo ang file: tina-trim ang unang frame, at kung may audio, pinapantay ang loudness nito (sa -14 LUFS) at mina-mute ang pop sa pinakasimula. Pagkatapos ay may lalabas na notification na may thumbnail mula sa recording. Piliin ang _Open_ para i-play ang file sa Omaview, o ang _Cut_ para i-trim ito sa Omacut.

### Ang webcam overlay

Kapag nag-record ka gamit ang isang webcam, lalabas ang camera bilang isang naka-pin, naka-crop na portrait window sa ibabang kanang sulok ng anumang nire-record mo. Kung nakapatong ito sa isang bagay na kailangan mo, i-resize ito habang tumatakbo:

| Hotkey | Gamit |
| ------ | -------- |
| `Super + Alt + [` | Paliitin ang webcam overlay |
| `Super + Alt + ]` | Palakihin ang webcam overlay |

May tatlong laki (maliit, katamtaman, at malaki) at ang mga hotkey ay humahakbang sa pagitan ng mga ito. Katamtaman ang default. Proporsyonal sila sa recording, kaya parehong bahagi ng frame ang kinukuha ng camera kahit 1080p monitor o 6K na monitor ang nire-record mo. At kung region ang ni-record mo sa halip na buong display, aangkla ang overlay sa sulok ng region na iyon sa halip na sa monitor, kaya mananatili ito sa loob ng shot.

Puwede mo rin itong tawagin nang direkta gamit ang `omarchy capture webcam resize small`, o ang `reset` para bumalik sa katamtaman.

## Pagbabahagi ng screen mo sa isang tawag

Kapag pinindot mo ang share button sa isang video call, nasa Google Meet, Zoom, Teams, o Slack man iyan sa browser o bilang isang web app, bubuksan ng Omarchy ang sarili nitong picker at tatanungin kung ano ang dapat makita ng kabilang panig. Sumusunod ito sa theme mo, at nagpapakita ng preview ng bawat pagpipilian.

1. Simulan ang pagbabahagi mula sa tawag, sa parehong paraan na gagawin mo sa anumang ibang system.
2. Piliin kung ano ang ibabahagi: isa sa mga screen mo (iyon ang tab na bubuksan ng picker), isang window lang, o isang region na ida-drag mo palabas.
3. I-click ang preview. Sapat na ang isang click.

Huminto sa pagbabahagi mula mismo sa tawag.

Ang parehong picker ay lalabas para sa anumang ibang app na humihiling na kunan ang screen mo.

## Teksto, mga QR code, at mga kulay

Pipili ang `Super + Ctrl + Print Screen` ng isang region at ilalagay ang teksto sa loob nito sa clipboard. Sakop iyan sa [pagkuha ng teksto](15-text-extraction-dictation.md#text-extraction).

Ginagawa ng _Trigger > Capture > QR Code_ ang parehong trick para sa mga QR code. Piliin ang region na may code sa loob nito, at ang na-decode na value ay mapupunta sa clipboard. Mga QR code lang ang hinahanap nito, hindi ang ibang mga barcode.

Ang na-decode na value ay mapupunta sa clipboard at wala nang ibang lugar. Hindi ito ini-print, wala ito sa notification, at hindi ito mananatili sa [kasaysayan ng clipboard](11-unified-clipboard-history.md#clipboard-history). Karaniwang may dalang mga sikreto ang mga QR code, tulad ng setup code para sa two-factor authentication, at ayaw mong mapunta iyon sa isang log. Gumagana pa rin nang maayos ang pag-paste.

Gagawing eyedropper ng `Super + Print Screen` (o _Trigger > Capture > Color_) ang cursor. I-click ang kahit ano sa screen at mapupunta ang kulay sa clipboard. Pindutin ulit ang hotkey para umatras nang hindi pumipili.

## Pag-transcode bago ka magbahagi

Ang isang 4K screen recording o isang raw na HEIC mula sa phone mo ay madalas na masyadong malaki para basta na lang ipadala. Aayusin iyan ng `Super + Ctrl + .` (o _Trigger > Transcode_). Mag-aalok ito sa iyo ng isang fuzzy file picker sa ibabaw ng `~/Pictures` at `~/Videos`, pagkatapos ay magtatanong ng isang format at isang laki.

Mapupunta ang mga larawan sa jpg o png sa high, medium, o low, na nagtatakda ng lapad sa 3160, 2160, at 1080 pixels. Mapupunta ang mga video sa mp4 o isang animated gif sa 4k, 1080p, o 720p. Isusulat ang na-convert na file katabi ng orihinal na may resolution sa pangalan (`demo-1080p.mp4`), at kokopyahin ang path sa clipboard bilang isang file URI, kaya puwede mo itong i-paste nang direkta sa isang app na tumatanggap ng mga file drop.

Gumagana rin ito mula sa terminal, kung alam mo na kung ano ang gusto mo: `omarchy transcode ~/Videos/demo.mov mp4 1080p`. Mayroon ding `omarchy transcode ascii`, na ginagawang ASCII art ang isang larawan. Para iyon karamihan sa [pagba-brand](42-branding.md).

## Pagpapadala nito kung saan

Kapag nakuha mo na ang file, bubuksan ng `Super + Ctrl + S` ang Share menu at ipapadala ito sa ibang device sa network mo sa pamamagitan ng LocalSend. Tingnan ang [LocalSend](20-guis.md#localsend) para roon.
