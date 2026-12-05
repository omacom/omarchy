# ඔබේම theme එක නිර්මාණය කිරීම

ඔබට ඔබේම themes `~/.config/omarchy/themes` වෙත එක් කළ හැකිය. පවතින ඒවායින් එකක් පදනමක් ලෙස පිටපත් කර ගන්න ( `/usr/share/omarchy/themes` තුළ බලන්න), ඉන්පසු ඔබේ කැමැත්ත පරිදි එය වෙනස් කරන්න. ඔබේ theme එක එම folder එක ඇතුළේ ඇති තාක් කල්, එය theme තේරීමේ menu එකට ඇතුළත් වනු ඇත.

ඔබ වෙනස් කළ යුතු ප්‍රධාන file එක `colors.toml` ය. එය terminal එක (Foot/Alacritty/Ghostty/Kitty), btop, Chrome සහ අනෙකුත් Chromium browsers, Hyprland, Neovim, Helix, VSCode, Obsidian, Qt apps, keyboard backlight එක, input method එක, screen-share picker එක, app icons, AI tools කිහිපයක් (Claude, Pi, Hermes, T3 Code, Herdr), සහ සම්පූර්ණ Omarchy shell එක (top bar, menu, notifications, OSD, සහ lock screen) සඳහා configurations ජනනය කිරීමට ඉන්පසු භාවිත වන color set එක නිර්වචනය කරයි.

වර්ණ සමඟ සෙල්ලම් කිරීමට සහ backgrounds සෙවීමට ඇති අලංකාර GUI interface එකක් භාවිතයෙන් නව theme එකක් නිර්මාණය කිරීමට ඇතුළත් කර ඇති Aether application එකද ඔබට භාවිත කළ හැකිය. `Super + Alt + Space` මත ඇති app grid එකෙන් එය ආරම්භ කරන්න.

### ස්ථාපිත theme එකක අඩංගු විය හැකි දේ

ඔබ විසින්ම `~/.config/omarchy/themes` තුළ ලියනු ලබන theme එකක ඔබට කැමති ඕනෑම දෙයක් අඩංගු විය හැකිය — එය ඔබේ machine එක සහ ඔබේ file එක වන අතර, Omarchy ඒ සියල්ලම යොදා ගනී.

ඔබ වෙනත් අයෙකුගේ repo එකකින් `omarchy theme install` සමඟ ස්ථාපනය කරන theme එකක් වර්ණ වන සියල්ලම රඳවා ගන්නා අතර, ඔබේ machine එකේ code ක්‍රියාත්මක කරන file අතලොස්ස අහිමි කර ගනී: ඕනෑම `.lua` file එකක්, terminal configs (`alacritty.toml`, `foot.ini`, `ghostty.conf`, `kitty.conf`), සහ `vscode.json`. Theme එකක `hyprland.lua` යනු login වන විට ඔබේ compositor එක ක්‍රියාත්මක කරන Lua වන අතර, terminal config එකක් ඔබේ terminal එක ආරම්භ කරන program එක නම් කරයි, සහ `vscode.json` ස්ථාපනය කළ යුතු VSCode extension එකක් නම් කරයි. යමෙකුගේ theme එකක් ස්ථාපනය කිරීමෙන් ඔබේ desktop එක පෙනෙන ආකාරය වෙනස් විය යුතුය, එය ක්‍රියාත්මක කරන දේ කිසිවිටෙක නොවේ.

අනෙක් සියල්ල තවමත් theme නිර්මාතෘ ලියූ ආකාරයටම හරියටම ක්‍රියා කරයි — `btop.theme`, `chromium.theme`, `helix.toml`, `shell.toml`, backgrounds සහ previews යන සියල්ලම රඳවා ගනු ලැබේ. ඉවත් කරන ලද දේ පමණක් ඔබේ machine එකේ `colors.toml` වෙතින් නැවත ජනනය කරනු ලැබේ.

Theme එකටම අයත් git repo එකක් එහි ඇතුළත තිබේද නැද්ද යන්නෙන් Omarchy මේ දෙක වෙන්කර හඳුනා ගනී, එය clone කරන විට `omarchy theme install` විසින් ඉතිරි කරනු ලබන දෙයයි. එබැවින් ඔබ ලියූ theme එකක් ඔබේම එකක් ලෙසම පවතින අතර, අන්තර්ජාලයෙන් ලබා ගත් එකක් වර්ණ ලෙසම පවතී.

### Light mode

ඔබ light mode theme එකක් නිර්මාණය කරන්නේ නම්, ඔබේ `colors.toml` හි ඉහළින්ම `mode = "light"` ලෙස සකසන්න. එවිට එය සියලුම apps සඳහා ස්වයංක්‍රීයව light mode සමඟ යුගලනය වනු ඇත. (ඔබේ theme එකේ root එකේ `light.mode` නමැති හිස් file එකක් දැමීමේ පැරණි ක්‍රමයද තවමත් ක්‍රියා කරයි.)

### Boot සහ login screens

