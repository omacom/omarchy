# FAQ

Maikling sagot sa mga tanong na itinatanong ng mga tao sa kanilang unang ilang linggo, kasama ang link sa kabanatang may buong kuwento. Kung may sira sa halip na hindi lang alam, tingnan ang [Pag-troubleshoot](50-troubleshooting.md).

## Unang araw

### Paano ko bubuksan ang menu o maglulunsad ng app?

Pindutin ang `Super + Space`. Bubuksan nito ang menu ng Omarchy, na launcher din ng mga app: magsimulang i-type ang pangalan ng isang app at pindutin ang `Enter`. Ipinapakita ng `Super + Alt + Space` ang bawat app bilang grid. Tingnan ang [mga window at workspace](08-navigation.md).

### Paano ko isasara ang isang window?

`Super + W`. Tingnan ang [mga window at workspace](08-navigation.md) para sa paglipat, pag-resize, at iba pa.

### Paano ko makikita ang lahat ng hotkey?

Ipinapakita ng `Super + K` ang lahat ng pangunahing hotkey sa screen. Tingnan ang [mga hotkey](10-hotkeys.md) para sa buong sanggunian.

### Paano ako mag-i-install ng app?

Piliin ang _Mag-install > Package_ sa menu ng Omarchy at i-type ang pangalan nito. Kung wala ito roon, subukan ang _Mag-install > AUR_. Tingnan ang [pag-install at pag-alis ng software](17-other-packages.md).

### Paano ko aalisin ang lahat ng sobrang software?

Kung ayaw mo ng mga programang tulad ng Obsidian o LibreOffice o anumang iba pang naka-preinstall na bagay, napakadali mong maaalis ang mga ito:

- **Isang package sa isang pagkakataon:** patakbuhin ang _Mag-alis > Package_ upang makita ang bawat package na naka-install. Piliin ang anumang gusto mong alisin gamit ang `Tab`, pagkatapos ay alisin ang lahat ng pinili mo gamit ang `Return`.
- **Mga web app:** gamitin ang _Mag-alis > Web App_ upang alisin ang anumang naka-preinstall na web app na ayaw mo.
- **Lahat nang sabay-sabay:** patakbuhin ang _Mag-alis > Preinstalls_ upang walisin palabas ang lahat ng naka-preinstall na dagdag (mga web app, TUI, at opsyonal na application) sa isang pasada. Mawawala kasama ng mga ito ang mga hotkey na naglulunsad sa kanila, kaya maiiwan sa iyo ang malinis na listahan ng mga binding na pupunan ng sarili mo sa ilalim ng _Setup > Keyboard > Mga Keybinding_.

### Paano ko babawiin ang isang update na nagkamali?

Mag-boot pabalik sa snapshot na kinuha ng Omarchy bago ang update. Tingnan ang [mga snapshot ng system](48-system-snapshots.md).

### Paano ko papalitan ang aking password?

