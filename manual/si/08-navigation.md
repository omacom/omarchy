# ජනේල සහ වැඩ අවකාශ

Omarchy කියන්නේ tiling desktop එකක්: ජනේල එකිනෙක උඩ වැටි වැටී තියෙනවා වෙනුවට තිරය පුරවන්න තමන්වම සකසා ගන්නවා, ඔබ ඒවා අතරත්, වැඩ අවකාශ (virtual desktops) අතරත්, යතුරුපුවරුවෙන් මාරු වෙනවා. Omarchy තුළ හැම දෙයක්ම වෙන්නේ යතුරුපුවරුව හරහායි. _හැම දෙයක්ම!_

එය ඉගෙන ගන්න ඉක්මන්ම ක්‍රමය තමයි Omi ට ඔබට පෙන්වන්න ඉඩ දෙන එක: Omarchy මෙනුවෙන් _Learn > Tour with Omi_ තෝරන්න, නැත්නම් අලුත් ස්ථාපනයකදී ඔබට ලැබෙන දැනුම්දීම ක්ලික් කරන්න. ඇය යෙදුම් කිහිපයක් විවෘත කරලා, ඒවා එහෙ මෙහෙ ගෙන ගිහින්, ඊට පස්සේ hotkeys ඔබ විසින්ම උත්සාහ කරවනවා. ඒකට විනාඩි කිහිපයක් යනවා, ඔබේ ශබ්දය නිශ්ශබ්ද කරලා තිබුණොත් එය ක්‍රියාත්මක කරනවා, `Super + D` වලින් නවතිනවා.

පද්ධතිය මුලින්ම ආරම්භ වන විට, ඔබට ඉහළ තීරුව සහ dock එක සහිත හිස් වැඩ අවකාශයක් ලැබෙනවා, ඔබට dock එකේ යෙදුමක් හෝ ඉහළ තීරුවේ Omarchy ලාංඡනය ක්ලික් කළ හැකියි. නමුත් ඉක්මන් ක්‍රමය තමයි Omarchy මෙනුව හෙළි කරන්න `Super + Space` ඔබන එක, මෙතැනින් ඔබට කරන්න බැරි දෙයක් නැති තරම්.

![ඉහළින් ඉහළ තීරුව සහ පහළින් pinned apps සහිත dock එක ඇති හිස් වැඩ අවකාශයක්](images/navigation-dock.webp)

නමුත් Omarchy මෙනුව බොහෝ වෙලාවට පද්ධතිය ක්‍රියාත්මක කරන ප්‍රධාන ක්‍රමය වෙන්න අදහස් කරලාවත් නැහැ. ඔබට ඊට වඩා වේගවත් වෙන්න පුළුවන්! වැදගත්ම යෙදුම් සියල්ලම කෙලින්ම තනි hotkeys වලට බැඳලා තියෙනවා. ඔබ terminal එක ආරම්භ කරන්නේ `Super + Return` වලින් සහ browser එකක් `Super + Shift + Return` වලින්. එකක් පිටුපස එකක් කරලා බලන්න, Hyprland tiling වල මැජික් එක ක්‍රියාත්මක වෙනවා ඔබට පෙනේවි:

![Browser එකක් සහ terminal එකක් එක ළඟ එකක් tile කරලා](images/navigation-browser-terminal.webp)

ඊට පස්සේ ඔබට `Super + J` ඔබලා ඒවා එක ළඟ එකක් වෙනුවට එක උඩ එකක් stack කරන්න පුළුවන්:

![Terminal එක උඩ browser එක stack කරලා](images/navigation-stacked.webp)

ඒවා පැත්තෙන් පැත්ත තිබුණු තැන් වලටම ආපහු ගේන්න නැවත `Super + J` ඔබන්න. ඊට පස්සේ browser එකේ ඉන්න ගමන් windows මාරු කරන්න `Super + Shift + Arrow Right` උත්සාහ කරන්න.

