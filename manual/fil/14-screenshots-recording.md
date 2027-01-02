# Mga Screenshot at Pagre-record

Lahat ng puwede mong kunin mula sa screen ay nakasabit sa `Print Screen` key. Ang isang key na mag-isa ay kukuha ng larawan, at ang mga modifier ay kukuha ng recording, ng kulay, o ng text sa loob ng isang region. Kung wala talagang `Print Screen` key ang keyboard mo, ang `Super + Ctrl + Alt + C` ang kukuha ng parehong screenshot, at ang `Super + Ctrl + C` ang magbubukas sa buong set bilang isang menu.

| Hotkey | Gamit |
| ------ | -------- |
| `Print Screen` | Screenshot |
| `Super + Ctrl + Alt + C` | Screenshot |
| `Alt + Print Screen` | Screenrecord (o ihinto ang tumatakbo) |
| `Super + Shift + Ctrl + Alt + C` | Screenrecord na walang audio, nilalaktawan ang menu (pindutin ulit para huminto) |
| `Super + Print Screen` | Color picker |
| `Super + Ctrl + Print Screen` | Kunin ang text mula sa isang region |
| `Super + Ctrl + C` | Capture menu |
| `Super + Ctrl + .` | Mag-transcode ng larawan o video |

## Mga Screenshot

Pindutin ang `Print Screen` (o `Super + Ctrl + Alt + C`) at kukunan ng Omasnap, ang screenshot tool ng Omarchy, ang focused monitor bago lumabas ang overlay nito, kaya walang gumagalaw sa ilalim mo habang umaasinta ka. Mag-drag ng freeform na region, mag-click ng window para kunan ito, o mag-click sa bakanteng puwang para kunan ang buong monitor. Pindutin ang `S` bago gumuhit para kunan ang isang scrolling region. Nagbago ang isip mo? Pindutin ulit ang parehong key para i-dismiss ang Omasnap.

Pagkatapos mong pumili ng area, sine-save ng Omasnap ang capture, kinokopya ito sa clipboard, at nagpapakita ng notification na may thumbnail nito, gaya ng ginagawa ng isang na-save na screen recording. Piliin ang Open para tingnan ang na-save na kuha sa image viewer mo, o ang Edit para lagyan ito ng annotation.

Ang annotation editor ay puwedeng gumuhit ng mga arrow, linya, hugis, highlight, numeradong marker, text, at secure na redaction. Puwede rin itong mag-crop o mag-cut out ng bahagi ng image, kunin ang text nito, at magdagdag ng backdrop. Sa editor, pindutin ang `Return` para kopyahin at i-save ang natapos na PNG, ang `Ctrl + C` para kopyahin ito nang hindi sine-save, o ang `Ctrl + S` para i-save ito nang hindi kinokopya.

Ang mga na-save na screenshot ay napupunta sa `~/Pictures/Screenshots` bilang default, na may pangalang gaya ng `screenshot-2026-08-13_14-22-05-firefox.png`. Itakda ang `OMASNAP_SCREENSHOT_DIR` environment variable para gumamit ng ibang directory. Tingnan ang [ang FAQ](51-faq.md) para sa kung saan ilalagay ang mga environment variable. Ginagawa ng Omasnap ang directory kapag sine-save nito ang unang kuha. Itakda ang `[output] autosave = false` sa `~/.config/omasnap/omasnap.conf` para i-disable ang automatic na pag-save; ang mga capture ay kinokopya na lang, at ipinapakita sa isang preview sa loob ng 7 segundo na puwede mong panatilihin sa screen gamit ang pin button nito o ang `Ctrl + P`.

Mula sa terminal, bubuksan ng `omarchy screenshot` ang parehong overlay, at puwede mong piliin ang panimulang mode nito: `omarchy capture screenshot region`, `windows`, `fullscreen`, o `scroll`. Ang pangalawang argument na `copy` o `save` ay direktang magpapadala sa kuha sa destinasyong iyon. Para mag-edit bago ang output, gamitin ang `omarchy screenshot --editor=overlay` para sa isang fullscreen na editor o ang `omarchy screenshot --editor=window` para sa isang hiwalay na window.

### Pagmaneho sa picker mula sa keyboard

Habang nakataas ang selection, hindi mo kailangang gamitin ang mouse kahit kailan:

