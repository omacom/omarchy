# දෝෂ නිරාකරණය

මෙම පරිච්ඡේදය යමක් බිඳ වැටී ඇති විට සඳහා ය. ඔබේ රෝග ලක්ෂණය පහතින් සොයන්න. "මම කොහොමද..." ප්‍රශ්න සඳහා, [නිති අසන ප්‍රශ්න](51-faq.md) බලන්න.

ඔබේ ගැටලුව මෙහි නැත්නම්, terminal එකක `omarchy debug` ධාවනය කරන්න. _Upload log_ තෝරා #omarchy-help තුළ [Discord](https://omarchy.org/discord) හි සබැඳිය බෙදා ගන්න. ඔබ offline නම්, _Save in current directory_ තෝරා ඔබ නැවත online වූ විට ලොගය බෙදා ගන්න.

## ස්ථාපනය සහ ආරම්භ කිරීම

### USB ස්ටික් එක boot නොවේ

ස්ටික් එක boot කිරීමට පෙර ඔබේ UEFI සැකසීම්වල (BIOS ලෙස ද හැඳින්වෙන firmware setup තිරය) **Secure Boot** අක්‍රිය කරන්න, නමුත් **TPM 2.0** සක්‍රියව තබන්න. Secure Boot සක්‍රියව තිබියදී installer එකට ආරම්භ විය නොහැක. Omarchy ස්ථාපනය කළ පසු ඔබ නැවත [Secure Boot සකසන්න](49-security.md#secure-boot). [Omarchy ස්ථාපනය කිරීම](02-getting-started.md) බලන්න.

### ආරම්භයේදී මට disk මුරපදය type කළ නොහැක

ඔබ බොහෝ විට Bluetooth යතුරුපුවරුවක සිටී. PC එකක BIOS එකට ඇතුළු වීමට Bluetooth යතුරුපුවරුවක් භාවිත කළ නොහැකිවාක් මෙන්, ආරම්භයේදී එකකින් disk මුරපදය ඇතුළු කළ නොහැක. කේබලයක් සහිත යතුරුපුවරුවක් හෝ 2.4GHz dongle එකක් භාවිත කරන්න. [Omarchy ස්ථාපනය කිරීම](02-getting-started.md) බලන්න.

### boot මෙනුවෙන් Windows අතුරුදහන් වී ඇත

ඔබට ඇත්තේ කුමන bootloader එකදැයි බැලීමට `omarchy boot backend` ධාවනය කරන්න. `systemd-boot` සමඟ, මෙනුව පෙන්වීමට පරිගණකය ආරම්භ වන විට `Space` ඔබාගෙන සිටින්න, Windows ලැයිස්තුගත කර නැත්නම්, ඒ වෙනුවට ඔබේ පරිගණකයේම boot මෙනුවෙන් Windows Boot Manager තෝරන්න. `limine` සමඟ, Windows එක් කිරීමට `limine-scan` ධාවනය කරන්න. [dual boot](04-dual-boot-install.md#choosing-your-os-at-boot) බලන්න.

### Windows BitLocker recovery key එකක් ඉල්ලයි

එය සිදුවන්නේ BitLocker සහිත Windows, Omarchy හි boot මෙනුවෙන් ආරම්භ කළ විට ය. ඒ වෙනුවට එය ඔබේ පරිගණකයේම boot මෙනුවෙන් ආරම්භ කරන්න. [dual boot](04-dual-boot-install.md#turning-bitlocker-back-on) බලන්න.

### Secure Boot සැකසීම අසාර්ථක වේ හෝ දෝෂයක් වාර්තා කරයි

[Secure Boot දෝෂ නිරාකරණ වගුව](49-security.md#troubleshooting) බලන්න.

## යාවත්කාලීන

### යාවත්කාලීනයක් මගේ පද්ධතිය බිඳ දැමුවේය

yාවත්කාලීනයට මොහොතකට පෙර ගත් snapshot එකට ආපසු යන්න: [system snapshots](48-system-snapshots.md) බලන්න. එයින් එය නිවැරදි නොවන්නේ නම්, `omarchy debug` ධාවනය කර, _Upload log_ තෝරා, #omarchy-help තුළ [Discord](https://omarchy.org/discord) හි සබැඳිය බෙදා ගන්න. අවසාන විසඳුමක් ලෙස, `omarchy reinstall` මඟින් සෑම default පැකේජයක්ම සහ config එකක්ම ආපසු ලබා දෙන අතර, ඔබේම config වෙනස්කම් උඩින් ලියනු ලැබේ. [default අගයන්ට යළි සැකසීම](44-dotfiles.md#resetting-to-the-defaults) බලන්න.

## පුරනය වීම

### login හෝ sudo හිදී මගේ මුරපදය ප්‍රතික්ෂේප වේ

ඔබ බොහෝ විට එය දස වතාවක් වැරදියට type කර අගුලු වැටී ඇත. මිනිත්තු දෙකකට පසු අගුලු වැටීම තනිවම ඉවත් වේ.

ඔබට තවත් administrator ගිණුමක් තිබේ නම්, text console එකකින් එයට පුරනය වීමට `Ctrl + Alt + F2` ඔබා `sudo faillock --reset --user <your-username>` ධාවනය කරන්න. එසේ නැත්නම්, නැවත උත්සාහ කිරීමට පෙර අගුලු වැටීම ඉවත් වන තෙක් රැඳී සිටින්න.

### මගේ මුරපදය පිළිගැනේ, නමුත් මම login තිරයටම ආපසු එමි

ඔබේ මුරපදය නිවැරදි වුවද, බිඳ වැටුණු session environment ගොනුවකට desktop එක ආරම්භ වීම වැළැක්විය හැක. `~/.config/uwsm/env.d/` සංස්කරණය කිරීමෙන් පසු මෙය පරීක්ෂා කිරීම විශේෂයෙන්ම වටී.

`Ctrl + Alt + F2` ඔබා, ඔබේ සාමාන්‍ය පරිශීලක නාමයෙන් සහ මුරපදයෙන් පුරනය වී, වත්මන් boot එකේ user journal එක පරීක්ෂා කරන්න:

```bash
journalctl -b -t omarchy-session --no-pager
journalctl --user -b -u omarchy-hyprland.service --no-pager
```

ඔබේ environment ගොනුවලින් එකක් නම් කරන දෝෂයක් සොයා, නැවත පුරනය වීමට උත්සාහ කිරීමට පෙර එම ගොනුව `env.d` වෙතින් ඉවතට ගෙන යන්න. උදාහරණයක් ලෙස, දෝෂය `99-custom` නම් කරන්නේ නම්:

```bash
mkdir -p ~/.config/uwsm/disabled
mv -i ~/.config/uwsm/env.d/99-custom ~/.config/uwsm/disabled/
```

override එකක් ධාවනය වන අතරතුර සිදුවන මාරාන්තික දෝෂයකට desktop එක ආරම්භ වීම වැළැක්විය හැක. system snapshot rollback එකක් මෙම ගොනු `/home` තුළ ඒ ආකාරයෙන්ම තබයි.

ඔබට පුරනය විය හැකි වූ පසු, සුරකින ලද පිටපත ආපසු ගෙන යාමට පෙර එය නිවැරදි කරන්න. `bash -n` මඟින් ගොනුව ධාවනය නොකර වාක්‍ය වින්‍යාස දෝෂ අල්ලා ගනී. වෙනස්කම් පරීක්ෂා කරන අතරතුර ක්‍රියා කරන terminal එකක් විවෘතව තබා ගන්න.

### desktop එක ආරම්භ නොවේ, නැතහොත් යන්ත්‍රයට එය සඳහා මතකය ප්‍රමාණවත් නැත

Tiny යනු window manager එක හැර අන් සියල්ල ඉවත් කළ Omarchy ය. ඔබට ඔබේ hotkeys සහ සැබෑ windows සහිත Hyprland, workspaces, ඔරලෝසුව සහ බැටරිය සහිත කුඩා status bar එකක්, සහ apps විවෘත කර reboot හෝ shut down කරන `Super + Space` මත කුඩා launcher එකක් ලැබේ. top bar එක, panels, දැනුම්දීම් සහ animations අක්‍රියව පවතී.

ඔබට එය අවස්ථා දෙකකදී අවශ්‍ය වනු ඇත: සම්පූර්ණ desktop එක නොඑන විට නැවත ඇතුළු වීමේ මාර්ගයක් ලෙස, නැතහොත් ඉතා අඩු මතකයක් සහිත යන්ත්‍රයක් (2 GB laptop එකක්, Raspberry Pi එකක්) හෝ local model එකක් වැනි එක් කාර්යයකට එහි සියලු මතකය ලබා දිය යුතු යන්ත්‍රයක් ධාවනය කිරීමට.

desktop එක බිඳ වැටී ඇති විට, එක් boot එකක් සඳහා ඇතුළු වීමට:

1. පරිගණකය ආරම්භ වන විට boot මෙනුව ගෙන එන්න. systemd-boot මත, `Space` ඔබාගෙන සිටින්න. Limine මත, එය දිස් වූ වහාම ඕනෑම key එකක් ඔබන්න. (දේවල් ක්‍රියා කළ කාලයේදී, ඔබ සතුව ඇත්තේ කුමක්දැයි `omarchy boot backend` ඔබට කීවේය; ඔබ නොදන්නේ නම්, දෙකම උත්සාහ කරන්න.)
2. systemd-boot මත, _Tiny Omarchy_ තෝරන්න. Limine මත, Omarchy entry එක මත `e` ඔබා kernel command line එකේ අවසානයට `omarchy.tiny` එක් කරන්න.
3. පුරනය වී, terminal එකක් විවෘත කර, බිඳ වැටී ඇති දේ නිවැරදි කරන්න. ඊළඟ boot එක නැවත සම්පූර්ණ desktop එකයි.

ඔබ වෙනත් අයුරින් පවසන තුරු Tiny තුළ රැඳී සිටීමට:

1. System මෙනුව (`Super + Escape`) විවෘත කර, `Ctrl` ඔබාගෙන සිටින්න, එවිට _Reboot_ යන්න _Reboot into Tiny_ බවට පත් වේ. නැතහොත් `omarchy system tiny on` ධාවනය කරන්න.
2. ආපසු ඒමට, `omarchy system tiny off` ධාවනය කරන්න, එය සම්පූර්ණ desktop එකට reboot කරයි.

ඔබ සිටින්නේ කුමකද සහ ඊළඟ boot එක කුමක් වේද යන්න `omarchy system tiny status` ඔබට කියයි.

සාමාන්‍යයෙන් ඒ දේවල් කරන කොටස් ධාවනය නොවන නිසා, Tiny තුළ කරුණු කිහිපයක් වෙනස් ලෙස ක්‍රියා කරයි:

- `Super + Ctrl + L` මඟින් අගුලු දැමීම, පියන වැසීම, හෝ suspend කිරීම ඔබව login තිරයට ඉවත් කර පුරනය කරයි. යන්ත්‍රය නිෂ්ක්‍රියව වාඩි වී සිටින විට කිසිවක් අගුලු නොවැටේ, නමුත් laptop එකක type කිරීම හෝ pointer එක චලනය කිරීම නැතිව මිනිත්තු දහයකට පසු තිරය අක්‍රිය වේ (scroll කිරීම, click කිරීම හෝ ස්පර්ශ කිරීම පමණක් ප්‍රමාණවත් නැත), සහ ඕනෑම key එකක් එය නැවත සක්‍රිය කරයි. වීඩියෝ සහ ක්‍රීඩා එය සක්‍රියව තබයි.
- දැනුම්දීම් නැත.
- Wi-Fi සහ Bluetooth terminal එකෙන් සකසනු ලැබේ: Wi-Fi සඳහා `nmtui`, සහ ඔබ `omarchy bluetooth` භාවිත කිරීමට පෙර Bluetooth සක්‍රිය කිරීමට `omarchy bluetooth start`.
- මුරපද prompt එකක් උත්පාදනය වන ඕනෑම දෙයකට ඒ වෙනුවට terminal එකක `sudo` අවශ්‍ය වේ.
- තේමා `omarchy theme set` මඟින් වෙනස් කරනු ලැබේ.

## යතුරුපුවරුව සහ සංදර්ශකය

### මගේ සියලුම Super hotkeys ක්‍රියා කිරීම නතර විය

සමහර ASUS ROG සහ TUF laptops මත, `Fn + Super` යනු firmware Windows-key අගුලක් සක්‍රිය/අක්‍රිය කරන, මඟ හැරීමට පහසු chord එකකි (ඔබ අහම්බෙන් ක්‍රීඩාවකින් පිටත් නොවන පරිදි ක්‍රීඩා කිරීම සඳහා අදහස් කෙරේ). එය සිදු වූ බව තිරයේ කිසිවක් ඔබට නොකියයි. අගුල සක්‍රියව තිබියදී, Super කිසිවක් නිකුත් නොකරයි, එබැවින් Super භාවිත කරන සෑම Omarchy hotkey එකක්ම නිකම්ම නතර වේ, සහ එය Hyprland බිඳ වැටුණාක් මෙන් පෙනේ.

ඔබ `~/.config/hypr/` තුළ හෑරීමට පෙර වරක් `Fn + Super` ඔබන්න, සහ එයින් Super ආපසු නොඑන්නේ නම්, ඔබ අගුල සක්‍රියව නොතබන පරිදි එය නැවත ඔබන්න. මෙය Fn-lock නොවේ, එය වෙනස් කරන්නේ F-key පේළිය කරන දේ පමණි.

### සමහර apps මගේ සංදර්ශකය මත ඉතා විශාල හෝ ඉතා කුඩා ය

GTK සහ X11 apps සියලුම සංදර්ශක හරහා එක් scale එකක් බෙදා ගනී. තිර කිහිපයක් සම්බන්ධ කර ඇති විට, ඝනත්වය වැඩි එක මත apps කුඩාවට පෙනිය හැක. apps විශාල වැඩි නම්, `~/.config/hypr/monitors.lua` තුළ `GDK_SCALE` override එකක් තිබේදැයි පරීක්ෂා කරන්න. display panel එකේ (`Super + Ctrl + D`) ඔබේ සංදර්ශකය සඳහා scale එකක් තෝරා බලපෑමට ලක් වූ apps නැවත ආරම්භ කරන්න. [monitors](34-monitors.md#when-some-apps-come-out-oversized) බලන්න.

Spotify සඳහා, ඔබට UI එක කුඩා කිරීමට `Ctrl + Minus` (සහ එය විශාල කිරීමට `Ctrl + Plus`) භාවිත කළ හැක.

## දෘඩාංග

### මගේ සියලුම දෘඩාංග ක්‍රියා කරනවාද?

terminal එකක `omarchy rollcall` ධාවනය කරන්න. එය නව හෝ අසාමාන්‍ය දෘඩාංග මත අතුරුදහන් වීමට ඉඩ ඇති දේවල් පරීක්ෂා කරයි, සහ එක් එක් දේ සඳහා හේතුව සමඟ සමත්, අසමත්, හෝ මඟ හරින්න යැයි කියයි:

| පරීක්ෂාව | සමත් වන්නේ |
| --- | --- |
| `wifi` | Wi-Fi adapter එකට driver එකක් ඇති විට සහ NetworkManager හට එය භාවිත කළ හැකි විට |
| `bluetooth` | Bluetooth controller එකට driver එකක් ඇති විට සහ එය ක්‍රියාත්මක කර ඇති විට |
| `audio-output` | කථිකයන් හෝ headphones ශබ්ද පද්ධතියට ළඟා වන විට |
| `audio-input` | බිල්ට්-ඉන් මයික්‍රෆෝනය ද එසේ කරන විට (laptops) |
| `panel` | බිල්ට්-ඉන් තිරය සම්බන්ධ කර ඇති විට (laptops) |
| `backlight` | බිල්ට්-ඉන් තිරයේ දීප්තිය සැකසිය හැකි විට (laptops) |
| `touchpad` | බිල්ට්-ඉන් touchpad එක හඳුනාගෙන ඇති විට (laptops) |
| `graphics` | desktop එක CPU එකෙන් නොව GPU එකෙන් අඳිනු ලබන විට |
| `battery` | බැටරි ආරෝපණය සහ සෞඛ්‍යය කියවිය හැකි විට |
| `services` | කිසිදු system service එකක් අසාර්ථක වී නැති විට |

ඔබේ යන්ත්‍රයට නැති දෘඩාංග මඟ හරිනු ලැබේ, ඔබ විසින්ම අක්‍රිය කළ radio එකක් ද එසේම මඟ හරිනු ලැබේ. ක්‍රියා කරන driver එකක් නොමැතිව එහි ඇති දෘඩාංග අසාර්ථක වීමකි.

සමහරක් පමණක් ධාවනය කිරීමට පරීක්ෂා නම් කරන්න, `omarchy rollcall wifi bluetooth` වැනි. එය කිසිවක් වෙනස් නොකරයි සහ මුරපදයක් අවශ්‍ය නොවේ.

වාර්තාව ජාල නාම, අනුක්‍රමික අංක සහ ඔබේ පරිශීලක නාමය වැනි පුද්ගලික ඕනෑම දෙයක් ඉවත් කරයි, එබැවින් ඔබට එය කෙලින්ම [GitHub issue](https://github.com/omacom/omarchy/issues) එකකට හෝ Discord හි #omarchy-help වෙත ඇලවිය හැක.

### Wi-Fi, Bluetooth, audio, හෝ trackpad එක ක්‍රියා කිරීම නිකම්ම නතර විය

ඔබ reboot කිරීමට පෙර, වරද ඇති කොටස තනිවම නැවත ආරම්භ කිරීමට උත්සාහ කරන්න. Omarchy මෙනුවේ (`Super + Space`) _Update > Hardware_ හි Wi-Fi, Bluetooth, Audio, සහ Trackpad ඇති අතර, ඒවායින් එකක් reload කිරීම "මිනිත්තු පහකට පෙර එය ක්‍රියා කළේය" අවස්ථා බහුතරයක් ඉවත් කරයි: නැවත සම්බන්ධ නොවන Bluetooth headset එකක්, suspend එකකට පසු ක්‍රියා විරහිත වූ trackpad එකක්, ඔබ monitor එකක් ගලවා ඉවත් කළ විට අතුරුදහන් වූ ශබ්දය.

### මගේ බාහිර කථිකයන් වාදනය නොවේ

බොහෝ විට ඒවා primary output එක ලෙස සකසා නැති නිසා ය. top bar එකේ දකුණු පැත්තේ ඇති speaker අයිකනය click කරන්න, එය ඔබට output උපාංගය තෝරා ගත හැකි volume panel එක විවෘත කරයි (සහ per-app volumes මිශ්‍ර කළ හැක).

### මගේ laptop කථිකයන්ගේ ශබ්දය වැරදි ලෙස ඇසේ

සමහර laptops මත, Omarchy බිල්ට්-ඉන් කථිකයන්ගේ frequency response එක නිවැරදි කරන speaker tuning එකක් ස්වයංක්‍රීයව යොදයි. ඔබේ යන්ත්‍රය මත එකක් සක්‍රියදැයි `omarchy audio tuning status` ඔබට කියයි, සහ ඔබට කථිකයන් අමු ලෙස ඇසීමට අවශ්‍ය නම් `omarchy audio tuning off` එය අක්‍රිය කරයි.

### Suspend හෝ hibernation විශ්වාසදායක ලෙස ක්‍රියා නොකරයි

සියලුම දෘඩාංග හොඳින් නිදා නොගනී. ඔබට `omarchy toggle suspend` මඟින් suspend සැඟවිය හැකි අතර `omarchy hibernation remove` මඟින් hibernation ඉවත් කළ හැක. [power, sleep and hibernation](37-system-sleep.md) බලන්න.

### මගේ Intel Mac හි කැමරාව නොපෙනේ

Mac එක online වූ පසු එහි firmware එක බාගත කරනු ලැබේ. [the FaceTime HD camera](05-mac-support.md#the-facetime-hd-camera) බලන්න.

## Apps

### SSH agent හෝ CLI සඳහා 1Password හි අවසර prompt නොපෙනේ

හැකි හේතු දෙකක් තිබේ:

1. Hardware acceleration අක්‍රිය කර ඇත. පොහොසත් approval prompt එක දිස් වීමට, 1Password හි _Settings > Advanced > Use Hardware Acceleration_ සක්‍රිය කර තිබිය යුතුය. මෙය ක්‍රියා කිරීමට පටන් ගැනීමට reboot එකක් අවශ්‍ය වේ.
2. ඔබ boot කිරීමෙන් පසු 1Password දියත් කර නැත. එය ආරම්භ කරන්න, එවිට prompts දිස් වේ.

![Use Hardware Acceleration සලකුණු කර ඇති 1Password හි Advanced සැකසීම්](images/troubleshooting-1password.webp)
