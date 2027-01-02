# මොනිටර

ඔබේ තිර සම්බන්ධ සියල්ලම පාහේ තැනකින් සකසනු ලැබේ: ඉහළ තීරුවේ ඇති display panel එකෙන්, display icon එක ක්ලික් කිරීමෙන් හෝ `Super + Ctrl + D` එබීමෙන් එය විවෘත කළ හැක. එයින් එක් එක් මොනිටරයේ scale එක, දීප්තිය, resolution එක, refresh rate එක, rotation එක සහ position එකත්, මුළු desktop එකටම අදාළ පෙළ ප්‍රමාණයත් සකසනු ලැබේ. මෙම පරිච්ඡේදයෙන් panel එක, ඊට අදාළ hotkeys සහ panel එකෙන් කළ නොහැකි අතලොස්සක් දේ සඳහා වූ config file එක ආවරණය කෙරේ.

![පෙළ ප්‍රමාණය සඳහා slider එකක්, 1x සිට 4x දක්වා scale බොත්තම් සහ මොනිටර දෙකක layout එකක් සහිත display panel එක](images/monitors-display-panel.webp)

### පරිමාණය

Scale එක යනු සියල්ල කොපමණ විශාලව අඳිනු ලැබේද යන්නයි. Omarchy, එක් එක් මොනිටරය සඳහා scale එකක් තෝරා ගැනීමට Hyprland ට ඉඩ දෙයි, එවිට අඩු ඝනත්වයක් ඇති display එකකට 2x බලෙන් යෙදෙන්නේ නැත. තෝරා ගැනීම ඔබට රුචි නොවේ නම්, උදාහරණයක් ලෙස 27" හෝ 32" 4K එකක, එය වෙනස් කරන්න:

- Display panel එකේ (`Super + Ctrl + D`) scale එකක් තෝරන්න, හෝ
- ඉහළ යාමට `Super + /` සහ පහළ යාමට `Super + Alt + /` යොදා ගනිමින් ප්‍රධාන ඒවා (1x, 1.25x, 1.5x, 2x, 3x, 4x) අතර පියවරෙන් පියවර යන්න.

කෙසේ කළත්, වෙනස අදාළ වන්නේ ඔබ දැනට අවධානය යොමු කර ඇති මොනිටරයට පමණි, එවිට laptop තිරයකට සහ බාහිර display එකකට තමන්ටම ආවේණික scale එක බැගින් තිබිය හැක.

ඔබ panel එකේ කරන තේරීම් එක් එක් භෞතික මොනිටරය සඳහා `~/.local/state/omarchy/monitors/settings` තුළ සුරකිනු ලැබේ, එබැවින් ඒවා reboot කිරීමෙන් පසුවත් පවතින අතර මොනිටරය ඊළඟට සම්බන්ධ කරන port එකට හෝ dock එකට එය අනුගමනය කරයි.

#### සමහර apps අධික ලෙස විශාල වී පෙනෙන විට

GTK සහ X11 apps සියලුම තිර සඳහා එක් scale එකක් බෙදා ගනී. ඔබ display panel එක විවෘත කිරීමටත් පෙර සිටම, Omarchy විසින් `GDK_SCALE`, සම්බන්ධිත මොනිටර අතරින් අඩුම scale එකෙන්, පූර්ණ සංඛ්‍යාවකට වට කර සකසනු ලැබේ. වෙනස් තිර දෙකක, එම apps ඝනත්වය වැඩි තිරයේ තරමක් කුඩා වී පෙනෙන්නට පුළුවන.

ඔබේ display එක සඳහා ස්වයංක්‍රීය scale එක වැරදි නම්, panel එකේ scale එකක් තෝරා ගෙන වැරදි ලෙස පෙනෙන apps නැවත ආරම්භ කරන්න. Launcher එකෙන් විවෘත කරන apps තවමත් කලින් scale එක භාවිතා කරන්නේ නම්, sign out වී නැවත ඇතුළු වන්න. ඔබට `~/.config/hypr/monitors.lua` තුළ `hl.env("GDK_SCALE", "1")` වැනි පේළියකින්ද `GDK_SCALE` සැකසිය හැක. සම්බන්ධිත මොනිටරයක් සඳහා panel එකේ සුරකින ලද scale එකකට ප්‍රමුඛතාව හිමි වේ.