දැන් Activity Monitor එක ආරම්භ කරන්න `Super + Shift + T` උත්සාහ කරන්න. ඒක floating window එකක් විදිහට පෙනෙනවා, අදින්න titlebar එකක් සහ minimize, maximize, tile, සහ close කරන්න buttons එක්ක. සෑම floating window එකකටම, ඒක කොහේ තිබුණත්, එකක් ලැබෙනවා. ඔබට එය එහි tile button එකෙන් හෝ `Super + T` වලින් tile කරන්න පුළුවන් (tiled window එකකට titlebar එකක් නැති නිසා, එය නැවත floating කරන්න ඒකම නැවත ඔබන්න). දැන් file manager එක විවෘත කරන්න `Super + Shift + F` ඔබන්න. ඔබට පිළිවෙළින් හතර දිශාවට සැකසුමක් ලැබේවි:

![Tiled windows හතරක්: browser, terminal, activity monitor, සහ file manager](images/navigation-fourway-tiling.webp)

### එහා මෙහා යාම

මේවා තමයි ඔබ දවස පුරාම භාවිතා කරන hotkeys. සම්පූර්ණ ලැයිස්තුව [hotkeys](10-hotkeys.md) වල තියෙනවා, `Super + K` එය තිරයේ පෙන්වනවා.

| Hotkey | Function |
| --- | --- |
| `Super + Arrow` | ඒ දිශාවේ ඇති window එකට focus ගෙන යන්න. Cursor එක එහි මැදට ගමන් කරනවා, තිරයක අද්දරදී focus එක ඒ පැත්තේ monitor එකට ඉදිරියට යනවා |
| `Super + Shift + Arrow` | Window එක ඒ දිශාවේ ඇති එක සමඟ මාරු කරන්න |
| `Super + 2` | දෙවන වැඩ අවකාශයට යන්න |
| `Super + Shift + 2` | Focus කර ඇති window එක දෙවන වැඩ අවකාශයට ගෙන යන්න (`Super + Shift + 1` එය ආපහු ගෙන එනවා) |
| `Super + Shift + Alt + 2` | Focus කර ඇති window එක දෙවන වැඩ අවකාශයට එයට මාරු නොවී ගෙන යන්න |
| `Super + W` හෝ `Super + Q` | Window එක වසන්න |
| `Ctrl + Alt + Delete` | සියලුම windows වසන්න |
| `Super + F` | Full screen |
| `Super + Alt + F` | ඉහළ තීරුව තබා ගනිමින් full width |
| `Super + Ctrl + F` | Window එක තුළ full screen (YouTube සඳහා හොඳයි!) |

ඔබ `Super` ඔබාගෙන ඉඳලා mouse එකෙන් window එකක් ක්ලික් කළොත්, එය පිහිටන තැන නැවත සකසන්න ඔබට පුළුවන් වෙයි. ඔබ `Super` ඔබාගෙන ඉඳලා mouse එකේ දකුණු button එක භාවිතා කළොත්, ඔබට window එක නිදහසේ resize කරන්න පුළුවන්.

### Monitor එකකට වඩා

Monitor එකකට වඩා ඇති විට, සෑම monitor එකකටම තමන්ගේම වැඩ අවකාශ 1 සිට 10 දක්වා තියෙනවා, සෑම monitor එකකම ඉහළ තීරුව එහිම වැඩ අවකාශ සහ එය පෙන්වන එක පෙන්වනවා.

- `Super + 2` ඔබ සිටින monitor එකේ දෙවන වැඩ අවකාශයට යනවා.
- `Super + Tab` ඔබ සිටින monitor එකේ වැඩ අවකාශ හරහා මාරු වෙනවා.
- `Super + Shift + Ctrl + Arrows` ඔබ සිටින window එක ඒ දිශාවේ monitor එකට, එය පෙන්වන වැඩ අවකාශයට ගෙන යනවා.
- `Super + Shift + Alt + Arrows` ඔබ සිටින වැඩ අවකාශය ඒ දිශාවේ monitor එකට ගෙන යනවා, එහිදී එය නිදහස් නම් එම අංකයම ගන්නවා.

