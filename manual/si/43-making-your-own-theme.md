# ඔබේම තේමාවක් සෑදීම

තේමාවක් යනු `~/.config/omarchy/themes` තුළ ඇති ෆෝල්ඩරයකි. එහි හදවත වන්නේ වර්ණ අඩංගු එක් ගොනුවක් වන `colors.toml` වන අතර, Omarchy එය තේමා කරන සෑම app එකක් සඳහාම ගැලපෙන configs බවට පත් කරයි. ඔබේ තේමාව එම ෆෝල්ඩරය තුළ ඇති තාක් කල්, එය තේමා තේරීමේ මෙනුවට ඇතුළත් වේ.

එකක් සෑදීමට ක්‍රම තුනක් ඇත:

- **agent කෙනෙකු සමඟ.** agents පැනලයේ _Vibe Studios > Theme_ තෝරන්න, app launcher එකෙන් Theme Studio විවෘත කරන්න, නැතහොත් `omarchy studio theme` ධාවනය කරන්න, ඉන්පසු පෙනුමක්, මනෝභාවයක් හෝ ස්ථානයක් විස්තර කරන්න. ඔබේ agent එය මත වැඩ කරන අතරතුර Theme Studio තේමාව desktop එකක් ලෙස අඳියි. මෙනුව සහ පැනල බැලීමට desktop එක click කරන්න, wallpaper එක පමණක් බැලීමට නැවතත් click කරන්න, ඕනෑම වර්ණයක් හෝ wallpaper එකක් ඔබම වෙනස් කරන්න, ඔබට එය කැමති වූ විට _තේමාව යොදන්න_ ඔබන්න. තේමාවකට තබා ගත හැකි සියල්ල අඩංගු එකක් ලබා ගැනීමට _සම්පූර්ණ තේමාවක්_ සලකුණු කරන්න: light සහ dark, window කොන්, gaps සහ borders, animations, පෙනෙන terminals, මෙනු, cursors, සහ ලාංඡන. _මෙම තේමාව තුළ_ මඟින් තේමාවක ඇති දේ පෙන්වා, නැති දේ එකතු කරයි, එබැවින් සරල එකක් පසුව වර්ධනය විය හැකිය.
- **අතින්ම.** පවතින තේමාවලින් එකක් පදනම ලෙස පිටපත් කරන්න (`/usr/share/omarchy/themes` තුළ බලන්න), ඉන්පසු ඔබේ සතුටු වන පරිදි සකස් කරන්න.
- **Aether සමඟ.** ඇතුළත් කර ඇති Aether application එක මඟින් අලංකාර GUI එකක් භාවිතා කරමින් වර්ණ සමඟ සෙල්ලම් කරමින් සහ backgrounds සොයමින් නව තේමාවක් සෑදීමට ඔබට ඉඩ දෙයි. `Super + Alt + Space` මත apps grid එකෙන් එය ආරම්භ කරන්න.

### colors.toml තේමා කරන්නේ කුමක්ද

ඔබට සකස් කිරීමට ඇති ප්‍රධාන ගොනුව `colors.toml` වේ. එය පහත දේවල් සඳහා configurations ජනනය කිරීමට භාවිතා කරන වර්ණ කට්ටලය නිර්වචනය කරයි:

- සම්පූර්ණ Omarchy shell එක (ඉහළ තීරුව, මෙනුව, දැනුම්දීම්, OSD, සහ අගුළු තිරය) සහ Hyprland
- terminal එක (Foot/Alacritty/Ghostty/Kitty) සහ btop
- Chrome සහ අනෙකුත් Chromium browsers
- Neovim, Helix, VSCode, සහ Obsidian
- Qt apps, app අයිකන, input method එක, සහ screen-share picker එක
- keyboard backlight එක
- AI මෙවලම් කිහිපයක් (Claude, Pi, Hermes, T3 Code, Herdr)

### Light mode

ඔබ light mode තේමාවක් සාදන්නේ නම්, ඔබේ `colors.toml` හි ඉහළින්ම `mode = "light"` ලෙස සකසන්න. එවිට එය සියලුම apps සඳහා light mode සමඟ ස්වයංක්‍රීයව යුගලනය වේ. (ඔබේ තේමාවේ මූලයේ `light.mode` නම් හිස් ගොනුවක් දැමීමද ක්‍රියා කරයි.)

### Boot සහ login තිර