### පෙළ විශාල හෝ කුඩා කිරීම

මොනිටරය පරිමාණය කිරීමෙන් සියල්ලේම ප්‍රමාණය වෙනස් වේ. ඔබට අවශ්‍ය වන්නේ විශාල හෝ කුඩා _පෙළ_ පමණක් නම්, display panel එකේ ඇති text size slider එක හෝ ඊට පිටුපස ඇති විධානය භාවිතා කරන්න:

```
omarchy display text size 14
```

එය 9 සහ 20 අතර pixel ප්‍රමාණයක් ගන්නා අතර, Omarchy shell එක, GTK applications සහ ඔබේ terminal එක එකට ගෙන යයි, එවිට මුළු desktop එකම අනුපාතය පවත්වා ගනී. ඔබ දැනට සිටින්නේ කොතැනදැයි බැලීමට තර්කයක් නොමැතිව එය ධාවනය කරන්න, සහ default තත්ත්වයට ආපසු යාමට `omarchy display text size reset` ධාවනය කරන්න. Foot යනු එකම පසුගාමියායි: එහි config එක reload කිරීමට ක්‍රමයක් නැත, එබැවින් ඔබ අලුත් එකක් විවෘත කරන තුරු ධාවනය වන terminals ඒවායේ පැරණි ප්‍රමාණයම රඳවා ගනී.

### දීප්තිය පාලනය කිරීම

මොනිටරයේ දීප්තිය පාලනය කරනු ලබන්නේ දීප්තිය වැඩි/අඩු කිරීම සඳහා වෙන් වූ function keys මගිනි. උපරිම හෝ අවම දීප්තියට යාමට ඒවා එබීමේදී `Shift` අල්ලාගෙන සිටින්න. Keys මගින් පාලනය කරන්නේ ඔබ අවධානය යොමු කර ඇති display එකයි, එබැවින් බාහිර මොනිටරද laptop තිරය සේම සකසනු ලැබේ, මොනිටරය expose කරන kernel backlight එකක් හරහා හෝ DDC/CI (එහි cable එක හරහා මොනිටරයක් පාලනය කිරීමේ ප්‍රමිතිය) හරහාය.

### Laptop displays දිගු කිරීම සහ පිළිබිඹු කිරීම

ඔබ ඔබේ laptop එකට බාහිර තිරයක් සම්බන්ධ කරන විට, display එක ස්වයංක්‍රීයව දිගු කරනු ලැබේ. Display panel එකේ ඇති _Extend_ | _Mirror_, Omarchy menu එකේ _Trigger > Hardware_ හෝ `Super + Ctrl + Alt + Delete` යොදා ගනිමින් ඔබට එය mirroring බවට වෙනස් කළ හැක. එම බාහිර තිරය projector එකක් නම් සහ ඔබට වැඩ කරන අතරතුර යමක් පෙන්වීමට අවශ්‍ය නම් මෙය විශේෂයෙන් උපකාරී වේ.

ඔබ දිගු කරන විට, laptop එකේ පියන වැසීමෙන් අභ්‍යන්තර තිරය ස්වයංක්‍රීයව අක්‍රිය වන අතර, පියන විවෘත කිරීමෙන් එය නැවත ක්‍රියාත්මක වේ. Omarchy menu එකේ _Trigger > Hardware_ හෝ `Super + Ctrl + Delete` භාවිතා කර මෙය අතින්ද පාලනය කළ හැක.

පියන වැසීමෙන් සිදුවන්නේ කුමක්ද යන්න විදුලිය සහ තිර මත රඳා පවතී:

| අවස්ථාව | පියන වැසීම |
| --- | --- |
| සම්බන්ධ කර ඇත, බාහිර තිරයක් අමුණා ඇත | බාහිර තිරය 잠시 විසන්ධි වුවද laptop එක අවදිව සිටී |
| සම්බන්ධ කර ඇත, බාහිර තිරයක් නැත | Laptop එක lock වේ, නමුත් sleep නොවේ |
| Battery මත | Laptop එක සුපුරුදු පරිදි suspend වේ |

