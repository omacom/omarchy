# යතුරුපුවරුව, මූසිකය, Trackpad

යතුරුපුවරු පිරිසැලසුම් සහ ආදාන භාෂා තෝරා ගන්නේ Omarchy මෙනුවෙන් (`Super + Space`), _Setup > Keyboard_ යටතේය. යතුරු පුනරාවර්තන වේගය, දර්ශක සංවේදිතාව, ස්වාභාවික අනුචලනය සහ trackpad ඉඟි වැනි සියලු සියුම් සැකසුම් සකසන්නේ _Setup > Hardware > Input_ යටතේය, එමඟින් ඔබේ ආදාන සැකසුම් ඔබේ සංස්කාරකයේ විවෘත වේ. එහි ඔබ සකසන ඕනෑම දෙයක් Omarchy හි පෙරනිමි අගයන් වෙනුවට යෙදේ.

## යතුරුපුවරු පිරිසැලසුම්

ඔබ ටයිප් කරන පිරිසැලසුම්, උදාහරණයක් ලෙස English සහ French, _Setup > Keyboard > Layouts_ යටතේ තෝරන්න. තේරීම් ස්ථාපකය ඉදිරිපත් කළ ඒවාමය. එකකට වැඩි ගණනක් තිබේ නම්, ඒවා අතර චක්‍රාකාරව මාරු වීමට `Super + I` ඔබන්න, ආපස්සට යාමට `Super + Shift + I` ඔබන්න, නැතහොත් ඉහළ තීරුවේ දකුණු පස දිස්වන යතුරුපුවරු දර්ශකය භාවිතා කරන්න.

## යතුරුපුවරුව, මූසිකය සහ trackpad සීරුමාරු කිරීම

Hyprland මඟින් ඔබේ සියලු ආදාන ඉතා සවිස්තරාත්මකව වින්‍යාස කිරීමට ඉඩ දෙයි. ඔබට යතුරු පුනරාවර්තනය අතිධ්වනික තරම් වේගවත් කළ හැකිය, නැතහොත් trackpad එක ස්වාභාවික අනුචලනය භාවිතා කිරීමට සැකසිය හැකිය. _Setup > Hardware > Input_ යටතේ තැබිය යුතු දෙයට උදාහරණයක් මෙන්න:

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

