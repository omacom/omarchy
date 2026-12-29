# කෙටිමං යතුරු

ඔබට ප්‍රධාන යතුරුපුවරු බන්ධන සියල්ල `Super + K` සමඟින් දැකිය හැකිය (Tmux බන්ධන `Super + Alt + K` සමඟින් සහ Herdr බන්ධන `Super + Ctrl + K` සමඟින්).

## කෙටිමං යතුරු සකසා ඇති ආකාරය

සෑම කෙටිමං යතුරක්ම එහි modifiers මගින් නියම වන තලයක පිහිටා ඇති අතර, සෑම තලයකටම එක් කාර්යයක් ඇත. කෙටිමං යතුරු එකිනෙක අතර නොපැටලී පවතින්නේ ඒ නිසා වන අතර, එයින් අදහස් වන්නේ යමක් සාමාන්‍යයෙන් කොතැන තිබේදැයි ඔබට අනුමාන කළ හැකි බවයි.

| තලය | එහි තිබෙන්නේ කුමක්ද | උදාහරණ |
| --- | --- | --- |
| `Super + key` | පද්ධතිය: කවුළු, workspaces, layouts, සහ මූලික මෙනු | `Super + Space` Omarchy මෙනුව, `Super + W` කවුළුව වසන්න, `Super + F` පූර්ණ තිරය |
| `Super + Shift + key` | යෙදුම් | `Super + Shift + B` browser, `Super + Shift + E` email, `Super + Shift + N` editor |
| `Super + Ctrl + key` | පැනල සහ පද්ධති මෙනු | `Super + Ctrl + A` audio, `Super + Ctrl + N` network, `Super + Ctrl + C` capture මෙනුව |
| `Super + Ctrl + Alt + key` | ඉක්මන් ක්‍රියා සහ නිවේදන | `Super + Ctrl + Alt + T` වේලාව පෙන්වන්න, `Super + Ctrl + Alt + B` battery, `Super + Ctrl + Alt + C` screenshot |

කෙටිමං යතුරකට `Alt` එකතු කිරීමෙන් ඔබට ලැබෙන්නේ එම දෙයෙහිම ප්‍රභේදයක් මිස, සම්බන්ධයක් නැති දෙයක් නොවේ:

- `Super + Shift + B` browser එක විවෘත කරයි; `Super + Shift + Alt + B` පුද්ගලික කවුළුවක් විවෘත කරයි
- `Super + Shift + E` email විවෘත කරයි; `Super + Shift + Alt + E` අලුත් එකක් ආරම්භ කරයි
- `Super + F` පූර්ණ තිරයට යයි; `Super + Alt + F` පූර්ණ පළලට යයි
- `Super + Ctrl + C` capture මෙනුව විවෘත කරයි; `Super + Ctrl + Alt + C` මෙනුව මඟ හැර screenshot එකක් ගනියි

කෙටිමං යතුරක් එක් කරන විට:

1. එය කරන දෙය අනුව තලය තෝරන්න, ඉන්පසු යතුර තෝරන්න.
2. ඉඩ ලබා ගැනීම සඳහා පවතින කෙටිමං යතුරක් මාරු නොකරන්න. නිවැරදි තලයේ නිදහස් යතුරක් සොයන්න.
3. `Alt` භාවිතා කරන්න එය නොමැති කෙටිමං යතුරෙහිම ප්‍රභේදයක් සඳහා පමණි.

කෙටිමං යතුරු කිහිපයක් පහසු නිසා මෙම නීති කඩ කරයි. ඊතලයක් හෝ `Tab` සමඟ `Shift` යනු යෙදුමක් විවෘත කිරීම වෙනුවට මාරු කිරීම හෝ ආපසු හැරවීම වන අතර, `Print`, media යතුරු, `Alt + Tab`, සහ `Ctrl + Alt + Del` අනෙක් සෑම තැනකම මෙන්ම ක්‍රියා කරයි. ඒවා ව්‍යතිරේක මිස, පිටපත් කළ යුතු රටා නොවේ.

පෙරනිමියක් ඔබට නොගැලපේ නම් (ඔබට Windows වල මෙන් screenshots සඳහා `Super + Shift + S` අවශ්‍ය යැයි සිතමු), එය `~/.config/hypr/bindings.lua` හි නැවත බඳින්න.

## සංචාලනය

