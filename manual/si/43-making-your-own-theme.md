# ඔබේම තේමාවක් සාදා ගැනීම

තේමාවක් යනු `~/.config/omarchy/themes` තුළ ඇති ෆෝල්ඩරයකි. එහි හදවත වන්නේ වර්ණ අඩංගු එක් ගොනුවක් වන `colors.toml` ය, එය Omarchy විසින් එය තේමා කරන සෑම app එකක්ම සඳහා ගැළපෙන configs බවට පත් කරයි. ඔබේ තේමාව එම ෆෝල්ඩරය තුළ ඇති තාක්, එය තේමා තේරීමේ මෙනුවට ඇතුළත් වේ.

එය සෑදීමට ක්‍රම තුනක් ඇත:

- **agent කෙනෙකු සමඟ.** agents පැනලයේ _Vibe Studios > Theme_ තෝරන්න, app launcher එකෙන් Theme Studio විවෘත කරන්න, නැතහොත් `omarchy studio theme` ධාවනය කරන්න, එවිට පෙනුමක්, හැඟීමක් හෝ ස්ථානයක් විස්තර කරන්න. ඔබේ agent එය මත වැඩ කරන අතරතුර Theme Studio විසින් තේමාව desktop එකක් ලෙස අඳියි. windows නොමැතිව wallpaper එක බැලීමට desktop එක click කරන්න, ඕනෑම වර්ණයක් හෝ wallpaper එකක් ඔබම වෙනස් කරන්න, ඔබට එය කැමති වූ විට _Apply theme_ ඔබන්න.
- **අතින්ම.** පවතින තේමාවලින් එකක් පදනමක් ලෙස පිටපත් කරන්න (`/usr/share/omarchy/themes` තුළ බලන්න), ඉන්පසු ඔබේ සතුට අනුව සකසන්න.
- **Aether සමඟ.** ඇතුළත් Aether application එක මඟින් වර්ණ සමඟ සෙල්ලම් කිරීමට සහ backgrounds සෙවීමට ඇති ආකර්ෂණීය GUI එකක් භාවිතා කර නව තේමාවක් සෑදීමට ඔබට ඉඩ දෙයි. `Super + Alt + Space` මත apps grid එකෙන් එය ආරම්භ කරන්න.

### `colors.toml` මඟින් තේමා කරන්නේ කුමක්ද

ඔබට සකස් කිරීමට ඇති ප්‍රධාන ගොනුව `colors.toml` වේ. එය පහත දේ සඳහා configurations උත්පාදනය කිරීමට භාවිතා කරන වර්ණ කට්ටලය නිර්වචනය කරයි:

- සම්පූර්ණ Omarchy shell එක (ඉහළ තීරුව, මෙනුව, දැනුම්දීම්, OSD, සහ lock screen එක) සහ Hyprland
- terminal එක (Foot/Alacritty/Ghostty/Kitty) සහ btop
- Chrome සහ අනෙකුත් Chromium browsers
- Neovim, Helix, VSCode, සහ Obsidian
- Qt apps, app icons, input method එක, සහ screen-share picker එක
- keyboard backlight එක
- AI tools කිහිපයක් (Claude, Pi, Hermes, T3 Code, Herdr)

### Light mode එක

ඔබ light mode තේමාවක් සාදන්නේ නම්, ඔබේ `colors.toml` හි ඉහළින්ම `mode = "light"` ලෙස සකසන්න. එවිට එය සියලු apps සඳහා light mode එක සමඟ ස්වයංක්‍රීයව යුගලනය වේ. (ඔබේ තේමාවේ root එකේ `light.mode` නම් හිස් ගොනුවක් දැමීමත් වැඩ කරයි.)

### Boot සහ login තිර

