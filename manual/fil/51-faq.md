# FAQ

Maikling sagot sa mga tanong na itinatanong ng mga tao sa kanilang unang ilang linggo, kasama ang link sa kabanatang naglalaman ng buong kuwento. Kung may sirang bagay sa halip na hindi lang alam, tingnan ang [Pag-troubleshoot](50-troubleshooting.md).

## Unang araw

### Paano ko bubuksan ang menu o maglulunsad ng app?

Pindutin ang `Super + Space`. Bubuksan niyan ang menu ng Omarchy, na siya ring app launcher: magsimulang i-type ang pangalan ng isang app at pindutin ang `Enter`. Ipinapakita ng `Super + Alt + Space` ang bawat app bilang isang grid. Tingnan ang [mga window at workspace](08-navigation.md).

### Paano ko isasara ang isang window?

`Super + W`. Tingnan ang [mga window at workspace](08-navigation.md) para sa paglipat, pag-resize, at iba pa.

### Paano ko makikita ang lahat ng hotkey?

Ipinapakita ng `Super + K` ang lahat ng pangunahing hotkey sa screen. Tingnan ang [mga hotkey](10-hotkeys.md) para sa buong sanggunian.

### Paano ako mag-i-install ng app?

Piliin ang _Install > Package_ sa menu ng Omarchy at i-type ang pangalan nito. Kung wala ito roon, subukan ang _Install > AUR_. Tingnan ang [pag-install at pag-alis ng software](17-other-packages.md).

### Paano ko maaalis ang lahat ng sobrang software?

Kung ayaw mo ng mga programang tulad ng Obsidian o LibreOffice o ng iba pang naka-preinstall na bagay, napakadali mong maaalis ang mga ito:

- **Isang package sa bawat pagkakataon:** patakbuhin ang _Remove > Package_ para makita ang bawat package na naka-install. Piliin ang anumang gusto mong alisin gamit ang `Tab`, pagkatapos ay alisin ang lahat ng pinili mo gamit ang `Return`.
- **Mga web app:** gamitin ang _Remove > Web App_ para alisin ang anumang naka-preinstall na web app na ayaw mo.
- **Lahat nang sabay-sabay:** patakbuhin ang _Remove > Preinstalls_ para walisin palabas ang lahat ng naka-preinstall na extrang bagay (mga web app, TUIs, at mga opsyonal na application) sa isang pasada. Mawawala kasama ng mga ito ang mga hotkey na naglulunsad sa kanila, kaya maiiwan sa iyo ang malinis na simula ng mga binding na pupunan mo ng sarili mo sa ilalim ng _Setup > Keyboard > Keybindings_.

### Paano ko babawiin ang isang update na nagkamali?

Mag-boot pabalik sa snapshot na kinuha ng Omarchy bago ang update. Tingnan ang [mga snapshot ng system](48-system-snapshots.md).

### Paano ko papalitan ang password ko?