| කෙටිමං යතුර | කාර්යය |
| ----------------------- | --------------------- |
| `Super + Space` | Omarchy මෙනුව (යෙදුම් සහ අනෙක් සියල්ල) |
| `Super + Alt + Space` | යෙදුම් grid එක |
| `Super + Escape` | පද්ධති මෙනුව (අත්හිටුවීම, නැවත ආරම්භ කිරීම, ආදිය) |
| `Super + Ctrl + L` | පරිගණකය අගුළු දමන්න |
| `Super + W` or `Super + Q` | කවුළුව වසන්න |
| `Ctrl + Alt + Del` | සියලුම කවුළු වසන්න |
| `Super + K` | සියලුම කෙටිමං යතුරු පෙන්වන්න |
| `Super + Alt + K` | tmux කෙටිමං යතුරු පෙන්වන්න |
| `Super + Ctrl + K` | herdr කෙටිමං යතුරු පෙන්වන්න |
| `Super + M` | කවුළුව dock එකට අවම කරන්න |
| `Super + T` | කවුළුව tiling/floating අතර ටොගල් කරන්න |
| `Super + J` | කවුළුවේ පිහිටීම ටොගල් කරන්න (තිරස්/සිරස්) |
| `Super + O` | කවුළුව sticky'n'floating වෙත පොප් කිරීම ටොගල් කරන්න |
| `Super + L` | dwindle, floating, සහ scrolling layouts හරහා චක්‍රීයව යන්න |
| `Super + Alt + L` | layouts හරහා ආපසු චක්‍රීයව යන්න |
| `Super + F` | පූර්ණ තිරයට යන්න |
| `Super + Alt + F` | පූර්ණ පළලට යන්න |
| `Super + Ctrl + F` | කවුළුව තුළ පූර්ණ තිරයට යන්න |
| `Super + 1…9/0` | අවධානය යොමු වූ monitor එකේ නිශ්චිත workspace එකට පනින්න (0 යනු 10 වේ) |
| `Super + Tab` | අවධානය යොමු වූ monitor එකේ ඊළඟ workspace එකට පනින්න |
| `Super + Shift + Tab` | අවධානය යොමු වූ monitor එකේ පෙර workspace එකට පනින්න |
| `Super + Ctrl + Tab` | අවධානය යොමු වූ monitor එකේ කලින් workspace එකට පනින්න |
| `Super + Shift + 1…9/0` | අවධානය යොමු වූ monitor එකේ workspace එකට කවුළුව ගෙන යන්න |
| `Super + Shift + Alt + 1…9/0` | පසුපස නොයා අවධානය යොමු වූ monitor එකේ workspace එකට කවුළුව ගෙන යන්න |
| `Super + S` | පූර්ණ scratchpad ටොගල් කරන්න |
| `Super + Alt + S` | කවුළුව පූර්ණ scratchpad එකට ගෙන යන්න |
| `Super + the key above Tab` (grave on US layouts) | Quake console ටොගල් කරන්න |
| `Super + Shift + the key above Tab` (grave on US layouts) | කවුළුව Quake console එකට ගෙන යන්න |
| `Super + Shift + Ctrl + Arrows` | එම දිශාවේ ඇති monitor එකට කවුළුව ගෙන යන්න |
| `Super + Shift + Alt + Arrows` | එම දිශාවේ ඇති monitor එකට workspace එක ගෙන යන්න |
| `Super + Arrow` | ඊතලයේ දිශාවේ ඇති කවුළුවට අවධානය ගෙන යන්න, තිරයේ කෙළවරේදී එම පැත්තේ ඇති monitor එකට මාරු වෙමින් |
| `Super + Shift + Arrow` | ඊතලයේ දිශාවේ ඇති තවත් කවුළුවක් සමඟ කවුළුව මාරු කරන්න, එම පැත්තේ ඇති monitor එකේ එකක් ද ඇතුළුව |
| `Super + Minus` | කවුළුව වම්පසට පුළුල් කරන්න |
| `Super + Equal` | කවුළුව වම්පසින් හකුලන්න |
| `Super + Shift + Minus` | කවුළුව ඉහළට හකුලන්න |
| `Super + Shift + Equal` | කවුළුව පහළට පුළුල් කරන්න |
| `Super + Alt + Minus/Equal` | කුඩා පියවර වලින් එම ප්‍රමාණය වෙනස් කිරීමම |
| `Super + Ctrl + Minus/Equal` | විශාල පියවර වලින් එම ප්‍රමාණය වෙනස් කිරීමම |
| `Super + Alt + Home` | කවුළුවේ පළල සුරකින්න |
| `Super + Home` | සුරකින ලද කවුළුවේ පළල ප්‍රතිසාධනය කරන්න |
| `Super + Left Mouse` | කවුළුව එහා මෙහා ඇදගෙන යන්න |
| `Super + Right Mouse` | කවුළුවේ ප්‍රමාණය වෙනස් කරන්න |
| `Super + Scroll Wheel` | අවධානය යොමු වූ monitor එකේ workspaces හරහා scroll කරන්න |
| `Super + G` | කවුළු grouping ටොගල් කරන්න |
| `Super + Alt + G` | කවුළුව grouping වලින් පිටතට ගෙන යන්න |
| `Super + Alt + Tab` | grouping එකේ කවුළු අතර චක්‍රීයව යන්න |
| `Super + Alt + Shift + Tab` | grouping එකේ කවුළු අතර ආපසු චක්‍රීයව යන්න |
| `Super + Alt + Scroll Wheel` | grouping එකේ කවුළු අතර චක්‍රීයව යන්න |
| `Super + Alt + 1/2/3/4/5` | grouping එකේ නිශ්චිත කවුළුවට පනින්න |
| `Super + Alt + Arrow` | ඊතලයේ දිශාවට කවුළුව grouping එකට ගෙන යන්න, එම පැත්තේ ඇති monitor එකේ එකක් ද ඇතුළුව |
| `Super + Ctrl + Left/Right` | tiling group එකක් තුළ කවුළු අතර ගමන් කරන්න |
| `Super + Ctrl + Z` | තිරය විශාලනය කරන්න (වැඩි zoom සඳහා නැවත කරන්න) |
| `Super + Ctrl + Alt + Z` | තිරයෙන් සම්පූර්ණයෙන්ම විශාලනය අඩු කරන්න |
| `Super + /` | monitor scaling විකල්ප හරහා ඉදිරියට යන්න |
| `Super + Alt + /` | monitor scaling විකල්ප හරහා ආපසු යන්න |
| `Alt + Tab` | සක්‍රිය workspace එකේ කවුළු හරහා ඉදිරියට චක්‍රීයව යන්න |
| `Alt + Shift + Tab` | සක්‍රිය workspace එකේ කවුළු හරහා ආපසු චක්‍රීයව යන්න |
| `Ctrl + Alt + Tab` | monitors හරහා අවධානය ඉදිරියට චක්‍රීයව යන්න |
| `Ctrl + Alt + Shift + Tab` | monitors හරහා අවධානය ආපසු චක්‍රීයව යන්න |
| `Super + I` | ආදාන භාෂාව මාරු කරන්න (layouts එකකට වඩා හෝ ආදාන ක්‍රම ඇති විට) |
| `Super + Shift + I` | ආදාන භාෂාව ආපසු මාරු කරන්න |

