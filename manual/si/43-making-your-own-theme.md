# ඔබේම තේමාවක් සාදා ගැනීම

තේමාවක් යනු `~/.config/omarchy/themes` තුළ ඇති ෆෝල්ඩරයකි. එහි හදවත වන්නේ වර්ණ අඩංගු එක් ගොනුවක් වන `colors.toml` වන අතර, Omarchy එය තේමා කරන සෑම app එකක් සඳහාම ගැලපෙන configs බවට පත් කරයි. ඔබේ තේමාව එම ෆෝල්ඩරය තුළ ඇති තාක් කල්, එය තේමා තේරීමේ මෙනුවට ඇතුළත් වේ.

එය සාදා ගත හැකි ක්‍රම තුනක් ඇත:

- **agent කෙනෙකු සමඟ.** agents පැනලයේ _Vibe Studios > Theme_ තෝරන්න, app launcher එකෙන් Theme Studio විවෘත කරන්න, නැතහොත් `omarchy studio theme` ධාවනය කරන්න, ඉන්පසු පෙනුමක්, මනෝභාවයක් හෝ ස්ථානයක් විස්තර කරන්න. ඔබේ agent එය මත වැඩ කරන අතරතුර Theme Studio තේමාව desktop එකක් ලෙස අඳියි. windows නොමැතිව wallpaper එක බැලීමට desktop එක click කරන්න, ඕනෑම වර්ණයක් හෝ wallpaper එකක් ඔබම වෙනස් කරන්න, ඔබට එය හිතට ඇල්ලූ විට _Apply theme_ ඔබන්න.
- **අතින්ම.** පවතින තේමාවලින් එකක් පදනම ලෙස පිටපත් කරන්න (`/usr/share/omarchy/themes` දෙස බලන්න), ඉන්පසු ඔබේ සතුටු වන තුරු සීරුමාරු කරන්න.
- **Aether සමඟ.** ඇතුළත් කර ඇති Aether application එක මඟින් අලංකාර GUI එකක් භාවිතා කර වර්ණ සමඟ සෙල්ලම් කරමින් සහ backgrounds සොයමින් නව තේමාවක් නිර්මාණය කිරීමට ඔබට ඉඩ ලැබේ. `Super + Alt + Space` මත ඇති apps grid එකෙන් එය ආරම්භ කරන්න.

### `colors.toml` මඟින් තේමා වන්නේ මොනවාද

ඔබට සීරුමාරු කිරීමට ඇති ප්‍රධාන ගොනුව `colors.toml` වේ. එය පහත දේ සඳහා configurations ජනනය කිරීමට භාවිතා කරන වර්ණ කට්ටලය නිර්වචනය කරයි:

- සම්පූර්ණ Omarchy shell එක (top bar එක, menu එක, notifications, OSD සහ lock screen එක) සහ Hyprland
- terminal එක (Foot/Alacritty/Ghostty/Kitty) සහ btop
- Chrome සහ අනෙකුත් Chromium browsers
- Neovim, Helix, VSCode සහ Obsidian
- Qt apps, app icons, input method එක සහ screen-share picker එක
- keyboard backlight එක
- AI tools කිහිපයක් (Claude, Pi, Hermes, T3 Code, Herdr)

### Light mode එක

ඔබ light mode තේමාවක් සාදන්නේ නම්, ඔබේ `colors.toml` හි ඉහළින්ම `mode = "light"` ලෙස සකසන්න. එවිට එය සියලුම apps සඳහා light mode සමඟ ස්වයංක්‍රීයව යුගලනය වේ. (ඔබේ තේමාවේ root එකේ `light.mode` නම් හිස් ගොනුවක් දැමීමත් වැඩ කරයි.)

### Boot සහ login තිර

boot වන විට drive password එක ඉල්ලන තිරය සහ login තිරය, Omarchy logo එක ඔබේ තේමාවේ `background` එක මත එහි `accent` වර්ණයෙන් අඳින අතර, password field එක එහි `foreground` වර්ණයෙන් සහ වැරදි password එකක් සඳහා `red` වර්ණයෙන් දක්වයි. ඒවා සඳහා අමතරව යැවීමට කිසිවක් නැත, තේමාවක `unlock.png` හෝ `preview-unlock.png` භාවිතා නොවේ. Apple Silicon Macs වල, තේමාව කුමක් වුවත් drive password තිරය Omarchy හි පෙරනිමි පෙනුමම රඳවා ගනී.

