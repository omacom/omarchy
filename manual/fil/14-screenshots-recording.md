# Mga Screenshot at Recording

Lahat ng puwede mong kunin mula sa screen ay nakasabit sa `Print Screen` key. Ang key na iyon mag-isa ay kukuha ng larawan, at ang mga modifier ay kukuha ng recording, ng kulay, o ng teksto sa loob ng isang region. Kung wala talagang `Print Screen` key ang keyboard mo, `Super + Ctrl + Alt + C` ang kukuha ng parehong screenshot, at `Super + Ctrl + C` ang magbubukas ng buong set bilang menu.

| Hotkey | Ginagawa |
| ------ | -------- |
| `Print Screen` | Screenshot |
| `Super + Ctrl + Alt + C` | Screenshot |
| `Alt + Print Screen` | Screenrecord (o ihinto ang kasalukuyang tumatakbo) |
| `Super + Shift + Ctrl + Alt + C` | Screenrecord nang walang audio, laktawan ang menu (pindutin ulit para ihinto) |
| `Super + Print Screen` | Color picker |
| `Super + Ctrl + Print Screen` | Kunin ang teksto mula sa isang region |
| `Super + Ctrl + C` | Capture menu |
| `Super + Ctrl + .` | I-transcode ang isang larawan o video |

## Mga Screenshot

Pindutin ang `Print Screen` (o `Super + Ctrl + Alt + C`) at kukunan ng Omasnap, ang screenshot tool ng Omarchy, ang nakatuong monitor bago pa lumitaw ang overlay nito, kaya walang gagalaw sa ilalim mo habang naglalayon ka. Mag-drag ng freeform na region, mag-click ng window para kunan ito, o mag-click ng bakanteng puwang para kunan ang buong monitor. Pindutin ang `S` bago gumuhit para kunan ang isang scrolling na region. Nagbago ang isip mo? Pindutin ulit ang parehong key para i-dismiss ang Omasnap.

Pagkatapos mong pumili ng area, ise-save ng Omasnap ang capture, kokopyahin ito sa clipboard, at magpapakita ng notification kasama ang thumbnail nito, tulad ng ginagawa ng isang na-save na screen recording. Piliin ang Open para tingnan ang na-save na shot sa iyong image viewer, o ang Edit para lagyan ito ng annotation.

Ang annotation editor ay puwedeng gumuhit ng mga arrow, linya, hugis, highlight, may numerong marker, teksto, at mga secure na redaction. Puwede rin nitong i-crop o gupitin ang bahagi ng larawan, kunin ang teksto nito, at magdagdag ng backdrop. Sa editor, pindutin ang `Return` para kopyahin at i-save ang natapos na PNG, `Ctrl + C` para kopyahin ito nang hindi sine-save, o `Ctrl + S` para i-save ito nang hindi kinokopya.

Ang mga na-save na screenshot ay napupunta sa `~/Pictures/Screenshots` bilang default, na may pangalang tulad ng `screenshot-2026-08-13_14-22-05-firefox.png`. Itakda ang `OMASNAP_SCREENSHOT_DIR` environment variable para gumamit ng ibang directory. Tingnan [ang FAQ](51-faq.md) para sa kung saan ilalagay ang mga environment variable. Ginagawa ng Omasnap ang directory kapag sine-save nito ang unang shot. Itakda ang `[output] autosave = false` sa `~/.config/omasnap/omasnap.conf` para i-disable ang awtomatikong pag-save; ang mga capture ay kokopyahin na lamang noon, at ipapakita sa isang preview sa loob ng 7 segundo na puwede mong panatilihin sa screen gamit ang pin button nito o ang `Ctrl + P`.

Mula sa terminal, bubuksan ng `omarchy screenshot` ang parehong overlay, at puwede mong piliin ang panimulang mode nito: `omarchy capture screenshot region`, `windows`, `fullscreen`, o `scroll`. Ang pangalawang argument na `copy` o `save` ay magpapadala ng shot diretso sa destinasyong iyon. Para mag-edit bago ang output, gamitin ang `omarchy screenshot --editor=overlay` para sa fullscreen na editor o ang `omarchy screenshot --editor=window` para sa hiwalay na window.

### Pagkontrol sa picker gamit ang keyboard

Habang nakabukas ang selection, hindi mo na kailangang gamitin ang mouse kahit kailan:

