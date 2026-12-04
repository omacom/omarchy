# මොනිටර්

Omarchy උපරිමයෙන්ම ක්‍රියා කරන්නේ 2x හැකියාව ඇති retina මට්ටමේ තිරයක් මතය. ලස්සන, තියුණු programmer fonts ලැබීමට ඔබට අවශ්‍ය වන්නේ මෙයයි. අධි-විභේදන තිර සහිත අලුත්ම premium laptops බොහොමයක්ම ප්‍රශස්ත කර ඇත්තේ මේ සඳහාය. 27" 5K [Apple Studio Display](https://www.apple.com/studio-display/)/[ProArt PA27JCV](https://www.asus.com/us/displays-desktops/monitors/proart/proart-display-5k-pa27jcv/)/[Samsung S9](https://www.samsung.com/us/computing/monitors/5k/27-viewfinity-s9-5k-monitor-with-thunderbolt-4-matte-display-and-smart-features-ls27c900panxza/)/[Kuycon G27P](https://kuycon.us/monitors/G27P/) එකක් හෝ 32" 6K [Apple XDR](https://www.apple.com/pro-display-xdr/)/[ProArt PA32QCV](https://www.asus.com/displays-desktops/monitors/proart/proart-display-6k-pa32qcv/)/[Kuycon G32P](https://kuycon.us/monitors/G32P/) එකක් මත ක්‍රියාත්මක කිරීමට ඔබට අවශ්‍ය වන්නේ ද මෙයයි.

Omarchy විසින් Hyprland වෙත සෑම මොනිටරයකටම scale එකක් තෝරා ගැනීමට ඉඩ දෙයි, එබැවින් අඩු ඝනත්වයක් ඇති තිරයක් 2x වෙත බලෙන් යොමු නොකෙරේ. එම තේරීම ඔබේ රුචියට ගැලපෙන්නේ නැත්නම්, උදාහරණයක් ලෙස 27" හෝ 32" 4K එකක, ඉහළ තීරුවේ ඇති display panel එකෙන් (`Super + Ctrl + D`) fractional scale එකක් තෝරන්න, නැතහොත් `~/.config/hypr/monitors.lua` විවෘත කර එම සංයෝජනය සඳහා වන නිර්දේශයට මාරු වීමෙන් සෑම මොනිටරයකටම පෙරනිමිය සකසන්න:

```lua
hl.monitor({ output = "", mode = "preferred", position = "auto", scale = 1.6 })
```

GTK සහ X11 apps ඊට ව්‍යතිරේකය වේ: ඔබ display panel එකෙන් scale එකක් තෝරන තුරු ඒවා 2x තිරයක් සඳහා ඇඳ ඇති පරිදි ආරම්භ වේ. ඔබ 1080p හෝ 1440p තිරයක් භාවිත කරන්නේ නම් සහ ඒවා විශාල වී පෙනේ නම්, panel එකෙන් 1x තෝරන්න, නැතහොත් ඔබම එය සකසන්න:

```lua
hl.monitor({ output = "", mode = "preferred", position = "auto", scale = 1 })
hl.env("GDK_SCALE", "1")
```

`GDK_SCALE` හි වෙනස්කම් අදාළ වන්නේ වෙනස්කමෙන් පසුව ආරම්භ කරන applications වලටය (GTK පිළිගන්නේ නිඛිල සංඛ්‍යා පමණි, එබැවින් එය ඔබේ මොනිටර් scale එකට ආසන්නතම නිඛිලයට තබා ගන්න). එබැවින් වෙනස්කමෙන් පසුව විශාල වී ඇති, ඔබ සතුව ඇති windows වසා දැමීමට වග බලා ගන්න (නැතහොත් `Ctrl + Alt + Del` සමඟ සියලුම windows වසා දමන්න!).

`Super + /` භාවිතයෙන් ඉහළට යමින් සහ `Super + Alt + /` භාවිතයෙන් පහළට යමින් ප්‍රධාන monitor scaling අනුපාත (1x, 1.25x, 1.6x, 2x, 3x, 4x) හරහා ඔබට ඉක්මනින් පියවරෙන් පියවර යා හැකිය, නැතහොත් ඉහළ තීරුවේ ඇති display panel එකෙන් එකක් තෝරා ගත හැකිය. මේවා වෙනස් කරන්නේ ඔබ අවධානය යොමු කර ඇති මොනිටරය පමණි, එබැවින් laptop තිරයකට සහ බාහිර තිරයකට තමන්ගේම scale එක බැගින් තිබිය හැකිය. පහත විස්තර කර ඇති text size slider එක ද එහි ඇති අතර, panel එක මඟින් සෑම මොනිටරයකම brightness, resolution, refresh rate සහ rotation ද සකසනු ලැබේ. ඔබේ තේරීම් එම භෞතික මොනිටරය සඳහා `~/.local/state/omarchy/monitors/settings` තුළ සුරකිනු ලැබේ, එබැවින් ඒවා reboot කිරීමෙන් පසුව ද පවතින අතර මොනිටරය ඊළඟට සම්බන්ධ කරන port එක හෝ dock එක දක්වාම එය අනුගමනය කරයි. ඒවා `~/.config/hypr/monitors.lua` තුළ එකම මොනිටරය සඳහා වන ඕනෑම නීතියකට වඩා ප්‍රමුඛත්වය ගනී, එම ගොනුව Omarchy කිසිවිටෙක සංස්කරණය නොකරයි. ඔබේ මොනිටර් සම්පූර්ණයෙන්ම එම ගොනුව තුළම සැකසීමට ඔබ කැමති නම්, එයට `omarchy_monitor_panel_settings = false` එක් කරන්න, එවිට panel එකේ වෙනස්කම් Hyprland reload වන තුරු පමණක් පවතිනු ඇත. `GDK_SCALE` යනු සියලුම තිර සඳහා එක් අගයක් බැවින්, තෝරාගත් scale එකක් එය සකසන්නේ අඩුම scale එක ඇති මොනිටරය අනුවය, එබැවින් X11 apps අනෙක් තිරයේ විශාල වී පෙනෙනවා වෙනුවට ඝනත්වය වැඩි තිරයේ තරමක් කුඩා වී පෙනේ.

### පෙළ විශාල හෝ කුඩා කිරීම

Monitor scaling මඟින් සියල්ලේම ප්‍රමාණය වෙනස් කරයි. ඔබට අවශ්‍ය වන්නේ විශාල හෝ කුඩා _පෙළ_ පමණක් නම්, ඒ සඳහා ඇත්තේ එක් knob එකකි:

```
omarchy display text size 14
```

එය 9 සහ 20 අතර pixel ප්‍රමාණයක් ගන්නා අතර, Omarchy shell එක, GTK applications සහ ඔබේ terminal එක එකට චලනය කරයි, එබැවින් මුළු desktop එකම අනුපාතයට අනුකූලව පවතී. ඔබ දැනට සිටින්නේ කොතැනදැයි බැලීමට තර්කයක් නොමැතිව එය ධාවනය කරන්න, පෙරනිමියට ආපසු යාමට `omarchy display text size reset` ධාවනය කරන්න. Foot යනු එකම පසුපසින් එන්නාය: එහි config එක reload කිරීමට ක්‍රමයක් නැත, එබැවින් ධාවනය වෙමින් පවතින terminals ඔබ අලුත් එකක් විවෘත කරන තුරු ඒවායේ පැරණි ප්‍රමාණයම තබා ගනී.

### Laptop තිර දිගු කිරීම සහ mirror කිරීම

ඔබ ඔබේ laptop එකට බාහිර තිරයක් සම්බන්ධ කළ විට, තිරය ස්වයංක්‍රීයව දිගු කෙරේ. නමුත් ඉහළ තීරුවේ ඇති display panel එකේ _Extend_ | _Mirror_ සමඟින්, Omarchy menu එකේ _Trigger > Hardware_ සමඟින්, නැතහොත් `Super + Ctrl + Alt + Delete` සමඟින් ඔබට එය ඒ වෙනුවට mirror කිරීම වෙත වෙනස් කළ හැකිය. එම බාහිර තිරය projector එකක් නම් සහ ඔබට වැඩ කරන අතරතුර යමක් පෙන්වීමට අවශ්‍ය නම් මෙය විශේෂයෙන් උපකාරී වේ.

ඔබ දිගු කරමින් සිටින විට, laptop එකේ පියන වැසීමෙන් අභ්‍යන්තර තිරය ස්වයංක්‍රීයව අක්‍රිය වේ. පියන විවෘත කිරීමෙන් එය නැවත සක්‍රිය වේ. Omarchy menu එකේ _Trigger > Hardware_ භාවිතයෙන් හෝ `Super + Ctrl + Delete` භාවිතයෙන් ඔබට මෙය අතින් ද පාලනය කළ හැකිය.

Laptop එක සම්බන්ධ කර ඇති අතරතුර, පියන වැසීමෙන් එය කිසිවිටෙක sleep නොවේ, එබැවින් බාහිර තිරය කෙටි කලකට විසන්ධි වුවද dock කළ laptop එක අවදියෙන් සිටියි. බාහිර තිරයක් සම්බන්ධ කර නොමැති විට, විදුලියට සම්බන්ධ කර තිබියදී පියන වැසීමෙන් එය අගුළු වැටේ පමණි. Battery එකෙන් ක්‍රියාත්මක වන විට, පියන වැසීමෙන් සාමාන්‍ය පරිදි suspend වේ.

### තිර කිහිපයක් සැකසීම

Hyprland තිර කිහිපයක් සමඟ ඉතා හොඳින් ක්‍රියා කරයි. ඉහළ තීරුවේ ඇති display panel එක ඒවා පිහිටා ඇති තැන් වල ඒවා අඳියි: තවත් එකක පැත්තට එකක් ඇද දැමීමෙන් එය එතැනට ගෙන යන්න, එම සැකැස්ම සෑම මොනිටරයකම අනෙකුත් සැකසුම් සමඟ සුරකිනු ලැබේ. Panel එකෙන් ආවරණය නොවන ඕනෑම දෙයක් සඳහා, ඒවා සකසන ආකාරය පිළිබඳව [Hyprland monitor documentation](https://wiki.hypr.land/Configuring/Basics/Monitors/) තුළ වැඩිදුර කියවන්න. Omarchy තුළ මේවා `hl.monitor` entries ලෙස `~/.config/hypr/monitors.lua` තුළට යයි — මොනිටරයක් අක්‍රිය කර තබා ගැනීම, panel එකෙන් ලබා නොදෙන modes, 10-bit color සහ variable refresh rate සඳහා වන අදහස් දක්වා ඇති උදාහරණ සමඟ එම ගොනුව එනු ලැබේ.

සෑම මොනිටරයකටම තමන්ගේම workspaces 1 සිට 10 දක්වා ඇති බැවින්, `Super + 1` යන්නෙන් සැමවිටම අදහස් වන්නේ ඔබ සිටින මොනිටරයේ පළමු workspace එකයි. තිරය පිටුපසින්, Hyprland තවමත් සියලුම මොනිටර් හරහා workspaces අංකනය කරයි: ඔබේ laptop තිරයට (හෝ පළමු මොනිටරයට) 1–10 ලැබේ, ඊළඟ මොනිටරයට 11–20 ලැබේ, එලෙසම ඉදිරියට යයි, ඔබ එය සම්බන්ධ කරන සෑම අවස්ථාවකදීම සෑම මොනිටරයක්ම එහි කොටස තබා ගනී. නිශ්චිත මොනිටරයක් සඳහා ඔබ [workspace rules](https://wiki.hypr.land/Configuring/Basics/Workspace-Rules/) හෝ window rules ලියන්නේ නම් එම අංක භාවිත කරන්න, එබැවින් workspace 12 යනු ඔබේ දෙවන මොනිටරයේ දෙවන workspace එකයි. සෑම මොනිටරයකටම ඇත්තේ කුමන කොටසද යන්න `~/.local/state/omarchy/monitors/workspaces` හි ලැයිස්තුගත කෙරේ.

ඔබේ සැකැස්ම තුළ දාරයක් බෙදා ගන්නා මොනිටර් අතර arrow keys ක්‍රියා කරයි. කොනකින් පමණක් ස්පර්ශ වන, නැතහොත් අතරමැද හිඩැසක් ඇති තිර අසල්වැසියන් නොවේ, එබැවින් ඒවා අතර යාමට `Ctrl + Alt + Tab` භාවිත කරන්න.

| Hotkey | මොනිටර් අතර |
| --- | --- |
| `Super + Arrow` | එම දිශාවට තවත් window එකක් ඉතිරි වී නැති වූ පසු එම පැත්තේ ඇති මොනිටරය වෙත අවධානය ගෙන යයි |
| `Super + Shift + Arrow` | එම පැත්තේ ඇති මොනිටරයේ window එකක් සමඟ මාරු වේ |
| `Super + Alt + Arrow` | එම පැත්තේ ඇති මොනිටරයේ group එකකට window එක ගෙන යයි |
| `Super + Shift + Ctrl + Arrow` | එම පැත්තේ ඇති මොනිටරය වෙත, එය පෙන්වමින් සිටින workspace එක මතට window එක ගෙන යයි |
| `Super + Shift + Alt + Arrow` | එම පැත්තේ ඇති මොනිටරය වෙත workspace එක ගෙන යයි, එය නිදහස් නම් එහි අංකයම තබා ගනී |
| `Ctrl + Alt + Tab` / `Ctrl + Alt + Shift + Tab` | සැකැස්ම කුමක් වුවත් ඊළඟ හෝ පෙර මොනිටරය වෙත අවධානය ගෙන යයි |
| `Super + 1-0`, `Super + Tab`, `Super + Scroll Wheel` | ඔබ සිටින මොනිටරයේම රැඳී සිටියි |

තිර කිහිපයක් ස්ථානගත කිරීමට ඔබට උදව් කිරීමට TUI එකක් අවශ්‍ය නම්, ඔබට [Hyprmon](https://github.com/erans/hyprmon/) ද පරීක්ෂා කළ හැකිය.

### දීප්තිය පාලනය කිරීම

Monitor brightness පාලනය කෙරෙන්නේ brightness up/down සඳහා වෙන් කර ඇති function keys මඟිනි. ඔබ මේවා එබීමේදී shift ඔබාගෙන සිටින්නේ නම්, ඔබ උපරිම හෝ අවම brightness වෙත යනු ඇත. Keys මඟින් පාලනය වන්නේ ඔබ අවධානය යොමු කර ඇති තිරයයි, එබැවින් DDC/CI කතා කරන බාහිර මොනිටර් laptop තිරය මෙන්ම ඒ ආකාරයටම සකසනු ලැබේ.

### Apple Displays

ඔබ Apple display එකක් භාවිත කරන්නේ නම්, ඔබ Apple display එක වෙත අවධානය යොමු කර ඇත්නම්, සාමාන්‍ය keyboard brightness keys ද ස්වයංක්‍රීයව ක්‍රියා කරනු ඇත. මෙය සිදු කෙරෙන්නේ `asdcontrol` command එක හරහාය.

ඔබ Apple 6K XDR display එකක් භාවිත කරන්නේ නම්, ඔබේ `hyprctl monitors` ලැයිස්තුවේ phantom තිරයක් ඔබට පෙනෙන්නට ඇති බව සලකන්න. `~/.config/hypr/monitors.lua` තුළ `hl.monitor({ output = "DP-2", disabled = true })` වැනි දෙයක් සමඟින් ඔබට මෙය අක්‍රිය කළ හැකිය.

Intel machines වල, ඔබ Apple displays වෙත සම්බන්ධ විය යුත්තේ සාමාන්‍ය Thunderbolt cable එකක් භාවිතයෙනි. Thunderbolt නොමැති අනෙකුත් machines වල, එය ක්‍රියා කරවීමට සාමාන්‍යයෙන් ඔබට [DP + USB-A -> USB-C cable](https://www.amazon.com/dp/B0BNX7MS6N) එකක් භාවිත කිරීමට සිදු වනු ඇත.