### තිර කිහිපයක් සැකසීම

Display panel එක ඔබේ තිර තිබෙන තැනම අඳියි: එකක් තවත් එකක පැත්තට drag කර එය එතැනට ගෙන යන්න, එම සැකැස්ම එක් එක් මොනිටරයේ අනිත් settings සමග සුරකිනු ලැබේ.

Panel එකෙන් ආවරණය නොවෙන ඕනෑම දෙයක් සඳහා, `~/.config/hypr/monitors.lua` වෙත `hl.monitor` සටහන් එක් කරන්න. මොනිටරයක් අක්‍රියව තබා ගැනීම, panel එකෙන් ලබා නොදෙන modes, 10-bit වර්ණය සහ variable refresh rate සඳහා අදහස් දක්වා ඇති උදාහරණ සහිතව file එක එන අතර, ඉතිරි දේ [Hyprland මොනිටර ලියකියවිලියේ](https://wiki.hypr.land/Configuring/Basics/Monitors/) ඇත. තිර කිහිපයක ස්ථානගත කිරීම සඳහා TUI එකක උපකාරය ඔබට අවශ්‍ය නම්, ඔබට [Hyprmon](https://github.com/erans/hyprmon/) ද පරීක්ෂා කළ හැක.

Omarchy කිසිවිටෙක `monitors.lua` සංස්කරණය නොකරන අතර, panel එකේ කරන තේරීම් එහි ඇති එම මොනිටරය සඳහා වන ඕනෑම නීතියකට වඩා ප්‍රමුඛතාව ගනී. ඔබට ඔබේ මොනිටර සම්පූර්ණයෙන්ම එම file එකේම සැකසීමට අවශ්‍ය නම්, ඊට `omarchy_monitor_panel_settings = false` එක් කරන්න, එවිට panel එකේ වෙනස්කම් Hyprland reload වන තුරු පමණක් පවතිනු ඇත.

### තිර අතර ගමන් කිරීම

Arrow keys ඔබේ layout එකේ දාරයක් බෙදාගන්නා මොනිටර හරහා ක්‍රියා කරයි. කොනකින් පමණක් ස්පර්ශ වන හෝ අතර හිඩැසක් ඇති තිර අසල්වැසියන් නොවේ, එබැවින් ඒවා අතර යාමට `Ctrl + Alt + Tab` භාවිතා කරන්න.

| Hotkey | මොනිටර අතර |
| --- | --- |
| `Super + Arrow` | එම දිශාවට තවත් window එකක් ඉතිරි නොවූ පසු එම පැත්තේ ඇති මොනිටරයට අවධානය ගෙන යයි |
| `Super + Shift + Arrow` | එම පැත්තේ ඇති මොනිටරයේ window එකක් සමග මාරු වේ |
| `Super + Alt + Arrow` | Window එක එම පැත්තේ ඇති මොනිටරයේ group එකකට ගෙන යයි |
| `Super + Shift + Ctrl + Arrow` | Window එක එම පැත්තේ ඇති මොනිටරයට, එය පෙන්වන workspace එකට ගෙන යයි |
| `Super + Shift + Alt + Arrow` | Workspace එක එම පැත්තේ ඇති මොනිටරයට ගෙන යයි, එය නිදහස් නම් එහි අංකය රඳවා ගනියි |
| `Ctrl + Alt + Tab` / `Ctrl + Alt + Shift + Tab` | Layout එක කුමක් වුවත් ඊළඟ හෝ පෙර මොනිටරයට අවධානය ගෙන යයි |
| `Super + 1-0`, `Super + Tab`, `Super + Scroll Wheel` | ඔබ සිටින මොනිටරයේම රැඳී සිටියි |

### එක් එක් මොනිටරයේ workspaces

සෑම මොනිටරයකටම තමන්ටම ආවේණික workspaces 1 සිට 10 දක්වා ඇති බැවින්, `Super + 1` යන්නෙන් සෑමවිටම අදහස් වන්නේ ඔබ සිටින මොනිටරයේ පළමු workspace එකයි.

ඔබට මේ ඉතිරිය අවශ්‍ය වන්නේ නිශ්චිත මොනිටරයක් සඳහා Hyprland [workspace rules](https://wiki.hypr.land/Configuring/Basics/Workspace-Rules/) හෝ window rules ලියන්නේ නම් පමණි. තිරය පිටුපස, Hyprland තවමත් සියලුම මොනිටර හරහා workspaces අංකනය කරයි: ඔබේ laptop තිරයට (හෝ පළමු මොනිටරයට) 1–10 ද, ඊළඟ මොනිටරයට 11–20 ද, සහ එසේ ඉදිරියටත් ලැබේ, එක් එක් මොනිටරය ඔබ එය සම්බන්ධ කරන සෑම අවස්ථාවකම එහි කොටස රඳවා ගනී. ඔබේ නීතිවල එම අංක භාවිතා කරන්න, එවිට workspace 12 යනු ඔබේ දෙවන මොනිටරයේ දෙවන workspace එකයි. එක් එක් මොනිටරයට ඇත්තේ කුමන කොටසද යන්න `~/.local/state/omarchy/monitors/workspaces` ලැයිස්තුගත කරයි.

### Apple displays

ඔබ Apple display එකක් භාවිතා කරන්නේ නම්, ඔබ එයට අවධානය යොමු කර ඇති විට සාමාන්‍ය keyboard brightness keys ද ස්වයංක්‍රීයව ක්‍රියා කරයි. Display එක kernel backlight එකක් expose කරන විට ඒ හරහාද, එසේ නොමැති විට `asdcontrol` විධානය හරහාද මෙය සිදු කෙරේ.

Intel machines වල, සාමාන්‍ය Thunderbolt cable එකක් භාවිතා කර Apple displays වලට සම්බන්ධ වන්න. Thunderbolt නැති අනිත් machines වල, එය ක්‍රියාත්මක කිරීමට ඔබට සාමාන්‍යයෙන් [DP + USB-A -> USB-C cable](https://www.amazon.com/dp/B0BNX7MS6N) එකක් භාවිතා කිරීමට සිදු වනු ඇත. එම cable එකම Studio Display එකක speakers සහ webcam එක විශ්වාසදායක ලෙස ක්‍රියාත්මක කරවන්නේද වේ.

ඔබ Apple 6K XDR display එකක් භාවිතා කරන්නේ නම්, ඔබේ `hyprctl monitors` ලැයිස්තුවේ අවතාර තිරයක් ඔබට පෙනෙන්නට පුළුවන. `~/.config/hypr/monitors.lua` තුළ `hl.monitor({ output = "DP-2", disabled = true })` වැනි දෙයකින් ඔබට මෙය අක්‍රිය කළ හැක.

### මිලදී ගත යුත්තේ කුමන මොනිටරයද

Omarchy එහි හොඳම තත්ත්වයෙන් පවතින්නේ 2x හැකියාව ඇති retina-class display එකක් මතය. එම ලස්සන, පැහැදිලි programmer fonts ලබා ගැනීමට ඔබට අවශ්‍ය වන්නේ මෙය වන අතර, අධි-resolution තිර සහිත සියලුම පාහේ අලුත් premium laptops ප්‍රශස්ත කර ඇත්තේද මේ සඳහාය. Desktop එකේ, එයින් අදහස් වන්නේ 27" 5K [Apple Studio Display](https://www.apple.com/studio-display/)/[ProArt PA27JCV](https://www.asus.com/us/displays-desktops/monitors/proart/proart-display-5k-pa27jcv/)/[Samsung S9](https://www.samsung.com/us/computing/monitors/5k/27-viewfinity-s9-5k-monitor-with-thunderbolt-4-matte-display-and-smart-features-ls27c900panxza/)/[Kuycon G27P](https://kuycon.us/monitors/G27P/) එකක් හෝ 32" 6K [Apple XDR](https://www.apple.com/pro-display-xdr/)/[ProArt PA32QCV](https://www.asus.com/displays-desktops/monitors/proart/proart-display-6k-pa32qcv/)/[Kuycon G32P](https://kuycon.us/monitors/G32P/) එකකි.