ඔබට Hyprland විකියේ [ආදාන විකල්ප සියල්ලම බැලිය හැකිය](https://wiki.hypr.land/Configuring/Basics/Variables/#input).

### Compose යතුර

CapsLock සාමාන්‍ය Caps Lock එකක් ලෙස ක්‍රියා කරයි, `Shift + CapsLock` යනු compose යතුරයි, එනම් [ඉක්මන් එමෝජි](10-hotkeys.md#quick-emojis) සහ [වෙනත් සම්පූර්ණ කිරීම්](10-hotkeys.md#quick-completions) ආරම්භ කරන යතුරයි. Compose යතුර වෙනත් තැනක තැබීමට ඔබ කැමති නම්, `kb_options` හි `omarchy:shift_caps_compose` ප්‍රතිස්ථාපනය කරන්න. උදාහරණයක් ලෙස, මෙය compose යතුර Right Alt වෙත ගෙන යයි:

```lua
hl.config({
  input = {
    kb_options = "compose:ralt",
  },
})
```

### Alt, Super ලෙස භාවිතා කිරීම

සමහර යතුරුපුවරුවල, Windows හෝ Cmd යතුර Super ලෙස භාවිතා කිරීම පහසු නැත. මෙම වෙනස භාවිතයෙන් ඔබට එය Alt සමඟ මාරු කළ හැකිය:

```lua
hl.config({
  input = {
    kb_options = "omarchy:shift_caps_compose,altwin:swap_alt_win",
  },
})
```

### Function යතුරු

ලැප්ටොප් යතුරුපුවරුවක ඉහළ පේළිය පෙරනිමියෙන් මාධ්‍ය යතුරු (ශබ්දය, දීප්තිය ආදී) යවයි, `Fn` ඔබාගෙන සිටීමෙන් F1-F12 ලැබේ. `Fn + Esc` එය ප්‍රතිවිරුද්ධ අතට අගුළු දමයි, ඔබ එය නැවත ඔබන තුරු.

බොහෝ යතුරුපුවරු එම අගුළ තමන්ම මතක තබා ගනියි. ASUS ලැප්ටොප් සහ Apple-ආකාර යතුරුපුවරු එය Linux වෙත භාර දෙයි, එබැවින් ඒවා සෑම ඇරඹුමකදීම මාධ්‍ය යතුරුවලින් ආරම්භ වේ. ඒ වෙනුවට F1-F12 වලින් ආරම්භ වීමට, `omarchy device keyboard toprow fnkeys` ධාවනය කරන්න (ආපසු යාමට `omarchy device keyboard toprow mediakeys`). සමහර ලැප්ටොප්වල මෙය නැවත ඇරඹීමකින් පසුව ක්‍රියාත්මක වේ. Apple Silicon Mac තමන්ගේම සැකසුම තබා ගනියි.

## Trackpad ඉඟි

ඩෙස්ක්ටොප් එක වටා ගමන් කිරීමට trackpad එක මත ස්වයිප් කරන්න:

| ඉඟිය | ක්‍රියාව |
| --- | --- |
| ඇඟිලි තුනක් වමට / දකුණට | පෙර / ඊළඟ වැඩබිම, හිස් ඒවාද ඇතුළත්ව |
| ඇඟිලි තුනක් උඩට | AI කොන්සෝලය සක්‍රිය-අක්‍රිය කිරීම |
| ඇඟිලි තුනක් පහළට | Omarchy මෙනුව විවෘත කිරීම |
| ඇඟිලි හතරක් වමට / දකුණට | සක්‍රිය කවුළුව පෙර / ඊළඟ වැඩබිමට ගෙන යාම |
| ඇඟිලි හතරක් පහළට | සම්පූර්ණ තිරය සක්‍රිය-අක්‍රිය කිරීම |

එකක් වෙනස් කිරීමට, ඔබේම [touchpad ඉඟිය](https://wiki.hypr.land/Configuring/Advanced-and-Cool/Gestures/) එකතු කිරීමට පෙර _Setup > Hardware > Input_ යටතේ එය අක්‍රිය කරන්න, මන්ද එකම ඇඟිලි සංඛ්‍යාවට සහ දිශාවට ඉඟි දෙකක් Hyprland පිළිගන්නේ නැත:

```lua
hl.gesture({ fingers = 3, direction = "up", action = "unset" })
hl.gesture({ fingers = 3, direction = "up", action = "fullscreen" })
```

Omarchy හි සියලු ඉඟි අක්‍රිය කිරීමට, Omarchy හි පෙරනිමි අගයන් පූරණය වීමට පෙර, `~/.config/hypr/hyprland.lua` හි ඉහළ කොටසට ආසන්නව `omarchy_default_gestures = false` සකසන්න.

Haptic touchpad එකක් සහිත Dell XPS ලැප්ටොප්වල, _Trigger > Hardware > Touchpad Haptics_ යටතේ ක්ලික් කිරීමේ තදබව low, mid හෝ high ලෙසද සැකසිය හැකිය.

## චීන, ජපන් සහ කොරියානු භාෂාවලින් ටයිප් කිරීම

මෙම භාෂා ආදාන ක්‍රමයක් හරහා ටයිප් කෙරේ: ඔබ සාමාන්‍ය යතුරුපුවරුවකින් ශබ්ද හෝ ඉරි ටයිප් කරයි, ආදාන ක්‍රමය ඒවා අක්ෂර බවට පත් කරයි. Omarchy ඔබ වෙනුවෙන් එකක් සකසා දෙයි, සෑම භාෂාවකටම එකම මාරු කිරීමේ උණුසුම් යතුරු ලබා දෙයි.

### එය සැකසීම

ස්ථාපනයේදී, ස්ථාපකය ඔබේ යතුරුපුවරුව ගැන අසන විට Japanese, Korean, Chinese (Simplified, Pinyin), Taiwan (Zhuyin) හෝ Hong Kong (Cangjie) තෝරන්න. Omarchy යතුරුපුවරුව සහ ගැළපෙන ආදාන ක්‍රමය ස්වයංක්‍රීයව වින්‍යාස කරයි, නොබැඳි පළමු-ඇරඹුම් සැකසුම අතරතුරද ඇතුළත්ව.

| ස්ථාපක තේරීම | ආදාන ක්‍රමය |
| --- | --- |
| Japanese | Mozc |
| Japanese (US keyboard) | US යතුරුපුවරු පිරිසැලසුමක් සහිත Mozc |
| Korean | සම්මත කට්ටල-දෙකේ Hangul |
| Chinese (Simplified, Pinyin) | Pinyin |
| Taiwan (Zhuyin) | Chewing, එහි සම්මත Zhuyin සැකැස්මෙන් |
| Hong Kong (Cangjie) | Cangjie, Hong Kong අක්ෂර ආකාර සමඟ |

ස්ථාපනයෙන් පසු, _Setup > Keyboard > Input Methods_ යටතේ ආදාන ක්‍රම එකතු කරන්න හෝ ඉවත් කරන්න. _Layouts_ මෙන්ම, තේරීම් මෙවලම ඔබේ වත්මන් තේරීම් සලකුණු කර Omarchy මෙනුව තුළ විවෘත වේ. තේරීමක් මාරු කිරීමට ක්ලික් කරන්න හෝ `Enter` ඔබන්න, සෑම වෙනසක්ම වහාම ක්‍රියාත්මක වේ. ආදාන ක්‍රමයක තේරීම ඉවත් කිරීමෙන් එය අස්ථාපනය නොකර චක්‍රයෙන් ඉවත් කරයි, යතුරුපුවරු පිරිසැලසුම තවදුරටත් ලබා ගත හැකිය.

ආදාන භාෂාවක් තේරීමෙන් ඩෙස්ක්ටොප් භාෂාව වෙනස් නොවේ. ප්‍රතිවිරුද්ධව, _Setup > Region > Language_ යටතේ Japanese, Korean හෝ Chinese තේරීමෙන්, ඔබට තවම එකක් නොමැති නම් එහි ආදාන ක්‍රමය එකතු කරයි.

### ඔබ ටයිප් කරන අතරතුර මාරු වීම

ටයිප් කිරීම Latin ආකාරයෙන් ආරම්භ වේ.

| යතුර | එය කරන දේ |
| --- | --- |
| `Super + I` | ඊළඟ ආදාන ක්‍රමයට හෝ යතුරුපුවරු පිරිසැලසුමට චක්‍රාකාරව මාරු වේ |
| `Super + Shift + I` | චක්‍රාකාරව ආපස්සට මාරු වේ, එබැවින් තුනක් වින්‍යාස කර තිබේ නම් ඔබට අසල්වැසියන් දෙදෙනෙකු අතර ගමන් කළ හැකිය |
| තනිවම `Shift` තට්ටු කිරීම | Pinyin වැනි ආදාන ක්‍රමයකින් Latin අකුරු වෙත පිටත් වී, ඊළඟ තට්ටුවෙන් නැවත එහිම යයි, Sogou, Microsoft Pinyin සහ macOS ක්‍රියා කරන ආකාරයටම. `Shift` සහ අකුරක් එක්ව තවමත් ලොකු අකුරක් ටයිප් කරයි. |
| 全角/半角 (Japanese යතුරුපුවරු) | ජපන් ආදානය සක්‍රිය-අක්‍රිය කරයි |
| 変換 / 無変換 (Japanese යතුරුපුවරු) | ජපන් ආදානය සක්‍රිය / අක්‍රිය කරයි |
| 한/영 (Korean) | Hangul සක්‍රිය සහ අක්‍රිය කරයි |
| 한자 (Korean) | Hanja බවට පරිවර්තනය කරයි |

Korean සමඟ, ඔබේ යතුරුපුවරුවේ ඒ සඳහාම වෙන් වූ යතුරු තිබුණත්, බොහෝ ලැප්ටොප් මෙන් ඒ වෙනුවට Right Alt සහ Right Ctrl යැව්වත්, 한/영 සහ 한자 ක්‍රියා කරයි. එබැවින් Right Alt සහ Right Ctrl එහි සරල විකරණ යතුරු නොවේ, කටහඬින් ලිවීම ඒ වෙනුවට `Alt + Space` සමඟ මාරු වේ.

ඔබට යතුරුපුවරු පිරිසැලසුම් එකකට වැඩි ගණනක් හෝ ආදාන ක්‍රම තිබූ පසු යතුරුපුවරු දර්ශකය ඉහළ තීරුවේ දකුණු පස දිස්වේ. ආදාන භාෂා මාරු කිරීමට එය ක්ලික් කරන්න; Japanese, hiragana සඳහා あ ප්‍රදර්ශනය කරයි. ඔබට යතුරුපුවරු පිරිසැලසුම් කිහිපයක්ද තිබේ නම්, ඒවා අතර චක්‍රාකාරව මාරු වීමට දර්ශකය මත දකුණු-ක්ලික් කරන්න.

ජපන් අක්ෂර තේරීම් අතරින් තෝරා ගැනීමට, Japanese වෙත මාරු වන්න, `nihongo` වැනි වචනයක් ටයිප් කරන්න, ඉන්පසු `Space` දෙවරක් ඔබන්න. ඔබේ තේරීම පිළිගැනීමට `Enter` ඔබන්න.

### දැන ගැනීම වටී

- ඔබ Dvorak, Colemak හෝ AZERTY සමඟ Latin අකුරු ටයිප් කළත් Hangul, Zhuyin සහ Cangjie යතුරු ඒවායේ සම්මත ස්ථානවලම පවතී. ඔබේ ඒවා එසේ නොවේ නම්, ඔබ Omarchy හි පැරණි අනුවාදයක Hangul හෝ Chewing එකතු කළ නිසා විය හැකිය, එහි යතුරු එම ස්ථානවලට ගෙන යාමට _Setup > Keyboard > Input Methods_ යටතේ එහි තේරීම ඉවත් කර නැවත තෝරන්න. ඔබ දැනටමත් ටයිප් කිරීමට භාවිතා කරන එන්ජිමක් Omarchy විසින් තනිවම තබයි.
- `Ctrl + Space` Tmux සහ Herdr සඳහා තවදුරටත් ලබා ගත හැකිය, `Shift + CapsLock` තවදුරටත් compose යතුර ලෙස පවතී.
- `Super + I` ඔබ දැනටමත් භාවිතා කරන ඕනෑම Fcitx මාරු කිරීමේ යතුරු සමඟම ක්‍රියා කරයි, ඔබේ අභිරුචි මාරු කිරීමේ යතුරු ආරක්ෂා වේ. ඔබට උණුසුම් යතුර _Setup > Keyboard > Keybindings_ යටතේ වෙනස් කළ හැකිය.
- Quick, Boshiamy සහ Array, Cangjie සමඟම එකම පැකේජයේ එන අතර _Input Methods_ තේරීම් මෙවලමේ දිස්වේ.
- ආදාන ක්‍රම සහ compose යතුර යන දෙකම සෑම සැසියකම දැනටමත් ක්‍රියාත්මක වන [Fcitx5](https://fcitx-im.org/) සේවාව මත ක්‍රියා කරයි. විකල්ප එන්ජින් පිරිසැලසුම් හෝ යතුරු සඳහා, `omarchy pkg add fcitx5-configtool` සමඟ එහි සැකසුම් මෙවලම ස්ථාපනය කර ටර්මිනලයකින් එය ආරම්භ කරන්න.

### ටර්මිනලයෙන්

`omarchy setup keyboard` සහ `omarchy setup input` මෙනුවේ ඇති තේරීම් මෙවලම්ම විවෘත කරයි. එක් භාෂාවක් සෘජුවම එකතු කිරීමට, `omarchy setup input mozc`, `hangul`, `pinyin`, `chewing` හෝ `cangjie5` භාවිතා කරන්න.
