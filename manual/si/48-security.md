# ආරක්ෂාව

Omarchy ආරක්ෂාව අතිශයින් බැරෑරුම් ලෙස සලකයි. මෙය _සැබෑ ලෝකයේ_ _සැබෑ වැඩ_ කිරීමට ඔබට භාවිත කළ හැකි මෙහෙයුම් පද්ධතියක් වීමට අදහස් කෙරේ. ලැප්ටොප් එකක් නැති වීම ආරක්ෂක හදිසි අවස්ථාවකට තුඩු දිය නොහැකි තැනකි. එබැවින් අප කරන්නේ මෙයයි:

1. *සම්පූර්ණ තැටි සංකේතනය සැමවිටම ක්‍රියාත්මකයි*: ඔබගේ දත්තවල භෞතික ආරක්ෂාව සුරක්ෂිත කිරීම සඳහා ඇති වැදගත්ම පියවර මෙයයි. ඔබගේ පරිගණකය නැති වුවහොත් හෝ සොරකම් කළහොත්, සම්මත LUKS (Linux Unified Key Setup) භාවිතයෙන් දත්ත සම්පූර්ණයෙන්ම සංකේතනය කර ඇත.
2. *Firewall එක පෙරනිමියෙන් සක්‍රියයි*: ව්‍යතිරේක කිහිපයක් හැර, ඇතුළු වන සියලුම ගමනාගමනය පෙරනිමියෙන් අවහිර කරනු ලැබේ: [LocalSend](https://localsend.org/) සඳහා port 53317; Docker bridge ලිපිනයේ (172.17.0.1) ඇති පරිගණකයේම resolver එකට යොමු කරන DNS විමසුම්, Docker එහි containers වලට ලබා දෙන පුද්ගලික ලිපින පරාසයන්ගෙන් පිළිගනු ලැබේ; සහ multicast DNS (port 5353), එය ඔබගේ ජාලයේ ඇති මුද්‍රණ යන්ත්‍ර සහ වෙනත් උපාංගවලට එකිනෙකා සොයා ගැනීමට ඉඩ සලසන අතර එහි ඔබගේ පරිගණකයේ නමද ප්‍රකාශයට පත් කරයි. ඒවාට අමතරව, firewall එක ping සඳහා, ඔබගේ router එකෙන් ලිපිනයක් ලබා ගැනීම (DHCP) සඳහා, සහ UPnP discovery සඳහා UFW හි සම්මත අවසරයන් රඳවා ගනී. ඔබ _Setup > Security > SSHD_ හරහා එය ක්‍රියාත්මක කරන තුරු ssh පවා අක්‍රියව පවතී, එය ඔබගේ SSH යතුරට අවසර දෙයි, මුරපදයෙන් පුරනය වීම අක්‍රිය කරයි, ඉන් පසුව පමණක් port 22 විවෘත කරයි (දැඩි ලෙස බලහත්කාරයෙන් ඇතුළු වීමට දරන උත්සාහයන්ට එරෙහිව අනුපාතය සීමා කර ඇත). ඔබගේ containers අහම්බෙන් ලෝකයට නිරාවරණය වීම වැළැක්වීම සඳහා [ufw-docker](https://github.com/chaifeng/ufw-docker) සැකසුම භාවිතයෙන් අපි Docker ප්‍රවේශය පවා අගුළු දමමු.
3. *Arch සතුව සැමවිටම නවතම යාවත්කාලීන ඇත*: Omarchy ගොඩනගා ඇති පාදක distro එක වන Arch යනු rolling distribution එකකි. මෙයින් අදහස් වන්නේ ඕනෑම package එකක සොයාගෙන නිවැරදි කරන ඕනෑම ආරක්ෂක දුර්වලතාවක් `omarchy-update` භාවිතයෙන් ස්ථාපනය කිරීම සඳහා ඉක්මනින් ලබා ගත හැකි බවයි. ඒ ආකාරයෙන් ඔබ සැමවිටම සියල්ලේම නවතම, වඩාත්ම ආරක්ෂිත අනුවාදයන් ධාවනය කරයි.
4. *Omarchy තමන්ගේම පැකේජ සහ mirror එකක් පවත්වාගෙන යයි*: පෙරනිමියෙන් Omarchy විශ්වාසය තබන්නේ Arch හිම core/extra/multilib repositories (ARM යන්ත්‍රවල Arch Linux ARM හි ඒවා) සහ තමන්ගේම Omarchy Package Repository එකෙන් ලැබෙන packages මත පමණි. ඔබට AUR එකෙන් සෘජුවම මෘදුකාංග ස්ථාපනය කළ හැක, නමුත් මූලික ස්ථාපනය එසේ නොකරයි — තෙවන පාර්ශවීය browsers වැනි විකල්ප ස්ථාපනයන් කිහිපයක් පමණක් AUR එකෙන් ලබා ගනී.
5. *Cloudflare අපව DDoS වලින් ආරක්ෂා කරයි*: Omarchy බෙදාහැරීමේ යටිතල පහසුකම් — ISOs, Omarchy packages, Arch mirror එක — Cloudflare හි ප්‍රබල DDoS පලිහ පිටුපස ආරක්ෂා කර ඔවුන්ගේ CDN එකෙහි සත්කාරකත්වය දරයි. මෙය විශිෂ්ට ලබාගත හැකිබවක් සපයයි.

## ඔබගේ මුරපද වෙනස් කිරීම

සංකේතනය කළ ස්ථාපනයක ඔබට මුරපද දෙකක් ඇත: boot වන විට drive එක අගුළු හරින එක, සහ ඔබ පුරනය වී `sudo` සමඟ භාවිත කරන එක. Setup එක ඒවා දෙකම එක සමාන කරයි. Omarchy menu එකේ _Update > Password_ මගින් දෙකම එකවර වෙනස් කරයි, එවිට ඒවා එක සමානවම පවතී: එය වත්මන් drive මුරපදය අසයි, ඉන්පසු නව එක අසයි, drive එක වෙනස් කරයි, ඉන්පසු ඊට ගැලපෙන පරිදි ඔබගේ පුරනය වීමේ මුරපදය සකසයි. Drive සංකේතනයකින් තොරව එය වෙනස් කරන්නේ ඔබගේ පුරනය වීමේ මුරපදය පමණයි. වෙනසකට බාධා ඇති වුවහොත්, නැවත _Update > Password_ ධාවනය කරන්න: එය දැන් drive එක අගුළු හරින මුරපදය අසයි, වෙනස අවසන් කරයි, සහ ඔබගේ පුරනය වීමේ මුරපදය ඊට සකසයි. වෙනත් සංකේතනය කළ drive එකක මුරපදය වෙනස් කිරීමට, terminal එකක `omarchy-drive-password` ධාවනය කරන්න.

## ඔබ දැනටමත් භාවිත කළ යන්ත්‍රයක් වෙනත් කෙනෙකුට භාර දීම

ඔබ ඔබගේ යන්ත්‍රය වෙනත් කෙනෙකුට භාර දෙන්නේ නම්, ඔබට එය නැවත ස්ථාපනය කිරීමට සිදු නොවේ. Omarchy menu එකේ _Remove > Factory Reset_ ධාවනය කරන්න, තහවුරු කිරීමට `reset` type කරන්න, ඇසුවහොත් ඔබගේ drive සංකේතන මුරපදය ඇතුළු කරන්න, සහ reboot කරන්න. එය සෑම පරිශීලක ගිණුමක්ම සහ `/home` හි ඇති සියල්ලම අතුගා දමයි, ස්ථාපනයෙන් පසු ඔබ කළ සියලුම packages සහ පද්ධති වෙනස්කම් ඉවත් කරයි, සහ යන්ත්‍රයේ අනන්‍යතාවය ඉවත් කරයි — ජාල සම්බන්ධතා, host keys, සහ සියල්ල. නැවත ක්‍රියාත්මක වන්නේ පළමු boot එකේ setup wizard එකයි, එහි නව හිමිකරුට තමන්ගේම නම සහ මුරපදයක් ඇතුළු කිරීමට සූදානමින්, drive එක සංකේතනය කර ඇත්නම් එයද අගුළු හරියි.

එය ක්‍රියා කරන්නේ installer එක ගන්නා baseline snapshot එක ප්‍රතිස්ථාපනය කිරීමෙන් වන බැවින්, එය ලබා ගත හැක්කේ Omarchy ISO එකෙන් ස්ථාපනය කළ යන්ත්‍රවල පමණි. සහ පැරණි installers වලට අවසර දුන් පරිදි සංකේතනයකින් තොරව ස්ථාපනය කළ drive එකක, reset කිරීමක් යනු ආරක්ෂිතව මකා දැමීමක් නොව මකා දැමීමක් පමණි, එබැවින් දත්ත සංවේදී නම්, ඒ වෙනුවට fresh install එකක් කරන්න.

## මුරපද රහිත sudo

සමහර විට ඔබට `sudo` විමසීම නැවැත්වීමට අවශ්‍ය වේ, බොහෝ විට AI agent කෙනෙකු ඔබ වෙනුවෙන් දිගු කාලයක් පද්ධති වැඩ කරන විට. _Setup > Security > Passwordless Sudo_ මඟින් කොපමණ කාලයක් ප්‍රවේශයට ඉඩ දිය යුතුදැයි අසයි: **මිනිත්තු 15**, **පැය 1**, **දින 1**, හෝ **ස්ථිරවම**. ප්‍රවේශය ක්‍රියාත්මකව පවතින අතරතුර අනෙකුත් menu bar දර්ශකයන් අසල රතු අනතුරු ඇඟවීමේ නිරූපකයක් දිස් වේ. එය ක්ලික් කරන්න හෝ ප්‍රවේශය අක්‍රිය කිරීමට නැවත විධානය ධාවනය කරන්න. ඔබට `omarchy-sudo-passwordless 30` සමඟ ඔබගේම මිනිත්තු ගණනක් (1 සිට 1440 දක්වා) ලබා දිය හැක, හෝ `omarchy-sudo-passwordless permanent` භාවිත කළ හැක.

කාලානුරූප ප්‍රවේශය ස්වයංක්‍රීයව කල් ඉකුත් වේ, නියමිත කාලසීමාව ඉක්මවා ගිය suspend එකකින් නැවත ආරම්භ කළ වහාම ඇතුළුව. පරිගණකය නැවත ආරම්භ කිරීම එය කලින් අවසන් කරයි. ස්ථිර ප්‍රවේශය reboots වලින් පසුවද පවතින අතර ඔබ එය අක්‍රිය කරන තුරු සක්‍රියව පවතී.

Omarchy හි settings package එක යාවත්කාලීන කිරීම හෝ ඉවත් කිරීම එහි කල් ඉකුත්වීමේ සහාය වෙනස් වීමට පෙර ඕනෑම තාවකාලික අවසරයක් අවසන් කරයි. විධානය අවසර දීමේ හෝ පිරිසිදු කිරීමේ දෝෂයක් වාර්තා කරන්නේ නම්, තවත් අවසරයක් සක්‍රිය කිරීමට උත්සාහ කිරීමට පෙර එය විසඳන්න; දෝෂයක් යනු මුරපද රහිත ප්‍රවේශය අක්‍රිය බව නොවේ.

මෙය ගැන පැහැදිලි ඇසින් බලන්න: එය ක්‍රියාත්මකව පවතින අතරතුර, ඔබගේ පරිශීලකයා ලෙස ධාවනය වන ඕනෑම දෙයකට විමසීමකින් තොරව root ලෙස ඕනෑම දෙයක් කළ හැක. එය මුළු අරමුණම වන අතර, එය මුළු අවදානමද වේ.

## මුරපද රහිත පුරනය වීම

සමහර යන්ත්‍ර disk මුරපදය type කිරීමට කිසිවෙකු නොමැතිව ආරම්භ විය යුතුය: දුරස්ථ යන්ත්‍රයක්, home server එකක්, හෝ ඔබ agent කෙනෙකුට භාර දුන් එකක්. _Setup > Security > Passwordless Login_ මඟින් disk එක අගුළු හරින යතුරක් boot image එකට දමයි, එවිට යන්ත්‍රය කෙලින්ම ඔබගේ desktop එකට boot වේ, **ඊළඟ boot එක** සඳහා, **ඊළඟ boots 3** සඳහා, හෝ **සැමවිටම**. Sleep එකෙන් අවදි වීමද ඔබගේ මුරපදය ඇසීම නවත්වයි. එය අක්‍රිය කිරීමට නැවත එය ධාවනය කරන්න, එය disk එකෙන් යතුර ඉවත් කරයි.

එය ක්‍රියාත්මකව පවතින අතරතුර, යතුර එය සමඟම ගමන් කරන බැවින්, සංකේතනය තවදුරටත් එය ලබා ගන්නා කෙනෙකුගෙන් යන්ත්‍රය ආරක්ෂා නොකරයි. ඔබට අවශ්‍ය කාලය සඳහා පමණක් එය ක්‍රියාත්මක කරන්න.

## Secure Boot

Omarchy විසින් Omarchy-අත්සන් කළ bootloaders සහ kernels සමඟ x86_64 මත opt-in UEFI Secure Boot ලබා දෙයි. ඔබ ඔබගේ යන්ත්‍රයේ kernel අත්සන් යතුරු ජනනය කිරීම, ගබඩා කිරීම, හෝ rotate කිරීම සිදු නොකරයි: Omarchy විසින් bootloader එක සහ kernel එක මධ්‍යගතව අත්සන් කරයි, සහ `omarchy-boot-secure` මඟින් Microsoft හි යතුරු සමඟ Omarchy හි පොදු Root CA එක enroll කරයි.

Secure Boot සක්‍රිය කිරීමට පෙර, ඔබගේ යන්ත්‍රය මෙම අවශ්‍යතා සපුරාලන බව තහවුරු කරන්න:

- UEFI settings වල සක්‍රිය කළ **TPM 2.0** සහ **hardware IOMMU** (Intel VT-d හෝ AMD-Vi) සමඟ **x86_64 UEFI firmware**. BIOS/legacy boot, Intel සහ T2 Macs, Steam Deck, HP ZBook Ultra G3a 16, සහ ARM (`aarch64`) අද දින සහාය නොදක්වයි.
- **`systemd-boot` ක්‍රියාත්මකයි:** `omarchy-boot-backend` සමඟ පරීක්ෂා කරන්න. ඔබගේ යන්ත්‍රය Limine භාවිත කරයි නම්, පළමුව _Update > Secure Bootloader_ (`omarchy-update-secure-bootloader`) සමඟ මාරු වන්න, එය සම්පූර්ණ කිරීමට සාර්ථක boots දෙකක් අවශ්‍ය වේ, සහ `omarchy-boot-switch status` සමඟ `Switch: active` බව තහවුරු කරන්න. මාරු කිරීම Limine snapshots ඉවත් කරන අතර boot menu එකෙන් වෙනත් OS entries ඉවත් කළ හැක.
- **ක්‍රියාත්මක DKMS modules නැත:** kernel lockdown යටතේ, දේශීයව ගොඩනගන ලද අත්සන් නොකළ DKMS modules පූරණය කළ නොහැක. ඕනෑම `*-dkms` packages සහ `/var/lib/dkms` යටතේ ඉතිරි වූ trees ඉවත් කරන්න, හෝ පූර්ව ගොඩනගන ලද Omarchy driver packages (`linux-omarchy-nvidia-open`, `linux-omarchy-nvidia-580xx`, `linux-omarchy-ipu7`, `linux-omarchy-v4l2loopback`, `linux-omarchy-openrazer`) වෙත මාරු වන්න.
- **UEFI Setup Mode (හෝ පවතින `sbctl` යතුරු):** `omarchy-boot-secure` හට Omarchy හි Root CA එක enroll කළ හැකි වන පරිදි Secure Boot යතුරු Setup Mode වෙත ඉවත් කිරීමට ඔබගේ firmware එක ඉඩ දිය යුතුය. Firmware එක Secure Boot යතුරු කළමනාකරණය සඟවන ලැප්ටොප් (බොහෝ Razer Blade මාදිලි වැනි) වලට Omarchy විසින් Microsoft-අත්සන් කළ shim එකක් නිකුත් කරන තුරු custom CAs enroll කළ නොහැක.
- **Hibernation සම්බන්ධයෙන් වන හුවමාරුව:** kernel lockdown මඟින් තහවුරු නොකළ hibernation images නැවත ආරම්භ කිරීම අවහිර කරයි, එබැවින් Secure Boot සක්‍රියව පවතින අතරතුර hibernation ලබා ගත නොහැක.

### Secure Boot සක්‍රිය කිරීම

1. `omarchy update` ධාවනය කර නව kernel එකක් ස්ථාපනය කර ඇත්නම් reboot කරන්න.

2. Setup tool එක ස්ථාපනය කර UEFI settings ස්පර්ශ කිරීමට පෙර ඔබගේ යන්ත්‍රය පරීක්ෂා කරන්න:

   ```bash
   omarchy-pkg-add omarchy-boot-secure
   sudo omarchy-boot-secure --check
   ```

3. ඔබ **BitLocker** සමඟ Windows dual-boot කරන්නේ නම්, කිසිදු Secure Boot යතුරක් හෝ settings වෙනස් කිරීමට පෙර (User Mode යතුරු යාවත්කාලීන කිරීම් ඇතුළුව) elevated Windows PowerShell එකක BitLocker අත්හිටුවන්න, සහ ඔබගේ ඉලක්කම් 48ක BitLocker recovery යතුර ළඟ තබා ගන්න:

   ```powershell
   Suspend-BitLocker -MountPoint C: -RebootCount 0
   ```

4. **UEFI Setup Mode එකට ඇතුළු වන්න (එක් වරක් කළ යුතු BIOS පියවර).** ඔබ දැනටමත් User Mode එකේ `sbctl` සමඟ යතුරු කළමනාකරණය කරන්නේ නම් හෝ Omarchy හි Root CA එක දැනටමත් enroll කර ඇත්නම් මෙම පියවර මඟ හරින්න. ඔබට තබා ගැනීමට අවශ්‍ය ඕනෑම custom keys උපස්ථ කරන්න, `systemctl reboot --firmware-setup` සමඟ UEFI settings වෙත reboot කරන්න, සහ **සියලුම** Secure Boot යතුරු ඉවත් කරන්න (_Restore Factory Keys_, Dell හි _Reset All Keys_, හෝ _Reset BIOS Defaults_ තෝරන්න එපා):

   | Firmware / විකුණුම්කරු | Setup Mode එකට ඇතුළු විය යුතු ස්ථානය |
   |---|---|
   | **Framework (InsydeH2O)** | _Security > Secure Boot > Erase all Secure Boot Settings_ (_Enforce Secure Boot_ සක්‍රියව තබා ගන්න). |
   | **Dell** | _Boot Configuration > Secure Boot > Expert Key Management > Enable Custom Mode > Delete All Keys_. _Custom Mode_ සක්‍රියව තබා _Reset All Keys_ වළකින්න. Discrete GPUs සහිත Dell XPS desktops වල (XPS 8950/8960 වැනි), යතුරු මැකීමෙන් පසු POST හිස් වන්නේ නම් monitor එක integrated display output එකට මාරු කරන්න. |
   | **ThinkPad / Lenovo** | **සියලුම** Secure Boot යතුරු ඉවත් කරන _Security > Secure Boot_ යටතේ ඇති මාදිලියට විශේෂිත විකල්පය භාවිත කරන්න. `PK` පමණක් ඉවත් කිරීමෙන් `KEK` සහ `db` වෙනස් කළ නොහැකිව පැවතිය හැක. |
   | **AMI Aptio (ASUS, MSI, Gigabyte, desktops)** | _Security_ හෝ _Boot > Secure Boot > Secure Boot Mode: Custom > Key Management > Clear Secure Boot Keys_ (හෝ _Delete all Secure Boot variables_). |

5. නැවත Omarchy වෙත boot වී Secure Boot සක්‍රිය කරන්න:

   ```bash
   sudo omarchy-boot-secure enable
   ```

6. Reboot කරන්න. බොහෝ boards enrollment එකෙන් පසු ස්වයංක්‍රීයව Secure Boot ක්‍රියාත්මක කරයි; ඔබගේ එක එය අක්‍රියව තබන්නේ නම්, UEFI settings විවෘත කර **Secure Boot** යන්න **Enabled** ලෙස සකසන්න. නැවත Omarchy වෙත boot වීමෙන් පසු, සියලුම පරීක්ෂාවන් 14ම සමත් වන බව තහවුරු කරන්න:

   ```bash
   sudo omarchy-boot-secure status
   ```

7. ඔබ Windows dual-boot කරන්නේ නම්, එය පිරිසිදුව ආරම්භ වන බව තහවුරු කිරීමට ඔබගේ firmware boot menu එක හරහා Windows වෙත boot වන්න. පියවර 3 දී BitLocker අත්හිටුවා ඇත්නම්, elevated PowerShell එකක `Confirm-SecureBootUEFI` විසින් `True` ලබා දෙන බව තහවුරු කර යාවත්කාලීන කළ Secure Boot database එකට එරෙහිව එය නැවත seal වන පරිදි BitLocker නැවත ආරම්භ කරන්න:

   ```powershell
   Resume-BitLocker -MountPoint C:
   ```

Omarchy හි kernel එක හෝ `systemd-boot` මත කිසිවිටක `sbctl sign` ධාවනය නොකරන්න — දෙකම Omarchy විසින් පූර්ව-අත්සන් කර පැමිණෙන අතර, `omarchy-boot-secure` දේශීයව නැවත අත්සන් කළ පිටපත් ප්‍රතික්ෂේප කරයි.

### Secure Boot අක්‍රිය කිරීම

1. ඔබ BitLocker සමඟ Windows dual-boot කරන්නේ නම්, UEFI Secure Boot settings වෙනස් කිරීමට හෝ factory keys ප්‍රතිස්ථාපනය කිරීමට පෙර BitLocker අත්හිටුවන්න (`Suspend-BitLocker -MountPoint C: -RebootCount 0`).
2. UEFI firmware settings වෙත reboot වී **Secure Boot** යන්න **Disabled** ලෙස සකසන්න.
3. නැවත Omarchy වෙත boot වී ධාවනය කරන්න:

   ```bash
   sudo omarchy-boot-secure disable
   ```

Firmware එක තවමත් Secure Boot සක්‍රිය බව වාර්තා කරන අතරතුර `omarchy-boot-secure disable` ප්‍රතික්ෂේප කරයි, එවිට ඔබට අහම්බෙන් ඔබගේ යන්ත්‍රය boot කළ නොහැකිව තැබිය නොහැක. අක්‍රිය කළ පසු, ඔබට විකල්පයක් ලෙස BIOS හි factory keys ප්‍රතිස්ථාපනය කර ඉන්පසු BitLocker නැවත ආරම්භ කිරීමට Windows වෙත boot විය හැක.

### දෝෂ නිරාකරණය

- **`Active DKMS modules (...) cannot load under lockdown=integrity`:** ලැයිස්තුගත `*-dkms` package එක සහ `/var/lib/dkms` යටතේ ඉතිරි වූ directory එක ඉවත් කරන්න, හෝ `linux-omarchy-nvidia-open` හෝ `linux-omarchy-nvidia-580xx` වැනි පූර්ව ගොඩනගන ලද අත්සන් කළ package එකකට මාරු වන්න, ඉන්පසු `sudo omarchy-boot-secure --check` නැවත ධාවනය කරන්න.
- **`File is immutable: .../KEK-...` හෝ `db-...`:** ඉවත් කර ඇත්තේ `PK` පමණයි. **සියලුම** Secure Boot යතුරු ඉවත් කරන firmware විකල්පය භාවිත කරන්න, reboot කරන්න, සහ `sudo omarchy-boot-secure enable` නැවත උත්සාහ කරන්න.
- **`Stored kernel image has an extra signature` හෝ `Signed systemd-boot loader has an extra signature`:** `sudo sbctl remove-file <path>` සමඟ වාර්තා කළ path එක untrack කරන්න, `linux-omarchy` හෝ `systemd-boot-omarchy-signed` නැවත ස්ථාපනය කරන්න, `sudo omarchy-boot-rebuild` ධාවනය කරන්න, සහ නැවත උත්සාහ කරන්න.
- **Factory reset එකක් හෝ පැරණි snapshot restore එකක් අතරතුර `Omarchy Secure Boot is enabled`:** පළමුව firmware එකේ Secure Boot අක්‍රිය කර `sudo omarchy-boot-secure disable` ධාවනය කරන්න.

## අත්සන් යතුරු

සියලුම ISO අත්සන් සහ Omarchy repo package සඳහා පොදු යතුර `40DFB630FF42BCFFB047046CF0134EE680CAC571` වේ ([openpgp.org හි තහවුරු කරන්න](https://keys.openpgp.org/search?q=pkgs%40omarchy.org)). `omarchy/omarchy-keyring` package එකෙහිද මෙය අඩංගු වන අතර ඕනෑම අනාගත යාවත්කාලීනයක් බාධාවකින් තොරව ලබා දීමට එය භාවිත කරනු ඇත.

ඕනෑම ISO නිකුතුවක් සඳහා අත්සන එහි URL එකට `.sig` එකතු කිරීමෙන් ඔබට සොයාගත හැක, උදාහරණයක් ලෙස `https://iso.omarchy.org/omarchy-x.x.x-x86.iso.sig` හෝ `https://iso.omarchy.org/omarchy-x.x.x-aarch64.iso.sig`.
