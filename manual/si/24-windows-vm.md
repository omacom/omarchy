# Windows VM

Microsoft Office වැනි, ඔබට අනිවාර්යයෙන්ම තිබිය යුතු Windows වැඩසටහනක් ඇති විට, ඔබට ඔබේ Omarchy desktop එක මතම virtual machine (VM) එකක් තුළ Windows 11 ධාවනය කළ හැකිය. එය සාමාන්‍ය යෙදුම් සඳහා අදහස් කෙරේ: GPU passthrough එකක් නැත, එබැවින් එය gaming හෝ video editing සඳහා සුදුසු නැත. එය x86_64 සහ aarch64 යන්ත්‍රවල ලබා ගත හැකිය (Omarchy ධාවනය වන Apple Silicon Macs ඇතුළුව, aarch64 මත Windows 11 on Arm ස්ථාපනය කිරීම).

## ස්ථාපනය කිරීම

ඔබ ආරම්භ කිරීමට පෙර, කරුණු දෙකක් පරීක්ෂා කරන්න:

- **අථත්‍යකරණය.** ඔබේ යන්ත්‍රයට Linux තුළ ගොඩනගා ඇති අථත්‍යකරණය වන KVM අවශ්‍ය වන අතර, බොහෝ යන්ත්‍ර එයට සහාය දක්වයි. x86_64 මත එය සමහර විට BIOS තුළ අක්‍රිය කර ඇත; aarch64 මත Linux hypervisor mode (EL2) වෙත ප්‍රවේශය සහිතව boot විය යුතුය. KVM ලබා ගත නොහැකි නම් ස්ථාපකය ඔබට එය පවසනු ඇත.
- **Disk ඉඩ.** ඔබට Windows වෙත ලබා දෙන ප්‍රමාණයද, image එක සඳහාම තවත් 10GB ක් පමණද අවශ්‍ය වේ.

ඉන්පසු:

1. Omarchy menu එකෙන් (`Super + Space`) _ස්ථාපනය කරන්න > Windows_ තෝරන්න.
2. කොපමණ RAM ප්‍රමාණයක්, CPU cores කීයක්, සහ කොපමණ disk ප්‍රමාණයක් ලබා දිය යුතුද යන්නට පිළිතුරු දෙන්න (64GB හෝ ඊට වැඩි ප්‍රමාණයක් සාධාරණ අවමය වේ).
3. Windows username එකක් සහ password එකක් තෝරන්න. ඒවා හිස්ව තැබුවහොත් ඔබට `docker` / `admin` ලැබේ.
4. Download එක සඳහා රැඳී සිටින්න. මිනිත්තු 10-15 ක් සාමාන්‍ය වන අතර, ඔබට `http://127.0.0.1:8006` හි browser එක තුළ ප්‍රගතිය නිරීක්ෂණය කළ හැකිය. Console එක විවෘත කිරීමට පෙර browser එක එම username එක සහ password එකම ඉල්ලා සිටී.

![Omarchy මත window එකක් තුළ ධාවනය වන, Outlook විවෘත කර ඇති Windows desktop එකක්](images/windows-vm.webp)

## එය භාවිත කිරීම

එය ස්ථාපනය කළ පසු, Omarchy menu එකෙන් (`Super + Space`) _Windows_ ආරම්භ කරන්න. එය VM එක දැනටමත් ධාවනය නොවන්නේ නම් එය ආරම්භ කර, Windows හිම remote desktop protocol එක වන RDP හරහා full screen ලෙස ඔබව එයට සම්බන්ධ කරයි. Cold start එකකදී එයට තත්පර 15-30 ක් ලබා දෙන්න.

Session එක ශබ්දය, ඔබේ microphone එක, සහ shared clipboard එක ගෙන යන බැවින්, Linux සහ Windows අතර text copy කිරීම කිසිදු ගැටලුවකින් තොරව ක්‍රියා කරයි. Resolution එක ඔබේ window එක අනුගමනය කරන අතර, Omarchy ඔබේ display scaling එක හරහා යවන බැවින්, HiDPI screen එකක එය බොඳ වූ අවුල් ජාලයක් නොවේ.

ඔබ window එක වැසූ විට, VM එක ස්වයංක්‍රීයව shut down වේ. ඒ වෙනුවට, එහි ඇතුළත යමක් ක්‍රියා කරමින් තිබෙනවා යැයි සිතමු, ඔබට එය දිගටම ධාවනය වීමට අවශ්‍ය නම්, `omarchy windows vm launch --keep-alive` සමඟ එය ආරම්භ කරන්න.