| Key | Gamit |
| --- | -------- |
| `S` | I-toggle ang scrolling-region mode |
| `Super + Arrow keys` | Gumalaw sa pagitan ng mga window sa Window mode |
| `Return` | Kunan ang naka-highlight na window |
| `Ctrl + A` | Kunan ang buong focused monitor |
| `R` | Ibalik ang huling region na ginuhit sa session na ito |
| `Esc` | I-dismiss ang Omasnap |

Ang mga binding na ito ay umiiral lang habang bukas ang Omasnap, kaya hindi sila makakabangga ng anumang nasa sarili mong config.

## Pag-record ng screen

Bubuksan ng `Alt + Print Screen` ang _Trigger > Capture > Screenrecord_, na magtatanong kung ano ang gusto mo sa soundtrack: walang audio, desktop audio, desktop plus microphone, o desktop plus microphone plus webcam. Ang huling iyon ay lalabas lang kung may camera ka talagang nakasaksak. Pumili ng isa at hahayaan ka ng recording picker ng Omarchy na mag-drag ng region o mag-click ng window o monitor. Para laktawan ang menu at mag-record kaagad nang walang audio, pindutin ang `Super + Shift + Ctrl + Alt + C`.

Ang resulta ay isang MP4 sa `~/Videos`, na pinangalanang `screenrecording-2026-08-13_14-22-05.mp4`. Itakda ang `OMARCHY_SCREENRECORD_DIR` para baguhin iyon, pero tandaan na hindi gaya ng screenshot directory, kailangang umiral na ang isang ito, kung hindi ay tatangging magsimula ang recording.

Tumatakbo ang pag-record sa gpu-screen-recorder, na nag-e-encode sa GPU sa 60fps at bumabalik sa CPU kung kailangan. Ang anumang mas malaki sa 4K ay nire-record sa 4K, kaya nagpe-play ang file kahit saan. Sa mga GPU na hindi nito sinusuportahan, gaya ng sa Apple Silicon, nagre-record ang Omarchy gamit ang wf-recorder sa halip.

Habang nagre-record ka, may maliit na indicator na lalabas sa top bar. I-click ito para huminto. Puwede ka ring huminto gamit ang `Alt + Print Screen` ulit, o gamit ang _Stop Screenrecording_ entry sa ilalim ng _Trigger > Capture > Screenrecord_, na lalabas lang habang may aktwal na nagre-record.

May kaunting paglilinis ang paghinto bago nito ibigay sa iyo ang file: tina-trim ang unang frame, at kung may audio, pinapantay ang loudness nito (sa -14 LUFS) at mina-mute ang pop sa pinakasimula. Pagkatapos ay may notification na lalabas na may thumbnail mula sa recording. Piliin ang _Open_ para i-play ang file sa Omaview, o ang _Cut_ para i-trim ito sa Omacut.

### Mga nakikitang hotkey

Gagawa ng screencast? I-on ang _Trigger > Toggle > Visible Hotkeys On_ (o patakbuhin ang `omarchy toggle visible-hotkeys`), at bawat hotkey na pipindutin mo ay lalabas sa screen bilang isang hilera ng mga key. Ang mga kombinasyon lang na may `Super`, `Ctrl` o `Alt` ang ipinapakita, hindi kailanman ang tina-type mo, kaya hindi mapupunta sa recording ang isang password. Ang _Visible Hotkeys Off_ sa parehong lugar ang mag-o-off ulit nito.

### Ang webcam overlay

Kapag nag-record ka gamit ang webcam, lalabas ang camera bilang isang naka-pin, naka-crop na portrait window sa ibabang kanang sulok ng anumang nire-record mo. Kung nakapatong ito sa isang bagay na kailangan mo, i-resize ito habang tumatakbo:

| Hotkey | Gamit |
| ------ | -------- |
| `Super + Alt + [` | Paliiitin ang webcam overlay |
| `Super + Alt + ]` | Palakihin ang webcam overlay |

May tatlong laki (maliit, katamtaman, at malaki) at ang mga hotkey ang humahakbang sa pagitan ng mga ito. Katamtaman ang default. Proporsyonal ang mga ito sa recording, kaya parehong bahagi ng frame ang sakop ng camera kahit 1080p monitor o 6K na monitor ang nire-record mo. At kung region ang ni-record mo sa halip na buong display, ang overlay ay naka-anchor sa sulok ng region na iyon sa halip na sa monitor, kaya nananatili ito sa loob ng kuha.

Puwede mo rin itong tawagin nang direkta gamit ang `omarchy capture webcam resize small`, o `reset` para bumalik sa katamtaman.

## Pag-share ng screen mo sa isang tawag

