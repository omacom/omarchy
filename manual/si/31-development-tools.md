# සංවර්ධන මෙවලම්

Omarchy සාදා ඇත්තේ ක්‍රමලේඛනය සඳහා ය. දැනටමත් ස්ථාපනය කර ඇති හෝ Omarchy මෙනුවෙන් එක තේරීමකින් ලබාගත හැකි සංස්කාරක, භාෂා පරිසර, Docker සහ Git මෙවලම් මෙම පරිච්ඡේදයෙන් ආවරණය කෙරේ.

## විකල්ප සංස්කාරක

නව ස්ථාපනයන්හි පෙරනිමි සංස්කාරකය ලෙස [Plain](20-guis.md#plain) සහිතව Omarchy එන අතර [Neovim](30-neovim.md) ද පෙර-ස්ථාපනය කර ඇත, නමුත් ඔබට තරමක් වඩා ප්‍රධාන ධාරාවේ සහ හුරුපුරුදු දෙයක් අවශ්‍ය නම්, Omarchy මෙනුව (`Super + Space`) විවෘත කර _Install > Editor_ යටතේ ඇති විකල්ප බලන්න: VSCode, Grok Build (කලින් Cursor), Zed, Sublime Text, Helix, Vim සහ Emacs.

ඔබ සොයන දේ ඔබට හමු නොවන්නේ නම්, ඒ සඳහා Arch පැකේජයක් තිබේදැයි බැලීමට _Install > Package_ පරීක්ෂා කරන්න, එසේ නොමැති නම්, ප්‍රජාව විසින් සාදන ලද පැකේජවල Arch User Repository එක වන AUR එක පරීක්ෂා කිරීමට _Install > AUR_ උත්සාහ කරන්න. [වෙනත් පැකේජ](17-other-packages.md) බලන්න.

මුල් `vi` සංස්කාරකය ද පෙට්ටියෙන් එළියට ගත් වහාම ලබාගත හැකිය. ටර්මිනලය තුළ ගොනුවක් සංස්කරණය කිරීමට `vi filename` ධාවනය කරන්න.

`VSCode`, `Grok Build`, `VSCodium` සහ `Helix` සඳහා තේමා ගැලපීම පිරිනැමේ.

_ Setup > Defaults > Editor_ යටතේ ඔබට පද්ධතිය පුරා පෙරනිමි සංස්කාරකය සැකසිය හැකිය.

## පරිසරය

Omarchy මෙනුවේ (`Super + Space`) _Install > Development_ කොටස හරහා සම්පූර්ණ සංවර්ධන පරිසර රාශියක් සැකසීමට Omarchy සහාය දෙයි. ඇත්ත වශයෙන්ම ඔබට _Ruby on Rails_ හමුවනු ඇත, නමුත් JavaScript සඳහා ප්‍රධාන ධාවන කාල තුනම (Node.js, Bun, Deno) මෙන්ම Laravel සහ Symfony වැනි ජනප්‍රිය PHP රාමු ද හමුවනු ඇත. අහෝ, Go, Rust, Python, Java, Elixir (Phoenix සමඟ), .NET, OCaml, Zig, Clojure සහ Scala ද ඇත. එය ඉතා පුළුල් තේරීමකි!

මෙම පරිසරවලින් බහුතරය කළමනාකරණය කරනු ලබන්නේ [Mise](https://mise.jdx.dev/) විසිනි. එය එකම යන්ත්‍රයේ ක්‍රමලේඛන භාෂාවක බහු අනුවාද ස්ථාපනය කිරීමට සහ ධාවනය කිරීමට ඔබට ඉඩ දෙන මෙවලමකි. එය Ruby සඳහා rbenv හෝ rvm වැනි, හෝ Python සඳහා virtualenv වැනි දෙයකි, නමුත් එය විවිධ පරිසර රාශියක් සඳහා ක්‍රියා කරයි.

උදාහරණයක් ලෙස, Ruby ඔබ විසින්ම ස්ථාපනය කිරීමට, ඔබ `mise use -g ruby` ධාවනය කරනු ඇත, එය Ruby ස්ථාපනය කරන අතරම එය ගෝලීය පෙරනිමිය ලෙස ද සකසනු ඇත. නැතහොත්, ඔබේ ව්‍යාපෘතියේ `.ruby-version` ගොනුවක් තිබේ නම්, එම ව්‍යාපෘතියේ මූලයේ `mise i` ධාවනය කිරීම පමණක් ප්‍රමාණවත් ය.

Mise කළමනාකරණය කරන්නේ _Install > Development_ වෙතින් හෝ `mise use` භාවිතයෙන් ඔබ විසින්ම සකසන ධාවන කාල පමණි; Omarchy තනිවම එය හරහා කිසිවක් ස්ථාපනය නොකරයි. `omarchy update` මඟින් Omarchy හි ඉතිරි කොටස් සමඟ ඒවා යාවත්කාලීන කරන අතර, `mup` අනුනාමය මඟින් යාවත්කාලීන කරන්නේ Mise මඟින් කළමනාකරණය කරන මෙවලම් පමණි.

## පෙර-ස්ථාපනය කළ CLI මෙවලම්

`uv`, Node.js සහ `playwright-cli` (ස්ථාපනය කර ඇති Chrome භාවිතයෙන් බ්‍රවුසරයක් ධාවනය කිරීමට agent ලා සඳහා) පැකේජ ලෙස ස්ථාපනය කර ඇති අතර, `omarchy update` මඟින් ඒවා පද්ධතියේ ඉතිරි කොටස් සමඟ යාවත්කාලීනව තබයි. [Hunk](https://github.com/modem-dev/hunk) සහ GitHub, Basecamp, Cloudflare සහ HEY CLI _Install > CLI_ යටතේ එක තේරීමක් දුරින් ඇති අතර, [ක්‍රමලේඛන agent ලා](32-ai.md) _Install > AI > CLI_ යටතේ ඇත.

## Docker

[Docker](https://www.docker.com/) සඳහා හඳුන්වාදීමක් අවශ්‍යම නැති තරම් ය. එය හුදකලා කරන ලද containers ධාවනය කිරීමට ඔබට ඉඩ දෙන අතර, Docker ම සහ [Docker Compose](https://docs.docker.com/compose/) ද ඇතුළුව එය හොඳින් ධාවනය කිරීමට අවශ්‍ය සියල්ල Omarchy ස්ථාපනය කරයි.

විධාන රේඛාවේ ඔබ Docker ධාවනය කරන්නේ `sudo` සමඟ ය: `sudo docker ps`, `sudo docker compose up`. [Windows VM](24-windows-vm.md) වැනි Docker සමඟ කතා කරන චිත්‍රක මෙවලම්, ඒවාට අවශ්‍ය වූ විට අවසරය ඉල්ලා සිටියි.

ඒයට හේතුව පෙරනිමියෙන් ඔබේ පරිශීලකයා `docker` කණ්ඩායමේ *නොමැති* වීමයි. එම කණ්ඩායම ඇත්ත වශයෙන්ම මුරපද රහිත root වේ: එහි ඇති ඕනෑම දෙයකට `docker run -v /:/host` ධාවනය කර යන්ත්‍රය අත්පත් කරගත හැකිය, එබැවින් ඔබ ලෙස ධාවනය වන එකම එක අයාලේ යන script එකක් හෝ dependency එකක්, එසේ නොමැති නම්, root දක්වා එක විධානයක් දුරින් සිටිනු ඇත.

ඔබට `sudo` නොමැතිව Docker ධාවනය කිරීමේ පහසුව අවශ්‍ය නම් සහ එමුවෙන් ඇතිවන අවදානම-ප්‍රතිලාභ ගණුදෙනුව තේරුම් ගන්නේ නම්, _Setup > Security > Sudoless Docker_ වෙතින් (හෝ `omarchy setup security sudoless docker` ධාවනය කර) එය සබල කරන්න, එය අනතුරු ඇඟවීමකින් පසුව ඔබව `docker` කණ්ඩායමට එක් කරයි. ඉන්පසු සරල `docker` සහ `d` අනුනාමය `sudo` නොමැතිව ක්‍රියා කරයි.

Omarchy මෙනුවේ _Install > Development > Docker DB_ භාවිතයෙන් ඔබට ප්‍රාදේශීය සංවර්ධනය සඳහා පොදු දත්ත සමුදා Docker තුළ සැකසිය හැකිය.

## GitHub CLI

[GitHub CLI](https://cli.github.com/) යනු ටර්මිනලයෙන් repositories, issues සහ pull requests සමඟ වැඩ කිරීමට ඇති `gh` වේ. ඔබ එහිදී GitHub වෙත පුරනය වීමට තෝරන විට _Setup > Git_ එය ස්ථාපනය කරයි: එය ඔබේ පරිගණකයේ නම සහ නිවැරදි scopes පුරවා GitHub හි නව token පිටුව විවෘත කරයි, එබැවින් ඔබට කිරීමට ඇත්තේ token එක ජනනය කර එය ආපසු අලවා දැමීම පමණි. නැතහොත් එය තනියම _Install > CLI > GitHub_ වෙතින් ස්ථාපනය කරන්න. ඉන්පසු `gh repo clone org/repo` මඟින් repository එකක් clone කරයි; එහි විධාන ගවේෂණය කිරීමට `gh --help` ධාවනය කරන්න.

Git සමඟම වැඩ කිරීමට [Lazygit](29-tuis.md#lazygit) පෙර-ස්ථාපනය කර ඇත.