Monitor එකක් ඔබ එය unplug කළ විට එහි වැඩ අවකාශ තබා ගන්නවා: ඒවා වෙනත් තිරයක ඒවාට එකතු වෙනවා, එයට දැනටමත් ඇති ඒවාට පසුව අංක යොදලා, monitor එක ආපහු ආ විට ඒවායේ පැරණි අංක යටටම ආපහු යනවා.

### Dwindle එදිරිව scrolling layout

Omarchy හි default layout එක dwindle කියලා හඳුන්වනවා. එය තනි වැඩ අවකාශයක ඔබ විවෘත කරන සියලුම windows හැම විටම පෙනෙන්න තියනවා, ඒවා හැකිළෙන්න සිදු වුණත්.

![එක් වැඩ අවකාශයක් බෙදා ගන්නා windows තුනක් සහිත dwindle layout එක](images/navigation-dwindle-layout.webp)

නමුත් ඔබට වැඩ අවකාශයක් windows එක ළඟ එකක් පෙළ ගස්වලා, display එකේ පෙනෙන අද්දරින් ඔබ්බට යන scrolling layout එක බවට හරවන්නත් තෝරා ගන්න පුළුවන්. නැත්නම් ඔබට එය floating බවට පත් කරන්න පුළුවන්, එහිදී windows නිදහසේ overlap වෙනවා සහ ඔබ ඒවා ඔබ විසින්ම තබනවා.

![Full-height windows දෙකක් සහ workspace layout එක scrolling බවට සකසා ඇති බවට දැනුම්දීමක් සහිත scrolling layout එක](images/navigation-scrolling-layout.webp)

`Super + L` ඔබන එකෙන් තනි වැඩ අවකාශයක් floating වෙනවා, නැවත ඔබන එකෙන් එය scrolling වෙනවා, තුන්වන වර ඔබන එකෙන් එය dwindle වෙත ආපහු යනවා. `Super + Alt + L` අනෙක් අතට ඒවා හරහා යනවා.

ඉහළ තීරුව ඔබ සිටින වැඩ අවකාශය එහි layout එකෙන් සලකුණු කරනවා: dwindle සඳහා square එකක්, floating සඳහා triangle එකක්, සහ scrolling සඳහා circle එකක්. ඒ සලකුණ ක්ලික් කිරීමත් layout එක මාරු කරනවා, එවැන්නක් ඇති laptops වල display key එකත් එසේමයි.

තේරීම වැඩ අවකාශයකට වෙන වෙනමයි, එය එලෙසම පවතිනවා. ඉතින් ඔබට workspace 1 browsing සඳහා dwindle මත සහ workspace 2 code සඳහා scrolling මත තබා ගන්න පුළුවන්, restart එකකට පස්සේ ඒවා එලෙසම ආපහු එයි.

කොහොමත් float වන window එකක් (ඔබ `Super + T` වලින් එළියට ගත් එකක්, හෝ හැම විටම floating විවෘත වන app එකක්) වැඩ අවකාශය නැවත tiling වෙත ගිය විටත් float වෙමින් පවතිනවා.

### Default layout එක

අලුත් වැඩ අවකාශ, සහ ඔබ `Super + L` වලින් තමන්ගේම layout එකක් නොදුන් ඕනෑම එකක්, default layout එක භාවිතා කරනවා. එය _Appearance > Workspace Layout_ යටතේ තෝරන්න: Tiling, Floating, හෝ Scrolling. `omarchy hyprland workspace layout default scrolling` terminal එකකින් එය සකසනවා.

Default එක වෙනස් කිරීම windows නැති සෑම වැඩ අවකාශයක්ම එයට reset කරනවා, windows ඇති එකක් එහි ඇති layout එක තබා ගන්නා අතර. Dock එකට minimize කර ඇති window එකක් තවමත් එය හැර ගිය වැඩ අවකාශයේ window එකක් ලෙස ගණන් ගන්නවා.

### Floating වැඩ අවකාශ

