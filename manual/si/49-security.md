# ආරක්ෂාව

Omarchy ආරක්ෂාව අතිශයින්ම බැරෑරුම් ලෙස සලකයි. මෙය _සැබෑ ලෝකයේ_ _සැබෑ වැඩ_ කිරීමට ඔබට භාවිත කළ හැකි මෙහෙයුම් පද්ධතියක් වීමට අදහස් කෙරේ, එහිදී laptop එකක් නැති වීම ආරක්ෂක හදිසි අවස්ථාවකට තුඩු දිය නොහැක. කිසිවක් ඔබ විසින් සැකසිය යුතු නැතිව, පෙට්ටියෙන් එළියට ගත් වහාම:

- **වත්මන් Omarchy ISO එක ඔබේ පද්ධතිය සහ ගොනු සංකේතනය කරයි.** එය සම්මත Linux තැටි සංකේතනය වන LUKS භාවිත කරයි. ඔබේ පරිගණකය නැති වුවහොත් හෝ සොරකම් කළහොත් ඔබේ තැටි මුරපදය ඔබේ ගොනු ආරක්ෂා කරයි. පැරණි ස්ථාපන සංකේතනය නොමැතිව සකසා තිබෙන්නට ඇත.
- **firewall එක ක්‍රියාත්මකයි.** නිවසේ ජාලයකට අවශ්‍ය සුළු ප්‍රමාණය හැර, ඇතුළු වන සියලුම ගමනාගමනය අවහිර කෙරේ. [firewall එක](#the-firewall) බලන්න.
- **ආරක්ෂක නිවැරදි කිරීම් ඉක්මනින් ලැබේ.** Omarchy ගොඩනගා ඇති බෙදාහැරීම වන Arch යනු rolling බෙදාහැරීමකි, එබැවින් ඕනෑම අවදානමක් සඳහා නිවැරදි කිරීමක් එය ඇසුරුම් කළ වහාම ලබා ගත හැක. `omarchy update` ධාවනය කරන්න, එවිට එය ඔබට ලැබේ.
- **ඔබේ මෘදුකාංග ලැබෙන්නේ මූලාශ්‍ර කෙටි ලැයිස්තුවකිනි.** [ඔබේ මෘදුකාංග ලැබෙන්නේ කොහෙන්ද](#where-your-software-comes-from) බලන්න.

මෙම පරිච්ඡේදයේ ඉතිරි කොටස ඔබ වෙනස් කළ හැකි දේ ගැනය: ඔබේ මුරපද, යන්ත්‍රය ඒවා ඉල්ලන්නේ කවදාද, යන්ත්‍රයක් අන් අයෙකුට භාර දෙන ආකාරය, සහ Secure Boot. ඇඟිලි සලකුණු සහ FIDO2 පුරනය වීම සඳහා [දෘඩාංග සත්‍යාපනය](38-hardware-authentication.md) බලන්න.

## ඔබේ මුරපද වෙනස් කිරීම

සංකේතනය කළ ස්ථාපනයකට මුරපද දෙකක් ඇත: එකක් boot එකේදී ධාවකය අගුළු හරියි, අනෙක පුරනය වීම සහ `sudo` සඳහාය. Setup ඒවා එකම එක බවට පත් කරයි, සහ Omarchy මෙනුවේ (`Super + Space`) _Update > Password_ එකෙන් දෙකම එකට වෙනස් කරන බැවින් ඒවා එකම ලෙස පවතී. එය වත්මන් ධාවක මුරපදය, පසුව නව එක ඉල්ලයි, ධාවකයේ එක වෙනස් කරයි, පසුව ඔබේ පුරනය වීමේ මුරපදය ඊට ගැලපෙන ලෙස සකසයි.

- ධාවක සංකේතනය නොමැති යන්ත්‍රයක, එය වෙනස් කරන්නේ ඔබේ පුරනය වීමේ මුරපදය පමණි.
- වෙනසකට බාධා වුවහොත්, නැවත _Update > Password_ ධාවනය කරන්න. එය දැන් ධාවකය අගුළු හරින මුරපදය ඉල්ලයි, වෙනස අවසන් කරයි, සහ ඔබේ පුරනය වීමේ මුරපදය එයට සකසයි.
- වෙනත් සංකේතනය කළ ධාවකයක මුරපදය වෙනස් කිරීමට, terminal එකක `omarchy drive password` ධාවනය කරන්න.

## මුරපද රහිත sudo

සමහර විට ඔබට `sudo` ඉල්ලීම නතර කිරීමට අවශ්‍ය වේ, බොහෝ විට AI agent කෙනෙකු ඔබ වෙනුවෙන් දිගු පද්ධති වැඩ කොටසක් කරන විටය. _Setup > Security > Passwordless Sudo_ එය ක්‍රියාත්මක කරයි, සහ ඔබ එය ක්‍රියා විරහිත කරන තුරු, reboot හරහාද එය ක්‍රියාත්මකව පවතී. මුළු කාලය පුරාම ඉහළ තීරුවේ අනෙකුත් දර්ශක අසල රතු අනතුරු ඇඟවීමේ නිරූපකයක් පවතී. එය ක්ලික් කරන්න, නැතහොත් මුරපද රහිත sudo ක්‍රියා විරහිත කිරීමට නැවත විධානය ධාවනය කරන්න. terminal එකකින්, එය `omarchy security passwordless sudo` වේ.

විධානය අවසර දීමේ හෝ පිරිසිදු කිරීමේ දෝෂයක් වාර්තා කරන්නේ නම්, නැවත උත්සාහ කිරීමට පෙර එය විසඳන්න: දෝෂයක් යනු මුරපද රහිත sudo ක්‍රියා විරහිත බව නොවේ.

මෙය ගැන පැහැදිලි ඇසින් බලන්න: එය ක්‍රියාත්මකව පවතින අතර, ඔබේ පරිශීලකයා ලෙස ධාවනය වන ඕනෑම දෙයකට නොවිමසා root ලෙස ඕනෑම දෙයක් කළ හැක. එයයි සම්පූර්ණ අරමුණ, සහ එයයි සම්පූර්ණ අවදානමද.

## මුරපද රහිත පුරනය වීම

සමහර යන්ත්‍ර තැටි මුරපදය ටයිප් කිරීමට කිසිවකු නැතිව ආරම්භ විය යුතුය: දුරස්ථ යන්ත්‍රයක්, නිවසේ server එකක්, හෝ ඔබ agent කෙනෙකුට භාර දුන් එකක්. _Setup > Security > Passwordless Login_ එක තැටිය අගුළු හරින යතුරක් boot image එකට දමයි, එබැවින් යන්ත්‍රය කෙළින්ම ඔබේ desktop එකට boot වේ. නින්දෙන් අවදි වීමද ඔබේ මුරපදය ඉල්ලීම නතර කරයි. ඔබ එම නිරූපකය ක්ලික් කරන තුරු හෝ එය ක්‍රියා විරහිත කිරීමට නැවත එය ධාවනය කරන තුරු, ඉහළ තීරුවේ රතු අනතුරු ඇඟවීමේ නිරූපකයක් සමඟ එය ක්‍රියාත්මකව පවතී, එය තැටියෙන් යතුර ඉවත් කරයි.

එය ක්‍රියාත්මකව පවතින අතර, සංකේතනය තවදුරටත් එය රැගෙන යන කෙනෙකුගෙන් යන්ත්‍රය ආරක්ෂා නොකරයි: යතුර එය සමඟම ගමන් කරයි. ඔබට අවශ්‍ය කාලයට පමණක් එය ක්‍රියාත්මක කරන්න. (එවැනි යන්ත්‍රවල අත් නොගසා කරන ස්ථාපන සඳහා, [අධීක්ෂණය රහිත ස්ථාපන](06-unattended-installs.md) බලන්න.)

## SSH යතුරු

TPM එකක් ඇති සෑම පරිගණකයකටම, 2016 සිට බොහෝ laptops වලට ගොඩනගා ඇති ආරක්ෂක chip එකට, එම chip එකට බැඳුණු තමාගේම SSH යතුරක් තිබිය හැක. කිසිම රහසක් ඔබේ පරිගණක අතර කිසිදා පිටපත් නොකෙරේ, සහ laptop එකක් නැති වීම යනු එක් යතුරක් ඉවත් කිරීමයි. මෙම පරිගණකයේ පොදු යතුර බැලීමට `omarchy security ssh key` ධාවනය කරන්න. පළමු වතාවේදී, එය එකක් නිර්මාණය කරයි.

යතුර passphrase එකක් හෝ විමසීමක් නොමැතිව ක්‍රියා කරයි, සහ එහි ගොනුව වෙනත් ඕනෑම යන්ත්‍රයක නිෂ්ඵලය, එබැවින් එය පිටපත් කර වෙනත් තැනක භාවිත කළ නොහැක. මෙම පරිගණකයේ ඔබ ලෙස ධාවනය වන වැඩසටහනකට එය ධාවනය වන අතරතුර තවමත් එය භාවිත කළ හැක. TPM යතුරු Ed25519 නොව ECDSA වේ, එය GitHub සහ OpenSSH දෙකම පිළිගනී.

Apple Silicon Mac එකක් වැනි TPM එකක් නොමැති පරිගණකයකට Omarchy වෙතින් යතුරක් නොලැබේ. passphrase එකක් සමඟ ඔබේම එකක් ගෙන එන්න.

ඔබේ පරිගණක අතර යතුර භාවිත කිරීමට, SSH මෙනුවේ Publish සහ Revoke පෙන්වීමට `gh auth login` සමඟ පුරනය වන්න.

1. සෑම පරිගණකයකම _Setup > Security > SSH > Publish SSH Key to GitHub_ තෝරන්න, නැතහොත් `omarchy security ssh publish` ධාවනය කරන්න. තවම යතුරක් නොමැති නම් එය එකක් නිර්මාණය කරයි, එය පිටපත් කරයි, සහ එය එක් කිරීමට GitHub පිටුව විවෘත කරයි. පරිගණකයේ නමින් එයට මාතෘකාවක් දෙන්න, එවිට ඔබට ඒවා වෙන්කර හඳුනාගත හැක. එයයි ඔබට SSH හරහා `git push` කිරීමටද ඉඩ දෙන්නේ.
2. ඔබට පුරනය වීමට අවශ්‍ය පරිගණකයක, _Setup > Security > SSH > Allow SSH Logins_ තෝරා GitHub වෙතින් ඔබේ යතුරු ගැනීමට තෝරන්න.
3. ඔබ පරිගණකයක් එක් කරන විට හෝ ඉවත් කරන විට, ඔබ පුරනය වන ඒවායේ _Setup > Security > SSH > Sync SSH Keys from GitHub_ තෝරන්න (නැතහොත් `omarchy security ssh sync` ධාවනය කරන්න). එය එතැන් සිට ප්‍රකාශයට පත් කළ යතුරු එක් කරන අතර ඔබ GitHub වෙතින් මකා දැමූ ඒවා ඉවත් කරයි. ඔබ අතින් එක් කළ යතුරු එලෙසම තබයි. සෑම ගිණුමක්ම එහි GitHub ගිණුම් ID එකට සවි කර ඇත, එබැවින් වෙනත් කෙනෙකු කවදා හෝ ඔබේ පරිශීලක නාමය අත්පත් කර ගත්තහොත්, ඔවුන්ගේ යතුරු ඇතුළු වීමට ඉඩ දෙනවා වෙනුවට sync කිරීම ප්‍රතික්ෂේප කරයි. ඔබේම ගිණුම නැවත නම් කිරීමෙන් පසු, නව නම sync කරන්න.

පරිගණකයක් ඉවත් කිරීමට, හෝ ඔබට නැති වූ එකක් කපා හැරීමට, _Setup > Security > SSH > Revoke SSH Key on GitHub_ තෝරන්න (නැතහොත් `omarchy security ssh revoke` ධාවනය කරන්න). එය ඔබේ යතුරු ඇති GitHub පිටුව විවෘත කරන අතර මෙම පරිගණකයේ ඇඟිලි සලකුණ පෙන්වයි, එවිට ඔබට නිවැරදි එක මකා දැමිය හැක, පසුව පියවර 3 හි පරිදි sync කරන්න. ඔබ ඔබේ GitHub ගිණුමේ අවසාන යතුර මකා දැමුවහොත්, ඔබව අගුළු දමා වසා දැමීම වෙනුවට sync කිරීම ප්‍රතික්ෂේප කරයි, එබැවින් `~/.ssh/authorized_keys` වෙතින් එහි `github:` පේළිය අතින් ඉවත් කරන්න.

sync කළ ගිණුමක සෑම යතුරකටම දැනටමත් දේශීය SSH සීමාවන් ඇත්නම්, sync කිරීම එහි GitHub ගිණුම් ID එක `~/.ssh/authorized_keys` හි `# omarchy-ssh-sync` අදහසක සටහන් කරයි. ඔබේ සීමා කළ යතුරු තබා ගනිමින් sync කිරීම නැවැත්වීමට එම අදහස ඉවත් කරන්න.

GitHub වසරක් තිස්සේ එය සමඟ භාවිත නොකළ යතුරු ඉවත් කරයි. ඔබේ අනෙකුත් පරිගණකවලට පමණක් පුරනය වන පරිගණකයක් එලෙස ගිලිහී යයි, සහ ඊළඟ sync එක එහි ප්‍රවේශය ඉවත් කරයි.

## SSH agent

TPM එකක් ඇති පරිගණකයක, Omarchy පෙට්ටියෙන් එළියට ගත් වහාම SSH agent එකක් ධාවනය කරයි: මෙම පරිගණකයේ යතුර දරන TPM agent එක. ඔබ `ssh-add` සමඟ එක් කරන අනෙකුත් යතුරු එය පිටුපස ඇති OpenSSH හිම agent එක වෙත යයි, එබැවින් එක් agent එකක් දෙකම සේවය කරයි, සහ ඔබ පුරනය වීමකට වරක් යතුරක passphrase එක ටයිප් කරයි.

ඔබ මීට පෙර පැරණි gcr agent එක සකසා ඇත්නම්, Omarchy එය එලෙසම තබා ඇත. මාරු වීමට _Setup > Security > SSH > Switch SSH to TPM_ තෝරන්න, පසුව ඉවත් වී නැවත පුරනය වන්න. එය මෙම පරිගණකයේ යතුර නිර්මාණය කරයි, සහ `~/.ssh/config` ssh එක gcr වෙත යවන්නේ නම්, එය එම පේළිය TPM agent එක වෙත යොමු කරන අතර පැරණි ගොනුව `~/.ssh/config.bak` ලෙස තබා ගනී. gcr ඔබේ keyring එකෙන් අගුළු හැරීමට පුරුදුව සිටි යතුරක් අගුළු හැරීමට සෑම පුරනය වීමකින් පසු `ssh-add path/to/private-key` ධාවනය කරන්න.

ඔබ SSH සඳහා 1Password භාවිත කරන්නේ නම්, `~/.ssh/config` හි එහි `IdentityAgent` පේළිය මෙම පරිගණකයේ යතුර පසුකර ssh යවයි, සහ `omarchy security ssh key` එය කියයි. TPM යතුර භාවිත කිරීමට එම පේළිය ඉවත් කරන්න, නැතහොත් දෙකම තබා ගන්න: TPM agent එකට 1Password යතුරු වෙතද ළඟා වීමට ඉඩ දෙන ආකාරය `~/.config/systemd/user/ssh-tpm-agent.service.d/10-omarchy.conf` පෙන්වයි.

## firewall එක

firewall එක පෙරනිමියෙන් ක්‍රියාත්මක වන අතර, ව්‍යතිරේක කිහිපයක් ඇතිව, ඇතුළු වන සියලුම ගමනාගමනය අවහිර කරයි:

| ඇතුළට ඉඩ දෙන දේ | හේතුව |
| --- | --- |
| Port 53317 | [LocalSend](https://localsend.org/) ගොනු බෙදාගැනීම |
| Multicast DNS (port 5353) | ඔබේ ජාලයේ printers සහ අනෙකුත් උපාංගවලට එකිනෙකා සොයා ගැනීමට ඉඩ දෙයි. එය ඔබේ පරිගණකයේ නමද එහි ප්‍රකාශ කරයි. |
| Ping, DHCP, සහ UPnP discovery | ඔබේ router එකෙන් ලිපිනයක් ලබා ගැනීම ඇතුළුව, UFW හි සම්මත දීමනා |
| Docker containers වෙතින් DNS විමසීම් | පිළිගැනෙන්නේ Docker එහි containers වලට දෙන පුද්ගලික ලිපින පරාසවලින්, Docker bridge ලිපිනයේදී (172.17.0.1), පරිගණකයේම resolver එකේදී පමණි |

විවෘතව ඇතැයි ඔබ අපේක්ෂා කළ හැකි තවත් දේවල් දෙකක් අගුළු දමා ඇත:

- **SSH ක්‍රියා විරහිතයි** ඔබ _Setup > Security > SSH > Allow SSH Logins_ හරහා එය ක්‍රියාත්මක කරන තුරු, එය ඔබේ SSH යතුරට අවසර දෙයි, මුරපද පුරනය වීම් ක්‍රියා විරහිත කරයි, සහ ඉන් පසුව පමණක් port 22 විවෘත කරයි (brute force වලට එරෙහිව අනුපාත සීමා කර ඇත). එම මෙනුවේම _Stop SSH Logins_ එය නැවත ක්‍රියා විරහිත කරයි.
- **Docker හට අහම්බෙන් ලෝකයට ports විවෘත කළ නොහැක.** ඔබේ containers නිරාවරණය වීමෙන් වළක්වා ගැනීමට Omarchy [ufw-docker](https://github.com/chaifeng/ufw-docker) සැකසුම භාවිත කරයි.

## ඔබේ මෘදුකාංග ලැබෙන්නේ කොහෙන්ද

පෙරනිමියෙන්, Omarchy විශ්වාසය තබන්නේ Arch හිම core/extra/multilib repositoriesවලින් (ARM යන්ත්‍රවල Arch Linux ARM හි) සහ එහිම Omarchy Package Repository එකෙන් ලැබෙන packages මත පමණි. ඔබට AUR වෙතින් මෘදුකාංග ස්ථාපනය කළ හැක, නමුත් මූලික ස්ථාපනය එය නොකරයි. තෙවන පාර්ශවීය browsers වැනි විකල්ප ස්ථාපන කිහිපයක් පමණක් AUR වෙතින් ලබා ගනී.

Omarchy හි බෙදාහැරීමේ යටිතල පහසුකම් (ISOs, Omarchy packages, Arch mirror එක) Cloudflare හි CDN එකේ, එහි DDoS ආරක්ෂාව පිටුපස අනුග්‍රහය දක්වනු ලබන අතර, එය එය ලබා ගත හැකිව තබයි. සියල්ල අත්සන් කර ඇත, [අත්සන් යතුරු](#signing-keys) බලන්න.

## ඔබ දැනටමත් භාවිත කළ යන්ත්‍රයක් අන් අයෙකුට භාර දීම

ඔබ ඔබේ යන්ත්‍රය වෙනත් කෙනෙකුට භාර දෙන්නේ නම්, ඔබට එය නැවත ස්ථාපනය කිරීමට සිදු නොවේ. Omarchy මෙනුවේ _Remove > Factory Reset_ ධාවනය කරන්න, තහවුරු කිරීමට `reset` ටයිප් කරන්න, විමසුවහොත් ඔබේ ධාවක සංකේතන මුරපදය ඇතුළු කරන්න, සහ reboot කරන්න.

එය සෑම පරිශීලක ගිණුමක්ම සහ `/home` හි සියල්ලම පිස දමයි, ස්ථාපනයේ සිට ඔබ කළ සියලුම packages සහ පද්ධති වෙනස්කම් ඉවත දමයි, සහ යන්ත්‍රයේ අනන්‍යතාවය ඉවත් කරයි: ජාල සම්බන්ධතා, host යතුරු, සහ සියල්ල. නැවත පැමිණෙන්නේ පළමු boot එකේ setup wizard එකයි, එහි නව හිමිකරුට තමාගේම නම සහ මුරපදයක් ඇතුළු කිරීමට සූදානම්ව ඇත, එය ධාවකය සංකේතනය කර ඇත්නම් එයද අගුළු හරියි.

මුලින්ම දැනගත යුතු දේවල් තුනක්:

- එය ක්‍රියා කරන්නේ installer එක ගන්නා මූලික [snapshot](48-system-snapshots.md) එක ප්‍රතිස්ථාපනය කිරීමෙනි, එබැවින් එය ලබා ගත හැක්කේ Omarchy ISO එකෙන් ස්ථාපනය කළ යන්ත්‍රවල පමණි.
- Factory reset යනු ආරක්ෂිත මකා දැමීමක් නොවේ. සංකේතනය නොකළ ධාවකයක එය ඔබේ ගොනු මකා දමයි, සහ සංකේතනය කළ එකක එහි තිබූ දේ නැවත සංකේතනය නොකර මුරපදය වෙනස් කරයි. දත්ත සංවේදී නම්, නැවත ස්ථාපනය කර යන්ත්‍රය භාර දීමට පෙර ධාවක නිෂ්පාදකයාගේ ආරක්ෂිත මකා දැමීමේ ක්‍රියාපටිපාටිය භාවිත කරන්න.
- ඔබ Secure Boot ක්‍රියාත්මක කර ඇත්නම්, reset කිරීමට පෙර [එය ක්‍රියා විරහිත කරන්න](#turn-off-secure-boot). Secure Boot සඳහා systemd-boot වෙත මාරු කළ යන්ත්‍රයක් එහි මුල් bootloader එකට ආපසු යයි, එබැවින් එහි ඊළඟ හිමිකරු Secure Boot මුල සිටම සකසයි.

## අත්සන් යතුරු

සෑම Omarchy ISO එකක්ම සහ package එකක්ම අත්සන් කර ඇත, එබැවින් ඔබ බාගත කළේ Omarchy ප්‍රකාශයට පත් කළ දේම බව ඔබට පරීක්ෂා කළ හැක. සියලුම ISO අත්සන් සහ Omarchy repo packages සඳහා පොදු යතුර `40DFB630FF42BCFFB047046CF0134EE680CAC571` වේ ([openpgp.org හි තහවුරු කරන්න](https://keys.openpgp.org/search?q=pkgs%40omarchy.org)). `omarchy/omarchy-keyring` package එකෙහිද එය අඩංගු වන අතර, අනාගත යතුරු වෙනසක් ඔබේ යන්ත්‍රයට ළඟා වන්නේ එලෙසය.

ඕනෑම ISO නිකුතුවක් සඳහා අත්සන එහි URL එකට `.sig` එක් කිරීමෙන් ඔබට සොයාගත හැක, `https://iso.omarchy.org/omarchy-x.x.x-x86.iso.sig`, `https://iso.omarchy.org/omarchy-x.x.x-aarch64.iso.sig`, හෝ `https://iso.omarchy.org/omarchy-x.x.x-snapdragon.iso.sig` වැනි. China සංස්කරණයේ ISOs වෙනුවට `omarchy-cn` වලින් ආරම්භ වේ, `https://iso.omarchy.cn/omarchy-cn-x.x.x-x86.iso.sig` වැනි.

## Secure Boot

Secure Boot ඔබේ පරිගණකය ඒවා ආරම්භ කිරීමට පෙර bootloader එක (Omarchy ආරම්භ කරන කුඩා වැඩසටහන) සහ kernel එක අත්සන් කර ඇත්දැයි පරීක්ෂා කරයි, එබැවින් boot එකේදී විකෘති කළ කිසිවක් load කළ නොහැක. එදිනෙදා භාවිතය සඳහා ඔබට එය අවශ්‍ය නොවේ, නමුත් [Fortnite](23-gaming.md#fortnite) වැනි සමහර ක්‍රීඩාවලට එය අවශ්‍ය වේ.

එය බොහෝ Intel සහ AMD PCs වල, සහ TPM 2.0, ARM SMMU, සහ අත්සන් කළ ARM64 kernel එක (`linux-omarchy-efi-signed`, සහාය දක්වන Snapdragon laptops වැනි) ඇති UEFI ARM64 යන්ත්‍රවල ක්‍රියා කරයි. එය Macs, Raspberry Pi, Steam Deck, HP ZBook Ultra G3a 16, හෝ TPM 2.0 හෝ UEFI Secure Boot යතුරු කළමනාකරණය නොමැති ARM යන්ත්‍රවල ලබා ගත නොහැක. ZBook එකට Secure Boot සමඟ ගැටෙන නින්ද විසඳුමක් අවශ්‍ය වේ.

එය සැකසීමට පහසුම ක්‍රමය Omarchy මෙනුවේ (`Super + Space`) _Setup > Security > Secure Boot_ ය, එය සැකසුම හරහා ඔබට මග පෙන්වන අතර සෑම reboot එකකින් පසු නැවත විවෘත වේ. එම මෙනු අයිතමය එහි නොමැති නම්, මෙම ස්ථාපනයේ Secure Boot ලබා ගත නොහැක. පහත පියවර යනු එම දෙයම අතින් සිදු කිරීමයි. MSI boards වල, [Secure Boot ක්‍රියාත්මක කරන්න](#turn-on-secure-boot) හි පියවර 4 හි firmware preset එකද පරීක්ෂා කරන්න.

පියවර කිහිපයක් ඔබේ UEFI සැකසුම්වල, කලින් BIOS ලෙස හැඳින්වූ firmware setup තිරයේ සිදු වේ. `systemctl reboot --firmware-setup` කෙළින්ම එයට restart කරයි.

### ඔබ ආරම්භ කිරීමට පෙර

ඔබ අත්හරින දේ දැනගන්න:

- Secure Boot ක්‍රියාත්මකව පවතින අතර Hibernation ක්‍රියා නොකරයි.
- සමහර පැරණි snapshots ප්‍රතිස්ථාපනය කළ නොහැක.

පසුව මේවායින් එකිනෙක පරීක්ෂා කරන්න:

- **BitLocker සමඟ Windows?** ඔබේ UEFI සැකසුම්වල කිසිවක් වෙනස් කිරීමට පෙර [BitLocker අත්හිටුවන්න](#windows-and-bitlocker).
- **යාවත්කාලීනද?** `omarchy update` ධාවනය කරන්න සහ එය ඔබෙන් ඉල්ලුවහොත් reboot කරන්න.
- **TPM 2.0 සහ IOMMU ක්‍රියාත්මකද?** ඔබේ UEFI සැකසුම්වල, **TPM 2.0**, ඔබේ පරිගණකයේ ආරක්ෂක chip එක (බොහෝ විට Intel PTT හෝ AMD fTPM ලෙස හැඳින්වේ), සහ උපාංගවලට මතකයේ ළඟා විය හැකි දේ වටා වැටක් දමන **IOMMU** (Intel VT-d හෝ AMD-Vi) ක්‍රියාත්මක කරන්න.
- **ඔබට Secure Boot යතුරු ඉවත් කළ හැකිද?** ඔබේ UEFI සැකසුම් ඔබට එයට ඉඩ දිය යුතුය. බොහෝ Razer Blades වැනි සමහර laptops එසේ නොකරයි, සහ තවම Secure Boot භාවිත කළ නොහැක.
- **තවමත් MBR තැටියක් සමඟ Limine මතද?** Secure Boot සඳහා Omarchy හට systemd-boot වෙත මාරු වීමට පෙර, ඔබේ EFI පද්ධති කොටස දරන තැටිය GPT භාවිත කළ යුතුය. එය MBR (`dos`) සොයා ගත්තහොත් මාරුව වෙනස්කම් කිරීමට පෙර නතර වේ.
- **කුමන bootloader ද?** `omarchy boot backend` ධාවනය කරන්න. එය `limine` කියන්නේ නම්, ඔබ පහත පියවර වෙනුවට මෙනුව භාවිත කළ යුතුය, මන්ද එය මුලින්ම ඔබේ පරිගණකය Secure Boot සඳහා අවශ්‍ය bootloader එක වන systemd-boot වෙත ගෙන යයි. ඒ සඳහා reboot දෙකක් ගත වන අතර එය පසුපසට හැරවිය නොහැක. එම ගෙනයාම ඔබේ පැරණි snapshots මකා දමයි, සහ Windows boot මෙනුවෙන් ගිලිහී යා හැක, එබැවින් ඔබ ආරම්භ කිරීමට පෙර ඔබේ පරිගණකයේම boot මෙනුවට Windows ආරම්භ කළ හැකි බව තහවුරු කර ගන්න.

### Secure Boot ක්‍රියාත්මක කරන්න

1. ඔබේ පරිගණකය සූදානම්දැයි පරීක්ෂා කරන්න.

   ```bash
   sudo omarchy boot secure --check
   ```

   එය කිසිවක් මුද්‍රණය නොකරන්නේ නම්, ඔබ සූදානම්ය. එය ගැටලුවක් වාර්තා කරන්නේ නම්, එය නිවැරදි කරන්න ([දෝෂ නිරාකරණය](#troubleshooting) බලන්න) සහ පරීක්ෂාව නැවත ධාවනය කරන්න.

2. ඔබ දැනටමත් Omarchy Secure Boot සකසා එහි යතුරු තබා ගෙන ඇත්නම්, නැතහොත් ඔබ ඔබේ යතුරු `sbctl` සමඟ කළමනාකරණය කරන්නේ නම්, පියවර 3 වෙත යන්න. ඔබ වෙනත් අභිරුචි Secure Boot යතුරු මත රඳා පවතින්නේ නම්, මෙතැනින් නවතින්න සහ එම යතුරු කළමනාකරණය කරන අයගෙන් පරීක්ෂා කරන්න. ඒවා ඉවත් කිරීම තවත් මෙහෙයුම් පද්ධතියක් boot වීම නැවැත්විය හැක. එසේ නොමැති නම්, `systemctl reboot --firmware-setup` සමඟ ඔබේ UEFI සැකසුම් වෙත reboot කරන්න, පහත වගුවේ දැක්වෙන පරිදි සියලුම Secure Boot යතුරු ඉවත් කරන්න, පසුව සුරකින්න සහ පිටත් වන්න.

3. නැවත Omarchy වෙත පැමිණ, Secure Boot යතුරු ලියාපදිංචි කරන්න:

   ```bash
   sudo omarchy boot secure enable
   ```

   Snapdragon X2 HP OmniBook Ultra 14 හි, `systemctl reboot --firmware-setup` සමඟ කෙළින්ම UEFI සැකසුම් වෙත reboot කර Omarchy boot කිරීමට පෙර **Secure Boot** එක **Enabled** ලෙස සකසන්න. **Clear All Secure Boot Keys** කිරීමෙන් වහාම පසුව පළමු boot එකේදී, HP firmware එකට අලුතින් ලියාපදිංචි කළ යතුරු වරක් පිස දැමිය හැක (කෙළින්ම UEFI වෙත ඇතුළු වන විටද); UEFI තවමත් **Platform Key: Not Enrolled** පෙන්වන්නේ නම්, සුරැකීමෙන් තොරව පිටත් වන්න, තවත් වරක් නැවත ලියාපදිංචි කරන්න, පසුව UEFI හි **Secure Boot** සක්‍රීය කරන්න. වෙනත් මාදිලිවල, සාමාන්‍ය ලෙස reboot කරන්න.

4. බොහෝ පරිගණක මෙයින් පසු තනිවම Secure Boot ක්‍රියාත්මක කරයි. ඔබේ එක එසේ නොකරන්නේ නම්, ඔබේ UEFI සැකසුම්වල එය ක්‍රියාත්මක කරන්න. ASUS boards වල, **OS Type** එකද **Windows UEFI Mode** ලෙස සකසන්න.

   MSI boards වල, ඔබේ UEFI සැකසුම්වල **Secure Boot Preset** විකල්පයක් ඇත්නම්, Secure Boot ස්වයංක්‍රීයව ක්‍රියාත්මක වුවද, එය **Maximum Security** ලෙස සකසා ඇති බව තහවුරු කර ගන්න. ඔබ BitLocker අත්හිටුවා ඇත්නම් එය නැවත ආරම්භ කිරීමට පෙර මෙය කරන්න. **Hardware/OS Compatibility** preset එකට අත්සන් පරීක්ෂා අසාර්ථක වන boot සංරචකවලට ඉඩ දිය හැක.

5. එය ක්‍රියා කරන බව පරීක්ෂා කරන්න. සෑම පේළියක්ම `PASS` යැයි කිව යුතුය:

   ```bash
   sudo omarchy boot secure status
   ```

6. ඔබ BitLocker අත්හිටුවා ඇත්නම්, Windows වෙත boot වී [එය නැවත ක්‍රියාත්මක කරන්න](#windows-and-bitlocker).

### Secure Boot යතුරු ඉවත් කිරීම

**සියලුම** යතුරු ඉවත් කරන විකල්පය තෝරන්න. **Restore Factory Keys**, **Reset All Keys**, හෝ **Reset BIOS Defaults** තෝරන්න එපා. මෙනු නම් මාදිලි අතර වෙනස් වේ, එබැවින් ඔබට එය සොයාගත නොහැකි නම් ඔබේ පරිගණකයේ අත්පොත පරීක්ෂා කරන්න.

| වෙළඳ නාමය | එය සොයාගත හැකි තැන |
|---|---|
| **Dell / Alienware** | _Boot Configuration > Secure Boot > Expert Key Management_: **Custom Mode** සක්‍රීය කරන්න, පසුව **Delete All Keys**. Custom Mode ක්‍රියාත්මකව තබන්න. InsydeH2O _Security_ මෙනුවක් ඇති මාදිලිවල (XPS 13 DX13260 වැනි), **Secure Boot** එක **Enabled** ලෙස, **Select Secure Mode** එක **Audit Mode** ලෙස සකසන්න, පසුව _Expert Key Management_ යටතේ **Custom Mode** සක්‍රීය කර **Delete all Keys** එක **YES** ලෙස සකසන්න; reboot එකේදී පෙන්වන ඕනෑම තහවුරු කිරීමේ කේතයක් පිළිගන්න. [දෝෂ නිරාකරණය](#troubleshooting) බලන්න. graphics card එකක් ඇති desktop එකක ඉන් පසුව ආරම්භයේදී තිරය කළු වී පවතින්නේ නම්, ඒ වෙනුවට monitor එක motherboard එකට සම්බන්ධ කරන්න. |
| **Lenovo / ThinkPad** | _Security > Secure Boot_: **Clear All Secure Boot Keys**. සමහර මාදිලිවල, **Reset to Setup Mode** ඒ සියල්ල ඉවත් නොකරයි. |
| **ASUS** | _Boot > Secure Boot_: **Secure Boot Mode** එක **Custom** ලෙස සකසන්න, පසුව _Key Management > Clear Secure Boot Keys_. |
| **MSI** | _Settings > Security > Secure Boot_: **Secure Boot Mode** එක **Custom** ලෙස සකසන්න, **Provision Factory Default Keys** ක්‍රියා විරහිත කරන්න, පසුව _Key Management > Delete All Secure Boot Variables_. |
| **Gigabyte / AORUS** | _Boot > Secure Boot_: **Secure Boot Mode** එක **Custom** ලෙස සකසන්න, පසුව _Key Management > Reset to Setup Mode_. එය **Reset without saving** කිරීමට ඉදිරිපත් වුවහොත් නැත යැයි පිළිතුරු දෙන්න. |
| **ASRock** | _Security > Secure Boot_: **Secure Boot Mode** එක **Custom** ලෙස සකසන්න, පසුව _Key Management > Clear Secure Boot Keys_. |
| **HP / OMEN** | _Security > Secure Boot Configuration_ (හෝ OmniBook හි _Boot Options_): **Clear All Secure Boot Keys**, පසුව ඔබ reboot කරන විට තහවුරු කරන්න. |
| **Framework** | _Security > Secure Boot > Erase all Secure Boot Settings_. **Enforce Secure Boot** ක්‍රියාත්මකව තබන්න. |

### Windows සහ BitLocker

BitLocker යනු Windows හි තැටි සංකේතනයයි, සහ boot සැකසුම වෙනස් වන විට එය එහි ප්‍රතිසාධන යතුර ඉල්ලා සිටිය හැක. එබැවින් ඔබ BitLocker සමඟ Windows ද භාවිත කරන්නේ නම්, ඔබ Secure Boot සකසන අතර එය අත්හිටුවන්න. (මෙහිදී අත්හිටුවීම ප්‍රමාණවත්ය. Windows අසල Omarchy ස්ථාපනය කිරීම වෙනස්ය: ඒ සඳහා, BitLocker [සම්පූර්ණයෙන්ම ක්‍රියා විරහිත කළ යුතුය](04-dual-boot-install.md#bitlocker).)

මුලින්ම, ඔබේ ඉලක්කම් 48ක ප්‍රතිසාධන යතුර මෙම පරිගණකය හැර වෙනත් තැනක සුරකින්න. පසුව, කිසියම් UEFI සැකසුමක් වෙනස් කිරීමට පෙර, Windows හි administrator ලෙස terminal එකක් විවෘත කර ධාවනය කරන්න:

```powershell
manage-bde -protectors -disable C: -RebootCount 0
```

ඔබ BitLocker නැවත ක්‍රියාත්මක කිරීමට සූදානම් වූ විට, ඔබේ පරිගණකයේම boot මෙනුවෙන් Windows ආරම්භ කර administrator terminal එකක මෙය ධාවනය කරන්න.

```powershell
manage-bde -protectors -enable C:
```

### Secure Boot ක්‍රියා විරහිත කරන්න

1. ඔබ BitLocker සමඟ Windows භාවිත කරන්නේ නම්, මුලින්ම [එය අත්හිටුවන්න](#windows-and-bitlocker).
2. `systemctl reboot --firmware-setup` සමඟ ඔබේ UEFI සැකසුම් වෙත reboot කර **Secure Boot** එක **Disabled** ලෙස සකසන්න.
3. නැවත Omarchy වෙත පැමිණ, ධාවනය කරන්න:

   ```bash
   sudo omarchy boot secure disable
   ```

4. ඔබ BitLocker අත්හිටුවා ඇත්නම්, Windows වෙත boot වී [එය නැවත ක්‍රියාත්මක කරන්න](#windows-and-bitlocker).

### දෝෂ නිරාකරණය

| ගැටලුව | නිවැරදි කිරීම |
|---|---|
| පරීක්ෂාව DKMS modules සඳහන් කරයි | DKMS modules යනු ඔබේ පරිගණකය විසින්ම ගොඩනගා ගත් drivers වේ, සහ Secure Boot හට ඒවා load කළ නොහැක. එය නම් කරන `-dkms` package එක සහ `/var/lib/dkms` හි එහි ඉතිරි ෆෝල්ඩරය ඉවත් කරන්න, නැතහොත් එය Omarchy හි අත්සන් කළ අනුවාදයෙන් ප්‍රතිස්ථාපනය කරන්න, `nvidia-open-dkms` සඳහා `linux-omarchy-nvidia-open` වැනි. Xbox controllers සඳහා, `omarchy install gaming xbox-controllers` ධාවනය කරන්න. අත්සන් කළ drivers වලට `linux-omarchy` ඔබේ එකම kernel එක වීම අවශ්‍ය වන අතර, යාවත්කාලීන කිරීම්වලින් වළක්වා නොතිබිය යුතුය. |
| TPM 2.0 නොමැත | ඔබේ UEFI සැකසුම්වල **TPM 2.0** (Intel PTT හෝ AMD fTPM) ක්‍රියාත්මක කරන්න. PCR bank සැකසුමක් ඇත්නම්, **SHA-256** තෝරන්න. |
| IOMMU ලබා ගත නොහැක | ඔබේ UEFI සැකසුම්වල **Intel VT-d** හෝ **AMD-Vi** ක්‍රියාත්මක කරන්න. |
| `iommu.passthrough=0 missing or overridden` | `sudo omarchy boot rebuild` ධාවනය කර reboot කරන්න. |
| ලියාපදිංචිය අතරතුර `immutable` යතුරු දෝෂයක් | ඔබේ firmware එක යතුරක් එකක් පමණක් ඉවත් කර තිබෙන්නට ඇත. ඔබ නව යතුරු සමඟ සකසන්නේ නම්, **සියලුම** Secure Boot යතුරු ඉවත් කරන විකල්පය භාවිත කරන්න. |
| Setup එක යතුරු ඉවත් කරන ලෙස ඉල්ලමින් පවතී, නැතහොත් UEFI ඉදිරිපත් කරන්නේ **Audit Mode** පමණි | බලපෑමට ලක් වූ Dell firmware එකේ, සියලුම Secure Boot යතුරු ඉවත් කර UEFI හි **Audit Mode** තෝරන්න. XPS 13 DX13260 InsydeH2O firmware එකේ (_Security_ ටැබය), **Secure Boot** එක **Enabled** ලෙස, **Select Secure Mode** එක **Audit Mode** ලෙස සකසන්න, පසුව _Expert Key Management_ යටතේ **Custom Mode** එක **Enabled** ලෙස සහ **Delete all Keys** එක **YES** ලෙස සකසා, reboot එකේදී පෙන්වන තහවුරු කිරීමේ කේතය පිළිගන්න. firmware එක Audit Mode හි පවතින අතර Secure Boot බලාත්මක කිරීම ක්‍රියා විරහිතව පවතී. Omarchy boot කර _Setup > Security > Secure Boot_ විවෘත කරන්න. ඉදිරිපත් වුවහොත් **Re-enroll Secure Boot keys** තෝරන්න, පසුව **Enable Secure Boot now?** තහවුරු කර wizard හි reboot උපදෙස් අනුගමනය කරන්න. |
| reboot කිරීමෙන් පසු `SecureBoot=0` | ඔබේ UEFI සැකසුම්වල **Secure Boot** ක්‍රියාත්මක කරන්න. ASUS boards වල, **OS Type** එකද **Windows UEFI Mode** ලෙස සකසන්න. |
| `extra signature` දෝෂයක් | `sbctl sign` වැනි තවත් මෙවලමක්, Omarchy හි boot ගොනු නැවත අත්සන් කර ඇත. `sudo omarchy boot secure status` ධාවනය කර `sbctl tracking` පේළියේ ලැයිස්තුගත සෑම path එකක්ම සඳහා `sudo sbctl remove-file <path>` භාවිත කරන්න. දෝෂය kernel එක නම් කරන්නේ නම්, `sudo pacman -S linux-omarchy` සමඟ එය නැවත ස්ථාපනය කරන්න. එය loader එක නම් කරන්නේ නම්, `sudo pacman -S systemd-boot-omarchy-signed` ධාවනය කරන්න. පසුව `sudo omarchy boot rebuild` ධාවනය කරන්න. Omarchy හි ගොනු මත `sbctl sign` භාවිත නොකරන්න. |
| Factory reset හෝ snapshot ප්‍රතිස්ථාපනය ධාවනය වීම ප්‍රතික්ෂේප කරයි | මුලින්ම [Secure Boot ක්‍රියා විරහිත කරන්න](#turn-off-secure-boot). |
