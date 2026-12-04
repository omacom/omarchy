# ක්‍රීඩා

Omarchy යනු _pRoDUcTiVItY_ සඳහා පමණක්ම නොවේ, එය විනෝද වීමට ද වේ, ක්‍රීඩා කරනවාට වඩා විනෝද මොකක්ද? Omarchy සමඟ ක්‍රීඩා විකල්ප සමුදායක්ම එනවා — native සහ retro ක්‍රීඩා සඳහා Steam සහ RetroArch, Steam නොවන stores සඳහා Epic Games Launcher, Battle.net, Lutris, සහ Heroic, PC streaming සඳහා Moonlight, cloud සඳහා Xbox Cloud Gaming + NVIDIA GeForce NOW, තවද සදාකාලික Minecraft ද ඒ අතර වේ.

Valve විසින් [proton compatibility layer](https://en.wikipedia.org/wiki/Proton_(software)) එක මත කර ඇති ඇදහිය නොහැකි වැඩවලට ස්තූතියි, දැන් Linux මත ක්‍රීඩා කළ හැකි නවීන ක්‍රීඩා දසදහස් ගණනක් තිබේ. අනික, [Steam Deck](https://store.steampowered.com/steamdeck/) එක ඇත්තටම Arch ධාවනය කරන බව ඔබ දැන සිටියාද!

සියලුම ක්‍රීඩා ස්ථාපක Omarchy මෙනුවේ (`Super + Space`) _Install > Gaming_ යටතේ තිබේ. ඔබට කවදා හෝ එකක් ඉවත් කිරීමට අවශ්‍ය නම්, _Remove > Gaming_ භාවිතා කරන්න. Epic Games, Minecraft, NVIDIA GeForce NOW, Battle.net, Lutris, සහ Heroic ලබා දෙන්නේ x86 යන්ත්‍රවල පමණි.

ක්‍රීඩාවක් focus වී ඇති අතරේ, mouse cursor එක බාධාවක් නොවන ලෙස අතුරුදහන් වේ: තත්පර කිහිපයක් නිශ්චලව සිටීමෙන් පසු එය සැඟවී යයි, ඔබ mouse එක චලනය කළ විට නැවත එයි. ඔබ controller එකකින් සෙල්ලම් කරන විට මෙය පහසුයි.

## Steam

Omarchy මෙනුවෙන් (`Super + Space`) _Install > Gaming > Steam_ තෝරා [Steam](https://store.steampowered.com/) ස්ථාපනය කරන්න.

ඔබ එය ස්ථාපනය කළ පසු, ඔබට `Super + Space` සමඟ Steam දියත් කිරීමට හැකි වනු ඇත.

Steam ආරම්භ වීමට තත්පර 10-20ක් ගත විය හැකි බව සලකන්න, එය load වන බව පෙන්වන කිසිදු දෘශ්‍ය ප්‍රතිචාරයක් එයින් ලැබෙන්නේ නැත.

 ![gaming-steam](images/gaming-steam.webp)

## Epic Games

Omarchy මෙනුවෙන් (`Super + Space`) _Install > Gaming > Epic Games_ තෝරා [Epic Games Launcher](https://launcher.epicgames.com/) ස්ථාපනය කරන්න.

### Fortnite

Secure Boot සකසා ඇති Intel සහ AMD PC මත, Epic හි Linux beta එකේදී Fortnite Omarchy මත ධාවනය වේ:

1. [Secure Boot](48-security.md#secure-boot) සකසන්න.
2. Epic Games Launcher එක ස්ථාපනය කර, sign in වී, Fortnite ස්ථාපනය කරන්න.
3. Fortnite ආරම්භ කර, ඕනෑම Easy Anti-Cheat උපදෙස් අනුගමනය කරන්න.

Linux beta එකේ තවම tournaments ලබා ගත නොහැක. [Epic හි Linux beta FAQ](https://onlineservices.epicgames.com/news/eac-linux-v2-brings-fortnite-to-linux-in-beta) බලන්න.

## RetroArch

Omarchy මෙනුවෙන් (`Super + Space`) _Install > Gaming > RetroArch_ තෝරා [RetroArch](https://www.retroarch.com/) ස්ථාපනය කරන්න. එය libretro cores සම්පූර්ණ කට්ටලය සමඟ එන බැවින්, සියලුම classic systems ආවරණය වේ.

ඒ පරිපූර්ණ retro පෙනුම සඳහා RetroArch ලස්සන CRT Royale shader එක සමඟ සම්පූර්ණයෙන්ම පෙර වින්‍යාස කර තිබේ. එහි මෙනුව ඔබේ වත්මන් theme එකේ වර්ණවලින් අඳින ලද neon grid එකක් මත pixel-art හිරු බැස යෑමකි, ඔබ ROMs scan කළ පසු එක් එක් ක්‍රීඩාව අසල box art ද ඇත. Themes මාරු කරන්න, ඊළඟ වතාවේ ඔබ RetroArch ආරම්භ කරන විට මෙනුව ඒ අනුව හැඩගැසෙයි.

ආරම්භ කිරීමට:

1. ඔබේ BIOS ගොනු `~/Games/bios` වෙත ද, ඔබේ ROMs `~/Games/roms` වෙත ද දාන්න.
2. `Super + Space` සමඟ RetroArch දියත් කර, `retro` ලෙස type කරන්න.
3. `~/Games/roms` directory එක scan කරන්න, එවිට ඔබ සෙල්ලම් කිරීමට සූදානම්.

_Install > Gaming > RetroArch Game Launcher_ සමඟ ඔබේ ප්‍රියතම ක්‍රීඩාවකට app launcher එකේම එයටම වෙන් වූ entry එකක් ද දිය හැකිය, එය ඔබට core එකක් සහ ROM එකක් තෝරා ගැනීමට ඉඩ සලසයි, `Super + Space` වෙතින් කෙළින්ම ක්‍රීඩාවට යෑමට ද හැකි වේ.

 ![gaming-retroarch](images/gaming-retroarch.webp)

## Xbox Cloud Gaming

Omarchy මෙනුවෙන් (`Super + Space`) _Install > Gaming > Xbox Cloud Gaming_ තෝරා Xbox Cloud Gaming web app එක ස්ථාපනය කරන්න. එය service එක සඳහා "just" web app එකක් වුවද, එය ඉක්මනින් ආරම්භ වන අතර 1080p හි විශිෂ්ට ලෙස ධාවනය වේ.

service එක ලබා ගත හැකි ස්ථානවල, Microsoft account එකක් සමඟ Fortnite නොමිලේ stream වේ, cloud play සහිත Game Pass plans මඟින් catalog එකේ ඉතිරිය විවෘත වේ.

 ![gaming-xbox-cloud](images/gaming-xbox-cloud.webp)

## NVIDIA GeForce Now

Omarchy මෙනුවෙන් (`Super + Space`) _Install > Gaming > NVIDIA GeForce NOW_ තෝරා cloud-gaming service එක වන [NVIDIA GeForce NOW](https://www.nvidia.com/en-us/geforce-now/) ස්ථාපනය කරන්න. Linux මත native ලෙස ලබා ගත නොහැකි titles ක්‍රීඩා කිරීමට ඇති තවත් විශිෂ්ට ක්‍රමයකි.

 ![gaming-geforce-now](images/gaming-geforce-now.webp)

## Minecraft

Omarchy මෙනුවෙන් (`Super + Space`) _Install > Gaming > Minecraft_ තෝරා Minecraft ස්ථාපනය කරන්න.

Steam මෙන්ම, log in වූ පසු හෝ ආරම්භ කළ පසු ඊළඟ screen එක දිස් වීමට ටික වේලාවක් ගත විය හැකි බව සලකන්න, ඔබ බලා සිටින අතරතුර කිසිදු ප්‍රතිචාරයක් ලැබෙන්නේ නැත.

 ![gaming-minecraft](images/gaming-minecraft.webp)

## Xbox Controllers

Xbox controllers වැඩ කරන්නේ නිකම්මයි. USB cable එකකින් එකක් සම්බන්ධ කරන්න, නැතහොත් Bluetooth (`Super + Ctrl + B`) හරහා pair කරන්න.

pair කළ පසු wireless controller එකක් දිගටම blink වෙමින් තිබේ නම්, එය තිබේ නම් Omarchy මෙනුවෙන් (`Super + Space`) _Install > Gaming > Xbox Controllers_ ධාවනය කරන්න, පසුව controller එක forget කර නැවත pair කරන්න. වෙනත් Bluetooth devices වලට ද නැවත pair කිරීමට අවශ්‍ය විය හැක.

ඔබ වෙනත් kernel එකක් ස්ථාපනය කර තිබේ නම් හෝ Omarchy හි kernel එක updates වලින් වළක්වා තිබේ නම්, _Install > Gaming > Xbox Controllers_ මඟින් Secure Boot අක්‍රිය කර භාවිතය සඳහා Bluetooth සහාය එක් කරයි. signed driver එකට මාරු වීමට, නැවත Omarchy හි kernel එකට පමණක් යන්න, එය update වීමට ඉඩ දෙන්න, පසුව `omarchy install gaming xbox-controllers` ධාවනය කරන්න.

## Moonlight (PC එකකින් game streaming)

Omarchy මෙනුවෙන් (`Super + Space`) _Install > Gaming > Moonlight_ තෝරා [Moonlight client](https://github.com/moonlight-stream/moonlight-qt) එක ස්ථාපනය කරන්න, එවිට ඔබට [Sunshine](https://app.lizardbyte.dev/Sunshine/) ධාවනය වන Windows PC එකකින් ක්‍රීඩා stream කළ හැකිය.

යන්ත්‍ර දෙකම wired නම්, stream එක local එකක් මෙන් දැනේ. native resolution, 120Hz, සහ maximum bitrate සකසන්න, එවිට ඔබට Valorant හෝ Call of Duty වැනි Windows-සඳහා-පමණක් ක්‍රීඩා ඔබේ Omarchy desktop එකෙන් ක්‍රීඩා කළ හැකිය.

ඔබට `omarchy install service sunshine` ධාවනය කිරීමෙන් Omarchy යන්ත්‍රයක් host එකක් බවට පත් කළ හැකිය, එය Sunshine ස්ථාපනය කරන අතර ඔබේ LAN සහ Tailscale සඳහා Moonlight streaming ports විවෘත කරයි.

## Battle.net

Omarchy මෙනුවෙන් (`Super + Space`) _Install > Gaming > Battle.net_ තෝරා [Battle.net](https://eu.shop.battle.net/en-us) ස්ථාපනය කරන්න. මෙය ඔබට Diablo, Starcraft, සහ World of Warcraft වැනි titles GE-Proton යටතේ ධාවනය වන standalone ස්ථාපනයක් ලෙස ලබා දෙයි — Steam, Lutris, හෝ Heroic අවශ්‍ය නැත.

 ![gaming-starcraft](images/gaming-starcraft.webp)

## Lutris (Windows ක්‍රීඩා)

Omarchy මෙනුවෙන් (`Super + Space`) _Install > Gaming > Lutris_ තෝරා [Lutris](https://lutris.net/) ස්ථාපනය කරන්න. ඉහත තමන්ටම විශේෂ ස්ථාපකයක් නැති EA සහ Ubisoft Connect වැනි stores වලින් Windows ක්‍රීඩා ක්‍රීඩා කිරීම සඳහා Lutris ඇත.

ස්ථාපනය ටිකක් අවුල් සහගත වන අතර ඇතැම් විට කිසිවක් සිදු නොවන බව පෙනේ — ඉවසිලිවන්ත වන්න, එය background එකේ වැඩ කරමින් සිටියි.

## Heroic Launcher

Omarchy මෙනුවෙන් (`Super + Space`) _Install > Gaming > Heroic Launcher_ තෝරා [Heroic Launcher](https://heroicgameslauncher.com/) ස්ථාපනය කරන්න. Heroic යනු GOG සහ Amazon Prime Gaming වෙතින් ක්‍රීඩා සඳහා වන open-source launcher එකක් වන අතර, එයට ඔබේ Epic Games library එක ද ධාවනය කළ හැකිය.

Lutris මෙන්ම, ක්‍රීඩා ස්ථාපනය කරන අතරතුර එය මන්දගාමී සහ අවුල් සහගත ලෙස දැනිය හැක. එයට කාලය දෙන්න.
