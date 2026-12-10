# FAQ

Maiikling sagot sa mga tanong na itinatanong ng mga tao sa una nilang mga linggo, na may link papunta sa kabanatang naglalaman ng buong kuwento. Kung may sira sa halip na hindi lang alam, tingnan ang [Troubleshooting](50-troubleshooting.md).

## Unang araw

### Paano ko bubuksan ang menu o magsisimula ng isang app?

Pindutin ang `Super + Space`. Bubuksan nito ang Omarchy menu, na siya ring app launcher: simulan lang i-type ang pangalan ng isang app at pindutin ang `Enter`. Ipinapakita ng `Super + Alt + Space` ang bawat app bilang isang grid. Tingnan ang [windows and workspaces](08-navigation.md).

### Paano ko isasara ang isang window?

`Super + W`. Tingnan ang [windows and workspaces](08-navigation.md) para sa paglipat, pag-resize, at iba pa.

### Paano ko makikita ang lahat ng hotkeys?

Ipinapakita ng `Super + K` ang lahat ng pangunahing hotkeys sa screen. Tingnan ang [hotkeys](10-hotkeys.md) para sa buong sanggunian.

### Paano ako mag-i-install ng isang app?

Piliin ang _Install > Package_ sa Omarchy menu at i-type ang pangalan nito. Kung wala ito roon, subukan ang _Install > AUR_. Tingnan ang [installing and removing software](17-other-packages.md).

### Paano ko aalisin ang lahat ng karagdagang software?

Kung ayaw mo ng mga programang tulad ng Obsidian o LibreOffice o alinman sa iba pang paunang na-install na mga bagay, napakadali mong maaalis ang mga ito:

- **Isang package nang paisa-isa:** patakbuhin ang _Remove > Package_ para makita ang bawat package na naka-install. Piliin ang anumang gusto mong alisin gamit ang `Tab`, pagkatapos ay alisin ang lahat ng pinili mo gamit ang `Return`.
- **Mga web app:** gamitin ang _Remove > Web App_ para alisin ang alinman sa mga paunang na-install na web app na ayaw mo.
- **Lahat nang sabay-sabay:** patakbuhin ang _Remove > Preinstalls_ para walisin palabas ang lahat ng paunang na-install na karagdagan (mga web app, mga TUI, at mga opsyonal na application) sa iisang bagsakan. Mawawala kasama ng mga ito ang mga hotkey na naglulunsad sa kanila, kaya maiiwan ka ng isang malinis na hanay ng mga binding na mapupunan ng sarili mo sa ilalim ng _Setup > Keyboard > Keybindings_.

### Paano ko babawiin ang isang update na nagkamali?

Mag-boot pabalik sa snapshot na kinuha ng Omarchy bago ang update. Tingnan ang [system snapshots](48-system-snapshots.md).

### Paano ko papalitan ang aking password?

