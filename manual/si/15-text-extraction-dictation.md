# පෙළ උපුටා ගැනීම සහ කටහඬින් ලිවීම

ටයිප් නොකර පෙළ ලබා ගැනීමට ක්‍රම දෙකක්: තිරයේ ඇති ඕනෑම දෙයකින් එය උපුටා ගැනීම, නැතහොත් කතා කිරීම.

### පෙළ උපුටා ගැනීම

පෙළ උපුටා ගැනීම සඳහා තිරයේ කලාපයක් තෝරා ගැනීමට `Super + Ctrl + Print Screen` ඔබන්න. විවෘත මූලාශ්‍ර OCR (text recognition) එන්ජිමක් වන Tesseract, ඉන්පසු එම තේරීම ඉක්මනින් පෙළ බවට පරිවර්තනය කර clipboard එකට දමනු ඇත. ඉන්පසු ඇලවීමට ඔබ කළ යුත්තේ `Super + V` එබීම පමණි. එය ඉතිරි [capture tools](14-screenshots-recording.md) සමඟ Omarchy මෙනුවේ _Trigger > Capture_ යටතේ ද ඇත.

මෙය image footers වලින් ලිපින හෝ website පුවත් ශීර්ෂයන් තුළ අන්තර්ගත දුරකථන අංක ලබා ගැනීමට ඉතා ප්‍රයෝජනවත් වේ.

![තෝරා ගැනීමෙන් ලැබුණු පෙළ clipboard එකට පිටපත් කළ බව තහවුරු කරන දැනුම්දීමක්](images/text-extraction.webp)

### කටහඬින් ලිවීම

`Right Alt` ඔබාගෙන කතා කරන්න, ඔබ අතහැරිය විට කටහඬින් ලියූ පෙළ නාභිගත කළ ආදාන ප්‍රදේශයේ දිස් වේ. නැතහොත් ලිවීම ආරම්භ කිරීමට `Alt + Space` ඔබා නැවත නතර කිරීමට නැවත ඔබන්න.

සහාය දක්වන dictation backends (පිටපත් කිරීම සිදු කරන වැඩසටහන්) තුනක් ඇත, එකම hotkeys සෑම එකක් සමඟම ක්‍රියා කරයි. Omarchy මෙනුවේ _Setup > Defaults > Dictation_ හරහා එකක් තෝරන්න. Backend එකක් තෝරා ගැනීමෙන් අවශ්‍ය නම් එය ස්ථාපනය කර dictation සඳහා එය පෙරනිමිය බවට පත් කරයි.

