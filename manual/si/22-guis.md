# GUIs

## Files

Files (Folio) යනු චිත්‍රක ගොනු කළමනාකරුයි. `Super + Shift + F` එය විවෘත කරයි, `Super + Shift + Alt + F` ඔබේ terminal එක දැනට සිටින directory එක තුළ එය විවෘත කරයි, එය බොහෝ clicking ඉතිරි කරයි. `Ctrl + L` මගින් ඔබට path එකක් type කළ හැකි අතර, ඕනෑම ගොනුවක් මත `Space` එබීමෙන් එය විවෘත නොකර සම්පූර්ණ ප්‍රමාණයෙන් එය preview කළ හැක.

USB stick එකක් හෝ SD card එකක් plug කළ විට එය ස්වයංක්‍රීයව mount වන බැවින්, එය sidebar එකේ සරලව දිස් වේ. drive එකක් format කිරීම, SMART health පරීක්ෂා කිරීම, partitions සෑදීම වැනි ඊට වඩා සංකීර්ණ දේවල් සඳහා, app launcher එකෙන් (`Super + Space`) _Disks_ launch කරන්න.

encrypted drive එකක් plug කළ විට එහි password එක ඉල්ලයි. එකක් තනිවම unlock වීමට, `sudo cryptsetup luksAddKey /dev/sdX1 <keyfile>` සමඟ එයට keyfile එකක් එක් කර, එම keyfile එක `~/.config/omarchy/drive-keys/<UUID>` හි තබන්න, encrypted partition එක සඳහා `lsblk -dno UUID /dev/sdX1` මුද්‍රණය කරන UUID එකෙන් එය නම් කර, ඔබට පමණක් කියවිය හැකි ලෙස තබන්න (`chmod 600`). එම keyfile එක අතුරුදහන් වී ඇත්නම් හෝ ප්‍රතික්ෂේප වුවහොත්, සුපුරුදු පරිදි ඔබෙන් password එක ඉල්ලනු ඇත.

Double-click කිරීම සංවේදී පෙරනිමි අනුගමනය කරයි: පින්තූර, වීඩියෝ සහ සංගීතය Omaview හි විවෘත වේ, PDFs Document Viewer හි, Markdown Omawrite හි, සහ සරල පෙළ ඔබේ editor හි විවෘත වේ, ඔබ _Setup > Defaults > Editor_ යටතේ වෙනත් එකක් තෝරන්නේ නැත්නම් Plain හි විවෘත වේ.

## Disktree

