# තේමා

තේමාවක් මඟින් මුළු පද්ධතියේම වර්ණ සහ පසුබිම එකවර සකසයි. Omarchy සමඟ ලස්සන තේමා විසිතුනක් පැමිණේ. Omarchy මෙනුවේ (`Super + Space`) _Appearance > Theme_ හරහා ඔබට ඒවා අතරින් තෝරා ගත හැකිය, නැතහොත් `Super + Ctrl + T` භාවිතයෙන් කෙළින්ම තේමා තෝරකය වෙත යා හැකිය.

සෑම තේමාවක්ම ඩෙස්ක්ටොප් එක, ටර්මිනලය, Neovim, Activity Monitor (btop), ඔබේ බ්‍රවුසරය (Chrome, Chromium, Edge හෝ Brave), සහ සම්පූර්ණ Omarchy ශෙල් එකම හැඩගන්වයි: ඉහළ තීරුව, මෙනුව, දැනුම්දීම්, ශබ්දය සහ දීප්තිය පිළිබඳ උත්පතන, සහ අගුළු තිරය. Obsidian සඳහා, යෙදුම තුළ _Appearance > Themes_ හරහා ඔබට Omarchy තේමාව අතින් තෝරා ගත යුතුය.

තේමාවලට පසුබිම් රූප කට්ටලයක් ඇත, `Super + Ctrl + W` භාවිතයෙන් ඔබට ඒවා අතරින් තෝරා ගත හැකිය. ඔබේම ඒවා එක් කිරීම සඳහා [පසුබිම්](40-backgrounds.md) බලන්න.