touchpad එකක, ඇඟිලි තුනේ සහ හතරේ swipes මගින් workspaces මාරු කරයි, කවුළු ගෙන යයි, සහ මෙනුව සහ Quake console එක විවෘත කරයි; gestures සඳහා [යතුරුපුවරුව, මූසිකය, සහ trackpad](34-keyboard-mouse-trackpad.md) බලන්න.

ප්‍රමාණය වෙනස් කිරීමේදී 0 ට දකුණින් ඇති යතුරු දෙක භාවිතා වේ, ඔබේ යතුරුපුවරුව ඒවා මත කුමක් මුද්‍රණය කර තිබුණත්: US යතුරුපුවරු වල `-` සහ `=`, Danish සහ Swedish වල `+` සහ `´`, Norwegian වල `+` සහ `\`, German වල `ß` සහ `´`, Spanish වල `'` සහ `¡`, සහ Japanese (JIS) වල `-` සහ `^`. `Super + K` මඟින් ඒවා ඔබේ යතුරුපුවරුව මුද්‍රණය කරන ආකාරයෙන් ලැයිස්තුගත කරයි. JIS වල, `Super + ^` යනු `Super + Equal` වන අතර, `Super + Shift + -` (මගින් `=` ටයිප් වේ) යනු `Super + Shift + Minus` වේ. Monitor scaling සහ password manager `/` භාවිතා කරයි; බොහෝ European ඒවා මෙන්, `/` Shift සමඟ පමණක් ටයිප් වන layouts වල, ඒවා දකුණු Shift එකට වම්පසින් ඇති යතුර භාවිතා කරයි (Danish සහ German වල `-`).

## පද්ධති පාලන

