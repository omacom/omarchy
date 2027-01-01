# සහාය දක්වන දෘඪාංග සහ අතථ්‍ය යන්ත්‍ර

Intel හෝ AMD processor එකක් ඇති PC එකක, ඔබ Omarchy ස්ථාපනය කරන්නේ x86 ISO එකෙන්, [Omarchy ස්ථාපනය කිරීම](02-getting-started.md) හි විස්තර කර ඇති පරිදිය. මෙම පරිච්ඡේදය ඉතිරි සියල්ල ආවරණය කරයි: Omarchy සහාය දක්වන ARM යන්ත්‍ර සහ Macs, සහ එය virtual machine එකක අත්හදා බලන ආකාරය.

## සහාය දක්වන යන්ත්‍ර

| යන්ත්‍රය | ස්ථාපනය කරන ආකාරය | සටහන් |
| --- | --- | --- |
| Apple Silicon Macs (M1, M2, M3, සහ MacBook Neo) | macOS වෙතින්, macOS අසලින් | [Apple Silicon සඳහා Omarchy](05-mac-support.md#omarchy-for-apple-silicon) බලන්න |
| Intel Macs | x86 ISO | macOS ප්‍රතිස්ථාපනය කරයි. [Intel Macs](05-mac-support.md#intel-macs) බලන්න |
| NVIDIA RTX Spark laptops | ARM ISO | [පහත](#nvidia-rtx-spark-laptops) බලන්න |
| NVIDIA DGX Spark | ARM ISO | [පහත](#nvidia-dgx-spark) බලන්න |
| Snapdragon laptops | Snapdragon ISO | [පහත](#snapdragon-laptops) බලන්න |
| Raspberry Pi 4 Model B | ARM ISO | Bluetooth සහ 1440p දක්වා displays |

### NVIDIA RTX Spark laptops

ASUS ProArt P14 සහ Dell XPS 16 Creator Edition සම්පූර්ණයෙන්ම සහාය දක්වයි. [Omarchy ස්ථාපනය කිරීම](02-getting-started.md) හි මෙන්, ARM ISO එකෙන් ස්ථාපනය කරන්න. MSI, Lenovo, සහ HP වෙතින් ලැබෙන RTX Spark යන්ත්‍රත් ඉක්මනින්ම සහතික කර ගැනීමට අපි වැඩ කරමින් සිටිමු.

මුලින්ම laptop එකේ firmware යාවත්කාලීන කරන්න: pre-release firmware වල NVIDIA GPU එක ආරම්භ විය නොහැක, ඒ වෙනුවට desktop එක processor එකෙන් ඇඳ දක්වනු ලැබේ.

### NVIDIA DGX Spark

DGX Spark සම්පූර්ණ Omarchy desktop එක ධාවනය කරයි, එබැවින් එය ඔබේ එදිනෙදා පරිගණකය මෙන්ම [දේශීය models](32-ai.md#local-models) සඳහා වූ box එකක්ද විය හැක. ARM ISO එකෙන් ස්ථාපනය කරන්න. මෙම යන්ත්‍රයේ suspend සහ hibernation අක්‍රිය කර ඇත, [බලය, නින්ද සහ hibernation](37-system-sleep.md#nvidia-dgx-spark-and-other-gb10-machines) බලන්න.

### Snapdragon laptops

Snapdragon ISO එකෙන් ස්ථාපනය කරන්න. Omarchy ඔබේ model එක සඳහා sound, battery, සහ graphics firmware ස්ථාපනය කරයි, එබැවින් Windows කිසිදා නොතිබූ යන්ත්‍රයක පවා එය ක්‍රියා කරයි.

ප්‍රමුඛතම තේරීම් වන්නේ **ASUS Zenbook A14** සහ **Zenbook A16**, සහ **Lenovo Yoga Slim 7x** ය. සියලුම තහවුරු කළ models:

| පරම්පරාව | Models |
| --- | --- |
| Snapdragon X2 | Acer Swift Spin 14 AI; Anduril BlueChip; ASUS Zenbook A14 (UX3407NA) සහ Zenbook A16; HP OmniBook Ultra 14 සහ OmniBook X 14 (14-kr1); Lenovo ThinkPad T14s Gen 7, Yoga Slim 7x Gen 11 (14Q8Y11), සහ IdeaPad Slim 5 (15Q8Y11); Microsoft Surface Laptop 8 (13.8" සහ 15") සහ Surface Pro 12th Edition |
| Snapdragon X | Acer Aspire 16 AI; ASUS Zenbook A14 (UX3407QA/RA), Zenbook 14 (UX3480QA), Vivobook S 14, S 15, සහ S 16, සහ ProArt PZ13; Dell XPS 13 9345 (Googlebook ඇතුළුව) සහ Inspiron 14 5441; HP OmniBook X 14 (14-fe0), OmniBook 5, සහ OmniBook 3 (14-hz0 සහ 16-bz0); Lenovo Yoga Slim 7x (Gen 9, 14Q8X9), ThinkPad T14s Gen 6, IdeaPad Slim 5x, සහ IdeaCentre Mini; Microsoft Surface Laptop 7 (13.8" සහ 15"), Surface Pro 11, සහ Surface Pro 12-inch; Samsung Galaxy Book4 Edge 14" සහ 16" |
| Snapdragon 7c+ | HP OmniBook 3 (16-ct0) |

වැඩි විස්තර සඳහා [Are We ARM Yet?](https://arewearmyet.com/) බලන්න.

### Raspberry Pi 4

Raspberry Pi 4 Model B, Bluetooth සහ 1440p දක්වා displays සමඟ, ARM ISO එකෙන් Omarchy ධාවනය කරයි.

## අතථ්‍ය යන්ත්‍ර

Virtual machine (VM) එකක් මඟින්, ඔබේ disk එකට කිසිවක් ස්ථාපනය නොකර, ඔබ දැනටමත් ධාවනය කරන operating system එක තුළ Omarchy අත්හදා බැලීමට ඔබට ඉඩ ලැබේ.

| කොහෙද | ආකාරය |
| --- | --- |
| Apple Silicon Mac | [Try Omarchy](https://github.com/omacom/try-omarchy) macOS 15 හෝ ඊට නව ඕනෑම Apple Silicon Mac එකක virtual machine එකක Omarchy ධාවනය කරයි, macOS අසල partition කිරීමට හෝ ස්ථාපනය කිරීමට කිසිවක් නැත |
| VirtualBox | [ඔබට එය තුළත් Omarchy ධාවනය කළ හැක](https://github.com/omacom/omarchy/discussions/176), නමුත් performance බොහෝ විට එතරම් හොඳ නොවනු ඇත |
| Windows 11 හි VMware Workstation | [Omarchy එය තුළත් සකසා ඇත](https://github.com/omacom/omarchy/discussions/572) |

දැනටමත් Omarchy හිද? Omamox එය තුළ තවත් Omarchy යන්ත්‍ර ධාවනය කරයි, එය යමක් අත්හදා බැලීමට හෝ agent කෙනෙකුට ඔහුටම අයත් පරිගණකයක් ලබා දීමට ප්‍රයෝජනවත්ය. එය `omarchy pkg add omamox` මඟින් ස්ථාපනය කරන්න, ඉන්පසු `omarchy vm open` ධාවනය කරන්න.

ඔබට සැබෑ PC එකක එය ස්ථාපනය නොකරත් Omarchy අත්හදා බැලිය හැක: [Omarchy ස්ථාපනය කිරීම](02-getting-started.md) හි විස්තර කර ඇති පරිදි, installer එකේ welcome screen එකේ `Space` ඔබන්න.

## වෙනත් දෙයක්!

මෙහි ආවරණය නොවන configuration එකක Omarchy ධාවනය කිරීමට ඔබ උත්සාහ කරන්නේ නම්, [ප්‍රජා Discord](https://discord.gg/tXFUdasqhY) හි #omarchy-on-other channel එකට සම්බන්ධ වන්න.
