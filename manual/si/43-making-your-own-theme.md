# ඔබේම තේමාවක් සෑදීම

තේමාවක් යනු `~/.config/omarchy/themes` තුළ ඇති ෆෝල්ඩරයකි. එහි හදවත වන්නේ වර්ණ අඩංගු එක් ගොනුවක් වන `colors.toml` වන අතර, Omarchy එය තේමා කරන සෑම app එකක්ම සඳහා ගැළපෙන configs බවට හරවයි. ඔබේ තේමාව එම ෆෝල්ඩරය තුළ ඇති තාක් කල්, එය තේමා තේරීමේ මෙනුවට ඇතුළත් වේ.

එකක් සෑදීමට ක්‍රම තුනක් ඇත:

- **agent කෙනෙකු සමඟ.** agents පැනලයේ _Vibe Studios > Theme_ තෝරන්න, app launcher එකෙන් Theme Studio විවෘත කරන්න, නැතහොත් `omarchy studio theme` ධාවනය කරන්න, සහ පෙනුමක්, මනෝභාවයක්, හෝ ස්ථානයක් විස්තර කරන්න. ඔබේ agent එය මත වැඩ කරන අතරතුර Theme Studio තේමාව desktop එකක් ලෙස අඳියි. මෙනුව සහ පැනල බැලීමට desktop එක ක්ලික් කරන්න, සහ wallpaper එක පමණක් බැලීමට නැවතත් ක්ලික් කරන්න, ඕනෑම වර්ණයක් හෝ wallpaper එකක් ඔබම වෙනස් කරන්න, සහ ඔබ එයට කැමති වූ විට _Apply theme_ ඔබන්න. තේමාවකට තබා ගත හැකි සියල්ලම අඩංගු එකක් ලබා ගැනීමට _A full theme_ සලකුණු කරන්න: light සහ dark, window corners, gaps සහ borders, animations, see-through terminals, menus, cursors, සහ logos. _In this theme_ මඟින් තේමාවක ඇති දේ පෙන්වන අතර එහි අඩු දේ එකතු කරයි, එවිට සරල එකක් පසුව වර්ධනය විය හැකිය.
- **අතින්.** පවතින තේමා වලින් එකක් පදනම ලෙස පිටපත් කරන්න (`/usr/share/omarchy/themes` තුළ බලන්න), ඉන්පසු ඔබේ සතුටට අනුව සියුම්ව වෙනස් කරන්න.
- **Aether සමඟ.** ඇතුළත් Aether application එක මඟින් වර්ණ සමඟ සෙල්ලම් කිරීමට සහ backgrounds සෙවීමට ඇති අලංකාර GUI එකක් භාවිතා කර නව තේමාවක් සෑදීමට ඔබට ඉඩ දෙයි. `Super + Alt + Space` මත apps grid එකෙන් එය ආරම්භ කරන්න.

### colors.toml තේමා කරන්නේ කුමක්ද

ඔබ සියුම්ව වෙනස් කළ යුතු ප්‍රධාන ගොනුව `colors.toml` වේ. එය පහත දේ සඳහා configs ජනනය කිරීමට භාවිතා කරන වර්ණ කට්ටලය නිර්වචනය කරයි:

- සම්පූර්ණ Omarchy shell එක (top bar, menu, notifications, OSD, සහ lock screen) සහ Hyprland
- terminal එක (Foot/Alacritty/Ghostty/Kitty) සහ btop
- Chrome සහ අනෙකුත් Chromium browsers
- Neovim, Helix, VSCode, සහ Obsidian
- Qt apps, app icons, input method එක, සහ screen-share picker එක
- keyboard backlight එක
- AI tools කිහිපයක් (Claude, Pi, Hermes, T3 Code, Herdr)

### Light mode

ඔබ light mode තේමාවක් සාදන්නේ නම්, ඔබේ `colors.toml` ගොනුවේ ඉහළින් `mode = "light"` සකසන්න. එවිට එය සියලුම apps සඳහා light mode සමඟ ස්වයංක්‍රීයව යුගල වේ. (ඔබේ තේමාවේ මූලයේ `light.mode` නම් හිස් ගොනුවක් දැමීමත් වැඩ කරයි.)

### Boot සහ login screens

