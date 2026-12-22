# ඩෙස්ක්ටොප් යෙදුම්

ටර්මිනලයකින් නොකර සිටීමට ඔබ කැමති දේවල් සඳහා Omarchy සමඟ එන ග්‍රැෆිකල් යෙදුම් මේවාය. බොහෝමයක් පටන් ගන්නේ Omarchy මෙනුවෙන් (`Super + Space`, ඉන්පසු නම ටයිප් කරන්න), දිනපතා භාවිත කරන ඒවාට එයටම වෙන් වූ hotkey එකක් ද තිබෙනවා. බ්‍රවුසරවලට [ඔවුන්ටම වෙන් වූ පරිච්ඡේදයක්](18-browsers.md) තිබෙනවා, [වෙබ් යෙදුම්](19-web-apps.md) සහ [ටර්මිනල් යෙදුම්](29-tuis.md) සඳහා ද එසේමයි.

## ගොනු සහ තැටි

### Files

Files (Folio) යනු ග්‍රැෆිකල් ගොනු කළමනාකරුයි. `Super + Shift + F` එය විවෘත කරනවා, `Super + Shift + Alt + F` එය විවෘත කරන්නේ ඔබේ ටර්මිනලය තිබෙන ඩිරෙක්ටරියේමයි, එයින් ක්ලික් කිරීම් ගොඩක් ඉතිරි වෙනවා. `Ctrl + L` ඔබට path එකක් ටයිප් කිරීමට ඉඩ දෙනවා, ඕනෑම ගොනුවක් මත `Space` එබුවොත් එය විවෘත නොකර සම්පූර්ණ ප්‍රමාණයෙන් පෙරදසුන් කරනවා.

![Pictures ෆෝල්ඩරය තීරු ලෙස පෙන්වන, තෝරාගත් රූපයේ පෙරදසුනක් සහ විස්තර සහිත Files](images/guis-folio.webp)

USB ස්ටික් එකක් හෝ SD කාඩ් එකක් ගැසූ සැණින් එය ස්වයංක්‍රීයව mount වෙනවා, ඉතින් එය sidebar එකේ නිකන්ම පෙන්වනවා. ඊට වඩා සංකීර්ණ දෙයක් සඳහා — ධාවකයක් format කිරීම, SMART සෞඛ්‍යය පරීක්ෂා කිරීම, partitions සෑදීම — Omarchy මෙනුවෙන් (`Super + Space`) _Disks_ දියත් කරන්න. SMART යනු ධාවකයේම සෞඛ්‍ය වාර්තාවයි.

සංකේතනය කළ ධාවකයක් එය ගසන විට එහි මුරපදය අසනවා. එකක් තනිවම unlock වීමට:

1. `sudo cryptsetup luksAddKey /dev/sdX1 <keyfile>` සමඟ එයට keyfile එකක් එක් කරන්න.
2. `lsblk -dno UUID /dev/sdX1` සමඟ සංකේතනය කළ partition එකේ UUID එක සොයන්න.
3. keyfile එක `~/.config/omarchy/drive-keys/<UUID>` හි තබන්න, ඔබට පමණක් කියවිය හැකි ලෙස (`chmod 600`).

එම keyfile එක නැති නම් හෝ ප්‍රතික්ෂේප වුණොත්, සාමාන්‍ය පරිදි ඔබෙන් මුරපදය අසනවා.

දෙවරක් ක්ලික් කිරීම සංවේදී පෙරනිමි අනුගමනය කරනවා: පින්තූර, වීඩියෝ සහ සංගීතය Omaview හි විවෘත වෙනවා, PDF Document Viewer හි, Markdown Omawrite හි, සරල පෙළ ඔබේ editor හි, ඔබ _Setup > Defaults > Editor_ යටතේ වෙනත් එකක් තෝරන්නේ නැති නම් Plain හි.

#### වෙනත් පරිගණක, ජාල shares සහ දුරකථන

