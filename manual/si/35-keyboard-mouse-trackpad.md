# යතුරුපුවරුව, මූසිකය, ට්‍රැක්පෑඩය

යතුරුපුවරු පිරිසැලසුම් සහ ආදාන භාෂා තෝරා ගන්නේ Omarchy මෙනුවෙන් (`Super + Space`), _Setup > Keyboard_ යටතේය. යතුරු පුනරාවර්තන වේගය, දර්ශක සංවේදීතාව, ස්වාභාවික අනුචලනය සහ ට්‍රැක්පෑඩ් ඉඟි වැනි වඩාත් සියුම් සියල්ල සකසන්නේ ඔබේ ආදාන සැකසුම් ඔබේ සංස්කාරකයේ විවෘත කරන _Setup > Input_ යටතේය. එහි ඔබ සකසන ඕනෑම දෙයක් Omarchy හි පෙරනිමි අගයන් වෙනුවට ආදේශ වේ.

## යතුරුපුවරු පිරිසැලසුම්

ඔබ ටයිප් කිරීමට භාවිත කරන පිරිසැලසුම්, ඉංග්‍රීසි සහ ප්‍රංශ වැනි දෑ, _Setup > Keyboard > Keyboard Inputs_ යටතේ තෝරන්න. තේරීම් ස්ථාපකය පිරිනැමූ ඒවාමය. එකකට වඩා ඇති විට, ඒවා අතර චක්‍රීයව මාරු වීමට `Super + I` ඔබන්න, ආපස්සට යාමට `Super + Shift + I` ඔබන්න, නැතහොත් ඉහළ තීරුවේ දකුණු පස දිස්වන යතුරුපුවරු දර්ශකය භාවිත කරන්න.

## යතුරුපුවරුව, මූසිකය සහ ට්‍රැක්පෑඩය සියුම්ව සකස් කිරීම

Hyprland මඟින් ඔබේ සියලු ආදාන ඉතා විස්තරාත්මකව වින්‍යාස කිරීමට ඉඩ දෙයි. ඔබට යතුරුපුවරු පුනරාවර්තනය අතිශය වේගවත් කළ හැකිය, නැතහොත් ට්‍රැක්පෑඩය ස්වාභාවික අනුචලනය භාවිත කරන ලෙස සකසිය හැකිය. _Setup > Input_ යටතේ තැබිය යුතු දේ සඳහා උදාහරණයක් මෙන්න:

```lua
hl.config({
  input = {
    -- Use multiple keyboard layouts and switch between them with Left Alt + Right Alt
    kb_layout = "us,dk",
    kb_options = "omarchy:shift_caps_compose,grp:alts_toggle",

    -- Change speed of keyboard repeat
    repeat_rate = 40,
    repeat_delay = 600,

    -- Increase sensitivity for mouse/trackpad (default: 0)
    sensitivity = 0.35,

    touchpad = {
      -- Use natural (inverse) scrolling
      natural_scroll = true,

      -- Use two-finger clicks for right-click instead of lower-right corner
      clickfinger_behavior = true,

      -- Control the speed of your scrolling
      scroll_factor = 0.3,
    },
  },
})

-- Scroll faster in the terminal
o.window("(Alacritty|kitty|foot)", { scroll_touchpad = 1.5 })
```

