# Paglalaro

Hindi lang para sa _pRoDUcTiVItY_ ang Omarchy, para rin ito sa pag-enjoy, at ano pa bang mas masaya kaysa sa paglalaro? Salamat sa napakahusay na trabaho ng Valve sa [Proton compatibility layer](https://en.wikipedia.org/wiki/Proton_(software)), na nagpapahintulot sa mga larong Windows na tumakbo sa Linux, mayroon na ngayong sampu-sampung libong modernong laro na puwedeng laruin dito. Oh, at alam mo ba na ang [Steam Deck](https://store.steampowered.com/steamdeck/) ay talagang tumatakbo sa Arch!

Nasa ilalim ng _Install > Gaming_ sa Omarchy menu (`Super + Space`) ang bawat gaming installer, at tinatanggal ng _Remove > Gaming_ ang alinman sa mga ito. Kapag na-install na, sisimulan mo ang bawat isa sa pamamagitan ng pag-type ng pangalan nito doon, tulad ng anumang ibang app.

| Installer | Para saan ito | Mga makina |
| --- | --- | --- |
| [Steam](#steam) | Ang Steam library mo, na may mga larong Windows na tumatakbo sa pamamagitan ng Proton | Lahat |
| [Epic Games](#epic-games) | Ang Epic Games Launcher, kasama ang Fortnite | x86 lamang |
| [Battle.net](#battlenet) | Diablo, Starcraft, World of Warcraft | x86 lamang |
| [Lutris](#lutris-windows-games) | Mga larong Windows mula sa mga store tulad ng EA at Ubisoft Connect | x86 lamang |
| [Heroic Launcher](#heroic-launcher) | GOG, Amazon Prime Gaming, at ang Epic library mo | x86 lamang |
| [RetroArch](#retroarch) | Emulation ng mga klasikong system | Lahat |
| [Minecraft](#minecraft) | Minecraft | x86 lamang |
| [Xbox Cloud Gaming](#xbox-cloud-gaming) | Cloud streaming mula sa Microsoft | Lahat |
| [NVIDIA GeForce NOW](#nvidia-geforce-now) | Cloud streaming mula sa NVIDIA | x86 lamang |
| [Moonlight](#moonlight-game-streaming-from-a-pc) | Streaming mula sa sarili mong gaming PC | Lahat |
| [Gaming Tools](#gaming-tools) | MangoHud, Gamescope, at GameMode | Lahat |
| [Xbox Controllers](#xbox-controllers) | Isang pag-aayos para sa mga wireless controller na ayaw mag-pair | Lahat |

Habang naka-focus ang isang laro, lumalayo ang mouse cursor: nagtatago ito pagkatapos ng ilang segundong hindi gumagalaw, at bumabalik kapag ginalaw mo ang mouse. Maginhawa ito kapag naglalaro ka gamit ang controller.

## Steam

I-install ang [Steam](https://store.steampowered.com/) gamit ang _Install > Gaming > Steam_.

Tandaan na maaaring tumagal ng 10-20 segundo bago magsimula ang Steam, at hindi ito magbibigay ng anumang visual feedback na naglo-load ito.

![Ang Steam store na tumatakbo sa Omarchy](images/gaming-steam.webp)

## Epic Games

I-install ang [Epic Games Launcher](https://launcher.epicgames.com/) gamit ang _Install > Gaming > Epic Games_.

### Fortnite

Tumatakbo ang Fortnite sa Omarchy sa Linux beta ng Epic, sa mga Intel at AMD PC na naka-set up ang Secure Boot:

1. I-set up ang [Secure Boot](49-security.md#secure-boot).
2. I-install ang Epic Games Launcher, mag-sign in, at i-install ang Fortnite.
3. Simulan ang Fortnite at sundin ang anumang prompt ng Easy Anti-Cheat.

Hindi pa available ang mga tournament sa Linux beta. Tingnan ang [FAQ ng Epic tungkol sa Linux beta](https://onlineservices.epicgames.com/news/eac-linux-v2-brings-fortnite-to-linux-in-beta).

## Battle.net

I-install ang [Battle.net](https://eu.shop.battle.net/en-us) gamit ang _Install > Gaming > Battle.net_. Ibinibigay nito sa iyo ang mga pamagat tulad ng Diablo, Starcraft, at World of Warcraft bilang isang standalone na install na tumatakbo sa ilalim ng GE-Proton (isang community build ng Proton), kaya hindi kailangan ang Steam, Lutris, o Heroic.

![Ang StarCraft na tumatakbo sa pamamagitan ng Battle.net](images/gaming-starcraft.webp)

## Lutris (Windows games)

I-install ang [Lutris](https://lutris.net/) gamit ang _Install > Gaming > Lutris_. Ang Lutris ang paraan para maglaro ng mga larong Windows mula sa mga store tulad ng EA at Ubisoft Connect na walang sariling installer dito.

Medyo magulo ang pag-install at mukhang walang nangyayari minsan. Magtiyaga ka lang, gumagana ito sa background.

## Heroic Launcher

I-install ang [Heroic Launcher](https://heroicgameslauncher.com/) gamit ang _Install > Gaming > Heroic Launcher_. Ang Heroic ay isang open-source launcher para sa mga laro mula sa GOG at Amazon Prime Gaming, at maaari rin nitong patakbuhin ang Epic Games library mo.

Tulad ng Lutris, maaari itong maging mabagal at magulo habang nag-i-install ng mga laro. Bigyan mo ito ng oras.

## RetroArch

I-install ang [RetroArch](https://www.retroarch.com/) gamit ang _Install > Gaming > RetroArch_. Kasama nito ang buong set ng libretro cores (ang mga emulator mismo), kaya sakop ang lahat ng klasikong system.

Ganap nang naka-preconfigure ang RetroArch gamit ang magandang CRT Royale shader para sa perpektong retro na hitsura. Ang menu nito ay isang pixel-art na paglubog ng araw sa ibabaw ng isang neon grid, na iginuhit sa mga kulay ng kasalukuyan mong theme, na may box art sa tabi ng bawat laro kapag na-scan mo na ang iyong mga ROM. Magpalit ka ng theme at susunod ang menu sa susunod na simulan mo ang RetroArch.

Para makapagsimula:

1. Ilagay ang iyong mga BIOS file sa `~/Games/bios` at ang iyong mga ROM sa `~/Games/roms`.
2. Ilunsad ang RetroArch sa pamamagitan ng pagpindot sa `Super + Space` at pag-type ng `retro`.
3. I-scan ang `~/Games/roms` directory at handa ka nang maglaro.

Maaari mo ring bigyan ang isang paboritong laro ng sarili nitong entry sa Omarchy menu gamit ang _Install > Gaming > RetroArch Game Launcher_, na nagpapahintulot sa iyong pumili ng isang core at isang ROM, at dumiretso sa laro mula sa `Super + Space`.

![Isang arcade game na tumatakbo sa RetroArch na may CRT filter](images/gaming-retroarch.webp)

## Minecraft

I-install ang Minecraft gamit ang _Install > Gaming > Minecraft_.

Tulad ng Steam, maaaring tumagal nang kaunti pagkatapos mag-log in o magsimula bago lumitaw ang susunod na screen, at hindi ka makakakuha ng anumang feedback habang naghihintay ka.

![Ang Minecraft launcher](images/gaming-minecraft.webp)

## Xbox Cloud Gaming

I-install ang Xbox Cloud Gaming web app gamit ang _Install > Gaming > Xbox Cloud Gaming_. Isa lang itong "web app" para sa serbisyo, pero mabilis itong magsimula at mahusay tumakbo sa 1080p.

Kung saan available ang serbisyo, libre ang streaming ng Fortnite gamit ang isang Microsoft account, at binubuksan ng mga Game Pass plan na may cloud play ang natitirang bahagi ng catalog.

![Ang Xbox Cloud Gaming library](images/gaming-xbox-cloud.webp)

## NVIDIA GeForce NOW

I-install ang cloud-gaming service na [NVIDIA GeForce NOW](https://www.nvidia.com/en-us/geforce-now/) gamit ang _Install > Gaming > NVIDIA GeForce NOW_. Isa pang mahusay na paraan para maglaro ng mga pamagat na hindi available nang native sa Linux.

![Ang NVIDIA GeForce NOW game library](images/gaming-geforce-now.webp)

## Moonlight (Game streaming from a PC)

I-install ang [Moonlight client](https://github.com/moonlight-stream/moonlight-qt) gamit ang _Install > Gaming > Moonlight_, at maaari kang mag-stream ng mga laro mula sa isang Windows PC na nagpapatakbo ng [Sunshine](https://app.lizardbyte.dev/Sunshine/).

Kung parehong naka-wired ang dalawang makina, parang lokal ang pakiramdam ng stream. Itakda ang native resolution, 120Hz, at maximum bitrate, at maaari kang maglaro ng mga larong Windows-only tulad ng Valorant o Call of Duty mula sa iyong Omarchy desktop.

Maaari mo ring gawing host ang isang Omarchy machine sa pamamagitan ng pagpapatakbo ng `omarchy install service sunshine`, na nag-i-install ng Sunshine at nagbubukas ng mga Moonlight streaming port para sa iyong LAN at Tailscale.

## Gaming Tools

I-install ang MangoHud, Gamescope, at GameMode nang sabay-sabay gamit ang _Install > Gaming > Gaming Tools_. Ginagamit mo ang mga ito mula sa launch options ng isang laro sa Steam o sa ibang launcher:

| Launch option | Ano ang ginagawa nito |
| --- | --- |
| `MANGOHUD=1 %command%` | Nagpapakita ng overlay na may FPS at frame times |
| `gamemoderun %command%` | Nagbibigay ng CPU priority sa laro |
| `gamescope -f -- %command%` | Pinatatakbo ang laro nang full screen sa sarili nitong maliit na compositor, hiwalay sa desktop |

Mag-log out at mag-log in muli pagkatapos mag-install para mailapat ng GameMode ang mga priority boost nito.

## Laptops with two GPUs

Ang ilang gaming laptop, tulad ng ASUS ROG Zephyrus G14, ay may parehong integrated GPU na matipid sa kuryente at isang dedicated na GPU para sa mga laro. Sa mga iyon, may switch ang Omarchy menu sa ilalim ng _Trigger > Hardware_ (`Super + Ctrl + H`):

- Ginagamit ng _Switch to iGPU_ ang integrated GPU lamang, at pinapanatiling naka-off ang dedicated. Iyon ang para sa battery life.
- Bumabalik ang _Switch to dGPU_ sa hybrid mode, kung saan available ang dedicated GPU para sa mga laro.

Tanging ang hindi mo kasalukuyang ginagamit ang ipinapakita. Kapag pinili mo ito, hihingin nitong kumpirmahin mo, pagkatapos ay magre-reboot ito, dahil magkakabisa lang ang pagbabago sa isang bagong pagsisimula. Sa unang pagkakataon, ini-install din nito ang `supergfxctl` tool na gumagawa ng paglipat.

Mula sa isang terminal, ginagawa rin ito ng `omarchy device gpu hybrid`. Sa isang makinang may isang GPU, wala talaga ang entry sa menu.

## Xbox Controllers

Gumagana agad ang mga Xbox controller. Ikabit ang isa gamit ang isang USB cable, o i-pair ito sa pamamagitan ng Bluetooth (`Super + Ctrl + B`).

Kung patuloy na kumikislap ang isang wireless controller pagkatapos mag-pair, patakbuhin ang _Install > Gaming > Xbox Controllers_ kung naroon ito, pagkatapos ay kalimutan ang controller at i-pair itong muli. Maaaring kailanganin ding i-pair muli ang ibang mga Bluetooth device.

Kung nag-install ka ng ibang kernel o pinigilan mo ang kernel ng Omarchy na mag-update, nagdaragdag ang _Install > Gaming > Xbox Controllers_ ng Bluetooth support na gumagana lang kapag naka-off ang [Secure Boot](49-security.md#secure-boot). Para lumipat sa signed driver, bumalik ka sa kernel lang ng Omarchy, hayaan itong mag-update, pagkatapos ay patakbuhin ang `omarchy install gaming xbox-controllers`.
