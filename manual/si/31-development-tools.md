# සංවර්ධන මෙවලම්

Omarchy නිර්මාණය කර ඇත්තේ ක්‍රමලේඛනය සඳහා ය. මෙම පරිච්ඡේදය, දැනටමත් ස්ථාපනය කර ඇති හෝ Omarchy මෙනුවෙන් එක් තේරීමකින් ලබාගත හැකි සංස්කාරක, භාෂා පරිසරයන්, Docker, සහ Git මෙවලම් ආවරණය කරයි.

## විකල්ප සංස්කාරක

නව ස්ථාපනයන්හි පෙරනිමි සංස්කාරකය ලෙස [Plain](20-guis.md#plain) සමඟින් සහ [Neovim](30-neovim.md) කලින් ස්ථාපනය කරමින් Omarchy එන නමුත්, ඔබට තරමක් වඩා ප්‍රධාන ධාරාවේ සහ හුරුපුරුදු යමක් අවශ්‍ය නම්, Omarchy මෙනුව (`Super + Space`) විවෘත කර _Install > Editor_ යටතේ ඇති විකල්ප බලන්න: VSCode, Grok Build (කලින් Cursor), Zed, Sublime Text, Helix, Vim, සහ Emacs.

ඔබ සොයන දේ ඔබට හමු නොවන්නේ නම්, ඒ සඳහා Arch පැකේජයක් ඇත්දැයි බැලීමට _Install > Package_ පරීක්ෂා කරන්න, නැතිනම්, ප්‍රජාව විසින් සාදන ලද පැකේජවල Arch User Repository එක වන AUR පරීක්ෂා කිරීමට _Install > AUR_ උත්සාහ කරන්න. [අනෙකුත් පැකේජ](17-other-packages.md) බලන්න.

මුල් `vi` සංස්කාරකය ද පෙට්ටියෙන් පිටතටම තිබේ. ටර්මිනලය තුළ ගොනුවක් සංස්කරණය කිරීමට `vi filename` ධාවනය කරන්න.

`VSCode`, `Grok Build`, `VSCodium`, සහ `Helix` සඳහා තේමා ගැලපීම පිරිනැමේ.

ඔබට පද්ධතිය පුරා පෙරනිමි සංස්කාරකය _Setup > Defaults > Editor_ යටතේ සැකසිය හැකිය.

## පරිසරය

Omarchy මෙනුවේ (`Super + Space`) _Install > Development_ අංශය හරහා සංවර්ධන පරිසරයන් රාශියක්ම සැකසීමට Omarchy සහාය දක්වයි. ඇත්ත වශයෙන්ම ඔබට _Ruby on Rails_ හමුවනු ඇති නමුත්, JavaScript සඳහා ඇති ප්‍රධාන runtimes තුනම (Node.js, Bun, Deno) ද, Laravel සහ Symfony වැනි ජනප්‍රිය PHP frameworks ද ලැබේ. ආ, තවද Go, Rust, Python, Java, Elixir (Phoenix සමඟ), .NET, OCaml, Zig, Clojure, සහ Scala ද ඇත. එය ඉතා පුළුල් තේරීමකි!

මෙම පරිසරයන්ගෙන් බහුතරය කළමනාකරණය කරනු ලබන්නේ [Mise](https://mise.jdx.dev/) විසිනි. එය එක් යන්ත්‍රයකම ක්‍රමලේඛන භාෂාවක අනුවාද කිහිපයක් ස්ථාපනය කිරීමට සහ ධාවනය කිරීමට ඔබට ඉඩ සලසන මෙවලමකි. එය Ruby සඳහා rbenv හෝ rvm වැනි හෝ Python සඳහා virtualenv වැනි දෙයක් නමුත්, එය විවිධ පරිසරයන් ගණනාවක් සඳහා ක්‍රියා කරයි.

උදාහරණයක් ලෙස Ruby ඔබ විසින්ම ස්ථාපනය කිරීමට, ඔබ `mise use -g ruby` ධාවනය කරනු ඇත, එය Ruby ස්ථාපනය කරන අතරම එය ගෝලීය පෙරනිමිය ලෙස ද සකසනු ඇත. නැතිනම්, ඔබේ ව්‍යාපෘතියේ `.ruby-version` ගොනුවක් තිබේ නම්, එම ව්‍යාපෘතියේ root තුළ `mise i` ධාවනය කළ හැකිය.

Mise කළමනාකරණය කරන්නේ ඔබ _Install > Development_ වෙතින් හෝ `mise use` මඟින් ඔබ විසින්ම සකසන runtimes පමණි; Omarchy තනිවම එය හරහා කිසිවක් ස්ථාපනය නොකරයි. `omarchy update` ඒවා Omarchy හි ඉතිරි කොටස් සමඟ යාවත්කාලීන කරන අතර, `mup` අනුනාමය යාවත්කාලීන කරන්නේ Mise මඟින් කළමනාකරණය කරන මෙවලම් පමණි.

## කලින් ස්ථාපිත CLI මෙවලම්

`uv`, Node.js, සහ `playwright-cli` (ස්ථාපිත Chrome භාවිතා කරමින් agents ලට browser එකක් මෙහෙයවීමට) පැකේජ ලෙස ස්ථාපනය වී එන අතර, `omarchy update` ඒවා පද්ධතියේ ඉතිරි කොටස් සමඟම යාවත්කාලීනව තබා ගනී. [Hunk](https://github.com/modem-dev/hunk) සහ GitHub, Basecamp, Cloudflare සහ HEY CLIs _Install > CLI_ යටතේ එක් තේරීමකින් ලබාගත හැකි අතර, [coding agents](32-ai.md) _Install > AI > CLI_ යටතේ ලබාගත හැකිය.

## Docker

[Docker](https://www.docker.com/) ගැන හැඳින්වීමක් අවශ්‍යම නැති තරම් ය. එය හුදකලා containers ධාවනය කිරීමට ඔබට ඉඩ සලසන අතර, Docker ම සහ [Docker Compose](https://docs.docker.com/compose/) ඇතුළුව එය හොඳින් ධාවනය කිරීමට අවශ්‍ය සියල්ල Omarchy ස්ථාපනය කරයි.

විධාන පේළියේදී ඔබ Docker ධාවනය කරන්නේ `sudo` සමඟිනි: `sudo docker ps`, `sudo docker compose up`. [Windows VM](24-windows-vm.md) වැනි Docker සමඟ අදහස් හුවමාරු කරන චිත්‍රක මෙවලම්, අවශ්‍ය වූ විට අවසරය ඉල්ලා සිටියි.

ඊට හේතුව පෙරනිමියෙන් ඔබේ පරිශීලකයා `docker` කණ්ඩායමේ *නොමැති* වීමයි. එම කණ්ඩායම ඵලදායී ලෙස මුරපද රහිත root එකකි: එහි ඇති ඕනෑම දෙයකට `docker run -v /:/host` ධාවනය කර යන්ත්‍රය අත්පත් කර ගත හැකි බැවින්, එසේ නොවූයේ නම් ඔබ ලෙස ධාවනය වන එක් අනිෂ්ට script එකක් හෝ dependency එකක් root වෙතින් එක් විධානයක් පමණක් ඈත්ව තිබෙනු ඇත.

`sudo` නොමැතිව Docker ධාවනය කිරීමේ පහසුව ඔබට අවශ්‍ය නම් සහ එහි හුවමාරුව තේරුම් ගන්නේ නම්, අනතුරු ඇඟවීමකින් පසු ඔබව `docker` කණ්ඩායමට එක් කරන _Setup > Security > Sudoless Docker_ වෙතින් (හෝ `omarchy security sudoless docker` ධාවනය කරන්න) එය සබල කරන්න. එවිට සරල `docker` සහ `d` අනුනාමය `sudo` නොමැතිව ක්‍රියා කරයි.

Omarchy මෙනුවේ _Install > Development > Docker DB_ භාවිතා කරමින් දේශීය සංවර්ධනය සඳහා පොදු databases Docker තුළ සැකසිය හැකිය.

## GitHub CLI

[GitHub CLI](https://cli.github.com/) යනු ටර්මිනලයෙන් repositories, issues, සහ pull requests සමඟ වැඩ කිරීමට ඇති `gh` ය. ඔබ එහිදී GitHub වෙත පුරනය වීමට තෝරා ගන්නා විට _Setup > Git_ එය ස්ථාපනය කරයි: එය ඔබේ පරිගණකයේ නම සහ නිවැරදි scopes පුරවා GitHub හි නව token පිටුව විවෘත කරයි, එවිට ඔබට සිදු වන්නේ token එක ජනනය කර එය ආපසු ඇලවීම පමණි. නැතිනම් එය _Install > CLI > GitHub_ වෙතින් වෙනමම ස්ථාපනය කරන්න. ඉන්පසු `gh repo clone org/repo` repository එකක් clone කරයි; එහි විධාන ගවේෂණය කිරීමට `gh --help` ධාවනය කරන්න.

Git සමඟම වැඩ කිරීමට [Lazygit](29-tuis.md#lazygit) කලින් ස්ථාපනය කර ඇත.
