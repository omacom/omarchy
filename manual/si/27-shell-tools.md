# Shell මෙවලම්

සාමාන්‍ය Linux මෙවලම්වලට අමතරව, Omarchy සමඟ terminal එකේ ඔබ type කරන command line එක වන shell එක සඳහා වැඩිදියුණු කළ මෙවලම් රැසක් ද ලැබේ. මෙන්න ප්‍රධාන ඒවා.

| මෙවලම | එය කරන දේ |
| --- | --- |
| `ff` (fzf) | ගොනු fuzzy ලෙස සොයන්න |
| `cd` (Zoxide) | ඔබ කලින් ගොස් ඇති directories වෙත පනින්න |
| `rg` (ripgrep) | ගොනු වල අන්තර්ගතය සොයන්න |
| `ls` (eza) | directories ලැයිස්තුගත කරන්න |
| `fd` | නම අනුව ගොනු සොයන්න |
| `bat` | syntax highlighting සමඟ ගොනුවක් පෙන්වන්න |
| `tldr` | ඕනෑම command එකක් සඳහා කෙටි උදාහරණ |
| `yt-dlp` | වීඩියෝ බාගත කරන්න |
| `try` | programming අත්හදා බැලීම් පිළිවෙළට තබා ගන්න |

## fzf

[fzf](https://junegunn.github.io/fzf/) මඟින් `ff` alias එක හරහා ගොනු fuzzy ලෙස සෙවීමේ හැකියාව ඔබට ලැබේ. ඕනෑම directory එකකට ගොස්, `ff` type කරන්න, එවිට දකුණු පසින් ඔබ පටු කරමින් යන ගොනු වල preview එකක් දකිමින්, එම ගොනු ගස තුළ ඇති ඕනෑම ගොනුවකට fuzzy ලෙස සොයාගෙන යා හැකිය.

ඔබේ command ඉතිහාසය තුළ fuzzy ලෙස සෙවීමට fzf භාවිතා කිරීමට ඔබට `Ctrl + R` භාවිතා කළ හැකිය.

Neovim හි ද `Space Space` මත එවැනිම fuzzy file finder එකක් built in ඇත.

සම්පූර්ණ manual එක `man fzf` හරහා සොයාගත හැකිය.

## Zoxide

[Zoxide](https://github.com/ajeetdsouza/zoxide) යනු cd වෙනුවට භාවිතා කළ හැකි ආදේශයකි. එය ඔබ ගොස් ඇති directories මතක තබා ගනී, එබැවින් ඊළඟ වතාවේ ඔබට වඩාත් පහසුවෙන් ඒවා වෙත පැන යා හැකිය. ඔබ වරක් `cd ~/.config/omarchy` කළා යැයි සිතන්න. ඊළඟ වතාවේ, ඔබට `cd omarchy` (හෝ `cd oma` පමණක් වුවද) කළ හැකි අතර, Zoxide ඔබව කෙළින්ම එතැනට ගෙන යනු ඇත.

සම්පූර්ණ manual එක `man zoxide` හරහා සොයාගත හැකිය.

## ripgrep

[ripgrep](https://github.com/BurntSushi/ripgrep) විසින් `rg <pattern> <path>` භාවිතා කරමින් ගොනු වල අන්තර්ගතය සොයනු ලැබේ, app directory එක තුළ `Controller` පිළිබඳ සියලු සඳහන් සොයා ගැනීමට `rg Controller app/` යෙදීම වැනිය.

ඔබ `Space S G` type කරන විට Neovim විසින් ද මෙම මෙවලම භාවිතා කරනු ලැබේ.

සම්පූර්ණ manual එක `man rg` හරහා සොයාගත හැකිය.

## eza

[eza](https://eza.rocks/) යනු ls වෙනුවට භාවිතා කළ හැකි ආදේශයකි. එය ඔබට වැඩි තොරතුරු, වර්ණ සහ icons සමඟ directory ලැයිස්තු ලබා දෙයි. පෙරනිමියෙන්, eza යනු ls ලෙස alias කර ඇත. මට්ටම් දෙකක් ගැඹුරට කැදලි වූ ලැයිස්තුවක් ලබා ගැනීමට ඔබට `lt` ද භාවිතා කළ හැකිය. `lsa` මඟින් සැඟවුණු ගොනු ද ඇතුළත් ලැයිස්තුවක් ඔබට ලැබේ. තවද `lta` මඟින් සැඟවුණු ගොනු සහිත කැදලි වූ ලැයිස්තුවක් ලැබේ.

සම්පූර්ණ manual එක `man eza` හරහා සොයාගත හැකිය.

## fd

[fd](https://github.com/sharkdp/fd) යනු `find` වෙනුවට භාවිතා කළ හැකි, වඩාත් පහසුවෙන් භාවිතා කළ හැකි ආදේශයකි. වත්මන් ගස තුළ `person.rb` නම් ගොනුවක් සොයා ගැනීමට `fd person.rb` භාවිතා කරන්න. `fd person.rb /` මඟින් මුළු file system එකම සොයනු ඇත. `fd person.rb / -H` මඟින් සැඟවුණු directories ද ඇතුළත්ව මුළු file system එකම සොයනු ඇත.

සම්පූර්ණ manual එක `man fd` හරහා සොයාගත හැකිය.

## bat

[bat](https://github.com/sharkdp/bat) යනු syntax highlighting, line numbers සහ paging සහිත `cat` ය. `bat somefile.rb` ධාවනය කරන්න, එවිට ආපසු යාම අපහසු වන්නේ ඇයි දැයි ඔබට වැටහෙනු ඇත. එය වෙනත් තැන් වල ද නිහඬවම ඔබට වැඩ කර දෙමින් සිටියි: ඔබේ man pages (ඔබ `man` සමඟ විවෘත කරන manuals) වර්ණවත් කරන්නේ එය වන අතර, `ff` හි previews render කරන්නේ ද එයයි.

සම්පූර්ණ manual එක `man bat` හරහා සොයාගත හැකිය.

## tldr

[tldr](https://tldr.sh/) යනු තනි උදාහරණයක්වත් පෙන්වීමට පෙර තිර තුනක ඉතිහාසයකින් ආරම්භ වන man pages සඳහා ඇති ප්‍රතිකාරයයි. `tldr tar` මඟින් ඔබට ඇත්තටම අවශ්‍ය වූ භාවිතා කිරීම් අතළොස්ස ඔබට ලැබේ.

## yt-dlp

[yt-dlp](https://github.com/yt-dlp/yt-dlp) විසින් YouTube සහ තවත් සිය ගණනක් වෙබ් අඩවි වලින් වීඩියෝ බාගත කරනු ලැබේ. `yt-dlp <url>` මඟින් ලබා ගත හැකි හොඳම ගුණාත්මකභාවය වත්මන් directory එකට ලබා ගනියි.

සම්පූර්ණ manual එක `man yt-dlp` හරහා සොයාගත හැකිය.

## try

[try](https://github.com/tobi/try) මඟින් දිනය මුද්‍රා තැබූ directories සමඟ programming අත්හදා බැලීම් කළමනාකරණය කිරීම පහසු කරයි. සියලුම අත්හදා බැලීම් `~/Work/tries` හි පවතින අතර ඔබට `try` හරහා ඒවාට ප්‍රවේශ විය හැකිය.

## Project bin directories

Omarchy විසින් project එකක `bin/` directory එකක් `PATH` වෙත ස්වයංක්‍රීයව එක් නොකරයි. `bin/rails` හෝ `./bin/dev` වැනි පැහැදිලි සාපේක්ෂ path එකක් සමඟ විශ්වාසදායක project-local මෙවලම් ධාවනය කරන්න.
