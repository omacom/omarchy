# තේමා

තේමාවක් මඟින් මුළු පද්ධතියේම වර්ණ සහ පසුබිම එකවර සකසයි. Omarchy සමඟ අලංකාර තේමා විසිතුනක් පැමිණේ. Omarchy මෙනුවේ (`Super + Space`) _පෙනුම > තේමාව_ හරහා ඔබට ඒවා අතරින් තෝරාගත හැක, නැතහොත් `Super + Ctrl + T` භාවිතයෙන් තේමා තේරීම්කාරකය වෙත කෙලින්ම යා හැක.

සෑම තේමාවක්ම ඩෙස්ක්ටොප් එක, ටර්මිනලය, Neovim, Activity Monitor (btop), ඔබේ බ්‍රවුසරය (Chrome, Chromium, Edge හෝ Brave), සහ මුළු Omarchy shell එකම හැඩගන්වයි: ඉහළ තීරුව, මෙනුව, දැනුම්දීම්, ශබ්දය සහ දීප්තිය පිළිබඳ උත්පතන, සහ අගුළු තිරය. Obsidian සඳහා, ඔබට යෙදුම තුළ _පෙනුම > තේමා_ හරහා Omarchy තේමාව අතින් තේරීමට සිදුවේ.

තේමාවල පසුබිම් රූප කට්ටලයක් ඇති අතර, `Super + Ctrl + W` භාවිතයෙන් ඔබට ඒවා අතරින් තෝරාගත හැක. ඔබේම පසුබිම් එකතු කිරීම සඳහා [පසුබිම්](40-backgrounds.md) බලන්න.

[අමතර තේමා පිටුවේ](https://omarchy.org/themes/) තවත් තේමා ඔබට සොයාගත හැක, නැතහොත් [ඔබේම තේමාවක් සාදාගැනීමට](43-making-your-own-theme.md) පවා හැක.

### යෙදුම් අයිකන

යෙදුම් දියත්කරණයේ සහ dock එකේ ඇති අයිකන ඔබේ තේමාවේ වර්ණවලින් ඇඳ ඇති බැවින්, ඒවා ද එය සමඟ වෙනස් වේ. ඒවා පැමිණෙන්නේ අයිකන කට්ටලයකින් වන අතර, තේමාව තෝරන ආකාරයටම, එක් එක් කට්ටලයේ පෙරදසුන් වලින්, _පෙනුම > අයිකන_ යටතේ තේමාවෙන් වෙනම ඔබට එය තෝරාගත හැක:

- _Papercraft_ යනු පෙරනිමියයි: ස්ථාපනය වී පැමිණෙන සියල්ලම, එකම ශෛලියකින් ඇඳ ඇත. Chrome, HEY, හෝ YouTube වැනි, ඒවායේ ලාංඡනයෙන් හඳුනාගන්නා යෙදුම්, ඒවායේ හැඩය රඳවාගෙන තේමාවේ වර්ණ ලබා ගනී.
- _Arcade_ විසින් එම යෙදුම්ම පැරණි ක්‍රීඩා කොන්සෝලයක මෙන් 8-bit pixel art ලෙස අඳියි.
- _Original_ විසින් සෑම යෙදුමක්ම එහි නිර්මාතෘ විසින් ලබා දුන් අයිකනය සමඟ පෙන්වයි.

#### අයිකන කට්ටල ස්ථාපනය කිරීම සහ සෑදීම

වෙනත් අයෙකු සෑදූ අයිකන කට්ටලයක් _ස්ථාපනය > ශෛලිය > අයිකන_ සමඟ (හෝ `omarchy icons install <git url>`) ඔබට ස්ථාපනය කළ හැක, එය නැවත _ඉවත් කරන්න > අයිකන_ යටතේ ඉවත් කළ හැක. _යාවත්කාලීන > අමතර අයිකන_ මඟින් ඔබ ස්ථාපනය කර ඇති කට්ටලවල නවතම අනුවාදය ලබා ගනී.

ඔබේම කට්ටලයක් සෑදීමට, ඔබේ අයිකන `~/.config/omarchy/icons/<name>/` තුළ, යෙදුමකට එක් ගොනුව බැගින්, යෙදුමේ `.desktop` ගොනුවේ (එහි දියත්කරණ අයිතමයේ) `Icon=` පේළිය අනුව නම් කර තබන්න:

- `.svg` වලින් අවසන් වන ගොනුවක් එය ඇති ආකාරයටම පෙන්වනු ලැබේ.
- `.svg.tpl` වලින් අවසන් වන ගොනුවක් තේමාවේ වර්ණවලින් අඳිනු ලැබේ: වර්ණයක් යන තැන `{{ icon_main }}`, `{{ icon_mark }}`, `{{ icon_paper }}`, `{{ icon_body }}`, `{{ icon_edge }}`, `{{ icon_ink }}`, `{{ icon_shadow }}`, `{{ icon_red }}` හෝ `{{ icon_orange }}` ලියන්න.
- ඔබේ කට්ටලය තේරීම්කාරකයේ පෙන්වීමට `preview.png` එකක් එක් කරන්න. එය නොමැති නම්, Omarchy ඔබේ අයිකන වලින් පෙරදසුනක් අඳියි.

`/usr/share/omarchy/icons/papercraft/` හි ඇති පෙරනිමි කට්ටලය ආරම්භ කිරීමට හොඳ තැනකි. පෙරනිමි කට්ටලයේ තනි අයිකනයක් වෙනස් කිරීමට, ඔබේ අනුවාදය `~/.config/omarchy/icons/papercraft/` තුළ තබන්න.

### ඇරඹීම සහ පිවිසීම

පරිගණකය ආරම්භ වන විට ඔබේ drive මුරපදය අසන තිරය, සහ පිවිසුම් තිරය ද, තේමාව අනුගමනය කරයි. ඔබ තේමා මාරු කරන සෑම අවස්ථාවකම, ඒවා එහි පසුබිම, පෙළ, accent, සහ රතු වර්ණ ලබා ගන්නා බැවින්, තෝරාගැනීමට වෙනම unlock සැලසුමක් නැත. Apple Silicon Macs මත, තේමාව කුමක් වුවත් drive මුරපද තිරය Omarchy හි පෙරනිමි පෙනුමම රඳවා ගනී.

![තේමා තුනක drive මුරපද තිරය, එක් එක් තිරයේ එම තේමාවේ වර්ණවලින් Omarchy ලාංඡනය සහ මුරපද ක්ෂේත්‍රය ඇත](images/themes-login.webp)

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