Floating වැඩ අවකාශයක් සාම්ප්‍රදායික desktop එකක් වගේ වැඩ කරනවා: windows overlap වෙනවා, ඔබ ඒවා ඔබ විසින්ම ගෙන ගිහින් size කරනවා. සෑම window එකකටම ඔබේ theme එකේ වර්ණවලින් titlebar එකක් ලැබෙනවා, minimize, maximize, tile, සහ close කරන්න buttons එක්ක.

![එකිනෙක උඩ වැටුණු windows සහිත floating වැඩ අවකාශයක්, සෑම එකකම titlebar එකක් සහ minimize, maximize, tile, සහ close buttons](images/navigation-floating-workspace.webp)

- ඉදිරියට ගේන්න window එකක් ක්ලික් කරන්න.
- ඕනෑම අද්දරකින් හෝ කොනකින් එය resize කරන්න.
- ඉහළ තීරුව පෙනෙන්න තබා ගනිමින් window එක maximize කරන්න titlebar එකක් double-click කරන්න, එහි පැරණි size එක ආපහු ගන්න නැවතත් කරන්න.
- `Super + M` focus කර ඇති window එකත් minimize කරනවා. Minimize කර ඇති window එකක් dock එකේ බලා සිටිනවා; එය ආපහු ගේන්න එහි app එක ක්ලික් කරන්න.

Chrome සහ අනෙකුත් Chromium මත පදනම් වූ browsers වලටත් එම titlebar එකම ලැබෙනවා, මොකද Omarchy ඒවා system title bar එක භාවිතා කරන්න සකසනවා. ඔබ එහිම frame එකට මාරු කර ඇති browser එකක් titlebar එක මඟහැර එය වෙනුවට තමන්ගේම header එක භාවිතා කරනවා; `Super + Alt + F` එය maximize කරනවා, `Super + M` එය minimize කරනවා.

### Dock එක

සෑම වැඩ අවකාශයකම dock එකක් තියෙනවා, ඔබේ pinned apps, ක්‍රියාත්මක වන සියල්ල, සහ සෑම app එකකම grid එකක් විවෘත කරන apps button එකක් සහිතව. `Super + Alt + Space` සහ Omarchy මෙනුවේ _Apps_ ඒ grid එකත් විවෘත කරනවා. වැඩ අවකාශය හිස්ව තිබෙන තාක් dock එක එළියේ පවතිනවා, වැඩ අවකාශයට window එකක් ලැබුණු පසු pointer එක එහි අද්දරට ළඟා වන තුරු එය සැඟවෙනවා. Fullscreen window එකක් එය සම්පූර්ණයෙන්ම සඟවනවා.

![Tiled windows දෙකක් උඩ පෙන්වා ඇති dock එක, file manager එක සහ Neovim](images/navigation-dock-windows.webp)

![Search field එකක් සහ ස්ථාපනය කර ඇති සෑම app එකක් සඳහාම icon එකක් සහිත apps grid එක](images/navigation-apps-grid.webp)

| මෙය කරන්න | මෙය සඳහා |
| --- | --- |
| App එකක් ක්ලික් කරන්න | එය විවෘත කරන්න, හෝ එහි window එක ඉදිරියට ගේන්න. එහි windows හරහා මාරු වෙන්න නැවත ක්ලික් කරන්න |
| App එකක් middle-click කරන්න | අලුත් window එකක් විවෘත කරන්න |
| App එකක් right-click කරන්න | එය dock එකේ තබන්න, එය ඉවත් කරන්න, හෝ එය quit කරන්න |
| Dock එක දිගේ icon එකක් අදින්න | එය ගෙන යන්න. ක්‍රියාත්මක වන app එකක් අනෙක් ඒවා අතරට ඇදගෙන යාම එය එහි තබනවා |
| Apps button එක තිරයේ වෙනත් අද්දරක් දෙසට අදින්න | Dock එක එතැනට ගෙන යන්න |
| Apps button එක right-click කරන්න | _Position_, _Layout_, _Visibility_, සහ _Background_ සකසන්න |
| Grid එකේ app එකක් right-click කරන්න, හෝ `Delete` ඔබන්න | එය uninstall කරන්න |