ඔබට තවත් තේමා [අමතර තේමා පිටුවේ](https://omarchy.org/themes/) සොයා ගත හැකිය, නැතහොත් [ඔබේම තේමාවක් සාදා ගත](43-making-your-own-theme.md) හැකිය.

### යෙදුම් අයිකන

යෙදුම් දියත්කරණයේ සහ ඩොක් එකේ ඇති අයිකන ඔබේ තේමාවේ වර්ණවලින් ඇඳ ඇත, එබැවින් ඒවා ඒ සමඟම වෙනස් වේ. ඒවා පැමිණෙන්නේ අයිකන කට්ටලයකිනි, එය ඔබ තේමාවක් තෝරන ආකාරයටම, සෑම කට්ටලයකම පෙරදසුන්වලින්, තේමාවෙන් වෙන්ව _Appearance > Icons_ යටතේ තෝරයි:

- _Papercraft_ යනු පෙරනිමියයි: ස්ථාපනය වී පැමිණෙන සියල්ල, එකම විලාසයකින් ඇඳ ඇත. Chrome, HEY, හෝ YouTube වැනි, ඒවායේ ලාංඡනයෙන් හඳුනාගන්නා යෙදුම්, එහි හැඩය රඳවා ගෙන තේමාවේ වර්ණ ගනියි.
- _Arcade_ විසින් එම යෙදුම්ම 8-bit පික්සල් කලාවක් ලෙස අඳියි, පැරණි ක්‍රීඩා කොන්සෝලයක් කරන ආකාරයට.
- _Original_ විසින් සෑම යෙදුමක්ම එහි නිෂ්පාදකයා එයට දුන් අයිකනය සමඟ පෙන්වයි.

#### අයිකන කට්ටල ස්ථාපනය කිරීම සහ සෑදීම

වෙනත් කෙනෙකු සාදන ලද අයිකන කට්ටලයක් _Install > Style > Icons_ සමඟ (හෝ `omarchy icons install <git url>`) ඔබට ස්ථාපනය කළ හැකිය, සහ _Remove > Icons_ යටතේ එය නැවත ඉවත් කළ හැකිය. _Update > Extra Icons_ මඟින් ඔබ ස්ථාපනය කර ඇති කට්ටලවල නවතම අනුවාදය ලබා ගනියි.

ඔබේම එකක් සෑදීමට, ඔබේ අයිකන `~/.config/omarchy/icons/<name>/` තුළ තබන්න, යෙදුමකට එක් ගොනුව බැගින්, යෙදුමේ `.desktop` ගොනුවේ (එහි දියත්කරණ ප්‍රවේශයේ) `Icon=` පේළිය අනුව නම් කර:

- `.svg` වලින් අවසන් වන ගොනුවක් එය ඇති ආකාරයටම පෙන්වනු ලැබේ.
- `.svg.tpl` වලින් අවසන් වන ගොනුවක් තේමාවේ වර්ණවලින් අඳිනු ලැබේ: වර්ණයක් යන තැන `{{ icon_main }}`, `{{ icon_mark }}`, `{{ icon_paper }}`, `{{ icon_body }}`, `{{ icon_edge }}`, `{{ icon_ink }}`, `{{ icon_shadow }}`, `{{ icon_red }}` හෝ `{{ icon_orange }}` ලියන්න.
- ඔබේ කට්ටලය තෝරකයේ පෙන්වීමට `preview.png` ගොනුවක් එක් කරන්න. එකක් නොමැතිව, Omarchy ඔබේ අයිකනවලින් පෙරදසුනක් අඳියි.

`/usr/share/omarchy/icons/papercraft/` හි ඇති පෙරනිමි කට්ටලය ආරම්භ කිරීමට හොඳ ස්ථානයකි. පෙරනිමි කට්ටලයේ තනි අයිකනයක් වෙනස් කිරීමට, ඔබේ අනුවාදය `~/.config/omarchy/icons/papercraft/` තුළ තබන්න.

### ආරම්භය සහ පිවිසුම

පරිගණකය ආරම්භ වන විට ඔබේ ධාවක මුරපදය ඉල්ලන තිරය, සහ පිවිසුම් තිරය, තේමාවද අනුගමනය කරයි. ඔබ තේමා මාරු කරන සෑම අවස්ථාවකම, ඒවා එහි පසුබිම, පෙළ, උච්චාරණ, සහ රතු වර්ණ ලබා ගනියි, එබැවින් තෝරා ගැනීමට වෙනම අගුළු ඇරීමේ සැලසුමක් නැත. Apple Silicon Macs වල, තේමාව කුමක් වුවද ධාවක මුරපද තිරය Omarchy හි පෙරනිමි පෙනුම රඳවා ගනියි.

![තේමා තුනක ධාවක මුරපද තිරය, ඒ සෑම එකකම එම තේමාවේ වර්ණවලින් Omarchy ලාංඡනය සහ මුරපද ක්ෂේත්‍රය ඇත](images/themes-login.webp)

### තේමා

 ![tokyo-night](../themes/tokyo-night/preview.png)
_Tokyo Night_

 ![catppuccin](../themes/catppuccin/preview.png)
_Catppuccin_

 ![lumon](../themes/lumon/preview.png)
_Lumon_

 ![ethereal](../themes/ethereal/preview.png)
_Ethereal_

 ![everforest](../themes/everforest/preview.png)
_Everforest_

 ![gruvbox](../themes/gruvbox/preview.png)
_Gruvbox_

 ![miasma](../themes/miasma/preview.png)
_Miasma_

 ![hackerman](../themes/hackerman/preview.png)
_Hackerman_

 ![jade-horse](../themes/jade-horse/preview.png)
_Jade Horse_

 ![kanagawa](../themes/kanagawa/preview.png)
_Kanagawa_

 ![nord](../themes/nord/preview.png)
_Nord_

 ![matte-black](../themes/matte-black/preview.png)
_Matte Black_

 ![vantablack](../themes/vantablack/preview.png)
_Vantablack_

 ![ristretto](../themes/ristretto/preview.png)
_Ristretto_

 ![afterglow](../themes/afterglow/preview.png)
_Afterglow_

 ![flexoki-light](../themes/flexoki-light/preview.png)
_Flexoki Light_

 ![rose-pine](../themes/rose-pine/preview.png)
_Rose Pine_

 ![catppuccin-latte](../themes/catppuccin-latte/preview.png)
_Catppuccin Latte_

 ![white](../themes/white/preview.png)
_White_

 ![last-horizon](../themes/last-horizon/preview.png)
_Last Horizon_

 ![lupine](../themes/lupine/preview.png)
_Lupine_

 ![solitude](../themes/solitude/preview.png)
_Solitude_

 ![starship](../themes/starship/preview.png)
_Starship_
