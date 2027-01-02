# ක්‍රීඩා

Omarchy යනු _pRoDUcTiVItY_ සඳහා පමණක්ම නොවේ, එය විනෝදය සඳහාත් වේ, ක්‍රීඩා කරනවා තරම් විනෝදයක් වෙන මොනවා තිබේ ද? Windows ක්‍රීඩා Linux මත ධාවනය කිරීමට ඉඩ දෙන [Proton compatibility layer](https://en.wikipedia.org/wiki/Proton_(software)) එක මත Valve කළ ඇදහිය නොහැකි තරම් විශිෂ්ට වැඩකොටසට ස්තුතිවන්ත වන්නට, දැන් මෙහි ක්‍රීඩා කළ හැකි නවීන ක්‍රීඩා දස දහස් ගණනක් තිබේ. අහ්, ඒ වගේම [Steam Deck](https://store.steampowered.com/steamdeck/) එක ඇත්තටම ධාවනය වෙන්නේ Arch මත බව ඔබ දැන සිටියා ද!

සෑම ක්‍රීඩා ස්ථාපකයක්ම Omarchy මෙනුවේ (`Super + Space`) _Install > Gaming_ යටතේ තිබෙන අතර, _Remove > Gaming_ මඟින් ඒවායින් ඕනෑම එකක් ඉවත් කරයි. ස්ථාපනය කළ පසු, වෙනත් ඕනෑම app එකක් මෙන්ම, එහි නම ටයිප් කිරීමෙන් ඔබ ඒ සෑම එකක්ම ආරම්භ කරයි.

| Installer | What it's for | Machines |
| --- | --- | --- |
| [Steam](#steam) | Proton හරහා Windows ක්‍රීඩා ධාවනය වන, ඔබේ Steam පුස්තකාලය | සියල්ල |
| [Epic Games](#epic-games) | Fortnite ඇතුළුව Epic Games Launcher එක | x86 පමණි |
| [Battle.net](#battlenet) | Diablo, Starcraft, World of Warcraft | x86 පමණි |
| [Lutris](#lutris-windows-games) | EA සහ Ubisoft Connect වැනි stores වලින් Windows ක්‍රීඩා | x86 පමණි |
| [Heroic Launcher](#heroic-launcher) | GOG, Amazon Prime Gaming, සහ ඔබේ Epic පුස්තකාලය | x86 පමණි |
| [RetroArch](#retroarch) | සම්භාව්‍ය systems අනුකරණය කිරීම | සියල්ල |
| [Minecraft](#minecraft) | Minecraft | x86 පමණි |
| [Xbox Cloud Gaming](#xbox-cloud-gaming) | Microsoft වෙතින් cloud streaming | සියල්ල |
| [NVIDIA GeForce NOW](#nvidia-geforce-now) | NVIDIA වෙතින් cloud streaming | x86 පමණි |
| [Moonlight](#moonlight-game-streaming-from-a-pc) | ඔබේම gaming PC එකෙන් streaming කිරීම | සියල්ල |
| [Xbox Controllers](#xbox-controllers) | යුගල නොවන wireless controllers සඳහා නිවැරදි කිරීමක් | සියල්ල |

ක්‍රීඩාවකට focus එක තිබෙන අතරතුර, mouse cursor එක පසෙකට වෙයි: එය තත්පර කිහිපයක් නිශ්චලව සිටීමෙන් පසු සැඟවී යන අතර, ඔබ mouse එක චලනය කළ විට නැවත පැමිණෙයි. ඔබ controller එකකින් ක්‍රීඩා කරන විට එය පහසුයි.

## Steam

_Install > Gaming > Steam_ සමඟ [Steam](https://store.steampowered.com/) ස්ථාපනය කරන්න.

Steam ආරම්භ වීමට තත්පර 10-20 ක් ගත විය හැකි බව සලකන්න, එය පැටවෙන බවට කිසිදු දෘශ්‍ය ප්‍රතිපෝෂණයක් එය ලබා නොදෙයි.

![Omarchy මත ධාවනය වන Steam store එක](images/gaming-steam.webp)

## Epic Games

_Install > Gaming > Epic Games_ සමඟ [Epic Games Launcher](https://launcher.epicgames.com/) එක ස්ථාපනය කරන්න.

### Fortnite

Secure Boot සකසා ඇති Intel සහ AMD PC මත, Epic හි Linux beta එක තුළ Fortnite Omarchy මත ධාවනය වේ:

1. [Secure Boot](49-security.md#secure-boot) සකසන්න.
2. Epic Games Launcher එක ස්ථාපනය කර, පුරනය වී, Fortnite ස්ථාපනය කරන්න.
3. Fortnite ආරම්භ කර ඕනෑම Easy Anti-Cheat උපදෙස් අනුගමනය කරන්න.

Linux beta එක තුළ තරඟාවලි තවම ලබා ගත නොහැක. [Epic's Linux beta FAQ](https://onlineservices.epicgames.com/news/eac-linux-v2-brings-fortnite-to-linux-in-beta) බලන්න.

## Battle.net

_Install > Gaming > Battle.net_ සමඟ [Battle.net](https://eu.shop.battle.net/en-us) ස්ථාපනය කරන්න. මෙය ඔබට Diablo, Starcraft, සහ World of Warcraft වැනි මාතෘකා GE-Proton (Proton හි ප්‍රජා build එකක්) යටතේ ධාවනය වන standalone install එකක් ලෙස ලබා දෙන බැවින්, Steam, Lutris, හෝ Heroic අවශ්‍ය නොවේ.

![Battle.net හරහා ධාවනය වන StarCraft](images/gaming-starcraft.webp)

## Lutris (Windows games)

_Install > Gaming > Lutris_ සමඟ [Lutris](https://lutris.net/) ස්ථාපනය කරන්න. මෙහි තමන්ගේම ස්ථාපකයක් නොමැති EA සහ Ubisoft Connect වැනි stores වලින් Windows ක්‍රීඩා ක්‍රීඩා කිරීමට ඇති මාර්ගය Lutris වේ.

ස්ථාපනය තරමක් අවුල් සහගත වන අතර ඇතැම් අවස්ථාවල කිසිවක් සිදු නොවන බවක් පෙනෙයි. ඉවසීමෙන් සිටින්න, එය පසුබිමේ වැඩ කරමින් සිටී.

## Heroic Launcher

_Install > Gaming > Heroic Launcher_ සමඟ [Heroic Launcher](https://heroicgameslauncher.com/) එක ස්ථාපනය කරන්න. Heroic යනු GOG සහ Amazon Prime Gaming වෙතින් ක්‍රීඩා සඳහා වූ open-source launcher එකක් වන අතර, එයට ඔබේ Epic Games පුස්තකාලයද ධාවනය කළ හැක.

Lutris මෙන්ම, ක්‍රීඩා ස්ථාපනය කරන අතරතුර එය මන්දගාමී සහ අවුල් සහගත බවක් දැනෙන්නට පුළුවන. එයට කාලය දෙන්න.

## RetroArch

_Install > Gaming > RetroArch_ සමඟ [RetroArch](https://www.retroarch.com/) ස්ථාපනය කරන්න. එය libretro cores (emulators ම) සම්පූර්ණ කට්ටලය සමඟ එන බැවින්, සියලුම සම්භාව්‍ය systems ආවරණය වේ.

ඒ පරිපූර්ණ retro පෙනුම සඳහා වන අලංකාර CRT Royale shader එක සමඟ RetroArch සම්පූර්ණයෙන්ම පූර්ව වින්‍යාස කර ඇත. ඔබ ඔබේ ROMs scan කළ පසු එක් එක් ක්‍රීඩාව අසල box art සමඟ, එහි මෙනුව ඔබේ වත්මන් theme එකේ වර්ණවලින් ඇඳි neon grid එකක් මත pixel-art හිරු බැසීමකි. Themes මාරු කරන්න, ඊළඟ වතාවේ ඔබ RetroArch ආරම්භ කරන විට මෙනුව එය අනුගමනය කරයි.

ආරම්භ කිරීමට:

1. ඔබේ BIOS ගොනු `~/Games/bios` වෙතද ඔබේ ROMs `~/Games/roms` වෙතද දමන්න.
2. `Super + Space` එබීමෙන් සහ `retro` ටයිප් කිරීමෙන් RetroArch දියත් කරන්න.
3. `~/Games/roms` directory එක scan කරන්න, එවිට ඔබ ක්‍රීඩා කිරීමට සූදානම්ය.

_Install > Gaming > RetroArch Game Launcher_ සමඟ ඔබට ප්‍රියතම ක්‍රීඩාවකට Omarchy මෙනුවේ තමන්ගේම ප්‍රවේශයක්ද ලබා දිය හැකි අතර, එය core එකක් සහ ROM එකක් තෝරා ගැනීමට ඉඩ දෙන අතර, `Super + Space` වෙතින් කෙළින්ම ක්‍රීඩාවට පිවිසීමට ඉඩ සලසයි.

![CRT filter එකක් සමඟ RetroArch තුළ ධාවනය වන arcade ක්‍රීඩාවක්](images/gaming-retroarch.webp)

## Minecraft

_Install > Gaming > Minecraft_ සමඟ Minecraft ස්ථාපනය කරන්න.

Steam මෙන්ම, පුරනය වීමෙන් හෝ ආරම්භ කිරීමෙන් පසු ඊළඟ තිරය දිස් වීමට යම් කාලයක් ගත විය හැකි අතර, ඔබ බලා සිටින අතරතුර ඔබට කිසිදු ප්‍රතිපෝෂණයක් නොලැබෙයි.

![Minecraft launcher එක](images/gaming-minecraft.webp)

## Xbox Cloud Gaming

_Install > Gaming > Xbox Cloud Gaming_ සමඟ Xbox Cloud Gaming web app එක ස්ථාපනය කරන්න. එය සේවාව සඳහා වූ "just" web app එකක් වන නමුත්, එය ඉක්මනින් ආරම්භ වන අතර 1080p හි විශිෂ්ට ලෙස ධාවනය වේ.

සේවාව ලබා ගත හැකි ස්ථානවල, Microsoft ගිණුමක් සමඟ Fortnite නොමිලේ stream වන අතර, cloud play සහිත Game Pass සැලසුම් මඟින් නාමාවලියේ ඉතිරි කොටස විවෘත වේ.

![Xbox Cloud Gaming පුස්තකාලය](images/gaming-xbox-cloud.webp)

## NVIDIA GeForce NOW

_Install > Gaming > NVIDIA GeForce NOW_ සමඟ cloud-gaming සේවාව [NVIDIA GeForce NOW](https://www.nvidia.com/en-us/geforce-now/) ස්ථාපනය කරන්න. Linux මත ස්වදේශීයව ලබා ගත නොහැකි මාතෘකා ක්‍රීඩා කිරීමට ඇති තවත් විශිෂ්ට ක්‍රමයකි.

![NVIDIA GeForce NOW ක්‍රීඩා පුස්තකාලය](images/gaming-geforce-now.webp)

## Moonlight (Game streaming from a PC)

_Install > Gaming > Moonlight_ සමඟ [Moonlight client](https://github.com/moonlight-stream/moonlight-qt) එක ස්ථාපනය කරන්න, එවිට ඔබට [Sunshine](https://app.lizardbyte.dev/Sunshine/) ධාවනය වන Windows PC එකකින් ක්‍රීඩා stream කළ හැක.

යන්ත්‍ර දෙකම wired නම්, stream එක local බවක් දැනෙයි. Native resolution, 120Hz, සහ උපරිම bitrate සකසන්න, එවිට ඔබට ඔබේ Omarchy desktop එකෙන් Valorant හෝ Call of Duty වැනි Windows-පමණක් ක්‍රීඩා ක්‍රීඩා කළ හැක.

`omarchy install service sunshine` ධාවනය කිරීමෙන් ඔබට Omarchy යන්ත්‍රයක් host එකක් බවටද පත් කළ හැකි අතර, එය Sunshine ස්ථාපනය කර ඔබේ LAN සහ Tailscale සඳහා Moonlight streaming ports විවෘත කරයි.

## Laptops with two GPUs

ASUS ROG Zephyrus G14 වැනි සමහර gaming laptops වල බලය ඉතිරි කරන integrated GPU එකක් සහ ක්‍රීඩා සඳහා වූ dedicated එකක් යන දෙකම ඇත. ඒවායේ, Omarchy මෙනුවේ _Trigger > Hardware_ (`Super + Ctrl + H`) යටතේ switch එකක් ඇත:

- _Switch to iGPU_ integrated GPU එක පමණක් භාවිතා කරන අතර, dedicated එක off කර තබයි. එය battery ආයු කාලය සඳහා වූ එකයි.
- _Switch to dGPU_ dedicated GPU එක ක්‍රීඩා සඳහා ලබා ගත හැකි hybrid mode එකට නැවත යයි.

ඔබ දැනට නොමැති එක පමණක් පෙන්වයි. එය තේරීමෙන් ඔබෙන් තහවුරු කරන ලෙස අසන අතර, පසුව reboot වේ, මන්ද වෙනස ක්‍රියාත්මක වන්නේ අලුත් ආරම්භයකින් පමණි. පළමු වතාවේ, එය මාරු කිරීම සිදු කරන `supergfxctl` මෙවලමද ස්ථාපනය කරයි.

Terminal එකකින්, `omarchy device gpu hybrid` එයම කරයි. එක් GPU එකක් ඇති යන්ත්‍රයක, ප්‍රවේශය මෙනුවේ කිසිසේත් නැත.

## Xbox Controllers

Xbox controllers හරියටම වැඩ කරයි. USB cable එකකින් එකක් සම්බන්ධ කරන්න, හෝ Bluetooth (`Super + Ctrl + B`) හරහා එය යුගල කරන්න.

යුගල කිරීමෙන් පසු wireless controller එකක් දිගටම දැල්වෙමින් පවතී නම්, එය තිබේ නම් _Install > Gaming > Xbox Controllers_ ධාවනය කරන්න, පසුව controller එක අමතක කර එය නැවත යුගල කරන්න. වෙනත් Bluetooth උපාංගද නැවත යුගල කිරීමට අවශ්‍ය විය හැක.

ඔබ වෙනත් kernel එකක් ස්ථාපනය කර ඇත්නම් හෝ Omarchy හි kernel එක යාවත්කාලීන වලින් රඳවාගෙන ඇත්නම්, _Install > Gaming > Xbox Controllers_ මඟින් [Secure Boot](49-security.md#secure-boot) off විට පමණක් වැඩ කරන Bluetooth සහාය එක් කරයි. Signed driver එකට මාරු වීමට, Omarchy හි kernel එකට පමණක් නැවත ගොස්, එය යාවත්කාලීන වීමට ඉඩ දී, පසුව `omarchy install gaming xbox-controllers` ධාවනය කරන්න.
