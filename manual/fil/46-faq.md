# FAQ

### Paano ako magpapalipat-lipat sa mga keyboard layout?

Piliin ang mga layout na gusto mo sa ilalim ng _Setup > Keyboard > Keyboard Inputs_ sa menu ng Omarchy, pagkatapos ay pindutin ang `Super + I` para umikot sa mga ito, at `Super + Shift + I` para bumalik. Ipinapakita ng bar ang kasalukuyan mong layout kapag higit sa isa ang mayroon ka, at maaari mo rin itong i-click para magpalit. Tingnan ang [Keyboard, Mouse, Trackpad](34-keyboard-mouse-trackpad.md) para sa karagdagang detalye.

### Paano ko babaguhin ang format ng orasan patungong 12-hour?

I-right-click ang orasan sa bar para umikot sa mga karaniwang format, kasama ang mga 12-hour. Maaari mo ring direktang itakda ang format:

```
omarchy bar set omarchy.clock format "dddd h:mm AP"
```

Magpapakita ito ng Linggo 10:55 AM.

### Paano ko babaguhin ang aking timezone?

Patakbuhin ang _Setup > Region > Timezone_ sa menu ng Omarchy at pumili mula sa listahan. Kung tama ang timezone pero ang orasan mismo ay nalihis na, ang _Update > Time_ ang magre-restart ng time synchronization para sa iyo.

### Paano ko babaguhin ang aking DNS, ibabahagi ang aking Wi-Fi, o susuriin ang bilis ng aking koneksyon?

Lahat ng iyon ay nasa [networking](35-networking.md).

### Paano ko susuriin kung gaano kabilis ang aking disk?

Sinusukat ng _Trigger > Speed Test > Disk Speed Test_ ang live na bilis ng pagbasa at pagsulat sa drive mo, o `omarchy disk speedtest` mula sa terminal.

### Paano ako magdadagdag ng printer?

Naka-setup na at gumagana na agad ang printing pagkalabas pa lang sa kahon, at ikaw mismo ang magdadagdag ng bawat printer mula sa _Print Settings_ sa app launcher (`Super + Alt + Space`).

Piliin ang _Add_, at bigyan ito ng sandali para maghanap: ang printer na nakasaksak sa pamamagitan ng USB, at karamihan ng mga network printer, ay mahahanap para sa iyo. Kung wala ang sa iyo sa listahan, piliin ang _Network Printer > Internet Printing Protocol (ipp)_ at ilagay ang address nito — sasabihin sa iyo ng sariling display ng printer o ng web page nito kung ano iyon, kadalasan ay parang `192.168.1.50` na may queue na `ipp/print`. Mag-aalok ang _Forward_ ng driver pagkatapos, kung saan pinakamahusay na gumagana ang modernong printer sa driverless na _IPP Everywhere_ profile at ang mas luma ay nangangailangan ng sariling driver ng modelo.

I-right-click ang isang printer at piliin ang _Set as Default_ para piliin kung alin ang unang gagamitin ng iyong mga app, at _Properties_ para itakda ang laki ng papel, duplex at kalidad.

Ang automatic discovery, kung saan lumalabas ang mga printer sa network nang hindi idinaragdag, ay pansamantalang naka-off habang inaayos itong muli, kaya ang unang hakbang sa itaas ay sa iyo kaysa awtomatiko. Gumagana ang pag-print sa isang PDF file kahit wala kang anumang printer.

### Paano ko babaguhin kung saan sine-save ang mga screenshot o screenrecording?

Ang mga na-save na screenshot ay napupunta sa `~/Pictures/Screenshots` bilang default. Para gumamit ng ibang directory, idagdag ito sa isang file sa ilalim ng `~/.config/uwsm/env.d/` (tulad ng `~/.config/uwsm/env.d/capture`):

```
export OMASNAP_SCREENSHOT_DIR="$HOME/Pictures/Captures"
```

Magagawa mo rin ito para sa mga screenrecording gamit ang `OMARCHY_SCREENRECORD_DIR`.

Awtomatikong ginagawa ng Omasnap ang screenshot directory nito. Ikaw mismo ang gumawa ng screenrecording directory, pagkatapos ay i-restart ang Omarchy para magkabisa ang alinmang pagbabago sa environment.

### Paano ko pagaganahin ang mga speaker + webcam sa aking Apple Studio Display?

Aakalain mong gagana lahat iyon sa pagsaksak lang ng USB C, pero sa kasamaang-palad ay hindi ganoon. Ang solusyong nakita kong maaasahang nagpapagana nito ay ang paggamit ng [ang WJESOG DisplayPort + USB-A => USB-C cable](https://www.amazon.com/WJESOG-DisplayPort-Adapter-Converter-Thunderbolt/dp/B0BNX7MS6N/). Pagkatapos niyon, gumagana nang walang problema ang mga speaker at webcam.

Tandaan na mayroon kang built-in na brightness control sa Omarchy para sa mga Apple Display (parehong Studio at XDR) gamit ang regular na keyboard brightness buttons.

### Paano ko aalisin ang lahat ng sobrang software?

Kung ayaw mo ng mga program tulad ng Obsidian o LibreOffice o alinman sa iba pang naka-preinstall na bagay, napakadali mong maaalis iyon.

Patakbuhin ang _Remove > Package_ para makita ang bawat package na naka-install. Pagkatapos ay maaari mong piliin ang anumang package na gusto mong alisin gamit ang tab, at simulan ang pag-alis ng lahat ng napili mo gamit ang return.

At maaari mong gamitin ang _Remove > Web App_ mula sa menu ng Omarchy para alisin ang alinman sa mga naka-preinstall na web app na ayaw mo.

O patakbuhin ang _Remove > Preinstalls_ para walisin palabas ang lahat ng naka-preinstall na extra — mga web app, TUI, at opsyonal na application — nang sabay-sabay. Mawawala kasama ng mga iyon ang mga hotkey na naglulunsad sa kanila, kaya maiiwan ka ng malinis na hanay ng mga binding na pupunan ng sarili mo sa `~/.config/hypr/bindings.lua`.

---

Para sa mga error at sirang bahagi, tingnan ang [ang seksyong Troubleshooting](45-troubleshooting.md).