ඔබට Hyprland wiki එකේ [ආදානය සඳහා ඇති සියලු විකල්ප දැකිය හැකිය](https://wiki.hypr.land/Configuring/Basics/Variables/#input).

### Compose යතුර

CapsLock සාමාන්‍ය Caps Lock එකක් ලෙස ක්‍රියා කරන අතර, `Shift + CapsLock` යනු compose යතුරයි, එනම් [ක්ෂණික ඉමෝජි](10-hotkeys.md#quick-emojis) සහ [වෙනත් සම්පූර්ණ කිරීම්](10-hotkeys.md#quick-completions) ආරම්භ කරන යතුරයි. ඔබට compose යතුර වෙනත් තැනක තබා ගැනීමට අවශ්‍ය නම්, `kb_options` හි `omarchy:shift_caps_compose` වෙනුවට එය ආදේශ කරන්න. උදාහරණයක් ලෙස, මෙය compose යතුර Right Alt වෙත ගෙන යයි:

```lua
hl.config({
  input = {
    kb_options = "compose:ralt",
  },
})
```

### Super ලෙස Alt භාවිත කිරීම

සමහර යතුරුපුවරුවල, Windows හෝ Cmd යතුර Super ලෙස භාවිත කිරීම පහසු නැත. මෙම වෙනස භාවිත කර ඔබට එය Alt සමඟ හුවමාරු කළ හැකිය:

```lua
hl.config({
  input = {
    kb_options = "omarchy:shift_caps_compose,altwin:swap_alt_win",
  },
})
```

### Function යතුරු

ලැප්ටොප් යතුරුපුවරුවක ඉහළම පේළිය පෙරනිමියෙන් මාධ්‍ය යතුරු (ශබ්දය, දීප්තිය ආදී දෑ) යවන අතර, `Fn` අල්ලාගෙන සිටීමෙන් F1-F12 ලැබේ. `Fn + Esc` ඔබ එය නැවත ඔබන තුරු එය අනෙක් අතට අගුළු දමයි.

බොහෝ යතුරුපුවරු එම අගුළ තමන්ම මතක තබා ගනී. ASUS ලැප්ටොප් සහ Apple විලාසිතාවේ යතුරුපුවරු එය Linux වෙත පවරන අතර, Linux සෑම ආරම්භයකදීම ඒවා මාධ්‍ය යතුරුවලින් ආරම්භ කරයි. ඒ වෙනුවට ඒවා F1-F12 වලින් ආරම්භ වීමට, `omarchy device keyboard toprow fnkeys` ධාවනය කරන්න (ආපසු යාමට `omarchy device keyboard toprow mediakeys`). සමහර ලැප්ටොප්වල එය ක්‍රියාත්මක වන්නේ නැවත ආරම්භ කිරීමකින් පසුවය. Apple Silicon Macs තමන්ගේම සැකසුම තබා ගනී.

## ට්‍රැක්පෑඩ් ඉඟි

ඩෙස්ක්ටොප් එක වටා ගමන් කිරීමට ට්‍රැක්පෑඩය මත ස්වයිප් කරන්න:

| ඉඟිය | ක්‍රියාව |
| --- | --- |
| ඇඟිලි තුනෙන් වමට / දකුණට | පෙර / ඊළඟ workspace එක, හිස් ඒවාද ඇතුළුව |
| ඇඟිලි තුනෙන් ඉහළට | AI කොන්සෝලය ටොගල් කරන්න |
| ඇඟිලි තුනෙන් පහළට | Omarchy මෙනුව විවෘත කරන්න |
| ඇඟිලි හතරෙන් වමට / දකුණට | සක්‍රිය කවුළුව පෙර / ඊළඟ workspace එකට ගෙන යන්න |
| ඇඟිලි හතරෙන් පහළට | සම්පූර්ණ තිරය ටොගල් කරන්න |

එකක් වෙනස් කිරීමට, ඔබේම [ට්‍රැක්පෑඩ් ඉඟිය](https://wiki.hypr.land/Configuring/Advanced-and-Cool/Gestures/) එක් කිරීමට පෙර _Setup > Input_ යටතේ එය අක්‍රිය කරන්න, මන්ද Hyprland එකම ඇඟිලි ගණන සහ දිශාව සඳහා ඉඟි දෙකක් නොගන්නා බැවිනි:

```lua
hl.gesture({ fingers = 3, direction = "up", action = "unset" })
hl.gesture({ fingers = 3, direction = "up", action = "fullscreen" })
```

Omarchy හි සියලු ඉඟි අක්‍රිය කිරීමට, Omarchy හි පෙරනිමි පූරණය වීමට පෙර, `~/.config/hypr/hyprland.lua` හි ඉහළට ආසන්නව `omarchy_default_gestures = false` ලෙස සකසන්න.

haptic touchpad එකක් ඇති Dell XPS ලැප්ටොප්වල, ඔබට _Trigger > Hardware > Touchpad Haptics_ යටතේ ක්ලික් කිරීමේ ශක්තිය low, mid, හෝ high ලෙසද සැකසිය හැකිය.

## චීන, ජපන් සහ කොරියානු භාෂාවලින් ටයිප් කිරීම

මෙම භාෂා ටයිප් කරන්නේ ආදාන ක්‍රමයක් හරහාය: ඔබ සාමාන්‍ය යතුරුපුවරුවකින් ශබ්ද හෝ stroke ටයිප් කරන අතර, ආදාන ක්‍රමය ඒවා අක්ෂර බවට පත් කරයි. Omarchy ඔබට එකක් සකසා දෙන අතර සෑම භාෂාවකටම එකම මාරු වීමේ හොට්කී ලබා දෙයි.

### එය සකස් කිරීම

ස්ථාපනයේදී, ස්ථාපකය ඔබේ යතුරුපුවරුව ගැන අසන විට Japanese, Korean, Chinese (Simplified, Pinyin), Taiwan (Zhuyin), හෝ Hong Kong (Cangjie) තෝරන්න. Omarchy යතුරුපුවරුව සහ ගැලපෙන ආදාන ක්‍රමය ස්වයංක්‍රීයව වින්‍යාස කරයි, නොබැඳි පළමු ආරම්භ සැකසුම අතරතුරද ඇතුළුව.

| ස්ථාපකයේ තේරීම | ආදාන ක්‍රමය |
| --- | --- |
| Japanese | Mozc |
| Japanese (US keyboard) | US යතුරුපුවරු පිරිසැලසුමක් සහිත Mozc |
| Korean | සම්මත two-set Hangul |
| Chinese (Simplified, Pinyin) | Pinyin |
| Taiwan (Zhuyin) | Chewing, එහි සම්මත Zhuyin සැකැස්මෙන් |
| Hong Kong (Cangjie) | Cangjie, Hong Kong අක්ෂර ආකාර සමඟ |

ස්ථාපනයෙන් පසු, _Setup > Keyboard > Input Methods_ යටතේ ආදාන ක්‍රම එක් කරන්න හෝ ඉවත් කරන්න. _Keyboard Inputs_ මෙන්ම, තේරීම් විවෘත වන්නේ ඔබේ වත්මන් තේරීම් සලකුණු කර ඇතිව Omarchy මෙනුව තුළය. තේරීමක් ටොගල් කිරීමට ක්ලික් කරන්න හෝ `Enter` ඔබන්න, සහ සෑම වෙනස්කමක්ම වහාම ක්‍රියාත්මක වේ. ආදාන ක්‍රමයක් තේරීමෙන් ඉවත් කිරීම එය අස්ථාපනය නොකර චක්‍රයෙන් ඉවත් කරන අතර, යතුරුපුවරු පිරිසැලසුම දිගටම ලබා ගත හැකිය.

ආදාන භාෂාවක් තෝරා ගැනීම ඩෙස්ක්ටොප් භාෂාව වෙනස් නොකරයි. අනෙක් අතට, _Setup > Region > Language_ යටතේ Japanese, Korean, හෝ Chinese තෝරා ගැනීම, ඔබට තවම එකක් නොමැති විට එහි ආදාන ක්‍රමය එක් කරයි.

### ඔබ ටයිප් කරන අතරතුර මාරු වීම

ටයිප් කිරීම ආරම්භ වන්නේ Latin ප්‍රකාරයෙන්ය.

| යතුර | එය කරන දේ |
| --- | --- |
| `Super + I` | ඊළඟ ආදාන ක්‍රමයට හෝ යතුරුපුවරු පිරිසැලසුමට චක්‍රීයව මාරු වේ |
| `Super + Shift + I` | ආපස්සට චක්‍රීයව මාරු වේ, එබැවින් තුනක් වින්‍යාස කර ඇති විට ඔබට අසල්වැසියන් දෙදෙනෙකු අතර ගමන් කළ හැකිය |
| `Shift` තනිවම තට්ටු කිරීම | Pinyin වැනි ආදාන ක්‍රමයකින් Latin අකුරු වෙත පියවර තබයි, සහ ඊළඟ තට්ටු කිරීමෙන් නැවත එහිම යයි, Sogou, Microsoft Pinyin, සහ macOS ක්‍රියා කරන ආකාරයටම. `Shift` සමඟ අකුරක් තවමත් ලොකු අකුරක් ටයිප් කරයි. |
| 全角/半角 (ජපන් යතුරුපුවරු) | ජපන් ආදානය ටොගල් කරයි |
| 変換 / 無変換 (ජපන් යතුරුපුවරු) | ජපන් ආදානය සක්‍රිය / අක්‍රිය කරයි |
| 한/영 (Korean) | Hangul සක්‍රිය සහ අක්‍රිය කරයි |
| 한자 (Korean) | Hanja බවට පරිවර්තනය කරයි |

කොරියානු භාෂාව සමඟ, ඔබේ යතුරුපුවරුවේ ඒ සඳහාම වෙන් වූ යතුරු තිබුණත්, බොහෝ ලැප්ටොප් කරන ආකාරයට ඒ සඳහා Right Alt සහ Right Ctrl යවුවත්, 한/영 සහ 한자 ක්‍රියා කරයි. එබැවින් එහිදී Right Alt සහ Right Ctrl සරල modifier නොවන අතර, කටහඬින් ලිවීම ඒ වෙනුවට `Alt + Space` සමඟ ටොගල් වේ.

ඔබට යතුරුපුවරු පිරිසැලසුම් එකකට වඩා හෝ ආදාන ක්‍රම එකකට වඩා ඇති විට යතුරුපුවරු දර්ශකය ඉහළ තීරුවේ දකුණු පස දිස්වේ. ආදාන භාෂා මාරු කිරීමට එය ක්ලික් කරන්න; Japanese සඳහා හිරගනා වෙනුවෙන් あ දිස්වේ. ඔබට යතුරුපුවරු පිරිසැලසුම් කිහිපයක්ද තිබේ නම්, ඒවා අතර චක්‍රීයව මාරු වීමට දර්ශකය මත දකුණු-ක්ලික් කරන්න.

ජපන් අක්ෂර තේරීම් අතරින් තෝරා ගැනීමට, Japanese වෙත මාරු වන්න, `nihongo` වැනි වචනයක් ටයිප් කරන්න, ඉන්පසු `Space` දෙවරක් ඔබන්න. ඔබේ තේරීම පිළිගැනීමට `Enter` ඔබන්න.

### දැන ගැනීම හොඳය

- ඔබ Dvorak, Colemak, හෝ AZERTY සමඟ Latin අකුරු ටයිප් කළත් Hangul, Zhuyin, සහ Cangjie යතුරු ඒවායේ සම්මත ස්ථානවලම පවතී. ඔබේ ඒවා එසේ නොවේ නම්, ඔබ පැරණි Omarchy සංස්කරණයක Hangul හෝ Chewing එක් කළ නිසා විය හැකි බැවින්, එහි යතුරු එම ස්ථානවලට ගෙන යාමට _Setup > Keyboard > Input Methods_ යටතේ එය තේරීමෙන් ඉවත් කර නැවත තෝරන්න. ඔබ දැනටමත් ටයිප් කිරීමට භාවිත කරන engine එකක් Omarchy තනිවම තබයි.
- `Ctrl + Space` Tmux සහ Herdr සඳහා දිගටම ලබා ගත හැකි අතර, `Shift + CapsLock` compose යතුර ලෙස දිගටම පවතී.
- `Super + I` ඔබ දැනටමත් භාවිත කරන ඕනෑම Fcitx මාරු වීමේ යතුරු සමඟම ක්‍රියා කරන අතර, ඔබේ අභිරුචි මාරු වීමේ යතුරු රැක ගනු ලැබේ. ඔබට _Setup > Keyboard > Keybindings_ යටතේ හොට්කීය අභිබවා යා හැකිය.
- Quick, Boshiamy, සහ Array, Cangjie සමඟ එකම පැකේජයේ එන අතර _Input Methods_ තේරීම් ලැයිස්තුවේ දිස්වේ.
- ආදාන ක්‍රම සහ compose යතුර යන දෙකම සෑම සැසියකම දැනටමත් ධාවනය වන [Fcitx5](https://fcitx-im.org/) සේවාව මත ධාවනය වේ. විකල්ප engine පිරිසැලසුම් හෝ යතුරු සඳහා, `omarchy pkg add fcitx5-configtool` සමඟ එහි සැකසුම් මෙවලම ස්ථාපනය කර එය terminal එකකින් දියත් කරන්න.

### Terminal එකෙන්

`omarchy setup keyboard` සහ `omarchy setup input` මෙනුවේ ඇති තේරීම්ම විවෘත කරයි. එක් භාෂාවක් සෘජුවම එක් කිරීමට, `omarchy setup input mozc`, `hangul`, `pinyin`, `chewing`, හෝ `cangjie5` භාවිත කරන්න.
