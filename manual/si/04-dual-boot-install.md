# Windows සමඟ Dual Boot කිරීම

ඔබට එකම drive එකේ Windows (හෝ වෙනත් OS එකක්) අසල Omarchy ස්ථාපනය කළ හැකි අතර, පරිගණකය ආරම්භ වන විට ඒවා අතරින් තෝරා ගත හැකිය. Omarchy ට අවශ්‍ය වන්නේ වෙන් නොකළ ඉඩ පමණි, එය ඔබ Windows හැකිළීමෙන් හදා ගනී. Omarchy පැත්ත සම්පූර්ණ drive ස්ථාපනයක මෙන්ම හරියටම සංකේතනය කර ඇත, සම්මත Linux තැටි සංකේතනය වන LUKS සමඟ.

සමස්ත වැඩයම පියවර හතරකි:

1. එය ක්‍රියාත්මක නම්, Windows හි [BitLocker](#bitlocker) අක්‍රිය කරන්න.
2. Windows partition එක හැකිළීමෙන් [ඉඩ හදන්න](#making-space-on-windows).
3. නිදහස් ඉඩෙහි [Omarchy ස්ථාපනය කරන්න](#installing-omarchy).
4. boot කිරීමේදී [ඔබේ OS එක තෝරන්න](#choosing-your-os-at-boot).

ඔබ ආරම්භ කිරීමට පෙර ඔබට අහිමි කර ගැනීමට නොහැකි ඕනෑම දෙයක් backup කරන්න. Partition ප්‍රමාණය වෙනස් කිරීම සාමාන්‍ය දෙයක් වුවද, එය තවමත් ඔබේ drive එක මත කරන ශල්‍යකර්මයකි.

## BitLocker

BitLocker යනු Windows හි තැටි සංකේතනය වන අතර, තැටිය තවමත් එය භාවිත කරන්නේ නම් Omarchy installer එක නවතී. එබැවින් පළමුව එය අක්‍රිය කරන්න:

1. Windows හි, එම තැටියේ ඇති සෑම drive එකක් සඳහාම **Control Panel > BitLocker Drive Encryption** හි BitLocker අක්‍රිය කරන්න, නැතහොත් **Settings > Privacy & security > Device encryption** අක්‍රිය කරන්න.
2. ඔබ volume එක හැකිළීමට පෙර එය විසංකේතනය අවසන් වන තෙක් රැඳී සිටින්න.

මෙහිදී BitLocker අත්හිටුවීම ප්‍රමාණවත් නොවේ. (අත්හිටුවීම යනු ඔබ [Secure Boot සැකසීමට](49-security.md#windows-and-bitlocker) පෙර කරන දෙයයි, එය වෙනම වැඩකි.)

![Device encryption අක්‍රිය කර ඇති Windows Settings](images/dual-boot-7.webp)

## Windows මත ඉඩ හැදීම

1. Start menu එකේ `disk management` ටයිප් කර **Create and format hard disk partitions** සඳහා වන විකල්පය තෝරන්න.

   !["disk management" සඳහා Windows start menu එකේ සොයමින්](images/dual-boot-1.webp)

2. Windows partition එක මත right-click කර **Shrink Volume** තෝරන්න.

   ![Disk Management හි C: partition එක right-click කර Shrink Volume තෝරමින්](images/dual-boot-2.webp)

3. ඔබ හැකිළීමට කැමති ප්‍රමාණය ඇතුළත් කරන්න. මෙය එහි boot partition එක ඇතුළුව ඔබේ අනාගත Omarchy ස්ථාපනයේ ප්‍රමාණය වනු ඇත.

   ![හැකිළීමට ඇති ප්‍රමාණය ලෙස 51200 MB ඇතුළත් කර ඇති Shrink සංවාදය](images/dual-boot-3.webp)

ඔබ අවසන් කළ විට, මෙවැනි දෙයක් ඔබට පෙනිය යුතුය, එහිදී 50GB කොටස මෙම උදාහරණයේ Omarchy ස්ථාපනය වන ස්ථානයයි.

![C: partition එකට පසුව 50 GB වෙන් නොකළ ඉඩක් පෙන්වන Disk Management](images/dual-boot-4.webp)

## Omarchy ස්ථාපනය කිරීම

Omarchy USB stick එක boot කර [Omarchy ස්ථාපනය කිරීම](02-getting-started.md) හි මෙන් installer එක හරහා යන්න. එකම වෙනස ඔබ ඔබේ තැටිය තෝරා ගත් පසු සිදු වේ: ඔබට **Free space install** විකල්පය ලබා දෙනු ඇත. installer එක සම්පූර්ණ තැටියම මකා දැමීමෙන් වැළැක්වීමට එය තෝරන්න.

!["Free space install (alongside existing data)" තෝරා ඇති installer එක](images/dual-boot-5.webp)

සියල්ල හොඳින් පෙනෙන බව තහවුරු කර, සාමාන්‍ය පරිදි ස්ථාපනය අවසන් වන තෙක් රැඳී සිටින්න.

![50 GB නිදහස් ඉඩෙහි Omarchy ස්ථාපනය කිරීම තහවුරු කරන ලෙස ඉල්ලන installer එක](images/dual-boot-6.webp)

## ආරම්භයේදී ඔබේ OS එක තෝරා ගැනීම

ඔබ Omarchy සහ Windows අතර තෝරා ගන්නේ කෙසේද යන්න ඔබේ bootloader එක මත රඳා පවතී, එය operating system එක ආරම්භ කරන කුඩා වැඩසටහනයි. ඔබට ඇත්තේ කුමක්දැයි බැලීමට `omarchy boot backend` ධාවනය කරන්න:

| එය මුද්‍රණය කරන්නේ | Windows වෙත යන්නේ කෙසේද |
| --- | --- |
| `systemd-boot` | Windows තනිවම boot menu එකේ දිස් වේ. menu එක නොපෙනේ නම්, පරිගණකය ආරම්භ වන අතර `Space` ඔබාගෙන සිටින්න. Windows ලැයිස්තුගත කර නොමැති නම්, ඒ වෙනුවට ඔබේ පරිගණකයේම boot menu එකෙන් Windows Boot Manager තෝරන්න. |
| `limine` | menu එකට Windows එක් කිරීමට `limine-scan` ධාවනය කරන්න. menu එක විවෘත කිරීමට Limine ආරම්භ වූ වහාම ඕනෑම යතුරක් ඔබන්න. |

## BitLocker නැවත ක්‍රියාත්මක කිරීම

ඔබ පසුව BitLocker නැවත ක්‍රියාත්මක කරන්නේ නම්, Omarchy එකේ menu එකෙන් නොව ඔබේ පරිගණකයේම boot menu එකෙන් Windows ආරම්භ කරන්න. Omarchy එකේ menu එකෙන් ආරම්භ කළ විට, Windows එහි BitLocker recovery key එක ඉල්ලයි.

තවද ඔබ ඉන් පසුව Secure Boot සකසන්නේ නම්, එය කිරීමට පෙර [BitLocker අත්හිටුවන්න](49-security.md#windows-and-bitlocker).

## Windows නැවත ස්ථාපනය කිරීම

මෙම පරිගණකය Windows සමඟ ආවේ නම්, එහි product key එක firmware එකේ ගබඩා කර ඇත. එය මුද්‍රණය කිරීමට `omarchy windows key` ධාවනය කරන්න, එවිට ඔබ කවදා හෝ මෙම යන්ත්‍රයේ එය නැවත ස්ථාපනය කළොත් Windows නැවත සක්‍රිය කළ හැකිය.