| කෙටිමං යතුර | කාර්යය |
| ----------------------- | --------------------- |
| `Super + Ctrl + A` | Audio පැනලය |
| `Super + Ctrl + B` | Bluetooth පැනලය |
| `Super + Ctrl + N` | Wifi/network පැනලය |
| `Super + Ctrl + D` | Display පැනලය |
| `Super + Ctrl + P` | Power පැනලය |
| `Super + Ctrl + X` | Agents පැනලය |
| `Super + Ctrl + Alt + D` | Calendar පැනලය |
| `Super + Ctrl + Alt + E` | World clock පැනලය |
| `Super + Ctrl + 1-9` | පිහිටීම අනුව bar පැනලය ටොගල් කරන්න |
| `Super + Ctrl + S` | බෙදාගැනීමේ මෙනුව (LocalSend හරහා) |
| `Super + Ctrl + C` | Capture පාලන (screenshot/-recording/picker) |
| `Super + Ctrl + O` | Toggle මෙනුව |
| `Super + Ctrl + H` | Hardware මෙනුව |
| `Super + Ctrl + E` | Emoji picker |
| `Super + Ctrl + .` | මාධ්‍ය transcode කරන්න |
| `Super + Shift + Ctrl + A` | ඔබේ පෙරනිමි agent ආරම්භ කරන්න |
| `Power` key | පද්ධති මෙනුව |
| `Super + Shift + Copilot` key | Omarchy මෙනුව |

## සීරුමාරු

| කෙටිමං යතුර | කාර්යය |
| ----------------------- | --------------------- |
| `Shift + Brightness Up` | උපරිම තිර දීප්තිය |
| `Shift + Brightness Down` | අවම තිර දීප්තිය |
| `Alt + Brightness Up/Down` | නිවැරදි 1% දීප්ති වෙනස්කම් |
| `Alt + Volume Up/Down` | නිවැරදි 1% ශබ්ද වෙනස්කම් |
| `Keyboard Brightness Up/Down` | යතුරුපුවරු backlight දීප්තිමත්/අඳුරු |
| `Keyboard Backlight` | යතුරුපුවරු backlight මට්ටම් චක්‍රීයව යන්න |
| `Ctrl + Brightness Up/Down` | තමන්ගේම යතුරු නොමැති යතුරුපුවරු වල, යතුරුපුවරු backlight දීප්තිමත්/අඳුරු |
| `Mic Mute` | microphone එක නිහඬ කරන්න |
| `Shift + Mute` | ශ්‍රව්‍ය ප්‍රතිදානය මාරු කරන්න |
| `Touchpad Toggle` | touchpad එක සක්‍රිය හෝ අක්‍රිය කරන්න |
| `Display` key | workspace layout එක චක්‍රීයව යන්න |
| `Alt + Play` | ඊළඟ track එක |
| `Alt + Shift + Play` | පෙර track එක |

## යෙදුම් දියත් කිරීම

