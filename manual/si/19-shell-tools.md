# Shell මෙවලම්

සම්මත Linux මෙවලම්වලට අමතරව, Omarchy වැඩිදියුණු කළ shell මෙවලම් රැසක් ද සමඟින් පැමිණේ. මෙන්න ප්‍රධාන ඒවා.

## fzf

[fzf](https://junegunn.github.io/fzf/) මඟින් `ff` alias එක හරහා ගොනු fuzzy ලෙස සොයා ගැනීම ඔබට ලබා දෙයි. ඕනෑම directory එකකට ගොස්, `ff` ලෙස type කරන්න, එවිට දකුණු පැත්තේ ඔබ සීමා කරමින් සිටින ගොනුවල preview එකක් දකින අතරතුර එම tree එකේ ඕනෑම ගොනුවක් වෙත fuzzy ලෙස සොයා යාමට ඔබට හැකි වනු ඇත.

ඔබේ command history එක හරහා fzf භාවිතයෙන් fuzzy ලෙස සොයා බැලීමට ඔබට `Ctrl + R` භාවිත කළ හැකිය.

Neovim හි එම ආකාරයේම fuzzy file finder එකක් `Space Space` මත built in වී ඇත.

සම්පූර්ණ manual එක `man fzf` හරහා සොයා ගත හැකිය.

## Zoxide

[Zoxide](https://github.com/ajeetdsouza/zoxide) යනු cd වෙනුවට භාවිත කළ හැකි ආදේශකයකි. එය ඔබ සිටි directories මතක තබා ගන්නා බැවින්, ඊළඟ වතාවේ ඒවා වෙත වඩා පහසුවෙන් පැන යාමට ඔබට හැකි වේ. ඔබ එක් වරක් `cd ~/.config/omarchy` කළා යැයි සිතන්න. ඊළඟ වතාවේ, ඔබට `cd omarchy` (හෝ `cd oma` පමණක් වුවද) කළ හැකි අතර, Zoxide ඔබව කෙලින්ම එතැනට ගෙන යනු ඇත.

සම්පූර්ණ manual එක `man zoxide` හරහා සොයා ගත හැකිය.

## ripgrep

[ripgrep](https://github.com/BurntSushi/ripgrep) යනු `rg <pattern> <path>` භාවිතයෙන් ගොනුවල අන්තර්ගතය සොයයි, app directory එකේ `Controller` පිළිබඳ සියලු සඳහන් සොයා ගැනීමට `rg Controller app/` භාවිත කරනවා වැනිය.

ඔබ `Space S G` type කරන විට Neovim විසින් ද මෙම මෙවලම භාවිත කරයි.

සම්පූර්ණ manual එක `man rg` හරහා සොයා ගත හැකිය.

## eza

[eza](https://eza.rocks/) යනු ls වෙනුවට භාවිත කළ හැකි ආදේශකයකි. එය ඔබට වැඩි තොරතුරු, වර්ණ සහ icons සමඟ directory listings ලබා දෙයි. පෙරනිමියෙන්, eza යනු ls ලෙස alias කර ඇත. මට්ටම් දෙකක් ගැඹුරට nesting වූ listing එකක් ලබා ගැනීමට ඔබට `lt` ද භාවිත කළ හැකිය. `lsa` මඟින් hidden files ඇතුළත් listing එකක් ඔබට ලබා දෙයි. තවද `lta` මඟින් hidden files සහිත nested listing එකක් ලබා දෙයි.

සම්පූර්ණ manual එක `man eza` හරහා සොයා ගත හැකිය.

## fd

[fd](https://github.com/sharkdp/fd) යනු `find` වෙනුවට භාවිත කළ හැකි, භාවිතයට වඩා පහසු ආදේශකයකි. වත්මන් tree එක තුළ `person.rb` නමැති ගොනුවක් සොයා ගැනීමට `fd person.rb` භාවිත කරන්න. `fd person.rb /` මඟින් සම්පූර්ණ file system එකම සොයනු ඇත. `fd person.rb / -H` මඟින් hidden directories ද ඇතුළුව සම්පූර්ණ file system එකම සොයයි.

සම්පූර්ණ manual එක `man fd` හරහා සොයා ගත හැකිය.

## bat

[bat](https://github.com/sharkdp/bat) යනු syntax highlighting, line numbers සහ paging සහිත `cat` ය. `bat somefile.rb` ධාවනය කරන්න, එවිට නැවත ආපසු යාම අපහසු වන්නේ ඇයි දැයි ඔබට වැටහෙනු ඇත. එය වෙනත් තැන්වල ද නිහඬවම ඔබ වෙනුවෙන් වැඩ කරයි: එයයි ඔබේ man pages වර්ණ ගන්වන්නේ, සහ `ff` හි previews render කරන්නේ.

සම්පූර්ණ manual එක `man bat` හරහා සොයා ගත හැකිය.

## tldr

[tldr](https://tldr.sh/) යනු තනි උදාහරණයක්වත් පෙන්වීමට පෙර ඉතිහාසය පිළිබඳ තිර තුනකින් ආරම්භ වන man pages සඳහා වන පිළියමයි. `tldr tar` මඟින් ඔබට ඇත්තටම අවශ්‍ය වූ invocations කිහිපය ලබා දෙයි.

## yt-dlp

[yt-dlp](https://github.com/yt-dlp/yt-dlp) මඟින් YouTube සහ තවත් වෙබ් අඩවි සිය ගණනකින් video බාගත කරයි. `yt-dlp <url>` මඟින් ලබා ගත හැකි හොඳම quality එක වත්මන් directory එකට ලබා ගනී.

සම්පූර්ණ manual එක `man yt-dlp` හරහා සොයා ගත හැකිය.

## try

[try](https://github.com/tobi/try) මඟින් date-stamped directories සමඟ programming experiments කළමනාකරණය කිරීම පහසු කරයි. සියලුම experiments `~/Work/tries` තුළ පවතින අතර `try` හරහා ඔබට ඒවාට ප්‍රවේශ විය හැකිය.

Omarchy ව්‍යාපෘතියක `bin/` directory එකක් `PATH` වෙත ස්වයංක්‍රීයව එක් නොකරයි. `bin/rails` හෝ `./bin/dev` වැනි පැහැදිලි relative path එකක් සමඟ විශ්වාසදායක project-local tools ධාවනය කරන්න.