Kapag pinindot mo ang share button sa isang video call, nasa Google Meet, Zoom, Teams, o Slack man iyon sa browser o bilang isang web app, bubuksan ng Omarchy ang sarili nitong picker at magtatanong kung ano ang dapat makita ng kabilang panig. Sumusunod ito sa theme mo, at nagpapakita ng preview ng bawat pagpipilian.

1. Simulan ang pag-share mula sa tawag, sa parehong paraan kung paano mo iyon gagawin sa anumang ibang system.
2. Piliin kung ano ang ise-share: isa sa mga screen mo (iyon ang tab na bubuksan ng picker), isang window lang, o isang region na ida-drag mo palabas.
3. I-click ang preview. Sapat na ang isang click.

Ihinto ang pag-share mula sa tawag mismo.

Ang parehong picker ang lalabas para sa anumang ibang app na humihinging kunan ang screen mo.

## Text, mga QR code, at mga kulay

Pipili ang `Super + Ctrl + Print Screen` ng isang region at ilalagay sa clipboard ang text na nasa loob nito. Saklaw iyon sa [pagkuha ng text](15-text-extraction-dictation.md#text-extraction).

Ginagawa ng _Trigger > Capture > QR Code_ ang parehong trick para sa mga QR code. Piliin ang region na may code sa loob nito, at ang na-decode na value ay mapupunta sa clipboard. Mga QR code lang ang hinahanap nito, hindi ibang barcode.

Ang na-decode na value ay mapupunta sa clipboard at wala nang iba pa. Hindi ito ini-print, wala ito sa notification, at hindi ito nananatili sa [kasaysayan ng clipboard](11-unified-clipboard-history.md#clipboard-history). Karaniwang may mga secret ang mga QR code, gaya ng setup code para sa two-factor authentication, at ayaw mong mapunta iyon sa isang log. Gumagana pa rin nang maayos ang pag-paste.

Gagawing eyedropper ng `Super + Print Screen` (o _Trigger > Capture > Color_) ang cursor. Mag-click ng anumang nasa screen at mapupunta sa clipboard ang kulay. Pindutin ulit ang hotkey para umatras nang hindi pumipili.

## Pag-transcode bago ka mag-share

Ang isang 4K screen recording o isang raw na HEIC mula sa phone mo ay madalas masyadong malaki para ipadala na lang. Aayusin iyon ng `Super + Ctrl + .` (o _Trigger > Transcode_). Mag-aalok ito sa iyo ng fuzzy file picker sa ibabaw ng `~/Pictures` at `~/Videos`, pagkatapos ay magtatanong ng isang format at isang laki.

Ang mga larawan ay nagiging jpg o png sa high, medium, o low, na naglilimita sa lapad sa 3160, 2160, at 1080 pixels. Ang mga video ay nagiging mp4 o isang animated gif sa 4k, 1080p, o 720p. Ang na-convert na file ay isinusulat katabi ng orihinal na may resolution sa pangalan (`demo-1080p.mp4`), at ang path ay kinokopya sa clipboard bilang isang file URI, kaya puwede mo itong i-paste nang direkta sa isang app na tumatanggap ng file drops.

Gumagana rin ito mula sa terminal, kung alam mo na kung ano ang gusto mo: `omarchy transcode ~/Videos/demo.mov mp4 1080p`. Mayroon ding `omarchy transcode ascii`, na ginagawang ASCII art ang isang image. Ang isang iyon ay para sa karamihan sa [branding](42-branding.md).

### Pag-upscale at pag-transcribe

Dalawa pang command ang gumagamit ng [mga local model](32-ai.md#local-models), kaya walang umaalis sa machine mo:

- Ginagawang mas malaki ng `omarchy media upscale photo.png --5k` ang isang larawan, at sine-save ito katabi ng orihinal. I-setup muna ang model gamit ang `omarchy models use best upscale`.
- Ini-print ng `omarchy media transcribe meeting.m4a` kung ano ang sinasabi sa isang recording o video, at gumagawa ng mga subtitle ang `omarchy media transcribe talk.mp4 -o talk.srt`. I-setup muna ang model gamit ang `omarchy models use best voice`.

## Pagpapadala nito kung saan

Kapag nakuha mo na ang file, bubuksan ng `Super + Ctrl + S` ang Share menu at ipapadala ito sa ibang device sa network mo sa pamamagitan ng LocalSend. Tingnan ang [LocalSend](20-guis.md#localsend) para roon.
