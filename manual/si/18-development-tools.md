# සංවර්ධන මෙවලම්

## විකල්ප සංස්කාරක

නව ස්ථාපනවලදී Omarchy සමඟ පෙරනිමි සංස්කාරකය ලෙස Plain ඇතුළත් වන අතර [Neovim](https://neovim.io/) පූර්ව-ස්ථාපිතව ඇත, නමුත් ඔබට තරමක් වඩා ප්‍රධාන ධාරාවේ සහ හුරුපුරුදු යමක් අවශ්‍ය නම්, ඔබට Omarchy Menu එක (`Super + Space`) ධාවනය කර _ස්ථාපනය > සංස්කාරකය_ යටතේ ඇති විකල්ප දැක ගත හැකිය. එහි VSCode, Cursor, Zed, Sublime Text, Helix, Vim, සහ Emacs ලැයිස්තුගත කර ඇත. ඔබ සොයන දේ ඔබට සොයාගත නොහැකි නම්, _ස්ථාපනය > පැකේජය_ පරීක්ෂා කරන්න, එය Arch පැකේජයක නැද්දැයි බලන්න (එසේ නැත්නම්, AUR එක පරීක්ෂා කිරීමට _ස්ථාපනය > AUR_ උත්සාහ කරන්න).

මුල් `vi` සංස්කාරකය ද සූදානම්වම ලබා ගත හැකිය. terminal එකේ ගොනුවක් සංස්කරණය කිරීමට `vi filename` ධාවනය කරන්න.

`VSCode`, `Cursor`, `VSCodium`, සහ `Helix` සඳහා තේමා ගැලපීම ලබා දේ.

`Setup > Defaults > Editor` යටතේ ඔබට පද්ධතිය පුරා පෙරනිමි සංස්කාරකය සැකසිය හැකිය.

## පරිසරය

Omarchy Menu එකේ (`Super + Space`) _ස්ථාපනය > සංවර්ධනය_ කොටස හරහා සංවර්ධන පරිසර රාශියක්ම සැකසීමට Omarchy සහාය දක්වයි. ඇත්ත වශයෙන්ම ඔබට _Ruby on Rails_ සොයාගත හැකි වනු ඇත, නමුත් JavaScript සඳහා වන ප්‍රධාන runtimes තුනම (Node.js, Bun, Deno) මෙන්ම Laravel සහ Symfony වැනි ජනප්‍රිය PHP frameworks ද ඇත. ඔහ්, Go, Rust, Python, Java, Elixir (Phoenix සමඟ), .NET, OCaml, Zig, Clojure, සහ Scala ද ඇත. එය ඉතා පුළුල් තේරීමක්!

මෙම පරිසරවලින් බහුතරයක් කළමනාකරණය කරනු ලබන්නේ [Mise](https://mise.jdx.dev/) විසිනි. එය එකම යන්ත්‍රයේ ක්‍රමලේඛන භාෂාවක බහු අනුවාද ස්ථාපනය කර ධාවනය කිරීමට ඔබට ඉඩ දෙන මෙවලමකි. එය Ruby සඳහා rbenv හෝ rvm මෙන් හෝ Python සඳහා virtualenv මෙන් වේ, නමුත් එය විවිධ පරිසර රාශියක් සඳහා ක්‍රියා කරයි.

උදාහරණයක් ලෙස Ruby ස්ථාපනය කිරීමට, ඔබ `mise use -g ruby` ධාවනය කරනු ඇත, එය Ruby ස්ථාපනය කර එය ගෝලීය පෙරනිමිය ලෙසද සකසනු ඇත. නැතහොත්, ඔබේ ව්‍යාපෘතියේ .ruby-version ගොනුවක් තිබේ නම්, එම ව්‍යාපෘතියේ root එකේ `mise i` ධාවනය කිරීම පමණක් ප්‍රමාණවත්ය.

## පූර්ව-ස්ථාපිත CLI මෙවලම්

`uv`, Node.js, සහ `playwright-cli` (ස්ථාපිත Chrome භාවිතා කරමින් agents ලට browser එකක් ධාවනය කිරීමට) පැකේජ ලෙස ස්ථාපිතව එන අතර, `omarchy update` ඒවා පද්ධතියේ ඉතිරි කොටස් සමඟ යාවත්කාලීනව තබයි. [Hunk](https://github.com/modem-dev/hunk) සහ GitHub, Basecamp, Cloudflare සහ HEY CLIs _ස්ථාපනය > CLI_ යටතේ එක තේරීමක් එපිටින් ඇති අතර, [කේතන agents](17-ai.md) _ස්ථාපනය > AI > CLI_ යටතේ ඇත.

mise කළමනාකරණය කරන්නේ ඔබ _ස්ථාපනය > සංවර්ධනය_ වෙතින් සැකසූ runtimes පමණි; Omarchy තනිවම එය හරහා කිසිවක් ස්ථාපනය නොකරයි. ඒවා Omarchy හි ඉතිරි කොටස් සමඟ යාවත්කාලීන කිරීමට `omarchy update` ධාවනය කරන්න; `mup` අනුනාමය mise මඟින් කළමනාකරණය වන මෙවලම් පමණක් යාවත්කාලීන කරයි. ඔබේම වින්‍යාසයට තවත් මෙවලමක් එක් කිරීමට, `mise use -g <tool>` භාවිතා කරන්න.

## Docker

[Docker](https://www.docker.com/) ගැන හැඳින්වීමක් අවශ්‍ය වන්නේම නැති තරම්ය. එය හුදකලා containers ධාවනය කිරීමට ඔබට ඉඩ දෙන අතර, Docker ම සහ [Docker Compose](https://docs.docker.com/compose/) ඇතුළුව එය හොඳින් ධාවනය කිරීමට අවශ්‍ය සියල්ල Omarchy ස්ථාපනය කරයි.

පෙරනිමියෙන් ඔබේ පරිශීලකයා `docker` group එකේ *නැත*. එම group එක ඵලදායී ලෙස මුරපද රහිත root එකකි — එහි ඇති ඕනෑම දෙයකට `docker run -v /:/host` ධාවනය කර යන්ත්‍රය අත්පත් කර ගත හැකිය — එබැවින් ඔබ ලෙස ධාවනය වන එකම එක අයාලේ යන script එකක් හෝ dependency එකක් වුවද එසේ නොමැති නම් root වෙතින් ඇත්තේ විධාන එකක් දුරින් පමණි. එබැවින් command line එකේ ඔබ Docker ධාවනය කරන්නේ `sudo` සමඟිනි (`sudo docker ps`, `sudo docker compose up`), සහ daemon එක සමඟ කතා කරන චිත්‍රක මෙවලම් — Windows VM එක — අවශ්‍ය විට අවසරය ඉල්ලා සිටියි. ඔබට group රහිත සැකසුමේ පහසුව නැවත අවශ්‍ය නම් සහ එහි හුවමාරුව තේරුම් ගන්නේ නම්, එය **සැකසීම > ආරක්ෂාව > Sudoless Docker** වෙතින් සක්‍රීය කරන්න (හෝ `omarchy-setup-security-sudoless-docker` ධාවනය කරන්න), එය අනතුරු ඇඟවීමකින් පසු ඔබව `docker` group එකට එක් කරයි; එවිට සරල `docker` සහ `d` අනුනාමය `sudo` නොමැතිව නැවත ක්‍රියා කරයි.

Omarchy menu එකේ _ස්ථාපනය > සංවර්ධනය > Docker DB_ භාවිතා කර ඔබට දේශීය සංවර්ධනය සඳහා පොදු databases Docker තුළ සැකසිය හැකිය.

## GitHub CLI

[GitHub CLI](https://cli.github.com/) යනු terminal එකෙන් repositories, issues, සහ pull requests සමඟ වැඩ කිරීමට ඇති `gh` ය. ඔබ එහි GitHub වෙත පුරනය වීමට තෝරා ගන්නා විට _සැකසීම > Git_ එය ස්ථාපනය කරයි: එය ඔබේ පරිගණකයේ නම සහ නිවැරදි scopes පුරවා GitHub හි නව token පිටුව විවෘත කරයි, එබැවින් ඔබට token එක ජනනය කර එය නැවත අලවීම පමණක් ප්‍රමාණවත්ය. නැතහොත් එය තනිවම _ස්ථාපනය > CLI > GitHub_ වෙතින් ස්ථාපනය කරන්න. එවිට `gh repo clone org/repo` repository එකක් clone කරයි; එහි විධාන ගවේෂණය කිරීමට `gh --help` ධාවනය කරන්න.

Git සමඟ වැඩ කිරීම සඳහා [Lazygit](https://github.com/jesseduffield/lazygit) පූර්ව-ස්ථාපිතව ඇත.