Boot කිරීමේදී drive password එක ඉල්ලන තිරය සහ login තිරය, Omarchy logo එක ඔබේ තේමාවේ `background` එක මත එහි `accent` වර්ණයෙන් අඳියි, password ක්ෂේත්‍රය එහි `foreground` වර්ණයෙන් සහ වැරදි password එකක් සඳහා `red` වර්ණයෙන් යුක්තව. ඒවා සඳහා අමතරව යැවිය යුතු කිසිවක් නැත, තේමාවක `unlock.png` හෝ `preview-unlock.png` භාවිතා නොවේ. Apple Silicon Macs වල, තේමාව කුමක් වුවත් drive password තිරය Omarchy හි පෙරනිමි පෙනුමම රඳවා ගනියි.

### Omarchy ආවරණය නොකරන apps තේමා කිරීම

ඉහත ලැයිස්තුවේ නැති app එකක් ඔබ භාවිතා කරන්නේ නම්, template එකක් සමඟින් එය තේමා කිරීමට ඔබටම Omarchy ට උගන්වන්න පුළුවන්. එය උත්පාදනය කරන config එකේ නම සමඟ `.tpl` දිගුවක් ද එක් කර නම් කළ ගොනුවක් `~/.config/omarchy/themed/` තුළ දමන්න, තවද `{{ background }}`, `{{ foreground }}`, `{{ accent }}`, `{{ red }}`, `{{ color0 }}` සිට `{{ color15 }}` දක්වා සහ පුවරුවේ ඉතිරි කොටස placeholders ලෙස භාවිතා කර config එක ලියන්න. ඔබ තේමා මාරු කරන සෑම විටම, එම තේමාවේ වර්ණවලින් ගොනුව නැවත උත්පාදනය වේ.

පිටපත් කර ගැනීමට එම ෆෝල්ඩරයේ සම්පූර්ණයෙන් අදහස් දක්වා ඇති `alacritty.toml.tpl.sample` එකක් ඇත. ඔබට භාවිතා කළ හැකි සෑම variable එකක්ම එය ලැයිස්තු කරයි, ඊට අමතරව වර්ණ `#` නොමැතිව හෝ දශම RGB ලෙස අවශ්‍ය apps සඳහා `_strip` සහ `_rgb` modifiers ද එහි ඇත. ඔබේ templates Omarchy හි ඒවාට වඩා ප්‍රමුඛත්වය ගනියි, එබැවින් built-in app එකක් තේමා වන ආකාරය වෙනස් කිරීමටත් ඔබට මෙය භාවිතා කළ හැකිය.

### ඔබේ තේමාව බෙදා හැරීම

ඔබේ තේමාව බෙදා ගැනීමට, එය GitHub වැනි පොදු git server එකක දමන්න. ඉන්පසු එම URL එක සමඟ Omarchy මෙනුවේ (`Super + Space`) _Appearance > Theme > Install_ භාවිතා කර මිනිසුන්ට එය ස්ථාපනය කළ හැකිය.

repo එක `omarchy-[themename]-theme` ලෙස නම් කරන්න, එවිට ස්ථාපනයෙන් පසුව තේමාව තේමා තේරීමේ මෙනුවේ හුදෙක් `[themename]` ලෙසම නිවැරදිව පෙන්වයි. එම `[themename]` එක තේමාවේ directory නම බවට පත් වේ, එබැවින් ඒ සඳහා නීති ඇත:

- එය අකුරකින්, ඉලක්කමකින් හෝ underscore එකකින් ආරම්භ විය යුතුය.
- ඉතිරි කොටසේ අකුරු, ඉලක්කම්, `.`, `_`, `+`, සහ `-` තිබිය හැකිය.
- ලොකු අකුරු ඔබට කුඩා අකුරු බවට පත් කෙරේ.
- හිස්තැනක්, උද්ධරණ ලකුණක් හෝ ඉංග්‍රීසි නොවන අක්ෂරයක් වැනි වෙනත් ඕනෑම දෙයක්, ස්ථාපනය කරන අවස්ථාවේදී ප්‍රතික්ෂේප කෙරේ.

එබැවින් `omarchy-tokyo-night-theme`, `omarchy-flexoki_light-theme`, සහ `omarchy-c++-theme` යන සියල්ලම ගැටළුවක් නොමැතිව ස්ථාපනය වේ.

