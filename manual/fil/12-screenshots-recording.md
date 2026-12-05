# Mga Screenshot at Pagre-record

Lahat ng maaari mong kunin mula sa screen ay nakasabit sa Print Screen key. Isang key lang ang kukuha ng larawan, at ang mga modifier ang kukuha ng recording, ng kulay, o ng teksto sa loob ng isang region. Kung wala talagang Print Screen key ang keyboard mo, `Super + Ctrl + Alt + C` ang kukuha ng parehong screenshot, at `Super + Ctrl + C` ang magbubukas ng buong set bilang isang menu.

| Hotkey | Gawain |
| ------ | -------- |
| `Print Screen` | Screenshot |
| `Super + Ctrl + Alt + C` | Screenshot |
| `Alt + Print Screen` | Screenrecord (o ihinto ang tumatakbong isa) |
| `Super + Shift + Ctrl + Alt + C` | Screenrecord na walang audio, nilalaktawan ang menu (pindutin ulit para ihinto) |
| `Super + Print Screen` | Colour picker |
| `Super + Ctrl + Print Screen` | Kunin ang teksto mula sa isang region |
| `Super + Ctrl + C` | Capture menu |
| `Super + Ctrl + .` | Mag-transcode ng larawan o video |

## Mga Screenshot

Pindutin ang `Print Screen` (o `Super + Ctrl + Alt + C`) at kukunan ng Omasnap ang naka-focus na monitor bago lumitaw ang overlay nito, kaya walang gumagalaw sa ilalim mo habang pumupuntirya ka. Mag-drag ng freeform na region, mag-click ng window para kunan ito, o mag-click sa bakanteng espasyo para kunan ang buong monitor. Pindutin ang `S` bago gumuhit para kumuha ng scrolling na region. Nagbago ang isip mo? Pindutin ulit ang parehong key para isara ang Omasnap.

Pagkapili mo ng isang area, ise-save ng Omasnap ang capture, kokopyahin ito sa clipboard, at magpapakita ng notification na may thumbnail nito, tulad ng ginagawa ng isang naka-save na screen recording. Piliin ang Open para tingnan ang naka-save na shot sa image viewer mo, o ang Edit para lagyan ito ng annotation.

Ang annotation editor ay maaaring gumuhit ng mga arrow, linya, hugis, highlight, may numerong marker, teksto, at secure na redaction; mag-crop o mag-cut out ng bahagi ng larawan; mag-OCR ng teksto nito; at magdagdag ng backdrop. Sa editor, pindutin ang `Enter` para kopyahin at i-save ang natapos na PNG, ang `Ctrl + C` para kopyahin ito nang hindi sine-save, o ang `Ctrl + S` para i-save ito nang hindi kinokopya.

Ang mga naka-save na screenshot ay napupunta sa `~/Pictures/Screenshots` bilang default, na may pangalang tulad ng `screenshot-2026-08-13_14-22-05-firefox.png`. Itakda ang `OMASNAP_SCREENSHOT_DIR` para gumamit ng ibang directory — tingnan ang [ang FAQ](46-faq.md) para sa kung saan ilalagay ang mga session environment variable. Ginagawa ng Omasnap ang directory kapag sine-save nito ang unang shot. Itakda ang `[output] autosave = false` sa `~/.config/omasnap/omasnap.conf` para i-disable ang awtomatikong pag-save; ang mga capture ay kokopyahin na lang pagkatapos, at ipapakita sa isang preview sa loob ng 7 segundo na maaari mong panatilihin sa screen gamit ang pin button nito o ang `Ctrl + P`.

Mula sa terminal, bubuksan ng `omarchy screenshot` ang parehong overlay, at maaari mong piliin ang panimulang mode nito: `omarchy capture screenshot region`, `windows`, `fullscreen`, o `scroll`. Ang pangalawang argument na `copy` o `save` ay direktang magpapadala ng shot sa destinasyong iyon. Para mag-edit bago ang output, gamitin ang `omarchy screenshot --editor=overlay` para sa isang fullscreen na editor o ang `omarchy screenshot --editor=window` para sa isang hiwalay na window.

### Pagkontrol sa picker mula sa keyboard

Habang nakabukas ang selection, hindi mo na kailangang gumamit ng mouse:

| Key | Gawain |
| --- | -------- |
| `S` | I-toggle ang scrolling-region mode |
| `Super + Arrow keys` | Lumipat-lipat sa mga window sa Window mode |
| `Return` | Kunin ang naka-highlight na window |
| `Ctrl + A` | Kunin ang buong naka-focus na monitor |
| `R` | Ibalik ang huling region na ginuhit sa session na ito |
| `Esc` | Isara ang Omasnap |

Ang mga binding na ito ay umiiral lang habang bukas ang Omasnap, kaya hindi sila maaaring sumalungat sa anuman sa sarili mong config.

## Pagre-record ng screen

Bubuksan ng `Alt + Print Screen` ang _Trigger > Capture > Screenrecord_, na magtatanong kung ano ang gusto mo sa soundtrack: walang audio, desktop audio, desktop plus microphone, o desktop plus microphone plus webcam. Ang huling iyon ay lalabas lang kung may camera ka talagang nakasaksak. Pumili ng isa at hahayaan ka ng recording picker ng Omarchy na mag-drag ng isang region o mag-click ng isang window o monitor. Para laktawan ang menu at mag-record kaagad nang walang audio, pindutin ang `Super + Shift + Ctrl + Alt + C`.

