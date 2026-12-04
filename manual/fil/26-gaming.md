# Paglalaro

Ang Omarchy ay hindi lang para sa _pRoDuKtIbIdAd_, para rin ito sa pagkakaroon ng kasiyahan, at ano pa bang mas masaya kaysa sa paglalaro? May kasamang buong hanay ng mga opsyon sa paglalaro ang Omarchy — Steam at RetroArch para sa katutubo at retro na paglalaro, ang Epic Games Launcher, Battle.net, Lutris, at Heroic para sa mga store na hindi Steam, Moonlight para sa pag-stream mula sa PC, Xbox Cloud Gaming + NVIDIA GeForce NOW para sa cloud, at ang walang-kupas na Minecraft.

Salamat sa hindi kapani-paniwalang trabaho ng Valve sa [compatibility layer na Proton](https://en.wikipedia.org/wiki/Proton_(software)), mayroon na ngayong sampu-sampung libong modernong laro na malalaro sa Linux. Oo nga pala, alam mo bang Arch talaga ang tumatakbo sa [Steam Deck](https://store.steampowered.com/steamdeck/)!

Ang lahat ng installer para sa paglalaro ay nasa ilalim ng _I-install > Paglalaro_ sa menu ng Omarchy (`Super + Space`). Kung gusto mong bawiin ang isa, gamitin ang _Alisin > Paglalaro_. Ang Epic Games, Minecraft, NVIDIA GeForce NOW, Battle.net, Lutris, at Heroic ay inaalok lamang sa mga makinang x86.

Habang nakatuon ang pansin sa isang laro, umiiwas ang cursor ng mouse: nagtatago ito pagkatapos ng ilang segundong hindi gumagalaw, at bumabalik kapag ginalaw mo ang mouse. Maginhawa kapag naglalaro ka gamit ang isang controller.

## Steam

I-install ang [Steam](https://store.steampowered.com/) sa pamamagitan ng pagpili sa _I-install > Paglalaro > Steam_ mula sa menu ng Omarchy (`Super + Space`).

Pagkatapos mo itong i-install, mailulunsad mo ang Steam gamit ang `Super + Space`.

Tandaan na maaaring tumagal ng 10-20 segundo bago magsimula ang Steam, at hindi ito magbibigay ng anumang biswal na feedback na naglo-load ito.

 ![gaming-steam](images/gaming-steam.webp)

## Epic Games

I-install ang [Epic Games Launcher](https://launcher.epicgames.com/) sa pamamagitan ng pagpili sa _I-install > Paglalaro > Epic Games_ mula sa menu ng Omarchy (`Super + Space`).

### Fortnite

Gumagana ang Fortnite sa Omarchy sa Linux beta ng Epic, sa mga PC na Intel at AMD na naka-set up ang Secure Boot:

1. I-set up ang [Secure Boot](48-security.md#secure-boot).
2. I-install ang Epic Games Launcher, mag-sign in, at i-install ang Fortnite.
3. Simulan ang Fortnite at sundin ang anumang prompt ng Easy Anti-Cheat.

Hindi pa available ang mga tournament sa Linux beta. Tingnan ang [FAQ ng Linux beta ng Epic](https://onlineservices.epicgames.com/news/eac-linux-v2-brings-fortnite-to-linux-in-beta).

## RetroArch

I-install ang [RetroArch](https://www.retroarch.com/) sa pamamagitan ng pagpili sa _I-install > Paglalaro > RetroArch_ mula sa menu ng Omarchy (`Super + Space`). May kasama itong buong hanay ng libretro cores, kaya sakop ang lahat ng klasikong system.

Ganap nang naka-preconfigure ang RetroArch gamit ang magandang CRT Royale shader para sa perpektong retro na hitsura. Ang menu nito ay isang pixel-art na paglubog ng araw sa ibabaw ng isang neon grid, na iginuhit sa mga kulay ng kasalukuyan mong tema, na may box art sa tabi ng bawat laro kapag na-scan mo na ang iyong mga ROM. Magpalit ka ng tema at susunod ang menu sa susunod na simulan mo ang RetroArch.

Upang makapagsimula:

1. Ilagay ang iyong mga BIOS file sa `~/Games/bios` at ang iyong mga ROM sa `~/Games/roms`.
2. Ilunsad ang RetroArch gamit ang `Super + Space` at pag-type ng `retro`.
3. I-scan ang direktoryong `~/Games/roms` at handa ka nang maglaro.

Maaari mo ring bigyan ang isang paboritong laro ng sarili nitong entry sa app launcher gamit ang _I-install > Paglalaro > RetroArch Game Launcher_, na nagbibigay-daan sa iyong pumili ng isang core at isang ROM, at dumiretso sa laro mula sa `Super + Space`.

 ![gaming-retroarch](images/gaming-retroarch.webp)

## Xbox Cloud Gaming

I-install ang web app ng Xbox Cloud Gaming sa pamamagitan ng pagpili sa _I-install > Paglalaro > Xbox Cloud Gaming_ mula sa menu ng Omarchy (`Super + Space`). Isa "lang" itong web app para sa serbisyo, pero mabilis itong magsimula at mahusay tumakbo sa 1080p.

Kung saan available ang serbisyo, libre ang pag-stream ng Fortnite gamit ang isang Microsoft account, at binubuksan ng mga plan ng Game Pass na may cloud play ang natitirang bahagi ng catalog.

 ![gaming-xbox-cloud](images/gaming-xbox-cloud.webp)

## NVIDIA GeForce Now

I-install ang cloud-gaming na serbisyong [NVIDIA GeForce NOW](https://www.nvidia.com/en-us/geforce-now/) sa pamamagitan ng pagpili sa _I-install > Paglalaro > NVIDIA GeForce NOW_ mula sa menu ng Omarchy (`Super + Space`). Isa pang mahusay na paraan upang maglaro ng mga pamagat na hindi available nang katutubo sa Linux.

 ![gaming-geforce-now](images/gaming-geforce-now.webp)

## Minecraft

I-install ang Minecraft sa pamamagitan ng pagpili sa _I-install > Paglalaro > Minecraft_ mula sa menu ng Omarchy (`Super + Space`).

Tulad ng Steam, tandaan na maaaring tumagal nang ilang sandali pagkatapos mag-log in o magsimula bago lumabas ang susunod na screen, at wala kang makukuhang feedback habang naghihintay ka.

 ![gaming-minecraft](images/gaming-minecraft.webp)

## Mga Controller ng Xbox

Gumagana kaagad ang mga controller ng Xbox. Isaksak ang isa gamit ang isang USB cable, o ipares ito sa pamamagitan ng Bluetooth (`Super + Ctrl + B`).

Kung patuloy na kumikislap ang isang wireless na controller pagkatapos ipares, patakbuhin ang _I-install > Paglalaro > Mga Controller ng Xbox_ mula sa menu ng Omarchy (`Super + Space`) kung naroon ito, pagkatapos ay kalimutan ang controller at ipares itong muli. Maaaring kailanganin ding ipares muli ang iba pang Bluetooth device.

Kung nag-install ka ng ibang kernel o pinigilan mong ma-update ang kernel ng Omarchy, nagdaragdag ang _I-install > Paglalaro > Mga Controller ng Xbox_ ng suporta sa Bluetooth para gamitin nang naka-off ang Secure Boot. Upang lumipat sa naka-sign na driver, bumalik lamang sa kernel ng Omarchy, hayaan itong mag-update, pagkatapos ay patakbuhin ang `omarchy install gaming xbox-controllers`.

## Moonlight (Pag-stream ng laro mula sa isang PC)

I-install ang [Moonlight client](https://github.com/moonlight-stream/moonlight-qt) sa pamamagitan ng pagpili sa _I-install > Paglalaro > Moonlight_ mula sa menu ng Omarchy (`Super + Space`), at maaari kang mag-stream ng mga laro mula sa isang Windows PC na nagpapatakbo ng [Sunshine](https://app.lizardbyte.dev/Sunshine/).

Kung naka-wire ang dalawang makina, parang lokal ang pakiramdam ng stream. Itakda ang katutubong resolution, 120Hz, at pinakamataas na bitrate, at maaari kang maglaro ng mga larong para lamang sa Windows tulad ng Valorant o Call of Duty mula sa iyong Omarchy desktop.

Maaari mo ring gawing host ang isang makinang Omarchy sa pamamagitan ng pagpapatakbo ng `omarchy install service sunshine`, na nag-i-install ng Sunshine at nagbubukas ng mga Moonlight streaming port para sa iyong LAN at Tailscale.

## Battle.net

I-install ang [Battle.net](https://eu.shop.battle.net/en-us) sa pamamagitan ng pagpili sa _I-install > Paglalaro > Battle.net_ mula sa menu ng Omarchy (`Super + Space`). Nagbibigay ito sa iyo ng mga pamagat tulad ng Diablo, Starcraft, at World of Warcraft bilang isang standalone na install na tumatakbo sa ilalim ng GE-Proton — hindi kailangan ng Steam, Lutris, o Heroic.

 ![gaming-starcraft](images/gaming-starcraft.webp)

## Lutris (Mga larong Windows)

I-install ang [Lutris](https://lutris.net/) sa pamamagitan ng pagpili sa _I-install > Paglalaro > Lutris_ mula sa menu ng Omarchy (`Super + Space`). Ang Lutris ang paraan upang maglaro ng mga larong Windows mula sa mga store tulad ng EA at Ubisoft Connect na walang sariling installer sa itaas.

Medyo hindi pulido ang pag-install at kung minsan ay parang walang nangyayari — maging matiyaga lang, gumagana ito sa background.

## Heroic Launcher

I-install ang [Heroic Launcher](https://heroicgameslauncher.com/) sa pamamagitan ng pagpili sa _I-install > Paglalaro > Heroic Launcher_ mula sa menu ng Omarchy (`Super + Space`). Ang Heroic ay isang open-source na launcher para sa mga laro mula sa GOG at Amazon Prime Gaming, at maaari rin nitong patakbuhin ang iyong library sa Epic Games.

Tulad ng Lutris, maaari itong makaramdam ng kabagalan at pagiging hindi pulido habang nag-i-install ng mga laro. Bigyan mo ito ng oras.