boot එකේදී drive මුරපදය ඉල්ලන තිරය සහ login තිරය, ඔබේ තේමාවේ `background` මත එහි `accent` වර්ණයෙන් Omarchy ලාංඡනය අඳින අතර, මුරපද ක්ෂේත්‍රය එහි `foreground` වර්ණයෙන් සහ වැරදි මුරපදයක් සඳහා `red` වර්ණයෙන් දැක්වේ. ඒවා සඳහා අමතර කිසිවක් යැවිය යුතු නැත, නමුත් තේමාවකට මෙය කළ හැකිය: `splash/unlock.png` ලාංඡනයේ ස්ථානය ගනී, `splash/shutdown.png` shutdown තිරයේ අයිකනයේ ස්ථානය ගනී. පික්සල 320 න් 200 දක්වා වූ කුඩා රූප pixel art ලෙස සලකනු ලබන අතර සම්පූර්ණ පියවරවලින් විශාල කරනු ලැබේ; විශාල රූප සම්පූර්ණ විභේදනයෙන් සුමට ලෙස දැක්වේ (unlock සඳහා 1920 න් 1200 දක්වා සහ shutdown සඳහා 960 න් 540 දක්වා). එකක් චලනය කරවීමට, එහි ඊළඟ රාමු `unlock-2.png`, `unlock-3.png` ආදී වශයෙන් (හෝ `shutdown-2.png`) එහි අසලින් එකතු කරන්න, එකම ප්‍රමාණයේ ඒවා 16 ක් දක්වා: drive එක unlock වන අතරතුර unlock රූපය වාදනය වන අතර, යන්ත්‍රය අක්‍රිය වන තෙක් shutdown රූපය වාදනය වේ. `colors.toml` අසල ඇති `unlock.png` හෝ `preview-unlock.png` භාවිතා නොකෙරේ. Apple Silicon Macs වල, තේමාව කුමක් වුවත් drive මුරපද තිරය Omarchy හි පෙරනිමි පෙනුමම රඳවා ගනී.

### ආරම්භක ශබ්දය

තේමාවකට ඔබ log in වන විට ශබ්දයකින් ඔබව පිළිගත හැකිය. තත්පර දෙකක් පමණ වන `startup.mp3`, `startup.ogg` හෝ `startup.wav` එකක් ඔබේ තේමාවේ මූලයට එකතු කරන්න; තත්පර දෙකහමාරක් ඉක්මවා යන ඕනෑම දෙයක් කපා හරිනු ලැබේ. ඔබ _පෙනුම > ශබ්ද > ආරම්භය_ යටතේ ඒවා ක්‍රියාත්මක කරන තෙක් ආරම්භක ශබ්ද අක්‍රියව පවතී, එහිදී වත්මන් තේමාවේ ශබ්දයද ඔබට ඇසීමට වාදනය කෙරේ. එය නැවත ඇසීමට, `omarchy theme startup sound play` ධාවනය කරන්න.

### අයිකන, cursors, screensaver එකක් සහ fonts

තේමාවකට වර්ණවලින් ඔබ්බට ගොස් ඒ සෑම එකකින්ම තමාගේම ඒවා ගෙන ඒමට හැකිය. ඔබේ තේමාව ක්‍රියාත්මකව ඇති අතරතුර ඒවා පෙන්වන අතර, මිනිසුන් තමන් විසින්ම තෝරාගෙන තිබූ දේ ඊළඟ තේමාව සමඟ නැවත පැමිණේ:

- `icons/` තුළ app අයිකන අඩංගු වන අතර, ඒවා [අයිකන කට්ටලයක්](39-themes.md) මෙන් සකස් කර ඇත. Omarchy සතුව දැනටමත් ඇති කට්ටලයක් භාවිතා කිරීමට, ඒ වෙනුවට එය `theme.toml` තුළ නම් කරන්න: `[icons]` යටතේ `name = "Cutout"` යන්නයි. දෙකම ඇති විට, ඔබේ අයිකන එම කට්ටලයට ඉහළින් තැබේ.
- `cursors/` තුළ mouse cursors අඩංගු වන අතර, ඒවා cursor කට්ටලයක් මෙන් සකස් කර ඇත.
- `screensaver/` තුළ loop වන `screensaver.mp4` එකක්, නැතහොත් graphics card එකට ඇඳීමට `screensaver.frag` shader එකක් අඩංගු වේ.
- `fonts/` තුළ තීරුව, මෙනු සහ දැනුම්දීම් සඳහා fonts අඩංගු වේ. `family` හෙවත් font එකේ නම, සහ `file` හෙවත් ෆෝල්ඩරය තුළ ඇති එහි ගොනුව, එකක් තෝරයි: `colors.toml` එකක් ඇති තේමාවක් සඳහා `shell.toml` තුළ `[font]` යටතේ, නැතහොත් සම්පූර්ණ තේමාව අඩංගු වන සහ `colors.toml` හි ස්ථානය ගන්නා `theme.toml` එකක් ඇති තේමාවක් සඳහා `[shell.font]` යටතේ. `theme.toml` එකක `[terminal]` යටතේ `font` එකක් ඇති විට හැර, terminal එක මිනිසුන් තෝරාගත් font එකම රඳවා ගනී.

