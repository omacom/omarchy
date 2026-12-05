# Paglalaro

Hindi lang para sa _pRoDUcTiVItY_ ang Omarchy, para rin ito sa pagsasaya, at ano pa bang mas masaya kaysa sa paglalaro? May kasamang buong suite ng mga opsyon sa paglalaro ang Omarchy — Steam at RetroArch para sa native at retro na paglalaro, ang Epic Games Launcher, Battle.net, Lutris, at Heroic para sa mga store na hindi Steam, Moonlight para sa pag-stream mula sa PC, Xbox Cloud Gaming + NVIDIA GeForce NOW para sa cloud, pati ang hindi nalalaos na Minecraft.

Salamat sa hindi kapani-paniwalang trabaho ng Valve sa [ang proton compatibility layer](https://en.wikipedia.org/wiki/Proton_(software)), mayroon na ngayong libu-libong modernong laro na puwedeng laruin sa Linux. Oh, at alam mo ba na Arch talaga ang tumatakbo sa [Steam Deck](https://store.steampowered.com/steamdeck/)?

Lahat ng installer para sa paglalaro ay nasa ilalim ng _Install > Gaming_ sa menu ng Omarchy (`Super + Space`). Kung gusto mong bawiin ang isa sa mga ito, gamitin ang _Remove > Gaming_. Ang Epic Games, Minecraft, NVIDIA GeForce NOW, Battle.net, Lutris, at Heroic ay iniaalok lang sa mga makinang x86.

Habang may focus ang isang laro, hindi nakahaharang ang cursor ng mouse: nagtatago ito pagkatapos ng ilang segundong hindi gumagalaw, at bumabalik kapag ginalaw mo ang mouse. Maginhawa kapag controller ang gamit mo sa paglalaro.

## Steam

I-install ang [Steam](https://store.steampowered.com/) sa pamamagitan ng pagpili sa _Install > Gaming > Steam_ mula sa menu ng Omarchy (`Super + Space`).

Pagkatapos mo itong ma-install, mailulunsad mo ang Steam gamit ang `Super + Space`.

Tandaan na maaaring tumagal ng 10-20 segundo bago magsimula ang Steam, at hindi ito magbibigay ng anumang visual na feedback na naglo-load ito.

 ![gaming-steam](images/gaming-steam.webp)

## Epic Games

I-install ang [Epic Games Launcher](https://launcher.epicgames.com/) sa pamamagitan ng pagpili sa _Install > Gaming > Epic Games_ mula sa menu ng Omarchy (`Super + Space`).

### Fortnite

Tumatakbo ang Fortnite sa Omarchy sa Linux beta ng Epic, sa mga PC na Intel at AMD na naka-set up ang Secure Boot:

1. I-set up ang [Secure Boot](48-security.md#secure-boot).
2. I-install ang Epic Games Launcher, mag-sign in, at i-install ang Fortnite.
3. Simulan ang Fortnite at sundin ang anumang prompt ng Easy Anti-Cheat.

Hindi pa available ang mga tournament sa Linux beta. Tingnan ang [FAQ ng Linux beta ng Epic](https://onlineservices.epicgames.com/news/eac-linux-v2-brings-fortnite-to-linux-in-beta).

## RetroArch

I-install ang [RetroArch](https://www.retroarch.com/) sa pamamagitan ng pagpili sa _Install > Gaming > RetroArch_ mula sa menu ng Omarchy (`Super + Space`). Kasama nito ang buong set ng mga libretro core, kaya sakop ang lahat ng klasikong system.

Ganap nang naka-preconfigure ang RetroArch gamit ang magandang CRT Royale shader para sa perpektong retro na hitsura. Ang menu nito ay isang pixel-art na paglubog ng araw sa ibabaw ng neon grid, na iginuhit sa mga kulay ng kasalukuyan mong tema, na may box art sa tabi ng bawat laro kapag na-scan mo na ang iyong mga ROM. Magpalit ka ng tema at susunod ang menu sa susunod na simulan mo ang RetroArch.

Para makapagsimula:

1. Ilagay ang iyong mga BIOS file sa `~/Games/bios` at ang iyong mga ROM sa `~/Games/roms`.
2. Ilunsad ang RetroArch gamit ang `Super + Space` at pag-type ng `retro`.
3. I-scan ang direktoryong `~/Games/roms` at handa ka nang maglaro.

Maaari mo ring bigyan ang isang paboritong laro ng sarili nitong entry sa app launcher gamit ang _Install > Gaming > RetroArch Game Launcher_, na nagbibigay-daan sa iyong pumili ng core at ROM, at dumiretso sa laro mula sa `Super + Space`.

 ![gaming-retroarch](images/gaming-retroarch.webp)

## Xbox Cloud Gaming

I-install ang web app ng Xbox Cloud Gaming sa pamamagitan ng pagpili sa _Install > Gaming > Xbox Cloud Gaming_ mula sa menu ng Omarchy (`Super + Space`). "Lang" itong web app para sa serbisyo, pero mabilis itong magsimula at mahusay tumakbo sa 1080p.

Kung saan available ang serbisyo, libre ang pag-stream ng Fortnite gamit ang isang Microsoft account, at binubuksan ng mga plan ng Game Pass na may cloud play ang natitirang bahagi ng catalog.

 ![gaming-xbox-cloud](images/gaming-xbox-cloud.webp)

## NVIDIA GeForce Now

I-install ang serbisyo ng cloud-gaming na [NVIDIA GeForce NOW](https://www.nvidia.com/en-us/geforce-now/) sa pamamagitan ng pagpili sa _Install > Gaming > NVIDIA GeForce NOW_ mula sa menu ng Omarchy (`Super + Space`). Isa pang mahusay na paraan para maglaro ng mga titulong hindi available nang native sa Linux.

 ![gaming-geforce-now](images/gaming-geforce-now.webp)

## Minecraft

I-install ang Minecraft sa pamamagitan ng pagpili sa _Install > Gaming > Minecraft_ mula sa menu ng Omarchy (`Super + Space`).

Tulad ng Steam, tandaan na maaaring magtagal pagkatapos mag-log in o magsimula bago lumabas ang susunod na screen, at hindi ka makakakuha ng anumang feedback habang naghihintay ka.

 ![gaming-minecraft](images/gaming-minecraft.webp)

## Mga Controller ng Xbox

Gumagana agad ang mga controller ng Xbox. Isaksak ang isa gamit ang USB cable, o i-pair ito sa pamamagitan ng Bluetooth (`Super + Ctrl + B`).

Kung patuloy na kumikislap ang isang wireless controller pagkatapos i-pair, patakbuhin ang _Install > Gaming > Xbox Controllers_ mula sa menu ng Omarchy (`Super + Space`) kung nandoon ito, pagkatapos ay kalimutan ang controller at i-pair itong muli. Maaaring kailanganin ding i-pair muli ang iba pang Bluetooth device.

Kung nag-install ka ng ibang kernel o pinigilan mong ma-update ang kernel ng Omarchy, nagdaragdag ang _Install > Gaming > Xbox Controllers_ ng suporta sa Bluetooth para gamitin nang naka-off ang Secure Boot. Para lumipat sa signed na driver, bumalik lang sa kernel ng Omarchy, hayaan itong mag-update, pagkatapos ay patakbuhin ang `omarchy install gaming xbox-controllers`.

## Mga Tool sa Paglalaro

I-install ang MangoHud, Gamescope, at GameMode nang sabay-sabay sa pamamagitan ng pagpili sa _Install > Gaming > Gaming Tools_ mula sa menu ng Omarchy (`Super + Space`). Gamitin ang mga ito mula sa mga launch option ng isang laro sa Steam o sa ibang launcher: ipinapakita ng `MANGOHUD=1 %command%` ang isang overlay na may FPS at mga frame time, binibigyan ng `gamemoderun %command%` ng priyoridad sa CPU ang laro, at pinatatakbo ito ng `gamescope -f -- %command%` sa sarili nitong micro-compositor. Mag-log out at mag-log in muli pagkatapos mag-install para mailapat ng GameMode ang mga priority boost nito.

## Moonlight (Pag-stream ng laro mula sa isang PC)

I-install ang [Moonlight client](https://github.com/moonlight-stream/moonlight-qt) sa pamamagitan ng pagpili sa _Install > Gaming > Moonlight_ mula sa menu ng Omarchy (`Super + Space`), at maaari kang mag-stream ng mga laro mula sa isang Windows PC na nagpapatakbo ng [Sunshine](https://app.lizardbyte.dev/Sunshine/).

Kung naka-wire ang dalawang makina, parang local ang pakiramdam ng stream. Itakda ang native na resolution, 120Hz, at maximum na bitrate, at maaari kang maglaro ng mga larong pang-Windows lang tulad ng Valorant o Call of Duty mula sa iyong Omarchy desktop.

Maaari mo ring gawing host ang isang makinang Omarchy sa pamamagitan ng pagpapatakbo ng `omarchy install service sunshine`, na nag-i-install ng Sunshine at nagbubukas ng mga Moonlight streaming port para sa iyong LAN at Tailscale.

## Battle.net

I-install ang [Battle.net](https://eu.shop.battle.net/en-us) sa pamamagitan ng pagpili sa _Install > Gaming > Battle.net_ mula sa menu ng Omarchy (`Super + Space`). Binibigyan ka nito ng mga titulong tulad ng Diablo, Starcraft, at World of Warcraft bilang isang standalone na install na tumatakbo sa ilalim ng GE-Proton — hindi kailangan ng Steam, Lutris, o Heroic.

 ![gaming-starcraft](images/gaming-starcraft.webp)

## Lutris (Mga laro sa Windows)

I-install ang [Lutris](https://lutris.net/) sa pamamagitan ng pagpili sa _Install > Gaming > Lutris_ mula sa menu ng Omarchy (`Super + Space`). Ang Lutris ang paraan para maglaro ng mga laro sa Windows mula sa mga store tulad ng EA at Ubisoft Connect na walang sariling installer sa itaas.

Medyo janky ang pag-install at parang walang nangyayari minsan — maging matiyaga lang, gumagana ito sa background.

## Heroic Launcher

I-install ang [Heroic Launcher](https://heroicgameslauncher.com/) sa pamamagitan ng pagpili sa _Install > Gaming > Heroic Launcher_ mula sa menu ng Omarchy (`Super + Space`). Ang Heroic ay isang open-source na launcher para sa mga laro mula sa GOG at Amazon Prime Gaming, at maaari rin nitong patakbuhin ang iyong library sa Epic Games.

Tulad ng Lutris, maaari itong makaramdam ng pagiging mabagal at janky habang nag-i-install ng mga laro. Bigyan mo ito ng oras.
