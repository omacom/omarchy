# තේමා

Omarchy සමඟ සුන්දර තේමා විසිතුනක් පැමිණේ. ඔබට Omarchy Menu එකෙහි _පෙනුම > තේමාව_ හරහා ඒවා අතරින් තෝරා ගත හැකිය (`Super + Space`) නැතහොත් `Super + Ctrl + T` භාවිතයෙන් කෙළින්ම තේමා තේරුම්කාරකය වෙත යා හැකිය.

සෑම තේමාවක්ම desktop එක, terminal එක, neovim, activity screen එක (btop), ඔබේ browser එක (Chrome, Chromium, Edge හෝ Brave) සහ සම්පූර්ණ Omarchy shell එකම හැඩගන්වයි: top bar එක, menu එක, notifications, OSD එක සහ lock screen එක. (Obsidian සඳහා, app එක ඇතුළත _පෙනුම > තේමා_ හරහා ඔබ Omarchy තේමාව අතින් තෝරා ගත යුතුය).

තේමාවල පසුබිම් රූප කට්ටලයක් ඇති අතර `Super + Ctrl + W` භාවිතයෙන් ඔබට ඒවා අතරින් තෝරා ගත හැකිය.

ඔබට [අමතර තේමා පිටුවෙහි](https://omarchy.org/themes/) තවත් තේමා සොයා ගත හැකිය, නැතහොත් [ඔබේම තේමාවක් සාදා ගත](43-making-your-own-theme.md) හැකිය.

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

 ![retro-82](../themes/retro-82/preview.png)
_Retro 82_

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

### යෙදුම් අයිකන

App launcher එකෙහි සහ dock එකෙහි ඇති අයිකන ඔබේ තේමාවේ වර්ණවලින් ඇඳ ඇති බැවින්, එයත් සමඟම ඒවා ද වෙනස් වේ. ඒවා අයිකන කට්ටලයකින් පැමිණෙන අතර, ඔබ තේමාවක් තෝරන ආකාරයටම එක් එක් කට්ටලයේ පෙරදසුන්වලින්, තේමාවෙන් වෙන්ව _පෙනුම > අයිකන_ යටතේ ඔබ එය තෝරා ගනී:

- _Papercraft_ යනු පෙරනිමියයි: ස්ථාපනය වී පැමිණෙන සියල්ල එකම විලාසයකින් ඇඳ ඇත. Chrome, HEY හෝ YouTube වැනි ඒවායේ ලාංඡනයෙන් හඳුනා ගන්නා apps, එහි හැඩය රඳවා ගෙන තේමාවේ වර්ණ ලබා ගනී.
- _Arcade_ එම apps ම පැරණි game console එකක් මෙන් 8-bit pixel art ලෙස අඳියි.
- _Original_ සෑම app එකක්ම එහි නිෂ්පාදකයා එයට ලබා දුන් අයිකනය සමඟ පෙන්වයි.

ඔබට වෙනත් කෙනෙකු සාදන ලද අයිකන කට්ටලයක් _ස්ථාපනය > විලාසය > අයිකන_ සමඟ (හෝ `omarchy icons install <git url>`) ස්ථාපනය කළ හැකි අතර, _ඉවත් කරන්න > අයිකන_ යටතේ එය නැවත ඉවත් කළ හැකිය. _යාවත්කාලීනය > අමතර අයිකන_ ඔබ ස්ථාපනය කර ඇති කට්ටලවල නවතම අනුවාදය ලබා ගනී.

ඔබේම එකක් සාදා ගැනීමට, එක් app එකකට එක ගොනුව බැගින්, app එකේ `.desktop` ගොනුවේ `Icon=` පේළිය අනුව නම් කර ඔබේ අයිකන `~/.config/omarchy/icons/<name>/` තුළ තබන්න. `.svg` වලින් අවසන් වන ගොනුවක් එය ඇති ආකාරයටම පෙන්වයි. `.svg.tpl` වලින් අවසන් වන ගොනුවක් තේමාවේ වර්ණවලින් ඇඳ ඇත: වර්ණයක් යන තැන `{{ icon_main }}`, `{{ icon_mark }}`, `{{ icon_paper }}`, `{{ icon_body }}`, `{{ icon_edge }}`, `{{ icon_ink }}`, `{{ icon_shadow }}`, `{{ icon_red }}` හෝ `{{ icon_orange }}` ලියන්න. ආරම්භ කිරීමට `/usr/share/omarchy/icons/papercraft/` හි ඇති පෙරනිමි කට්ටලය හොඳ ස්ථානයකි. ඔබේ කට්ටලය picker එකෙහි පෙන්වීමට `preview.png` එකක් එක් කරන්න; එකක් නොමැතිව, Omarchy ඔබේ අයිකනවලින් පෙරදසුනක් අඳියි. පෙරනිමි කට්ටලයේ තනි අයිකනයක් වෙනස් කිරීමට, ඔබේ අනුවාදය `~/.config/omarchy/icons/papercraft/` තුළ තබන්න.

### ආරම්භය සහ පිවිසීම

පරිගණකය ආරම්භ වන විට ඔබේ drive මුරපදය ඉල්ලන තිරය සහ login තිරය ද තේමාව අනුගමනය කරයි. ඔබ තේමා මාරු කරන සෑම විටම, ඒවා එහි පසුබිම, පාඨය, උද්දීපන සහ රතු වර්ණ ලබා ගනී, එබැවින් තෝරා ගැනීමට වෙනම unlock නිර්මාණයක් නැත. Apple Silicon Macs වල, තේමාව කුමක් වුව ද drive මුරපද තිරය Omarchy හි පෙරනිමි පෙනුම රඳවා ගනී.