Boot එකේදී drive මුරපදය ඉල්ලන තිරය, සහ login තිරය, ඔබේ තේමාවේ `accent` වර්ණයෙන් එහි `background` එක මත Omarchy logo එක අඳින අතර, මුරපද ක්ෂේත්‍රය එහි `foreground` වර්ණයෙන් සහ වැරදි මුරපදයක් සඳහා `red` වර්ණයෙන් දක්වයි. ඒවා සඳහා අමතරව යැවීමට කිසිවක් නැත, සහ තේමාවක `unlock.png` හෝ `preview-unlock.png` භාවිතා නොකෙරේ. Apple Silicon Macs වල, තේමාව කුමක් වුවත් drive මුරපද තිරය Omarchy හි පෙරනිමි පෙනුමම තබා ගනී.

### Startup sound

තේමාවකට ඔබ ලොග් වන විට ශබ්දයකින් ඔබට ආචාර කළ හැකිය. ඔබේ තේමාවේ මූලයට තත්පර දෙකක් පමණ වන `startup.mp3`, `startup.ogg` හෝ `startup.wav` එකක් එකතු කරන්න; තත්පර දෙකහමාර ඉක්මවන ඕනෑම කොටසක් කපා දමනු ලැබේ. ඔබ _Appearance > Sounds > Startup_ යටතේ ඒවා ක්‍රියාත්මක කරන තෙක් Startup sounds අක්‍රියව පවතින අතර, එමඟින් වත්මන් තේමාවේ ශබ්දය වාදනය වන නිසා ඔබට එය ඇසිය හැකිය. එය නැවත ඇසීමට, `omarchy theme startup sound play` ධාවනය කරන්න.

### Omarchy ආවරණය නොකරන apps තේමා කිරීම

ඉහත ලැයිස්තුවේ නැති app එකක් ඔබ භාවිතා කරන්නේ නම්, template එකක් සමඟ එය තේමා කරන ආකාරය ඔබටම Omarchy ට උගන්වන්න පුළුවන්. `~/.config/omarchy/themed/` තුළ එය ජනනය කරන config එක අනුව නම් කර `.tpl` දිගුව එක් කළ ගොනුවක් දමන්න, සහ `{{ background }}`, `{{ foreground }}`, `{{ accent }}`, `{{ red }}`, `{{ color0 }}` සිට `{{ color15 }}` දක්වා සහ වර්ණ මාලාවේ ඉතිරිය placeholders ලෙස භාවිතා කර config එක ලියන්න. ඔබ සෑම වරක් තේමා මාරු කරන විටම, එම තේමාවේ වර්ණ සමඟ ගොනුව නැවත ජනනය වේ.

එම ෆෝල්ඩරයේ පිටපත් කර ගැනීමට සම්පූර්ණයෙන්ම අදහස් දක්වා ඇති `alacritty.toml.tpl.sample` එකක් ඇත. එය ඔබට භාවිතා කළ හැකි සෑම variable එකක්ම ලැයිස්තුගත කරන අතර, `#` නොමැතිව හෝ දශම RGB ලෙස වර්ණ අවශ්‍ය apps සඳහා `_strip` සහ `_rgb` modifiers ද අඩංගු කරයි. ඔබේ templates Omarchy හි ඒවාට වඩා ප්‍රමුඛතාව ලබයි, එවිට built-in app එකක් තේමා වන ආකාරය අභිබවා යාමටද ඔබට මෙය භාවිතා කළ හැකිය.

### ඔබේ තේමාව බෙදා හැරීම

ඔබේ තේමාව බෙදා ගැනීමට, GitHub වැනි පොදු git server එකක එය තබන්න. එවිට මිනිසුන්ට එම URL එක සමඟ Omarchy මෙනුවේ (`Super + Space`) _Appearance > Theme > Install_ භාවිතා කර එය ස්ථාපනය කළ හැකිය.

repo එක `omarchy-[themename]-theme` ලෙස නම් කරන්න, සහ ස්ථාපනයෙන් පසු තේමාව තේමා තේරීමේ මෙනුවේ හුදෙක් `[themename]` ලෙස නිවැරදිව පෙන්වයි. එම `[themename]` තේමාවේ directory නම බවට පත් වේ, එබැවින් ඒ සඳහා නීති ඇත:

- එය අකුරකින්, ඉලක්කමකින්, හෝ underscore එකකින් ආරම්භ විය යුතුය.
- ඉතිරියේ අකුරු, ඉලක්කම්, `.`, `_`, `+`, සහ `-` අඩංගු විය හැකිය.
- Capitals ඔබ වෙනුවෙන් lowercase බවට හරවනු ලැබේ.
- අවකාශයක්, උපුටා දැක්වීමේ ලකුණක්, හෝ ඉංග්‍රීසි නොවන අක්ෂරයක් වැනි වෙනත් ඕනෑම දෙයක් ස්ථාපන අවස්ථාවේදී ප්‍රතික්ෂේප වේ.