| කෙටිමං යතුර | කාර්යය |
| ----------------------- | --------------------- |
| `Super + Return` | Terminal |
| `Super + Alt + Return` | Tmux terminal |
| `Super + Ctrl + Return` | Herdr (agent manager) |
| `Super + Shift + Return` or `Super + Shift + B` | Browser |
| `Super + Shift + Alt + B` | Browser (private/incognito) |
| `Super + Shift + F` | File manager |
| `Super + Shift + Alt + F` | terminal එකේ cwd එකේ File manager |
| `Super + Shift + M` | Music (Spotify) |
| `Super + Shift + Alt + M` | Music (cliamp) |
| `Super + Shift + /` | Password manager (1password) |
| `Super + Shift + Q` or `Calculator` key | Calculator (Omacalc) |
| `Super + Shift + D` | Docker (lazydocker, once installed) |
| `Super + Shift + T` | Activity (btop) |
| `Super + Shift + N` | Editor (Plain, or your chosen default) |
| `Super + Shift + C` | Calendar ([HEY](https://hey.com/)) |
| `Super + Shift + E` | Email ([HEY](https://hey.com/)) |
| `Super + Shift + Alt + E` | New email ([HEY](https://hey.com/)) |
| `Super + Shift + A` | AI (ChatGPT) |
| `Super + Shift + Alt + A` | AI (Grok) |
| `Super + Shift + G` | Messenger (Signal) |
| `Super + Shift + P` | Google Photos |
| `Super + Shift + S` | Google Maps |
| `Super + Shift + Alt + G` | Messenger (WhatsApp) |
| `Super + Shift + Ctrl + G` | Messenger (Google) |
| `Super + Shift + O` | Obsidian |
| `Super + Shift + W` | Writing (Omawrite) |
| `Super + Shift + X` | X |
| `Super + Shift + Alt + X` | X (new post) |
| `Super + Shift + Y` | YouTube |

බන්ධන `~/.config/hypr/bindings.lua` හි වෙනස් කරන්න/එක් කරන්න.

China edition එකේ, mainland China හි ක්‍රියා නොකරන සේවාවන් සඳහා වන hotkeys ඒවායේ දේශීය ආදේශක වෙත යයි: `Super + Shift + A` DeepSeek විවෘත කරයි, `Super + Shift + Alt + A` Qwen, `Super + Shift + Y` Bilibili, `Super + Shift + S` Amap, සහ `Super + Shift + X` Weibo. Spotify, Signal, HEY, WhatsApp, Google Messages, සහ Google Photos hotkeys එහි බන්ධනය නොකර තබා ඇත.

## සාර්වත්‍රික clipboard

| කෙටිමං යතුර | කාර්යය |
| ----------------------- | --------------------- |
| `Super + A` | `Ctrl + A` සහාය දක්වන යෙදුම් වල සියල්ල තෝරන්න |
| `Super + C` | පිටපත් කරන්න |
| `Super + X` | කපන්න (terminal එකේ නොවේ) |
| `Super + V` | අලවන්න |
| `Super + Ctrl + V` | Clipboard manager |

සාමාන්‍යයෙන් Linux වල, terminal එකේ copy'n'paste කිරීමට ඔබට `Ctrl + Shift + C/V` අවශ්‍ය වන අතර අනෙක් සෑම තැනකම එය කිරීමට `Ctrl + C/V` අවශ්‍ය වේ. මෙම Omarchy ඒකාබද්ධ clipboard hotkeys සෑම තැනකම ක්‍රියා කරයි.

## Capture

| කෙටිමං යතුර | කාර්යය |
| ------------------- | ------------------------------ |
| `Print Screen` | Screenshot |
| `Super + Ctrl + Alt + C` | Screenshot (එම රූපයම, Print Screen යතුරක් නොමැති යතුරුපුවරු සඳහා) |
| `Super + Ctrl + C` | Capture මෙනුව |
| `Alt + Print Screen` | Screenrecord |
| `Super + Shift + Ctrl + Alt + C` | ශ්‍රව්‍ය නොමැතිව Screenrecord, මෙනුව මඟ හරිමින් (නැවැත්වීමට නැවත ඔබන්න) |
| `Super + Print Screen` | Color picker |
| `Super + Ctrl + Print Screen` | clipboard එකට පෙළ උපුටා ගැනීම |
| `Super + Alt + [` | පටිගත කරන අතරතුර webcam overlay එක කුඩා කරන්න |
| `Super + Alt + ]` | පටිගත කරන අතරතුර webcam overlay එක විශාල කරන්න |
| `Alt + Shift + L` | webapp හෝ browser එකෙන් වත්මන් URL එක පිටපත් කරන්න |
| `Alt + Shift + D` | වත්මන් පිටුවේ වීඩියෝව `~/Videos` වෙත බාගන්න |
| `Alt + Space` | dictation ආරම්භ කරන්න/නවත්වන්න (අවශ්‍යයි _Setup > Defaults > Dictation_) |
| `Right Alt` | dictate කිරීමට අල්ලාගෙන සිටින්න (අවශ්‍යයි _Setup > Defaults > Dictation_) |

screenrecordings සමඟ, hotkey එක මුලින්ම ඔබට අවශ්‍ය ශ්‍රව්‍යය කුමක්දැයි අසයි, ඉන්පසු පටිගත කිරීම ආරම්භ කරයි. එය නැවැත්වීමට නැවත ඔබන්න. විස්තර සඳහා [screenshots සහ recording](12-screenshots-recording.md) බලන්න.

සියලුම capture විකල්ප Omarchy මෙනුවේ (`Super + Space`) _Trigger > Capture_ යටතේද ලබාගත හැකිය.

## දැනුම්දීම්

| කෙටිමං යතුර | කාර්යය |
| ----------------------- | --------------------- |
| `Super + ,` | නවතම දැනුම්දීමට ක්‍රියා කරන්න: එය විවෘත කරන්න හෝ එහි ඇති එකම බොත්තම ඔබන්න, එහි තේරීම් වලින් තෝරන්න, හෝ කිසිවක් නොමැති විට එය ඉවත් කරන්න |
| `Super + Shift + ,` | සියලුම දැනුම්දීම් ඉවත් කරන්න |
| `Super + Ctrl + ,` | යතුරුපුවරුවෙන් දැනුම්දීම් පාලනය කරන්න |
| `Super + Alt + ,` | නවතම දැනුම්දීම ඉවත් කරන්න |
| `Super + Shift + Alt + ,` | දැනුම්දීම් ඉතිහාසය විවෘත කරන්න |
| `Super + Ctrl + Alt + ,` | දැනුම්දීම් නිහඬ කිරීම ටොගල් කරන්න |

## Style

| කෙටිමං යතුර | කාර්යය |
| ----------------------- | --------------------- |
| `Super + Ctrl + T` | නව theme එකක් තෝරන්න (එසේම `Super + Ctrl + Shift + Space`) |
| `Super + Ctrl + W` | theme background තෝරන්න (එසේම `Super + Ctrl + Space`) |
| `Super + Backspace` | කවුළුවක විනිවිදභාවය ටොගල් කරන්න |
| `Super + Ctrl + Backspace` | තනි-කවුළු square aspect ටොගල් කරන්න |

අමතර background රූප `~/.config/omarchy/backgrounds/<theme name>` හි තිබේ. Omarchy මෙනුවේ _Install > Style > Background_ හරහාද ලබාගත හැකිය.

සියලුම style විකල්ප Omarchy මෙනුවේ (`Super + Space`) _Appearance_ යටතේද ලබාගත හැකිය.

## Toggles

| කෙටිමං යතුර | කාර්යය |
| ----------------------- | --------------------- |
| `Super + Ctrl + I` | idle විට අගුළු දැමීම ටොගල් කරන්න |
| `Super + Ctrl + Delete` | laptop display සක්‍රිය/අක්‍රිය ටොගල් කරන්න |
| `Super + Ctrl + Alt + Delete` | laptop display mirroring ටොගල් කරන්න |
| `Super + Shift + Space` | ඉහළ bar එක ටොගල් කරන්න |
| `Shift + Mute` | ඊළඟ ශ්‍රව්‍ය ප්‍රතිදානයට මාරු වන්න |
| `Shift + Play` | ඊළඟ media ප්‍රභවයට මාරු වන්න |
| `Super + Shift + Backspace` | කවුළු හිඩැස් ටොගල් කරන්න |
| `Super + Ctrl + Alt + F` | පූර්ණ තිර desktop ටොගල් කරන්න (ඉහළ bar එක + කවුළු හිඩැස්) |

## මතක් කිරීම්

| කෙටිමං යතුර | කාර්යය |
| ----------------------- | --------------------- |
| `Super + Ctrl + R` | මතක් කිරීමක් සකසන්න |
| `Super + Ctrl + Alt + R` | සියලුම මතක් කිරීම් බලන්න |
| `Super + Ctrl + Shift + R` | සියලුම මතක් කිරීම් ඉවත් කරන්න |

## නිවේදන

| කෙටිමං යතුර | කාර්යය |
| ----------------------- | --------------------- |
| `Super + Ctrl + Alt + T` | වේලාව දැනුම්දීමක් ලෙස පෙන්වන්න |
| `Super + Ctrl + Alt + B` | battery දැනුම්දීමක් ලෙස පෙන්වන්න |
| `Super + Ctrl + Alt + W` | කාලගුණය දැනුම්දීමක් ලෙස ටොගල් කරන්න |

## Tmux

Prefix යතුර `Ctrl + Space` වේ (`Ctrl + B` ද ක්‍රියා කරයි). ඔබට මෙම බන්ධන `~/.config/tmux/tmux.conf` හි වෙනස් කළ හැකිය.

### Panes

| කෙටිමං යතුර | කාර්යය |
| ----------------------- | --------------------- |
| `Prefix + v` | පැත්තෙන් pane එක බෙදන්න (සිරස්) |
| `Prefix + h` | පහළින් pane එක බෙදන්න (තිරස්) |
| `Prefix + x` | pane එක විනාශ කරන්න |
| `Prefix + z` | pane zoom ටොගල් කරන්න (fullscreen) |
| `Alt + Enter` | පහළින් pane එක බෙදන්න (prefix නැත) |
| `Alt + Shift + Enter` | පැත්තෙන් pane එක බෙදන්න (prefix නැත) |
| `Alt + Escape` | pane එක විනාශ කරන්න (prefix නැත) |
| `Ctrl + Alt + Arrows` | panes අතර ගමන් කරන්න |
| `Ctrl + Alt + Shift + Arrows` | panes වල ප්‍රමාණය වෙනස් කරන්න |

### Windows

| කෙටිමං යතුර | කාර්යය |
| ----------------------- | --------------------- |
| `Prefix + c` | නව කවුළුවක් |
| `Prefix + k` | කවුළුව විනාශ කරන්න |
| `Prefix + r` | කවුළුව නැවත නම් කරන්න |
| `Alt + 1-9` | නිශ්චිත කවුළුවට යන්න |
| `Alt + Arrow Left/Right` | කවුළු අතර ගමන් කරන්න |
| `Alt + Shift + Arrow Left/Right` | කවුළුව වමට/දකුණට ගෙන යන්න |

### Sessions

| කෙටිමං යතුර | කාර්යය |
| ----------------------- | --------------------- |
| `Prefix + C` | නව සැසියක් |
| `Prefix + K` | සැසිය විනාශ කරන්න |
| `Prefix + R` | සැසිය නැවත නම් කරන්න |
| `Prefix + N` | ඊළඟ සැසිය |
| `Prefix + P` | පෙර සැසිය |
| `Alt + Arrow Up/Down` | සැසි අතර ගමන් කරන්න |
| `Prefix + s` | සැසි ලැයිස්තුගත කරන්න |
| `Prefix + d` | සැසියෙන් වෙන් වන්න |

### Copy mode (vi-style)

| කෙටිමං යතුර | කාර්යය |
| ----------------------- | --------------------- |
| `Prefix + [` | copy mode එකට ඇතුළු වන්න |
| `v` | තේරීම ආරම්භ කරන්න (copy mode එකේ) |
| `y` | තේරීම පිටපත් කරන්න (copy mode එකේ) |

### General

| කෙටිමං යතුර | කාර්යය |
| ----------------------- | --------------------- |
| `Prefix + q` | config නැවත පූරණය කරන්න |
| `Prefix + ?` | Tmux keybindings පෙන්වන්න |
| `Prefix + :` | Command prompt |

### Tmux layout functions

මෙම functions Tmux සැසියක් තුළ ධාවනය කළ යුතුය.

| Command | Function |
| ------- | -------- |
| `tdl <ai> [<second_ai>]` | editor, AI, සහ terminal සමඟ dev layout එකක් සාදන්න |
| `tdlm <ai> [<second_ai>]` | උප නාමාවලියකට dev layout එකක් සාදන්න |
| `tds` | editor, diff watcher, terminal, සහ opencode සමඟ dev square එකක් සාදන්න |
| `tsl <count> <command>` | multi-pane swarm layout එකක් සාදන්න |

## Ghostty Terminal

Ghostty terminal Omarchy මෙනුව හරහා _Install > Terminal_ භාවිතයෙන් ස්ථාපනය කෙරේ.

| කෙටිමං යතුර | කාර්යය |
| ----------------------- | --------------------- |
| `Ctrl + Shift + E` | පහළින් නව split එකක් |
| `Ctrl + Shift + O` | පැත්තෙන් නව split එකක් |
| `Ctrl + Alt + Arrows` | splits අතර ගමන් කරන්න |
| `Super + Ctrl + Shift + Arrows` | split එක පේළි 10කින් ප්‍රමාණය වෙනස් කරන්න |
| `Super + Ctrl + Shift + Alt + Arrows` | split එක පේළි 100කින් ප්‍රමාණය වෙනස් කරන්න |
| `Ctrl + Shift + T` | නව tab එකක් |
| `Ctrl + Shift + Arrows` | tabs අතර ගමන් කරන්න |
| `Alt + Numbers` | නිශ්චිත tab එකට යන්න |
| `Shift + Pg Up/Down` | ඉතිහාසය scroll කරන්න |
| `Ctrl + Left mouse` | සබැඳිය browser එකේ විවෘත කරන්න |

## File Manager

| කෙටිමං යතුර | කාර්යය |
| ------------------- | ------------------------------ |
| `Ctrl + L` | path එකට යන්න |
| `Space` | ගොනුව පෙරදක්වන්න (ඊතල මඟින් සංචාලනය කරන්න) |
| `Alt + Up` | මව් folder එකට ඉහළට යන්න |

## Neovim (w/ lazyvim)

### Navigation

| කෙටිමං යතුර | කාර්යය |
| ------------------------ | ------------------------------- |
| `Space` | විධාන විකල්ප පෙන්වන්න |
| `Space Space` | fuzzy සෙවුම හරහා ගොනුව විවෘත කරන්න |
| `Space E` | sidebar ටොගල් කරන්න |
| `Space G G` | git පාලන පෙන්වන්න |
| `Space S G` | ගොනු අන්තර්ගතය සොයන්න |
| `Ctrl + W W` | sidebar සහ editor අතර පනින්න |
| `Ctrl + Left/right arrow` | sidebar එකේ ප්‍රමාණය වෙනස් කරන්න |
| `Shift + H` | වම් ගොනු tab එකට යන්න |
| `Shift + L` | දකුණු ගොනු tab එකට යන්න |
| `Space B D` | ගොනු tab එක වසන්න |

### While in sidebar

| කෙටිමං යතුර | කාර්යය |
| ------------------------ | ------------------------------- |
| `A` | මව් dir එකේ නව ගොනුවක් එක් කරන්න |
| `Shift + A` | මව් dir එකේ නව subdir එකක් එක් කරන්න |
| `D` | උද්දීපනය කළ ගොනුව/dir මකන්න |
| `M` | උද්දීපනය කළ ගොනුව/dir ගෙන යන්න |
| `R` | උද්දීපනය කළ ගොනුව/dir නැවත නම් කරන්න |
| `?` | සියලුම විධාන සඳහා උදව් පෙන්වන්න |

[LazyVim මගින් වින්‍යාස කර ඇති සියලුම Neovim hotkeys බලන්න](https://www.lazyvim.org/keymaps).

## ඉක්මන් Emojis

ඔබට `Super + Ctrl + E` භාවිතා කළ හැකිය සම්පූර්ණ emoji picker එකක් පෙන්වීමට, එය ඔබේ තේරීම ඔබ සිටින app එකට කෙලින්ම ටයිප් කරයි, හෝ ඔබට මෙම ඉක්මන් ප්‍රවේශ විකල්ප භාවිතා කළ හැකිය.

| කෙටිමං යතුර | EM | ඉඟිය |
| ------------ | -- | ---------- |
| `Shift + CapsLock M S` | 😄 | සිනහව |
| `Shift + CapsLock M C` | 😂 | හැඬීම |
| `Shift + CapsLock M L` | 😍 | ආදරය |
| `Shift + CapsLock M V` | ✌️ | ජයග්‍රහණය |
| `Shift + CapsLock M H` | ❤️ | හදවත |
| `Shift + CapsLock M Y` | 👍 | ඔව් |
| `Shift + CapsLock M N` | 👎 | නැත |
| `Shift + CapsLock M F` | 🖕 | fuck |
| `Shift + CapsLock M W` | 🤞 | ප්‍රාර්ථනාව |
| `Shift + CapsLock M R` | 🤘 | rock |
| `Shift + CapsLock M K` | 😘 | හාදුව |
| `Shift + CapsLock M E` | 🙄 | eyeroll |
| `Shift + CapsLock M I` | 😉 | wink |
| `Shift + CapsLock M P` | 🙏 | යාච්ඤාව |
| `Shift + CapsLock M D` | 🤤 | drool |
| `Shift + CapsLock M M` | 💰 | මුදල් |
| `Shift + CapsLock M X` | 🎉 | xellebrate |
| `Shift + CapsLock M 1` | 💯 | 100% |
| `Shift + CapsLock M T` | 🥂 | toast |
| `Shift + CapsLock M O` |👌 | ok |
| `Shift + CapsLock M G` |👋 | ආචාරය |
| `Shift + CapsLock M A` |💪 | අත |
| `Shift + CapsLock M B` |🤯 | blowing |

## ඉක්මන් සම්පූර්ණ කිරීම්

| කෙටිමං යතුර | සම්පූර්ණ කිරීම |
| ------------ |  ---------- |
| `Shift + CapsLock Space Space` | — (mdash) |
| `Shift + CapsLock Space N` | ඔබේ නම (setup එකේදී ඇතුළත් කළ පරිදි) |
| `Shift + CapsLock Space E` | ඔබේ email (setup එකේදී ඇතුළත් කළ පරිදි) |

ඔබට `~/.XCompose` සංස්කරණය කිරීමෙන් ඔබේම තවත් එක් කළ හැකිය, ඉන්පසු වෙනස්කම් ලබා ගැනීමට terminal එකේ `omarchy restart xcompose` ධාවනය කරන්න.
