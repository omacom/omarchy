# ආරම්භ කිරීම

Omarchy ස්ථාපනය කරන්නේ ISO එකක් භාවිතයෙනි. ඔබට සම්පූර්ණ drive එකම අත්පත් කර ගන්නා full-disk ස්ථාපනයක් හෝ, drive එකක වෙන් නොකළ ඉඩ තුළ Omarchy දමන free-space ස්ථාපනයක් අතරින් තෝරා ගත හැකිය — Windows හෝ වෙනත් OS එකක් සමඟ dual boot කරන්නේ එහෙමයි (බලන්න [dual-boot ස්ථාපනය](50-dual-boot-install.md) — පළමුව Windows තුළ BitLocker අක්‍රිය කළ යුතු බව සලකන්න). කොයි එක තේරුවත්, ස්ථාපනය පෙරනිමියෙන්ම full encryption සමඟ එන අතර, full-disk විකල්පය තෝරා ගත් drive එක සම්පූර්ණයෙන්ම මකා දමනු ඇත, එබැවින් දැනට පවතින drive එකක් භාවිත කිරීමට පෙර අනිවාර්යයෙන්ම backup එකක් ගන්න!

Apple Silicon Mac එකක, ඔබ ISO එකක් හෝ USB stick එකක් නොමැතිව, ඒ වෙනුවට macOS වෙතින් ස්ථාපනය කරයි. බලන්න [Apple Silicon සඳහා Omarchy](44-mac-support.md#omarchy-for-apple-silicon).

පළමුව [Omarchy ISO එක බාගත කරන්න](https://omarchy.org/), එය USB stick එකකට දාන්න (Windows මත [Rufus](https://rufus.ie/), Mac මත [balenaEtcher](https://etcher.balena.io/), හෝ Linux මත [caligula](https://github.com/ifd3f/caligula) භාවිත කරන්න), stick එකෙන් boot කරන්න.

_ඔබ BIOS තුළ Secure Boot සහ/හෝ TPM අක්‍රිය කළ යුතුමය. Omarchy ස්ථාපනය කිරීමට හැකි වීමට නම් ඔබ මේවා අක්‍රිය කළ යුතුය. ඒවා Windows සහ Microsoft සමඟ සම්බන්ධ Linux distributions සඳහා අදහස් කරන ලද Microsoft security schemes වෙති._

ඉන්පසු වින්‍යාසය පිළිබඳ ප්‍රශ්නවලට පිළිතුරු දෙන්න, මෙසේ ඒවා තහවුරු කරන්න:

 ![install-config](images/install-config.webp)

ඉන්පසු ඔබේ ස්ථාපනය සඳහා drive එකක් තෝරන්න, නිදහසේ වාඩි වී ස්ථාපන ප්‍රදර්ශනය ඉදිරියට යන හැටි බලා සිටින්න. වේගවත්ම නවීන යන්ත්‍රවල එය මිනිත්තුවකට අඩු කාලයකින් අවසන් කළ හැකිය, නමුත් පැරණි පරිගණකයක වුවද එයට මිනිත්තු 5කට වඩා ගත නොවිය යුතුය.

 ![install-done](images/install-done.webp)

දැන් ඔබ Omarchy සඳහා සූදානම්!

### wired හෝ 2.4ghz keyboard එකක් භාවිත කරන්න!

සම්පූර්ණ-disk encryption එක ආරම්භයේදී Bluetooth keyboard එකකින් මුරපදය ඇතුළත් කිරීමට ඔබට ඉඩ නොදෙනු ඇත. හරියට PC එකක BIOS ඇතුළු වීමට Bluetooth keyboard එකක් භාවිත කළ නොහැකිවාක් මෙනි. ඔබට 2.4ghz dongle එකක් හෝ cable එකක් භාවිත කරන keyboard එකක් අවශ්‍ය වනු ඇත (latency අතින් cable එක කොහොමත් බොහෝ හොඳය!). මම පෞද්ගලිකව [Lofree Flow84](https://www.lofree.co/products/lofree-flow-the-smoothest-mechanical-keyboard) එකට ඉතා කැමතියි!

### වෙනත් අයිතිකරුවෙකු සඳහා ස්ථාපනය කිරීම

ඔබ වෙනත් කෙනෙකු සඳහා — පවුලේ සාමාජිකයෙකු, නව සේවකයෙකු, මිලදී ගන්නෙකු — යන්ත්‍රයක් සකසන්නේ නම්, ඔවුන් වෙනුවෙන් පුද්ගලික ප්‍රශ්නවලට පිළිතුරු නොදිය යුතුය. ස්ථාපකයේ මුල්ම තිරයේ (keyboard තේරීමේදී) `Ctrl + C` ඔබන්න, එවිට Omarchy විසින් ඒ වෙනුවට යන්ත්‍රය වෙනත් අයිතිකරුවෙකු සඳහා සූදානම් කිරීමට පිරිනමනු ඇත. පද්ධතිය එසැණින්ම ස්ථාපනය වේ, නමුත් සියලු පුද්ගලික සැකසුම් — keyboard layout, username, password — යන්ත්‍රය පළමු වරට boot වන තෙක් කල් දමනු ලැබේ. Drive එක තවමත් පෙරනිමියෙන්ම encrypted වන අතර, නව අයිතිකරු එම පළමු boot එකේදී තෝරන මුරපදය encryption password එකද බවට පත්වේ. (ඔබ දැනටමත් භාවිත කර ඇති යන්ත්‍රයක් නැවත ස්ථාපනයකින් තොරවම භාර දිය හැකිය — බලන්න [පරිගණකය යළි සැකසීම](48-security.md).)

### අධීක්ෂණයකින් තොර ස්ථාපන

ISO එකට තම වින්‍යාසය දෙවන drive එකකින් ලබා දුන් විට, එයට සම්පූර්ණයෙන්ම තනිවම — keyboard එකක් නැත, wizard එකක් නැත — ස්ථාපනය විය හැකිය. VMs සහ fleet යන්ත්‍ර සඳහා Omarchyව base image එකක් ලෙස සලකන්නේ එහෙමයි. බලන්න [අධීක්ෂණයකින් තොර ස්ථාපන](51-unattended-installs.md).

### සංකේතනය

Omarchy සැමවිටම encryption සමඟ ස්ථාපනය කෙරේ. නැති වීමට හෝ සොරකම් කිරීමට හැකි ඕනෑම පරිගණකයක් සඳහා එය ආරක්ෂිත, වගකීමෙන් යුතු තේරීමයි. ඔබේ hardware එකට ප්‍රවේශය ඇති කිසිවෙකුට ඔබේ දත්ත ලබා ගැනීමට හැකි වීම ඔබට අවශ්‍ය නැත!

Disk password එක type කිරීමට කිසිවෙකු නොමැතිව boot විය යුතු යන්ත්‍රයක් සඳහා, remote යන්ත්‍රයක් හෝ ඔබ agent කෙනෙකුට භාර දුන් එකක් වැනි, ඒ වෙනුවට [මුරපද රහිත login](48-security.md#passwordless-login) සක්‍රිය කරන්න.

### භාෂාව

Omarchy භාෂා 50ක් කතා කරයි — omarchy.org හිම ඇති එකම කට්ටලයමයි — සහ පෙරනිමිය English ය. මාරු කිරීමට, Omarchy menu එක විවෘත කර _Setup > Region > Language_ වෙත යන්න, නැතහොත් terminal එකක `omarchy language <code>` run කරන්න (`omarchy language list` මඟින් codes පෙන්වයි). Menu එක, desktop එක, සහ Omarchyහිම notifications ක්ෂණිකවම භාෂාව මාරු කරන අතර, ඉන්පසු ඔබ විවෘත කරන සෑම application එකක්මද එයම අනුගමනය කරයි. දැනටමත් විවෘතව ඇති apps ඒවා restart කළ පසු මාරු වේ.

භාෂාව එලෙසම තබා ගනිමින් තවත් region එකක් කරන ආකාරයට දින, වේලාවන්, අංක, මුදල්, ඒකක සහ paper sizes ලිවීමට (උදාහරණයක් ලෙස, European දින සහ පැය 24 clock එකක් සහිත English), _Setup > Region > Formats_ යටතේ region එකක් තෝරන්න, එහිදී සෑම තේරීමක්ම sample එකක් පෙන්වයි, නැතහොත් `omarchy region formats <code>` run කරන්න (`omarchy region formats list` මඟින් codes පෙන්වයි). _Same as language_ මඟින් භාෂාවේම formats වෙත ආපසු යයි. භාෂා මාරුවක් මෙන්ම, එය ඉන්පසු ඔබ විවෘත කරන apps වෙතද ළඟා වේ.

### ඔබට හිර වුණොත් උදව්

ඔබට හිර වුණොත්, සාමාන්‍යයෙන් [community Discord](https://omarchy.org/discord) එකේ _#omarchy-help_ channel එකේ උදව් කිරීමට කැමති කෙනෙකු ඔබට සොයා ගත හැකිය.
