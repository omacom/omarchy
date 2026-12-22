# Mga Browser

Kasama ng Omarchy ang [Google Chrome](https://www.google.com/chrome/) bilang default na browser. Binubuksan ito ng `Super + Shift + Return` (o `Super + Shift + B`), at binubuksan ng `Super + Shift + Alt + B` ang isang private window. May tema itong tumutugma sa natitirang bahagi ng iyong sistema, at dito tumatakbo ang bawat [web app](19-web-apps.md).

![Google Chrome sa temang Omarchy na nagpapakita ng omarchy.org](images/browsers-chrome.webp)

Dumidiretso ang Chrome sa isang browser window: walang welcome screen o sign-in prompt, hindi ipinapadala sa Google ang usage statistics at crash reports, at naka-off ang mga ad privacy prompt. Maaari ka pa ring mag-sign in sa iyong Google account mula sa profile button kahit kailan mo gustong mag-sync.

Kung hindi mo gusto ang Chrome, hindi ka nakakulong dito. Sa ilalim ng _Install > Browser_ sa menu ng Omarchy makikita mo ang [Chromium](https://www.chromium.org/) (ang payak na open-source build kung saan gawa ang Chrome), Edge, Brave, Brave Origin, Firefox, [Zen](https://zen-browser.app/), at [Ladybird](https://ladybird.org/) (Edge sa mga x86 machine lamang). Pumili ng isa at i-install ito ng Omarchy, ise-set up ito nang may makatwirang mga default, at ilalapat dito ang kasalukuyan mong tema.

## Gawing default ang isa

Hindi ito awtomatikong nagiging default kapag nag-install ka ng browser. Para lumipat, pumunta sa _Setup > Defaults > Browser_ at pumili ng isa. Minamarkahan ng check ang kasalukuyang default, at kung pipili ka ng browser na wala ka pa, i-install muna ito.

Mula sa terminal, ito ay:

```bash
omarchy default browser firefox
```

Patakbuhin ito nang walang argument at sasabihin nito sa iyo ang kasalukuyang default. Itinatakda nito ang default para sa buong sistema, kaya hindi lang mga hotkey ng Omarchy ang sumusunod. Anumang nagbubukas ng link, mula sa isang chat app hanggang sa isang terminal command, ay mapupunta sa browser na pinili mo.

## Copy URL at Download Video

Ang mga Chromium-family browser (Chromium mismo, Chrome, Edge, Brave, at Brave Origin) ay may kasamang tatlong Omarchy extension: dalawang umaabot palabas ng browser papunta sa natitirang bahagi ng iyong sistema, at isang nag-aayos sa WhatsApp.

Inilalagay ng **Copy URL** ang address ng kasalukuyang tab sa iyong clipboard gamit ang `Alt + Shift + L`. Mas mabilis iyon kaysa sa pag-click sa address bar at pagkopya, at dahil dumadaan ito sa system clipboard sa halip na sa browser, makakatanggap ka ng notification mula sa Omarchy na nagkukumpirma nito at agad na magagamit ang URL sa [kasaysayan ng clipboard](11-unified-clipboard-history.md) at sa bawat iba pang app. May toolbar button din, kung mas gusto mong mag-click.

Kinukuha ng **Download Video** ang video na nagpe-play sa page na tinitingnan mo gamit ang `Alt + Shift + D`. Ipinapasa nito ang URL sa [yt-dlp](https://github.com/yt-dlp/yt-dlp), kaya gumagana ito sa higit pa sa YouTube, at mapupunta ang download sa `~/Videos`. Lumalabas ang progress sa parehong on-screen display na ginagamit ng volume at brightness, na nag-a-update sa lugar sa halip na magpatong-patong ng mga notification. Itakda ang `OMARCHY_YTDLP_DIR` kung mas gusto mong mapunta ang mga file sa ibang lugar. Tingnan ang [FAQ](51-faq.md) kung saan ilalagay ang mga environment variable.

Nakikipag-usap ang dalawang extension sa Omarchy sa pamamagitan ng isang maliit na helper na ini-install para sa iyo kasama ng browser. Iyon ang pirasong nagbibigay-daan para mapunta ang video ng isang web page sa iyong home directory at mapunta ang isang URL sa iyong clipboard history, na hindi magagawa ng isang normal na extension nang mag-isa.

Ginagawa ng **WhatsApp Slim** na sumunod ang WhatsApp Web sa tema ng iyong sistema at pinapaliit nito ang chat list kapag makitid ang window.

Para lang ito sa Chromium-family. Hindi ito nakukuha ng Firefox at Zen.

## Firefox at Zen

Ibang pamilya ang Firefox at Zen, kaya iba ang trato sa kanila: ise-set up sila ng Omarchy nang may makatwirang mga default at ililipat sila sa native Wayland mode (ang Wayland ang display system na pinapatakbo ng Omarchy), na gusto mo para sa fractional scaling at maayos na trackpad scrolling.

Hindi nila nakukuha ang mga Chromium extension sa itaas, at hindi sila tine-theme ng Omarchy, kaya ikaw na ang bahalang mag-set up sa mga bahaging iyon ng karanasan.

## Ladybird

Ang Ladybird ay isang browser na isinulat mula sa simula, na may sarili nitong engine sa halip na sa Chromium o sa Firefox. Nasa alpha pa rin ito, kaya asahan ang mga site na hindi pa gumagana, at ini-install ito ng Omarchy kung ano ito: walang mga extension, walang tema, walang mga policy. Wala rin itong private window, kaya binubuksan ito ng `Super + Shift + Alt + B` gamit ang isang temporary profile na nabubura kapag isinara mo ito. Patuloy na tumatakbo ang mga [web app](19-web-apps.md) sa Chrome o Chromium.

## Pag-alis muli ng isa

Maaaring alisin muli ang alinman sa mga browser na ito, kasama ang Chrome, sa ilalim ng _Remove > Browser_. Mapupunta ang mga link sa Chrome o Chromium kung naka-install pa ang isa pa.