| Backend | එය ක්‍රියා කරන ආකාරය | සැකසුම් |
| --- | --- | --- |
| [Superwhisper](https://superwhisper.com/) | නැවුම් ස්ථාපනයන්හි පෙරනිමිය, offline model බාගත කිරීම් නොමැතිව cloud සැකසුම් භාවිතා කරයි | cloud හෝ local සැකසුම් තෝරා ගත හැකි එහිම සැකසුම් කවුළුව. එය `omarchy update` මගින් යාවත්කාලීනව තබා ගනී |
| [Voxtype](https://voxtype.io/) | ඔබේ යන්ත්‍රයේ ක්‍රියාත්මක වේ. 150MB ක් ගන්නා මූලික ඉංග්‍රීසි model එකක් පූරණය කරයි | `voxtype setup model` සමඟ model එක වෙනස් කරන්න, සහ අනෙකුත් සැකසුම් `~/.config/voxtype/config.toml` තුළ |
| [Hex](https://anoma.ly/hex/) | ඔබේ යන්ත්‍රයේ ක්‍රියාත්මක වේ. සැකසුම අතරතුර එහි කථන model එක බාගත කර `hex.service` user service එක ලෙස ක්‍රියාත්මක වේ | model එක සහ අනෙකුත් සැකසුම් වෙනස් කිරීමට ඉහළ තීරුවේ tray අයිකනයෙන් එහි කවුළුව විවෘත කරන්න, නැතහොත් `hex` ධාවනය කරන්න |

තෝරාගෙන ඇත්තේ කුමක්දැයි බැලීමට `omarchy default dictation` ධාවනය කරන්න.

යතුරු පිළිබඳ දැනගත යුතු කරුණු කිහිපයක්:

- තවත් modifier එකක් සමඟ එකට භාවිතා කරන විට ද `Right Alt` dictation ආරම්භ කරයි, එබැවින් Alt අවශ්‍ය hotkeys සඳහා `Left Alt` භාවිතා කරන්න.
- `Right Alt` යනු AltGr වන keyboard layouts වල, එවැනි layout එකක් ඔබ මාරු වන එකක් වන විට ද ඇතුළුව, ලිවීමට මොහොතක් එය තනිවම ඔබාගෙන සිටින්න. තවත් යතුරක් සමඟ එකට එබූ AltGr තවමත් එහි අක්ෂරය ටයිප් කරයි.
- Superwhisper තෝරා ගැනීමෙන් එහිම hold hotkey එක අක්‍රිය කර එහිම toggle එක `Ctrl + Alt + Space` ලෙස සකසයි, එය Omarchy හි recording යතුරුවලින් වෙන්ව තබා ගනී. Superwhisper සඳහා එහිම recording hotkey එකක්වත් අවශ්‍ය වන අතර, එහි cancellation hotkey එක ලබා ගත හැකිව පවතී. `~/.config/hypr/` තුළ Superwhisper වින්‍යාසයක් අවශ්‍ය නොවේ.
- `Alt + Space` පෙරනිමිය වීමට පෙර ඔබ dictation සකසා ඇත්නම්, push-to-talk සඳහා ඔබට තවමත් `F9` හෝ dictation toggle කිරීමට `Super + Ctrl + X` තිබිය හැක. agents panel එක ද `Super + Ctrl + X` භාවිතා කරයි. එම යතුරු apps සහ panel එක සඳහා නිදහස් කිරීමට, _Setup > Keyboard > Keybindings_ යටතේ ඇති ඕනෑම පැරණි dictation bindings ඉවත් කරන්න.

ඔබේම hotkeys සහ scripts සඳහා, `omarchy dictation start`, `omarchy dictation stop`, සහ `omarchy dictation toggle` භාවිතා කරන්න. තෝරාගත් backend එක recording සහ transcription එක හසුරුවයි.

### තවත් backend එකක් එකතු කිරීම

Omarchy වෙනස් නොකර අමතර backends ඒකාබද්ධ විය හැක:

- `PATH` මත `start`, `stop`, සහ `toggle` පිළිගන්නා සහ වහාම ආපසු එන, අසාර්ථක වූ විට nonzero status එකක් දෙන `omarchy-dictation-<backend>` නමැති executable එකක් සපයන්න. provider එක idle හෝ ලබා ගත නොහැකි විට `stop` සාර්ථක විය යුතුය.
- සැකසුම සඳහා `omarchy-install-dictation-<backend>` සපයන්න; `omarchy default dictation <backend>` එය දියත් කරයි. එය provider එක වින්‍යාස කර සාර්ථක සැකසුමෙන් පසු `omarchy-dictation-use <backend>` අමතයි, එය පෙර backend එක නවතා තේරීම සුරකියි.
- Backend නාමයන් කුඩා අකුරු, ඉලක්කම්, සහ හයිෆන භාවිතා කරයි.
- එම selector එක ඇමතීමට Omarchy menu extension එකක් හරහා Defaults මෙනු ප්‍රවේශයක් එකතු කරන්න.
- විකල්ප desktop ඒකාබද්ධතාව `${XDG_CONFIG_HOME:-$HOME/.config}/<backend>/shortcuts.lua` තුළ තිබිය හැක.