[omarchy-site repo](https://github.com/omacom-io/omarchy-site) එකට pull request එකක් යැවීමෙන් ඔබේ තේමාව [අමතර තේමා පිටුවට](https://omarchy.org/themes/) එක් කර ගත හැකිය.

### ස්ථාපිත තේමාවක අඩංගු විය හැකි දේ

යමෙකුගේ තේමාවක් ස්ථාපනය කිරීමෙන් ඔබේ desktop එක පෙනෙන ආකාරය වෙනස් විය යුතු මිස, එය ධාවනය කරන දේ කිසිවිටක නොවේ. එබැවින් Omarchy තේමා වර්ග දෙකට වෙනස් ලෙස සලකයි:

- `~/.config/omarchy/themes` තුළ **ඔබම ලියන තේමාවක** ඔබට කැමති ඕනෑම දෙයක් අඩංගු විය හැකිය. එය ඔබේ යන්ත්‍රය සහ ඔබේ ගොනුවයි, Omarchy එහි ඇති සියල්ලම යොදයි.
- `omarchy theme install` සමඟ **වෙනත් කෙනෙකුගේ repo එකකින් ස්ථාපිත තේමාවක්** වර්ණ වන සියල්ල රඳවා ගනියි, ඔබේ යන්ත්‍රයේ code ධාවනය කරන ගොනු අතලොස්ස අහිමි කර ගනියි.

ස්ථාපිත තේමාවකින් ඉවත් කරන්නේ කුමක්ද සහ ඇයි:

| ගොනුව | එය ඉවත් කරන්නේ ඇයි |
| --- | --- |
| ඕනෑම `.lua` ගොනුවක් | තේමාවක `hyprland.lua` යනු login වන විට ඔබේ compositor එක ධාවනය කරන Lua එකයි |
| terminal configs (`alacritty.toml`, `foot.ini`, `ghostty.conf`, `kitty.conf`) | terminal config එකක් ඔබේ terminal එක ආරම්භ කරන program එක නම් කරයි |
| `vscode.json` | එය ස්ථාපනය කිරීමට VSCode extension එකක් නම් කරයි |

තේමාවට `theme.toml` එකක් නැත්නම්, තේමාවේ කතුවරයා ලියා ඇති ආකාරයටම අනෙක් සියල්ල හරියටම වැඩ කරයි: `btop.theme`, `chromium.theme`, `helix.toml`, `shell.toml`, backgrounds සහ previews සියල්ලම රඳවා ගනු ලැබේ. ඉවත් කළ දේ පමණක් ඔබේ යන්ත්‍රයේ `colors.toml` වෙතින් නැවත උත්පාදනය වේ. එබැවින් ඔබ තේමාවක් බෙදා හරින්නේ නම්, ඒ ගොනු වටා එය ගොඩනගන්න එපා. ඒ වෙනුවට එම පෙනුමම `theme.toml` එකක දමන්න, එවිට එය ස්ථාපනය කරන සෑම කෙනෙකුටම ඒවා වැඩ කරයි.

තේමාවක් තුළ එහිම git repo එකක් තිබේද යන්නෙන් Omarchy වර්ග දෙක වෙන් කර හඳුනා ගනියි, එය `omarchy theme install` විසින් clone කරන විට ඉතිරි කර දමන දෙයයි.

## මුළු තේමාවටම එක් ගොනුවක්

`theme.toml` එකකට සියල්ල අඩංගු විය හැකිය: වර්ණ, terminals කොතරම් පාරදෘශ්‍යද යන්න, windows වල සැකැස්ම, gaps, corners, shadows සහ animations, තීරුව, මෙනුව සහ පැනල්, mouse cursors, සහ About හි ඇති logo එක. එවිට එහි පැත්තෙන් ඉන්නේ පින්තූර පමණි, පැරණි ගොනු නොසලකා හරිනු ලැබේ. එහි තේමාවේ light සහ dark අනුවාදයක් ද තිබිය හැකිය:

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