### ආරම්භක ශබ්දය

ඔබ log in වන විට තේමාවකට ශබ්දයකින් ඔබව පිළිගත හැක. තත්පර දෙකක් පමණ වන `startup.mp3`, `startup.ogg` හෝ `startup.wav` ගොනුවක් ඔබේ තේමාවේ root එකට එක් කරන්න; තත්පර දෙකහමාරකට වඩා දිග ඕනෑම දෙයක් කපා දමනු ලැබේ. ඔබ _Appearance > Sounds > Startup_ යටතේ ඒවා ක්‍රියාත්මක කරන තුරු Startup sounds අක්‍රියව පවතින අතර, එම ස්ථානය වත්මන් තේමාවේ ශබ්දය ඔබට ඇසීමට වාදනය ද කරයි. එය නැවත ඇසීමට, `omarchy theme startup sound play` ධාවනය කරන්න.

### Omarchy ආවරණය නොකරන apps තේමා කිරීම

ඔබ ඉහත ලැයිස්තුවේ නැති app එකක් භාවිතා කරන්නේ නම්, template එකක් සමඟ එය තේමා කිරීමට ඔබටම Omarchy ට උගන්වා දිය හැක. `~/.config/omarchy/themed/` තුළ, එය ජනනය කරන config එකේ නමට අමතරව `.tpl` දිගුවක් සහිත ගොනුවක් දමන්න, සහ `{{ background }}`, `{{ foreground }}`, `{{ accent }}`, `{{ red }}`, `{{ color0 }}` සිට `{{ color15 }}` දක්වා සහ palette එකේ ඉතිරි කොටස placeholders ලෙස භාවිතා කරමින් config එක ලියන්න. ඔබ සෑම වරක් තේමා මාරු කරන විටම, එම ගොනුව එම තේමාවේ වර්ණ සමඟ නැවත ජනනය වේ.

එම ෆෝල්ඩරයේ පිටපත් කර ගැනීමට සම්පූර්ණයෙන්ම අදහස් දක්වා ඇති `alacritty.toml.tpl.sample` ගොනුවක් ඇත. එය ඔබට භාවිතා කළ හැකි සෑම variable එකක්ම ලැයිස්තුගත කරන අතර, `#` නොමැතිව හෝ දශම RGB ලෙස තම වර්ණ අවශ්‍ය apps සඳහා `_strip` සහ `_rgb` modifiers ද එහි ඇත. ඔබේ templates වලට Omarchy හි ඒවාට වඩා ප්‍රමුඛතාව ලැබෙන නිසා, built-in app එකක් තේමා වන ආකාරය override කිරීමට ද ඔබට මෙය භාවිතා කළ හැක.

### ඔබේ තේමාව බෙදා හැරීම

ඔබේ තේමාව බෙදා ගැනීමට, එය GitHub වැනි පොදු git server එකක් මත තබන්න. එවිට මිනිසුන්ට එම URL එක භාවිතා කර Omarchy menu එකේ (`Super + Space`) _Appearance > Theme > Install_ හරහා එය install කළ හැක.

repo එකට `omarchy-[themename]-theme` ලෙස නම දෙන්න, එවිට installation එකෙන් පසු තේමාව තේමා තේරීමේ මෙනුවේ හුදෙක් `[themename]` ලෙස නිවැරදිව පෙන්වයි. එම `[themename]` තේමාවේ directory නාමය බවට පත් වන නිසා, ඒ සඳහා නීති ඇත:

- එය අකුරකින්, ඉලක්කමකින් හෝ underscore එකකින් ආරම්භ විය යුතුය.
- ඉතිරි කොටසේ අකුරු, ඉලක්කම්, `.`, `_`, `+` සහ `-` අඩංගු විය හැක.
- Capital අකුරු ඔබ වෙනුවෙන් lowercased කෙරේ.
- ඉඩක්, උද්ධෘත ලකුණක් හෝ ඉංග්‍රීසි නොවන අක්ෂරයක් වැනි වෙනත් ඕනෑම දෙයක් install කරන අවස්ථාවේදී ප්‍රතික්ෂේප කෙරේ.