| Key | Ginagawa |
| --- | -------- |
| `S` | I-toggle ang scrolling-region mode |
| `Super + Arrow keys` | Lumipat-lipat sa mga window sa Window mode |
| `Return` | Kunan ang naka-highlight na window |
| `Ctrl + A` | Kunan ang buong nakatuong monitor |
| `R` | Ibalik ang huling region na iginuhit sa session na ito |
| `Esc` | I-dismiss ang Omasnap |

Ang mga binding na ito ay umiiral lamang habang bukas ang Omasnap, kaya hindi sila puwedeng sumalungat sa kahit ano sa sarili mong config.

## Pag-record ng screen

Bubuksan ng `Alt + Print Screen` ang _Trigger > Capture > Screenrecord_, na magtatanong kung ano ang gusto mo sa soundtrack: walang audio, desktop audio, desktop plus microphone, o desktop plus microphone plus webcam. Ang huling iyon ay lilitaw lamang kung may camera ka talagang nakasaksak. Pumili ng isa at hahayaan ka ng recording picker ng Omarchy na mag-drag ng region o mag-click ng window o monitor. Para laktawan ang menu at mag-record kaagad nang walang audio, pindutin ang `Super + Shift + Ctrl + Alt + C`.

Ang resulta ay isang MP4 sa `~/Videos`, na pinangalanang `screenrecording-2026-08-13_14-22-05.mp4`. Itakda ang `OMARCHY_SCREENRECORD_DIR` para baguhin iyon, pero tandaan na hindi tulad ng screenshot directory, kailangang umiral na ang isang ito, kung hindi ay tatangging magsimula ang recording.

Tumatakbo ang recording sa gpu-screen-recorder, na nag-e-encode sa GPU sa 60fps at bumabalik sa CPU kung kailangan. Anumang mas malaki kaysa 4K ay nire-record sa 4K, kaya nagpe-play ang file kahit saan. Sa mga GPU na hindi nito sinusuportahan, tulad ng sa Apple Silicon, nagre-record ang Omarchy gamit ang wf-recorder sa halip.

Habang nagre-record ka, may maliit na indicator na lilitaw sa top bar. I-click ito para tumigil. Puwede mo ring ihinto gamit ang `Alt + Print Screen` ulit, o gamit ang _Stop Screenrecording_ entry sa ilalim ng _Trigger > Capture > Screenrecord_, na lilitaw lamang habang may aktwal na nagre-record.

May kaunting paglilinis na ginagawa ang paghinto bago nito ibigay sa iyo ang file: tina-trim ang unang frame, at kung may audio, pinapantay ang loudness nito (sa -14 LUFS) at mina-mute ang pop sa pinakasimula. Pagkatapos ay lilitaw ang isang notification na may thumbnail mula sa recording. Piliin ang _Open_ para i-play ang file sa Omaview, o ang _Cut_ para i-trim ito sa Omacut.

### Mga nakikitang hotkey

Gumagawa ng screencast? I-on ang _Trigger > Toggle > Visible Hotkeys On_ (o patakbuhin ang `omarchy toggle visible-hotkeys`), at bawat hotkey na pipindutin mo ay lilitaw sa screen bilang isang hilera ng mga key. Tanging mga kombinasyong may `Super`, `Ctrl` o `Alt` lamang ang ipinapakita, hindi kailanman ang tina-type mo, kaya hindi mapupunta ang password sa recording. Ang _Visible Hotkeys Off_ sa parehong lugar ang mag-o-off nito ulit.

### Ang overlay ng webcam

Kapag nag-record ka gamit ang webcam, lilitaw ang camera bilang isang naka-pin at naka-crop na portrait window sa ibabang kanang sulok ng anumang nire-record mo. Kung nakapatong ito sa isang bagay na kailangan mo, baguhin ang laki nito habang tumatakbo:

| Hotkey | Ginagawa |
| ------ | -------- |
| `Super + Alt + [` | Paliitin ang overlay ng webcam |
| `Super + Alt + ]` | Palakihin ang overlay ng webcam |