යෙදුම් කිහිපයක් ක්ලික් එකකට වෙනස් ලෙස පිළිතුරු දෙනවා. Files ඔබ සිටින වැඩ අවකාශයෙන් පමණක් window එකක් ආපහු ගෙන එනවා, එසේ නොමැති නම් අලුත් එකක් විවෘත කරනවා. Terminal සහ Agent හැම විටම තවත් window එකක් ආරම්භ කරනවා, minimize කර ඇති window එකක් මුලින් ආපහු එන නමුත්. ඔබ dock එකේ තබා ගන්නා apps ක්‍රියාත්මක නොවන විට මැකී ගොස් පෙනෙනවා.

Apps button එකේ මෙනුව, Omarchy මෙනුවේ _Appearance_, සහ terminal එකක commands සියල්ලම එකම settings වෙනස් කරනවා:

| Setting | එය කරන දේ | Omarchy මෙනුවේ | Terminal එකකින් |
| --- | --- | --- | --- |
| _Position_ | Dock එක පිහිටන තිරයේ අද්දර තෝරනවා | _Appearance > Dock > Position_ | `omarchy dock position left` |
| _Layout_ | [default layout](#the-default-layout) එක සකසනවා | _Appearance > Workspace Layout_ | `omarchy hyprland workspace layout default scrolling` |
| _Visibility_ | Dock එක හැම විටම ක්‍රියාත්මකව තබනවා, පළමු app එක එය සඟවනවා, හෝ එය හැම විටම සඟවා තබනවා | _Appearance > Dock > Visibility_ | `omarchy dock visibility always` |
| _Background_ | Icons _Glassy_ හෝ _Clear_ ලෙස හැම විටම තබනවා | _Appearance > Dock > Background_ | `omarchy dock background glassy` |

ඔබ background එකක් සකසන්නේ නැත්නම්, icons හිස් වැඩ අවකාශයක නිරුවත්ව සිටිනවා, වැඩ අවකාශයට window එකක් ලැබුණු පසු ඒවා පිටුපස ඇති ඕනෑම දෙයක් blur කරන glassy shelf එකක් මත සිටිනවා.

Dock එක අක්‍රිය කරන්න, _Appearance > Dock > Visibility > Disable_ හෝ `omarchy dock visibility off` භාවිතා කරන්න. එවිට එය එළියට එන්නේ window එකක් minimize කර ඇති විට පමණයි, එවිට ඔබට ඒ window එක ආපහු ගන්න පුළුවන්, bar එකේ [window list or menu bar](09-the-top-bar.md#a-taskbar-or-a-menu-bar) එකක් නැත්නම්.

### Desktop icons

Desktop එක එන විදිහටම නිරුවත්. _Appearance > Desktop Icons_ එහි වම් හෝ දකුණු පැත්තේ icons තබනවා, ඔබේ computer එක, home folder එක, documents, disk, network, browser, terminal, settings සහ trash සඳහා. එකක් විවෘත කරන්න එය double-click කරන්න.

ඒවායින් සමහරක් පමණක් තබා ගන්න, ඔබට අවශ්‍ය ඒවා පිළිවෙළට නම් කරන්න:

```bash
omarchy desktop icons left home documents trash
omarchy desktop icons off
```

### Windows කණ්ඩායම් කිරීම

Group එකක් කියන්නේ tabs වගේ තනි tile එකක් බෙදා ගන්නා windows කිහිපයක්. ඔබ windows කණ්ඩායම් කරන්නේ `Super + G` භාවිතා කරලයි. ඔබ group එකකට ඇතුළු වූ පසු, ඒක ක්‍රියාත්මකව තිබියදී ඔබ ආරම්භ කරන සෑම window එකක්ම group එකට අයිති වෙනවා. ඔබට `Super + Ctrl + Arrow Left/Right` භාවිතයෙන් හෝ පිළිවෙළට grouped windows වලට කෙලින්ම යන්න `Super + Alt + 1/2/3/4` භාවිතයෙන් මේ grouped windows අතර මාරු වෙන්න පුළුවන්.

ඔබට `Super + Alt + G` වලින් window එකක් grouping එකෙන් එළියට ගෙන යන්න පුළුවන් හෝ `Super + G` නැවත ඔබලා සම්පූර්ණ group එකම විසුරුවා හරින්න පුළුවන්. අවසාන වශයෙන්, ඔබට `Super + Alt + Arrows` වලින් group එකෙන් පිටත windows එය තුළට ගෙන යන්න පුළුවන්.

### Windows එළියට ගැනීම

ඔබට `Super + O` වලින් window එකක් එහි වැඩ අවකාශ වෙන් කිරීමෙන් එළියට ගන්න පුළුවන්. ඒක එය ඔබ යන ඕනෑම වැඩ අවකාශයක ඔබ පසුපස යන floating window එකක් ලෙස pin කරයි. Video players සහ ඒ වගේ දේවල් සඳහා ඉතා හොඳයි.

![Tiled windows දෙකක් උඩ float වෙමින් එළියට ගත් activity monitor එක](images/navigation-popped-window.webp)

### Scratchpad වැඩ අවකාශය

ඔබ දැනට සිටින ඕනෑම වැඩ අවකාශයක් මත overlay වන විශේෂ full-size scratchpad වැඩ අවකාශයක් තියෙනවා. ඔබ එහි ඇති දේට ප්‍රවේශ වෙන්නේ `Super + S` භාවිතයෙන්, ඔබ windows එහි තබන්නේ `Super + Alt + S` භාවිතයෙන්.

එය වත්මන් වැඩ අවකාශය හැර නොගොස් ඉක්මනින් අන්තර්ක්‍රියා කරන්න අවශ්‍ය controls හෝ terminal එකක් සඳහා හොඳින් වැඩ කරනවා.

### Quake console

අවසාන වශයෙන්, ඔබ දැනට සිටින ඕනෑම වැඩ අවකාශයක් මත පහළට වැටෙන half-height Quake console එකක් තියෙනවා. එය `Super + the key above Tab` (US layouts වල grave) වලින් toggle කරන්න, එහි window එකක් තබන්නේ `Super + Shift + the key above Tab` භාවිතයෙන්.

එය පළමු වරට විවෘත වන විට, එය terminal එකක් ආරම්භ කරනවා. ඔබ ඒ වෙනුවට ඔබේ default [agent](32-ai.md) එහි තබා ගන්න කැමති නම්, එය _Setup > Keyboard > Qconsole_ යටතේ තෝරන්න. මේ setting එක පැවතීමට පෙර ස්ථාපනය කළ machines ඔබ එය වෙනස් කරන තුරු agent මතම පවතිනවා.

Console එක තනි window එකක් තබා ගන්නා අතර, එය තිරය පුරා විහිදෙනවා වෙනුවට centered panel එකක් ලෙස පහළට වැටෙනවා. එහි දෙවන app එකක් තබන්න, එය full width එකට ආපහු යනවා, එවිට දෙකට එක ළඟ එකක් සිටින්න ඉඩ තියෙනවා.

Scratchpad එකෙන් හෝ console එකෙන් window එකක් ඉවත් කරන්න, එය `Super + Shift + 1` වගේ දෙයක් සහිතව වෙනත් වැඩ අවකාශයකට කෙලින්ම යවන්න.

### පුරුදු වෙන්න ටිකක් කල් යනවා!

මේ විදිහට ඔබේ desktop එකේ සැරිසරන්න පුරුදු වෙන්න ටික වෙලාවක් යනවා, නමුත් ඔබ පුරුදු වූ පසු, සාම්ප්‍රදායික mouse එකෙන් ධාවනය වන desktop අත්දැකීමකට ආපහු යන්න අමාරු වෙයි!
