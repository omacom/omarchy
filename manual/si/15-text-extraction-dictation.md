# පෙළ උපුටා ගැනීම සහ කටහඬින් ලිවීම

යතුරුලියනය නොකරම පෙළ ලබා ගැනීමට ක්‍රම දෙකක් තිබේ: තිරය මත ඇති ඕනෑම දෙයකින් එය උපුටා ගන්න, නැතහොත් එය කතා කර කියන්න.

### පෙළ උපුටා ගැනීම

පෙළ උපුටා ගැනීම සඳහා තිරය මත ප්‍රදේශයක් තෝරා ගැනීමට `Super + Ctrl + Print Screen` ඔබන්න. විවෘත මූලාශ්‍ර OCR (text recognition) එන්ජිමක් වන Tesseract පසුව එම තේරීම වේගයෙන් පෙළ බවට පරිවර්තනය කර clipboard එකෙහි තබනු ඇත. ඉන්පසු ඔබ කළ යුත්තේ එය ඇලවීමට `Super + V` එබීම පමණි. එය Omarchy මෙනුවේ _අරඹන්න > ග්‍රහණය_ යටතේ, අනෙකුත් [ග්‍රහණ මෙවලම්](14-screenshots-recording.md) සමඟම ද තිබේ.

රූපවල පාද සටහන්වල ඇති ලිපින හෝ වෙබ් අඩවි ශීර්ෂවල අන්තර්ගත දුරකථන අංක ග්‍රහණය කර ගැනීමට මෙය ඉතා ප්‍රයෝජනවත් වේ.

![තේරීමේ පෙළ clipboard එකට පිටපත් කළ බව තහවුරු කරන දැනුම්දීමක්](images/text-extraction.webp)

### කටහඬින් ලිවීම

`Right Alt` එබුවාගෙන කතා කරන්න, ඔබ එය අත්හැරිය විට කී පෙළ අවධානය යොමු වී ඇති ආදාන ප්‍රදේශයේ දිස් වේ. නැතහොත් ලිවීම ආරම්භ කිරීමට `Alt + Space` ඔබන්න, නැවැත්වීමට නැවතත් එය ඔබන්න.

dictation backend හතරක් (ලියවීම සිදු කරන වැඩසටහන්) සඳහා සහාය දක්වයි, සහ එකම hotkey සෑම එකක් සමඟම ක්‍රියා කරයි. Omarchy මෙනුවේ _සැකසීම > පෙරනිමි > කටහඬින් ලිවීම_ හරහා එකක් තෝරන්න. backend එකක් තේරීමෙන් අවශ්‍ය නම් එය ස්ථාපනය කර dictation සඳහා එය පෙරනිමිය බවට පත් කරයි.

