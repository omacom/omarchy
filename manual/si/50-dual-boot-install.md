# Dual Boot ස්ථාපනය

Windows හෝ වෙනත් ස්ථාපනයන්ට අමතරව, තනි partition එකකට Omarchy ස්ථාපනය කිරීමට ඔබට හැකිය.

මෙම ස්ථාපන ක්‍රමය තවමත් LUKS සමඟ partition එක encrypt කරයි, එබැවින් එය ඵලදායී ලෙස full-drive ස්ථාපනයකට වඩා වෙනස් නොවන අතර, disk එකේ free space තිබීම පමණක් අවශ්‍ය වේ.

## Windows මත ඉඩ සෑදීම

Windows සමඟ ස්ථාපනය කිරීමට, start menu එකේ `disk management` ලෙස type කර **Create and format hard disk partitions** සඳහා වූ විකල්පය තෝරන්න.

 ![dual-boot-1](images/dual-boot-1.webp)

Windows විසින් BitLocker භාවිතා කරන්නේ නම්, පළමුව [එය අක්‍රිය කරන්න](#bitlocker). ඉන්පසු partition එක මත right-click කර **Shrink Volume** තෝරන්න.

![dual-boot-2](images/dual-boot-2.webp)

 ඔබට හැකිළීමට අවශ්‍ය ප්‍රමාණය ඇතුළත් කරන්න. මෙය boot partition එක ඇතුළුව ඔබේ අනාගත Omarchy ස්ථාපනයේ ප්‍රමාණය වන බව සලකන්න.

 ![dual-boot-3](images/dual-boot-3.webp)

ඔබ අවසන් කළ පසු, මෙම උදාහරණයේ අපි Omarchy ස්ථාපනය කරන 50GB කොටස ඇති තැන මෙවැනි දෙයක් ඔබට දැකගත හැකි විය යුතුය.

 ![dual-boot-4](images/dual-boot-4.webp)

## Omarchy ස්ථාපනය කිරීම

Omarchy සඳහා ස්ථාපන ක්‍රියාවලිය ඵලදායී ලෙස සාමාන්‍ය ආකාරයටම වේ. ඔබ ඔබේ disk එක තෝරාගත් පසු, ඔබට **Free space install** විකල්පය ලැබෙනු ඇත. සම්පූර්ණ disk එකම මකා දැමීම වැළැක්වීමට එම විකල්පය තෝරන්න.

 ![dual-boot-5](images/dual-boot-5.webp)

සියල්ල හොඳින් පෙනෙන බව තහවුරු කර, සාමාන්‍ය පරිදි ස්ථාපනය අවසන් වන තෙක් රැඳී සිටින්න.
 ![dual-boot-6](images/dual-boot-6.webp)

## ආරම්භයේදී ඔබේ OS එක තේරීම

ඔබට ඇති boot menu එක කුමක්දැයි බැලීමට `omarchy-boot-backend` ධාවනය කරන්න:

- **`systemd-boot`:** Windows තනිවම menu එකේ දිස් වේ. menu එක දිස් නොවන්නේ නම්, පරිගණකය ආරම්භ වන විට `Space` ඔබාගෙන සිටින්න. Windows ලැයිස්තුගත කර නොමැති නම්, ඒ වෙනුවට ඔබේ පරිගණකයේම boot menu එකෙන් Windows Boot Manager තෝරන්න.
- **`limine`:** Windows menu එකට එක් කිරීමට `limine-scan` ධාවනය කරන්න. menu එක විවෘත කිරීමට Limine ආරම්භ වූ වහාම ඕනෑම යතුරක් ඔබන්න.

## BitLocker

disk එක තවමත් BitLocker භාවිතා කරන්නේ නම් ස්ථාපකය නතර වේ. Windows හි, **Control Panel > BitLocker Drive Encryption** තුළ එම disk එකේ සෑම drive එකක් සඳහාම BitLocker අක්‍රිය කරන්න, නැතහොත් **Settings > Privacy & security > Device encryption** අක්‍රිය කරන්න. volume එක හැකිළීමට පෙර එය decrypt කිරීම අවසන් වන තෙක් රැඳී සිටින්න. BitLocker අත්හිටුවීම පමණක් ප්‍රමාණවත් නොවේ.

 ![dual-boot-7](images/dual-boot-7.webp)

ඔබ පසුව BitLocker නැවත සක්‍රිය කරන්නේ නම්, Omarchy හි menu එකෙන් නොව ඔබේ පරිගණකයේම boot menu එකෙන් Windows ආරම්භ කරන්න. Omarchy හි menu එකෙන් ආරම්භ කළ විට, Windows එහි BitLocker ප්‍රතිසාධන යතුර ඉල්ලා සිටියි. තවද Secure Boot සැකසීමට පෙර [BitLocker අත්හිටුවන්න](48-security.md#windows-and-bitlocker).

## Windows නැවත ස්ථාපනය කිරීම

මෙම පරිගණකය Windows සමඟ ලබා දුන්නේ නම්, එහි නිෂ්පාදන යතුර firmware එකේ ගබඩා කර ඇත. එය මුද්‍රණය කිරීමට `omarchy windows key` ධාවනය කරන්න, එවිට ඔබ කවදා හෝ මෙම යන්ත්‍රයේ Windows නැවත ස්ථාපනය කළහොත් එය නැවත සක්‍රිය කළ හැකිය.
