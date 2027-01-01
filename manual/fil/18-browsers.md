# Mga Browser

Kasama na sa Omarchy ang [Google Chrome](https://www.google.com/chrome/) bilang default na browser. Binubuksan ito ng `Super + Shift + Return` (o `Super + Shift + B`), at binubuksan ng `Super + Shift + Alt + B` ang isang private window. Naka-tema ito para tumugma sa iba pang bahagi ng system mo, at dito tumatakbo ang bawat [web app](19-web-apps.md).

![Google Chrome sa tema ng Omarchy na nagpapakita ng omarchy.org](images/browsers-chrome.webp)

Diretso itong nagbubukas sa isang browser window: walang welcome screen o sign-in prompt, hindi ipinapadala sa Google ang usage statistics at crash reports, at naka-off ang mga ad privacy prompt. Maaari ka pa ring mag-sign in sa Google account mo mula sa profile button kahit kailan mo gusto ng sync.

Kung hindi mo gusto ang Chrome, hindi ka nakakulong dito. Sa ilalim ng _Install > Browser_ sa menu ng Omarchy, makikita mo ang [Chromium](https://www.chromium.org/) (ang payak na open-source build na pinagmulan ng Chrome), Edge, Brave, Brave Origin, Firefox, [Zen](https://zen-browser.app/), at [Ladybird](https://ladybird.org/) (Edge sa mga x86 machine lang). Pumili ng isa at i-i-install ito ng Omarchy, ise-set up ito nang may makatwirang defaults, at ilalapat dito ang kasalukuyan mong tema.

## Gawing default ang isa

Hindi ito awtomatikong nagiging default kapag nag-install ka ng browser. Para lumipat, pumunta sa _Setup > Defaults > Browser_ at pumili ng isa. May check na marka ang kasalukuyang default, at kung pipili ka ng browser na wala ka pa, i-i-install muna ito.

Mula sa terminal, ito ito:

```bash
omarchy default browser firefox
```

Patakbuhin ito nang walang argument at sasabihin nito sa iyo ang kasalukuyang default. Itinatakda nito ang default para sa buong system, kaya hindi lang mga hotkey ng Omarchy ang sumusunod dito. Anumang magbubukas ng link, mula sa chat app hanggang sa terminal command, ay pupunta sa browser na pinili mo.

## Copy URL at Download Video

May tatlong Omarchy extension ang mga browser na kabilang sa pamilyang Chromium (Chromium mismo, Chrome, Edge, Brave, at Brave Origin): dalawang umaabot palabas ng browser at papasok sa iba pang bahagi ng system mo, at isang nag-aayos sa WhatsApp.

Inilalagay ng **Copy URL** ang address ng kasalukuyang tab sa clipboard mo gamit ang `Alt + Shift + L`. Mas mabilis iyon kaysa sa pag-click sa address bar at pagkopya, at dahil dumadaan ito sa system clipboard sa halip na sa clipboard ng browser, makakatanggap ka ng notification mula sa Omarchy na nagkukumpirma nito at agad na magagamit ang URL sa [clipboard history](11-unified-clipboard-history.md) at sa bawat iba pang app. May toolbar button din, kung mas gusto mong mag-click.

Kinukuha ng **Download Video** ang video na nagpe-play sa page na tinitingnan mo gamit ang `Alt + Shift + D`. Ipinapasa nito ang URL sa [yt-dlp](https://github.com/yt-dlp/yt-dlp), kaya gumagana ito sa higit pa sa YouTube, at napupunta ang download sa `~/Videos`. Sinusundan ng notification ang download kasama ang pangalan at laki nito, at pini-play ang video kapag na-click mo ito sa dulo. Kung mabigo ang download, sasabihin nito kung bakit at mag-aalok itong subukan ulit. Itakda ang `OMARCHY_YTDLP_DIR` kung mas gusto mong mapunta ang mga file sa ibang lugar. Tingnan ang [FAQ](51-faq.md) para sa kung saan ilalagay ang mga environment variable.

Nakikipag-usap ang dalawang extension sa Omarchy sa pamamagitan ng isang maliit na helper na i-i-install para sa iyo kasama ng browser. Iyon ang pirasong nagbibigay-daan para mapunta ang video ng isang web page sa home directory mo at mapunta ang isang URL sa clipboard history mo, na hindi kayang gawin ng normal na extension nang mag-isa.

Ginagawa ng **WhatsApp Slim** na sumunod ang WhatsApp Web sa tema ng system mo at tinutupi nito ang chat list nito kapag makitid ang window.

Para lang ito sa pamilyang Chromium. Hindi ito makukuha ng Firefox at Zen.

## Firefox at Zen

Ibang pamilya ang Firefox at Zen, kaya iba rin ang trato sa kanila: ise-set up sila ng Omarchy nang may makatwirang defaults at ililipat sila sa native Wayland mode (ang Wayland ang display system na pinapatakbo ng Omarchy), na gusto mo para sa fractional scaling at maayos na trackpad scrolling.

Hindi nila makukuha ang mga Chromium extension sa itaas, at hindi sila binibigyan ng tema ng Omarchy, kaya ikaw na ang bahalang mag-set up sa mga bahaging iyon ng karanasan.

## Ladybird

Isang browser ang Ladybird na isinulat mula sa simula, na may sarili nitong engine sa halip na engine ng Chromium o Firefox. Nasa alpha pa rin ito, kaya asahan mong may mga site na hindi pa gumagana, at i-i-install ito ng Omarchy kung ano ito pagdating: walang extensions, walang tema, walang policies. Wala rin itong private window, kaya binubuksan ito ng `Super + Shift + Alt + B` gamit ang isang temporary profile na nabubura kapag isinara mo ito. Patuloy na tumatakbo ang mga [Web app](19-web-apps.md) sa Chrome o Chromium.

## Pag-alis ulit ng isa

Maaaring alisin ulit ang alinman sa mga browser na ito, kasama ang Chrome, sa ilalim ng _Remove > Browser_. Mapupunta ang mga link sa Chrome o Chromium kung naka-install pa ang isa pa sa kanila.
