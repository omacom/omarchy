# ආරක්ෂාව

Omarchy ආරක්ෂාව අතිශය බැරෑරුම් ලෙස සලකයි. මෙය ඔබට _සැබෑ ලෝකයේ_ _සැබෑ වැඩ_ කිරීමට භාවිත කළ හැකි මෙහෙයුම් පද්ධතියක් වීමට අදහස් කෙරේ, එහිදී laptop එකක් නැති වීම ආරක්ෂක හදිසි අවස්ථාවකට තුඩු දිය නොහැක. පෙට්ටියෙන් පිටතට ගත් විගසම, ඔබ කිසිවක් සැකසීමට අවශ්‍ය නොවන පරිදි:

- **වත්මන් Omarchy ISO එක ඔබේ පද්ධතිය සහ ගොනු සංකේතනය කරයි.** එය සම්මත Linux තැටි සංකේතනය වන LUKS භාවිත කරයි. ඔබේ පරිගණකය නැති වුවහොත් හෝ සොරකම් කළහොත් ඔබේ තැටි මුරපදය ඔබේ ගොනු ආරක්ෂා කරයි. පැරණි ස්ථාපන සංකේතනයකින් තොරව සකසා තිබෙන්නට පුළුවන.
- **firewall එක සක්‍රියයි.** ගෘහ ජාලයකට අවශ්‍ය සුළු ප්‍රමාණය හැර සියලු ඇතුළු වන ගමනාගමනය අවහිර කෙරේ. [firewall එක](#the-firewall) බලන්න.
- **ආරක්ෂක නිවැරදි කිරීම් ඉක්මනින් ලැබේ.** Omarchy ගොඩනගා ඇති බෙදාහැරීම වන Arch යනු rolling බෙදාහැරීමක් බැවින්, ඕනෑම අවදානමක් සඳහා නිවැරදි කිරීමක් එය ඇසුරුම් කළ වහාම ලබා ගත හැක. `omarchy update` ධාවනය කරන්න, එවිට එය ඔබට ලැබේ.
- **ඔබේ මෘදුකාංග පැමිණෙන්නේ කෙටි මූලාශ්‍ර ලැයිස්තුවකිනි.** [ඔබේ මෘදුකාංග පැමිණෙන්නේ කොතැනින්ද](#where-your-software-comes-from) බලන්න.

මෙම පරිච්ඡේදයේ ඉතිරිය ඔබ වෙනස් කළ හැකි දේ ගැන වේ: ඔබේ මුරපද, යන්ත්‍රය ඒවා ඉල්ලන්නේ කවදාද, යන්ත්‍රයක් අන් අතට දෙන්නේ කෙසේද, සහ Secure Boot. ඇඟිලි සලකුණු සහ FIDO2 පිවිසුම සඳහා, [hardware authentication](38-hardware-authentication.md) බලන්න.

## ඔබේ මුරපද වෙනස් කිරීම

සංකේතනය කළ ස්ථාපනයකට මුරපද දෙකක් ඇත: එකක් ආරම්භයේදී ධාවකය අගුළු හරියි, අනෙක පිවිසීමට සහ `sudo` සඳහා වේ. Setup ඒවා එකම එක බවට පත් කරයි, සහ Omarchy මෙනුවේ (`Super + Space`) _Update > Password_ ඒ දෙකම එකට වෙනස් කරයි, එබැවින් ඒවා එකම ලෙස පවතී. එය වත්මන් ධාවක මුරපදය, පසුව නව එක ඉල්ලයි, ධාවකයේ එක වෙනස් කරයි, පසුව ඔබේ පිවිසුම් මුරපදය එයට ගැලපෙන පරිදි සකසයි.

- ධාවක සංකේතනය නොමැති යන්ත්‍රයක, එය වෙනස් කරන්නේ ඔබේ පිවිසුම් මුරපදය පමණි.
- වෙනසකට බාධා වුවහොත්, නැවත _Update > Password_ ධාවනය කරන්න. එය දැන් ධාවකය අගුළු හරින මුරපදය ඉල්ලයි, වෙනස අවසන් කරයි, සහ ඔබේ පිවිසුම් මුරපදය එයට සකසයි.
- වෙනත් සංකේතනය කළ ධාවකයක මුරපදය වෙනස් කිරීමට, terminal එකක `omarchy drive password` ධාවනය කරන්න.

## මුරපදයෙන් තොර sudo

ඇතැම් විට ඔබට `sudo` විමසීම නැවැත්වීමට අවශ්‍ය වේ, බොහෝ විට AI agent කෙනෙක් ඔබට දීර්ඝ කාලයක් පද්ධති වැඩ කරමින් සිටින විට. _Setup > Security > Passwordless Sudo_ ප්‍රවේශයට කොපමණ කාලයක් ඉඩ දිය යුතුදැයි අසයි: **විනාඩි 15**, **පැය 1**, **දින 1**, හෝ **ස්ථිරවම**. ප්‍රවේශය සක්‍රියව තිබෙන අතරතුර ඉහළ තීරුවේ අනෙකුත් දර්ශකයන් අසල රතු අනතුරු ඇඟවීමේ නිරූපකයක් දිස් වේ. ප්‍රවේශය අක්‍රිය කිරීමට එය ක්ලික් කරන්න හෝ විධානය නැවත ධාවනය කරන්න. ඔබට `omarchy security passwordless sudo 30` සමඟ ඔබේම විනාඩි ගණන (1 සිට 1440 දක්වා) දිය හැක, හෝ `omarchy security passwordless sudo permanent` භාවිත කළ හැක.

කාලානුරූප ප්‍රවේශය ස්වයංක්‍රීයව කල් ඉකුත් වේ, අවසාන දිනය පසු කළ suspend එකකින් නැවත ආරම්භ කළ වහාම ද ඇතුළුව. පරිගණකය නැවත ආරම්භ කිරීම එය කලින් අවසන් කරයි. ස්ථිර ප්‍රවේශය නැවත ආරම්භ කිරීම් වලින් පසුවත් පවතින අතර ඔබ එය අක්‍රිය කරන තෙක් සක්‍රියව පවතී.

Omarchy update එකක් කාලානුරූප ප්‍රවේශය කලින් අවසන් කළ හැක. තවද විධානය බලය පැවරීමේ හෝ පිරිසිදු කිරීමේ දෝෂයක් වාර්තා කරන්නේ නම්, නැවත උත්සාහ කිරීමට පෙර එය විසඳන්න: දෝෂයක් යනු මුරපදයෙන් තොර ප්‍රවේශය අක්‍රිය බව නොවේ.

මෙය ගැන පැහැදිලි අදහසක් තබා ගන්න: එය සක්‍රියව තිබෙන අතරතුර, ඔබේ පරිශීලකයා ලෙස ක්‍රියාත්මක වන ඕනෑම දෙයකට විමසීමකින් තොරව root ලෙස ඕනෑම දෙයක් කළ හැක. එයම මුළු අරමුණම වේ, එයම මුළු අවදානමම වේ.

## මුරපදයෙන් තොර පිවිසුම

ඇතැම් යන්ත්‍ර තැටි මුරපදය ටයිප් කිරීමට කිසිවෙක් එහි නොමැතිව ආරම්භ විය යුතු වේ: දුරස්ථ යන්ත්‍රයක්, ගෘහ සේවාදායකයක්, හෝ ඔබ agent කෙනෙකුට භාර දුන් එකක්. _Setup > Security > Passwordless Login_ තැටිය අගුළු හරින යතුරක් boot image එක තුළ තබයි, එබැවින් යන්ත්‍රය ඔබේ desktop එකටම කෙළින්ම ආරම්භ වේ, **ඊළඟ ආරම්භය** සඳහා, **ඊළඟ ආරම්භ 3** සඳහා, හෝ **සැමවිටම**. නින්දෙන් අවදි වීමේදී ද ඔබේ මුරපදය විමසීම නවතී. එය අක්‍රිය කිරීමට එය නැවත ධාවනය කරන්න, එමගින් යතුර තැටියෙන් ඉවත් වේ.

එය සක්‍රියව තිබෙන අතරතුර, යමෙක් එය රැගෙන ගියහොත් සංකේතනය තවදුරටත් යන්ත්‍රය ආරක්ෂා නොකරයි: යතුර එයත් සමඟ ගමන් කරයි. ඔබට එය අවශ්‍ය කාලය සඳහා පමණක් එය සක්‍රිය කරන්න. (එවැනි යන්ත්‍ර අතින් ස්පර්ශ නොකර ස්ථාපනය කිරීම සඳහා, [unattended installs](06-unattended-installs.md) බලන්න.)

## SSH agent

ඔබේ SSH යතුරට passphrase එකක් තිබේ නම්, ඔබ `ssh` හෝ `git push` කරන සෑම අවස්ථාවකම එය ඔබෙන් අසනු ලැබේ. SSH agent කෙනෙක් අගුළු හැරිය යතුර ඔබට තබා ගනී, එබැවින් ඔබ passphrase එක එක් වරක් ටයිප් කරයි. Omarchy පෙට්ටියෙන් පිටතට ගත් විගස එකක් ධාවනය නොකරයි, නමුත් එය සක්‍රිය කිරීම එක් පියවරකි:

1. Omarchy මෙනුවේ _Setup > Security > SSH Agent_ තෝරන්න.
2. ඉවත් වී නැවත පිවිසෙන්න, එවිට සෑම app එකක්ම ඒ ගැන දනී.

ඔබ passphrase එකක් ඇති යතුරක් පළමු වරට භාවිත කරන විට, සංවාදයක් එය අසයි, ඔබෙන් නැවත නොඅසන පරිදි එය ඔබේ keyring එකේ මතක තබා ගැනීමේ විකල්පය සමඟ.

එය අක්‍රිය කිරීමට, _Remove > Services > SSH Agent_ තෝරන්න, සහ ඉවත් වී නැවත පිවිසෙන්න.

ඔබ ඔබේ SSH යතුරු සඳහා 1Password භාවිත කරන්නේ නම්, ඔබට මෙය අවශ්‍ය නොවේ. 1Password ට තමන්ගේම agent කෙනෙක් සිටී.

## firewall එක

firewall එක පෙරනිමියෙන් සක්‍රියව ඇති අතර සියලු ඇතුළු වන ගමනාගමනය අවහිර කරයි, ව්‍යතිරේක කිහිපයක් සමඟ:

| ඇතුළට ඉඩ දෙන්නේ | ඇයි |
| --- | --- |
| Port 53317 | [LocalSend](https://localsend.org/) ගොනු බෙදා ගැනීම |
| Multicast DNS (port 5353) | ඔබේ ජාලයේ මුද්‍රණ යන්ත්‍ර සහ අනෙකුත් උපාංග එකිනෙකා සොයා ගැනීමට ඉඩ දෙයි. එය එහි ඔබේ පරිගණකයේ නම ද නිවේදනය කරයි. |
| Ping, DHCP, සහ UPnP discovery | ඔබේ router එකෙන් ලිපිනයක් ලබා ගැනීම ඇතුළුව UFW හි සම්මත අවසර |
| Docker containers වලින් DNS විමසුම් | Docker එහි containers වලට දෙන පෞද්ගලික ලිපින පරාසයන්ගෙන්, පරිගණකයේම resolver එක වන Docker bridge ලිපිනයේදී (172.17.0.1) පමණක් පිළිගැනේ |

ඔබ විවෘතව තිබෙනු ඇතැයි අපේක්ෂා කළ හැකි තවත් දේවල් දෙකක් අගුළු දමා ඇත:

- **SSH අක්‍රියයි** ඔබ _Setup > Security > SSHD_ හරහා එය සක්‍රිය කරන තෙක්, එය ඔබේ SSH යතුරට බලය පවරයි, මුරපද පිවිසුම් අක්‍රිය කරයි, සහ ඉන් පසුව පමණක් port 22 විවෘත කරයි (brute force වලට එරෙහිව අනුපාතය සීමා කර ඇත).
- **Docker ට අහම්බෙන් ලෝකයට ports විවෘත කළ නොහැක.** Omarchy ඔබේ containers නිරාවරණය වීමෙන් තබා ගැනීමට [ufw-docker](https://github.com/chaifeng/ufw-docker) සැකසුම භාවිත කරයි.

## ඔබේ මෘදුකාංග පැමිණෙන්නේ කොතැනින්ද

පෙරනිමියෙන්, Omarchy රඳා පවතින්නේ Arch හිම core/extra/multilib repositories (ARM යන්ත්‍රවල Arch Linux ARM හි) සහ එහිම Omarchy Package Repository එකෙන් ලැබෙන පැකේජ මත පමණි. ඔබට AUR එකෙන් මෘදුකාංග ස්ථාපනය කළ හැක, නමුත් මූලික ස්ථාපනය එසේ නොකරයි. තෙවන පාර්ශවීය browsers වැනි වෛකල්පික ස්ථාපන කිහිපයක් පමණක් AUR එකෙන් ලබා ගනී.

Omarchy හි බෙදාහැරීමේ යටිතල පහසුකම් (ISOs, Omarchy පැකේජ, Arch mirror එක) Cloudflare හි CDN එකේ, එහි DDoS ආරක්ෂාව පිටුපස ධාරණය කරනු ලබන අතර, එය ලබා ගත හැකි ලෙස තබා ගනී. සියල්ල අත්සන් කර ඇත, [signing keys](#signing-keys) බලන්න.

## ඔබ දැනටමත් භාවිත කළ යන්ත්‍රයක් අන් අතට දීම

ඔබ ඔබේ යන්ත්‍රය වෙනත් කෙනෙකුට භාර දෙන්නේ නම්, ඔබට එය නැවත ස්ථාපනය කිරීමට අවශ්‍ය නොවේ. Omarchy මෙනුවේ _Remove > Factory Reset_ ධාවනය කරන්න, තහවුරු කිරීමට `reset` ටයිප් කරන්න, අසන්නේ නම් ඔබේ ධාවක සංකේතන මුරපදය ඇතුළත් කරන්න, සහ නැවත ආරම්භ කරන්න.

එය සෑම පරිශීලක ගිණුමක්ම සහ `/home` හි ඇති සියල්ලම අතුගා දමයි, ස්ථාපනයෙන් පසු ඔබ කළ සියලු පැකේජ සහ පද්ධති වෙනස්කම් ඉවත් කරයි, සහ යන්ත්‍රයේ අනන්‍යතාවය ඉවත් කරයි: ජාල සම්බන්ධතා, host keys, සහ සියල්ල. නැවත ආරම්භ වන්නේ පළමු ආරම්භයේ setup wizard එක වන අතර, එහි නව හිමිකරුට තමන්ගේම නමක් සහ මුරපදයක් ඇතුළත් කිරීමට සූදානම්ව ඇත, එය සංකේතනය කර ඇත්නම් ධාවකය ද අගුළු හරියි.

ඉස්සෙල්ලා දැනගත යුතු දේවල් තුනක්:

- එය ක්‍රියා කරන්නේ ස්ථාපකය ගන්නා baseline [snapshot](48-system-snapshots.md) එක ප්‍රතිස්ථාපනය කිරීමෙනි, එබැවින් එය ලබා ගත හැක්කේ Omarchy ISO එකෙන් ස්ථාපනය කළ යන්ත්‍රවල පමණි.
- Factory reset යනු ආරක්ෂිත මකා දැමීමක් නොවේ. සංකේතනය නොකළ ධාවකයක එය ඔබේ ගොනු මකයි, සහ සංකේතනය කළ එකක එය එහි තිබූ දේ නැවත සංකේතනය නොකර මුරපදය වෙනස් කරයි. දත්ත සංවේදී වූයේ නම්, නැවත ස්ථාපනය කර යන්ත්‍රය භාර දීමට පෙර ධාවක නිෂ්පාදකයාගේ ආරක්ෂිත මකා දැමීමේ ක්‍රියාපටිපාටිය භාවිත කරන්න.
- ඔබ Secure Boot සක්‍රිය කළේ නම්, reset කිරීමට පෙර [turn it off](#turn-off-secure-boot) කරන්න. Secure Boot සඳහා systemd-boot වෙත ගෙන ගිය යන්ත්‍රයක් එහි මුල් bootloader එකටම ආපසු යයි, එබැවින් එහි ඊළඟ හිමිකරු ආරම්භයේ සිට Secure Boot සකසයි.

## අත්සන් කිරීමේ යතුරු

සෑම Omarchy ISO එකක්ම සහ පැකේජයක්ම අත්සන් කර ඇත, එබැවින් ඔබ බාගත කළ දේ Omarchy ප්‍රකාශයට පත් කළ දේ බව ඔබට පරීක්ෂා කළ හැක. සියලු ISO අත්සන් සහ Omarchy repo පැකේජ සඳහා පොදු යතුර `40DFB630FF42BCFFB047046CF0134EE680CAC571` වේ ([openpgp.org හිදී සත්‍යාපනය කරන්න](https://keys.openpgp.org/search?q=pkgs%40omarchy.org)). `omarchy/omarchy-keyring` පැකේජයේ ද එය අඩංගු වන අතර, අනාගත යතුරු වෙනසක් ඔබේ යන්ත්‍රය වෙත ළඟා වන්නේ එලෙසිනි.

ඕනෑම ISO නිකුතුවක් සඳහා අත්සන එහි URL එකට `.sig` එකතු කිරීමෙන් ඔබට සොයා ගත හැක, උදාහරණයක් ලෙස `https://iso.omarchy.org/omarchy-x.x.x-x86.iso.sig`, `https://iso.omarchy.org/omarchy-x.x.x-aarch64.iso.sig`, හෝ `https://iso.omarchy.org/omarchy-x.x.x-snapdragon.iso.sig`. China සංස්කරණයේ ISOs ඒ වෙනුවට `omarchy-cn` වලින් ආරම්භ වේ, උදාහරණයක් ලෙස `https://iso.omarchy.cn/omarchy-cn-x.x.x-x86.iso.sig`.

## Secure Boot

Secure Boot ඔබේ පරිගණකය එය ආරම්භ කිරීමට පෙර bootloader එක (Omarchy ආරම්භ කරන කුඩා වැඩසටහන) සහ kernel එක අත්සන් කර ඇත්දැයි පරීක්ෂා කරයි, එබැවින් ආරම්භයේදී විකෘති කරන ලද කිසිවක් පූරණය විය නොහැක. ඔබට එදිනෙදා භාවිතය සඳහා එය අවශ්‍ය නොවේ, නමුත් [Fortnite](23-gaming.md#fortnite) වැනි ඇතැම් ක්‍රීඩා වලට එය අවශ්‍ය වේ.

එය බොහෝ Intel සහ AMD PCs වල, සහ TPM 2.0, ARM SMMU, සහ අත්සන් කළ ARM64 kernel එක (`linux-omarchy-efi-signed`, සහාය දක්වන Snapdragon laptops වැනි) ඇති UEFI ARM64 යන්ත්‍රවල ක්‍රියා කරයි. එය Macs, Raspberry Pi, Steam Deck, HP ZBook Ultra G3a 16, හෝ TPM 2.0 හෝ UEFI Secure Boot යතුරු කළමනාකරණය නොමැති ARM යන්ත්‍රවල ලබා ගත නොහැක. ZBook එකට Secure Boot සමඟ ගැටෙන නින්ද සඳහා විසඳුමක් අවශ්‍ය වේ.

එය සැකසීමට පහසුම ක්‍රමය Omarchy මෙනුවේ (`Super + Space`) _Setup > Security > Secure Boot_ වන අතර, එය පහත සියල්ල හරහා ඔබව ගෙන යන අතර සෑම නැවත ආරම්භයකින් පසුවම නැවත විවෘත වේ. එම මෙනු අයිතමය එහි නොමැති නම්, Secure Boot මෙම ස්ථාපනයේ ලබා ගත නොහැක. පහත පියවර අතින් කරන ලද එම දේම වේ.

පියවර කිහිපයක් ඔබේ UEFI සැකසුම් තුළ, කලින් BIOS ලෙස හැඳින්වූ firmware setup තිරය තුළ සිදු වේ. `systemctl reboot --firmware-setup` එයටම කෙළින්ම නැවත ආරම්භ කරයි.

### ඔබ ආරම්භ කිරීමට පෙර

ඔබ අත්හරින්නේ කුමක්දැයි දැන ගන්න:

- Secure Boot සක්‍රියව තිබෙන අතරතුර Hibernation ක්‍රියා නොකරයි.
- ඇතැම් පැරණි snapshots ප්‍රතිස්ථාපනය කළ නොහැක.

පසුව මේවායින් එකිනෙක පරීක්ෂා කරන්න:

- **BitLocker සමඟ Windows?** ඔබේ UEFI සැකසුම් තුළ කිසිවක් වෙනස් කිරීමට පෙර [Suspend BitLocker](#windows-and-bitlocker) කරන්න.
- **යාවත්කාලීනද?** `omarchy update` ධාවනය කරන්න සහ එය අසන්නේ නම් නැවත ආරම්භ කරන්න.
- **TPM 2.0 සහ IOMMU සක්‍රියද?** ඔබේ UEFI සැකසුම් තුළ, ඔබේ පරිගණකයේ ආරක්ෂක chip එක (බොහෝ විට Intel PTT හෝ AMD fTPM ලෙස හැඳින්වේ) වන **TPM 2.0**, සහ උපාංගවලට මතකයේ ළඟා විය හැකි දේ වටා වැටක් දමන **IOMMU** (Intel VT-d හෝ AMD-Vi) සක්‍රිය කරන්න.
- **ඔබට Secure Boot යතුරු ඉවත් කළ හැකිද?** ඔබේ UEFI සැකසුම් ඔබට එයට ඉඩ දිය යුතු වේ. බොහෝ Razer Blades වැනි ඇතැම් laptops වලට එය කළ නොහැක, සහ තවම Secure Boot භාවිත කළ නොහැක.
- **MBR තැටියක් සමඟ තවමත් Limine මතද?** Omarchy ට Secure Boot සඳහා systemd-boot වෙත මාරු වීමට පෙර, ඔබේ EFI system partition එක තබා ඇති තැටිය GPT භාවිත කළ යුතු වේ. එය MBR (`dos`) සොයා ගන්නේ නම් මාරුව වෙනස්කම් කිරීමට පෙර නවතී.
- **කුමන bootloader ද?** `omarchy boot backend` ධාවනය කරන්න. එය `limine` යැයි කියන්නේ නම්, ඔබ පහත පියවර වෙනුවට මෙනුව භාවිත කළ යුතු වේ, මන්ද එය මුලින්ම ඔබේ පරිගණකය Secure Boot ට අවශ්‍ය bootloader එක වන systemd-boot වෙත ගෙන යන බැවිනි. එයට නැවත ආරම්භ කිරීම් දෙකක් ගත වන අතර එය පසු හැරවිය නොහැක. මෙම ගෙනයාම ඔබේ පැරණි snapshots මකයි, සහ Windows boot මෙනුවෙන් අතුරුදහන් විය හැක, එබැවින් ඔබ ආරම්භ කිරීමට පෙර ඔබේ පරිගණකයේම boot මෙනුවට Windows ආරම්භ කළ හැකි බවට වග බලා ගන්න.

### Secure Boot සක්‍රිය කිරීම

1. ඔබේ පරිගණකය සූදානම් දැයි පරීක්ෂා කරන්න.

   ```bash
   sudo omarchy boot secure --check
   ```

   එය කිසිවක් මුද්‍රණය නොකරන්නේ නම්, ඔබ සූදානම්ය. එය ගැටලුවක් වාර්තා කරන්නේ නම්, එය නිවැරදි කරන්න ([Troubleshooting](#troubleshooting) බලන්න) සහ පරීක්ෂාව නැවත ධාවනය කරන්න.

2. ඔබ දැනටමත් Omarchy Secure Boot සකසා එහි යතුරු තබා ගෙන ඇත්නම්, හෝ ඔබ ඔබේ යතුරු `sbctl` සමඟ කළමනාකරණය කරන්නේ නම්, පියවර 3 ට මඟ හරින්න. ඔබ වෙනත් අභිරුචි Secure Boot යතුරු මත රඳා පවතින්නේ නම්, මෙහි නවතින්න සහ එම යතුරු කළමනාකරණය කරන කවුරුන් සමඟදැයි පරීක්ෂා කරන්න. ඒවා ඉවත් කිරීම වෙනත් මෙහෙයුම් පද්ධතියක් ආරම්භ වීම නැවැත්විය හැක. එසේ නොමැති නම්, `systemctl reboot --firmware-setup` සමඟ ඔබේ UEFI සැකසුම් තුළට නැවත ආරම්භ කරන්න, පහත වගුවේ පෙන්වා ඇති පරිදි සියලු Secure Boot යතුරු ඉවත් කරන්න, පසුව සුරකින්න සහ පිටත් වන්න.

3. නැවත Omarchy තුළ, Secure Boot යතුරු ඇතුළත් කරන්න:

   ```bash
   sudo omarchy boot secure enable
   ```

   Snapdragon X2 HP OmniBook Ultra 14 එකේ, `systemctl reboot --firmware-setup` සමඟ UEFI සැකසුම් තුළටම කෙළින්ම නැවත ආරම්භ කරන්න සහ Omarchy ආරම්භ කිරීමට පෙර **Secure Boot** **Enabled** ලෙස සකසන්න. **Clear All Secure Boot Keys** කිරීමෙන් වහාම පසු පළමු ආරම්භයේදී, HP firmware එකට අලුතින් ඇතුළත් කළ යතුරු එක් වරක් අතුගා දැමිය හැක (UEFI තුළට කෙළින්ම ඇතුළු වන විට පවා); UEFI තවමත් **Platform Key: Not Enrolled** පෙන්වන්නේ නම්, සුරැකීමකින් තොරව පිටත් වන්න, තවත් වරක් නැවත ඇතුළත් කරන්න, පසුව UEFI තුළ **Secure Boot** සක්‍රිය කරන්න. අනෙකුත් ආකෘතිවල, සාමාන්‍ය පරිදි නැවත ආරම්භ කරන්න.

4. බොහෝ පරිගණක මෙයින් පසු තනිවම Secure Boot සක්‍රිය කරයි. ඔබේ එක එසේ නොකරන්නේ නම්, ඔබේ UEFI සැකසුම් තුළ එය සක්‍රිය කරන්න. ASUS boards වල, **OS Type** එක **Windows UEFI Mode** ලෙස ද සකසන්න.

5. එය ක්‍රියාත්මක වන බව පරීක්ෂා කරන්න. සෑම පේළියක්ම `PASS` යැයි කිව යුතු වේ:

   ```bash
   sudo omarchy boot secure status
   ```

6. ඔබ BitLocker අත්හිටෙව්වේ නම්, Windows තුළට ආරම්භ වී [turn it back on](#windows-and-bitlocker) කරන්න.

### Secure Boot යතුරු ඉවත් කිරීම

**සියලු** යතුරු ඉවත් කරන විකල්පය තෝරන්න. **Restore Factory Keys**, **Reset All Keys**, හෝ **Reset BIOS Defaults** තෝරන්න එපා. මෙනු නම් ආකෘති අතර වෙනස් වේ, එබැවින් ඔබට එය සොයා ගත නොහැකි නම් ඔබේ පරිගණකයේ අත්පොත පරීක්ෂා කරන්න.

| සන්නාමය | එය සොයා ගන්නේ කොතැනද |
|---|---|
| **Dell / Alienware** | _Boot Configuration > Secure Boot > Expert Key Management_: **Custom Mode** සක්‍රිය කරන්න, පසුව **Delete All Keys**. Custom Mode සක්‍රියව තබන්න. graphics card එකක් ඇති desktop එකක ආරම්භයේදී තිරය කළු වී පවතින්නේ නම්, ඒ වෙනුවට monitor එක motherboard එකට සම්බන්ධ කරන්න. |
| **Lenovo / ThinkPad** | _Security > Secure Boot_: **Clear All Secure Boot Keys**. ඇතැම් ආකෘතිවල, **Reset to Setup Mode** ඒ සියල්ල ඉවත් නොකරයි. |
| **ASUS** | _Boot > Secure Boot_: **Secure Boot Mode** **Custom** ලෙස සකසන්න, පසුව _Key Management > Clear Secure Boot Keys_. |
| **MSI** | _Settings > Security > Secure Boot_: **Secure Boot Mode** **Custom** ලෙස සකසන්න, **Provision Factory Default Keys** අක්‍රිය කරන්න, පසුව _Key Management > Delete All Secure Boot Variables_. |
| **Gigabyte / AORUS** | _Boot > Secure Boot_: **Secure Boot Mode** **Custom** ලෙස සකසන්න, පසුව _Key Management > Reset to Setup Mode_. එය **Reset without saving** කිරීමට ඉදිරිපත් කරන්නේ නම් නැතැයි පිළිතුරු දෙන්න. |
| **ASRock** | _Security > Secure Boot_: **Secure Boot Mode** **Custom** ලෙස සකසන්න, පසුව _Key Management > Clear Secure Boot Keys_. |
| **HP / OMEN** | _Security > Secure Boot Configuration_ (හෝ OmniBook එකේ _Boot Options_): **Clear All Secure Boot Keys**, පසුව ඔබ නැවත ආරම්භ කරන විට තහවුරු කරන්න. |
| **Framework** | _Security > Secure Boot > Erase all Secure Boot Settings_. **Enforce Secure Boot** සක්‍රියව තබන්න. |

### Windows සහ BitLocker

BitLocker යනු Windows හි තැටි සංකේතනය වන අතර, boot සැකසුම වෙනස් වන විට එය එහි recovery යතුර ඉල්ලා සිටිය හැක. එබැවින් ඔබ BitLocker සමඟ Windows ද භාවිත කරන්නේ නම්, ඔබ Secure Boot සකසන අතරතුර එය අත්හිටුවන්න. (මෙහි අත්හිටුවීම ප්‍රමාණවත් වේ. Omarchy Windows අසල ස්ථාපනය කිරීම වෙනස් වේ: ඒ සඳහා, BitLocker [turned off completely](04-dual-boot-install.md#bitlocker) කළ යුතු වේ.)

පළමුව, ඔබේ ඉලක්කම් 48 recovery යතුර මෙම පරිගණකය නොවන තැනක සුරකින්න. පසුව, කිසිදු UEFI සැකසුමක් වෙනස් කිරීමට පෙර, Windows තුළ administrator ලෙස terminal එකක් විවෘත කර ධාවනය කරන්න:

```powershell
manage-bde -protectors -disable C: -RebootCount 0
```

ඔබ BitLocker නැවත සක්‍රිය කිරීමට සූදානම් වූ විට, ඔබේ පරිගණකයේම boot මෙනුවෙන් Windows ආරම්භ කරන්න සහ administrator terminal එකක මෙය ධාවනය කරන්න.

```powershell
manage-bde -protectors -enable C:
```

### Secure Boot අක්‍රිය කිරීම

1. ඔබ BitLocker සමඟ Windows භාවිත කරන්නේ නම්, පළමුව [suspend it](#windows-and-bitlocker) කරන්න.
2. `systemctl reboot --firmware-setup` සමඟ ඔබේ UEFI සැකසුම් තුළට නැවත ආරම්භ කරන්න සහ **Secure Boot** **Disabled** ලෙස සකසන්න.
3. නැවත Omarchy තුළ, ධාවනය කරන්න:

   ```bash
   sudo omarchy boot secure disable
   ```

4. ඔබ BitLocker අත්හිටෙව්වේ නම්, Windows තුළට ආරම්භ වී [turn it back on](#windows-and-bitlocker) කරන්න.

### දෝෂ නිරාකරණය

| ගැටලුව | විසඳුම |
|---|---|
| පරීක්ෂාව DKMS modules ගැන සඳහන් කරයි | DKMS modules යනු ඔබේ පරිගණකය විසින්ම ගොඩනඟන ලද drivers වන අතර, Secure Boot ට ඒවා පූරණය කළ නොහැක. එය නම් කරන `-dkms` පැකේජය සහ `/var/lib/dkms` හි එහි ඉතිරි ෆෝල්ඩරය ඉවත් කරන්න, හෝ එය Omarchy හි අත්සන් කළ අනුවාදයෙන් ප්‍රතිස්ථාපනය කරන්න, උදාහරණයක් ලෙස `nvidia-open-dkms` සඳහා `linux-omarchy-nvidia-open`. Xbox controllers සඳහා, `omarchy install gaming xbox-controllers` ධාවනය කරන්න. අත්සන් කළ drivers වලට `linux-omarchy` ඔබේ එකම kernel එක වීම අවශ්‍ය වන අතර, යාවත්කාලීන වලින් එය වළක්වා නොතිබිය යුතු වේ. |
| TPM 2.0 නැත | ඔබේ UEFI සැකසුම් තුළ **TPM 2.0** (Intel PTT හෝ AMD fTPM) සක්‍රිය කරන්න. PCR bank සැකසුමක් තිබේ නම්, **SHA-256** තෝරන්න. |
| IOMMU ලබා ගත නොහැක | ඔබේ UEFI සැකසුම් තුළ **Intel VT-d** හෝ **AMD-Vi** සක්‍රිය කරන්න. |
| `iommu.passthrough=0 missing or overridden` | `sudo omarchy boot rebuild` ධාවනය කර නැවත ආරම්භ කරන්න. |
| ඇතුළත් කිරීමේදී `immutable` යතුරු දෝෂයක් | ඔබේ firmware එක විසින් එක් යතුරක් පමණක් ඉවත් කර තිබෙන්නට පුළුවන. ඔබ නව යතුරු සමඟ සකසන්නේ නම්, **සියලු** Secure Boot යතුරු ඉවත් කරන විකල්පය භාවිත කරන්න. |
| නැවත ආරම්භ කිරීමෙන් පසු `SecureBoot=0` | ඔබේ UEFI සැකසුම් තුළ **Secure Boot** සක්‍රිය කරන්න. ASUS boards වල, **OS Type** එක **Windows UEFI Mode** ලෙස ද සකසන්න. |
| `extra signature` දෝෂයක් | `sbctl sign` වැනි වෙනත් මෙවලමක්, Omarchy හි boot ගොනු නැවත අත්සන් කර ඇත. `sudo omarchy boot secure status` ධාවනය කර `sbctl tracking` පේළියේ ලැයිස්තුගත එක් එක් මාර්ගය සඳහා `sudo sbctl remove-file <path>` භාවිත කරන්න. දෝෂය kernel එක නම් කරන්නේ නම්, `sudo pacman -S linux-omarchy` සමඟ එය නැවත ස්ථාපනය කරන්න. එය loader එක නම් කරන්නේ නම්, `sudo pacman -S systemd-boot-omarchy-signed` ධාවනය කරන්න. පසුව `sudo omarchy boot rebuild` ධාවනය කරන්න. Omarchy හි ගොනු මත `sbctl sign` භාවිත කරන්න එපා. |
| Factory reset හෝ snapshot restore ධාවනය වීම ප්‍රතික්ෂේප කරයි | පළමුව [Turn off Secure Boot](#turn-off-secure-boot) කරන්න. |
