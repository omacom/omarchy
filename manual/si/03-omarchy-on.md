# සහාය දක්වන දෘඪාංග සහ අතථ්‍ය යන්ත්‍ර

Intel හෝ AMD processor එකක් ඇති PC එකක, ඔබ [Omarchy ස්ථාපනය කිරීම](02-getting-started.md) හි විස්තර කර ඇති පරිදි x86 ISO එකෙන් Omarchy ස්ථාපනය කරයි. මෙම පරිච්ඡේදය ඉතිරි සියල්ල ආවරණය කරයි: Omarchy සහාය දක්වන ARM යන්ත්‍ර සහ Macs, අතථ්‍ය යන්ත්‍රයක එය උත්සාහ කර බලන ආකාරය, සහ එය තවත් ඉදිරියට ගෙන යන ප්‍රජා ව්‍යාපෘති.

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

ASUS ProArt P14 සහ Dell XPS 16 Creator Edition සඳහා සම්පූර්ණයෙන්ම සහාය දක්වයි. [Omarchy ස්ථාපනය කිරීම](02-getting-started.md) හි ඇති පරිදි ARM ISO එකෙන් ස්ථාපනය කරන්න.

පළමුව laptop එකේ firmware යාවත්කාලීන කරන්න: පූර්ව-නිකුතු firmware මත NVIDIA GPU එක ආරම්භ විය නොහැක, desktop එක ඒ වෙනුවට processor එකෙන් ඇඳ දැක්වේ.

### NVIDIA DGX Spark

DGX Spark සම්පූර්ණ Omarchy desktop එක ධාවනය කරයි, එබැවින් එය [දේශීය මොඩල](32-ai.md#local-models) සඳහා වූ box එකක් මෙන්ම ඔබේ එදිනෙදා පරිගණකය ද විය හැකිය. ARM ISO එකෙන් ස්ථාපනය කරන්න. මෙම යන්ත්‍රයේ Suspend සහ hibernation අක්‍රිය කර ඇත, [බලය, නින්ද සහ hibernation](37-system-sleep.md#nvidia-dgx-spark-and-other-gb10-machines) බලන්න.

### Snapdragon laptops

Snapdragon ISO එකෙන් ස්ථාපනය කරන්න. Omarchy ඔබේ මොඩලය සඳහා sound, battery, සහ graphics firmware ස්ථාපනය කරයි, එබැවින් කවදාවත් Windows නොතිබූ යන්ත්‍රයක පවා එය වැඩ කරයි.

| කොපමණ හොඳින්ද | මොඩල |
| --- | --- |
| හොඳින්ම සහාය දක්වන | ASUS Zenbook A14 සහ Zenbook A16 |
| ඊටම පිටුපසින් | Lenovo Yoga Slim 7x |
| මේවාත් වැඩ කරයි | ASUS Zenbook 14, Vivobook S 15 සහ S 16, සහ ProArt PZ13; Lenovo IdeaPad Slim 5x සහ IdeaCentre Mini; Microsoft Surface Laptop 7, Surface Laptop 8, සහ Surface Pro 11; HP OmniBook X 14 සහ OmniBook 3; Acer Aspire 16 AI; Samsung Galaxy Book4 Edge 14; Anduril BlueChip |

වැඩි විස්තර සඳහා [Are We ARM Yet?](https://arewearmyet.com/) බලන්න.

### Raspberry Pi 4

Raspberry Pi 4 Model B, Bluetooth සහ 1440p දක්වා displays සමඟ ARM ISO එකෙන් Omarchy ධාවනය කරයි.

## අතථ්‍ය යන්ත්‍ර

අතථ්‍ය යන්ත්‍රයක් (VM) මඟින් ඔබේ disk එකට කිසිවක් ස්ථාපනය නොකර, ඔබ දැනටමත් ධාවනය කරන මෙහෙයුම් පද්ධතිය තුළම Omarchy උත්සාහ කර බැලීමට ඔබට ඉඩ සලසයි.

| කොහේද | ආකාරය |
| --- | --- |
| Apple Silicon Mac | macOS 15 හෝ ඊට අලුත් සංස්කරණයක් ඇති ඕනෑම Apple Silicon Mac එකක, macOS අසල partition කිරීමට හෝ ස්ථාපනය කිරීමට කිසිවක් නොමැතිව, [Try Omarchy](https://github.com/omacom/try-omarchy) අතථ්‍ය යන්ත්‍රයක Omarchy ධාවනය කරයි |
| VirtualBox | [ඔබට එය තුළත් Omarchy ධාවනය කළ හැකිය](https://github.com/omacom/omarchy/discussions/176), නමුත් කාර්ය සාධනය බොහෝවිට එතරම් හොඳ නොවනු ඇත |
| Windows 11 මත VMware Workstation | [එය තුළත් Omarchy සකසා ඇත](https://github.com/omacom/omarchy/discussions/572) |

ඔබට එය ස්ථාපනය නොකර සැබෑ PC එකකත් Omarchy උත්සාහ කර බැලිය හැකිය: [Omarchy ස්ථාපනය කිරීම](02-getting-started.md) හි විස්තර කර ඇති පරිදි, installer එකේ welcome screen එකේ `Space` ඔබන්න.

## ප්‍රජා ව්‍යාපෘති

මේවා සාදා ඇත්තේ Omarchy විසින්ම නොව, ප්‍රජාවේ සාමාජිකයන් විසිනි.

### Steam Deck

Steam Deck ධාවනය වන්නේ Arch මතය, එහි අර්ථය ඔබට ඔබේ Steam Deck එක මත Omarchy ධාවනය කළ හැකි බවයි. Altynbek Orumbayev සතුව [එය කරන ආකාරය පිළිබඳ සම්පූර්ණ setup script එකක් සහ පැහැදිලි කිරීමක්](https://github.com/aorumbayev/deckarchy) ඇත. ඒක කොච්චර නියමද!

### NixOS

Omarchy ඇත්ත වශයෙන්ම Arch + Hyprland ය, නමුත් Henry Sipp [මෙම සැකසුමේ සාරය NixOS වෙත port කර ඇත](https://github.com/henrysipp/omarchy-nix). ඉතින් ඔබ nix-pilled වී ඇත්නම්, මෙන්න හොඳ ආරම්භක ස්ථානයක්. එය නවතම Omarchy වෙනස්කම් සමඟ යාවත්කාලීනව පවතියිද නැද්ද යන්න විශ්වාස නැත, නමුත් කෙසේ වෙතත් එය හරිම නියමයි!

## වෙනත් දෙයක්!

ඔබ මෙහි ආවරණය නොවන සැකසුමක Omarchy ධාවනය කිරීමට උත්සාහ කරන්නේ නම්, [ප්‍රජා Discord](https://discord.gg/tXFUdasqhY) එකේ #omarchy-on-other channel එකට එකතු වන්න.
