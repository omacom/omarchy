# Mac සහාය

## Apple Silicon සඳහා Omarchy

Apple Silicon සඳහා Omarchy යනු නිල Omacom විසඳුමක් වන අතර, එය මුලින්ම නිකුත් වූයේ Omarchy 4.5 සමඟයි. එය macOS අසලින්ම ස්ථාපනය වන අතර, ඔබේ Mac එක ආරම්භ වන විට ඒ දෙකෙන් එකක් ඔබ තෝරා ගනී.

Omarchy Mac ගැන දැනුම්දීමක් ලැබුණාද? [Omarchy Mac වෙතින් එන විට](#coming-from-omarchy-mac) වෙත යන්න.

එය මෙම Mac යන්ත්‍රවල ක්‍රියාත්මක වේ:

| Mac | චිපයන් |
| --- | --- |
| MacBook Air | M1, M2, M3 |
| MacBook Pro | M1, M1 Pro, M1 Max, M2, M2 Pro, M2 Max, M3, M3 Pro, M3 Max |
| MacBook Neo | A18 Pro |
| Mac mini | M1, M2, M2 Pro |
| Mac Studio | M1 Max, M1 Ultra, M2 Max, M2 Ultra |
| iMac | M1, M3 |
| Mac Pro | M2 Ultra |

M4 සහ ඊට අලුත් Mac යන්ත්‍රවලට තවම සහාය නොදක්වයි. M4 සහාය edge channel එකේ පරීක්ෂා කරමින් පවතින අතර ඊළඟට පැමිණේ. ස්ථාපකය කිසිවක් වෙනස් කිරීමට පෙර ඔබේ Mac එක පරීක්ෂා කරයි.

M4 සහ ඊට අලුත් ඒවා ඇතුළුව ඕනෑම Apple Silicon Mac එකක, [Try Omarchy](https://github.com/omacom/try-omarchy) සමඟ virtual machine එකක Omarchy ක්‍රියාත්මක කළ හැකිය.

### ඔබට අවශ්‍ය දේ

- macOS 15 Sequoia හෝ ඊට පසු සංස්කරණයක්, සහ administrator ගිණුමක්
- Omarchy සඳහා නිදහස් disk ඉඩ. ස්ථාපකය ප්‍රමාණයක් යෝජනා කරන අතර එය වෙනස් කිරීමට ඔබට ඉඩ දෙයි.
- ඔබේ Mac එකේ backup එකක්, විදුලි බලය, සහ අන්තර්ජාල සම්බන්ධතාවයක්. ස්ථාපනයේදී gigabytes කිහිපයක් බාගැනේ.

### ස්ථාපනය කිරීම

ඔබ ස්ථාපනය කරන්නේ macOS වෙතින්ය. [Homebrew](https://brew.sh) සමඟ Omarchy Installer එක ස්ථාපනය කරන්න:

```sh
brew install omacom/mac/omarchy
```

හෝ [omarchy.org](https://omarchy.org/#install) වෙතින් Omarchy Installer එක බාගෙන එය විවෘත කරන්න.

ස්ථාපකය ඔබේ Mac එක පරීක්ෂා කරයි, සැලැස්ම ඔබට පෙන්වයි, සහ macOS partition එක හැකිළීමෙන් Omarchy සඳහා ඉඩ සාදයි. macOS disk එකේම රැඳෙන අතර USB drive එකක් අවශ්‍ය නැත. පළමු අදියර අවසන් වූ විට, macOS Recovery තුළ සැකසීම අවසන් කරන ආකාරය එය ඔබට පියවරෙන් පියවර කියා දෙයි: shut down කරන්න, "Loading startup options" දිස්වන තුරු power button එක ඔබාගෙන සිටින්න, Omarchy තෝරන්න, සහ පියවර අනුගමනය කරන්න.

පළමු වරට ආරම්භ වන විට, Omarchy එහි disk එක encrypt කරන password එකක් ඉල්ලයි. recovery key එකක් නැත: password එක අමතක වුවහොත්, ඔබේ Omarchy ගොනු නැවත ලබා ගත නොහැක.

පසුව Omarchy සහ macOS අතර මාරු වීමට, shut down කරන්න, ඉන්පසු startup options දිස්වන තුරු power button එක ඔබාගෙන සිට එකක් තෝරන්න.

### Omarchy Mac වෙතින් එන විට

Omarchy Mac දැන් Apple Silicon සඳහා Omarchy හි කොටසක් වන අතර, එය ක්‍රියාත්මක වූ සෑම Mac එකකටම සහාය දක්වයි. ඔබේ වත්මන් ස්ථාපනය දිගටම ක්‍රියාත්මක වන අතර, එහි system packages තවම update වේ, නමුත් එයට තවත් Omarchy updates නොලැබේ. අවසන් දිනයක් නැත, එම ස්ථානයේම සිදු කරන upgrade එකක්ද නැත: ඔබ backup කර, පැරණි ස්ථාපනය ඉවත් කර, අලුතින් ස්ථාපනය කර, restore කරයි. 2 සිට 5 දක්වා පියවර සිදුවන්නේ macOS තුළ බැවින්, ඔබ restart කිරීමට පෙර මෙම පිටුව ඔබේ දුරකථනයේ විවෘත කරන්න.

1. **Omarchy වෙතින්, Mac එකෙන් පිටතට backup කරන්න.** පැරණි ස්ථාපනය ඉවත් කිරීමෙන් එය මැකී යන අතර, macOS හට Omarchy disk එක කියවිය නොහැක. SSH සහ GPG keys, browser profiles සහ push නොකළ වැඩ ඇතුළුව, ඔබේ home folder එක external drive එකකට හෝ වෙනත් පරිගණකයකට පිටපත් කරන්න. `pacman -Qqe > ~/packages.txt` සමඟ ඔබේ package list එක සුරකින්න. ඉවත් කිරීම සහ ස්ථාපනය කිරීම යන දෙකෙන්ම එහි disk එක resize වන බැවින්, macOS ද backup කරන්න.
2. **ඔබේ Mac එක macOS තුළ ආරම්භ කරන්න.** Shut down කරන්න, startup options දිස්වන තුරු power button එක ඔබාගෙන සිටින්න, සහ macOS තෝරන්න.
3. **[ස්ථාපනය කිරීම](#installing) තුළ පෙන්වා ඇති පරිදි Omarchy Installer එක ස්ථාපනය කරන්න**.
4. **පැරණි ස්ථාපනය ඉවත් කරන්න.** Omarchy Installer එක විවෘත කර Installation > Remove Omarchy තෝරන්න. එය මකන දේ පෙන්වන අතර ඉඩ macOS වෙත ආපසු ලබා දෙයි. එය ඔබේ ස්ථාපනය හඳුනා නොගන්නේ නම්, disk එක වෙනස් නොකර එය නතර වේ. අතින් partitions මැකීමෙන් macOS මැකී යා හැකි බැවින්, ඒ වෙනුවට [Discord](https://discord.gg/tXFUdasqhY) තුළ උදව් ඉල්ලන්න.
5. **ස්ථාපකය සමඟ Apple Silicon සඳහා Omarchy ස්ථාපනය කරන්න**.
6. **ඔබේ ගොනු restore කරන්න.** පැරණි සැකසීම්වලට නව defaults අභිබවා යා හැකි බැවින්, `~/.config` සියල්ලම අලුත් defaults මතට පිටපත් කිරීම වෙනුවට, ඔබේ සැකසීම් ටිකෙන් ටික ආපසු ගෙන එන්න.

### දැන ගැනීම හොඳයි

- M1 සහ M2 MacBook යන්ත්‍රවල, පියන විවෘත කිරීමෙන් හෝ power button එක එබීමෙන් sleep වෙතින් අවදි වන්න.
- Apple Silicon සඳහා Omarchy සතුව අනෙකුත් සෑම Omarchy යන්ත්‍රයකම මෙන් stable channel එකක් ඇත. Omarchy menu එකේ _Update > Channel_ යටතේ මාරු වන්න.
- ප්‍රශ්න හෝ ගැටලු: අපගේ [Discord](https://discord.gg/tXFUdasqhY) තුළ අසන්න.

[ස්ථාපකයේ README](https://github.com/omacom/omarchy-mac-installer#readme) එක release channels, ස්ථාපකය update කිරීම සහ Omarchy ඉවත් කිරීම ආවරණය කරයි.

## Intel Mac යන්ත්‍ර

සරල පරීක්ෂණයකදී, Omarchy ස්ථාපනය කිරීමෙන් පමණක් 2019 MacBook Pro එකක 36% ක කාර්ය සාධන වාසියක් ලබා ගැනීමට අපට හැකි විය.

 ![macbook-omarchy](images/macbook-omarchy.webp)

### Mac මත Omarchy ස්ථාපනය කිරීම

මේ මොහොතේ Omarchy සහාය දක්වන්නේ ස්ථාපනය කර ඇති **එකම** OS එක වීමට පමණි. ස්ථාපනය අතරතුර, drive එක wiped වන අතර MacOS තවදුරටත් boot කළ නොහැකි වනු ඇත.

ඔබ කැමති නම් පසුව Internet Recovery හරහා එය තවමත් restore කළ හැකිය.

මෙම කොටස සඳහා, ඔබ දැනටමත් [ආරම්භ කිරීම](02-getting-started.md) සමාලෝචනය කර ඔබේ USB drive එක සූදානම් කර ඇති බව අපි උපකල්පනය කරමු. ඔබ එසේ කර නැත්නම් දැන්ම ඉදිරියට ගොස් එය කරන්න.

#### Secure Boot අක්‍රිය කිරීම

bootable USB එක මෙන්ම OS එකද boot කිරීමට හැකි වීම සඳහා Apple හි Secure Boot අක්‍රිය කිරීම අවශ්‍යයි. එය අක්‍රිය කිරීමට, පහත දේ කරන්න:

1. ඔබේ Mac එක turn off කරන්න
2. එය turn on කර loading screen එක දිස්වන තුරු _වහාම_ Command-R ඔබාගෙන සිටින්න
3. ඔබේ user තෝරන්න සහ ඉල්ලුවහොත් ඔබේ password එක ඇතුළත් කරන්න
4. recovery screen එකට පැමිණි පසු, menubar එකෙන් **Utilities > Startup Security Utility** තෝරන්න
5. authenticate කිරීමට ඉල්ලූ විට ඔබේ password එක ඇතුළත් කරන්න
6. Secure Boot options වෙතින් "No Security" තෝරන්න
7. External Boot options වෙතින් "Allow booting from external or removable media" තෝරන්න

#### ස්ථාපනය ආරම්භ කිරීම

1. USB drive එක ඇතුළු කරන්න
2. ඔබේ Mac එක restart කර boot devices තිරයක් දකින තුරු _වහාම_ Option ඔබාගෙන සිටින්න
3. තැඹිලි පැහැති EFI Boot device එක තෝරන්න
4. [සාමාන්‍ය පරිදි ස්ථාපනය](02-getting-started.md) සමඟ ඉදිරියට යන්න

ස්ථාපකය Mac hardware හඳුනාගෙන අවශ්‍ය නිවැරදි කිරීම් ස්වයංක්‍රීයව යොදයි: Broadcom Wi-Fi drivers සහ firmware, Broadcom 1570 එකක් ඇති යන්ත්‍රවල FaceTime HD camera driver එක (ස්ථාපකය offline ක්‍රියාත්මක වන බැවින්, එහි firmware එක Mac එක online වූ පසු Apple වෙතින් බාගැනේ), එය අවශ්‍ය MacBook මාදිලිවල SPI keyboard driver එක, සහ එම මාදිලි සඳහාම NVMe suspend නිවැරදි කිරීම.

### දන්නා සීමාවන්

ප්‍රජාවේ සාමාජිකයින් මෙම අභියෝග සඳහා විසඳුම් වෙනුවෙන් නිරන්තරයෙන් වැඩ කරමින් සිටින බැවින්, මේවා ඔබට ගැටලුකාරී නම්, අපගේ [Discord](https://discord.gg/tXFUdasqhY) තුළ #omarchy-on-other හා සම්බන්ධ වී මේවා විසඳීම සඳහා යාවත්කාලීන ක්‍රම කිසිවක් තිබේදැයි බලන්න.

#### FaceTime HD Camera

camera driver එක load වී තිබියදී Mac එක hibernate වුවහොත් එම driver එක යන්ත්‍රය hang කරන බැවින්, එය පළමුව unload කරයි. app එකක් camera එක open කරගෙන තිබියදී එය unload කළ නොහැක, එබැවින් app එක නම් කරන notification එකක් සමඟ hibernation එක cancel වේ: එය වසා නැවත hibernate කරන්න. එයට critical battery එකකදී ස්වයංක්‍රීයව hibernate වීම, සහ suspend වීමට පෙර ප්‍රතික්ෂේප කරන suspend-then-hibernate ද ඇතුළත් වේ. camera එක open වී තිබියදී සාමාන්‍ය suspend එක driver එක විසින්ම, notification එකක් නොමැතිව ප්‍රතික්ෂේප කරයි.

camera එකේ firmware එක Apple වෙතින් බාගැනෙන බැවින්, Mac එක online වී ඇති පසු පමණක් camera එක ක්‍රියා කරයි. බාගැනීම boot එකේදී ආරම්භ වන අතර network එක ගැටලුව වන අතරතුර සෑම විනාඩි 15 කට වරක් නැවත උත්සාහ කරයි; Apple හි ගොනුව වෙනස් වී ඇත්නම්, එය නතර වී Omarchy update එකක් එනතුරු බලා සිටියි. camera එක දිස් නොවන්නේ නම්, `journalctl -u facetimehd-firmware-fetcher` හේතුව කියයි, `sudo systemctl restart facetimehd-firmware-fetcher` නැවත උත්සාහ කරයි, සහ බාගැනීම අවසන් වී ඇති නමුත් camera එක තවම එහි නැත්නම් reboot එකකින් driver එක load වේ.

#### T1 Chip එක ඇති උපාංග

Apple T1 chip එක 2016 අගභාගයේදී හඳුන්වා දුන් අතර, එය භාවිත වූයේ Touch Bar ඇති පළමු පරම්පරාවේ MacBook Pro මාදිලිවල පමණි.
- MacBook Pro 13-inch (2016, two Thunderbolt 3 ports) – Model: A1706
- MacBook Pro 13-inch (2016, four Thunderbolt 3 ports) – Model: A1708
- MacBook Pro 15-inch (2016) – Model: A1707

#### දන්නා ගැටලු

- Touch Bar ක්‍රියා නොකරයි
- ශබ්දය ක්‍රියා නොකරයි

#### T2 Chip එක ඇති උපාංග

Apple T2 Security Chip එක 2017 දී හඳුන්වා දෙන ලදී. 2020 සිට ආරම්භ වූ Apple silicon (M-series chips) වෙත සංක්‍රමණය වීමත් සමඟ T2 chip එක නතර කරන ලදී.

- iMac Pro (2017) – Model: A1862
- MacBook Pro 13-inch (2018, four Thunderbolt 3 ports) – Model: A1989
- MacBook Pro 15-inch (2018) – Model: A1990
- MacBook Air (Retina, 13-inch, 2018) – Model: A1932
- Mac mini (2018) – Model: A1998
- MacBook Pro 13-inch (2019, two Thunderbolt 3 ports) – Model: A2159
- MacBook Pro 13-inch (2019, four Thunderbolt 3 ports) – Model: A2178
- MacBook Pro 15-inch (2019) – Model: A1990
- iMac (Retina 5K, 27-inch, 2020) – Model: A2115 (iMac20,1 and iMac20,2)
- MacBook Pro 13-inch (2020, two Thunderbolt 3 ports) – Model: A2265
- MacBook Pro 15-inch (2020) – Model: A1990

මෙම මාදිලිවල, ස්ථාපකය ස්වයංක්‍රීයව patched `linux-t2` kernel එක, T2 audio configuration එක, Apple හි Broadcom Wi-Fi/Bluetooth firmware එක, සහ `t2fanrd` හරහා fan control සකසයි. Touch Bar එක kernel එකේම ඇතුළත් Boot Camp-style සහාය මත ක්‍රියාත්මක වේ.

#### iMac Retina 5K (2017)

2017 27-inch iMac එකේ T2 chip එකක් නැත, එබැවින් ස්ථාපකය එය අනෙකුත් Intel Mac යන්ත්‍ර මෙන් සකසයි.

- iMac (Retina 5K, 27-inch, 2017) – Model: A1419

#### දන්නා ගැටලු

- display එක එහි native 5120×2880 හි ක්‍රියාත්මක නොවේ: panel එක tiles දෙකක් වන අතර, stock driver එක එකක් පමණක් ආලෝකමත් කරයි
- ශබ්දය ක්‍රියා නොකරයි
- brightness control එකට කිසිදු බලපෑමක් නැත
- Sleep යන්ත්‍රය hang කරයි; power cycle එකකින් පමණක් එය යථා තත්ත්වයට පත් වේ

මෙම මාදිලිය සඳහා වූ community patcher එකක් display, ශබ්දය සහ brightness නිවැරදි කරයි: [omarchy-imac18-3](https://github.com/ahmadtv/omarchy-imac18-3).
