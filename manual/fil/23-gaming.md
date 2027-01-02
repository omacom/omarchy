# Paglalaro

Hindi lang para sa _pRoDUcTiVItY_ ang Omarchy, para rin ito sa paglibang, at ano pa bang mas nakalilibang kaysa sa paglalaro? Salamat sa kamangha-manghang trabaho ng Valve sa [Proton compatibility layer](https://en.wikipedia.org/wiki/Proton_(software)), na nagpapahintulot na tumakbo ang mga larong Windows sa Linux, mayroon na ngayong libu-libong modernong larong puwedeng laruin dito. Oh, at alam mo ba na Arch talaga ang tumatakbo sa [Steam Deck](https://store.steampowered.com/steamdeck/)!

Nasa ilalim ng _Install > Gaming_ sa menu ng Omarchy (`Super + Space`) ang bawat installer para sa paglalaro, at binabawi ng _Remove > Gaming_ ang alinman sa mga ito. Kapag na-install na, sisimulan mo ang bawat isa sa pamamagitan ng pag-type ng pangalan nito roon, tulad ng anumang ibang app.

| Installer | Para saan ito | Mga makina |
| --- | --- | --- |
| [Steam](#steam) | Ang library mo sa Steam, na may mga larong Windows na tumatakbo sa pamamagitan ng Proton | Lahat |
| [Epic Games](#epic-games) | Ang Epic Games Launcher, kabilang ang Fortnite | x86 lang |
| [Battle.net](#battlenet) | Diablo, Starcraft, World of Warcraft | x86 lang |
| [Lutris](#lutris-windows-games) | Mga larong Windows mula sa mga store tulad ng EA at Ubisoft Connect | x86 lang |
| [Heroic Launcher](#heroic-launcher) | GOG, Amazon Prime Gaming, at ang library mo sa Epic | x86 lang |
| [RetroArch](#retroarch) | Pag-emulate ng mga klasikong system | Lahat |
| [Minecraft](#minecraft) | Minecraft | x86 lang |
| [Xbox Cloud Gaming](#xbox-cloud-gaming) | Cloud streaming mula sa Microsoft | Lahat |
| [NVIDIA GeForce NOW](#nvidia-geforce-now) | Cloud streaming mula sa NVIDIA | x86 lang |
| [Moonlight](#moonlight-game-streaming-from-a-pc) | Pag-stream mula sa sarili mong gaming PC | Lahat |
| [Xbox Controllers](#xbox-controllers) | Pag-aayos para sa mga wireless controller na ayaw mag-pair | Lahat |

Habang nakatuon sa isang laro, lumalayo ang mouse cursor: nagtatago ito pagkalipas ng ilang segundong hindi gumagalaw, at bumabalik kapag ginalaw mo ang mouse. Praktikal ito kapag naglalaro ka gamit ang controller.

## Steam

I-install ang [Steam](https://store.steampowered.com/) gamit ang _Install > Gaming > Steam_.

Tandaan na maaaring tumagal ng 10-20 segundo bago magsimula ang Steam, at wala itong ipapakitang anumang visual feedback na naglo-load ito.

![Ang Steam store na tumatakbo sa Omarchy](images/gaming-steam.webp)

## Epic Games

I-install ang [Epic Games Launcher](https://launcher.epicgames.com/) gamit ang _Install > Gaming > Epic Games_.

### Fortnite

Tumatakbo ang Fortnite sa Omarchy sa Linux beta ng Epic, sa mga PC na Intel at AMD na naka-set up ang Secure Boot:

1. I-set up ang [Secure Boot](49-security.md#secure-boot).
2. I-install ang Epic Games Launcher, mag-sign in, at i-install ang Fortnite.
3. Simulan ang Fortnite at sundin ang anumang prompt ng Easy Anti-Cheat.

Hindi pa available ang mga tournament sa Linux beta. Tingnan ang [FAQ ng Epic tungkol sa Linux beta](https://onlineservices.epicgames.com/news/eac-linux-v2-brings-fortnite-to-linux-in-beta).

## Battle.net

I-install ang [Battle.net](https://eu.shop.battle.net/en-us) gamit ang _Install > Gaming > Battle.net_. Bibigyan ka nito ng mga larong tulad ng Diablo, Starcraft, at World of Warcraft bilang standalone na install na tumatakbo sa ilalim ng GE-Proton (isang community build ng Proton), kaya hindi kailangan ang Steam, Lutris, o Heroic.

![Ang StarCraft na tumatakbo sa pamamagitan ng Battle.net](images/gaming-starcraft.webp)

## Lutris (Mga larong Windows)

I-install ang [Lutris](https://lutris.net/) gamit ang _Install > Gaming > Lutris_. Ang Lutris ang paraan para maglaro ng mga larong Windows mula sa mga store tulad ng EA at Ubisoft Connect na walang sariling installer dito.

Medyo magulo ang pag-install at mukhang walang nangyayari sa ilang pagkakataon. Maging matiyaga lang, gumagana ito sa background.

## Heroic Launcher

I-install ang [Heroic Launcher](https://heroicgameslauncher.com/) gamit ang _Install > Gaming > Heroic Launcher_. Ang Heroic ay isang open-source launcher para sa mga laro mula sa GOG at Amazon Prime Gaming, at kaya rin nitong patakbuhin ang library mo sa Epic Games.

Tulad ng Lutris, maaari itong mukhang mabagal at magulo habang nag-i-install ng mga laro. Bigyan mo ito ng oras.

## RetroArch

I-install ang [RetroArch](https://www.retroarch.com/) gamit ang _Install > Gaming > RetroArch_. Kasama nito ang buong set ng libretro cores (ang mismong mga emulator), kaya saklaw ang lahat ng klasikong system.

Ganap nang naka-preconfigure ang RetroArch gamit ang magandang CRT Royale shader para sa perpektong retro na hitsura. Ang menu nito ay isang pixel-art na paglubog ng araw sa ibabaw ng neon grid, na iginuhit sa mga kulay ng kasalukuyan mong tema, na may box art sa tabi ng bawat laro kapag na-scan mo na ang iyong mga ROM. Magpalit ka ng tema at susunod ang menu sa susunod na simulan mo ang RetroArch.

Para makapagsimula:

1. Ilagay ang iyong mga BIOS file sa `~/Games/bios` at ang iyong mga ROM sa `~/Games/roms`.
2. Ilunsad ang RetroArch sa pamamagitan ng pagpindot sa `Super + Space` at pag-type ng `retro`.
3. I-scan ang direktoryong `~/Games/roms` at handa ka nang maglaro.

Maaari mo ring bigyan ang isang paboritong laro ng sarili nitong entry sa menu ng Omarchy gamit ang _Install > Gaming > RetroArch Game Launcher_, na hinahayaan kang pumili ng core at ROM, at dumiretso sa laro mula sa `Super + Space`.

![Isang arcade game na tumatakbo sa RetroArch na may CRT filter](images/gaming-retroarch.webp)

## Minecraft

I-install ang Minecraft gamit ang _Install > Gaming > Minecraft_.

Tulad ng Steam, maaari itong tumagal nang ilang sandali pagkatapos mag-log in o magsimula bago lumabas ang susunod na screen, at wala kang makukuhang anumang feedback habang naghihintay ka.

![Ang Minecraft launcher](images/gaming-minecraft.webp)

## Xbox Cloud Gaming

I-install ang web app ng Xbox Cloud Gaming gamit ang _Install > Gaming > Xbox Cloud Gaming_. Isa lang itong "web app" para sa serbisyo, pero mabilis itong magsimula at mahusay tumakbo sa 1080p.

Kung saan available ang serbisyo, libre ang streaming ng Fortnite gamit ang isang Microsoft account, at binubuksan ng mga plan ng Game Pass na may cloud play ang natitirang bahagi ng catalog.

![Ang library ng Xbox Cloud Gaming](images/gaming-xbox-cloud.webp)

## NVIDIA GeForce NOW

I-install ang cloud-gaming service na [NVIDIA GeForce NOW](https://www.nvidia.com/en-us/geforce-now/) gamit ang _Install > Gaming > NVIDIA GeForce NOW_. Isa pang mahusay na paraan para maglaro ng mga larong hindi available nang native sa Linux.

![Ang library ng mga laro ng NVIDIA GeForce NOW](images/gaming-geforce-now.webp)

## Moonlight (Pag-stream ng laro mula sa isang PC)

I-install ang [Moonlight client](https://github.com/moonlight-stream/moonlight-qt) gamit ang _Install > Gaming > Moonlight_, at maaari kang mag-stream ng mga laro mula sa isang Windows PC na nagpapatakbo ng [Sunshine](https://app.lizardbyte.dev/Sunshine/).

Kung naka-wire ang dalawang makina, parang lokal ang pakiramdam ng stream. Itakda ang native resolution, 120Hz, at maximum bitrate, at maaari kang maglaro ng mga larong Windows-only tulad ng Valorant o Call of Duty mula sa iyong Omarchy desktop.

Maaari mo ring gawing host ang isang makinang Omarchy sa pamamagitan ng pagpapatakbo ng `omarchy install service sunshine`, na nag-i-install ng Sunshine at nagbubukas ng mga Moonlight streaming port para sa iyong LAN at Tailscale.

## Mga laptop na may dalawang GPU

May ilang gaming laptop, tulad ng ASUS ROG Zephyrus G14, na may parehong integrated GPU na matipid sa kuryente at dedicated na GPU para sa mga laro. Sa mga iyon, may switch ang menu ng Omarchy sa ilalim ng _Trigger > Hardware_ (`Super + Ctrl + H`):

- Ginagamit lang ng _Switch to iGPU_ ang integrated GPU, at pinapanatiling naka-off ang dedicated. Iyon ang para sa tagal ng baterya.
- Bumabalik ang _Switch to dGPU_ sa hybrid mode, kung saan available ang dedicated GPU para sa mga laro.

Tanging ang hindi mo kasalukuyang ginagamit ang ipinapakita. Kapag pinili mo ito, hihilingin sa iyo na kumpirmahin, pagkatapos ay magre-reboot, dahil magkakabisa lang ang pagbabago sa isang bagong pagsisimula. Sa unang pagkakataon, ini-install din nito ang `supergfxctl` tool na gumagawa ng paglipat.

Mula sa terminal, ganoon din ang ginagawa ng `omarchy device gpu hybrid`. Sa makinang may isang GPU, wala talaga ang entry sa menu.

## Xbox Controllers

Gumagana lang ang mga Xbox controller. Isaksak ang isa gamit ang USB cable, o i-pair ito sa pamamagitan ng Bluetooth (`Super + Ctrl + B`).

Kung patuloy na kumikislap ang isang wireless controller pagkatapos mag-pair, patakbuhin ang _Install > Gaming > Xbox Controllers_ kung naroon ito, pagkatapos ay kalimutan ang controller at i-pair itong muli. Maaaring kailanganin ding i-pair muli ang ibang mga Bluetooth device.

Kung nag-install ka ng ibang kernel o pinigilan mong mag-update ang kernel ng Omarchy, nagdaragdag ang _Install > Gaming > Xbox Controllers_ ng suporta sa Bluetooth na gumagana lang kapag naka-off ang [Secure Boot](49-security.md#secure-boot). Para lumipat sa signed driver, bumalik lang sa kernel ng Omarchy, hayaan itong mag-update, pagkatapos ay patakbuhin ang `omarchy install gaming xbox-controllers`.