එබැවින් `omarchy-tokyo-night-theme`, `omarchy-flexoki_light-theme`, සහ `omarchy-c++-theme` යන සියල්ල හොඳින් ස්ථාපනය වේ.

[omarchy-site repo](https://github.com/omacom-io/omarchy-site) වෙත pull request එකක් යැවීමෙන් ඔබේ තේමාව [අමතර තේමා පිටුව](https://omarchy.org/themes/) වෙත එක් කර ගත හැකිය.

### ස්ථාපිත තේමාවක අඩංගු විය හැකි දේ

වෙනත් අයෙකුගේ තේමාවක් ස්ථාපනය කිරීම ඔබේ desktop එක පෙනෙන ආකාරය වෙනස් කළ යුතුය, එය ධාවනය කරන දේ කිසිවිටෙක නොවේ. එබැවින් Omarchy තේමා වර්ග දෙකට වෙනස් ලෙස සලකයි:

- **ඔබම ලියන තේමාවක්** `~/.config/omarchy/themes` තුළ ඔබට අවශ්‍ය ඕනෑම දෙයක් අඩංගු විය හැකිය. එය ඔබේ යන්ත්‍රය සහ ඔබේ ගොනුව වන අතර, Omarchy ඒ සියල්ලම යොදයි.
- **වෙනත් අයෙකුගේ repo එකකින් ස්ථාපනය කරන ලද තේමාවක්** `omarchy theme install` සමඟ වර්ණ වන සියල්ලම රඳවා ගන්නා අතර, ඔබේ යන්ත්‍රයේ code ධාවනය කළ හැකි ගොනු අතලොස්ස අහිමි වේ.

ස්ථාපිත තේමාවකින් අත්හරින දේ, සහ ඇයි:

| ගොනුව | එය අත්හරින්නේ ඇයි |
| --- | --- |
| ඕනෑම `.lua` ගොනුවක් | තේමාවක `hyprland.lua` යනු login වීමේදී ඔබේ compositor ධාවනය කරන Lua ය |
| terminal configs (`alacritty.toml`, `foot.ini`, `ghostty.conf`, `kitty.conf`) | terminal config එකක් ඔබේ terminal එක ආරම්භ කරන program එක නම් කරයි |
| `vscode.json` | එය ස්ථාපනය කිරීමට VSCode extension එකක් නම් කරයි |

තේමාවක `theme.toml` එකක් නැත්නම්, අනෙක් සියල්ල තවමත් තේමා කතුවරයා ලියූ ආකාරයටම හරියටම වැඩ කරයි: `btop.theme`, `chromium.theme`, `helix.toml`, `shell.toml`, backgrounds සහ previews සියල්ලම රඳවා ගනු ලැබේ. අත්හරින ලද දේ පමණක් ඔබේ යන්ත්‍රයේ `colors.toml` වෙතින් නැවත ජනනය වේ. එබැවින් ඔබ තේමාවක් බෙදා හරින්නේ නම්, එම ගොනු වටා එය ගොඩනඟන්න එපා. ඒ වෙනුවට එම පෙනුමම `theme.toml` එකක දමන්න, එවිට ඒවා එය ස්ථාපනය කරන සෑම කෙනෙකුටම වැඩ කරයි.

Omarchy මෙම වර්ග දෙක වෙන්කර හඳුනා ගන්නේ තේමාව තුළ එයටම ආවේණික git repo එකක් ඇත්ද යන්න අනුව වන අතර, එය clone කරන විට `omarchy theme install` ඉතිරි කරන දෙයයි.

## මුළු තේමාවටම එක් ගොනුවක්

`theme.toml` එකකට සියල්ලම තබා ගත හැකිය: වර්ණ, terminals කොපමණ see-through ද යන්න, windows වල layout එක, gaps, corners, shadows සහ animations, bar එක, menu සහ panels, mouse cursors, සහ About හි logo එක. එවිට ඊට යාබදව පින්තූර පමණක් පවතින අතර, පැරණි ගොනු නොසලකා හරිනු ලැබේ. එයට තේමාවේ light සහ dark version එකක්ද තබා ගත හැකිය:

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

`omarchy theme mode light` සහ `omarchy theme mode dark` සමඟ ඒවා අතර මාරු වන්න. [සෑම සැකසීමක්ම මෙහි ලැයිස්තුගත කර ඇත](https://github.com/omacom/omarchy/blob/quattro/docs/theming.md#themetoml).