Papitan ng _Update > Password_ sa Omarchy menu ang iyong login password at ang disk password nang magkasama. Tingnan ang [security](49-security.md#changing-your-passwords).

### Paano ko patatakbuhin ang Omarchy katabi ng Windows?

Tingnan ang [dual boot with Windows](04-dual-boot-install.md). Para sa halip ay patakbuhin ang Windows sa loob ng Omarchy, tingnan ang [Windows VM](24-windows-vm.md).

## Keyboard, orasan, at rehiyon

### Paano ako lilipat sa pagitan ng mga keyboard layout?

Piliin ang mga layout na gusto mo sa ilalim ng _Setup > Keyboard > Keyboard Inputs_ sa Omarchy menu, pagkatapos ay pindutin ang `Super + I` para umikot sa mga ito, at ang `Super + Shift + I` para bumalik. Ipinapakita ng top bar ang kasalukuyan mong layout kapag may higit ka sa isa, at maaari mo rin itong i-click para lumipat. Tingnan ang [Keyboard, Mouse, Trackpad](35-keyboard-mouse-trackpad.md).

### Paano ko papalitan ang format ng orasan patungong 12-hour?

I-right-click ang orasan sa top bar para umikot sa mga karaniwang format, kasama na ang mga 12-hour na format. Maaari mo ring direktang itakda ang format:

```
omarchy bar set omarchy.clock format "dddd h:mm AP"
```

Ipakikita nito ang Linggo 10:55 AM.

### Paano ko papalitan ang aking timezone?

Patakbuhin ang _Setup > Region > Timezone_ sa Omarchy menu at pumili mula sa listahan. Kung tama ang timezone pero ang orasan mismo ay nalihis na, i-restart ng _Update > Time_ ang time synchronization para sa iyo.

## Network at mga disk

### Paano ko papalitan ang aking DNS, ibabahagi ang aking Wi-Fi, o titingnan ang bilis ng aking koneksyon?

Nasa ilalim ng _Setup > Network > DNS_ ang DNS, ipinapakita ng _Setup > Network > QR Code_ ang isang code na mai-scan ng isang telepono para sumali sa iyong Wi-Fi, at sinusukat ng _Trigger > Speed Test > Network Speed Test_ ang iyong koneksyon. Tingnan ang [networking](36-networking.md).

### Paano ko titingnan kung gaano kabilis ang aking disk?

Sinusukat ng _Trigger > Speed Test > Disk Speed Test_ ang aktuwal na read at write speed sa iyong drive, o ng `omarchy disk speedtest` mula sa terminal.

## Mga printer at mga display

### Paano ako magdadagdag ng isang printer?

Naka-set up na at tumatakbo agad ang pag-print, pero hindi kusang lumilitaw ang mga printer sa network, kaya ikaw mismo ang magdadagdag ng bawat isa:

1. Buksan ang _Print Settings_ mula sa apps grid (`Super + Alt + Space`).
2. Piliin ang _Add_, at bigyan ito ng sandali para maghanap. Ang isang printer na nakasaksak sa pamamagitan ng USB, at karamihan ng mga network printer, ay hahanapin para sa iyo.
3. Kung hindi kasama ang sa iyo sa listahan, piliin ang _Network Printer > Internet Printing Protocol (ipp)_ at ilagay ang address nito. Sasabihin sa iyo ng sariling display ng printer o ng web page nito kung ano iyon, kadalasan ay isang bagay tulad ng `192.168.1.50` na may queue na `ipp/print`.
4. Piliin ang _Forward_ at pumili ng isang driver. Pinakamainam na gumagana ang isang modernong printer sa driverless na _IPP Everywhere_ profile, at ang isang mas luma ay nangangailangan ng sariling driver ng modelo.

I-right-click ang isang printer at piliin ang _Set as Default_ para piliin kung alin ang unang gagamitin ng iyong mga app, at ang _Properties_ para itakda ang laki ng papel, duplex at kalidad.

Gumagana ang pag-print papunta sa isang PDF file nang walang anumang printer.

### Paano ko pagaganahin ang mga speaker + webcam sa aking Apple Studio Display?

Aakalain mong gagana ang lahat sa pagsaksak lang ng USB-C, pero sa kasamaang-palad ay hindi ganoon ang kaso. Ang solusyong nakita ko para mapagana ito nang maaasahan ay ang paggamit ng [ang WJESOG DisplayPort + USB-A => USB-C cable](https://www.amazon.com/WJESOG-DisplayPort-Adapter-Converter-Thunderbolt/dp/B0BNX7MS6N/). Pagkatapos, perpektong gumagana ang mga speaker at webcam.

Built-in ang kontrol sa brightness para sa mga Apple display (kapwa Studio at XDR), sa mga regular na keyboard brightness key. Tingnan ang [monitors](34-monitors.md#apple-displays).

## Mga file

### Paano ko papalitan kung saan nase-save ang mga screenshot o screenrecording?

Nase-save ang mga screenshot sa `~/Pictures/Screenshots` bilang default. Para gumamit ng ibang directory, idagdag ito sa isang file sa ilalim ng `~/.config/uwsm/env.d/` (tulad ng `~/.config/uwsm/env.d/capture`):

```
export OMASNAP_SCREENSHOT_DIR="$HOME/Pictures/Captures"
```

Magagawa mo rin ang parehong bagay para sa mga screenrecording gamit ang `OMARCHY_SCREENRECORD_DIR`.

Awtomatikong ginagawa ng Omasnap, ang screenshot tool, ang screenshot directory nito. Ikaw mismo ang gumawa ng screenrecording directory, pagkatapos ay i-restart ang Omarchy para magkabisa ang alinmang pagbabago.
