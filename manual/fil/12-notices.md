# Mga Notipikasyon at Paunawa

Dumarating ang mga notipikasyon mula sa mga app at mula mismo sa Omarchy sa kanang itaas na sulok ng naka-focus na display, maliban kung inilalagay sila ng iyong tema sa ibang lugar. Ang mga paunawa ay mga notipikasyong hinihiling mo gamit ang isang hotkey: ang petsa at oras, katayuan ng baterya, at kasalukuyang panahon.

## Mga Notipikasyon

Nagsasalansan ang mga notipikasyon mula sa iisang app o site sa isang deck, kaya hindi maalis sa screen ang pagkabigo ng build mo ng isang maingay na channel sa Slack. I-hover ang isang deck para bumuka ito; walang bagong dadating sa ilalim ng iyong pointer habang nagbabasa ka. I-click ang isang card para pumunta sa pinanggalingan nito. I-right-click, i-middle-click, o pindutin ang ✕ para i-dismiss ito.

Iniaalok ng mga card kung ano ang dala nila: _Kopyahin ang code_ para sa mga verification code (hindi isinasama sa [kasaysayan ng clipboard](11-unified-clipboard-history.md) at nililinaw pagkatapos ng isang minuto), pati na rin ang anumang button na ibinibigay ng app. Nagbubukas ang mga link sa teksto ng isang notipikasyon kapag na-click ang mga ito.

### Mga hotkey para sa notipikasyon

| Hotkey | Gamit |
| --- | --- |
| `Super + ,` | I-dismiss ang pinakabagong notipikasyon, o buksan ang tinuturo nito kapag iyon ang iniaalok nito |
| `Super + Alt + ,` | I-dismiss lang ang huli |
| `Super + Shift + ,` | I-dismiss silang lahat |
| `Super + Shift + Alt + ,` | Buksan ang kasaysayan |
| `Super + Ctrl + ,` | Kontrolin ang mga notipikasyon gamit ang keyboard |
| `Super + Ctrl + Alt + ,` | Patahimikin ang mga notipikasyon, o ihinto ang pagpapatahimik sa kanila |

Hinahayaan ka ng `Super + Ctrl + ,` na gamitin ang mga notipikasyon nang hindi ginagamit ang mouse. Nakapili ang pinakabagong notipikasyon at may numero ang mga button nito: pindutin ang isang numero para gamitin ang isa, `Return` para i-click ang notipikasyon, `↑` at `↓` para lumipat sa pagitan ng mga notipikasyon, `Delete` para i-dismiss ang isa, at `Esc` para ibalik ang keyboard. Kusang bumibitaw din ito pagkatapos ng ilang segundong walang ginagawa.

### Pagpapatahimik sa mga notipikasyon

Pinatatahimik ng `Super + Ctrl + Alt + ,` ang mga notipikasyon (do not disturb). Walang lalabas habang naka-on ito, at nananatili ang indicator na kampanang may ekis sa top bar para ipaalala sa iyo kung bakit naging tahimik ang desktop. Nasa ilalim din ito ng _Trigger > Toggle_ sa menu ng Omarchy, kasama ang iba pang mga [toggle](16-toggles-idle-screensaver.md).

Tatlong uri ng mensahe ang nakakalusot pa rin: ang sariling mga kumpirmasyon ng Omarchy para sa isang bagay na kakagawa mo lang ("Nagbago ang tema", "Na-save ang screenshot"), mga kritikal na alerto na ipinadala mula sa command line, at mga verification code. Hindi kwalipikado ang mga chat app na minamarkahang kritikal ang lahat para piliting makarating sa harap mo.

Pinipigilan din ang mga notipikasyon sa parehong paraan habang may window na fullscreen sa display na iyon, kaya hindi maaabala ang isang laro o isang video.

Wala namang mawawala. Ibalik sa screen ang ilang huling notipikasyon, napigilan man o hindi, gamit ang `Super + Shift + Alt + ,`. Itinatago ang kasaysayan sa loob ng isang araw.

## Mga paunawang hotkey

### Petsa at Oras

`Super + Ctrl + Alt + T`

![Isang paunawang nagpapakita ng araw, oras, petsa, at numero ng linggo](images/notice-datetime.webp)

### Panahon

`Super + Ctrl + Alt + W`

![Isang paunawa sa panahon na may kasalukuyang temperatura, hangin, halumigmig, at tatlong araw na forecast](images/notice-weather.webp)

Nade-detect ang lokasyon mula sa iyong IP address, na karaniwang sapat na ang lapit, pero hindi palagi. Maaari mo itong ayusin gamit ang `omarchy weather location --set Malibu`, o maging eksakto rito sa pamamagitan ng pagdaragdag ng mga coordinate: `omarchy weather location --set Malibu 34.0259,-118.7798`. Patakbuhin ang `omarchy weather location` nang mag-isa para makita kung saan nito iniisip na naroon ka, at ang `--clear` para bumalik sa auto-detection.

Sinusunod ng mga unit (°C o °F) ang bansa ng naka-pin na lugar kapag may naka-save, at sine-save para sa iyo ng pagpili ng isang suhestiyon sa paghahanap ang bansa nito. Mula sa terminal, magpasa ng dalawang titik na country code: pinapanatili ng `omarchy weather location --set Melbourne -37.8136,144.9631 --country AU` ang Melbourne sa °C kahit US English ang wika ng iyong system. Kung walang naka-save na bansa, sinusunod ng mga unit ang bansang iniuulat ng serbisyo ng panahon, pagkatapos ay ang wika at mga format ng iyong system.

### Baterya

`Super + Ctrl + Alt + B`

![Isang paunawang nagpapakita ng porsyento ng baterya, oras hanggang mapuno, at konsumo ng kuryente](images/notice-battery.webp)