### Omarchy ආවරණය නොකරන apps තේමා කිරීම

ඔබ ඉහත ලැයිස්තුවේ නැති app එකක් භාවිතා කරන්නේ නම්, template එකක් සමඟින් එය තේමා කරන ආකාරය ඔබටම Omarchy වෙත උගන්විය හැකිය. එය ජනනය කරන config එක අනුව නම් කරන ලද සහ `.tpl` දිගුවක් සහිත ගොනුවක් `~/.config/omarchy/themed/` තුළ දමන්න, සහ `{{ background }}`, `{{ foreground }}`, `{{ accent }}`, `{{ red }}`, `{{ color0 }}` සිට `{{ color15 }}` දක්වා, සහ palette එකේ ඉතිරි කොටස placeholders ලෙස භාවිතා කරමින් config එක ලියන්න. ඔබ සෑම විටම තේමා මාරු කරන විට, එම තේමාවේ වර්ණ සමඟ ගොනුව නැවත ජනනය කෙරේ.

පිටපත් කිරීමට එම ෆෝල්ඩරය තුළ සම්පූර්ණයෙන්ම අදහස් දක්වා ඇති `alacritty.toml.tpl.sample` එකක් ඇත. එහි ඔබට භාවිතා කළ හැකි සෑම variable එකක්ම ලැයිස්තුගත කර ඇති අතර, `#` නොමැතිව හෝ දශම RGB ලෙස තම වර්ණ අවශ්‍ය apps සඳහා `_strip` සහ `_rgb` modifiers ද අඩංගු වේ. ඔබේ templates Omarchy හිම ඒවාට වඩා ප්‍රමුඛතාවය ගන්නා බැවින්, built-in app එකක් තේමා කරන ආකාරය override කිරීමටද ඔබට මෙය භාවිතා කළ හැකිය.

### ඔබේ තේමාව බෙදා හැරීම

ඔබේ තේමාව බෙදා ගැනීමට, එය GitHub වැනි පොදු git server එකක තබන්න. ඉන්පසු මිනිසුන්ට එම URL එක සමඟ Omarchy මෙනුවේ (`Super + Space`) _පෙනුම > තේමාව > Install_ භාවිතයෙන් එය install කළ හැකිය.

repo එක `omarchy-[themename]-theme` ලෙස නම් කරන්න, එවිට install කිරීමෙන් පසු තේමා තේරීමේ මෙනුවේ තේමාව හුදෙක් `[themename]` ලෙස නිවැරදිව පෙන්වයි. එම `[themename]` තේමාවේ directory නම බවට පත් වන බැවින්, ඒ සඳහා නීති ඇත:

- එය අකුරකින්, ඉලක්කමකින්, හෝ underscore එකකින් ආරම්භ විය යුතුය.
- ඉතිරි කොටසේ අකුරු, ඉලක්කම්, `.`, `_`, `+`, සහ `-` අඩංගු විය හැකිය.
- ලොකු අකුරු ඔබ වෙනුවෙන් කුඩා අකුරු බවට පත් කෙරේ.
- හිස්තැනක්, උද්ධෘත ලකුණක්, හෝ ඉංග්‍රීසි නොවන අක්ෂරයක් වැනි වෙනත් ඕනෑම දෙයක් install කරන අවස්ථාවේදී ප්‍රතික්ෂේප කෙරේ.

එබැවින් `omarchy-tokyo-night-theme`, `omarchy-flexoki_light-theme`, සහ `omarchy-c++-theme` යන සියල්ලම ගැටලුවකින් තොරව install වේ.

