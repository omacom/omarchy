# Mga Abiso

Dumarating ang mga notipikasyon sa kanang itaas na sulok ng naka-focus na display. Mabilis mo ring matingnan ang petsa at oras, estado ng baterya, at kasalukuyang panahon gamit ang mga abiso sa hotkey.

## Mga Notipikasyon

Ang mga notipikasyon mula sa iisang app o site ay nagpapatong-patong sa isang deck, kaya hindi itataboy palabas ng screen ng isang madaldal na Slack channel ang iyong build failure. I-hover ang isang deck para bumuka ito; walang bagong dadating sa ilalim ng iyong pointer habang nagbabasa ka. I-click ang isang card para pumunta sa pinanggalingan nito, mag-right-click, mag-middle-click, o pindutin ang ✕ para i-dismiss ito.

Iniaalok ng mga card kung ano ang dala ng mga ito: _Kopyahin ang code_ para sa mga verification code (hindi isinasama sa [kasaysayan ng clipboard](08-unified-clipboard-history.md) at binubura pagkatapos ng isang minuto), pati anumang button na ibinibigay ng app. Nagbubukas ang mga link sa teksto ng isang notipikasyon kapag na-click.

Ang `Super + ,` ay nagdi-dismiss sa pinakabagong notipikasyon, o nagbubukas sa itinuturo nito kapag iniaalok iyon, ang `Super + Alt + ,` ay nagdi-dismiss lang sa huli, ang `Super + Shift + ,` ay nagdi-dismiss sa lahat, at ang `Super + Shift + Alt + ,` ay nagbubukas sa kasaysayan. Para gamitin ang mga ito nang walang mouse, pindutin ang `Super + Ctrl + ,`. Napipili ang pinakabagong notipikasyon at binibigyan ng numero ang mga button nito: pindutin ang isang numero para gamitin ang isa, `Enter` para i-click ang notipikasyon, `↑` at `↓` para lumipat sa pagitan ng mga notipikasyon, `Delete` para mag-dismiss ng isa, at `Esc` para ibalik ang keyboard. Kusa rin itong bumibitaw pagkatapos ng ilang segundong walang ginagawa.

Pinipigilan ng pagtahimik sa mga notipikasyon ang mga ito, maliban sa sariling mga kumpirmasyon ng Omarchy, mga emergency alert, at mga verification code, na hiniling mo lang kanina. Pinipigilan din ang mga notipikasyon sa parehong paraan habang fullscreen ang isang window sa display na iyon, kaya hindi naaabala ang isang laro o video. Ibalik sa screen ang huling ilan, napigilan man o hindi, gamit ang `Super + Shift + Alt + ,`. Pinananatili ang kasaysayan sa loob ng isang araw.

## Mga abiso sa hotkey

### Petsa at Oras

`Super + Ctrl + Alt + T`

 ![notice-datetime](images/notice-datetime.webp)

### Panahon

`Super + Ctrl + Alt + W`

 ![notice-weather](images/notice-weather.webp)

Natutukoy ang lokasyon mula sa iyong IP address, na karaniwang sapat na ang lapit, pero hindi palagi. Maaari mo itong ayusin gamit ang `omarchy weather location --set Malibu`, o maging eksakto tungkol dito sa pamamagitan ng pagdaragdag ng mga coordinate: `omarchy weather location --set Malibu 34.0259,-118.7798`. Patakbuhin ang `omarchy weather location` nang mag-isa para makita kung saan ka nito inaakalang naroroon, at `--clear` para bumalik sa auto-detection.

Sumusunod ang mga unit sa bansa ng naka-pin na lugar kapag may naka-save, at ang pagpili ng isang mungkahi sa paghahanap ay nagse-save ng bansa nito para sa iyo. Mula sa CLI, magpasa ng dalawang-titik na code: pinapanatili ng `omarchy weather location --set Melbourne -37.8136,144.9631 --country AU` ang Melbourne sa °C sa isang `en_US` na session kahit hindi available ang wttr.in. Kung walang naka-save na bansa, sumusunod ang mga unit sa iniulat na bansa ng wttr.in, pagkatapos ay sa locale ng session.

### Baterya

`Super + Ctrl + Alt + B`

 ![notice-battery](images/notice-battery.webp)
