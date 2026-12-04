# Paglalaro

Hindi lang para sa _pRoDUcTiVItY_ ang Omarchy, para rin ito sa paglilibang, at ano pa bang mas masaya kaysa sa paglalaro? May kasamang buong suite ng mga opsyon sa paglalaro ang Omarchy — Steam at RetroArch para sa native at retro na paglalaro, ang Epic Games Launcher, Battle.net, Lutris, at Heroic para sa mga store na hindi Steam, Moonlight para sa streaming mula sa PC, Xbox Cloud Gaming + NVIDIA GeForce NOW para sa cloud, pati ang walang-kupas na Minecraft.

Salamat sa hindi kapani-paniwalang trabaho ng Valve sa [proton compatibility layer](https://en.wikipedia.org/wiki/Proton_(software)), mayroon na ngayong sampu-sampung libong modernong laro na puwedeng laruin sa Linux. Oh, at alam mo ba na Arch talaga ang tumatakbo sa [Steam Deck](https://store.steampowered.com/steamdeck/)?

Nasa ilalim ng _Install > Gaming_ sa menu ng Omarchy (`Super + Space`) ang lahat ng installer para sa paglalaro. Kung gusto mong bawiin ang isa, gamitin ang _Remove > Gaming_. Sa mga makinang x86 lang inaalok ang Epic Games, Minecraft, NVIDIA GeForce NOW, Battle.net, Lutris, at Heroic.

Habang nakatuon sa isang laro, hindi nakahaharang ang cursor ng mouse: nagtatago ito pagkatapos ng ilang segundong hindi gumagalaw, at bumabalik kapag iginalaw mo ang mouse. Maginhawa ito kapag controller ang gamit mo sa paglalaro.

## Steam

I-install ang [Steam](https://store.steampowered.com/) sa pamamagitan ng pagpili sa _Install > Gaming > Steam_ mula sa menu ng Omarchy (`Super + Space`).

Pagkatapos mo itong ma-install, mailulunsad mo ang Steam gamit ang `Super + Space`.

Tandaan na maaaring tumagal ng 10-20 segundo bago magbukas ang Steam, at wala itong ipapakitang anumang visual na senyales na naglo-load ito.

 ![gaming-steam](images/gaming-steam.webp)

## Epic Games

I-install ang [Epic Games Launcher](https://launcher.epicgames.com/) sa pamamagitan ng pagpili sa _Install > Gaming > Epic Games_ mula sa menu ng Omarchy (`Super + Space`). Ito ang sariling native na Linux launcher ng Epic, nasa preview pa rin, at ito na mismo ang nagse-setup ng Proton sa unang pagkakataong kailanganin ito ng isang larong Windows. Hindi pa tumatakbo sa Linux ang mga larong umaasa sa anti-cheat, tulad ng Fortnite.

## RetroArch

I-install ang [RetroArch](https://www.retroarch.com/) sa pamamagitan ng pagpili sa _Install > Gaming > RetroArch_ mula sa menu ng Omarchy (`Super + Space`). Kasama nito ang buong set ng mga libretro core, kaya sakop ang lahat ng klasikong sistema.

Ganap nang naka-preconfigure ang RetroArch gamit ang magandang CRT Royale shader para sa perpektong retro na hitsura.

Para makapagsimula:

1. Ilagay ang iyong mga BIOS file sa `~/Games/bios` at ang iyong mga ROM sa `~/Games/roms`.
2. Ilunsad ang RetroArch gamit ang `Super + Space` at pag-type ng `retro`.
3. I-scan ang direktoryong `~/Games/roms` at handa ka nang maglaro.

Maaari mo ring bigyan ang isang paboritong laro ng sarili nitong entry sa app launcher gamit ang _Install > Gaming > RetroArch Game Launcher_, na hinahayaan kang pumili ng core at ROM, at dumiretso agad sa laro mula sa `Super + Space`.

 ![gaming-retroarch](images/gaming-retroarch.webp)

## Xbox Cloud Gaming

I-install ang web app ng Xbox Cloud Gaming sa pamamagitan ng pagpili sa _Install > Gaming > Xbox Cloud Gaming_ mula sa menu ng Omarchy (`Super + Space`). Isa lang itong "web app" para sa serbisyo, pero mabilis itong magbukas at mahusay tumakbo sa 1080p.

Kung may Xbox Game Pass ka na, matibay na paraan ito para laruin ang Fortnite at iba pang larong hindi mo matatakbo nang native sa Linux.

 ![gaming-xbox-cloud](images/gaming-xbox-cloud.webp)

## NVIDIA GeForce Now

I-install ang cloud-gaming na serbisyong [NVIDIA GeForce NOW](https://www.nvidia.com/en-us/geforce-now/) sa pamamagitan ng pagpili sa _Install > Gaming > NVIDIA GeForce NOW_ mula sa menu ng Omarchy (`Super + Space`). Isa pa itong mahusay na paraan para laruin ang mga larong hindi available nang native sa Linux.

 ![gaming-geforce-now](images/gaming-geforce-now.webp)

## Minecraft

I-install ang Minecraft sa pamamagitan ng pagpili sa _Install > Gaming > Minecraft_ mula sa menu ng Omarchy (`Super + Space`).

Tulad ng Steam, tandaan na maaaring magtagal pagkatapos mag-log in o magbukas bago lumabas ang susunod na screen, at wala kang makukuhang anumang senyales habang naghihintay ka.

 ![gaming-minecraft](images/gaming-minecraft.webp)

## Mga Controller ng Xbox

I-install ang suporta para sa mga Bluetooth Xbox controller sa pamamagitan ng pagpili sa _Install > Gaming > Xbox Controllers_ mula sa menu ng Omarchy (`Super + Space`). I-pair ang mga controller sa pamamagitan ng Bluetooth (`Super + Ctrl + B`) at gagana ang mga ito sa lahat ng laro mo. Hindi mo ito kailangan kung ikinakabit mo lang ang controller mo gamit ang USB-C cable.

## Moonlight (Streaming ng laro mula sa PC)

I-install ang [Moonlight client](https://github.com/moonlight-stream/moonlight-qt) sa pamamagitan ng pagpili sa _Install > Gaming > Moonlight_ mula sa menu ng Omarchy (`Super + Space`), at maaari kang mag-stream ng mga laro mula sa isang Windows PC na nagpapatakbo ng [Sunshine](https://app.lizardbyte.dev/Sunshine/).

Kung naka-hardwire ang iyong Omarchy machine at ang remote gaming PC, walang pinagkaiba ang karanasan sa paglalaro nang lokal. Itaas ang resolution hanggang native, itakda ang refresh sa 120Hz, at isagad ang bitrate — ito ang pinakamahusay na paraan para maglaro ng mga competitive shooter tulad ng Fortnite sa Linux.

Maaari mo ring gawing host ang isang Omarchy machine sa pamamagitan ng pagpapatakbo ng `omarchy install service sunshine`, na nag-i-install ng Sunshine at nagbubukas ng mga Moonlight streaming port para sa iyong LAN at Tailscale.

## Battle.net

I-install ang [Battle.net](https://eu.shop.battle.net/en-us) sa pamamagitan ng pagpili sa _Install > Gaming > Battle.net_ mula sa menu ng Omarchy (`Super + Space`). Bibigyan ka nito ng mga larong tulad ng Diablo, Starcraft, at World of Warcraft bilang standalone na install na tumatakbo sa ilalim ng GE-Proton — hindi kailangan ng Steam, Lutris, o Heroic.

 ![gaming-starcraft](images/gaming-starcraft.webp)

## Lutris (Mga larong Windows)

I-install ang [Lutris](https://lutris.net/) sa pamamagitan ng pagpili sa _Install > Gaming > Lutris_ mula sa menu ng Omarchy (`Super + Space`). Ang Lutris ang paraan para laruin ang mga larong Windows mula sa mga store tulad ng EA at Ubisoft Connect na walang sariling installer sa itaas.

Medyo janky ang pag-install at mukhang walang nangyayari kung minsan — maging matiyaga ka lang, gumagana ito sa background.

## Heroic Launcher

I-install ang [Heroic Launcher](https://heroicgameslauncher.com/) sa pamamagitan ng pagpili sa _Install > Gaming > Heroic Launcher_ mula sa menu ng Omarchy (`Super + Space`). Isang open-source launcher ang Heroic para sa mga laro mula sa GOG at Amazon Prime Gaming, at maaari rin nitong patakbuhin ang iyong Epic Games library.

Tulad ng Lutris, maaaring mabagal at janky ang pakiramdam nito habang nag-i-install ng mga laro. Bigyan mo ito ng oras.
