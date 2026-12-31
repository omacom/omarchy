# සහාය දක්වන දෘඩාංග සහ අතථ්‍ය යන්ත්‍ර

Intel හෝ AMD ප්‍රොසෙසරයක් ඇති PC එකක, ඔබ [Omarchy ස්ථාපනය කිරීම](02-getting-started.md)හි විස්තර කර ඇති පරිදි x86 ISO එක භාවිතයෙන් Omarchy ස්ථාපනය කරයි. මෙම පරිච්ඡේදය ඉතිරි සියල්ල ආවරණය කරයි: Omarchy සහාය දක්වන ARM යන්ත්‍ර සහ Mac යන්ත්‍ර, එය අතථ්‍ය යන්ත්‍රයක උත්සාහ කරන්නේ කෙසේද, සහ එය තවත් ඉදිරියට ගෙන යන ප්‍රජා ව්‍යාපෘති.

## සහාය දක්වන යන්ත්‍ර

| යන්ත්‍රය | ස්ථාපනය කරන ආකාරය | සටහන් |
| --- | --- | --- |
| Apple Silicon Macs (M1, M2, M3, සහ MacBook Neo) | macOS වෙතින්, macOS අසල | [Apple Silicon සඳහා Omarchy](05-mac-support.md#omarchy-for-apple-silicon) බලන්න |
| Intel Macs | x86 ISO | macOS ප්‍රතිස්ථාපනය කරයි. [Intel Macs](05-mac-support.md#intel-macs) බලන්න |
| NVIDIA RTX Spark laptops | ARM ISO | [පහත](#nvidia-rtx-spark-laptops) බලන්න |
| NVIDIA DGX Spark | ARM ISO | [පහත](#nvidia-dgx-spark) බලන්න |
| Snapdragon laptops | Snapdragon ISO | [පහත](#snapdragon-laptops) බලන්න |
| Raspberry Pi 4 Model B | ARM ISO | Bluetooth සහ 1440p දක්වා වූ සංදර්ශක |

### NVIDIA RTX Spark laptops

ASUS ProArt P14 සහ Dell XPS 16 Creator Edition යන දෙකටම සම්පූර්ණයෙන්ම සහාය දක්වයි. [Omarchy ස්ථාපනය කිරීම](02-getting-started.md)හි ඇති පරිදි ARM ISO එක භාවිතයෙන් ස්ථාපනය කරන්න.

පළමුව laptop එකේ firmware යාවත්කාලීන කරන්න: පූර්ව නිකුතු firmware මත NVIDIA GPU එක ආරම්භ කළ නොහැක, ඒ වෙනුවට desktop එක ඇඳෙන්නේ ප්‍රොසෙසරය විසිනි.

### NVIDIA DGX Spark

DGX Spark එක සම්පූර්ණ Omarchy desktop එක ධාවනය කරයි, එබැවින් එය [දේශීය මාදිලි](32-ai.md#local-models) සඳහා වූ box එකක් ලෙස මෙන්ම ඔබේ එදිනෙදා පරිගණකය ලෙසද භාවිත කළ හැකිය. ARM ISO එක භාවිතයෙන් ස්ථාපනය කරන්න. මෙම යන්ත්‍රයේ suspend සහ hibernation අක්‍රිය කර ඇත, [power, sleep and hibernation](37-system-sleep.md#nvidia-dgx-spark-and-other-gb10-machines) බලන්න.

### Snapdragon laptops

Snapdragon ISO එක භාවිතයෙන් ස්ථාපනය කරන්න. Omarchy ඔබේ මාදිලිය සඳහා ශබ්ද, බැටරි, සහ ග්‍රැෆික් firmware ස්ථාපනය කරයි, එබැවින් එය කිසිදා Windows නොතිබූ යන්ත්‍රයක පවා ක්‍රියා කරයි.

ප්‍රමුඛතම තේරීම් වන්නේ **ASUS Zenbook A14** සහ **Zenbook A16** වන අතර, **Lenovo Yoga Slim 7x** ඊට මදක් පසුපසින් සිටියි. තහවුරු කළ සියලුම මාදිලි:

| පරම්පරාව | මාදිලි |
| --- | --- |
| Snapdragon X2 | Acer Swift Spin 14 AI; Anduril BlueChip; ASUS Zenbook A14 (UX3407NA) සහ Zenbook A16; HP OmniBook Ultra 14 සහ OmniBook X 14 (14-kr1); Lenovo ThinkPad T14s Gen 7, Yoga Slim 7x Gen 11 (14Q8Y11), සහ IdeaPad Slim 5 (15Q8Y11); Microsoft Surface Laptop 8 (13.8" සහ 15") සහ Surface Pro 12th Edition |
| Snapdragon X | Acer Aspire 16 AI; ASUS Zenbook A14 (UX3407QA/RA), Zenbook 14 (UX3480QA), Vivobook S 14, S 15, සහ S 16, සහ ProArt PZ13; Dell XPS 13 9345 (Googlebook ඇතුළුව) සහ Inspiron 14 5441; HP OmniBook X 14 (14-fe0), OmniBook 5, සහ OmniBook 3 (14-hz0 සහ 16-bz0); Lenovo Yoga Slim 7x (Gen 9, 14Q8X9), ThinkPad T14s Gen 6, IdeaPad Slim 5x, සහ IdeaCentre Mini; Microsoft Surface Laptop 7 (13.8" සහ 15"), Surface Pro 11, සහ Surface Pro 12-inch; Samsung Galaxy Book4 Edge 14" සහ 16" |
| Snapdragon 7c+ | HP OmniBook 3 (16-ct0) |

වැඩි විස්තර සඳහා [Are We ARM Yet?](https://arewearmyet.com/) බලන්න.

### Raspberry Pi 4

Raspberry Pi 4 Model B එක ARM ISO එකෙන් Omarchy ධාවනය කරයි, Bluetooth සහ 1440p දක්වා වූ සංදර්ශක සමඟ.

## අතථ්‍ය යන්ත්‍ර

අතථ්‍ය යන්ත්‍රයක් (VM) මඟින් ඔබ දැනටමත් ධාවනය කරන මෙහෙයුම් පද්ධතිය තුළ, ඔබේ disk එකට කිසිවක් ස්ථාපනය නොකර Omarchy උත්සාහ කිරීමට ඔබට ඉඩ ලැබේ.

| කොහේද | කෙසේද |
| --- | --- |
| Apple Silicon Mac | [Omarchy උත්සාහ කරන්න](https://github.com/omacom/try-omarchy) macOS 15 හෝ ඊට නව macOS ඇති ඕනෑම Apple Silicon Mac එකක අතථ්‍ය යන්ත්‍රයක් තුළ Omarchy ධාවනය කරයි, macOS අසල කිසිවක් කොටස් කිරීමට හෝ ස්ථාපනය කිරීමට අවශ්‍ය නොවී |
| VirtualBox | [එය තුළද Omarchy ධාවනය කළ හැකිය](https://github.com/omacom/omarchy/discussions/176), නමුත් කාර්ය සාධනය බොහෝ විට එතරම් හොඳ නොවනු ඇත |
| VMware Workstation on Windows 11 | [Omarchy එය තුළද සකසා ඇත](https://github.com/omacom/omarchy/discussions/572) |

ස්ථාපනය නොකර සැබෑ PC එකකද ඔබට Omarchy උත්සාහ කළ හැකිය: [Omarchy ස්ථාපනය කිරීම](02-getting-started.md)හි විස්තර කර ඇති පරිදි ස්ථාපකයේ පිළිගැනීමේ තිරයේ `Space` ඔබන්න.

## ප්‍රජා ව්‍යාපෘති

මේවා සාදා ඇත්තේ Omarchy විසින්ම නොව, ප්‍රජාවේ සාමාජිකයන් විසිනි.

### Steam Deck

Steam Deck එක Arch මත ධාවනය වේ, එනම් ඔබට ඔබේ Steam Deck එකේ Omarchy ධාවනය කළ හැකිය. Altynbek Orumbayev සතුව [එය කරන ආකාරය පැහැදිලි කරන සම්පූර්ණ සැකසුම් ස්ක්‍රිප්ට් එකක්](https://github.com/aorumbayev/deckarchy) ඇත. ඒක කොච්චර නියමද!

### NixOS

Omarchy ඇත්ත වශයෙන්ම Arch + Hyprland ය, නමුත් Henry Sipp [සැකසුමේ සාරය NixOS වෙත ගෙන ගොස් ඇත](https://github.com/henrysipp/omarchy-nix). ඉතින් ඔබ nix-pilled වී ඇත්නම්, මෙය හොඳ ආරම්භක ස්ථානයකි. එය නවතම Omarchy වෙනස්කම් සමඟ යාවත්කාලීනව පවතීද නැද්ද යන්න සහතික නැත, නමුත් කෙසේ හෝ එය තරමක් නියමයි!

## වෙනත් යමක්!

ඔබ මෙහි ආවරණය නොවන වින්‍යාසයක Omarchy ධාවනය කිරීමට උත්සාහ කරන්නේ නම්, [ප්‍රජා Discord](https://discord.gg/tXFUdasqhY) එකේ #omarchy-on-other නාලිකාවට එක්වන්න.