Binabago ng _Mag-update > Password_ sa menu ng Omarchy nang sabay ang iyong password sa pag-login at ang password ng disk. Tingnan ang [seguridad](49-security.md#changing-your-passwords).

### Paano ko patatakbuhin ang Omarchy katabi ng Windows?

Tingnan ang [dual boot kasama ang Windows](04-dual-boot-install.md). Upang patakbuhin sa halip ang Windows sa loob ng Omarchy, tingnan ang [Windows VM](24-windows-vm.md).

## Keyboard, orasan, at rehiyon

### Paano ako magpapalipat-lipat sa pagitan ng mga layout ng keyboard?

Piliin ang mga layout na gusto mo sa ilalim ng _Setup > Keyboard > Mga Layout_ sa menu ng Omarchy, pagkatapos ay pindutin ang `Super + I` upang magpalipat-lipat sa mga ito, at `Super + Shift + I` upang bumalik. Ipinapakita ng bar sa itaas ang kasalukuyan mong layout kapag higit sa isa na ang mayroon ka, at maaari mo rin itong i-click upang lumipat. Tingnan ang [Keyboard, Mouse, Trackpad](35-keyboard-mouse-trackpad.md).

### Paano ko babaguhin ang format ng orasan patungong 12-hour?

I-right-click ang orasan sa bar sa itaas upang magpalipat-lipat sa mga karaniwang format, kasama ang mga 12-hour. Maaari mo ring direktang itakda ang format:

```
omarchy bar set omarchy.clock format "dddd h:mm AP"
```

Ipapakita nito ang Linggo 10:55 AM.

### Paano ko babaguhin ang aking timezone?

Patakbuhin ang _Setup > Rehiyon > Timezone_ sa menu ng Omarchy at pumili mula sa listahan. Kapag naglalakbay ka, mapapansin ng Omarchy na iba ang lokal na oras at mag-aalok itong lumipat. Kung tama ang timezone ngunit ang orasan mismo ay nalihis na, ire-restart ng _Mag-update > Oras_ ang pag-synchronize ng oras para sa iyo.

## Network at mga disk

### Paano ko babaguhin ang aking DNS, ibabahagi ang aking Wi-Fi, o susuriin ang bilis ng aking koneksyon?

Nasa ilalim ng _Setup > Network > DNS_ ang DNS, ipinapakita ng _Setup > Network > QR Code_ ang isang code na maaaring i-scan ng telepono upang sumali sa iyong Wi-Fi, at sinusukat ng _Trigger > Speed Test > Network_ ang iyong koneksyon. Tingnan ang [networking](36-networking.md).

### Paano ko susuriin kung gaano kabilis ang aking disk?

Sinusukat ng _Trigger > Speed Test > Disk_ ang live na bilis ng pagbasa at pagsulat sa iyong drive, o `omarchy disk speedtest` mula sa terminal.

## Mga printer at display

### Paano ako magdaragdag ng printer?

Naka-setup na at tumatakbo na ang pag-print pagkalabas pa lang sa kahon, ngunit hindi kusang lumalabas ang mga printer sa network, kaya ikaw mismo ang magdaragdag ng bawat isa:

1. Buksan ang _Print Settings_ mula sa grid ng mga app (`Super + Alt + Space`).
2. Piliin ang _Add_, at bigyan ito ng sandali upang maghanap. Matatagpuan para sa iyo ang printer na nakasaksak sa pamamagitan ng USB, at karamihan ng mga network printer.
3. Kung wala ang sa iyo sa listahan, piliin ang _Network Printer > Internet Printing Protocol (ipp)_ at ilagay ang address nito. Sasabihin sa iyo ng sariling display ng printer o ng web page nito kung ano iyon, karaniwan ay tulad ng `192.168.1.50` na may queue na `ipp/print`.
4. Piliin ang _Forward_ at pumili ng driver. Pinakamahusay ang modernong printer sa driverless na profile na _IPP Everywhere_, at gusto ng mas luma ang sariling driver ng modelo.

I-right-click ang isang printer at piliin ang _Set as Default_ upang piliin kung alin ang unang gagamitin ng iyong mga app, at _Properties_ upang itakda ang laki ng papel, duplex at kalidad.

Gumagana ang pag-print sa isang PDF file kahit walang anumang printer.

### Paano ko pagaganahin ang mga speaker + webcam sa aking Apple Studio Display?

Aakalain mong gagana na ang lahat sa pagsaksak lang ng USB-C, ngunit sa kasamaang-palad ay hindi ganoon. Ang solusyong nakita kong maaasahang gumana ay ang paggamit ng [ang WJESOG DisplayPort + USB-A => USB-C cable](https://www.amazon.com/WJESOG-DisplayPort-Adapter-Converter-Thunderbolt/dp/B0BNX7MS6N/). Pagkatapos ay gumagana ang mga speaker at webcam nang walang anumang problema.

Naka-built in na ang kontrol sa brightness para sa mga display ng Apple (parehong Studio at XDR), sa regular na mga key ng brightness sa keyboard. Tingnan ang [mga monitor](34-monitors.md#apple-displays).

## Mga file

### Paano ko babaguhin kung saan nase-save ang mga screenshot o screen recording?

Napupunta ang mga na-save na screenshot sa `~/Pictures/Screenshots` bilang default. Upang gumamit ng ibang directory, idagdag ito sa isang file sa ilalim ng `~/.config/uwsm/env.d/` (tulad ng `~/.config/uwsm/env.d/capture`):

```
export OMASNAP_SCREENSHOT_DIR="$HOME/Pictures/Captures"
```

Magagawa mo rin ang pareho para sa mga screen recording gamit ang `OMARCHY_SCREENRECORD_DIR`.

Ang Omasnap, ang tool para sa screenshot, ay awtomatikong gumagawa ng directory nito para sa screenshot. Ikaw mismo ang gumawa ng directory para sa screen recording, pagkatapos ay i-restart ang Omarchy upang magkabisa ang alinmang pagbabago.
