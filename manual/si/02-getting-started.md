# ආරම්භ කිරීම

Omarchy ස්ථාපනය කරනු ලබන්නේ ISO එකක් භාවිතයෙනි. ඔබට සම්පූර්ණ තැටියම අත්පත් කර ගන්නා full-disk ස්ථාපනයක් හෝ, තැටියක වෙන් නොකළ ඉඩ තුළ Omarchy තබන free-space ස්ථාපනයක් තෝරා ගත හැකිය — Windows හෝ වෙනත් OS එකක් සමඟ dual boot කරන්නේ එලෙසිනි (බලන්න [dual-boot ස්ථාපනය](50-dual-boot-install.md) — Windows හි පළමුව BitLocker අක්‍රිය කළ යුතු බව සලකන්න). ඕනෑම ආකාරයකට, ස්ථාපනය පෙරනිමියෙන්ම සම්පූර්ණ සංකේතනය සමඟ පැමිණෙන අතර, full-disk විකල්පය තෝරාගත් drive එක මකා දමනු ඇත, එබැවින් දැනට පවතින drive එකක් භාවිත කිරීමට පෙර backup එකක් ගැනීමට වග බලා ගන්න!

Apple Silicon Mac එකක, ඔබ ISO එකක් හෝ USB stick එකක් නොමැතිව, ඒ වෙනුවට macOS වෙතින් ස්ථාපනය කරයි. බලන්න [Apple Silicon සඳහා Omarchy](44-mac-support.md#omarchy-for-apple-silicon).

පළමුව [Omarchy ISO එක බාගත කරන්න](https://omarchy.org/), එය USB stick එකකට දමන්න (Windows හි [Rufus](https://rufus.ie/), Mac හි [balenaEtcher](https://etcher.balena.io/), හෝ Linux හි [caligula](https://github.com/ifd3f/caligula) භාවිත කරන්න), සහ stick එකෙන් boot කරන්න.

_ඔබ BIOS තුළ Secure Boot සහ/හෝ TPM අක්‍රිය කළ යුතුය. Omarchy ස්ථාපනය කිරීමට හැකි වීම සඳහා ඔබ මේවා අක්‍රිය කළ යුතුය. ඒවා Windows සහ Microsoft-සම්බන්ධිත Linux distributions සඳහා අදහස් කළ Microsoft ආරක්ෂක යෝජනා ක්‍රම වේ._

ඉන්පසු configuration ප්‍රශ්නවලට පිළිතුරු දී, මෙලෙස ඒවා තහවුරු කරන්න:

 ![install-config](images/install-config.webp)

ඉන්පසු ඔබේ ස්ථාපනය සඳහා drive එකක් තෝරා, ස්ථාපන සංදර්ශනය නැරඹිමින් විවේකීව සිටින්න. වේගවත්ම නවීන machines වල එය මිනිත්තුවකට අඩු කාලයකින් සිදු කළ හැකි නමුත්, පැරණි පරිගණකයක වුවද එය විනාඩි 5 කට වැඩි කාලයක් නොගත යුතුය.

 ![install-done](images/install-done.webp)

දැන් ඔබ Omarchy කිරීමට සූදානම්!

### wired හෝ 2.4ghz keyboard එකක් භාවිත කරන්න!

සම්පූර්ණ තැටි සංකේතනය ආරම්භයේදී Bluetooth keyboard එකකින් මුරපදය ඇතුළත් කිරීමට ඔබට ඉඩ නොදෙනු ඇත. PC එකක BIOS එකට ඇතුළු වීමට Bluetooth keyboard එකක් භාවිත කළ නොහැකි ආකාරයටමය. ඔබට 2.4ghz dongle එකක් හෝ cable එකක් භාවිත කරන keyboard එකක් අවශ්‍ය වනු ඇත (latency අතින්ද එය බෙහෙවින් හොඳය!). මම පෞද්ගලිකව [Lofree Flow84](https://www.lofree.co/products/lofree-flow-the-smoothest-mechanical-keyboard) එකට බෙහෙවින් කැමැත්තෙමි!

### වෙනත් හිමිකරුවෙකු සඳහා ස්ථාපනය කිරීම

ඔබ වෙනත් අයෙකු සඳහා — පවුලේ සාමාජිකයෙකු, නව සේවකයෙකු, ගැනුම්කරුවෙකු සඳහා — machine එකක් සකසන්නේ නම්, ඔවුන් වෙනුවෙන් පුද්ගලික ප්‍රශ්නවලට ඔබ පිළිතුරු නොදිය යුතුය. installer එකේ ඉතාම පළමු තිරයේදී (keyboard තේරීමේදී) `Ctrl + C` ඔබන්න, එවිට Omarchy ඒ වෙනුවට වෙනත් හිමිකරුවෙකු සඳහා machine එක සූදානම් කිරීමට ඉදිරිපත් වනු ඇත. පද්ධතිය වහාම ස්ථාපනය වුවද, සියලු පුද්ගලික සැකසුම් — keyboard layout එක, username එක, password එක — machine එක පළමු වරට boot වන තුරු කල් දමනු ලැබේ. drive එක තවමත් පෙරනිමියෙන්ම සංකේතනය වී ඇති අතර, එම පළමු boot එකේදී නව හිමිකරු තෝරන password එක සංකේතන password එකද බවට පත්වේ. (ඔබ දැනටමත් භාවිත කර ඇති machine එකක් නැවත ස්ථාපනයකින් තොරවද භාර දිය හැකිය — බලන්න [පරිගණකය යළි සැකසීම](48-security.md).)

### අධීක්ෂණය රහිත ස්ථාපන

ISO එකට දෙවන drive එකක එහි configuration එක ලබා දුන් විට, keyboard එකක් හෝ wizard එකක් නොමැතිව, සම්පූර්ණයෙන්ම තනිවමද ස්ථාපනය විය හැකිය. Omarchy, VMs සහ fleet machines සඳහා base image එකක් ලෙස සැලකීමේ ක්‍රමය එයයි. බලන්න [අධීක්ෂණය රහිත ස්ථාපන](51-unattended-installs.md).

### සංකේතනය

Omarchy සෑම විටම සංකේතනය සමඟ ස්ථාපනය කෙරේ. නැති වීමට හෝ සොරකම් වීමට හැකි ඕනෑම පරිගණකයක් සඳහා එය ආරක්ෂිත, වගකිවයුතු තේරීමයි. ඔබේ hardware එකට ප්‍රවේශය ඇති කිසිවෙකුට ඔබේ දත්ත ලබා ගැනීමට හැකි වීම ඔබ අකමැති වනු ඇත!

disk password එක ටයිප් කිරීමට කිසිවෙකු නොමැතිව boot විය යුතු machine එකක් සඳහා, remote machine එකක් හෝ ඔබ agent කෙනෙකුට භාර දුන් එකක් වැනි, ඒ වෙනුවට [මුරපද රහිත පිවිසුම](48-security.md#passwordless-login) සක්‍රිය කරන්න.

### භාෂාව

Omarchy භාෂා 50 කින් කතා කරයි — omarchy.org හි ඇති එකම කට්ටලය — සහ English පෙරනිමියයි. මාරු වීමට, Omarchy menu එක විවෘත කර _Setup > Region > Language_ වෙත යන්න, නැතහොත් terminal එකක `omarchy language <code>` ධාවනය කරන්න (`omarchy language list` කේත පෙන්වයි). menu එක, desktop එක සහ Omarchy හිම දැනුම්දීම් වහාම භාෂාව වෙනස් කරන අතර, ඉන්පසු ඔබ විවෘත කරන සෑම application එකක්මද එය අනුගමනය කරයි. දැනටමත් විවෘතව තිබූ Apps ඔබ ඒවා යළි ආරම්භ කළ පසු මාරු වේ.

භාෂාව එලෙසම තබාගෙන දිනයන්, වේලාවන්, අංක, මුදල්, ඒකක සහ කඩදාසි ප්‍රමාණයන් වෙනත් region එකක් කරන ආකාරයට ලිවීමට (English සමඟ යුරෝපීය දිනයන් සහ පැය 24 ඔරලෝසුවක්, උදාහරණයක් ලෙස), _Setup > Region > Formats_ යටතේ region එකක් තෝරන්න, එහිදී සෑම තේරීමක්ම සාම්පලයක් පෙන්වයි, නැතහොත් `omarchy region formats <code>` ධාවනය කරන්න (`omarchy region formats list` කේත පෙන්වයි). _Same as language_ මඟින් භාෂාවේම formats වෙත නැවත යයි. භාෂා මාරුවක් මෙන්ම, එය ඔබ ඉන්පසු විවෘත කරන apps වෙත ළඟා වේ.

Omarchy editions දෙකකින් පැමිණේ. China edition එකේ Omarchy හි China mirrors, සහ අවහිර කළ ඒවා වෙනුවට mainland China තුළ ක්‍රියා කරන apps, ඒවායේ hotkeys සමඟ ඇත; global edition එක අනෙක් සියල්ලයි. installer එක mainland China timezone එකකින් China edition එක තෝරයි. මාරු වීමට, _Setup > Region > Edition_ යටතේ _China_ හෝ _Global_ තෝරන්න, නැතහොත් `omarchy region set cn` හෝ `omarchy region set global` ධාවනය කරන්න. එය edition එකේ apps සහ hotkeys එකතු කර වහාම එහි mirrors වෙතින් පද්ධතිය යාවත්කාලීන කරයි; npm, pip සහ Go වැනි developer tools ඔබේ ඊළඟ යළි ආරම්භයෙන් පසු අනුගමනය කරයි. Apple Silicon මත, Asahi packages තවමත් GitHub වෙතින් පැමිණේ, එබැවින් එහි යාවත්කාලීන කිරීමට GitHub වෙත ළඟා විය හැකි වීම අවශ්‍ය වේ.

### ඔබ හිර වී ඇත්නම් උදව්

ඔබ හිර වුවහොත්, [ප්‍රජා Discord එක](https://omarchy.org/discord) හි _#omarchy-help_ channel එකේ උදව් කිරීමට කැමති අයෙකු සාමාන්‍යයෙන් ඔබට සොයා ගත හැකිය.