Binabago ng _Update > Password_ sa menu ng Omarchy ang iyong login password at ang disk password nang sabay. Tingnan ang [seguridad](49-security.md#changing-your-passwords).

### Paano ko patatakbuhin ang Omarchy katabi ng Windows?

Tingnan ang [dual boot kasama ang Windows](04-dual-boot-install.md). Para sa halip ay patakbuhin ang Windows sa loob ng Omarchy, tingnan ang [Windows VM](24-windows-vm.md).

## Keyboard, orasan, at rehiyon

### Paano ako lilipat sa pagitan ng mga layout ng keyboard?

Piliin ang mga layout na gusto mo sa ilalim ng _Setup > Keyboard > Layouts_ sa menu ng Omarchy, pagkatapos ay pindutin ang `Super + I` para umikot sa mga ito, at `Super + Shift + I` para bumalik. Ipinapakita ng top bar ang kasalukuyang layout mo kapag higit sa isa na ang mayroon ka, at maaari mo rin itong i-click para lumipat. Tingnan ang [Keyboard, Mouse, Trackpad](35-keyboard-mouse-trackpad.md).

### Paano ko papalitan ang format ng orasan tungo sa 12-hour?

I-right-click ang orasan sa top bar para umikot sa mga karaniwang format, kasama ang mga 12-hour. Maaari mo ring direktang itakda ang format:

```
omarchy bar set omarchy.clock format "dddd h:mm AP"
```

Ipapakita nito ang Linggo 10:55 AM.

### Paano ko papalitan ang timezone ko?

Patakbuhin ang _Setup > Region > Timezone_ sa menu ng Omarchy at pumili mula sa listahan. Kung tama ang timezone pero ang orasan mismo ay na-drift na, muling sisimulan ng _Update > Time_ ang time synchronization para sa iyo.

## Network at mga disk

### Paano ko papalitan ang DNS ko, ibabahagi ang Wi-Fi ko, o susuriin ang bilis ng koneksyon ko?

Nasa ilalim ng _Setup > Network > DNS_ ang DNS, nagpapakita ang _Setup > Network > QR Code_ ng code na maaaring i-scan ng telepono para sumali sa Wi-Fi mo, at sinusukat ng _Trigger > Speed Test > Network_ ang koneksyon mo. Tingnan ang [networking](36-networking.md).

### Paano ko susuriin kung gaano kabilis ang disk ko?

Sinusukat ng _Trigger > Speed Test > Disk_ ang live na bilis ng pagbasa at pagsulat sa drive mo, o `omarchy disk speedtest` mula sa terminal.

## Mga printer at display

### Paano ako magdaragdag ng printer?

Naka-setup na at gumagana na ang pag-print mula sa simula, pero hindi kusang lumalabas ang mga printer sa network, kaya ikaw mismo ang magdaragdag sa bawat isa:

1. Buksan ang _Print Settings_ mula sa grid ng mga app (`Super + Alt + Space`).
2. Piliin ang _Add_, at bigyan ito ng sandali para maghanap. Ang printer na nakasaksak sa pamamagitan ng USB, at karamihan sa mga network printer, ay mahahanap para sa iyo.
3. Kung wala ang sa iyo sa listahan, piliin ang _Network Printer > Internet Printing Protocol (ipp)_ at ilagay ang address nito. Sasabihin sa iyo ng sariling display ng printer o ng web page nito kung ano iyon, kadalasan ay isang bagay tulad ng `192.168.1.50` na may queue na `ipp/print`.
4. Piliin ang _Forward_ at pumili ng driver. Pinakamainam na gumagana ang modernong printer sa driverless na _IPP Everywhere_ profile, at gusto ng mas luma ang sariling driver ng modelo.

I-right-click ang isang printer at piliin ang _Set as Default_ para piliin kung alin ang unang gagamitin ng mga app mo, at _Properties_ para itakda ang laki ng papel, duplex at kalidad.

Gumagana ang pag-print sa isang PDF file kahit wala kang anumang printer.

### Paano ko pagaganahin ang mga speaker + webcam sa Apple Studio Display ko?

Aakalain mong gagana na ang lahat sa pamamagitan lang ng pagsaksak ng USB-C, pero sa kasamaang-palad ay hindi ganoon. Ang solusyong nakita kong maaasahang nagpapagana nito ay ang paggamit ng [kableng WJESOG DisplayPort + USB-A => USB-C](https://www.amazon.com/WJESOG-DisplayPort-Adapter-Converter-Thunderbolt/dp/B0BNX7MS6N/). Pagkatapos ay gumagana nang walang aberya ang mga speaker at webcam.

Naka-built in na ang kontrol sa brightness para sa mga Apple display (parehong Studio at XDR), sa karaniwang mga brightness key ng keyboard. Tingnan ang [mga monitor](34-monitors.md#apple-displays).

## Mga file

### Paano ko papalitan kung saan sine-save ang mga screenshot o screenrecording?

Ang mga na-save na screenshot ay napupunta sa `~/Pictures/Screenshots` bilang default. Para gumamit ng ibang directory, idagdag ito sa isang file sa ilalim ng `~/.config/uwsm/env.d/` (tulad ng `~/.config/uwsm/env.d/capture`):

```
export OMASNAP_SCREENSHOT_DIR="$HOME/Pictures/Captures"
```

Magagawa mo rin ang parehong bagay para sa mga screenrecording gamit ang `OMARCHY_SCREENRECORD_DIR`.

Ang Omasnap, ang screenshot tool, ay awtomatikong gumagawa ng screenshot directory nito. Ikaw mismo ang gumawa ng screenrecording directory, pagkatapos ay i-restart ang Omarchy para magkabisa ang alinmang pagbabago.
