# Mga Komersyal na App at Serbisyo

Ang Omarchy ay pangunahing nakatuon sa pagbibigay ng libre, open source na software, pero hindi ito relihiyoso tungkol doon. Minsan ang pinakamahusay na solusyon ay isang komersyal na produkto, at ayos lang iyon. Narito ang ilan sa mga opsyong binibigyan ng Omarchy ng madaling pag-install. Karamihan ay nasa ilalim ng _Install > Service_ sa menu ng Omarchy (`Super + Space`).

## 1Password

Ang pag-iingat ng mga password mo sa isang password manager ay isang best practice. Doble pa iyon kung nagtatrabaho ka kasama ang isang team. At ang [1Password](https://1password.com/) ay isang mahusay na solusyon, na may kasama ring command line tool para sa pagsasama ng mga paghahanap ng key sa mga script.

Sinisimulan mo ang 1Password gamit ang `Super + Shift + /`. Kung hindi pa ito naka-install, sisimulan muna ng hotkey na iyon ang pag-install (maaari mo ring gamitin ang _Install > Service > 1Password_ mula sa menu ng Omarchy). Dinadala rin ng installer ang command line tool ng 1Password at sine-setup ang extension ng 1Password para sa Chrome at Chromium; i-restart ang browser mo para ma-load ito.

## Bitwarden

Ang [Bitwarden](https://bitwarden.com/) ay ang open source na alternatibo sa larangan ng mga password manager, na may libreng tier na sumasaklaw sa karamihan ng personal na paggamit. I-install ito gamit ang _Install > Service > Bitwarden_ mula sa menu ng Omarchy, na nagdadala rin ng command line tool ng Bitwarden.

## Spotify

Ang [Spotify](https://spotify.com/) ay ang pinakasikat na serbisyo ng streaming ng musika sa mundo. Inihahatid ito ng Omarchy bilang isang [web app](19-web-apps.md), na nagbibigay sa iyo ng buong player, mga media key, at Spotify Connect, pero hindi ng mga offline na download. Simulan ito gamit ang `Super + Shift + M`.

## Slack

Ang [Slack](https://slack.com/) ay kung saan maraming team ang nagcha-chat, kapwa sa loob ng kumpanya at kasama ang mga collaborator sa labas. I-install ito gamit ang _Install > Service > Slack_ mula sa menu ng Omarchy, at magbubukas ito agad kapag handa na.

## Notion

Ang [Notion](https://www.notion.com/) ay isang workspace para sa mga note, doc, at proyekto. I-install ang desktop app nito gamit ang _Install > Service > Notion_ mula sa menu ng Omarchy.

## WeChat

Ang [WeChat](https://www.wechat.com/) ay ang messaging app na ginagamit ng karamihan sa China, para sa pag-chat, mga tawag, at pakikipag-ugnayan sa sinumang nakatira doon. I-install ang opisyal na Linux client ng Tencent gamit ang _Install > Service > WeChat_ mula sa menu ng Omarchy, at magbubukas ito agad kapag handa na. Available lang ito sa mga x86 na computer.

## Dropbox

Ang [Dropbox](https://www.dropbox.com/) ay isang mahusay na paraan para mag-sync ng mga file sa pagitan ng mga machine habang nag-iingat ng backup sa cloud. Para i-setup ito, piliin ang _Install > Service > Dropbox_ mula sa menu ng Omarchy. Nagdaragdag ito ng icon ng Dropbox sa top bar: i-click ito para mag-log in, pagkatapos ay gamitin ang parehong panel para tingnan ang storage mo at buksan ang mga kamakailang na-sync na file.

## Tailscale

Ang [Tailscale](https://tailscale.com/) ay isang mesh VPN: pinagsasama nito ang lahat ng computer at server mo sa isang pribadong network, ang tailnet mo, para ligtas nilang maabot ang isa't isa sa internet. Para i-setup ito, piliin ang _Install > Service > Tailscale_ mula sa menu ng Omarchy.

Nakakakuha ito ng isang [panel sa top bar](09-the-top-bar.md#tailscale-and-dropbox), isang web app para sa admin console, at Taildrop para sa pagpapadala ng mga file sa pagitan ng mga machine mo. Tingnan ang [networking](36-networking.md).

## ONCE

Ang [ONCE](https://once.com/) ay ang linya ng software ng 37signals na binibili mo nang isang beses at pinapatakbo mo sa sarili mong server, tulad ng Campfire chat system. Piliin ang _Install > Service > ONCE_ mula sa menu ng Omarchy para i-install ito, na mag-e-enable sa background service nito at magdadala sa iyo sa terminal interface ng ONCE para ikaw na ang magpatuloy mula doon.

## NordVPN

Ang [NordVPN](https://nordvpn.com/) ay isang karaniwang serbisyo ng VPN na hinahayaang lumabas ang internet traffic mo sa karamihan ng mga rehiyon sa buong mundo. Para i-setup ito, piliin ang _Install > Service > NordVPN_ mula sa menu ng Omarchy. Pagkatapos ng reboot na hinihingi nito, patakbuhin ang `nordvpn login` para mag-authenticate.