[omarchy-site repo](https://github.com/omacom-io/omarchy-site) වෙත pull request එකක් යැවීමෙන් ඔබේ තේමාව [අමතර තේමා පිටුවට](https://omarchy.org/themes/) එකතු කරවා ගත හැකිය.

### install කරන ලද තේමාවක අඩංගු විය හැක්කේ කුමක්ද

වෙනත් අයෙකුගේ තේමාවක් install කිරීමෙන් වෙනස් විය යුත්තේ ඔබේ desktop එක පෙනෙන ආකාරය මිස, එය ධාවනය කරන්නේ කුමක්ද යන්න නොවේ. එබැවින් Omarchy තේමා වර්ග දෙකට වෙනස් ලෙස සලකයි:

- `~/.config/omarchy/themes` තුළ **ඔබ විසින්ම ලියන තේමාවක** ඔබට කැමති ඕනෑම දෙයක් අඩංගු විය හැකිය. එය ඔබේ යන්ත්‍රය සහ ඔබේ ගොනුව වන අතර, Omarchy ඒ සියල්ල යොදයි.
- `omarchy theme install` සමඟ **වෙනත් අයෙකුගේ repo එකකින් install කරන ලද තේමාවක්** වර්ණයට අදාළ සියල්ල රඳවා ගන්නා අතර, ඔබේ යන්ත්‍රයේ code ධාවනය කරවන ගොනු අතලොස්ස අහිමි කර ගනී.

install කරන ලද තේමාවකින් ඉවත් කරන්නේ කුමක්ද, සහ ඇයි:

| ගොනුව | එය ඉවත් කරන්නේ ඇයි |
| --- | --- |
| ඕනෑම `.lua` ගොනුවක් | තේමාවක `hyprland.lua` යනු ඔබ log in වන විට ඔබේ compositor ධාවනය කරන Lua ය |
| terminal configs (`alacritty.toml`, `foot.ini`, `ghostty.conf`, `kitty.conf`) | terminal config එකක් ඔබේ terminal එක ආරම්භ කරන program එක නම් කරයි |
| `vscode.json` | එය install කළ යුතු VSCode extension එකක් නම් කරයි |

තේමාවේ `theme.toml` එකක් නොමැති නම්, අනෙකුත් සියල්ල තේමා කතුවරයා ලියූ ආකාරයටම හරියටම ක්‍රියා කරයි: `btop.theme`, `chromium.theme`, `helix.toml`, `shell.toml`, backgrounds, previews, සහ ඕනෑම අයිකන, cursors, screensaver සහ fonts යන සියල්ල රඳවා ගනු ලැබේ. ඉවත් කරන ලද දේ පමණක් ඔබේ යන්ත්‍රයේ `colors.toml` වෙතින් නැවත ජනනය කෙරේ. එබැවින් ඔබ තේමාවක් බෙදා හරින්නේ නම්, එය එම ගොනු වටා ගොඩනඟන්න එපා. ඒ වෙනුවට එම පෙනුමම `theme.toml` එකකට දමන්න, එවිට එය install කරන සෑම දෙනෙකුටම ඒවා ක්‍රියා කරයි.

තේමාව තුළම එහිම git repo එකක් තිබේද යන්න අනුව Omarchy වර්ග දෙක වෙන්කර හඳුනා ගනී, එය clone කරන විට `omarchy theme install` ඉතිරි කරන්නේ එයයි.

## සම්පූර්ණ තේමාව සඳහා එක් ගොනුවක්

`theme.toml` එකකට සියල්ල අඩංගු කළ හැකිය: වර්ණ, terminals කොපමණ පෙනෙන සුළුද යන්න, windows වල සැකැස්ම, gaps, කොන්, සෙවනැලි, animations, titlebars සහ picture frames, තීරුව, මෙනුව සහ පැනල, mouse cursors, සහ About තුළ ඇති ලාංඡනය. එයට තීරුව, dock එක සහ desktop එක මත ඇති අයිකනද සකස් කළ හැකි අතර, ඔබ වෙනත් තේමාවකට මාරු වන විට ඔබේ ඒවා නැවත පැමිණේ. එවිට එහි අසලින් තිබෙන්නේ රූප පමණක් වන අතර, පැරණි ගොනු නොසලකා හරිනු ලැබේ. එයට තේමාවේ light සහ dark අනුවාදයක්ද අඩංගු කළ හැකිය:

```toml
[theme]
mode = "dark"

[hyprland]
rounding = 12

[terminal]
opacity = 0.92

[dark.colors]
background = "#1a1b26"
foreground = "#a9b1d6"
accent = "#7aa2f7"
# and the rest of the palette

[light.colors]
background = "#e1e2e7"
foreground = "#3760bf"
accent = "#2e7de9"
# and the rest of the palette
```

`omarchy theme mode light` සහ `omarchy theme mode dark` සමඟ ඒවා අතර මාරු වන්න. [සෑම සැකසුමක්ම මෙහි ලැයිස්තුගත කර ඇත](https://github.com/omacom/omarchy/blob/quattro/docs/theming.md#themetoml).
