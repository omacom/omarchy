# Shell ශ්‍රිත

Omarchy සමඟ shell ශ්‍රිත කට්ටලයක් ලැබේ: පොදු කාර්යයන් සරල කරන සහ සංකීර්ණ පරාමිති ඇමතුම් එකට ගොනු කරන, ඔබ terminal එකේ type කරන කෙටි විධානයි.

## සම්පීඩනය

- `compress [file/dir]`: ගොනුවෙන්/නාමාවලියෙන් tar.gz සංරක්ෂිතයක් සාදයි.
- `decompress [file.tar.gz]`: tar.gz ගොනුවක් විස්තාරණය කරයි.

## ධාවක

- `iso2sd [image.iso]`: යොමු කළ iso ගොනුව භාවිතා කර ධාවකය අන්තර්ක්‍රියාකාරීව තෝරා ගනිමින් SD card එකක boot කළ හැකි ධාවකයක් සාදයි.
- `format-drive [device] [name]`: සම්පූර්ණ තැටියක්ම තනි exFAT කොටසකින් format කරයි (එය Windows සහ macOS වලත් වැඩ කරයි). ලබා ගත හැකි ධාවක බැලීමට එය තර්ක නොමැතිව ධාවනය කරන්න. ප්‍රවේශම් වන්න!

## සංවර්ධන පිරිසැලසුම්

Tmux සඳහා ක්ෂණික බහු-pane සංවර්ධන පිරිසැලසුම්. සෑම එකක්ම පෙනෙන්නේ කෙසේදැයි බැලීමට [Tmux පිරිසැලසුම් ශ්‍රිත](25-terminal.md#tmux-layout-functions) බලන්න.

- `tdl [ai]`: ඔබේ editor එක, AI agent කෙනෙක් සහ terminal එකක් සහිත Tmux Dev Layout එකක් සාදයි. opencode සඳහා `tdl c` හෝ Claude Code සඳහා `tdl cx` වැනි agent අනුනාම භාවිතා කරන්න, නැතහොත් දෙදෙනාම ධාවනය කිරීමට `tdl c cx` වැනි දෙවන agent කෙනෙක් ලබා දෙන්න. වම් pane එකේ එය ලබා ගැනීමට _Setup > Defaults > Editor_ යටතේ Neovim වැනි terminal editor එකක් සකසන්න; Plain එහිම window එකක විවෘත වේ.
- `tds`: Neovim, diff නැරඹීම (`hunk diff --watch` හරහා), terminal එක සහ opencode සහිත Tmux Dev Square එකක් සාදයි. මුලින්ම _Install > CLI_ වෙතින් Hunk සහ _Install > AI > CLI_ වෙතින් OpenCode install කරන්න.
- `tdlm [ai]`: වත්මන් නාමාවලියේ සෑම උපනාමාවලියක් සඳහාම `tdl` window එකක් සාදයි.
- `tsl [count] [command]`: grid එකක tile කර ඇති panes සමූහයක් සාදයි, සියල්ලම එකම විධානය ධාවනය කරයි (AI agents සඳහා විශිෂ්ටයි).

එම පිරිසැලසුම්ම [Herdr](29-tuis.md#herdr) සඳහා `hdl`, `hds`, `hdlm` සහ `hsl` ලෙස ලබා ගත හැකිය.

## Git worktrees

Worktree එකක් යනු එකම repository එකේ එහිම නාමාවලියේ ඇති දෙවන checkout එකකි, එවිට ඔබට එකවර ශාඛා දෙකක වැඩ කළ හැකිය.

- `ga [branch]`: වත්මන් repository එක අසල නව worktree එකක් සහ ශාඛාවක් සාදා එය තුළට පනියි.
- `gd`: වත්මන් worktree එක සහ එහි ශාඛාව ඉවත් කරයි (මුලින්ම තහවුරු කිරීම අසයි).

## Rsync නිරීක්ෂක

- `rsw [source] [destination]`: යමක් වෙනස් වන සෑම විටම source එකේ සිට destination එක වෙත rsync කරන පසුබිම් නිරීක්ෂකයෙක් ආරම්භ කරයි. destination එක `rsw ~/Work/app nyc-dev:Work/app` වැනි remote host එකක් විය හැකිය.
- `lsw`: සක්‍රිය නිරීක්ෂකයන් සියල්ල ලැයිස්තුගත කරයි.
- `dsw`: සක්‍රිය නිරීක්ෂකයන් සියල්ල නවත්වයි.

## SSH port forwarding

Remote box එකකට එරෙහිව localhost secure-context වරප්‍රසාද සහිතව web සංවර්ධනය කිරීමට ඉතා සුදුසුයි.

- `fip`: SSH හරහා remote host එකකින් port එකක් හෝ කිහිපයක් localhost වෙත forward කරයි.
- `dip`: forward කළ port එකක් හෝ කිහිපයක් විසන්ධි කරයි.
- `lip`: සක්‍රිය SSH port forwards සියල්ල ලැයිස්තුගත කරයි.

ඔබ `nyc-dev` ලෙස ප්‍රවේශ විය හැකි machine එකක port `3000` මත dev server එකක් ආරම්භ කළා යැයි සිතන්න, එවිට ඔබට ඒ port එක forward කිරීමට `fip nyc-dev 3000` ධාවනය කළ හැකිය, එවිට `localhost:3000` ඇත්ත වශයෙන්ම `nyc-dev:3000` වෙත ළඟා වේ, නමුත් web sockets හෝ ඒ වැනි දේ පරීක්ෂා කිරීමට අවශ්‍ය secure context එක ස්ථාපිත කිරීමට SSL certificates අවශ්‍යතාවකින් තොරව.

## SSH නැවත සම්බන්ධ වීම

`ssh` එකම, remote Tmux, Herdr හෝ editor එකක් එය claim කර තිබියදී connection එකක් මිය ගියහොත් terminal එක පිරිසිදු කරන, ඉන්පසු අන්තර්ක්‍රියාකාරී session එකක් වැටුණු විට ස්වයංක්‍රීයව නැවත සම්බන්ධ වන function එකකින් wrap කර ඇත (`Ctrl + C` retry loop එක නවත්වයි).
