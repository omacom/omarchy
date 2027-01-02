# Omarchy ස්ථාපනය කිරීම

Apple Silicon Mac එකකදී, ඔබ ISO එකක් හෝ USB stick එකක් නොමැතිව, ඒ වෙනුවට macOS වෙතින් ස්ථාපනය කරයි. [Apple Silicon සඳහා Omarchy](05-mac-support.md#omarchy-for-apple-silicon) බලන්න.

වෙනත් සහාය දක්වන යන්ත්‍රවල, Omarchy USB stick එකකින් ස්ථාපනය වන්නේ වේගවත්ම නවීන යන්ත්‍රවල තත්පර කිහිපයක් තරම් කෙටි කාලයකින් සහ පැරණි පරිගණකයක පවා තත්පර 30 කට නොවැඩි කාලයකිනි. ස්ථාපනය සැමවිටම සම්පූර්ණයෙන්ම සංකේතනය කර ඇති අතර, full-disk install එකක් තෝරාගත් drive එක මකා දමන බැවින්, පවතින එකක් භාවිත කිරීමට පෙර backup එකක් ගැනීමට වග බලා ගන්න!

1. ඔබේ යන්ත්‍රය සඳහා [Omarchy ISO එක බාගන්න](https://omarchy.org/) (පහත [කුමන ISO එකද](#which-iso) බලන්න).
2. එය USB stick එකකට දාන්න. Windows මත [Rufus](https://rufus.ie/), Mac මත [balenaEtcher](https://etcher.balena.io/), හෝ Linux මත [caligula](https://github.com/ifd3f/caligula) භාවිත කරන්න.
3. ඔබේ UEFI settings තුළ (පැරණි PC වල BIOS ලෙස හඳුන්වන firmware තිරය) **Secure Boot** අක්‍රිය කරන්න, නමුත් **TPM 2.0** සක්‍රියව තබන්න. Omarchy Secure Boot සඳහා සහාය දක්වයි, නමුත් USB stick එකටම එය සක්‍රියව ඇති විට තවම ආරම්භ විය නොහැක, එබැවින් Omarchy ස්ථාපනය කළ පසු ඔබ [එය සකසන්න](49-security.md#secure-boot).
4. stick එකෙන් boot කරන්න.
5. වින්‍යාස ප්‍රශ්නවලට පිළිතුරු දී, මෙලෙස ඒවා තහවුරු කරන්න:

   ![ඔබේ පිළිතුරු පිළිබඳ installer එකේ review table එක, ඊට පහළින් Yes සහ "No, change it" සමඟ](images/install-config.webp)

6. ඔබේ ස්ථාපනය සඳහා drive එකක් තෝරා, ස්ථාපන සංදර්ශනය නැරඹිමින් විවේකීව සිටින්න.

   ![Omarchy තත්පර 2.51 කින් ස්ථාපනය කළ බව වාර්තා කරන installer එක, Reboot Now බොත්තම සමඟ](images/install-done.webp)

දැන් ඔබ Omarchy භාවිතයට සූදානම්!

ස්ථාපනය කිරීමට තවම සූදානම් නැද්ද? ඔබේ disks ස්පර්ශ නොකර සම්පූර්ණ Omarchy desktop එක අත්හදා බැලීමට installer එකේ welcome තිරයේ `Space` ඔබන්න. සැසිය සඳහා ඔබේ යන්ත්‍රයේ hardware සහ drivers සකසා ඇති බැවින්, ඔබට Wi-Fi, ශබ්දය, themes, සහ apps සැබැවින්ම පරීක්ෂා කළ හැක.

### කුමන ISO එකද

ISO තුනක් ඇත, එබැවින් ඔබේ යන්ත්‍රය සඳහා එකක් තෝරන්න:

- **x86** Intel හෝ AMD processor එකක් ඇති PC සඳහා.
- **ARM** NVIDIA DGX Spark, ASUS සහ Dell වෙතින් RTX Spark laptops, සහ Raspberry Pi 4 සඳහා.
- **Snapdragon** Qualcomm Snapdragon processor එකක් ඇති laptops සඳහා.

චීනයේ ප්‍රධාන භූමියේදී, ඒ වෙනුවට China edition එකේ ISOs [omarchy.cn](https://omarchy.cn/) වෙතින් බාගන්න.

### Full disk හෝ dual boot

installer එක ස්ථාපන වර්ග දෙකක් ඉදිරිපත් කරයි:

- **full-disk install** එකක් මුළු drive එකම අත්පත් කරගෙන එය මකා දමයි.
- **free-space install** එකක් drive එකක වෙන් නොකළ ඉඩ තුළ Omarchy දමයි. Windows හෝ වෙනත් OS එකක් සමඟ dual boot කරන්නේ එලෙසයි. ඔබට පළමුව Windows තුළ BitLocker අක්‍රිය කිරීමට අවශ්‍ය වේ. [dual-boot install](04-dual-boot-install.md) බලන්න.

### Wired හෝ 2.4ghz keyboard එකක් භාවිත කරන්න!

Full-disk encryption එක ආරම්භයේදී Bluetooth keyboard එකකින් password එක ඇතුළත් කිරීමට ඔබට ඉඩ නොදෙනු ඇත, PC එකක BIOS එකට ඇතුළු වීමට Bluetooth keyboard එකක් භාවිත කළ නොහැකිවාක් මෙනි. ඔබට 2.4ghz dongle එකක් හෝ cable එකක් භාවිත කරන keyboard එකක් අවශ්‍ය වේ (එය latency අතින් ද බොහෝ සෙයින් හොඳය!). මම පෞද්ගලිකව [Lofree Flow84](https://www.lofree.co/products/lofree-flow-the-smoothest-mechanical-keyboard) එකට බොහෝ කැමතියි!

### වෙනත් හිමිකරුවෙකු සඳහා ස්ථාපනය කිරීම

ඔබ වෙනත් කෙනෙකු සඳහා (පවුලේ සාමාජිකයෙකු, නව සේවකයෙකු, ගැනුම්කරුවෙකු) යන්ත්‍රයක් සකසන්නේ නම්, ඔවුන් වෙනුවෙන් පුද්ගලික ප්‍රශ්නවලට ඔබ පිළිතුරු නොදිය යුතුය. installer එකේ ඉතාමත් පළමු තිරයේ (keyboard තේරීමේ) `Ctrl + C` ඔබන්න, එවිට Omarchy ඒ වෙනුවට යන්ත්‍රය වෙනත් හිමිකරුවෙකු සඳහා සූදානම් කිරීමට ඉදිරිපත් වනු ඇත.

පද්ධතිය වහාම ස්ථාපනය වේ, නමුත් සියලුම පුද්ගලික සැකසුම් (keyboard layout, username, password) යන්ත්‍රය පළමු වරට boot වන තෙක් කල් දමනු ලැබේ. drive එක තවදුරටත් සංකේතනය කර ඇති අතර, එම පළමු boot එකේදී නව හිමිකරු තෝරන password එක encryption password එක ද බවට පත්වේ.

ඔබ දැනටමත් භාවිත කරමින් සිටි යන්ත්‍රයක් නැවත ස්ථාපනය කිරීමකින් තොරව ද භාර දිය හැක. [පරිගණකය යළි සැකසීම](49-security.md) බලන්න.

### අධීක්ෂණයකින් තොර ස්ථාපන

දෙවන drive එකකින් එහි වින්‍යාසය ලබා දුන් විට, ISO එකට keyboard එකක් හෝ wizard එකක් නොමැතිව, සම්පූර්ණයෙන්ම තනිවම ස්ථාපනය විය හැක. VMs සහ fleet යන්ත්‍ර සඳහා Omarchy base image එකක් ලෙස සැලකීමේ ක්‍රමය එයයි. [අධීක්ෂණයකින් තොර ස්ථාපන](06-unattended-installs.md) බලන්න.

### සංකේතනය

සංකේතනයකින් තොරව ස්ථාපනය කිරීමේ විකල්පයක් නොමැත. නැති වීමට හෝ සොරකම් කිරීමට ඉඩ ඇති ඕනෑම පරිගණකයක් සඳහා එය ආරක්ෂිත, වගකිවයුතු තේරීමයි. ඔබේ hardware වෙත ප්‍රවේශය ඇති කිසිවෙකුට ඔබේ දත්ත ලබා ගැනීමට හැකි වීම ඔබ අකමැතියි!

disk password එක ටයිප් කිරීමට කිසිවෙකු නොමැතිව boot විය යුතු යන්ත්‍රයක් සඳහා, remote යන්ත්‍රයක් හෝ ඔබ agent කෙනෙකුට භාර දුන් එකක් වැනි, ඒ වෙනුවට [Passwordless login](49-security.md#passwordless-login) සක්‍රිය කරන්න.

### ඔබ සිර වී ඇත්නම් උදව්

ඔබ සිර වුවහොත්, සාමාන්‍යයෙන් [community Discord](https://omarchy.org/discord) එකේ _#omarchy-help_ channel එකේ උදව් කිරීමට කැමති කෙනෙකු ඔබට සොයාගත හැක.
