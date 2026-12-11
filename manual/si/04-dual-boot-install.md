# Windows සමඟ Dual Boot කිරීම

ඔබට එකම drive එකේ Windows (හෝ වෙනත් OS එකක්) අසලින්ම Omarchy ස්ථාපනය කර, පරිගණකය ආරම්භ වන විට ඒවා අතරින් තෝරාගත හැකිය. Omarchy සඳහා අවශ්‍ය වන්නේ වෙන් නොකළ ඉඩ පමණි; එය ඔබ සාදාගන්නේ Windows හැකිලීමෙනි. Omarchy පැත්ත සම්පූර්ණ-drive ස්ථාපනයකදී මෙන්ම, සම්මත Linux තැටි සංකේතනය වන LUKS සමඟින් සංකේතනය කර ඇත.

සමස්ත ක්‍රියාවලියම පියවර හතරකි:

1. Windows තුළ [BitLocker](#bitlocker) ක්‍රියාත්මක නම් එය අක්‍රිය කරන්න.
2. Windows partition එක හැකිලීමෙන් [ඉඩ හදාගන්න](#making-space-on-windows).
3. නිදහස් ඉඩ තුළ [Omarchy ස්ථාපනය කරන්න](#installing-omarchy).
4. ඇරඹුමේදී [ඔබේ OS එක තෝරන්න](#choosing-your-os-at-boot).

ආරම්භ කිරීමට පෙර ඔබට අහිමි කරගත නොහැකි ඕනෑම දෙයක් backup කරගන්න. Partitions ප්‍රමාණය වෙනස් කිරීම සාමාන්‍ය දෙයක් වුවද, එය තවමත් ඔබේ drive එකට කරන සැත්කමකි.

## BitLocker

BitLocker යනු Windows තැටි සංකේතනය වන අතර, තැටිය තවමත් එය භාවිත කරන්නේ නම් Omarchy ස්ථාපකය නතර වේ. එබැවින් පළමුව එය අක්‍රිය කරන්න:

1. Windows තුළ, **Control Panel > BitLocker Drive Encryption** තුළ එම තැටියේ ඇති සියලුම drive සඳහා BitLocker අක්‍රිය කරන්න, නැතහොත් **Settings > Privacy & security > Device encryption** අක්‍රිය කරන්න.
2. Volume එක හැකිලීමට පෙර එය විසංකේතනය කර අවසන් වන තෙක් රැඳී සිටින්න.

මෙහි BitLocker තාවකාලිකව නැවැත්වීම ප්‍රමාණවත් නොවේ. (තාවකාලිකව නැවැත්වීම යනු ඔබ [Secure Boot සැකසීමට](49-security.md#windows-and-bitlocker) පෙර කරන දෙය වන අතර, එය වෙනම කාර්යයකි.)

![Device encryption අක්‍රිය කර ඇති Windows Settings](images/dual-boot-7.webp)

## Windows මත ඉඩ හදාගැනීම

1. Start menu එකේ `disk management` ලෙස type කර **Create and format hard disk partitions** සඳහා ඇති විකල්පය තෝරන්න.

!["disk management" සඳහා Windows start menu එක සොයන අයුරු](images/dual-boot-1.webp)

2. Windows partition එක මත right-click කර **Shrink Volume** තෝරන්න.

![Disk Management තුළ C: partition එක මත right-click කර Shrink Volume තෝරන අයුරු](images/dual-boot-2.webp)

3. ඔබ හැකිලීමට කැමති ප්‍රමාණය ඇතුළත් කරන්න. මෙය එහි boot partition එකද ඇතුළුව ඔබේ අනාගත Omarchy ස්ථාපනයේ ප්‍රමාණය වනු ඇත.

![හැකිලිය යුතු ප්‍රමාණය ලෙස 51200 MB ඇතුළත් කර ඇති Shrink සංවාද කොටුව](images/dual-boot-3.webp)

ඔබ අවසන් කළ පසු, මෙම උදාහරණයේ 50GB කොටස Omarchy ස්ථාපනය කෙරෙන ස්ථානය වන ආකාරයට, ඔබට මෙවැනි දෙයක් දැකිය යුතුය.

![C: partition එකට පසුව 50 GB වෙන් නොකළ ඉඩ පෙන්වන Disk Management](images/dual-boot-4.webp)

## Omarchy ස්ථාපනය කිරීම

Omarchy USB stick එක boot කර [Omarchy ස්ථාපනය කිරීම](02-getting-started.md) හි සඳහන් පරිදි ස්ථාපකය හරහා යන්න. එකම වෙනස වන්නේ ඔබ ඔබේ තැටිය තෝරාගත් පසුවය: ඔබට **Free space install** විකල්පය ලැබේ. සම්පූර්ණ තැටිය මකා දැමීමෙන් ස්ථාපකය වැළැක්වීමට එය තෝරන්න.

!["Free space install (alongside existing data)" තෝරා ඇති ස්ථාපකය](images/dual-boot-5.webp)

සියල්ල නිවැරදි දැයි තහවුරු කර සාමාන්‍ය පරිදිම ස්ථාපනය අවසන් වන තෙක් රැඳී සිටින්න.

![50 GB නිදහස් ඉඩ තුළ Omarchy ස්ථාපනය කිරීම තහවුරු කරන ලෙස ඉල්ලන ස්ථාපකය](images/dual-boot-6.webp)

## ඇරඹුමේදී ඔබේ OS එක තෝරාගැනීම

ඔබ Omarchy සහ Windows අතර තෝරන ආකාරය රඳා පවතින්නේ ඔබේ bootloader එක මතය; bootloader එක යනු operating system එක ආරම්භ කරන කුඩා වැඩසටහනයි. ඔබ සතුව ඇත්තේ කුමක්දැයි බැලීමට `omarchy boot backend` ධාවනය කරන්න:

| එය මුද්‍රණය කරන්නේ | Windows වෙත යන්නේ කෙසේද |
| --- | --- |
| `systemd-boot` | Windows තනිවම boot menu එකේ පෙන්වයි. Menu එක නොපෙනේ නම්, පරිගණකය ආරම්භ වන අතරතුර `Space` ඔබාගෙන සිටින්න. Windows ලැයිස්තුගත වී නොමැති නම්, ඒ වෙනුවට ඔබේ පරිගණකයේම boot menu එකෙන් Windows Boot Manager තෝරන්න. |
| `limine` | Windows menu එකට එක් කිරීමට `limine-scan` ධාවනය කරන්න. Menu එක විවෘත කිරීමට Limine ආරම්භ වූ වහාම ඕනෑම යතුරක් ඔබන්න. |

## BitLocker නැවත සක්‍රිය කිරීම

ඔබ පසුව BitLocker නැවත සක්‍රිය කළහොත්, Omarchy එකේ menu එකෙන් නොව ඔබේ පරිගණකයේම boot menu එකෙන් Windows ආරම්භ කරන්න. Omarchy එකේ menu එකෙන් ආරම්භ කළ විට, Windows එහි BitLocker recovery key එක ඉල්ලයි.

ඉන්පසු ඔබ Secure Boot සකසන්නේ නම්, ඊට පෙර [BitLocker තාවකාලිකව නවත්වන්න](49-security.md#windows-and-bitlocker).

## Windows නැවත ස්ථාපනය කිරීම

මෙම පරිගණකය Windows සමඟ ආවා නම්, එහි product key එක firmware එකේ ගබඩා වී ඇත. එය මුද්‍රණය කිරීමට `omarchy windows key` ධාවනය කරන්න; එවිට ඔබ කවදා හෝ මෙම යන්ත්‍රයේ එය නැවත ස්ථාපනය කළහොත් Windows නැවත activate කළ හැකිය.
