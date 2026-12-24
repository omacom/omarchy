# ඔබේම තේමාවක් සෑදීම

තේමාවක් යනු `~/.config/omarchy/themes` තුළ ඇති ෆෝල්ඩරයකි. එහි හදවත වන්නේ වර්ණ අඩංගු එක් ගොනුවක් වන `colors.toml` ය; Omarchy එය, තමා තේමා කරන සෑම app එකක් සඳහාම ගැලපෙන configs බවට පත් කරයි. ඔබේ තේමාව එම ෆෝල්ඩරය තුළ පවතින තාක් කල්, එය තේමා තේරීමේ menu එකට ඇතුළත් වේ.

එය සෑදීමට ක්‍රම තුනක් ඇත:

- **agent කෙනෙකු සමඟ.** agents පැනලයේ _කදිම දෙයක් සාදන්න > තේමාව_ තෝරන්න, app launcher එකෙන් Theme Studio විවෘත කරන්න, නැතහොත් `omarchy studio theme` ධාවනය කරන්න, ඉන්පසු පෙනුමක්, හැඟීමක් හෝ ස්ථානයක් විස්තර කරන්න. ඔබේ agent එය මත වැඩ කරන අතරතුර Theme Studio තේමාව desktop එකක් ලෙස අඳියි. windows නොමැතිව wallpaper එක බැලීමට desktop එක click කරන්න, ඕනෑම වර්ණයක් හෝ wallpaper එකක් ඔබම වෙනස් කරන්න, ඔබට එය කැමති වූ විට _තේමාව යොදන්න_ ඔබන්න.
- **අතින්ම.** පවතින තේමාවලින් එකක් පදනම ලෙස පිටපත් කරගන්න (`/usr/share/omarchy/themes` තුළ බලන්න), ඉන්පසු ඔබේ සතුටට අනුව සකසන්න.
- **Aether සමඟ.** අඩංගු කර ඇති Aether application එක මඟින් වර්ණ සමඟ සෙල්ලම් කිරීමටත් backgrounds සෙවීමටත් ඇති අලංකාර GUI එකක් භාවිතා කර නව තේමාවක් සෑදීමට ඔබට ඉඩ දෙයි. `Super + Alt + Space` මත ඇති apps grid එකෙන් එය ආරම්භ කරන්න.

### `colors.toml` තේමා කරන්නේ කුමක්ද

ඔබට සකස් කිරීමට ඇති ප්‍රධාන ගොනුව `colors.toml` ය. එය පහත දේ සඳහා configs ජනනය කිරීමට භාවිතා කරන වර්ණ කට්ටලය නිර්වචනය කරයි:

- සම්පූර්ණ Omarchy shell එක (top bar එක, menu එක, notifications, OSD එක සහ lock screen එක) සහ Hyprland
- terminal එක (Foot/Alacritty/Ghostty/Kitty) සහ btop
- Chrome සහ අනෙකුත් Chromium browsers
- Neovim, Helix, VSCode සහ Obsidian
- Qt apps, app icons, input method එක සහ screen-share picker එක
- keyboard backlight එක
- AI tools කිහිපයක් (Claude, Pi, Hermes, T3 Code, Herdr)

### දීප්තිමත් ප්‍රකාරය

ඔබ දීප්තිමත් ප්‍රකාරයේ තේමාවක් සාදන්නේ නම්, ඔබේ `colors.toml` හි ඉහළින්ම `mode = "light"` සකසන්න. එවිට එය සියලුම apps සඳහා දීප්තිමත් ප්‍රකාරය සමඟ ස්වයංක්‍රීයව යුගලනය වේ. (ඔබේ තේමාවේ මූලයේ `light.mode` නමැති හිස් ගොනුවක් දැමීමත් ක්‍රියා කරයි.)

### Boot සහ login තිර

boot වන විට drive මුරපදය අසන තිරය සහ login තිරය, ඔබේ තේමාවේ `background` එක මත එහි `accent` වර්ණයෙන් Omarchy logo එක අඳියි; මුරපද ක්ෂේත්‍රය එහි `foreground` වර්ණයෙන්ද, වැරදි මුරපදයක් සඳහා `red` වර්ණයෙන්ද දැක්වේ. ඒවා සඳහා අමතරව යැවිය යුතු කිසිවක් නැත, තේමාවක `unlock.png` හෝ `preview-unlock.png` භාවිතා නොවේ. Apple Silicon Macs වල, තේමාව කුමක් වුවත් drive මුරපද තිරය Omarchy හි පෙරනිමි පෙනුමම රඳවා ගනියි.

### Omarchy ආවරණය නොකරන apps තේමා කිරීම

ඉහත ලැයිස්තුවේ නැති app එකක් ඔබ භාවිතා කරන්නේ නම්, template එකක් සමඟ එය තේමා කරන ආකාරය ඔබටම Omarchy ට ඉගැන්විය හැකිය. `~/.config/omarchy/themed/` තුළ, එය ජනනය කරන config එක අනුව නම් කර එයට `.tpl` දිගුව එක් කළ ගොනුවක් දමන්න, config එක `{{ background }}`, `{{ foreground }}`, `{{ accent }}`, `{{ red }}`, `{{ color0 }}` සිට `{{ color15 }}` දක්වා සහ ඉතිරි palette එක placeholders ලෙස භාවිතා කර ලියන්න. ඔබ තේමා මාරු කරන සෑම විටම, එම තේමාවේ වර්ණවලින් ගොනුව නැවත ජනනය වේ.