ඉතිරි controls සියල්ලම එකම command එකෙහි ඇත:

```bash
omarchy windows vm status    # is it running?
omarchy windows vm stop      # shut it down
omarchy windows vm launch    # start and connect
```

## ගොනු බෙදා ගැනීම

ඔබේ home directory එකෙහි ඇති `~/Windows` directory එක VM එක සමඟ ස්වයංක්‍රීයව බෙදා ගනු ලැබේ. Windows වෙත ඒවාට ප්‍රවේශ විය හැකි වීමට ඔබට අවශ්‍ය නම් ගොනු එහි දමන්න. VM එකේම virtual disk එක `~/.windows` තුළ පවතී.

Windows හට ඔබේ file system එකෙහි වෙනත් කිසිවකට ළඟා විය නොහැක, එබැවින් Windows පැත්තෙන් එන ඕනෑම නපුරු දෙයකින් ඔබ ආරක්ෂිතය. ඔබේ network එකෙහි කිසිවකටද Windows වෙත ළඟා විය නොහැක: එහි ports localhost මත පමණක් පිළිතුරු දෙන අතර, port 8006 මත ඇති web console එක Windows username එක සහ password එක ඉල්ලා සිටින බැවින්, වෙනත් local account එකකට VM එක මෙහෙයවිය නොහැක.

Folders දෙකම ඔබට අයත් directories වෙත symlinks විය හැකි අතර, virtual disk එක විශාල drive එකක තැබීමට ඔබට අවශ්‍ය විට එය පහසු වේ. ස්ථාපකය `~/.windows` සැබවින්ම රඳවා ඇති filesystem එකෙහි free space එක මනිනු ලැබේ. දෙක වෙන වෙනම directories ලෙස තබා ගන්න, එකක් අනෙක තුළ නොදමන්න: ඉවත් කිරීමේදී disk directory එක හිස් කර shared එක රඳවා ගන්නා අතර, දෙක වෙන්කර හඳුනා ගැනීමට නොහැකි නම් Omarchy කිසිවක් ඉවත් කිරීම ප්‍රතික්ෂේප කරයි.

## බලපත්‍රකරණය

ස්ථාපනය කරන version එක Windows 11 Pro වන අතර, එය unactivated ය. Gated features භාවිත කිරීමට ඔබට ඔබේම license key එක අවශ්‍ය වේ.

මෙම computer එක Windows සමඟ පැමිණියේ නම්, Omarchy ස්ථාපනය කිරීමෙන් පසුව පවා OEM key එක තවමත් firmware තුළ පවතී. `omarchy windows key` සමඟ එය print කරන්න. එම key එක මෙම යන්ත්‍රයට බැඳී ඇත. එය මෙම hardware එක මත නැවත ස්ථාපනය කළ Windows activate කරනු ඇත, නමුත් සාමාන්‍යයෙන් එය VM එක activate නොකරනු ඇත.

## එය වෙනස් කිරීම හෝ ඉවත් කිරීම

පසුව resource allocation එක වෙනස් කිරීමට, terminal එකක `omarchy windows vm install` ධාවනය කරන්න, එය ඔබේ පිළිතුරු අනුව VM එකේ configuration එක නැවත ලියනු ලැබේ.

VM එකේ Docker Compose file එක `/var/lib/omarchy/windows/docker-compose.yml` හි පවතින අතර එය root සතුය, එබැවින් ඔබ ලෙස ධාවනය වන process එකකට එය නැවත ලිවිය නොහැක. ඔබට එය අතින් edit කිරීමට අවශ්‍ය නම් (උදාහරණයක් ලෙස USB device එකක් mount කිරීමට), `sudo` සමඟ එය edit කර, සියලු options [Dockur Windows project එකෙහි](https://github.com/dockur/windows) බලන්න.

සියල්ල ඉවත් කිරීමට, Omarchy menu එකෙන් _ඉවත් කරන්න > Windows_ භාවිත කරන්න. එය `~/.windows` තුළ ඇති VM එකේ disk එක සහ Windows තුළ ස්ථාපනය කර ඇති සියල්ල මකා දමන බැවින්, ඔබට අවශ්‍ය ඕනෑම දෙයක් පළමුව VM එකෙන් පිටතට copy කරන්න. ඔබේ shared `~/Windows` folder එක එලෙසම තබා ඇත.