drive එක පිරී, එය කුමක් විසින් කා දමන්නේදැයි ඔබට කිසිම අදහසක් නැති විට, app launcher එකෙන් (`Super + Space`) [Disktree](https://github.com/tobi/disktree) launch කරන්න. එය ඔබේ home directory එකේ චිත්‍රක treemap එකක් පෙන්වයි. විශාල blocks වැඩි ඉඩක් ගනී; keyboard එකෙන් හෝ mouse එකෙන් directories තුළට යන්න, ඉවත් කළ යුතු දේ mark කරන්න, සහ කිසිවක් ඉවත් කිරීමට පෙර ඔබේ තේරීම් review කරන්න. මුළු disk එකම scan කිරීමට `disktree --disk` ධාවනය කරන්න.

## Obsidian

[Obsidian](https://obsidian.md/) යනු ගබඩා කිරීම සඳහා සරල Markdown ගොනු භාවිත කරන, නොමිලේ ලැබෙන සහ ඉතා පුළුල් කළ හැකි සටහන් ගැනීමේ යෙදුමකි.

Obsidian පුද්ගලික, වාණිජ සහ ලාභ නොලබන භාවිතය ඇතුළුව සියලු අරමුණු සඳහා නොමිලේ ලැබේ.

Obsidian iOS සහ Android හි mobile apps සමඟ sync කිරීම සඳහා [වාණිජ add-on එකක්](https://obsidian.md/sync) ද ලබා දෙයි. (https://obsidian.md/pricing).

ඔබ `Super + Shift + O` සමඟ Obsidian ආරම්භ කරයි. theme sync කිරීම භාවිත කිරීමට, settings යටතේ ඔබ `Omarchy` theme එක තෝරා ගත යුතුය.

## Omawrite

[Omawrite](https://github.com/omacom-io/omawrite) යනු Omarchy හිම ඇති අතිශය සරල Markdown ලිවීමේ app එකකි. vaults නැත, plugins නැත, ඇත්තේ ඔබ සහ වචන පමණි.

ඔබ `Super + Shift + W` සමඟ Omawrite ආරම්භ කරයි.

## Plain

[Plain](https://github.com/omacom/plain) යනු `Ctrl + S`, `Ctrl + Z`, සහ `Ctrl + F` වැනි සාමාන්‍ය keys සහිත, config ගොනු සඳහා වූ Omarchy හිම අතිශය සරල text editor එකකි. එය නව installs හි පෙරනිමි editor එක බැවින්, ඔබ _Setup > Defaults > Editor_ යටතේ වෙනත් එකක් තෝරන්නේ නැත්නම් config සහ text ගොනු විවෘත වන්නේ එහි ය.

ඔබ `Super + Shift + N` සමඟ, හෝ application launcher එක (`Super + Space`) හරහා _Text Editor_ ලෙස Plain ආරම්භ කරයි.

## Fantasi

[Fantasi](https://github.com/omacom/fantasi) Omarchy හි [දේශීය models](17-ai.md#local-models) සමඟ ඔබේම machine එක මත පින්තූර, වීඩියෝ clips සහ ගීත සාදයි. පින්තූරයක් විස්තර කර එය දිස්වන ආකාරය නරඹන්න, ඉන්පසු වෙනස් විය යුතු දේ පවසා එය වෙනස් කරන්න.

ඔබ application launcher එක (`Super + Space`) හරහා Fantasi ආරම්භ කරයි.

## Flowtunes

[Flowtunes](https://github.com/omacom/flowtunes) ඔබ තෝරන ප්‍රභේදයේ නිමක් නැති සංගීතය වාදනය කරයි, එය ඔබේම machine එක මත දේශීය music model එක විසින් සාදනු ලැබේ.

ඔබ application launcher එක (`Super + Space`) හරහා Flowtunes ආරම්භ කරයි.

## Pinta

[Pinta](https://www.pinta-project.com/) යනු cropping, resizing සහ අනෙකුත් මූලික හැසිරවීම් සඳහා විශිෂ්ට වන මූලික image editing මෙවලමකි. Photoshop විකල්පයක් බලාපොරොත්තු නොවන්න. නමුත් එහි තවමත් Magic Wand සහ layers ඇත!

ඔබ application launcher එක (`Super + Space`) හරහා Pinta ආරම්භ කරයි.

## Aether

[Aether](https://github.com/bjarneo/aether) යනු background image එකකින් වර්ණ උපුටා ගෙන ඒවා සම්පූර්ණ, සංගත theme එකක් බවට පත් කළ හැකි theming යෙදුමකි. එය [ඔබේම theme එකක් සෑදීමට](43-making-your-own-theme.md) ඇති පහසුම ක්‍රමයයි.

ඔබ application launcher එක (`Super + Space`) හරහා Aether ආරම්භ කරයි.

## LocalSend

[LocalSend](https://localsend.org/) මඟින් Apple's AirDrop මෙන්, එම app එක ධාවනය වන එකම network එකේ ඇති අනෙකුත් devices වෙත ගොනු යැවීමට ඔබට ඉඩ දෙයි. කෙසේ වෙතත් එය cross-platform බැවින්, ඔබට Windows, macOS, Android, iOS සහ ඇත්ත වශයෙන්ම Linux වෙත සහ ඉන් ගොනු යැවිය හැක.

ඔබට `Super + Ctrl + S` මත හෝ Omarchy menu එකේ _Trigger > Share_ යටතේ Share menu එක විවෘත කළ හැක. එය ඔබට විකල්ප හතරක් ලබා දෙයි:

- **Clipboard** ඔබ copy කර ඇති ඕනෑම දෙයක් text ගොනුවක් ලෙස යවයි. ඔබටම email කිරීමකින් තොරව link එකක් හෝ snippet එකක් ඔබේ phone එකට ගැනීමට විශිෂ්ටයි.
- **File** ඔබට එකවර කිහිපයක් තෝරා ගත හැකි file picker එකක් විවෘත කරයි.
- **Folder** සම්පූර්ණ directory එකක් යවයි.
- **Receive** තවත් device එකකට ඔබට යමක් යැවිය හැකි වන පරිදි LocalSend ම විවෘත කරයි.

terminal එකෙන් ද එම දෙයම `omarchy share clipboard`, `omarchy share file [path]`, සහ `omarchy share folder [path]` සමඟ ක්‍රියා කරයි. path එක අත්හරින්න, එවිට ඔබට picker එක ලැබේ.

ඔබට file manager එකෙන් කෙළින්ම ද යැවිය හැක: Files හි ඕනෑම තේරීමක් right-click කර එය LocalSend සමඟ share කරන්න.

Omarchy හි firewall එක පෙරනිමියෙන් LocalSend හි port එක හැර වසා ඇති බැවින්, මෙය නව install එකක කොටුවෙන් පිටතට එන පරිදිම ක්‍රියා කරයි. [ආරක්ෂාව](48-security.md) බලන්න.

## LibreOffice

[LibreOffice](https://www.libreoffice.org/) යනු word processor, spreadsheet, presentations, drawing application සහ තවත් බොහෝ දේ සහිත සම්පූර්ණ office package එකකි. එය Microsoft Office හි ගොනු සමඟ අනුකූල බැවින්, එම Word documents විවෘත කිරීමට හැකි වීමට මෙය විශිෂ්ට ක්‍රමයකි.

ඔබ application launcher එක (`Super + Space`) හරහා LibreOffice ආරම්භ කරයි.

## Hype

[Hype](https://github.com/omacom/hype) යනු Omarchy හිම ඇති අතිශය සරල presentation app එකකි. ඔබේ deck එක යනු එහි පින්තූර සහ වීඩියෝ ඒ අසල ඇති තනි Markdown ගොනුවකි: සජීවී preview එකක් යට එක් එක් slide එක ලියන්න, slides පිළිවෙළට drag කරන්න, ඉන්පසු fullscreen ඉදිරිපත් කරන්න හෝ PDF සහ PowerPoint වෙත export කරන්න. එය ඔබේ Omarchy theme එක පවා ලබා ගනී.

ඔබ application launcher එක (`Super + Space`) හරහා Hype ආරම්භ කරයි. සෑම shortcut එකක්ම බැලීමට එහි ඇතුළත `?` ඔබන්න.

## Signed

[Signed](https://github.com/omacom/signed) යනු PDFs අත්සන් කිරීමට සහ ඒවා පිරවීමට Omarchy හිම ඇති අතිශය සරල ක්‍රමයයි. ඔබේ සුරකින ලද signature එක, text එක සහ අද දිනය පිටුවක ඕනෑම තැනක තබන්න, ඉන්පසු මුල් පිටපත අසල අත්සන් කළ පිටපතක් save කරන්න. ආකාරය සඳහා [PDFs පිරවීම](27-filling-out-pdfs.md) බලන්න.

ඔබ application launcher එක (`Super + Space`) හරහා Signed ආරම්භ කරයි, හෝ file manager එකෙන් එය සමඟ PDF එකක් විවෘත කරයි.

## Game Vibes

application launcher එකේ (`Super + Space`) ඇති Game Vibes යනු Omarchy හි කුඩා games ඇති ස්ථානයයි: මිතුරෙකුට එරෙහිව හෝ built-in ප්‍රතිවාදියාට එරෙහිව 3D chess game එකක් වන Checkmate; Klondike solitaire වන Cards; කටු සහ saws පිරුණු කාමර දහයක pixel-precise platformer එකක් වන Death Wish; සහ arcade shooter එකක් වන Neon Swarm. සෑම එකක්ම ඔබේ theme එක අනුගමනය කරන තනි web page එකකි. arrows සහ `Enter` සමඟ එකක් තෝරන්න, game එකක title screen එකෙන් `Esc` සමඟ හෝ එය paused කර ඇති විට `Q` සමඟ list එකට ආපසු එන්න. එය full screen විවෘත වේ: `Super + F` එය window එකක් බවට පත් කරයි, `Super + W` එය වසයි. ඔබේ agent සමඟ නව game එකක් ආරම්භ කිරීමට list එකේ `N` ඔබන්න, හෝ agent chat එක ඒ අසලින් game එකක් විවෘත කර එය මත සජීවීව වැඩ කරගෙන යාමට game එකක් මත `V` ඔබන්න.

ඔබ agent කෙනෙකු සමඟ සාදන games ද මෙහි දිස් වේ: agents panel එකේ _Make something cool → Game_ තෝරා එකක් විස්තර කරන්න, හෝ Game Vibes හි දැනටමත් ඇති game එකක් ඒ මත වැඩ කරගෙන යාමට නම් කරන්න. agent එය `~/Games/vibes` වෙත copy කරයි, එහිදී එය වෙනස් කිරීමට ඔබේ වන අතර, එය අවසන් වූ විට එය විවෘත කරයි. ඔබට `omarchy games vibes copy <game>` සමඟ එම පිටපත ඔබම සාදා ගත හැක. වෙනත් කෙනෙකු share කරන game එකක් theme එකක් මෙන් install වේ: _Install > Gaming > Game Vibes_ තෝරා එහි git address එක paste කරන්න, හෝ `omarchy games vibes install <git-repo-url>` ධාවනය කරන්න. _Remove > Gaming_ නැවත එකක් ඉවත් කරයි, _Update > Game Vibes Games_ නව versions ලබා ගනී. Games Omarchy සමඟ එන three.js පිටපත භාවිත කරන බැවින්, ඒවා connection එකකින් තොරව ක්‍රීඩා කරයි.

## Omacalc

[Omacalc](https://github.com/omacom-io/omacalc) යනු floating window එකක විවෘත වන Omarchy හිම අතිශය සරල calculator එකකි.

ඔබ `Super + Shift + Q` සමඟ (හෝ ඔබේ keyboard එකේ එකක් ඇත්නම් calculator key එක සමඟ) Omacalc ආරම්භ කරයි.

## Signal

[Signal](https://signal.org/) යනු E2E encrypted messaging හි පුරෝගාමියා වන අතර, විශාල tech conglomerates එකක් හරහා යාමට කැමති නැති ඕනෑම කෙනෙකුට විශිෂ්ට සන්නිවේදන විකල්පයකි.

ඔබ `Super + Shift + G` සමඟ Signal ආරම්භ කරයි. එය base install එකේ කොටසක් නොවන බැවින්, ඔබ පළමු වරට එය එබූ විට, Omarchy එය ඔබ වෙනුවෙන් install කිරීමට ඉදිරිපත් වේ (එය Omarchy menu එකේ _Install > Service_ යටතේ ද ඇත).

## Omaview

[Omaview](https://github.com/omacom/omaview) යනු Omarchy හිම අතිශය සරල picture viewer එක සහ media player එකකි: ඔබේ photos, videos සහ music සඳහා එක් window එකකි. photo එකක් විවෘත කරන්න, එවිට arrow keys එහි folder එකේ ඉතිරිය හරහා පියවරෙන් පියවර යයි, `N` සහ `P` ඕනෑම දෙයක් සඳහා එය කරයි, සහ `Ctrl + M` මුළු folder එකම grid එකක් ලෙස පෙන්වයි. එය HEIC, AVIF සහ JPEG XL photos ද පෙන්වන අතර, දිගු ඕනෑම දෙයක ඔබ නතර කළ තැනින් නැවත ආරම්භ කරයි.

fullscreen සඳහා `F`, Omasnap හි picture එකක් edit කිරීමට හෝ Omacut හි video එකක් trim කිරීමට `E`, picture එකක් print කිරීමට `Ctrl + P`, සහ ගොනුවක් Trash එකට ගෙන යාමට `Delete` ඔබන්න (`Ctrl + Z` එය ආපසු ගෙන එයි). සෑම shortcut එකක්ම බැලීමට එහි ඇතුළත `?` ඔබන්න.

ඔබ application launcher එක (`Super + Space`) හරහා _Media Viewer_ ලෙස Omaview ආරම්භ කරයි, හෝ file manager එකේ picture එකක්, video එකක් හෝ song එකක් double-click කරන්න.

## Omacut

[Omacut](https://github.com/omacom-io/omacut) යනු Omarchy හිම අතිශය සරල video trimmer එකකි. ඔබට අවශ්‍ය වන්නේ clip එකක ආරම්භය සහ අවසානය කපා දැමීම පමණක් වන විට, එය සම්පූර්ණ video editor එකක් ක්‍රියාත්මක කිරීමට වඩා හොඳය.

ඔබ application launcher එක (`Super + Space`) හරහා Omacut ආරම්භ කරයි.

## Monologue

[Monologue](https://github.com/omacom/monologue) යනු Omarchy හිම අතිශය සරල webcam recorder එකකි. ඔබේ camera එක සහ microphone එක එක් වරක් තෝරන්න, ඉන්පසු record කිරීමට `Space` ඔබන්න, සහ එම take එකම pause කර නැවත ආරම්භ කිරීමට නැවත ඔබන්න. එය සැමවිටම ඔබේ camera එකේ ඉහළම resolution එකෙන් record කරන අතර, ඔබ ආරම්භ කිරීමට පෙර ඔබේ levels පරීක්ෂා කළ හැකි වන පරිදි සජීවී microphone meter එකක් ඇත.

take එක නතර කරන්න, එවිට එය built-in editor එකක වහාම විවෘත වේ. clip එකක් බෙදීමට එය double-click කරන්න, එක් එක් කොටස trim කිරීමට handles drag කරන්න, සහ ඔබට අනවශ්‍ය කොටස් ඉවත් කරන්න. ඉන්පසු එය MP4 එකක් ලෙස save කරන්න. ඔබ එය අත්හරින තුරු ඔබේ මුල් recording එක තබා ඇති බැවින්, ඔබට සැමවිටම ආපසු විත් එය වෙනස් ලෙස කපා ගත හැක.

ඔබ application launcher එක (`Super + Space`) හරහා Monologue ආරම්භ කරයි.
