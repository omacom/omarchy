# ද්විත්ව Boot ස්ථාපනය

Windows හෝ වෙනත් ස්ථාපනයන් සමඟ එක් partition එකක Omarchy ස්ථාපනය කිරීමට ඔබට හැකියි.

මෙම ස්ථාපන ක්‍රමය සමඟ තවමත් පෙරනිමියෙන් partition එක සඳහා LUKS encryption ලැබෙන නිසා එය සම්පූර්ණ drive එක භාවිතා කරන ආකාරයට වඩා ඵලදායී ලෙස වෙනස් නොවන අතර, සරලවම disk එකේ free space තිබීම පමණක් අවශ්‍ය වේ.

## Windows තුළ ඉඩ සකස් කිරීම

Windows සමඟ ස්ථාපනය කිරීමට, start menu එකේ `disk management` යැයි type කර **Create and format hard disk partitions** සඳහා වන විකල්පය තෝරන්න.

 ![dual-boot-1](images/dual-boot-1.webp)

Windows BitLocker භාවිතා කරන්නේ නම්, පළමුව [එය අක්‍රිය කරන්න](#bitlocker). ඉන්පසු partition එක මත right-click කර **Shrink Volume** තෝරන්න.

![dual-boot-2](images/dual-boot-2.webp)

 ඔබට volume එක shrink කිරීමට අවශ්‍ය ප්‍රමාණය ඇතුළත් කරන්න. මෙය boot partition එක ඇතුළුව ඔබේ අනාගත Omarchy ස්ථාපනයේ ප්‍රමාණය වන බව සලකන්න.

 ![dual-boot-3](images/dual-boot-3.webp)

ඔබ අවසන් කළ පසු, මෙම උදාහරණයේ අපි Omarchy ස්ථාපනය කරන 50GB කොටස ඇති ආකාරයට මෙවැනි දෙයක් ඔබට පෙනිය යුතුයි.

 ![dual-boot-4](images/dual-boot-4.webp)

## Omarchy ස්ථාපනය කිරීම

Omarchy සඳහා ස්ථාපන ක්‍රියාවලිය ඵලදායී ලෙස සාමාන්‍ය ආකාරයටම සමාන වේ. ඔබ ඔබේ disk එක තේරූ පසු, ඔබට **Free space install** විකල්පය ලැබෙනු ඇත. සම්පූර්ණ disk එක wipe වීම වැළැක්වීමට එම විකල්පය තෝරන්න.

 ![dual-boot-5](images/dual-boot-5.webp)

සියල්ල නිවැරදි බව තහවුරු කර, සාමාන්‍ය පරිදි ස්ථාපනය අවසන් වන තෙක් රැඳී සිටින්න.
 ![dual-boot-6](images/dual-boot-6.webp)

## Boot කිරීමේදී ඔබේ OS එක තේරීම

ඔබට ඇති boot menu එක කුමක්දැයි බැලීමට `omarchy-boot-backend` run කරන්න:

- **`systemd-boot`:** Windows menu එකේ තනිවම දිස් වේ. Menu එක නොපෙනේ නම්, පරිගණකය ආරම්භ වන විට `Space` ඔබාගෙන සිටින්න. Windows ලැයිස්තුගත වී නොමැති නම්, ඒ වෙනුවට ඔබේ පරිගණකයේම boot menu එකෙන් Windows Boot Manager තෝරන්න.
- **`limine`:** Windows menu එකට එක් කිරීමට `limine-scan` run කරන්න. Menu එක විවෘත කිරීමට Limine ආරම්භ වූ වහාම ඕනෑම key එකක් ඔබන්න.

## BitLocker

Disk එක තවමත් BitLocker භාවිතා කරන්නේ නම් installer එක නවතියි. Windows තුළ, එම disk එකේ ඇති සියලුම drive සඳහා **Control Panel > BitLocker Drive Encryption** තුළ BitLocker අක්‍රිය කරන්න, නැතහොත් **Settings > Privacy & security > Device encryption** අක්‍රිය කරන්න. Volume එක shrink කිරීමට පෙර decrypt කිරීම අවසන් වන තෙක් රැඳී සිටින්න. BitLocker suspend කිරීම ප්‍රමාණවත් නොවේ.

 ![dual-boot-7](images/dual-boot-7.webp)

ඔබ පසුව නැවත BitLocker ක්‍රියාත්මක කරන්නේ නම්, Secure Boot සැකසීමට පෙර [එය suspend කරන්න](48-security.md#windows-and-bitlocker).

## Windows නැවත ස්ථාපනය කිරීම

මෙම පරිගණකය Windows සමඟ ලබා දුන් එකක් නම්, එහි product key එක firmware එකේ ගබඩා වී ඇත. එය print කිරීමට `omarchy windows key` run කරන්න, එවිට ඔබ කවදා හෝ මෙම machine එකේ එය නැවත ස්ථාපනය කළහොත් Windows නැවත activate කළ හැකියි.
