# Mga Paunawa

Dumadapo ang mga notification sa kanang itaas na sulok ng naka-focus na display. Mabilis mo ring ma-access ang petsa at oras, status ng baterya, at kasalukuyang lagay ng panahon gamit ang mga hotkey notice.

## Mga Notification

Nagsasalansan sa isang deck ang mga notification mula sa iisang app o site, kaya hindi itataboy palabas ng screen ng isang madaldal na Slack channel ang build failure mo. I-hover ang isang deck para bumuka ito; walang bagong darating sa ilalim ng pointer mo habang nagbabasa ka. I-click ang isang card para tumalon sa pinanggalingan nito, mag-right-click, mag-middle-click, o pindutin ang ✕ para i-dismiss ito.

Inaalok ng mga card kung ano ang dala nila: _Copy code_ para sa mga verification code (hindi isinasama sa [kasaysayan ng clipboard](08-unified-clipboard-history.md) at binubura pagkalipas ng isang minuto), pati na ang anumang button na ibinibigay ng app. Nagbubukas ang mga link sa text ng isang notification kapag na-click.

Idi-dismiss ng `Super + ,` ang pinakabagong notification, o bubuksan kung ano ang itinuturo nito kapag iniaalok iyon, idi-dismiss lang ng `Super + Alt + ,` ang pinakahuli, idi-dismiss ng `Super + Shift + ,` ang lahat, at bubuksan ng `Super + Shift + Alt + ,` ang kasaysayan. Para gamitin ang mga ito nang walang mouse, pindutin ang `Super + Ctrl + ,`. Napipili ang pinakabagong notification at binibigyan ng numero ang mga button nito: pindutin ang isang numero para gamitin ang isa, `Enter` para i-click ang notification, `↑` at `↓` para lumipat sa pagitan ng mga notification, `Delete` para mag-dismiss ng isa, at `Esc` para ibalik ang keyboard. Kusang bumibitaw din ito pagkalipas ng ilang segundong walang ginagawa.

Pinipigilan ng pagtatahimik sa mga notification ang mga ito, maliban sa sariling mga confirmation ng Omarchy, mga emergency alert, at mga verification code, na hiniling mo lang kanina. Ibalik sa screen ang huling iilan, napigilan man o hindi, gamit ang `Super + Shift + Alt + ,`. Pinananatili ang kasaysayan sa loob ng isang araw.

## Mga hotkey notice

### Petsa at Oras

`Super + Ctrl + Alt + T`

 ![notice-datetime](images/notice-datetime.webp)

### Panahon

`Super + Ctrl + Alt + W`

 ![notice-weather](images/notice-weather.webp)

Natutukoy ang lokasyon mula sa IP address mo, na karaniwang sapat na ang lapit, pero hindi palagi. Maaari mo itong ayusin gamit ang `omarchy weather location --set Malibu`, o maging eksakto sa pamamagitan ng pagdaragdag ng mga coordinate: `omarchy weather location --set Malibu 34.0259,-118.7798`. Patakbuhin ang `omarchy weather location` nang mag-isa para makita kung nasaan ka sa tingin nito, at ang `--clear` para bumalik sa auto-detection.

Sumusunod ang mga unit sa bansa ng naka-pin na lugar kapag may naka-save, at sine-save para sa iyo ng pagpili ng isang mungkahi sa paghahanap ang bansa nito. Mula sa CLI, magpasa ng dalawang-titik na code: pinananatili ng `omarchy weather location --set Melbourne -37.8136,144.9631 --country AU` ang Melbourne sa °C sa isang `en_US` session kahit hindi available ang wttr.in. Kung walang naka-save na bansa, sumusunod ang mga unit sa iniulat na bansa ng wttr.in, pagkatapos ay sa locale ng session.

### Baterya

`Super + Ctrl + Alt + B`

 ![notice-battery](images/notice-battery.webp)