Boot වන විට drive password එක ඉල්ලන screen එක, සහ login screen එක, ඔබේ theme එකේ `accent` වර්ණය එහි `background` එක මත තබා Omarchy logo එක අඳින අතර, password field එක එහි `foreground` ලෙසද, වැරදි password එකක් සඳහා `red` ලෙසද භාවිත කරයි. ඒවා සඳහා අමතරව ඇතුළත් කිරීමට කිසිවක් නැත: Omarchy තවදුරටත් theme එකක `unlock.png` හෝ `preview-unlock.png` භාවිත නොකරයි. Apple Silicon Macs මත, theme එක කුමක් වුවද drive password screen එක Omarchy හි පෙරනිමි පෙනුමම රඳවා ගනී.

### Omarchy ආවරණය නොකරන apps theming කිරීම

එම ලැයිස්තුවේ නැති app එකක් ඔබ භාවිත කරන්නේ නම්, template එකක් සමඟින් එය theme කිරීමට ඔබට Omarchy හට උගන්වා දිය හැකිය. එය ජනනය කරන config එක අනුව නම් කර `.tpl` extension එක එක් කර file එකක් `~/.config/omarchy/themed/` තුළට දමන්න, සහ `{{ background }}`, `{{ foreground }}`, `{{ accent }}`, `{{ red }}`, `{{ color0 }}` සිට `{{ color15 }}` දක්වා, සහ palette එකේ ඉතිරි කොටස placeholders ලෙස භාවිත කරමින් config එක ලියන්න. ඔබ themes මාරු කරන සෑම අවස්ථාවකම, එම theme එකේ වර්ණ සමඟ file එක නැවත ජනනය කරනු ලැබේ.

එම folder එකේ පිටපත් කර ගැනීමට සම්පූර්ණයෙන්ම comments සහිත `alacritty.toml.tpl.sample` එකක් තිබේ — එය ඔබට භාවිත කළ හැකි සෑම variable එකක්ම ලැයිස්තුගත කරන අතර, ඔවුන්ගේ වර්ණ `#` නොමැතිව හෝ decimal RGB ලෙස අවශ්‍ය apps සඳහා `_strip` සහ `_rgb` modifiers ද එහි ඇතුළත් වේ. ඔබේ templates Omarchy හි ඒවාට වඩා ප්‍රමුඛතාව ලබන බැවින්, built-in app එකක් theme කරන ආකාරය override කිරීමටද ඔබට මෙය භාවිත කළ හැකිය.

### ඔබේ theme එක බෙදා හැරීම

ඔබේ theme එක අන් අයට භාවිත කළ හැකි වන පරිදි බෙදා හැරීමට ඔබට අවශ්‍ය නම්, ඔබ එය GitHub වැනි public git server එකක් මත තැබිය යුතුය. එවිට මිනිසුන්ට එම URL එක භාවිත කරමින් Omarchy menu එකේ _Install > Style > Theme_ හරහා එය ස්ථාපනය කළ හැකිය. `omarchy-[themename]-theme` යන නම් කිරීමේ සම්මුතිය අනුගමනය කිරීම නිර්දේශ කරනු ලැබේ, මන්ද ස්ථාපනය කිරීමෙන් පසු theme එක theme තේරීමේ menu එකේ හුදෙක් `[themename]` ලෙස නිවැරදිව දිස් වනු ඇත.

ඉතිරි වන එම `[themename]` කොටස theme එකේ directory නාමය බවට පත්වන බැවින්, එය Omarchy ට ආරක්ෂිතව එහා මෙහා ගෙන යා හැකි එකක් විය යුතුය: එය අකුරකින්, ඉලක්කමකින්, හෝ underscore එකකින් ආරම්භ විය යුතු අතර, ඉතිරියේ අකුරු, ඉලක්කම්, `.`, `_`, `+`, සහ `-` පැවතිය හැකිය. ලොකු අකුරු ඔබට ස්වයංක්‍රීයව කුඩා අකුරු බවට පත් කරනු ලැබේ, නමුත් වෙනත් ඕනෑම දෙයක් — space එකක්, quote එකක්, ඉංග්‍රීසි නොවන අක්ෂරයක් — directory නාමයක් බවට පත් කරනවා වෙනුවට ස්ථාපන අවස්ථාවේදී ප්‍රතික්ෂේප කරනු ලැබේ. එබැවින් `omarchy-tokyo-night-theme`, `omarchy-flexoki_light-theme`, සහ `omarchy-c++-theme` යන සියල්ලම හොඳින් ස්ථාපනය වේ.

එය repo එකකින් ස්ථාපනය කළ පසු, එය සමඟ එන ඕනෑම `.lua`, terminal config එකක් හෝ `vscode.json` ඉවත් කරනු ලබන බව මතක තබා ගන්න, එබැවින් theme එක ඒවා වටා ගොඩනගන්න එපා.

[omarchy-site repo](https://github.com/omacom-io/omarchy-site) එකට pull request එකක් යැවීමෙන් ඔබේ theme එක [අමතර themes පිටුවට](https://omarchy.org/themes/) එක් කරවා ගත හැකිය.
