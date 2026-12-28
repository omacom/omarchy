# දෝෂ නිරාකරණය

යමක් බිඳ වැටුණු විට මෙම පරිච්ඡේදය ඔබ සඳහා ය. ඔබේ රෝග ලක්ෂණය පහතින් සොයන්න. "මා ... කරන්නේ කෙසේද?" ප්‍රශ්න සඳහා, [නිතර අසන ප්‍රශ්න](51-faq.md) බලන්න.

ඔබේ ගැටලුව මෙහි නැත්නම්, terminal එකක `omarchy debug` ධාවනය කරන්න. _Upload log_ තෝරා එම සබැඳිය #omarchy-help තුළ [Discord](https://omarchy.org/discord) හි බෙදා ගන්න. ඔබ offline නම්, _Save in current directory_ තෝරා ඔබ නැවත online වූ විට log එක බෙදා ගන්න.

## ස්ථාපනය සහ ආරම්භය

### USB stick එක boot නොවේ

stick එක boot කිරීමට පෙර ඔබේ UEFI settings (firmware setup screen එක, එය BIOS ලෙසද හැඳින්වේ) තුළ **Secure Boot** අක්‍රිය කරන්න, නමුත් **TPM 2.0** සක්‍රියව තබන්න. Secure Boot සක්‍රියව තිබියදී installer එකට ආරම්භ විය නොහැක. Omarchy ස්ථාපනය කළ පසු ඔබ නැවත [Secure Boot සකසයි](49-security.md#secure-boot). [Omarchy ස්ථාපනය කිරීම](02-getting-started.md) බලන්න.

### ආරම්භයේදී disk password එක type කළ නොහැක

ඔබ බොහෝ විට Bluetooth keyboard එකක් භාවිතා කරයි. PC එකක BIOS එකට ඇතුළු වීමට Bluetooth keyboard එකක් භාවිතා කළ නොහැකිවා සේම, ආරම්භයේදී disk password එක එයින් ඇතුළු කළ නොහැක. cable එකක් සහිත keyboard එකක් හෝ 2.4GHz dongle එකක් භාවිතා කරන්න. [Omarchy ස්ථාපනය කිරීම](02-getting-started.md) බලන්න.

### boot menu එකෙන් Windows අතුරුදහන් වී ඇත

ඔබට ඇත්තේ කුමන bootloader එකදැයි බැලීමට `omarchy boot backend` ධාවනය කරන්න. `systemd-boot` සමඟ, computer එක ආරම්භ වන විට menu එක පෙන්වීමට `Space` ඔබාගෙන සිටින්න, සහ Windows ලැයිස්තුගත කර නැත්නම්, ඒ වෙනුවට ඔබේ computer එකේම boot menu එකෙන් Windows Boot Manager තෝරන්න. `limine` සමඟ, Windows එක් කිරීමට `limine-scan` ධාවනය කරන්න. [dual boot](04-dual-boot-install.md#choosing-your-os-at-boot) බලන්න.

### Windows BitLocker recovery key එකක් ඉල්ලයි

BitLocker සහිත Windows, Omarchy හි boot menu එකෙන් ආරම්භ කළ විට එය සිදු වේ. ඒ වෙනුවට එය ඔබේ computer එකේම boot menu එකෙන් ආරම්භ කරන්න. [dual boot](04-dual-boot-install.md#turning-bitlocker-back-on) බලන්න.

### Secure Boot සැකසුම අසාර්ථක වේ හෝ දෝෂයක් වාර්තා කරයි

[Secure Boot දෝෂ නිරාකරණ වගුව](49-security.md#troubleshooting) බලන්න.

## යාවත්කාලීන

### යාවත්කාලීන කිරීමක් මගේ system එක බිඳ දැමුවා

යාවත්කාලීන කිරීමට මොහොතකට පෙර ගත් snapshot එකට ආපසු යන්න: [system snapshots](48-system-snapshots.md) බලන්න. එයින් එය විසඳෙන්නේ නැත්නම්, `omarchy debug` ධාවනය කර, _Upload log_ තෝරා, එම සබැඳිය #omarchy-help තුළ [Discord](https://omarchy.org/discord) හි බෙදා ගන්න. අවසාන විසඳුමක් ලෙස, `omarchy reinstall` මගින් සෑම default package එකක්ම සහ config එකක්ම ආපසු දමන අතර, ඔබේම config වෙනස්කම් උඩින් ලියනු ලැබේ. [defaults වෙත යළි සැකසීම](44-dotfiles.md#resetting-to-the-defaults) බලන්න.

## පුරනය වීම

### login හෝ sudo හිදී මගේ password එක ප්‍රතික්ෂේප වේ

ඔබ බොහෝ විට එය දස වතාවක් වැරදියට type කර අගුළු දමාගෙන ඇත. අගුළ විනාඩි දෙකකින් පසු තනිවම ඉවත් වේ.

ඔබට තවත් administrator account එකක් ඇත්නම්, text console එකකින් එයට sign in වීමට `Ctrl + Alt + F2` ඔබා `sudo faillock --reset --user <your-username>` ධාවනය කරන්න. එසේ නොමැති නම්, නැවත උත්සාහ කිරීමට පෙර අගුළ ඉවත් වන තෙක් රැඳී සිටින්න.

### මගේ password එක පිළිගනු ලැබේ, නමුත් මා නැවත login screen එකට පැමිණේ

ඔබේ password එක නිවැරදි වුවද, බිඳුණු session environment file එකක් desktop එක ආරම්භ වීම වැළැක්විය හැක. `~/.config/uwsm/env.d/` සංස්කරණය කළ පසු මෙය පරීක්ෂා කිරීම විශේෂයෙන්ම වටී.

`Ctrl + Alt + F2` ඔබා, ඔබේ සාමාන්‍ය username එක සහ password එක සමඟ log in වී, වත්මන් boot එකේ user journal එක පරීක්ෂා කරන්න:

```bash
journalctl -b -t omarchy-session --no-pager
journalctl --user -b -u omarchy-hyprland.service --no-pager
```

ඔබේ environment files එකක් නම් කරන දෝෂයක් සොයා, නැවත log in වීමට උත්සාහ කිරීමට පෙර එම file එක `env.d` වෙතින් ඉවත් කරන්න. උදාහරණයක් ලෙස, දෝෂය `99-custom` නම් කරයි නම්:

```bash
mkdir -p ~/.config/uwsm/disabled
mv -i ~/.config/uwsm/env.d/99-custom ~/.config/uwsm/disabled/
```

override එකක් ධාවනය වන විට සිදුවන මාරාන්තික දෝෂයක් desktop එක ආරම්භ වීම වැළැක්විය හැක. system snapshot rollback එකක් මෙම files `/home` තුළ ඒවා ඇති ආකාරයටම තබයි.

ඔබට log in විය හැකි වූ පසු, සුරකින ලද පිටපත ආපසු ගෙන යාමට පෙර එය නිවැරදි කරන්න. `bash -n` මගින් file එක ධාවනය නොකර syntax දෝෂ අල්ලා ගනී. වෙනස්කම් පරීක්ෂා කරන අතරතුර ක්‍රියා කරන terminal එකක් විවෘතව තබන්න.

### Desktop එක ආරම්භ නොවේ, හෝ machine එකට එය සඳහා ප්‍රමාණවත් මතකයක් නැත

Tiny යනු window manager එක හැර අනෙක් සියල්ල ඉවත් කළ Omarchy ය. ඔබට ඔබේ hotkeys සහ සැබෑ windows සහිත Hyprland, workspaces, clock එක සහ battery එක සහිත කුඩා status bar එකක්, සහ apps විවෘත කරන සහ reboot හෝ shutdown කරන `Super + Space` මත කුඩා launcher එකක් ලැබේ. top bar එක, panels, notifications සහ animations අක්‍රියව පවතී.

ඔබට එය අවස්ථා දෙකකදී අවශ්‍ය වනු ඇත: සම්පූර්ණ desktop එක නොඑන විට නැවත ඇතුළු වීමේ මාර්ගයක් ලෙස, හෝ ඉතා කුඩා මතකයක් ඇති machine එකක් (2 GB laptop එකක්, Raspberry Pi එකක්) ධාවනය කිරීමට හෝ එහි සියලු මතකය local model එකක් වැනි එක් කාර්යයකට ලබා දිය යුතු machine එකක් සඳහා.

desktop එක බිඳී ඇති විට, එක් boot එකක් සඳහා ඇතුළු වීමට:

1. computer එක ආරම්භ වන විට boot menu එක ගෙන එන්න. systemd-boot මත, `Space` ඔබාගෙන සිටින්න. Limine මත, එය දිස් වූ වහාම ඕනෑම key එකක් ඔබන්න. (දේවල් ක්‍රියා කළ කාලයේදී `omarchy boot backend` මගින් ඔබට ඇත්තේ කුමක්දැයි කියා ඇත; ඔබ නොදන්නේ නම්, දෙකම උත්සාහ කරන්න.)
2. systemd-boot මත, _Tiny Omarchy_ තෝරන්න. Limine මත, Omarchy entry එක මත `e` ඔබා kernel command line එකේ අවසානයට `omarchy.tiny` එක් කරන්න.
3. Log in වී, terminal එකක් විවෘත කර, බිඳී ඇති දේ නිවැරදි කරන්න. ඊළඟ boot එක නැවත සම්පූර්ණ desktop එක වේ.

ඔබ වෙනත් ආකාරයකින් පවසන තුරු Tiny තුළ රැඳී සිටීමට:

1. System menu එක (`Super + Escape`) විවෘත කර, `Ctrl` ඔබාගෙන සිටින්න, එවිට _Reboot_ යන්න _Reboot into Tiny_ බවට හැරේ. නැතහොත් `omarchy system tiny on` ධාවනය කරන්න.
2. ආපසු ඒමට, `omarchy system tiny off` ධාවනය කරන්න, එය සම්පූර්ණ desktop එකට reboot කරයි.

`omarchy system tiny status` මගින් ඔබ සිටින්නේ කුමකද සහ ඊළඟ boot එක කුමක් වේදැයි ඔබට කියයි.

Tiny තුළ කරුණු කිහිපයක් වෙනස් ආකාරයකින් ක්‍රියා කරයි, මන්ද සාමාන්‍යයෙන් ඒවා කරන කොටස් ධාවනය නොවන බැවිනි:

- `Super + Ctrl + L` මගින් අගුළු දැමීම, lid එක වැසීම, හෝ suspend කිරීම මගින් ඔබව login screen එකට sign out කරයි. machine එක idle ව පවතින විට කිසිවක් අගුළු නොදමයි, නමුත් laptop එකක type නොකර හෝ pointer එක නොසොල්වා විනාඩි දහයකට පසු screen එක නිවී යයි (scroll කිරීම, click කිරීම හෝ ස්පර්ශ කිරීම පමණක් ප්‍රමාණවත් නොවේ), සහ ඕනෑම key එකක් එය නැවත ක්‍රියාත්මක කරයි. Videos සහ games එය ක්‍රියාත්මකව තබයි.
- කිසිදු notifications එකක් නැත.
- Wi-Fi සහ Bluetooth terminal එකෙන් සකසනු ලැබේ: Wi-Fi සඳහා `nmtui`, සහ ඔබ `omarchy bluetooth` භාවිතා කිරීමට පෙර Bluetooth ක්‍රියාත්මක කිරීමට `omarchy bluetooth start`.
- password prompt එකක් උත්පාදනය වන ඕනෑම දෙයක් සඳහා ඒ වෙනුවට terminal එකක `sudo` අවශ්‍ය වේ.
- Themes `omarchy theme set` මගින් වෙනස් කරනු ලැබේ.

## Keyboard සහ display

### මගේ සියලුම Super hotkeys ක්‍රියා කිරීම නැවැත්වූවා

සමහර ASUS ROG සහ TUF laptops මත, `Fn + Super` යනු firmware Windows-key lock එකක් toggle කරන, මග හැරීමට පහසු chord එකකි (ඔබ අත්වැරදීමකින් game එකකින් ඉවත් නොවීම සඳහා gaming සඳහා අදහස් කෙරේ). එය සිදු වූ බව screen එකේ කිසිවක් ඔබට නොකියයි. lock එක සක්‍රියව තිබියදී, Super කිසිවක් නිකුත් නොකරයි, එබැවින් Super භාවිතා කරන සෑම Omarchy hotkey එකක්ම නිකම්ම නතර වේ, සහ එය Hyprland බිඳුණු ලෙස පෙනේ.

ඔබ `~/.config/hypr/` තුළ හාරා බැලීමට පෙර එක් වරක් `Fn + Super` ඔබන්න, සහ එයින් Super ආපසු නොඑන්නේ නම්, ඔබ lock එක සක්‍රියව නොතබන ලෙස එය නැවත ඔබන්න. මෙය Fn-lock නොවේ, එය වෙනස් කරන්නේ F-key පේළිය කරන දේ පමණි.

### සමහර apps මගේ display එකේ විශාල ලෙස පෙනේ

GTK සහ X11 apps ආරම්භයේදී 2x display එකක් සඳහා ඇඳ ඇත. ඔබ 1x display එකක සිටී නම්, display panel එකේ (`Super + Ctrl + D`) එය සඳහා 1x තෝරන්න, ඉන්පසු විශාල වූ ඕනෑම app එකක් restart කරන්න. [මොනිටර්](34-monitors.md#when-some-apps-come-out-oversized) බලන්න.

Spotify සඳහා, UI එක කුඩා කිරීමට ඔබට `Ctrl + Minus` භාවිතා කළ හැක (සහ එය විශාල කිරීමට `Ctrl + Plus`).

## Hardware

### මගේ සියලුම hardware ක්‍රියා කරයිද?

terminal එකක `omarchy rollcall` ධාවනය කරන්න. එය නව හෝ අසාමාන්‍ය hardware මත අතුරුදහන් වීමට නැඹුරු වන දේවල් පරීක්ෂා කරන අතර, හේතුව සමඟ එක් එක් දෙය සඳහා pass, fail, හෝ skip යැයි කියයි:

| පරීක්ෂණය | සමත් වන්නේ කවදාද |
| --- | --- |
| `wifi` | Wi-Fi adapter එකට driver එකක් ඇත සහ NetworkManager ට එය භාවිතා කළ හැක |
| `bluetooth` | Bluetooth controller එකට driver එකක් ඇත සහ එය powered ය |
| `audio-output` | Speakers හෝ headphones ශබ්ද පද්ධතියට ළඟා වේ |
| `audio-input` | බිල්ට්-ඉන් microphone එකද එසේම වේ (laptops) |
| `panel` | බිල්ට්-ඉන් screen එක සම්බන්ධ වී ඇත (laptops) |
| `backlight` | බිල්ට්-ඉන් screen එකේ දීප්තිය සැකසිය හැක (laptops) |
| `touchpad` | බිල්ට්-ඉන් touchpad එක අනාවරණය වේ (laptops) |
| `graphics` | desktop එක CPU මගින් නොව GPU මගින් අඳිනු ලැබේ |
| `battery` | Battery ආරෝපණය සහ සෞඛ්‍යය කියවිය හැක |
| `services` | කිසිදු system service එකක් අසාර්ථක වී නැත |

ඔබේ machine එකේ නැති hardware මග හරිනු ලැබේ, සහ ඔබ විසින්ම අක්‍රිය කළ radio එකක්ද එසේම වේ. ක්‍රියා කරන driver එකක් නොමැතිව එහි ඇති hardware එකක් අසාර්ථක වීමකි.

`omarchy rollcall wifi bluetooth` වැනි, සමහරක් පමණක් ධාවනය කිරීමට පරීක්ෂණ නම් කරන්න. එය කිසිවක් වෙනස් නොකරන අතර password එකක් අවශ්‍ය නොවේ.

වාර්තාව network names, serial numbers සහ ඔබේ username එක වැනි පුද්ගලික කිසිවක් ඉවත් කරයි, එබැවින් ඔබට එය කෙළින්ම [GitHub issue](https://github.com/omacom/omarchy/issues) එකකට හෝ Discord හි #omarchy-help වෙත ඇලවිය හැක.

### Wi-Fi, Bluetooth, audio, හෝ trackpad එක ක්‍රියා කිරීම නැවැත්වූවා

ඔබ reboot කිරීමට පෙර, වරද ඇති කොටස තනිවම restart කිරීමට උත්සාහ කරන්න. Omarchy menu එකේ (`Super + Space`) _Update > Hardware_ හි Wi-Fi, Bluetooth, Audio සහ Trackpad ඇති අතර, ඒවායින් එකක් reload කිරීමෙන් "විනාඩි පහකට පෙර එය ක්‍රියා කළා" තත්ත්වයන්ගෙන් බහුතරයක් විසඳේ: නැවත සම්බන්ධ නොවන Bluetooth headset එකක්, suspend එකකින් පසු අක්‍රිය වූ trackpad එකක්, ඔබ monitor එකක් ගැලවූ විට අතුරුදහන් වූ ශබ්දය.

### මගේ බාහිර speakers ශබ්දය වාදනය නොකරයි

බොහෝ විට ඒවා primary output එක ලෙස සකසා නැති නිසා විය හැක. top bar එකේ දකුණු පැත්තේ ඇති speaker icon එක click කරන්න, එය volume panel එක විවෘත කරන අතර එහිදී ඔබට output device එක තෝරා ගත හැක (සහ per-app volumes මිශ්‍ර කළ හැක).

### මගේ laptop speakers ශබ්දය වෙනස් ලෙස ඇසේ

සමහර laptops මත, Omarchy ස්වයංක්‍රීයවම බිල්ට්-ඉන් speakers හි frequency response එක නිවැරදි කරන speaker tuning එකක් යොදයි. `omarchy audio tuning status` මගින් ඔබේ machine එකේ එකක් සක්‍රියදැයි ඔබට කියන අතර, ඔබට speakers අමු ලෙස ඇසීමට අවශ්‍ය නම් `omarchy audio tuning off` මගින් එය අක්‍රිය කරයි.

### Suspend හෝ hibernation විශ්වාසදායක ලෙස ක්‍රියා නොකරයි

සියලුම hardware හොඳින් නිදා නොගනී. ඔබට `omarchy toggle suspend` මගින් suspend සැඟවිය හැකි අතර `omarchy hibernation remove` මගින් hibernation ඉවත් කළ හැක. [බලය, නින්ද සහ hibernation](37-system-sleep.md) බලන්න.

### මගේ Intel Mac එකේ camera එක නොපෙනේ

Mac එක online වූ පසු එහි firmware එක බාගත කරනු ලැබේ. [FaceTime HD camera එක](05-mac-support.md#the-facetime-hd-camera) බලන්න.

## Apps

### 1Password හි SSH agent එක හෝ CLI එක සඳහා authorization prompts නොපෙනේ

හැකි හේතු දෙකක් ඇත:

1. Hardware acceleration අක්‍රිය කර ඇත. rich approval prompt එක දිස් වීමට, 1Password හි _Settings > Advanced > Use Hardware Acceleration_ ක්‍රියාත්මක කළ යුතුය. මෙය ක්‍රියා කිරීමට ආරම්භ වීමට reboot එකක් අවශ්‍ය වේ.
2. ඔබ boot කළ දා සිට 1Password දියත් කර නැත. එය ආරම්භ කරන්න, එවිට prompts දිස් වේ.

![Use Hardware Acceleration සලකුණු කළ 1Password හි Advanced settings](images/troubleshooting-1password.webp)
