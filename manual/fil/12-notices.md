# Mga Notification at Paunawa

Ang mga notification mula sa mga app at mula mismo sa Omarchy ay dumarating sa kanang itaas na sulok ng display na naka-focus. Ang mga paunawa ay mga notification na hinihiling mo gamit ang isang hotkey: ang petsa at oras, ang status ng baterya, at ang kasalukuyang panahon.

## Mga Notification

Ang mga notification mula sa iisang app o site ay nagsasalansan sa isang deck, kaya hindi mapapalayas sa screen ang iyong build failure ng isang maingay na channel sa Slack. I-hover ang isang deck para ibuka ito; walang bagong dulas na papasok sa ilalim ng iyong pointer habang nagbabasa ka. I-click ang isang card para tumalon sa pinanggalingan nito. Mag-right-click, mag-middle-click, o pindutin ang ✕ para i-dismiss ito.

Inaalok ng mga card ang dala nila: _Copy code_ para sa mga verification code (hindi isinasama sa [kasaysayan ng clipboard](11-unified-clipboard-history.md) at binubura pagkalipas ng isang minuto), pati na rin ang anumang mga button na ibinibigay ng app. Nagbubukas ang mga link sa text ng isang notification kapag na-click.

### Mga hotkey ng notification

| Hotkey | Gamit |
| --- | --- |
| `Super + ,` | I-dismiss ang pinakabagong notification, o buksan ang tinuturo nito kapag inaalok nito iyon |
| `Super + Alt + ,` | I-dismiss lang ang pinakahuli |
| `Super + Shift + ,` | I-dismiss silang lahat |
| `Super + Shift + Alt + ,` | Buksan ang kasaysayan |
| `Super + Ctrl + ,` | Kontrolin ang mga notification gamit ang keyboard |
| `Super + Ctrl + Alt + ,` | Patahimikin ang mga notification, o ihinto ang pagpapatahimik sa mga ito |

Hinahayaan ka ng `Super + Ctrl + ,` na gumamit ng mga notification nang walang mouse. Napili ang pinakabagong notification at nakabilang ang mga button nito: pindutin ang isang numero para gamitin ang isa, `Return` para i-click ang notification, `↑` at `↓` para lumipat-lipat sa pagitan ng mga notification, `Delete` para i-dismiss ang isa, at `Esc` para ibalik ang keyboard. Kusang bumibitaw din ito pagkalipas ng ilang segundong walang ginagawa.

### Pagpapatahimik ng mga notification

Pinapatahimik ng `Super + Ctrl + Alt + ,` ang mga notification (do not disturb). Walang magpa-pop up habang naka-on ito, at nakaupo sa top bar ang indicator ng kampanang may ekis para ipaalala sa iyo kung bakit tumahimik ang desktop. Nasa ilalim din ito ng _Trigger > Toggle_ sa menu ng Omarchy, kasama ng iba pang [mga toggle](16-toggles-idle-screensaver.md).

Tatlong uri ng mensahe ang nakakalusot pa rin: ang sariling mga kumpirmasyon ng Omarchy para sa isang bagay na kakagawa mo lang ("Theme changed", "Screenshot saved"), mga kritikal na alertong ipinadala mula sa command line, at mga verification code. Hindi kwalipikado ang mga chat app na minamarkahang kritikal ang lahat para pilitin ang sarili nilang mauna sa iyo.

Pinipigilan din ang mga notification sa parehong paraan habang may window na fullscreen sa display na iyon, kaya hindi maaabala ang isang laro o isang video.

Wala namang nawawala. Ibalik sa screen ang ilang pinakahuli, napigilan man o hindi, gamit ang `Super + Shift + Alt + ,`. Itinatago ang kasaysayan sa loob ng isang araw.

## Mga paunawa sa hotkey

### Petsa at Oras

`Super + Ctrl + Alt + T`

![Isang paunawang nagpapakita ng araw, oras, petsa, at numero ng linggo](images/notice-datetime.webp)

### Panahon

`Super + Ctrl + Alt + W`

![Isang paunawa tungkol sa panahon na may kasalukuyang temperatura, hangin, humidity, at tatlong araw na forecast](images/notice-weather.webp)

Natutukoy ang lokasyon mula sa iyong IP address, na kadalasan ay sapat na ang lapit, pero hindi palagi. Maaari mo itong itakda nang eksakto gamit ang `omarchy weather location --set Malibu`, o maging tumpak tungkol dito sa pamamagitan ng pagdaragdag ng mga coordinate: `omarchy weather location --set Malibu 34.0259,-118.7798`. Patakbuhin ang `omarchy weather location` nang mag-isa para makita kung nasaan ka sa palagay nito, at `--clear` para bumalik sa auto-detection.

Sumusunod ang mga unit (°C o °F) sa bansa ng itinakdang lugar kapag may naka-save, at ang pagpili ng isang mungkahi sa paghahanap ay nagsi-save ng bansa nito para sa iyo. Mula sa terminal, magpasa ng dalawang letrang country code: pinapanatili ng `omarchy weather location --set Melbourne -37.8136,144.9631 --country AU` ang Melbourne sa °C kahit US English ang wika ng iyong system. Kung walang naka-save na bansa, sumusunod ang mga unit sa bansang iniuulat ng weather service, pagkatapos ay sa wika at mga format ng iyong system.

### Baterya

`Super + Ctrl + Alt + B`

![Isang paunawang nagpapakita ng porsyento ng baterya, oras hanggang mapuno, at konsumo ng kuryente](images/notice-battery.webp)
