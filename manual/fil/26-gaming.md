# Paglalaro

Hindi lang para sa _pRoDUcTiVItY_ ang Omarchy, para rin ito sa pag-eenjoy, at ano pa bang mas masaya kaysa sa paglalaro? May kasamang buong hanay ng mga opsyon sa paglalaro ang Omarchy — Steam at RetroArch para sa native at retro na paglalaro, ang Epic Games Launcher, Battle.net, Lutris, at Heroic para sa mga store na hindi Steam, Moonlight para sa PC streaming, Xbox Cloud Gaming + NVIDIA GeForce NOW para sa cloud, pati na ang walang-kupas na Minecraft.

Salamat sa kahanga-hangang trabaho ng Valve sa [proton compatibility layer](https://en.wikipedia.org/wiki/Proton_(software)), mayroon na ngayong sampu-sampung libong modernong laro na puwedeng laruin sa Linux. Oh, at alam mo ba na Arch ang aktwal na tumatakbo sa [Steam Deck](https://store.steampowered.com/steamdeck/)!

Lahat ng gaming installer ay nasa ilalim ng _Install > Gaming_ sa menu ng Omarchy (`Super + Space`). Kung gusto mong bawiin ang isa balang araw, gamitin ang _Remove > Gaming_. Ang Epic Games, Minecraft, NVIDIA GeForce NOW, Battle.net, Lutris, at Heroic ay iniaalok lamang sa mga x86 na makina.

Habang may focus ang isang laro, hindi hahadlang ang mouse cursor: nagtatago ito pagkalipas ng ilang segundong hindi ito gumagalaw, at bumabalik kapag ginalaw mo ang mouse. Maginhawa ito kapag naglalaro ka gamit ang isang controller.

## Steam

I-install ang [Steam](https://store.steampowered.com/) sa pamamagitan ng pagpili sa _Install > Gaming > Steam_ mula sa menu ng Omarchy (`Super + Space`).

Pagkatapos mong i-install ito, mailulunsad mo na ang Steam gamit ang `Super + Space`.

Tandaan na maaaring tumagal ng 10-20 segundo bago magsimula ang Steam, at hindi ito magbibigay ng anumang visual na feedback na naglo-load ito.

 ![gaming-steam](images/gaming-steam.webp)

## Epic Games

I-install ang [Epic Games Launcher](https://launcher.epicgames.com/) sa pamamagitan ng pagpili sa _Install > Gaming > Epic Games_ mula sa menu ng Omarchy (`Super + Space`). Ito mismo ang native Linux launcher ng Epic, nasa preview pa rin, at awtomatikong ise-setup nito ang Proton sa unang pagkakataong kailanganin ito ng isang larong Windows. Ang mga larong umaasa sa anti-cheat, gaya ng Fortnite, ay hindi pa gumagana sa Linux.

## RetroArch

I-install ang [RetroArch](https://www.retroarch.com/) sa pamamagitan ng pagpili sa _Install > Gaming > RetroArch_ mula sa menu ng Omarchy (`Super + Space`). Kasama nito ang buong set ng libretro cores, kaya nasasaklaw ang lahat ng klasikong system.

Ganap nang naka-preconfigure ang RetroArch gamit ang magandang CRT Royale shader para sa perpektong retro na hitsura. Ang menu nito ay isang pixel-art na paglubog ng araw sa ibabaw ng isang neon grid, na iginuhit sa mga kulay ng kasalukuyan mong tema, na may box art sa tabi ng bawat laro kapag na-scan mo na ang iyong mga ROM. Magpalit ka ng mga tema at susunod ang menu sa susunod na simulan mo ang RetroArch.

Para makapagsimula:

1. Ilagay ang iyong mga BIOS file sa `~/Games/bios` at ang iyong mga ROM sa `~/Games/roms`.
2. Ilunsad ang RetroArch gamit ang `Super + Space` at pag-type ng `retro`.
3. I-scan ang direktoryong `~/Games/roms` at handa ka nang maglaro.

Maaari mo ring bigyan ang isang paboritong laro ng sarili nitong entry sa app launcher gamit ang _Install > Gaming > RetroArch Game Launcher_, na nagbibigay-daan sa iyo na pumili ng isang core at isang ROM, at tumalon nang diretso sa laro mula sa `Super + Space`.

 ![gaming-retroarch](images/gaming-retroarch.webp)

## Xbox Cloud Gaming

I-install ang web app ng Xbox Cloud Gaming sa pamamagitan ng pagpili sa _Install > Gaming > Xbox Cloud Gaming_ mula sa menu ng Omarchy (`Super + Space`). Isa lang itong "basta" web app para sa serbisyo, pero mabilis itong magsimula at maganda ang pagtakbo sa 1080p.

Kung mayroon ka nang Xbox Game Pass, matatag na paraan ito para laruin ang Fortnite at iba pang mga larong hindi mo maaaring laruin nang native sa Linux.

 ![gaming-xbox-cloud](images/gaming-xbox-cloud.webp)

## NVIDIA GeForce Now

I-install ang cloud-gaming service na [NVIDIA GeForce NOW](https://www.nvidia.com/en-us/geforce-now/) sa pamamagitan ng pagpili sa _Install > Gaming > NVIDIA GeForce NOW_ mula sa menu ng Omarchy (`Super + Space`). Isa pang mahusay na paraan para laruin ang mga larong hindi available nang native sa Linux.

 ![gaming-geforce-now](images/gaming-geforce-now.webp)

## Minecraft

I-install ang Minecraft sa pamamagitan ng pagpili sa _Install > Gaming > Minecraft_ mula sa menu ng Omarchy (`Super + Space`).

Gaya ng Steam, tandaan na maaaring tumagal ng kaunti pagkatapos mag-log in o magsimula bago lumitaw ang susunod na screen, at hindi ka makakakuha ng anumang feedback habang naghihintay ka.

 ![gaming-minecraft](images/gaming-minecraft.webp)

## Mga Xbox Controller

I-install ang suporta para sa mga Bluetooth na Xbox controller sa pamamagitan ng pagpili sa _Install > Gaming > Xbox Controllers_ mula sa menu ng Omarchy (`Super + Space`). I-pair ang mga controller sa pamamagitan ng Bluetooth (`Super + Ctrl + B`) at gagana sila sa lahat ng iyong mga laro. Hindi mo ito kailangan kung isinasaksak mo lamang ang iyong controller gamit ang isang USB-C cable.

## Moonlight (Streaming ng laro mula sa isang PC)

I-install ang [Moonlight client](https://github.com/moonlight-stream/moonlight-qt) sa pamamagitan ng pagpili sa _Install > Gaming > Moonlight_ mula sa menu ng Omarchy (`Super + Space`), at maaari kang mag-stream ng mga laro mula sa isang Windows PC na nagpapatakbo ng [Sunshine](https://app.lizardbyte.dev/Sunshine/).

Kung parehong naka-hardwire ang iyong Omarchy machine at ang remote gaming PC, hindi makikilala ang karanasan mula sa paglalaro nang lokal. Itaas ang resolution sa native, itakda ang refresh sa 120Hz, at i-max ang bitrate — ito ang pinakamahusay na paraan para laruin ang mga competitive shooter na gaya ng Fortnite sa Linux.

Maaari mo ring gawing host ang isang Omarchy machine sa pamamagitan ng pagpapatakbo ng `omarchy install service sunshine`, na nag-i-install ng Sunshine at nagbubukas ng mga Moonlight streaming port para sa iyong LAN at Tailscale.

## Battle.net

I-install ang [Battle.net](https://eu.shop.battle.net/en-us) sa pamamagitan ng pagpili sa _Install > Gaming > Battle.net_ mula sa menu ng Omarchy (`Super + Space`). Binibigyan ka nito ng mga larong gaya ng Diablo, Starcraft, at World of Warcraft bilang isang standalone install na tumatakbo sa ilalim ng GE-Proton — hindi kailangan ang Steam, Lutris, o Heroic.

 ![gaming-starcraft](images/gaming-starcraft.webp)

## Lutris (Mga larong Windows)

I-install ang [Lutris](https://lutris.net/) sa pamamagitan ng pagpili sa _Install > Gaming > Lutris_ mula sa menu ng Omarchy (`Super + Space`). Ang Lutris ang paraan para laruin ang mga larong Windows mula sa mga store na gaya ng EA at Ubisoft Connect na walang sarili nitong installer sa itaas.

Medyo magulo ang pag-install at parang walang nangyayari paminsan-minsan — maging matiyaga lamang, gumagana ito sa background.

## Heroic Launcher

I-install ang [Heroic Launcher](https://heroicgameslauncher.com/) sa pamamagitan ng pagpili sa _Install > Gaming > Heroic Launcher_ mula sa menu ng Omarchy (`Super + Space`). Ang Heroic ay isang open-source launcher para sa mga laro mula sa GOG at Amazon Prime Gaming, at maaari rin nitong patakbuhin ang iyong Epic Games library.

Gaya ng Lutris, maaaring maging mabagal at magulo ang pakiramdam nito habang nag-i-install ng mga laro. Bigyan ito ng oras.