ඔබේ [Tailscale](36-networking.md#tailscale) ජාලයේ ඇති යන්ත්‍ර තනිවම Files හි sidebar එකේ පෙන්වනවා, SFTP හරහා විවෘත වෙනවා. ඔබේම පරිගණක වෙත ළඟා වීමට ඇති පහසුම ක්‍රමය එයයි.

Windows share එකක් හෝ NAS එකක් සඳහා පළමුව ටර්මිනලයක එක් විධානයක් අවශ්‍යයි. ඒවා mount කිරීමට අවශ්‍ය දේ Omarchy සමඟ එනවා, නමුත් Files හි ඒ සඳහා බොත්තමක් නැහැ:

```
gio mount smb://nas.local/photos
```

share එකට ඒවා අවශ්‍ය නම් එය පරිශීලක නාමයක් සහ මුරපදයක් අසනවා. ඉන්පසු share එක `/run/user/$UID/gvfs/` යටතේ ෆෝල්ඩරයක් ලෙස පෙන්වනවා, එය ඔබට Files හි `Ctrl + L` ඔබා එම path එක ටයිප් කිරීමෙන් විවෘත කළ හැකි අතර, ඊළඟ වතාවේ එක් ක්ලික් එකකින් ලැබීමට `Ctrl + P` සමඟ pin කළ හැකියි. NFS ද `nfs://server/path` සමඟ එලෙසම ක්‍රියා කරනවා. `gio mount -u smb://nas.local/photos` එය විසන්ධි කරනවා.

Android දුරකථනයක් USB කේබලයක් හරහා එලෙසම ක්‍රියා කරනවා. කේබලය කුමක් සඳහා ද කියා අසන විට දුරකථනය _File transfer_ ලෙස සකසන්න, ඉන්පසු එහි ලිපිනය බැලීමට `gio mount -li` ධාවනය කරන්න (එය `mtp://` වලින් පටන් ගන්නවා), `gio mount` සමඟ එය mount කරන්න, එවිට එහි ආචයනය එම ෆෝල්ඩරයේම පෙන්වනවා.

iPhone කේබලයක් හරහා සහාය දක්වන්නේ නැහැ. ඒ වෙනුවට [LocalSend](#localsend) භාවිත කරන්න, එය එකම Wi-Fi හි ඇති ඕනෑම දුරකථනයක් සමඟ ක්‍රියා කරනවා, කේබලයක් කිසිසේත් අවශ්‍ය නැහැ.

#### වෙනත් යෙදුමකින් ගොනුවක් විවෘත කිරීම

එක් ගොනුවක් පෙරනිමිය නොවන දෙයකින් විවෘත කිරීමට, Files හි එය right-click කරන්න (හෝ `Alt + Enter` ඔබන්න) වෙනත් යෙදුමකින් එය විවෘත කිරීමට තෝරන්න.

ඔබේ බ්‍රවුසරය, ටර්මිනලය සහ editor එක Omarchy මෙනුවේ _Setup > Defaults_ යටතේ තෝරනවා, සෑම යෙදුමක්ම එම තේරීම අනුගමනය කරනවා.

වෙනත් ඕනෑම ආකාරයක ගොනුවක් සඳහා, පෙරනිමිය වෙනස් කරන්නේ ටර්මිනලයකින්. Document Viewer වෙනුවට PDF Chrome හි විවෘත වීමට ඔබට අවශ්‍ය යැයි කියමු:

1. එය කුමන ආකාරයේ ගොනුවක් ද කියා අසන්න: `xdg-mime query filetype ~/Documents/report.pdf` `application/pdf` ලෙස පිළිතුරු දෙනවා.
2. යෙදුමේ නම සොයන්න: `ls /usr/share/applications ~/.local/share/applications` සෑම යෙදුමක්ම `.desktop` ගොනුවක් ලෙස ලැයිස්තු කරනවා, Chrome හි එක `google-chrome.desktop` යි.
3. දෙක එකට දාන්න: `xdg-mime default google-chrome.desktop application/pdf`.

`xdg-mime query default application/pdf` මේ මොහොතේ සකසා ඇති දේ පෙන්වනවා.

### Disktree

ධාවකය පිරෙන විට එය කන දේ කුමක්දැයි අදහසක් නැති නම්, Omarchy මෙනුවෙන් (`Super + Space`) [Disktree](https://github.com/tobi/disktree) දියත් කරන්න. එය ඔබේ home ඩිරෙක්ටරියේ ග්‍රැෆිකල් treemap එකක් පෙන්වනවා. ලොකු blocks වැඩි ඉඩක් ගන්නවා; යතුරු පුවරුවෙන් හෝ මූසිකයෙන් ඩිරෙක්ටරි තුළට යන්න, යා යුතු දේ mark කරන්න, කිසිවක් ඉවත් කිරීමට පෙර ඔබේ තේරීම් සමාලෝචනය කරන්න. මුළු තැටියම scan කිරීමට `disktree --disk` ධාවනය කරන්න.

## ලිවීම සහ කාර්යාලය

### Plain

[Plain](https://github.com/omacom/plain) යනු config ගොනු සඳහා වූ Omarchy හිම අතිශය සරල පෙළ editor එකයි, `Ctrl + S`, `Ctrl + Z`, සහ `Ctrl + F` වැනි සාමාන්‍ය යතුරු සමඟ. නව ස්ථාපනවල එය පෙරනිමි editor එකයි, ඉතින් ඔබ _Setup > Defaults > Editor_ යටතේ වෙනත් එකක් තෝරන්නේ නැති නම් config සහ පෙළ ගොනු විවෘත වන්නේ එයින්.

![Sidebar එකේ ගොනු ලැයිස්තුවක් සමඟ Lua config ගොනුවක් සංස්කරණය කරන Plain](images/guis-plain.webp)

ඔබ Plain පටන් ගන්නේ `Super + Shift + N` සමඟයි, හෝ Omarchy මෙනුව හරහා (`Super + Space`) _Text Editor_ ලෙසයි.

### Omawrite

[Omawrite](https://github.com/omacom-io/omawrite) යනු Omarchy හිම අතිශය සරල Markdown ලිවීමේ යෙදුමයි. Vaults නැහැ, plugins නැහැ, ඔබ සහ වචන පමණයි.

ඔබ Omawrite පටන් ගන්නේ `Super + Shift + W` සමඟයි.

### Obsidian

[Obsidian](https://obsidian.md/) යනු ආචයනය සඳහා සරල Markdown ගොනු භාවිත කරන, නොමිලේ ලැබෙන සහ බෙහෙවින් පුළුල් කළ හැකි සටහන් ගැනීමේ යෙදුමකි.

Obsidian සියලු අරමුණු සඳහා නොමිලේය, පෞද්ගලික, වාණිජ සහ ලාභ නොලබන භාවිතය ද ඇතුළුව. iOS සහ Android හි ජංගම යෙදුම් සමඟ [සමමුහුර්ත කිරීම සඳහා වාණිජ අමතර කොටසක්](https://obsidian.md/sync) ද එය ලබා දෙනවා (බලන්න [pricing](https://obsidian.md/pricing)).

ඔබ Obsidian පටන් ගන්නේ `Super + Shift + O` සමඟයි. එය ඔබේ Omarchy තේමාව අනුගමනය කිරීමට, යෙදුම තුළ _Appearance > Themes_ හරහා Omarchy තේමාව තෝරන්න.

### LibreOffice

[LibreOffice](https://www.libreoffice.org/) යනු word processor, spreadsheet, presentations, drawing යෙදුම සහ තවත් බොහෝ දේ සමඟ සම්පූර්ණ කාර්යාල පැකේජයකි. එය Microsoft Office හි ගොනු සමඟ අනුකූලයි, ඉතින් එම Word ලේඛන විවෘත කිරීමට ඇති හොඳ ක්‍රමයක් මෙයයි.

ඔබ LibreOffice පටන් ගන්නේ Omarchy මෙනුව හරහායි (`Super + Space`).

### Hype

[Hype](https://github.com/omacom/hype) යනු Omarchy හිම ඉදිරිපත් කිරීමේ යෙදුමයි. ඔබේ deck එක එහි පින්තූර සහ වීඩියෝ අසල ඇති තනි Markdown ගොනුවකි: සජීවී පෙරදසුනක් යට එක් එක් slide එක ලියන්න, slides පිළිවෙළට අදින්න, ඉන්පසු fullscreen ඉදිරිපත් කරන්න හෝ PDF සහ PowerPoint වෙත අපනයනය කරන්න. එය ඔබේ Omarchy තේමාව පවා අනුගමනය කරනවා.

![වම් පස slide thumbnails සහ පෙරදසුන යට slide එකේ Markdown සමඟ slide එකක් සංස්කරණය කරන Hype](images/guis-hype.webp)

ඔබ Hype පටන් ගන්නේ Omarchy මෙනුව හරහායි (`Super + Space`). සෑම hotkey එකක්ම බැලීමට එය තුළ `?` ඔබන්න.

### Signed

[Signed](https://github.com/omacom/signed) යනු PDF අත්සන් කිරීමට සහ ඒවා පිරවීමට Omarchy හිම ක්‍රමයයි. ඔබේ සුරකින ලද අත්සන, පෙළ සහ අද දිනය පිටුවක ඕනෑම තැනක තබන්න, ඉන්පසු මුල් පිටපත අසල අත්සන් කළ පිටපතක් සුරකින්න. කෙසේ දැයි සඳහා [PDF පිරවීම](21-filling-out-pdfs.md) බලන්න.

![දින සහ අත්සනකින් පුරවා ඇති කුලී ගිවිසුමක් සමඟ Signed](images/guis-signed.webp)

ඔබ Signed පටන් ගන්නේ Omarchy මෙනුව හරහායි (`Super + Space`), හෝ ගොනු කළමනාකරුගෙන් PDF එකක් එයින් විවෘත කරන්න.

## පින්තූර, වීඩියෝ සහ සංගීතය

### Omaview

[Omaview](https://github.com/omacom/omaview) යනු Omarchy හිම පින්තූර බලනය සහ මාධ්‍ය වාදකයයි: ඔබේ ඡායාරූප, වීඩියෝ සහ සංගීතය සඳහා එක් කවුළුවක්. ඡායාරූපයක් විවෘත කරන්න, ඊතල යතුරු එහි ෆෝල්ඩරයේ ඉතිරි ඒවා හරහා යනවා, `N` සහ `P` ඕනෑම දෙයක් සඳහා එය කරනවා, `Ctrl + M` මුළු ෆෝල්ඩරයම grid එකක් ලෙස පෙන්වනවා. එය HEIC, AVIF, සහ JPEG XL ඡායාරූප ද පෙන්වනවා, දිගු ඕනෑම දෙයක ඔබ නැවතුණු තැනින් නැවත පටන් ගන්නවා.

![පින්තූර ෆෝල්ඩරයක් thumbnails grid එකක් ලෙස පෙන්වන Omaview](images/guis-omaview.webp)

Fullscreen සඳහා `F` ඔබන්න, Omasnap හි පින්තූරයක් සංස්කරණය කිරීමට හෝ Omacut හි වීඩියෝවක් trim කිරීමට `E`, පින්තූරයක් මුද්‍රණය කිරීමට `Ctrl + P`, සහ ගොනුවක් Trash එකට යැවීමට `Delete` (`Ctrl + Z` එය ආපසු ගේනවා). සෑම hotkey එකක්ම බැලීමට එය තුළ `?` ඔබන්න.

ඔබ Omaview පටන් ගන්නේ Omarchy මෙනුව හරහා (`Super + Space`) _Media Viewer_ ලෙසයි, හෝ ගොනු කළමනාකරුගේ පින්තූරයක්, වීඩියෝවක් හෝ ගීතයක් දෙවරක් ක්ලික් කරන්න.

### Omacut

[Omacut](https://github.com/omacom-io/omacut) යනු Omarchy හිම වීඩියෝ trimmer එකයි. ඔබට අවශ්‍ය වන්නේ ක්ලිප් එකක ආරම්භය සහ අවසානය කපා දැමීම පමණක් නම්, සම්පූර්ණ වීඩියෝ සංස්කාරකයක් දියත් කිරීමට වඩා එය හොඳයි.

ඔබ Omacut පටන් ගන්නේ Omarchy මෙනුව හරහායි (`Super + Space`).

### Monologue

[Monologue](https://github.com/omacom/monologue) යනු Omarchy හිම webcam පටිගත කරන්නායි. ඔබේ කැමරාව සහ මයික්‍රෆෝනය වරක් තෝරන්න, ඉන්පසු පටිගත කිරීමට `Space` ඔබන්න, එම take එකම විරාම කිරීමට සහ නැවත පටන් ගැනීමට නැවත ඔබන්න. එය සැමවිටම ඔබේ කැමරාවේ ඉහළම විභේදනයෙන් පටිගත කරනවා, ඔබ පටන් ගැනීමට පෙර ඔබේ මට්ටම් පරීක්ෂා කිරීමට හැකි වන සජීවී මයික්‍රෆෝන මීටරයක් සමඟ.

Take එක නවත්වන්න, එය බිල්ට්-ඉන් සංස්කාරකයක වහාම විවෘත වෙනවා. ක්ලිප් එකක් බෙදීමට එය දෙවරක් ක්ලික් කරන්න, එක් එක් කොටස trim කිරීමට handles අදින්න, ඔබට අනවශ්‍ය කොටස් ඉවත් කරන්න. ඉන්පසු එය MP4 එකක් ලෙස සුරකින්න. ඔබ ඉවත දමන තෙක් ඔබේ මුල් පටිගත කිරීම තබා ගන්නවා, ඉතින් ඔබට සැමවිටම ආපසු පැමිණ එය වෙනස් ලෙස කපා ගත හැකියි.

ඔබ Monologue පටන් ගන්නේ Omarchy මෙනුව හරහායි (`Super + Space`).

### Fantasi

[Fantasi](https://github.com/omacom/fantasi) Omarchy හි [දේශීය මොඩල්](32-ai.md#local-models) සමඟ ඔබේම යන්ත්‍රයේ පින්තූර, වීඩියෝ ක්ලිප් සහ ගීත සාදනවා. පින්තූරයක් විස්තර කර එය දිස්වන හැටි බලන්න, ඉන්පසු වෙනස් විය යුතු දේ කියා එය වෙනස් කරන්න.

![පැත්තෙන් පෙර ප්‍රතිඵල සමඟ ජනනය කළ රූපයක් පෙන්වන Fantasi](images/guis-fantasi.webp)

ඔබ Fantasi පටන් ගන්නේ Omarchy මෙනුව හරහායි (`Super + Space`).

### Flowtunes

[Flowtunes](https://github.com/omacom/flowtunes) ඔබ තෝරන ප්‍රභේදයේ නිමාවක් නැති සංගීතය වාදනය කරනවා, ඔබේම යන්ත්‍රයේ දේශීය සංගීත මොඩලයෙන් සාදන ලද.

![තරංග ආකාරයක් සහ වාදන පාලන සමඟ lo-fi තනුවක් වාදනය කරන Flowtunes](images/guis-flowtunes.webp)

ඔබ Flowtunes පටන් ගන්නේ Omarchy මෙනුව හරහායි (`Super + Space`).

## බෙදාගැනීම සහ පණිවිඩ යැවීම

### LocalSend

[LocalSend](https://localsend.org/) Apple හි AirDrop වැනි, යෙදුම ධාවනය වන එකම ජාලයේ වෙනත් උපාංග වෙත ගොනු යැවීමට ඔබට ඉඩ දෙනවා. කෙසේ වෙතත් එය cross-platform ය, ඉතින් ඔබට Windows, macOS, Android, iOS, සහ ඇත්තෙන්ම Linux වෙත සහ ඉන් ගොනු යැවිය හැකියි.

ඔබට Share මෙනුව `Super + Ctrl + S` මත හෝ Omarchy මෙනුවේ _Trigger > Share_ යටතේ විවෘත කළ හැකියි. එය ඔබට විකල්ප හතරක් දෙනවා:

- **Clipboard** ඔබ පිටපත් කළ ඕනෑම දෙයක් පෙළ ගොනුවක් ලෙස යවනවා. ඔබටම email නොකර සබැඳියක් හෝ කොටසක් ඔබේ දුරකථනයට ගැනීමට කදිමයි.
- **File** ඔබට එකවර කිහිපයක් තෝරාගත හැකි ගොනු තෝරනය විවෘත කරනවා.
- **Folder** මුළු ඩිරෙක්ටරියක්ම යවනවා.
- **Receive** වෙනත් උපාංගයකට ඔබට යමක් යැවිය හැකි වන පරිදි LocalSend නිසි ලෙස විවෘත කරනවා.

එම දෙයම ටර්මිනලයෙන් `omarchy share clipboard`, `omarchy share file [path]`, සහ `omarchy share folder [path]` සමඟ ක්‍රියා කරනවා. Path එක අතහරින්න, ඔබට තෝරනය ලැබෙනවා.

ඔබට ගොනු කළමනාකරුගෙන් කෙලින්ම ද යැවිය හැකියි: Files හි ඕනෑම තේරීමක් right-click කර LocalSend සමඟ එය බෙදාගන්න.

Omarchy හි firewall එක LocalSend හි port එක හැර පෙරනිමියෙන් වසා ඇති බැවින්, මෙය නව ස්ථාපනයක පෙට්ටියෙන් පිටතම ක්‍රියා කරනවා. බලන්න [ආරක්ෂාව](49-security.md).

### Signal

[Signal](https://signal.org/) end-to-end සංකේතනය කළ පණිවිඩකරණයේ පුරෝගාමියා වන අතර, විශාල තාක්ෂණික සමාගම් සමූහයකින් නොයෑමට කැමති ඕනෑම කෙනෙකුට හොඳ සන්නිවේදන විකල්පයකි.

ඔබ Signal පටන් ගන්නේ `Super + Shift + G` සමඟයි. එය මූලික ස්ථාපනයේ කොටසක් නොවේ, ඉතින් ඔබ පළමු වරට එය එබූ විට, එය ඔබ වෙනුවෙන් ස්ථාපනය කිරීමට Omarchy ඉදිරිපත් වෙනවා (එය Omarchy මෙනුවේ _Install > Service_ යටතේ ද තිබෙනවා).

## උපයෝගතා සහ ක්‍රීඩා

### Omacalc

[Omacalc](https://github.com/omacom-io/omacalc) යනු පාවෙන කවුළුවක විවෘත වන Omarchy හිම ගණක යන්ත්‍රයයි.

ඔබ Omacalc පටන් ගන්නේ `Super + Shift + Q` සමඟයි (හෝ ඔබේ යතුරු පුවරුවේ එකක් තිබේ නම් ගණක යන්ත්‍ර යතුර).

### Aether

[Aether](https://github.com/bjarneo/aether) යනු පසුබිම් රූපයකින් වර්ණ උපුටා ගෙන ඒවා සම්පූර්ණ, සංගත තේමාවක් බවට පත් කළ හැකි තේමාකරණ යෙදුමකි. [ඔබේම තේමාවක් සෑදීමට](43-making-your-own-theme.md) ඇති පහසුම ක්‍රමය එයයි.

ඔබ Aether පටන් ගන්නේ Omarchy මෙනුව හරහායි (`Super + Space`).

### Game Vibes

Omarchy මෙනුවේ (`Super + Space`) Game Vibes යනු Omarchy හි කුඩා ක්‍රීඩා ජීවත් වන ස්ථානයයි. එක් එක් ක්‍රීඩාව ඔබේ තේමාව අනුගමනය කරන තනි වෙබ් පිටුවකි:

![Cards තෝරාගෙන දකුණු පස තවත් ක්‍රීඩා සමඟ Game Vibes දියත් කරන්නා](images/guis-game-vibes.webp)

- **Checkmate** යනු මිතුරෙකුට හෝ බිල්ට්-ඉන් ප්‍රතිවාදියාට එරෙහිව 3D චෙස් ක්‍රීඩාවකි.
- **Cards** යනු Klondike solitaire යි.
- **Death Wish** යනු කරු සහ කියත් පිරුණු කාමර දහයක pixel-නිවැරදි platformer ක්‍රීඩාවකි.
- **Neon Swarm** යනු arcade වෙඩික්කාර ක්‍රීඩාවකි.

Game Vibes සම්පූර්ණ තිරයෙන් විවෘත වෙනවා: `Super + F` එය කවුළුවක් කරනවා, `Super + W` එය වසනවා.

| යතුර | ක්‍රියාව |
| --- | --- |
| ඊතල සහ `Return` | ක්‍රීඩාවක් තෝරන්න |
| ක්‍රීඩාවක මාතෘකා තිරයෙන් `Esc`, හෝ එය විරාම කර තිබියදී `Q` | ලැයිස්තුවට ආපසු එන්න |
| ලැයිස්තුවේ `N` | ඔබේ [agent](32-ai.md) සමඟ නව ක්‍රීඩාවක් පටන් ගන්න |
| ක්‍රීඩාවක් මත `V` | agent chat එක අසලින් එය විවෘත කර සජීවීව එය මත වැඩ කරගෙන යන්න |

ඔබ agent කෙනෙකු සමඟ සාදන ක්‍රීඩා ද මෙහි පෙන්වනවා: agents පැනලයේ _Make something cool > Game_ තෝරා එකක් විස්තර කරන්න, හෝ දැනටමත් Game Vibes හි ඇති ක්‍රීඩාවක් නම් කර එය මත වැඩ කරගෙන යන්න. Agent එය `~/Games/vibes` වෙත පිටපත් කරනවා, එහි එය වෙනස් කිරීමට ඔබගේයි, එය අවසන් වූ විට එය විවෘත කරනවා. `omarchy games vibes copy <game>` සමඟ ඔබටම එම පිටපත සාදාගත හැකියි.

වෙනත් කෙනෙකු බෙදාගන්නා ක්‍රීඩාවක් තේමාවක් මෙන් ස්ථාපනය වෙනවා: _Install > Gaming > Game Vibes_ තෝරා එහි git ලිපිනය අලවන්න, හෝ `omarchy games vibes install <git-repo-url>` ධාවනය කරන්න. _Remove > Gaming_ එකක් නැවත ඉවත් කරනවා, _Update > Game Vibes Games_ නව අනුවාද ලබාගන්නවා. ක්‍රීඩා Omarchy සමඟ එන three.js පිටපත භාවිත කරනවා, ඉතින් ඒවා සම්බන්ධතාවයක් නොමැතිව ක්‍රීඩා කරනවා.
