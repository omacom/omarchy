# ක්‍රීඩා

Omarchy යනු _ඵලදායිතාවය_ සඳහා පමණක් නොවේ, එය විනෝදය සඳහා ද වේ, ක්‍රීඩා කිරීමට වඩා විනෝදජනක දෙයක් තවත් කුමක්ද? Windows ක්‍රීඩා Linux මත ධාවනය වීමට ඉඩ සලසන [Proton compatibility layer](https://en.wikipedia.org/wiki/Proton_(software)) එක සම්බන්ධයෙන් Valve සිදු කළ ඇදහිය නොහැකි වැඩකටයුතුවලට ස්තුතිවන්ත වන අතර, දැන් මෙහි ක්‍රීඩා කළ හැකි නවීන ක්‍රීඩා දස දහස් ගණනක් තිබේ. ඔහ්, ඔබ දැන සිටියාද [Steam Deck](https://store.steampowered.com/steamdeck/) එක ඇත්ත වශයෙන්ම Arch ධාවනය කරන බව?

සෑම ක්‍රීඩා ස්ථාපකයක්ම Omarchy මෙනුවේ (`Super + Space`) _Install > Gaming_ යටතේ පිහිටා ඇති අතර, _Remove > Gaming_ ඒවායින් ඕනෑම එකක් අවලංගු කරයි. ස්ථාපනය කළ පසු, ඔබ වෙනත් ඕනෑම app එකක් මෙන් එහි එහි නම ලිවීමෙන් එක් එක් ඒවා ආරම්භ කරයි.

| ස්ථාපකය | එය කුමක් සඳහාද | යන්ත්‍ර |
| --- | --- | --- |
| [Steam](#steam) | Proton හරහා ධාවනය වන Windows ක්‍රීඩා සහිත ඔබේ Steam පුස්තකාලය | සියල්ලම |
| [Epic Games](#epic-games) | Fortnite ඇතුළුව Epic Games Launcher එක | x86 පමණි |
| [Battle.net](#battlenet) | Diablo, Starcraft, World of Warcraft | x86 පමණි |
| [Lutris](#lutris-windows-games) | EA සහ Ubisoft Connect වැනි ගබඩාවලින් Windows ක්‍රීඩා | x86 පමණි |
| [Heroic Launcher](#heroic-launcher) | GOG, Amazon Prime Gaming, සහ ඔබේ Epic පුස්තකාලය | x86 පමණි |
| [RetroArch](#retroarch) | සම්භාව්‍ය පද්ධතිවල අනුකරණය | සියල්ලම |
| [Minecraft](#minecraft) | Minecraft | x86 පමණි |
| [Xbox Cloud Gaming](#xbox-cloud-gaming) | Microsoft වෙතින් වලාකුළු ප්‍රවාහය | සියල්ලම |
| [NVIDIA GeForce NOW](#nvidia-geforce-now) | NVIDIA වෙතින් වලාකුළු ප්‍රවාහය | x86 පමණි |
| [Moonlight](#moonlight-game-streaming-from-a-pc) | ඔබේම ක්‍රීඩා PC එකෙන් ප්‍රවාහය කිරීම | සියල්ලම |
| [Gaming Tools](#gaming-tools) | MangoHud, Gamescope, සහ GameMode | සියල්ලම |
| [Xbox Controllers](#xbox-controllers) | යුගල නොවන රැහැන් රහිත පාලක සඳහා විසඳුමක් | සියල්ලම |

ක්‍රීඩාවකට අවධානය යොමු වී ඇති අතරතුර, මූසික කර්සරය මග හරියි: තත්පර කිහිපයක් නිශ්චලව සිටීමෙන් පසු එය සැඟවෙන අතර, ඔබ මූසිකය චලනය කරන විට නැවත පැමිණේ. ඔබ පාලකයකින් ක්‍රීඩා කරන විට පහසුය.

## Steam

_Install > Gaming > Steam_ සමඟ [Steam](https://store.steampowered.com/) ස්ථාපනය කරන්න.

Steam ආරම්භ වීමට තත්පර 10-20 ක් ගත විය හැකි බව සලකන්න, එය පූරණය වන බවට කිසිදු දෘශ්‍ය ප්‍රතිපෝෂණයක් ලබා නොදෙනු ඇත.

![Omarchy මත ධාවනය වන Steam ගබඩාව](images/gaming-steam.webp)

## Epic Games

_Install > Gaming > Epic Games_ සමඟ [Epic Games Launcher](https://launcher.epicgames.com/) ස්ථාපනය කරන්න.

### Fortnite

Secure Boot සකසා ඇති Intel සහ AMD PC වල Epicගේ Linux beta එක තුළ Fortnite Omarchy මත ධාවනය වේ:

1. [Secure Boot](49-security.md#secure-boot) සකසන්න.
2. Epic Games Launcher එක ස්ථාපනය කර, පුරනය වී, Fortnite ස්ථාපනය කරන්න.
3. Fortnite ආරම්භ කර ඕනෑම Easy Anti-Cheat විමසුම් අනුගමනය කරන්න.

තරඟාවලි තවමත් Linux beta එකේ නොමැත. [Epicගේ Linux beta නිතර අසන ප්‍රශ්න](https://onlineservices.epicgames.com/news/eac-linux-v2-brings-fortnite-to-linux-in-beta) බලන්න.

## Battle.net

_Install > Gaming > Battle.net_ සමඟ [Battle.net](https://eu.shop.battle.net/en-us) ස්ථාපනය කරන්න. මෙය ඔබට Diablo, Starcraft, සහ World of Warcraft වැනි මාතෘකා GE-Proton (Proton හි ප්‍රජා ගොඩනැගීමක්) යටතේ ධාවනය වන ස්වාධීන ස්ථාපනයක් ලෙස ලබා දෙයි, එබැවින් Steam, Lutris, හෝ Heroic අවශ්‍ය නැත.

![Battle.net හරහා ධාවනය වන StarCraft](images/gaming-starcraft.webp)

## Lutris (Windows games)

_Install > Gaming > Lutris_ සමඟ [Lutris](https://lutris.net/) ස්ථාපනය කරන්න. මෙහි තමන්ගේම ස්ථාපකයක් නොමැති EA සහ Ubisoft Connect වැනි ගබඩාවලින් Windows ක්‍රීඩා ක්‍රීඩා කිරීමට ඇති මාර්ගය Lutris වේ.

ස්ථාපනය ටිකක් අපහසු වන අතර සමහර අවස්ථාවල කිසිවක් සිදු නොවන බව පෙනේ. ඉවසීමෙන් සිටින්න, එය පසුබිමේ ක්‍රියා කරයි.

## Heroic Launcher

_Install > Gaming > Heroic Launcher_ සමඟ [Heroic Launcher](https://heroicgameslauncher.com/) ස්ථාපනය කරන්න. Heroic යනු GOG සහ Amazon Prime Gaming වෙතින් ක්‍රීඩා සඳහා විවෘත මූලාශ්‍ර දියත් කරන්නෙකු වන අතර, එයට ඔබේ Epic Games පුස්තකාලයද ධාවනය කළ හැකිය.

Lutris මෙන්ම, ක්‍රීඩා ස්ථාපනය කරන අතරතුර එය මන්දගාමී සහ අපහසු බවක් දැනෙන්නට පුළුවන. එයට කාලය දෙන්න.

## RetroArch

_Install > Gaming > RetroArch_ සමඟ [RetroArch](https://www.retroarch.com/) ස්ථාපනය කරන්න. එය libretro cores සම්පූර්ණ කට්ටලයම (අනුකරණ යන්ත්‍රම) සමඟ එන බැවින්, සියලුම සම්භාව්‍ය පද්ධති ආවරණය වේ.

RetroArch එම පරිපූර්ණ අතීත පෙනුම සඳහා අලංකාර CRT Royale shader එක සමඟ සම්පූර්ණයෙන්ම පෙර වින්‍යාස කර ඇත. එහි මෙනුව ඔබේ වත්මන් තේමාවේ වර්ණවලින් ඇඳ ඇති, neon grid එකක් මත pixel-art හිරු බැස යෑමක් වන අතර, ඔබ ඔබේ ROMs පරිලෝකනය කළ පසු එක් එක් ක්‍රීඩාව අසල box art ද ඇත. තේමාවන් මාරු කරන්න, ඔබ ඊළඟ වතාවේ RetroArch ආරම්භ කරන විට මෙනුව එය අනුගමනය කරයි.

ආරම්භ කිරීමට:

1. ඔබේ BIOS ගොනු `~/Games/bios` වෙතද ඔබේ ROMs `~/Games/roms` වෙතද දමන්න.
2. `Super + Space` එබීමෙන් සහ `retro` ලිවීමෙන් RetroArch දියත් කරන්න.
3. `~/Games/roms` නාමාවලිය පරිලෝකනය කරන්න, ඔබ ක්‍රීඩා කිරීමට සූදානම්ය.

_Install > Gaming > RetroArch Game Launcher_ සමඟ ඔබේ ප්‍රියතම ක්‍රීඩාවකට Omarchy මෙනුවේ එයටම ආවේණික ප්‍රවේශයක් ලබා දිය හැකි අතර, එය ඔබට core එකක් සහ ROM එකක් තෝරා ගැනීමට සහ `Super + Space` වෙතින් කෙළින්ම ක්‍රීඩාවට පිවිසීමට ඉඩ සලසයි.

![CRT පෙරහනක් සහිත RetroArch හි ධාවනය වන ආකේඩ් ක්‍රීඩාවක්](images/gaming-retroarch.webp)

## Minecraft

_Install > Gaming > Minecraft_ සමඟ Minecraft ස්ථාපනය කරන්න.

Steam මෙන්ම, පුරනය වීමෙන් හෝ ආරම්භ කිරීමෙන් පසු ඊළඟ තිරය දිස්වීමට ටික වේලාවක් ගත විය හැකි අතර, ඔබ බලා සිටින අතරතුර ඔබට කිසිදු ප්‍රතිපෝෂණයක් නොලැබෙනු ඇත.

![Minecraft දියත් කරන්නා](images/gaming-minecraft.webp)

## Xbox Cloud Gaming

_Install > Gaming > Xbox Cloud Gaming_ සමඟ Xbox Cloud Gaming web app එක ස්ථාපනය කරන්න. එය සේවාව සඳහා "හුදෙක්" web app එකක් වුවද, එය ආරම්භ කිරීමට ඉක්මන් වන අතර 1080p හි විශිෂ්ට ලෙස ධාවනය වේ.

සේවාව ලබා ගත හැකි තැන්වල, Microsoft ගිණුමක් සමඟ Fortnite නොමිලේ ප්‍රවාහය කරන අතර, cloud play සහිත Game Pass සැලසුම් ඉතිරි නාමාවලිය විවෘත කරයි.

![Xbox Cloud Gaming පුස්තකාලය](images/gaming-xbox-cloud.webp)

## NVIDIA GeForce NOW

_Install > Gaming > NVIDIA GeForce NOW_ සමඟ වලාකුළු-ක්‍රීඩා සේවාව [NVIDIA GeForce NOW](https://www.nvidia.com/en-us/geforce-now/) ස්ථාපනය කරන්න. Linux මත ස්වදේශීයව ලබා ගත නොහැකි මාතෘකා ක්‍රීඩා කිරීමට තවත් විශිෂ්ට මාර්ගයක්.

![NVIDIA GeForce NOW ක්‍රීඩා පුස්තකාලය](images/gaming-geforce-now.webp)

## Moonlight (Game streaming from a PC)

_Install > Gaming > Moonlight_ සමඟ [Moonlight client](https://github.com/moonlight-stream/moonlight-qt) ස්ථාපනය කරන්න, ඔබට [Sunshine](https://app.lizardbyte.dev/Sunshine/) ධාවනය වන Windows PC එකකින් ක්‍රීඩා ප්‍රවාහය කළ හැකිය.

යන්ත්‍ර දෙකම රැහැන්ගත නම්, ප්‍රවාහය දේශීය ලෙස දැනේ. ස්වදේශීය විභේදනය, 120Hz, සහ උපරිම bitrate සකසන්න, ඔබට ඔබේ Omarchy desktop එකෙන් Valorant හෝ Call of Duty වැනි Windows-පමණක් ක්‍රීඩා ක්‍රීඩා කළ හැකිය.

`omarchy install service sunshine` ධාවනය කිරීමෙන් Omarchy යන්ත්‍රයක් සත්කාරකයක් බවට පත් කළ හැකි අතර, එය Sunshine ස්ථාපනය කර ඔබේ LAN සහ Tailscale සඳහා Moonlight ප්‍රවාහ ද්වාර විවෘත කරයි.

## Gaming Tools

_Install > Gaming > Gaming Tools_ සමඟ MangoHud, Gamescope, සහ GameMode එකවර ස්ථාපනය කරන්න. ඔබ ඒවා Steam හෝ වෙනත් දියත් කරන්නෙකු තුළ ක්‍රීඩාවක දියත් කිරීමේ විකල්පවලින් භාවිතා කරයි:

| දියත් කිරීමේ විකල්පය | එය කරන දේ |
| --- | --- |
| `MANGOHUD=1 %command%` | FPS සහ frame times සහිත ආවරණයක් පෙන්වයි |
| `gamemoderun %command%` | ක්‍රීඩාවට CPU ප්‍රමුඛතාවය ලබා දෙයි |
| `gamescope -f -- %command%` | desktop එකෙන් හුදකලා වූ එයටම විශේෂ වූ කුඩා compositor එකක ක්‍රීඩාව සම්පූර්ණ තිරයෙන් ධාවනය කරයි |

GameMode හට එහි ප්‍රමුඛතා වර්ධනයන් යෙදිය හැකි වන පරිදි ස්ථාපනය කිරීමෙන් පසු ඉවත් වී නැවත පුරනය වන්න.

## Laptops with two GPUs

ASUS ROG Zephyrus G14 වැනි සමහර ක්‍රීඩා ලැප්ටොප් වල බලය ඉතිරි කරන ඒකාබද්ධ GPU එකක් සහ ක්‍රීඩා සඳහා කැප වූ එකක් යන දෙකම ඇත. ඒවායේ, Omarchy මෙනුවේ _Trigger > Hardware_ (`Super + Ctrl + H`) යටතේ ස්විචයක් ඇත:

- _Switch to iGPU_ ඒකාබද්ධ GPU එක පමණක් භාවිතා කරන අතර, කැප වූ එක අක්‍රියව තබයි. එය බැටරි ආයු කාලය සඳහා වන එකයි.
- _Switch to dGPU_ කැප වූ GPU එක ක්‍රීඩා සඳහා ලබා ගත හැකි දෙමුහුන් මාදිලියට නැවත යයි.

ඔබ දැනට නොමැති එක පමණක් පෙන්වනු ලැබේ. එය තෝරා ගැනීමෙන් ඔබෙන් තහවුරු කරන ලෙස අසනු ලැබේ, පසුව නැවත ආරම්භ වනු ලැබේ, මන්ද වෙනස ක්‍රියාත්මක වන්නේ අලුත් ආරම්භයකදී පමණි. පළමු වරට, එය මාරු කිරීම සිදු කරන `supergfxctl` මෙවලමද ස්ථාපනය කරයි.

ටර්මිනලයකින්, `omarchy device gpu hybrid` එකම දෙය කරයි. එක් GPU එකක් ඇති යන්ත්‍රයක, ප්‍රවේශය මෙනුවේ කොහෙත්ම නැත.

## Xbox Controllers

Xbox පාලක නිකම්ම ක්‍රියා කරයි. USB කේබලයකින් එකක් සම්බන්ධ කරන්න, හෝ Bluetooth (`Super + Ctrl + B`) හරහා එය යුගල කරන්න.

රැහැන් රහිත පාලකයක් යුගල කිරීමෙන් පසු දිගටම දැල්වෙමින් පවතී නම්, එය තිබේ නම් _Install > Gaming > Xbox Controllers_ ධාවනය කරන්න, පසුව පාලකය අමතක කර එය නැවත යුගල කරන්න. වෙනත් Bluetooth උපාංගද නැවත යුගල කිරීමට අවශ්‍ය විය හැකිය.

ඔබ වෙනත් kernel එකක් ස්ථාපනය කර ඇත්නම් හෝ යාවත්කාලීන කිරීම්වලින් Omarchyගේ kernel එක රඳවාගෙන ඇත්නම්, _Install > Gaming > Xbox Controllers_ [Secure Boot](49-security.md#secure-boot) අක්‍රිය විට පමණක් ක්‍රියා කරන Bluetooth සහාය එක් කරයි. අත්සන් කළ ධාවකය වෙත මාරු වීමට, Omarchyගේ kernel එකට පමණක් ආපසු ගොස්, එය යාවත්කාලීන වීමට ඉඩ දී, පසුව `omarchy install gaming xbox-controllers` ධාවනය කරන්න.