Tumatakbo ang pagre-record sa gpu-screen-recorder, na nag-e-encode sa GPU sa 60fps at babalik sa CPU kung kailangan. Anumang mas malaki sa 4K ay ire-record sa 4K, kaya magpe-play ang file kahit saan. Sa mga GPU na hindi nito sinusuportahan, tulad ng sa Apple Silicon, sa halip ay nagre-record ang Omarchy gamit ang wf-recorder. Ang resulta ay isang MP4 sa `~/Videos`, na pinangalanang `screenrecording-2026-08-13_14-22-05.mp4`. Itakda ang `OMARCHY_SCREENRECORD_DIR` para baguhin iyon — pero tandaan na hindi tulad ng screenshot directory, kailangang umiiral na ang isang ito, kung hindi ay tatangging magsimula ang recording.

Habang nagre-record ka, may isang maliit na indicator na lalabas sa bar. I-click ito para huminto. Maaari ka ring huminto gamit ang `Alt + Print Screen` ulit, o gamit ang _Stop Screenrecording_ entry sa ilalim ng _Trigger > Capture > Screenrecord_, na lalabas lang habang may aktwal na nagre-record.

May kaunting paglilinis ang paghinto bago nito ibigay sa iyo ang file: tini-trim ang unang frame, at kung may audio ito, nino-normalize ito sa -14 LUFS habang naka-mute ang PipeWire capture pop sa pinakasimula. Pagkatapos ay may lalabas na notification na may thumbnail mula sa recording. Piliin ang _Open_ para i-play ang file sa Omaview, o ang _Cut_ para i-trim ito sa Omacut.

### Ang webcam overlay

Kapag nag-record ka gamit ang isang webcam, lalabas ang camera bilang isang naka-pin, naka-crop na portrait window sa ibabang kanang sulok ng anumang nire-record mo. Kung nakapatong ito sa isang bagay na kailangan mo, i-resize ito kaagad:

| Hotkey | Gawain |
| ------ | -------- |
| `Super + Alt + [` | Paliitin ang webcam overlay |
| `Super + Alt + ]` | Palakihin ang webcam overlay |

May tatlong laki — maliit, katamtaman, at malaki — at ang mga hotkey ang humahakbang sa pagitan ng mga ito. Katamtaman ang default. Proporsyonal sila sa recording, kaya parehong bahagi ng frame ang sasakupin ng camera kahit 1080p monitor o 6K monitor ang nire-record mo. At kung region ang ni-record mo sa halip na isang buong display, ang overlay ay naka-anchor sa sulok ng region na iyon sa halip na sa monitor, kaya mananatili ito sa loob ng shot.

Maaari mo rin itong tawagin nang direkta gamit ang `omarchy-capture-webcam-resize small`, o `reset` para bumalik sa katamtaman.

## Teksto, mga QR code, at mga kulay

Pipili ang `Super + Ctrl + Print Screen` ng isang region at io-OCR ito papunta sa clipboard. Maayos itong tinalakay sa [Pagkuha ng Teksto at Diktasyon](11-text-extraction-dictation.md).

Ginagawa ng _Trigger > Capture > QR Code_ ang parehong trick para sa mga QR code. Piliin ang region na may code, at ang na-decode na value ay mapupunta sa clipboard. Mga QR code lang ang hinahanap nito — ang dense na content sa screen ay may ugaling mag-false-positive bilang isang barcode kung hindi. Mahalagang malaman: ang na-decode na value ay mapupunta sa clipboard at wala nang iba pa. Hindi ito ini-print, wala ito sa notification, at naka-mark ito bilang sensitive kaya hindi ito mananatili sa [kasaysayan ng clipboard](08-unified-clipboard-history.md). Karaniwang may dalang mga secret ang mga QR code — ang `otpauth://` URI sa likod ng isang 2FA setup code, halimbawa — at ayaw mong mapunta iyon sa isang log. Gumagana pa rin nang maayos ang pag-paste.

Gagawing eyedropper ng `Super + Print Screen` (o _Trigger > Capture > Color_) ang cursor. I-click ang anuman sa screen at mapupunta ang kulay sa clipboard. Pindutin ulit ang hotkey para umatras nang hindi pumipili.

## Pag-transcode bago ka magbahagi

Ang isang 4K screen recording o isang raw na HEIC mula sa telepono mo ay kadalasang masyadong malaki para basta na lang ipadala. Aayusin iyon ng `Super + Ctrl + .` (o _Trigger > Transcode_). Bibigyan ka nito ng isang fuzzy file picker sa `~/Pictures` at `~/Videos`, pagkatapos ay magtatanong ito ng isang format at isang laki.

Ang mga larawan ay nagiging jpg o png sa high, medium, o low, na naglilimita sa lapad sa 3160, 2160, at 1080 pixels. Ang mga video ay nagiging mp4 o isang animated gif sa 4k, 1080p, o 720p. Ang na-convert na file ay isinusulat sa tabi ng orihinal na may resolution sa pangalan — `demo-1080p.mp4` — at ang path ay kinokopya sa clipboard bilang isang file URI, kaya maaari mo itong i-paste nang direkta sa isang app na tumatanggap ng mga file drop.

Gumagana rin ito mula sa terminal, kung alam mo na kung ano ang gusto mo: `omarchy transcode ~/Videos/demo.mov mp4 1080p`. Mayroon ding `omarchy transcode ascii`, na ginagawang ASCII art ang isang larawan — ang isang iyon ay kadalasan para sa [pagba-brand](41-branding.md).

## Pagpapadala nito kung saan

Kapag nakuha mo na ang file, bubuksan ng `Super + Ctrl + S` ang Share menu at ipapadala ito sa ibang device sa network mo sa pamamagitan ng LocalSend. Tingnan ang [GUIs](22-guis.md) para roon.
