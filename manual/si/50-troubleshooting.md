# දෝෂ නිරාකරණය

මෙම පරිච්ඡේදය යමක් කැඩී ඇති විට සඳහායි. ඔබේ රෝග ලක්ෂණය පහතින් සොයන්න. "මම කොහොමද..." ප්‍රශ්න සඳහා, [නිති අසන ප්‍රශ්න](51-faq.md) බලන්න.

ඔබේ ගැටලුව මෙහි නැත්නම්, terminal එකක `omarchy debug` ධාවනය කරන්න. _Upload log_ තෝරා #omarchy-help හි [Discord](https://omarchy.org/discord) හි සබැඳිය බෙදා ගන්න. ඔබ offline නම්, _Save in current directory_ තෝරා නැවත online වූ විට log එක බෙදා ගන්න.

## ස්ථාපනය සහ ආරම්භ කිරීම

### USB stick එක boot නොවේ

stick එක boot කිරීමට පෙර ඔබේ UEFI settings (firmware setup තිරය, BIOS ලෙසද හැඳින්වේ) තුළ **Secure Boot** අක්‍රිය කරන්න, නමුත් **TPM 2.0** ක්‍රියාත්මකව තබන්න. Secure Boot ක්‍රියාත්මකව ඇති විට installer එක ආරම්භ කළ නොහැක. Omarchy ස්ථාපනය වූ පසු ඔබ නැවත [Secure Boot සකසන්න](49-security.md#secure-boot). [Omarchy ස්ථාපනය](02-getting-started.md) බලන්න.

### ආරම්භයේදී disk මුරපදය type කළ නොහැක

ඔබ බොහෝ විට Bluetooth keyboard එකක සිටිනවා විය හැකිය. PC එකක BIOS එකට ඇතුළු වීමට Bluetooth keyboard එකක් භාවිතා කළ නොහැකි ආකාරයටම, ආරම්භයේදී එයින් disk මුරපදය ඇතුළු කළ නොහැක. cable එකක් ඇති keyboard එකක් හෝ 2.4GHz dongle එකක් භාවිතා කරන්න. [Omarchy ස්ථාපනය](02-getting-started.md) බලන්න.

### Windows boot menu එකෙන් නැති වී ඇත

ඔබට ඇත්තේ කුමන bootloader එකදැයි බැලීමට `omarchy boot backend` ධාවනය කරන්න. `systemd-boot` සමඟ, menu එක පෙන්වීමට computer එක ආරම්භ වන විට `Space` ඔබාගෙන සිටින්න, Windows ලැයිස්තුගත කර නැත්නම්, ඒ වෙනුවට ඔබේ computer එකේම boot menu එකෙන් Windows Boot Manager තෝරන්න. `limine` සමඟ, Windows එක් කිරීමට `limine-scan` ධාවනය කරන්න. [ද්විත්ව boot කිරීම](04-dual-boot-install.md#choosing-your-os-at-boot) බලන්න.

### Windows BitLocker recovery key එකක් ඉල්ලයි

එය සිදු වන්නේ BitLocker ඇති Windows, Omarchy හි boot menu එකෙන් ආරම්භ කළ විටය. ඒ වෙනුවට එය ඔබේ computer එකේම boot menu එකෙන් ආරම්භ කරන්න. [ද්විත්ව boot කිරීම](04-dual-boot-install.md#turning-bitlocker-back-on) බලන්න.

### Secure Boot සැකසුම අසාර්ථක වේ හෝ දෝෂයක් වාර්තා කරයි

[Secure Boot දෝෂ නිරාකරණ වගුව](49-security.md#troubleshooting) බලන්න.

## යාවත්කාලීන

### යාවත්කාලීනයක් මගේ පද්ධතිය කඩා දැමුවා

යාවත්කාලීනයට මොහොතකට පෙර ගත් snapshot එකට ආපසු යන්න: [පද්ධති snapshots](48-system-snapshots.md) බලන්න. එය එය නිවැරදි නොකරන්නේ නම්, `omarchy debug` ධාවනය කර, _Upload log_ තෝරා, #omarchy-help හි [Discord](https://omarchy.org/discord) හි සබැඳිය බෙදා ගන්න. අවසාන විසඳුම ලෙස, `omarchy reinstall` සෑම පෙරනිමි package එකක් සහ config එකක්ම නැවත තබන අතර, ඔබේම config වෙනස්කම් උඩින් ලියයි. [පෙරනිමි වෙත යළි සැකසීම](44-dotfiles.md#resetting-to-the-defaults) බලන්න.

## ඇතුළු වීම

### login එකේදී හෝ sudo හිදී මගේ මුරපදය ප්‍රතික්ෂේප වේ

ඔබ බොහෝ විට එය දස වතාවක් වැරදි ලෙස type කර අගුලු වැටී ඇත. අගුලු වැටීම මිනිත්තු දෙකකට පසු එයම ඉවත් වේ.

ඔබට තවත් administrator account එකක් තිබේ නම්, text console එකක එයට ඇතුළු වීමට `Ctrl + Alt + F2` ඔබා `sudo faillock --reset --user <your-username>` ධාවනය කරන්න. එසේ නොමැති නම්, නැවත උත්සාහ කිරීමට පෙර අගුලු වැටීම ඉවත් වන තෙක් රැඳී සිටින්න.

### මගේ මුරපදය පිළිගැනේ, නමුත් මම login තිරයට ආපසු යමි

ඔබේ මුරපදය නිවැරදි වුවද, කැඩුණු session environment file එකක් desktop එක ආරම්භ වීම වැළැක්විය හැක. `~/.config/uwsm/env.d/` සංස්කරණය කිරීමෙන් පසු මෙය විශේෂයෙන්ම පරීක්ෂා කිරීම වටී.

`Ctrl + Alt + F2` ඔබා, ඔබේ සාමාන්‍ය username එක සහ මුරපදය සමඟ ඇතුළු වී, වත්මන් boot එකේ user journal එක පරීක්ෂා කරන්න:

```bash
journalctl --user -b -t uwsm_env-preloader --no-pager
```

env output mark එක හමු නොවූ බවට වන පණිවිඩයකට මොහොතකට පෙර, `bad substitution` වැනි, ඔබේ environment files එකක් නම් කරන දෝෂයක් සොයන්න. නැවත ඇතුළු වීමට උත්සාහ කිරීමට පෙර එම file එක `env.d` වෙතින් ඉවත් කරන්න. උදාහරණයක් ලෙස, දෝෂය `99-custom` නම් කරයි නම්:

```bash
mkdir -p ~/.config/uwsm/disabled
mv -i ~/.config/uwsm/env.d/99-custom ~/.config/uwsm/disabled/
```

desktop එක ආරම්භ කරන session manager එක වන UWSM, syntax දෝෂයක් ඇති file එකක් මඟ හරින නමුත්, `bad substitution` වැනි file එක ධාවනය වන විට පමණක් පෙන්වන මාරක දෝෂයක්, තවමත් desktop එක ආරම්භ වීම වැළැක්විය හැක. පද්ධති snapshot එකක් ආපසු ගැනීම මෙම files අලුත්වැඩියා නොකරයි, මන්ද `/home` ආපසු නොගැනෙන බැවිනි.

ඔබට ඇතුළු විය හැකි වූ පසු, සුරකින ලද පිටපත ආපසු ගෙන යාමට පෙර එය නිවැරදි කරන්න. `sh -n` file එක ධාවනය නොකර syntax දෝෂ අල්ලා ගන්නා නමුත්, එය sourced කරන විට සිදු වන සෑම දෝෂයක්ම අල්ලා ගත නොහැක. වෙනස්කම් පරීක්ෂා කරන අතරතුර ක්‍රියාකාරී terminal එකක් විවෘතව තබන්න.

### desktop එක ආරම්භ නොවේ, නැතහොත් යන්ත්‍රයට එය සඳහා ප්‍රමාණවත් මතකයක් නැත

Tiny යනු window manager එක හැර අන් සියල්ල ඉවත් කළ Omarchy ය. ඔබට ඔබේ hotkeys සහ සැබෑ windows සමඟ Hyprland, workspaces, clock එක සහ battery එක ඇති කුඩා status bar එකක්, සහ apps විවෘත කරන හා reboot හෝ shut down කරන `Super + Space` මත කුඩා launcher එකක් ලැබේ. top bar එක, panels, notifications සහ animations අක්‍රියව පවතී.

ඔබට එය අවස්ථා දෙකකදී අවශ්‍ය වනු ඇත: සම්පූර්ණ desktop එක නොඑන විට නැවත ඇතුළු වීමේ මාර්ගයක් ලෙස, හෝ ඉතා අඩු මතකයක් ඇති යන්ත්‍රයක් (2 GB laptop එකක්, Raspberry Pi එකක්) හෝ එහි සියලුම මතකය එක් කාර්යයකට, local model එකක් වැනි, ලබා දිය යුතු යන්ත්‍රයක් ධාවනය කිරීමට.

desktop එක කැඩී ඇති විට, එක් boot එකක් සඳහා ඇතුළු වීමට:

1. computer එක ආරම්භ වන විට boot menu එක ගෙන එන්න. systemd-boot හි, `Space` ඔබාගෙන සිටින්න. Limine හි, එය දිස් වූ වහාම ඕනෑම key එකක් ඔබන්න. (දේවල් ක්‍රියා කළ කාලයේ, `omarchy boot backend` ඔබට ඇත්තේ කුමන එකක්දැයි කීවේය; ඔබ නොදන්නේ නම්, දෙකම උත්සාහ කරන්න.)
2. systemd-boot හි, _Tiny Omarchy_ තෝරන්න. Limine හි, Omarchy entry එක මත `e` ඔබා kernel command line එකේ අවසානයට `omarchy.tiny` එක් කරන්න.
3. ඇතුළු වී, terminal එකක් විවෘත කර, කැඩී ඇති දේ නිවැරදි කරන්න. ඊළඟ boot එක නැවත සම්පූර්ණ desktop එක වේ.

ඔබ වෙනත් ලෙස පවසන තෙක් Tiny තුළ රැඳී සිටීමට:

1. System menu එක (`Super + Escape`) විවෘත කර, `Ctrl` ඔබාගෙන සිටින්න, එවිට _Reboot_ යනු _Reboot into Tiny_ බවට හැරේ. නැතහොත් `omarchy system tiny on` ධාවනය කරන්න.
2. ආපසු ඒමට, `omarchy system tiny off` ධාවනය කරන්න, එය සම්පූර්ණ desktop එකට reboot කරයි.

`omarchy system tiny status` ඔබ සිටින්නේ කුමන එකකද සහ ඊළඟ boot එක කුමන එකක් වේදැයි ඔබට කියයි.

සාමාන්‍යයෙන් එම දේවල් කරන කොටස් ධාවනය නොවන බැවින්, Tiny තුළ දේවල් කිහිපයක් වෙනස් ආකාරයට ක්‍රියා කරයි:

- `Super + Ctrl + L` සමඟ අගුලු දැමීම, පියන වැසීම, හෝ suspend කිරීම ඔබව login තිරයට sign out කරයි. යන්ත්‍රය නිෂ්ක්‍රීයව වාඩි වී සිටින විට කිසිවක් අගුලු නොදමන නමුත්, laptop එකක type කිරීම හෝ pointer එක ගෙන යාම නොමැතිව (scroll කිරීම, click කිරීම හෝ ස්පර්ශ කිරීම පමණක් ප්‍රමාණවත් නොවේ) මිනිත්තු දහයකට පසු තිරය අක්‍රිය වන අතර, ඕනෑම key එකක් එය නැවත ක්‍රියාත්මක කරයි. Videos සහ games එය ක්‍රියාත්මකව තබයි.
- notifications නොමැත.
- Wi-Fi සහ Bluetooth terminal එකෙන් සකසනු ලැබේ: Wi-Fi සඳහා `nmtui`, සහ `omarchy bluetooth` භාවිතා කිරීමට පෙර Bluetooth ක්‍රියාත්මක කිරීමට `omarchy bluetooth start`.
- මුරපද prompt එකක් උත්පාදනය වන ඕනෑම දෙයකට ඒ වෙනුවට terminal එකක `sudo` අවශ්‍ය වේ.
- Themes `omarchy theme set` සමඟ වෙනස් කරනු ලැබේ.

## යතුරුපුවරුව සහ display එක

### මගේ සියලුම Super hotkeys ක්‍රියා කිරීම නැවැත්වුවා

සමහර ASUS ROG සහ TUF laptops මත, `Fn + Super` යනු firmware Windows-key lock එකක් toggle කරන, මඟ හැරීමට පහසු chord එකකි (ඔබ අත්වැරදීමකින් game එකකින් පිටත් නොවන පරිදි gaming සඳහා අදහස් කෙරේ). එය සිදු වූ බව තිරය මත කිසිවක් ඔබට නොකියයි. lock එක ක්‍රියාත්මකව ඇති විට, Super කිසිවක් emit නොකරයි, එබැවින් Super භාවිතා කරන සෑම Omarchy hotkey එකක්ම නිකම්ම නැවතියි, එය Hyprland කැඩුණු ආකාරයක් ලෙස පෙනේ.

`~/.config/hypr/` තුළ සොයා බැලීමට පෙර `Fn + Super` වරක් ඔබන්න, එය Super ආපසු නොගෙනෙන්නේ නම්, ඔබ lock එක ක්‍රියාත්මකව නොතබන පරිදි එය නැවත ඔබන්න. මෙය F-key පේළිය කරන දේ පමණක් වෙනස් කරන Fn-lock නොවේ.

### සමහර apps මගේ display එකේ විශාලයි

GTK සහ X11 apps 2x display එකක් සඳහා ඇඳ ඇතිව ආරම්භ වේ. ඔබ 1x display එකක සිටී නම්, display panel එකේ (`Super + Ctrl + D`) ඒ සඳහා 1x තෝරන්න, ඉන්පසු විශාල වූ ඕනෑම app එකක් restart කරන්න. [monitors](34-monitors.md#when-some-apps-come-out-oversized) බලන්න.

Spotify සඳහා, UI එක හකුළුවීමට `Ctrl + Minus` භාවිතා කළ හැක (සහ එය විශාල කිරීමට `Ctrl + Plus`).

## දෘඩාංග

### මගේ සියලුම දෘඩාංග ක්‍රියා කරනවාද?

terminal එකක `omarchy rollcall` ධාවනය කරන්න. එය අලුත් හෝ අසාමාන්‍ය දෘඩාංග මත නැති වීමට නැඹුරු වන දේවල් පරීක්ෂා කරන අතර, හේතුව සමඟ එක් එක් දේ සඳහා සමත්, අසමත්, හෝ මඟ හරින්න යැයි කියයි:

| පරීක්ෂණය | සමත් වන්නේ කවදාද |
| --- | --- |
| `wifi` | Wi-Fi adapter එකට driver එකක් ඇති අතර NetworkManager හට එය භාවිතා කළ හැක |
| `bluetooth` | Bluetooth controller එකට driver එකක් ඇති අතර එය බලගන්වා ඇත |
| `audio-output` | Speakers හෝ headphones ශබ්ද පද්ධතියට ළඟා වේ |
| `audio-input` | බිල්ට්-ඉන් microphone එකටද එසේම වේ (laptops) |
| `panel` | බිල්ට්-ඉන් තිරය සම්බන්ධ වී ඇත (laptops) |
| `backlight` | බිල්ට්-ඉන් තිරයේ දීප්තිය සැකසිය හැක (laptops) |
| `touchpad` | බිල්ට්-ඉන් touchpad එක හඳුනා ගැනේ (laptops) |
| `graphics` | desktop එක CPU එකෙන් නොව GPU එකෙන් ඇඳනු ලැබේ |
| `battery` | Battery ආරෝපණය සහ සෞඛ්‍යය කියවිය හැක |
| `services` | කිසිදු පද්ධති සේවාවක් අසාර්ථක වී නැත |

ඔබේ යන්ත්‍රයට නැති දෘඩාංග මඟ හරිනු ලැබේ, ඔබ විසින්ම අක්‍රිය කළ radio එකක්ද එසේමය. ක්‍රියාකාරී driver එකක් නොමැතිව ඇති දෘඩාංග අසාර්ථකත්වයකි.

`omarchy rollcall wifi bluetooth` වැනි, සමහරක් පමණක් ධාවනය කිරීමට පරීක්ෂණ නම් කරන්න. එය කිසිවක් වෙනස් නොකරන අතර මුරපදයක්ද අවශ්‍ය නොවේ.

වාර්තාව network නම්, serial numbers සහ ඔබේ username එක වැනි පුද්ගලික ඕනෑම දෙයක් ඉවත් කරයි, එබැවින් ඔබට එය කෙලින්ම [GitHub issue](https://github.com/omacom/omarchy/issues) එකකට හෝ Discord හි #omarchy-help හි ඇලවිය හැක.

### Wi-Fi, Bluetooth, audio, හෝ trackpad එක ක්‍රියා කිරීම නිකම්ම නැවැත්වුවා

ඔබ reboot කිරීමට පෙර, වරදකරු කොටස තනිවම restart කිරීමට උත්සාහ කරන්න. Omarchy menu එකේ (`Super + Space`) _Update > Hardware_ හි Wi-Fi, Bluetooth, Audio, සහ Trackpad ඇති අතර, ඒවායින් එකක් reload කිරීම "මිනිත්තු පහකට පෙර එය ක්‍රියා කළා" අවස්ථා බහුතරයක් ඉවත් කරයි: නැවත සම්බන්ධ නොවන Bluetooth headset එකක්, suspend එකකට පසු මිය ගිය trackpad එකක්, ඔබ monitor එකක් ගලවා ඉවත් කළ විට අතුරුදහන් වූ ශබ්දය.

### මගේ බාහිර speakers වාදනය නොවේ

ඒවා primary output එක ලෙස සකසා නැති නිසා බොහෝ විට විය හැක. top bar එකේ දකුණු පස ඇති speaker icon එක click කරන්න, එය ඔබට output device එක තෝරා ගත හැකි volume panel එක විවෘත කරයි (සහ per-app volumes මිශ්‍ර කිරීමටද හැකිය).

### මගේ laptop speakers ශබ්දය අමුතුයි

සමහර laptops මත, Omarchy බිල්ට්-ඉන් speakers හි සංඛ්‍යාත ප්‍රතිචාරය නිවැරදි කරන speaker tuning එකක් ස්වයංක්‍රීයව යොදයි. `omarchy audio tuning status` ඔබේ යන්ත්‍රය මත එකක් සක්‍රියදැයි ඔබට කියන අතර, ඔබ speakers අසංස්කෘතව ඇසීමට කැමති නම් `omarchy audio tuning off` එය අක්‍රිය කරයි.

### Suspend හෝ hibernation විශ්වාසදායක ලෙස ක්‍රියා නොකරයි

සියලුම දෘඩාංග හොඳින් නිදා නොගනී. ඔබට `omarchy toggle suspend` සමඟ suspend සැඟවිය හැකි අතර `omarchy hibernation remove` සමඟ hibernation ඉවත් කළ හැක. [බලය, නින්ද සහ hibernation](37-system-sleep.md) බලන්න.

### මගේ Intel Mac හි camera එක නොපෙනේ

Mac එක online වූ පසු එහි firmware එක වරක් බාගත වේ. [FaceTime HD camera එක](05-mac-support.md#the-facetime-hd-camera) බලන්න.

## Apps

### SSH agent එක හෝ CLI එක සඳහා 1Password හි අවසර prompt නොපෙනේ

හැකි හේතු දෙකක් ඇත:

1. Hardware acceleration අක්‍රියයි. පොහොසත් approval prompt එක පෙනීමට, 1Password හි _Settings > Advanced > Use Hardware Acceleration_ ක්‍රියාත්මක කළ යුතුය. මෙය ක්‍රියා කිරීමට ආරම්භ වීමට reboot එකක් අවශ්‍ය වේ.
2. boot වූ පසු ඔබ 1Password දියත් කර නැත. එය ආරම්භ කරන්න, එවිට prompts පෙනෙනු ඇත.

![Use Hardware Acceleration සලකුණු කර ඇති 1Password හි Advanced settings](images/troubleshooting-1password.webp)