| Backend | එය ක්‍රියා කරන ආකාරය | සැකසීම් |
| --- | --- | --- |
| [Superwhisper](https://superwhisper.com/) | නැවුම් ස්ථාපනවල පෙරනිමිය, offline model බාගැනීම් නොමැතිව cloud සැකසුම් භාවිතා කරයි | cloud හෝ local සැකසුම් තෝරන එහිම සැකසීම් කවුළුව. එය `omarchy update` මඟින් යාවත්කාලීනව තබා ගනී |
| [Omarchy](https://github.com/omacom/omarchy-dictation) | ගිණුමක් හෝ background service එකක් නොමැතිව සම්පූර්ණයෙන්ම ඔබේ යන්ත්‍රයේම ක්‍රියාත්මක වේ. 430MB බාගැනීමක්, ඊට අමතරව Intel Panther Lake මත එය NPU එකේ ක්‍රියාත්මක වන බැවින් එහිදී තවත් 440MB පමණ වේ. "අම්" ශබ්ද සහ මැදිහත් වූ ආරම්භයන් ද ඉවත් කරයි | සැකසීමට කිසිවක් නැත. එය අසමින් සිටින අතරතුර, සංගීතය සහ වීඩියෝ විරාම වේ, ඉහළ තීරුවේ microphone නිරූපකයක් පෙන්වයි සහ කවුළුවේ පතුල දිගේ ඔබේ හඬ අනුව දිලිසීමක් ගමන් කරයි |
| [Voxtype](https://voxtype.io/) | ඔබේ යන්ත්‍රයේ ක්‍රියාත්මක වේ. 150MB ක් ගන්නා මූලික English model එකක් පූරණය කරයි | `voxtype setup model` සමඟ model එක වෙනස් කරන්න, සහ අනෙකුත් සැකසීම් `~/.config/voxtype/config.toml` තුළ වෙනස් කරන්න |
| [Hex](https://anoma.ly/hex/) | ඔබේ යන්ත්‍රයේ ක්‍රියාත්මක වේ. සැකසීමේදී එහි speech model එක බාගන්නා අතර `hex.service` user service එක ලෙස ක්‍රියාත්මක වේ | model එක සහ අනෙකුත් සැකසීම් වෙනස් කිරීමට ඉහළ තීරුවේ tray නිරූපකයෙන් එහි කවුළුව විවෘත කරන්න, නැතහොත් `hex` ධාවනය කරන්න |

ඔබ තෝරාගෙන ඇත්තේ කුමක්දැයි බැලීමට `omarchy default dictation` ධාවනය කරන්න.

යතුරු ගැන දැන ගත යුතු දේ කිහිපයක්:

- තවත් modifier එකක් සමඟ එක්ව භාවිතා කරන විට ද `Right Alt` මඟින් dictation ආරම්භ වේ, එබැවින් Alt අවශ්‍ය hotkey සඳහා `Left Alt` භාවිතා කරන්න.
- `Right Alt` යනු AltGr වන යතුරුපුවරු සැකැස්මවල, ඔබ මාරු වන එවැනි සැකැස්මක් ද ඇතුළුව, dictate කිරීමට එය තනිව මොහොතක් එබුවාගෙන සිටින්න. තවත් යතුරක් සමඟ එක්ව AltGr එබූ විට තවමත් එහි අක්ෂරය ලියැවේ.
- Superwhisper තේරීමෙන් එහිම hold hotkey එක අක්‍රිය කර එහිම toggle එක `Ctrl + Alt + Space` බවට සකසයි, එමඟින් එය Omarchy හි recording යතුරුවලින් වෙන්ව තබා ගනී. Superwhisper සඳහා එහිම recording hotkey එකක්වත් අවශ්‍ය වන අතර, එහි cancellation hotkey එක තවමත් ලබා ගත හැකිය. `~/.config/hypr/` තුළ Superwhisper වින්‍යාසයක් අවශ්‍ය නොවේ.
- `Alt + Space` පෙරනිමිය වීමට පෙර ඔබ dictation සැකසුවේ නම්, push-to-talk සඳහා `F9` හෝ dictation toggle කිරීමට `Super + Ctrl + X` තවමත් ඔබට තිබෙන්නට පුළුවන. agents පැනලය ද `Super + Ctrl + X` භාවිතා කරයි. යෙදුම් සහ පැනලය සඳහා එම යතුරු නිදහස් කිරීමට, _සැකසීම > යතුරුපුවරුව > යතුරු බැඳීම්_ යටතේ ඇති පැරණි dictation බැඳීම් ඉවත් කරන්න.

ඔබේම hotkey සහ script සඳහා, `omarchy dictation start`, `omarchy dictation stop`, සහ `omarchy dictation toggle` භාවිතා කරන්න. තෝරාගත් backend එක recording සහ transcription එක හසුරුවයි.

### තවත් backend එකක් එක් කිරීම

Omarchy වෙනස් නොකරම අමතර backend ඒකාබද්ධ විය හැකිය:

- `start`, `stop`, සහ `toggle` පිළිගන්නා සහ වහාම ආපසු එන, අසාර්ථක වූ විට nonzero තත්ත්වයක් ලබා දෙන, `PATH` මත `omarchy-dictation-<backend>` නමැති executable එකක් සපයන්න. provider එක idle හෝ ලබා ගත නොහැකි විට `stop` සාර්ථක විය යුතුය.
- සැකසීම සඳහා `omarchy-install-dictation-<backend>` සපයන්න; `omarchy default dictation <backend>` එය දියත් කරයි. එය provider එක වින්‍යාස කර සාර්ථක සැකසීමෙන් පසු `omarchy-dictation-use <backend>` අමතයි, එමඟින් පෙර backend එක නවතා තේරීම සුරකියි.
- Backend නම් සඳහා lowercase අකුරු, ඉලක්කම්, සහ හයිෆන භාවිතා වේ.
- එම selector එක ඇමතීමට Omarchy මෙනු දිගුවක් හරහා පෙරනිමි මෙනු ප්‍රවේශයක් එක් කරන්න.
- විකල්ප desktop ඒකාබද්ධතාව `${XDG_CONFIG_HOME:-$HOME/.config}/<backend>/shortcuts.lua` තුළ පැවතිය හැකිය.
