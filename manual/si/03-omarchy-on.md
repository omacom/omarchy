# සහය දක්වන Hardware සහ Virtual Machines

Intel හෝ AMD processor එකක් ඇති PC එකක, ඔබ [Omarchy ස්ථාපනය කිරීම](02-getting-started.md) හි විස්තර කර ඇති පරිදි x86 ISO එකෙන් Omarchy ස්ථාපනය කරයි. මෙම පරිච්ඡේදය ඉතිරි සියල්ල ආවරණය කරයි: Omarchy සහය දක්වන ARM යන්ත්‍ර සහ Macs, virtual machine එකක එය අත්හදා බලන ආකාරය, සහ එය තවත් ඉදිරියට ගෙන යන ප්‍රජා ව්‍යාපෘති.

## සහය දක්වන යන්ත්‍ර

| යන්ත්‍රය | ස්ථාපනය කරන ආකාරය | සටහන් |
| --- | --- | --- |
| Apple Silicon Macs (M1, M2, M3, සහ MacBook Neo) | macOS වෙතින්, macOS අසලින් | [Apple Silicon සඳහා Omarchy](05-mac-support.md#omarchy-for-apple-silicon) බලන්න |
| Intel Macs | x86 ISO | macOS වෙනුවට ආදේශ වේ. [Intel Macs](05-mac-support.md#intel-macs) බලන්න |
| NVIDIA RTX Spark ලැප්ටොප් | ARM ISO | [පහත](#nvidia-rtx-spark-laptops) බලන්න |
| NVIDIA DGX Spark | ARM ISO | [පහත](#nvidia-dgx-spark) බලන්න |
| Snapdragon ලැප්ටොප් | Snapdragon ISO | [පහත](#snapdragon-laptops) බලන්න |
| Raspberry Pi 4 Model B | ARM ISO | Bluetooth සහ 1440p දක්වා displays |

### NVIDIA RTX Spark ලැප්ටොප්

ASUS ProArt P14 සහ Dell XPS 16 Creator Edition වලට සම්පූර්ණයෙන්ම සහය දක්වයි. [Omarchy ස්ථාපනය කිරීම](02-getting-started.md) හි මෙන් ARM ISO එකෙන් ස්ථාපනය කරන්න.

මුලින්ම ලැප්ටොප් එකේ firmware එක update කරන්න: pre-release firmware මත NVIDIA GPU එක ආරම්භ විය නොහැක, ඒ වෙනුවට desktop එක processor එකෙන් ඇඳ දක්වනු ලැබේ.

### NVIDIA DGX Spark

DGX Spark සම්පූර්ණ Omarchy desktop එක ධාවනය කරයි, එබැවින් එය [local models](32-ai.md#local-models) සඳහා වූ box එකක් මෙන්ම ඔබේ එදිනෙදා පරිගණකය ද විය හැක. ARM ISO එකෙන් ස්ථාපනය කරන්න. මෙම යන්ත්‍රයේ suspend සහ hibernation අක්‍රිය කර ඇත, [බලය, නින්ද සහ hibernation](37-system-sleep.md#nvidia-dgx-spark-and-other-gb10-machines) බලන්න.

### Snapdragon ලැප්ටොප්

Snapdragon ISO එකෙන් ස්ථාපනය කරන්න. Omarchy ඔබේ මාදිලිය සඳහා ශබ්ද, බැටරි, සහ graphics firmware ස්ථාපනය කරයි, එබැවින් එය කිසිදා Windows නොතිබූ යන්ත්‍රයක පවා ක්‍රියා කරයි.

ප්‍රමුඛතම තේරීම් වන්නේ **ASUS Zenbook A14** සහ **Zenbook A16**, ඊටම පිටුපසින් **Lenovo Yoga Slim 7x** ඇත. තහවුරු කළ සියලුම මාදිලි:

| පරම්පරාව | මාදිලි |
| --- | --- |
| Snapdragon X2 | Acer Swift Spin 14 AI; Anduril BlueChip; ASUS Zenbook A14 (UX3407NA) සහ Zenbook A16; HP OmniBook Ultra 14 සහ OmniBook X 14 (14-kr1); Lenovo ThinkPad T14s Gen 7 සහ Yoga Slim 7 (14Q8Y11); Microsoft Surface Laptop 8 (13.8" සහ 15") සහ Surface Pro 12th Edition |
| Snapdragon X | Acer Aspire 16 AI; ASUS Zenbook A14 (UX3407QA/RA), Zenbook 14 (UX3480QA), Vivobook S 14, S 15, සහ S 16, සහ ProArt PZ13; Dell XPS 13 9345 (Googlebook ඇතුළුව) සහ Inspiron 14 5441; HP OmniBook X 14 (14-fe0), OmniBook 5, සහ OmniBook 3; Lenovo Yoga Slim 7x, ThinkPad T14s Gen 6, IdeaPad Slim 5x, සහ IdeaCentre Mini; Microsoft Surface Laptop 7 (13.8" සහ 15"), Surface Pro 11, සහ Surface Pro 12-inch; Samsung Galaxy Book4 Edge 14" සහ 16" |
| Snapdragon 7c+ | HP OmniBook 3 (16-ct0) |

වැඩි විස්තර සඳහා [Are We ARM Yet?](https://arewearmyet.com/) බලන්න.

### Raspberry Pi 4

Raspberry Pi 4 Model B, Bluetooth සහ 1440p දක්වා displays සමඟ ARM ISO එකෙන් Omarchy ධාවනය කරයි.

## Virtual machines

virtual machine (VM) එකක් මඟින් ඔබේ disk එකට කිසිවක් ස්ථාපනය නොකර, ඔබ දැනටමත් ධාවනය කරන මෙහෙයුම් පද්ධතිය තුළ Omarchy අත්හදා බැලීමට ඔබට ඉඩ සලසයි.

| කොහෙද | ආකාරය |
| --- | --- |
| Apple Silicon Mac | [Try Omarchy](https://github.com/omacom/try-omarchy) මඟින් macOS 15 හෝ ඊට අලුත් ඕනෑම Apple Silicon Mac එකක, macOS අසල partition කිරීමට හෝ ස්ථාපනය කිරීමට කිසිවක් නැතිව, virtual machine එකක Omarchy ධාවනය කරයි |
| VirtualBox | [ඔබට එය තුළත් Omarchy ධාවනය කළ හැක](https://github.com/omacom/omarchy/discussions/176), නමුත් කාර්ය සාධනය බොහෝ විට එතරම් හොඳ නොවනු ඇත |
| Windows 11 මත VMware Workstation | [Omarchy ඒ තුළත් සකසා ඇත](https://github.com/omacom/omarchy/discussions/572) |

ඔබට සැබෑ PC එකක එය ස්ථාපනය නොකරත් Omarchy අත්හදා බැලිය හැක: [Omarchy ස්ථාපනය කිරීම](02-getting-started.md) හි විස්තර කර ඇති පරිදි installer එකේ welcome screen එකේ `Space` ඔබන්න.

## ප්‍රජා ව්‍යාපෘති

මේවා සාදා ඇත්තේ Omarchy විසින්ම නොව, ප්‍රජාවේ සාමාජිකයන් විසිනි.

### Steam Deck

Steam Deck Arch මත ධාවනය වේ, එයින් අදහස් වන්නේ ඔබට ඔබේ Steam Deck මත Omarchy ධාවනය කළ හැකි බවයි. Altynbek Orumbayev සතුව [එය කරන ආකාරය පිළිබඳ සම්පූර්ණ setup script එකක් සහ පැහැදිලි කිරීමක්](https://github.com/aorumbayev/deckarchy) ඇත. එය කොතරම් අපූරුද!

### NixOS

Omarchy ඇත්ත වශයෙන්ම Arch + Hyprland වේ, නමුත් Henry Sipp විසින් [setup එකේ හරය NixOS වෙත port කර ඇත](https://github.com/henrysipp/omarchy-nix). එබැවින් ඔබ nix-pilled වී ඇත්නම්, මෙන්න හොඳ ආරම්භක ස්ථානයක්. එය නවතම Omarchy වෙනස්කම් සමඟ යාවත්කාලීනව පැවතිය හැක හෝ නොපැවතිය හැක, නමුත් කෙසේ වෙතත් එය ඉතා අපූරුයි!

## වෙනත් දෙයක්!

මෙහි ආවරණය නොවන configuration එකක Omarchy ධාවනය කිරීමට ඔබ උත්සාහ කරන්නේ නම්, [ප්‍රජා Discord](https://discord.gg/tXFUdasqhY) හි #omarchy-on-other channel එකට සම්බන්ධ වන්න.