එබැවින් `omarchy-tokyo-night-theme`, `omarchy-flexoki_light-theme` සහ `omarchy-c++-theme` යන සියල්ල ගැටලුවකින් තොරව install වේ.

[omarchy-site repo එක](https://github.com/omacom-io/omarchy-site) වෙත pull request එකක් යැවීමෙන් ඔබේ තේමාව [අමතර තේමා පිටුවට](https://omarchy.org/themes/) එක් කර ගත හැක.

### install කරන ලද තේමාවක අඩංගු විය හැක්කේ මොනවාද

වෙනත් කෙනෙකුගේ තේමාවක් install කිරීමෙන් වෙනස් විය යුත්තේ ඔබේ desktop එක පෙනෙන ආකාරය පමණි, එය ධාවනය කරන දේ කිසිවිටෙක නොවේ. එබැවින් Omarchy තේමා වර්ග දෙකට වෙනස් ලෙස සලකයි:

- `~/.config/omarchy/themes` තුළ **ඔබ විසින්ම ලියන ලද තේමාවක** ඔබට කැමති ඕනෑම දෙයක් අඩංගු විය හැක. එය ඔබේ machine එක සහ ඔබේ ගොනුව වන අතර, Omarchy එහි සියල්ලම යොදයි.
- `omarchy theme install` සමඟ **වෙනත් කෙනෙකුගේ repo එකකින් install කරන ලද තේමාවක්** වර්ණ වන සියල්ල රඳවා ගන්නා අතර, ඔබේ machine එකේ code ධාවනය කරන ගොනු කිහිපය අහිමි කර ගනී.

install කරන ලද තේමාවකින් ඉවත් කරනු ලබන්නේ මොනවාද සහ ඇයි:

| ගොනුව | එය ඉවත් කරන්නේ ඇයි |
| --- | --- |
| ඕනෑම `.lua` ගොනුවක් | තේමාවක `hyprland.lua` යනු ඔබ log in වන විට ඔබේ compositor එක ධාවනය කරන Lua ය |
| terminal configs (`alacritty.toml`, `foot.ini`, `ghostty.conf`, `kitty.conf`) | terminal config එකක් ඔබේ terminal එක ආරම්භ කරන program එක නම් කරයි |
| `vscode.json` | එය install කළ යුතු VSCode extension එකක් නම් කරයි |

තේමාවට `theme.toml` එකක් නොමැති නම්, අනෙක් සියල්ල තේමා කතුවරයා ලියූ ආකාරයටම හරියටම වැඩ කරයි: `btop.theme`, `chromium.theme`, `helix.toml`, `shell.toml`, backgrounds සහ previews යන සියල්ල රඳවා ගනු ලැබේ. ඉවත් කරන ලද දේ පමණක් ඔබේ machine එකේ `colors.toml` වෙතින් නැවත ජනනය වේ. එබැවින් ඔබ තේමාවක් බෙදා හරින්නේ නම්, එය එම ගොනු වටා ගොඩනඟන්න එපා. ඒ වෙනුවට එම පෙනුමම `theme.toml` එකකට දමන්න, එවිට ඒවා එය install කරන සෑම කෙනෙකුටම වැඩ කරයි.

Omarchy එම වර්ග දෙක වෙන්කර හඳුනා ගන්නේ තේමාව තුළ එයටම අයත් git repo එකක් තිබේද යන්න අනුව වන අතර, `omarchy theme install` clone කරන විට ඉතිරි කරන්නේ එයයි.

## මුළු තේමාවටම එක් ගොනුවක්

`theme.toml` එකක සියල්ල අඩංගු විය හැක: වර්ණ, terminals කොතරම් පාරදෘශ්‍යද යන්න, windows වල layout එක, gaps, corners, shadows සහ animations, bar එක, menu එක සහ panels, mouse cursors සහ About හි ඇති logo එක. එවිට එහි පැත්තකින් ඇත්තේ පින්තූර පමණක් වන අතර, පැරණි ගොනු නොසලකා හරිනු ලැබේ. එහි තේමාවේ light සහ dark අනුවාදයක් ද අඩංගු විය හැක:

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

`omarchy theme mode light` සහ `omarchy theme mode dark` සමඟ ඒවා අතර මාරු වන්න. [සෑම setting එකක්ම මෙහි ලැයිස්තුගත කර ඇත](https://github.com/omacom/omarchy/blob/quattro/docs/theming.md#themetoml).