එම ෆෝල්ඩරයේ පිටපත් කර ගැනීමට, සම්පූර්ණයෙන්ම විස්තර සටහන් යෙදූ `alacritty.toml.tpl.sample` එකක් ඇත. ඔබට භාවිතා කළ හැකි සෑම variable එකක්ම, තම වර්ණ `#` නොමැතිව හෝ දශම RGB ලෙස අවශ්‍ය apps සඳහා වූ `_strip` සහ `_rgb` modifiers ද එය ලැයිස්තු කරයි. ඔබේ templates Omarchy හි ඒවාට වඩා ප්‍රමුඛත්වය ගනියි, එබැවින් built-in app එකක් තේමා වන ආකාරය වෙනස් කිරීමටත් ඔබට මෙය භාවිතා කළ හැකිය.

### ඔබේ තේමාව බෙදාහැරීම

ඔබේ තේමාව බෙදාගැනීමට, GitHub වැනි පොදු git server එකක එය තබන්න. එවිට එම URL එක සමඟ Omarchy menu එකේ (`Super + Space`) _ස්ථාපනය > විලාසය > තේමාව_ භාවිතා කර මිනිසුන්ට එය install කළ හැකිය.

repo එක `omarchy-[themename]-theme` ලෙස නම් කරන්න; එවිට ස්ථාපනයෙන් පසු තේමාව තේමා තේරීමේ menu එකේ නිවැරදිව `[themename]` ලෙස පමණක් පෙන්වයි. එම `[themename]` එක තේමාවේ directory නම බවට පත්වේ, එබැවින් ඒ සඳහා නීති ඇත:

- එය අකුරකින්, ඉලක්කමකින් හෝ underscore එකකින් ආරම්භ විය යුතුය.
- ඉතිරියේ අකුරු, ඉලක්කම්, `.`, `_`, `+` සහ `-` තිබිය හැකිය.
- ලොකු අකුරු ඔබ වෙනුවෙන් කුඩා අකුරු බවට පත් කරනු ලැබේ.
- ඉඩක්, උද්ධරණ ලකුණක් හෝ ඉංග්‍රීසි නොවන අක්ෂරයක් වැනි වෙනත් ඕනෑම දෙයක් install කරන අවස්ථාවේදී ප්‍රතික්ෂේප වේ.

එබැවින් `omarchy-tokyo-night-theme`, `omarchy-flexoki_light-theme` සහ `omarchy-c++-theme` යන සියල්ලම හොඳින් install වේ.

pull request එකක් [omarchy-site repo](https://github.com/omacom-io/omarchy-site) එක වෙත යැවීමෙන් ඔබේ තේමාව [අමතර තේමා පිටුව](https://omarchy.org/themes/) වෙත එක් කරවාගත හැකිය.

### ස්ථාපිත තේමාවක අඩංගු විය හැකි දේ

වෙනත් කෙනෙකුගේ තේමාවක් install කිරීම ඔබේ desktop එකේ පෙනුම වෙනස් කළ යුතුය, එය ධාවනය කරන දේ කිසිවිටක නොවේ. එබැවින් Omarchy තේමා වර්ග දෙකට වෙනස් ලෙස සලකයි:

- `~/.config/omarchy/themes` තුළ **ඔබ විසින්ම ලියන තේමාවක** ඔබට කැමති ඕනෑම දෙයක් තිබිය හැකිය. එය ඔබේ යන්ත්‍රය සහ ඔබේ ගොනුව වන අතර, Omarchy එහි සියල්ලම යොදයි.
- `omarchy theme install` සමඟ **වෙනත් කෙනෙකුගේ repo එකකින් install කරන තේමාවක්** වර්ණ වන සියල්ල රඳවා ගනියි, ඔබේ යන්ත්‍රයේ code ධාවනය කරන ගොනු අතලොස්ස අහිමි කර ගනියි.

install කරන ලද තේමාවකින් ඉවත් කරන්නේ කුමක්ද, සහ ඇයි:

| ගොනුව | එය ඉවත් කරන්නේ ඇයි |
| --- | --- |
| ඕනෑම `.lua` ගොනුවක් | තේමාවක `hyprland.lua` යනු login වන විට ඔබේ compositor එක ධාවනය කරන Lua ය |
| terminal configs (`alacritty.toml`, `foot.ini`, `ghostty.conf`, `kitty.conf`) | terminal config එකක් ඔබේ terminal එක ආරම්භ කරන program එක නම් කරයි |
| `vscode.json` | එය install කිරීමට VSCode extension එකක් නම් කරයි |

ඉතිරි සියල්ල තේමා කතුවරයා ලියූ ආකාරයටම හරියටම ක්‍රියා කරයි: `btop.theme`, `chromium.theme`, `helix.toml`, `shell.toml`, backgrounds සහ previews යන සියල්ලම රඳවා ගනියි. ඉවත් කරන ලද දේ පමණක් ඔබේ යන්ත්‍රයේ `colors.toml` වෙතින් නැවත ජනනය වේ. එබැවින් ඔබ තේමාවක් බෙදාහරින්නේ නම්, එම ගොනු වටා එය ගොඩනඟන්න එපා.

තේමාවක් තුළ එයටම අයත් git repo එකක් තිබේද යන්නෙන් Omarchy වර්ග දෙක වෙන්කර හඳුනාගනියි; `omarchy theme install` එක clone කරන විට එය ඉතිරි කර යන්නේ එයයි.