May tatlong laki (maliit, katamtaman, at malaki) at ang mga hotkey ang humahakbang sa pagitan ng mga ito. Katamtaman ang default. Proporsyonal ang mga ito sa recording, kaya sinasakop ng camera ang parehong bahagi ng frame kahit nagre-record ka man ng 1080p na monitor o ng 6K na monitor. At kung nag-record ka ng region sa halip na buong display, ang overlay ay naka-anchor sa sulok ng region na iyon sa halip na sa monitor, kaya nananatili ito sa loob ng shot.

Puwede mo rin itong tawagin nang direkta gamit ang `omarchy capture webcam resize small`, o ang `reset` para bumalik sa katamtaman.

## Pagbabahagi ng iyong screen sa isang tawag

Kapag pinindot mo ang share button sa isang video call, nasa Google Meet man iyan, Zoom, Teams, o Slack sa browser o bilang web app, bubuksan ng Omarchy ang sarili nitong picker at tatanungin kung ano ang dapat makita ng kabilang panig. Sumusunod ito sa theme mo, at nagpapakita ng preview ng bawat pagpipilian.

1. Simulan ang pagbabahagi mula sa tawag, sa parehong paraan na gagawin mo sa anumang ibang system.
2. Piliin kung ano ang ibabahagi: isa sa iyong mga screen (iyan ang tab na bubuksan ng picker), isang window lang, o isang region na ida-drag mo palabas.
3. I-click ang preview. Sapat na ang isang click.

Ihinto ang pagbabahagi mula mismo sa tawag.

Ang parehong picker ay lilitaw para sa anumang ibang app na humihinging kunan ang iyong screen.

## Teksto, mga QR code, at mga kulay

Ang `Super + Ctrl + Print Screen` ay pumipili ng region at inilalagay sa clipboard ang teksto sa loob nito. Saklaw iyan sa [pagkuha ng teksto](15-text-extraction-dictation.md#text-extraction).

Ginagawa ng _Trigger > Capture > QR Code_ ang parehong trick para sa mga QR code. Piliin ang region na may code, at ang na-decode na value ay mapupunta sa clipboard. Mga QR code lamang ang hinahanap nito, hindi ang ibang barcode.

Ang na-decode na value ay mapupunta sa clipboard at wala nang ibang lugar. Hindi ito ini-print, hindi ito nasa notification, at hindi ito mananatili sa [kasaysayan ng clipboard](11-unified-clipboard-history.md#clipboard-history). Karaniwang may dalang mga sikreto ang mga QR code, tulad ng setup code para sa two-factor authentication, at ayaw mong mapunta iyon sa isang log. Gumagana pa rin nang maayos ang pag-paste.

Ginagawa ng `Super + Print Screen` (o _Trigger > Capture > Color_) na eyedropper ang cursor. I-click ang anumang bagay sa screen at mapupunta ang kulay sa clipboard. Pindutin ulit ang hotkey para umatras nang hindi pumipili.

## Pag-transcode bago ka magbahagi

Ang isang 4K na screen recording o isang raw na HEIC mula sa phone mo ay kadalasang napakalaki para basta na lang ipadala. Aayusin iyan ng `Super + Ctrl + .` (o _Trigger > Transcode_). Mag-aalok ito sa iyo ng fuzzy file picker sa `~/Pictures` at `~/Videos`, pagkatapos ay magtatanong ng format at laki.

Ang mga larawan ay nagiging jpg o png sa high, medium, o low, na naglilimita sa lapad sa 3160, 2160, at 1080 pixels. Ang mga video ay nagiging mp4 o animated gif sa 4k, 1080p, o 720p. Ang na-convert na file ay isinusulat katabi ng orihinal na may resolution sa pangalan (`demo-1080p.mp4`), at ang path ay kinokopya sa clipboard bilang file URI, kaya puwede mo itong i-paste nang direkta sa isang app na tumatanggap ng file drops.

Gumagana rin ito mula sa terminal, kung alam mo na kung ano ang gusto mo: `omarchy transcode ~/Videos/demo.mov mp4 1080p`. Mayroon ding `omarchy transcode ascii`, na ginagawang ASCII art ang isang larawan. Iyon ay halos para sa [branding](42-branding.md) lamang.

## Pagpapadala nito kung saan

Kapag nasa iyo na ang file, bubuksan ng `Super + Ctrl + S` ang Share menu at ipapadala ito sa ibang device sa network mo sa pamamagitan ng LocalSend. Tingnan ang [LocalSend](20-guis.md#localsend) para roon.
