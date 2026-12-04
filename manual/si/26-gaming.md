# ක්‍රීඩා

Omarchy යනු _pRoDUcTiVItY_ සඳහාම පමණක් නොවේ, එය විනෝදය සඳහාත් තමයි, ක්‍රීඩා කරනවා තරම් විනෝද දෙයක් තවත් තියෙනවාද? Omarchy සමඟ ක්‍රීඩා විකල්ප රාශියක්ම එනවා — native සහ retro ක්‍රීඩා සඳහා Steam සහ RetroArch, Steam නොවන වෙළඳසැල් සඳහා Epic Games Launcher, Battle.net, Lutris සහ Heroic, PC ප්‍රවාහය සඳහා Moonlight, cloud සඳහා Xbox Cloud Gaming + NVIDIA GeForce NOW, තවද කවදාවත් පරණ නොවන Minecraft එකත්.

Valve විසින් [proton අනුකූලතා ස්ථරය](https://en.wikipedia.org/wiki/Proton_(software)) වෙනුවෙන් කළ ඇදහිය නොහැකි වැඩ වලට ස්තුතිවන්ත වෙන්න, දැන් Linux මත ක්‍රීඩා කළ හැකි නවීන ක්‍රීඩා දස දහස් ගණනක් තියෙනවා. අහෝ, [Steam Deck](https://store.steampowered.com/steamdeck/) එක ඇත්තටම Arch මතමයි ධාවනය වෙන්නේ කියලා ඔබ දැන සිටියාද!

සියලුම ක්‍රීඩා ස්ථාපක Omarchy මෙනුවේ (`Super + Space`) _ස්ථාපනය > ක්‍රීඩා_ යටතේ තියෙනවා. ඔබට කවදා හෝ එකක් ඉවත් කිරීමට අවශ්‍ය නම්, _ඉවත් කරන්න > ක්‍රීඩා_ භාවිතා කරන්න. Epic Games, Minecraft, NVIDIA GeForce NOW, Battle.net, Lutris සහ Heroic ලබා දෙන්නේ x86 යන්ත්‍ර වල පමණයි.

ක්‍රීඩාවක් focus වී ඇති විට, mouse cursor එක ඉවත්ව යනවා: එය තත්පර කිහිපයක් නිශ්චලව සිටීමෙන් පසු සැඟවෙනවා, ඔබ mouse එක චලනය කළ විට නැවත එනවා. ඔබ controller එකකින් ක්‍රීඩා කරන විට ඉතා පහසුයි.

## Steam

Omarchy මෙනුවෙන් (`Super + Space`) _ස්ථාපනය > ක්‍රීඩා > Steam_ තේරීමෙන් [Steam](https://store.steampowered.com/) ස්ථාපනය කරන්න.

ඔබ එය ස්ථාපනය කළ පසු, ඔබට `Super + Space` සමඟ Steam දියත් කිරීමට හැකි වේවි.

Steam ආරම්භ වීමට තත්පර 10-20 ක් ගත විය හැකි බවත්, එය පැටවෙන බවට කිසිදු දෘශ්‍ය ප්‍රතිපෝෂණයක් එය ලබා නොදෙන බවත් සටහන් කර ගන්න.

 ![gaming-steam](images/gaming-steam.webp)

## Epic Games

Omarchy මෙනුවෙන් (`Super + Space`) _ස්ථාපනය > ක්‍රීඩා > Epic Games_ තේරීමෙන් [Epic Games Launcher](https://launcher.epicgames.com/) එක ස්ථාපනය කරන්න.

### Fortnite

Fortnite, Secure Boot සකසා ඇති Intel සහ AMD PC වල, Epic හි Linux beta එක තුළ Omarchy මත ධාවනය වෙනවා:

1. [Secure Boot](48-security.md#secure-boot) සකසන්න.
2. Epic Games Launcher එක ස්ථාපනය කර, sign in වී, Fortnite ස්ථාපනය කරන්න.
3. Fortnite ආරම්භ කර Easy Anti-Cheat උපදෙස් තිබේ නම් ඒවා අනුගමනය කරන්න.

තරඟාවලි තවමත් Linux beta එකේ ලබා ගත නොහැකියි. [Epic හි Linux beta FAQ](https://onlineservices.epicgames.com/news/eac-linux-v2-brings-fortnite-to-linux-in-beta) එක බලන්න.

## RetroArch

Omarchy මෙනුවෙන් (`Super + Space`) _ස්ථාපනය > ක්‍රීඩා > RetroArch_ තේරීමෙන් [RetroArch](https://www.retroarch.com/) ස්ථාපනය කරන්න. එය libretro cores සම්පූර්ණ කට්ටලය සමඟම එන නිසා, සියලුම සම්භාව්‍ය පද්ධති ආවරණය වෙනවා.

RetroArch, ඒ පරිපූර්ණ retro පෙනුම සඳහා සුන්දර CRT Royale shader එක සමඟ සම්පූර්ණයෙන්ම පෙර වින්‍යාස කරලා තියෙන්නේ. එහි මෙනුව ඔබගේ වත්මන් තේමාවේ වර්ණ වලින් අඳින ලද, neon grid එකක් මත pixel-art හිරු බැස යෑමක් වන අතර, ඔබ ඔබගේ ROMs scan කළ පසු සෑම ක්‍රීඩාවක් අසලම box art එකක් ඇත. තේමාවන් මාරු කරන්න, ඔබ ඊළඟ වතාවේ RetroArch ආරම්භ කරන විට මෙනුව එය අනුගමනය කරනු ඇත.

ආරම්භ කිරීමට:

1. ඔබගේ BIOS ගොනු `~/Games/bios` තුළටත්, ඔබගේ ROMs `~/Games/roms` තුළටත් දාන්න.
2. `Super + Space` සමඟ RetroArch දියත් කර `retro` ලෙස ලියන්න.
3. `~/Games/roms` නාමාවලිය scan කරන්න, එවිට ඔබ ක්‍රීඩා කිරීමට සූදානම්.

ඔබට _ස්ථාපනය > ක්‍රීඩා > RetroArch Game Launcher_ සමඟ ප්‍රියතම ක්‍රීඩාවකට app launcher එකේ තමන්ගේම ප්‍රවේශයක් ලබා දිය හැකි අතර, එමඟින් ඔබට core එකක් සහ ROM එකක් තෝරා, `Super + Space` වෙතින් කෙලින්ම ක්‍රීඩාවට පිවිසිය හැකිය.

 ![gaming-retroarch](images/gaming-retroarch.webp)

## Xbox Cloud Gaming

Omarchy මෙනුවෙන් (`Super + Space`) _ස්ථාපනය > ක්‍රීඩා > Xbox Cloud Gaming_ තේරීමෙන් Xbox Cloud Gaming web app එක ස්ථාපනය කරන්න. එය සේවාව සඳහා වූ "හුදෙක්" web app එකක් වුවත්, එය ආරම්භ කිරීමට ඉක්මන් වන අතර 1080p හි විශිෂ්ට ලෙස ධාවනය වෙනවා.

සේවාව ලබා ගත හැකි තැන්වල, Microsoft ගිණුමක් සමඟ Fortnite නොමිලේ stream කළ හැකි අතර, cloud play සහිත Game Pass සැලසුම් මගින් ඉතිරි නාමාවලිය විවෘත වෙනවා.

 ![gaming-xbox-cloud](images/gaming-xbox-cloud.webp)

## NVIDIA GeForce Now

Omarchy මෙනුවෙන් (`Super + Space`) _ස්ථාපනය > ක්‍රීඩා > NVIDIA GeForce NOW_ තේරීමෙන් cloud-gaming සේවාව [NVIDIA GeForce NOW](https://www.nvidia.com/en-us/geforce-now/) ස්ථාපනය කරන්න. Linux මත native ලෙස ලබා ගත නොහැකි මාතෘකා ක්‍රීඩා කිරීමට ඇති තවත් විශිෂ්ට ක්‍රමයක්.

 ![gaming-geforce-now](images/gaming-geforce-now.webp)

## Minecraft

Omarchy මෙනුවෙන් (`Super + Space`) _ස්ථාපනය > ක්‍රීඩා > Minecraft_ තේරීමෙන් Minecraft ස්ථාපනය කරන්න.

Steam මෙන්ම, log in වීමෙන් හෝ ආරම්භ කිරීමෙන් පසු ඊළඟ තිරය දිස් වීමට යම් වේලාවක් ගත විය හැකි බවත්, ඔබ බලා සිටින අතරතුර ඔබට කිසිදු ප්‍රතිපෝෂණයක් නොලැබෙන බවත් සටහන් කර ගන්න.

 ![gaming-minecraft](images/gaming-minecraft.webp)

## Xbox Controllers

Xbox controllers නිකම්ම වැඩ කරනවා. USB cable එකකින් එකක් සම්බන්ධ කරන්න, නැතහොත් Bluetooth හරහා (`Super + Ctrl + B`) එය pair කරන්න.

Pair කිරීමෙන් පසු wireless controller එකක් දැල්වෙමින් තිබේ නම්, එය තිබේ නම් Omarchy මෙනුවෙන් (`Super + Space`) _ස්ථාපනය > ක්‍රීඩා > Xbox Controllers_ ධාවනය කරන්න, ඉන්පසු controller එක forget කර නැවත එය pair කරන්න. වෙනත් Bluetooth උපාංගද නැවත pair කිරීමට අවශ්‍ය විය හැකියි.

ඔබ වෙනත් kernel එකක් ස්ථාපනය කර ඇත්නම් හෝ Omarchy හි kernel එක යාවත්කාලීන වලින් වළක්වා ඇත්නම්, _ස්ථාපනය > ක්‍රීඩා > Xbox Controllers_ මගින් Secure Boot අක්‍රිය කර භාවිතය සඳහා Bluetooth සහාය එක් කරනවා. Signed driver එකට මාරු වීමට, Omarchy හි kernel එකට පමණක් ආපසු ගොස්, එය යාවත්කාලීන වීමට ඉඩ දී, ඉන්පසු `omarchy install gaming xbox-controllers` ධාවනය කරන්න.

## Gaming Tools

Omarchy මෙනුවෙන් (`Super + Space`) _ස්ථාපනය > ක්‍රීඩා > Gaming Tools_ තේරීමෙන් MangoHud, Gamescope සහ GameMode එකවර ස්ථාපනය කරන්න. Steam හෝ වෙනත් launcher එකක ක්‍රීඩාවක launch options වලින් ඒවා භාවිතා කරන්න: `MANGOHUD=1 %command%` මගින් FPS සහ frame times සහිත overlay එකක් පෙන්වනවා, `gamemoderun %command%` මගින් ක්‍රීඩාවට CPU ප්‍රමුඛතාවය ලබා දෙනවා, සහ `gamescope -f -- %command%` මගින් එය එහිම micro-compositor එක තුළ ධාවනය කරනවා. GameMode හට එහි ප්‍රමුඛතා වර්ධනයන් යෙදිය හැකි වන පරිදි ස්ථාපනය කිරීමෙන් පසු log out වී නැවත log in වන්න.

## Moonlight (Game streaming from a PC)

Omarchy මෙනුවෙන් (`Super + Space`) _ස්ථාපනය > ක්‍රීඩා > Moonlight_ තේරීමෙන් [Moonlight client](https://github.com/moonlight-stream/moonlight-qt) එක ස්ථාපනය කරන්න, එවිට ඔබට [Sunshine](https://app.lizardbyte.dev/Sunshine/) ධාවනය වන Windows PC එකකින් ක්‍රීඩා stream කළ හැකියි.

යන්ත්‍ර දෙකම wired නම්, stream එක local එකක් මෙන් දැනෙනවා. Native resolution, 120Hz සහ උපරිම bitrate සකසන්න, එවිට ඔබට ඔබගේ Omarchy desktop එකෙන් Valorant හෝ Call of Duty වැනි Windows-පමණක් ක්‍රීඩා ක්‍රීඩා කළ හැකියි.

`omarchy install service sunshine` ධාවනය කිරීමෙන් ඔබට Omarchy යන්ත්‍රයක් host එකක් බවට පත් කළ හැකි අතර, එය Sunshine ස්ථාපනය කර ඔබගේ LAN සහ Tailscale සඳහා Moonlight streaming ports විවෘත කරනවා.

## Battle.net

Omarchy මෙනුවෙන් (`Super + Space`) _ස්ථාපනය > ක්‍රීඩා > Battle.net_ තේරීමෙන් [Battle.net](https://eu.shop.battle.net/en-us) ස්ථාපනය කරන්න. මෙය ඔබට Diablo, Starcraft සහ World of Warcraft වැනි මාතෘකා GE-Proton යටතේ ධාවනය වන standalone ස්ථාපනයක් ලෙස ලබා දෙනවා — Steam, Lutris හෝ Heroic අවශ්‍ය නැහැ.

 ![gaming-starcraft](images/gaming-starcraft.webp)

## Lutris (Windows games)

Omarchy මෙනුවෙන් (`Super + Space`) _ස්ථාපනය > ක්‍රීඩා > Lutris_ තේරීමෙන් [Lutris](https://lutris.net/) ස්ථාපනය කරන්න. ඉහත තමන්ගේම ස්ථාපකයක් නොමැති EA සහ Ubisoft Connect වැනි වෙළඳසැල් වලින් Windows ක්‍රීඩා ක්‍රීඩා කිරීමට ඇති ක්‍රමය Lutris තමයි.

ස්ථාපනය තරමක් අවුල් සහගත වන අතර ඇතැම් විට කිසිවක් සිදු නොවන බවක් පෙනෙනවා — ඉවසීමෙන් සිටින්න, එය පසුබිමේ වැඩ කරමින් සිටිනවා.

## Heroic Launcher

Omarchy මෙනුවෙන් (`Super + Space`) _ස්ථාපනය > ක්‍රීඩා > Heroic Launcher_ තේරීමෙන් [Heroic Launcher](https://heroicgameslauncher.com/) එක ස්ථාපනය කරන්න. Heroic යනු GOG සහ Amazon Prime Gaming වෙතින් ක්‍රීඩා සඳහා වූ open-source launcher එකක් වන අතර, එයට ඔබගේ Epic Games පුස්තකාලයද ධාවනය කළ හැකියි.

Lutris මෙන්ම, ක්‍රීඩා ස්ථාපනය කරන අතරතුර එය මන්දගාමී සහ අවුල් සහගත බවක් දැනෙන්න පුළුවන්. එයට වේලාව දෙන්න.
