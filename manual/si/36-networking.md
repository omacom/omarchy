# ජාලකරණය

Wi-Fi වෙත යාමට, [ඉහළ තීරුවේ](09-the-top-bar.md) ජාල නිරූපකය ක්ලික් කරන්න හෝ `Super + Ctrl + N` ඔබන්න. එම පැනලය Wi-Fi ජාල සඳහා ස්කෑන් කරයි, සංඥා ශක්තිය පෙන්වයි, සහ සම්බන්ධ වේ. Ethernet සඳහා කිසිවක්ම අවශ්‍ය නැත: එය ප්ලග් කරන්න, එය වැඩ කරයි.

ඔබ ටර්මිනලයේම සිටීමට කැමති නම්, `nmtui` ඔබට එම පාලනම ලබා දෙයි, සහ `omarchy network` විධාන කාණ්ඩයක්ද ඇත, එය [පහත](#networking-from-the-terminal) ආවරණය කර ඇත. මේ සියල්ල පිටුපස ඇත්තේ NetworkManager ය, සම්මත Linux ජාලකරණ සේවාව.

## හෝටල් සහ ගුවන් තොටුපළ Wi-Fi වෙත පුරනය වීම

හෝටල්, ගුවන් තොටුපළ, සහ කෝපි කඩ බොහෝ විට ඔබට ඔවුන්ගේ Wi-Fi වෙත සම්බන්ධ වීමට ඉඩ දෙයි, නමුත් ඔබ වෙබ් පිටුවක පුරනය වන තුරු හෝ ඔවුන්ගේ කොන්දේසි පිළිගන්නා තුරු අන්තර්ජාලය අවහිර කරයි. ජාලයක් මෙය කරන විට Omarchy එය දකියි.

1. ජාල පැනලයෙන් (`Super + Ctrl + N`) වෙනදා මෙන් ජාලයට සම්බන්ධ වන්න.
2. ජාලය _Sign-in required_ ලෙස සලකුණු කර ඇත, සහ පැනලය _Sign into network_ බොත්තමක් පෙන්වයි. එය ක්ලික් කරන්න.
3. ජාලයේ පුරනය වීමේ පිටුව කුඩා පාවෙන කවුළුවක විවෘත වේ. පුරනය වන්න හෝ කොන්දේසි පිළිගන්න.
4. ඔබ අන්තර්ජාලයට සම්බන්ධ වූ පසු කවුළුව තනිවම වැසෙයි.

ඔබ [Tailscale](#tailscale) exit node එකක් භාවිතා කරන්නේ නම්, ඔබ පුරනය වන අතරතුර Omarchy එය විරාම කරයි, මන්ද පුරනය වීමේ පිටුවට tunnel එක හරහා ළඟා විය නොහැකි බැවිනි, සහ ඔබ අන්තර්ජාලයට සම්බන්ධ වූ පසු එම exit node එකම නැවත ක්‍රියාත්මක කරයි. එය දෙකම කරන විට දැනුම්දීමක් ඔබට කියයි.

ඒ වෙනුවට පැනලය _Limited internet access_ යැයි කියන්නේ නම්, ජාලයට පිරිනැමීමට පුරනය වීමේ පිටුවක් නැත. එය සම්බන්ධ වී ඇත, නමුත් එය පිටුපස ඇති අන්තර්ජාලය පිළිතුරු දෙන්නේ නැත.

## ඔබේ Wi-Fi බෙදා ගැනීම

දිගු මුරපදයක් හඬින් කියවනවා වෙනුවට, ඔබ Wi-Fi මත සිටියදී Omarchy මෙනුවේ (`Super + Space`) _Setup > Network > QR Code_ ධාවනය කරන්න. එය ඕනෑම දුරකථන කැමරාවකින් ස්කෑන් කර සම්බන්ධ විය හැකි QR code එකක් තිරය මත තබයි. එය එහි ඇති බව දැනගත් පසු ඔබ බලාපොරොත්තු වනවාට වඩා එය භාවිතා කරන දෙයකි.

ඔබට සැබවින්ම මුරපදයම අවශ්‍ය නම්, `omarchy network password <interface>` එය මුද්‍රණය කරයි.

## රැකියා සහ විශ්වවිද්‍යාල Wi-Fi

eduroam හෝ රැකියා Wi-Fi සඳහා, ඔබේ ආයතනයේ Linux සැකසුම් උපදෙස් අනුගමනය කරන්න. එය සපයන connection profile එක භාවිතා කරන්න, නැතහොත් එය NetworkManager තුළ නියම කරන authentication method එක, trusted certificate එක, සහ server name එක වින්‍යාස කරන්න.

Omarchy ජාල පැනලයට සහ එහි Wi-Fi විධානයට පරිශීලක නාමයකින් සහ මුරප්‍රකාශයකින් PEAP/MSCHAPv2 profile එකක් සෑදිය හැක. දෙකම server certificate සැකසුම් හිස්ව තබයි, ඒ නිසා ඔබේ පරිගණකයට ජාලය ඔබේ ආයතනයට අයත් බව තහවුරු කළ නොහැක.

## සැඟවුණු ජාල

එහි නම විකාශනය නොකරන ජාලයක් ලැයිස්තුවේ නොසිටියි, ඒ නිසා ඔබ ටර්මිනලයෙන් නමින් එයට සම්බන්ධ වේ:

```
nmcli --ask device wifi connect "Basement" hidden yes
```

ඉල්ලා සිටියහොත්, Wi-Fi මුරපදය ඇතුළත් කරන්න. NetworkManager ඊළඟ වතාව සඳහා සම්බන්ධතාව සුරකියි.

## Ethernet මත ස්ථිතික IP එකක්

Ethernet එහි ලිපිනය ස්වයංක්‍රීයව ලබා ගනියි. ඔබට ස්ථාවර එකක් අවශ්‍ය නම්, උදාහරණයක් ලෙස server එකක් සඳහා හෝ DHCP නැති ජාලයක් සඳහා, එය ටර්මිනලයෙන් සකසන්න:

```
omarchy network ethernet static 192.168.1.50/24 --gateway 192.168.1.1 --dns 1.1.1.1
```

`omarchy network ethernet dhcp` ස්වයංක්‍රීය ලිපින ලබාදීම යළි ඇති කරයි, සහ `omarchy network ethernet status` link speed එක සහ වත්මන් ලිපිනය පෙන්වයි. ඔබ `--dns` සමඟ DNS සකසන්නේ නම්, wired profile එක එම සැකසුම තබා ගනියි. පද්ධතිය පුරා ස්වයංක්‍රීය DNS යළි ඇති කිරීමට, _Setup > Network > DNS > DHCP_ තෝරන්න.

## ටර්මිනලයෙන් ජාලකරණය

ජාල පැනලය කරන හැම දෙයකටම විධානයක් ඇත, එය ඔබේ agent ද භාවිතා කරන දේය:

| විධානය | එය කරන දේ |
| --- | --- |
| `omarchy network wifi status` | රේඩියෝව, සම්බන්ධතාව, සංඥාව, band එක, සහ IP |
| `omarchy network wifi list --rescan` | අසල ජාල (`--known` සුරකින ලද ඒවා සඳහා) |
| `omarchy network wifi connect <ssid>` | ජාලයකට සම්බන්ධ වන්න |
| `omarchy network wifi disconnect` | වත්මන් ජාලය හැර යන්න |
| `omarchy network wifi forget <ssid>` | සුරකින ලද ජාලයක් මකන්න |
| `omarchy network wifi on`, `off`, `toggle` | Wi-Fi රේඩියෝව |
| `omarchy network ethernet status` | Wired interfaces, link speed එක, සහ IP |
| `omarchy network ethernet static`, `dhcp` | ස්ථාවර හෝ ස්වයංක්‍රීය ලිපිනය |

script එකකට කියවිය හැකි ප්‍රතිදානයක් සඳහා ඒවායින් බොහෝමයකට `--json` එක් කරන්න.

## DNS

Omarchy ඔබේ ජාලය DHCP හරහා ලබා දෙන ඕනෑම DNS එකක් භාවිතා කරයි. ඔබට _Setup > Network > DNS_ යටතේ මුළු යන්ත්‍රය සඳහාම එය අභිබවා යා හැක, එහිදී Cloudflare සහ Google එක් ක්ලික් එකක් දුරින් ඇත. ඔබේම servers ටයිප් කිරීමට _Custom_ තෝරන්න.

ටර්මිනලයෙන්, `omarchy dns` වත්මන් provider මුද්‍රණය කරයි සහ `omarchy dns Cloudflare` එකක් සකසයි.

## Wi-Fi band එක සවි කිරීම

ඔබේ router එක 2.4GHz, 5GHz, සහ 6GHz එකම ජාල නාමය මත තබන්නේ නම්, ඔබේ laptop එක සමහර විට මන්දගාමී එකට ඇලී සිටියි. `omarchy network band` ඔබ සිටින band එක පෙන්වයි, සහ `omarchy network band 5` එය සවි කරයි. එයට නැවත තෝරා ගැනීමට ඉඩ දීමට `auto` භාවිතා කරන්න.

මෙය නිශ්චිත access point එකක් වෙනුවට band එක සවි කරයි, ඒ නිසා ඔබ වෙනදා මෙන් APs අතර රෝමිං කරයි.

## එය කොතරම් වේගවත්ද?

_Trigger > Speed Test > Network Speed Test_ dial යුගලයක් සමඟ ඔබේ සැබෑ ඉහළ සහ පහළ වේගය මනියි. ටර්මිනලයෙන් එය `omarchy network speedtest down` හෝ `up` වේ. එය Omarchy හිම සේවාවට එරෙහිව මනින අතර එහිම test transfers පමණක් ගණන් ගනියි, ඒ නිසා එකම වේලාවේ ක්‍රියාත්මක වන වෙනත් downloads ප්‍රතිඵලය මන්දගාමී කළ හැකි වුවත් එයට එකතු නොවේ. (ඔබ අනෙක් බාධාව benchmark කරන්නේ නම්, එම මෙනුවේම එය අසල disk speed test එකක් ඇත.)

## ඔබේ පරිගණකයට නම වෙනස් කිරීම

ඔබේ පරිගණකයේ නම යනු වෙනත් යන්ත්‍ර ජාලය මත සහ Tailscale තුළ දකින දේය. ඔබ සැකසුමේදී එය තේරුවා, සහ ඔබ එය Omarchy මෙනුවේ _Setup > Network > Hostname_ සමඟ, හෝ ටර්මිනලයක `omarchy setup hostname workshop` සමඟ වෙනස් කරයි.

නාමයකට අකුරු, අංක, සහ hyphens භාවිතා කළ හැක, අක්ෂර 63 ක් දක්වා, සහ hyphen එකකින් ආරම්භ හෝ අවසන් විය නොහැක.

## ෆයර්වෝලය

ෆයර්වෝලය පෙරනිමියෙන් ක්‍රියාත්මක වන අතර ඇතුළු වන සියලු traffic අවහිර කරයි, එක් ව්‍යතිරේකයක් සමඟ: port 53317, ඒ නිසා LocalSend ගොනු බෙදා ගැනීම (බලන්න [GUIs](20-guis.md)) කෙලින්ම වැඩ කරයි.

මෙම යන්ත්‍රයට දුරස්ථව පුරනය වීම සඳහා වන SSH, ඔබ එය _Setup > Security > SSH > Allow SSH Logins_ සමඟ ක්‍රියාත්මක කරන තුරු අක්‍රියව ඇත, එය සේවාව ආරම්භ කරයි, brute force වලට එරෙහිව rate-limited port 22 විවෘත කරයි, සහ key එකක් අනුමත කරයි. Docker ද අගුළු දමා ඇත, ඒ නිසා containers වලට අහම්බෙන් ලෝකයට තමන්ව නිරාවරණය කළ නොහැක. මුළු කතාව සඳහා [ආරක්ෂාව](49-security.md#the-firewall) බලන්න.

## Tailscale

[Tailscale](https://tailscale.com/) යනු අන්තර්ජාලය හරහා ඔබේ සියලු පරිගණක සහ servers වෙත ළඟා වීම සරල සහ ආරක්ෂිත කරන mesh VPN එකකි. එය _Install > Service > Tailscale_ සමඟ ස්ථාපනය කරන්න.

එය ඔබට ඉහළ තීරුවේ Tailscale පැනලයක් ලබා දෙයි, එය ඔබේ tailnet එක (ඔබේ පුද්ගලික යන්ත්‍ර ජාලය සඳහා Tailscale හි නම) සම්බන්ධ කරයි සහ විසන්ධි කරයි, accounts මාරු කරයි, සහ exit node එකක් තෝරයි. ඔබේම යන්ත්‍ර සහ Mullvad regions දෙකම එම ලැයිස්තුවේ පෙන්වයි.

පැනලය ඔබේ යන්ත්‍ර ද බ්‍රවුස් කරයි, සහ එහිදියි Taildrop, Tailscale හි ගොනු යැවීම, ජීවත් වන්නේ:

| යතුර | තේරූ යන්ත්‍රය මත |
| --- | --- |
| `s` | එයට ගොනු යවන්න |
| `c` | එහි IP පිටපත් කරන්න |
| `n` | එහි නම පිටපත් කරන්න |
| `d` | එහි සම්පූර්ණ DNS නම පිටපත් කරන්න |

ටර්මිනලයේ සමාන දෙය `omarchy tailscale send <machine> [file...]` වේ. ඔබට එවන ලද ගොනු ස්වයංක්‍රීයව `~/Downloads` වෙත වැටෙයි, සහ පැමිණීමක් නිවේදනය කරන දැනුම්දීම ඔබ එය ක්ලික් කර විවෘත කරන තුරු හෝ ඉවත දමන තුරු බලා සිටියි, ඒ නිසා ඔබ නැති අතරතුර මතුවන ගොනුවක් ඔබ ආපසු එන විට තවමත් එහි ඇත.

එය ස්ථාපනය කිරීම Tailscale admin console එක සඳහා web app එකක්ද එක් කරයි.

### තවත් tailnet එකක් වෙත ළඟා වීම

Tailscale එකවර ඇත්තේ එක් tailnet එකක පමණි, ඒ නිසා ඔබේ home tailnet එකෙන් work machines වෙත ළඟා වීම යනු එහා මෙහා මාරු වෙමින් සිටීමයි. bridge එකක් ඔබට එය ඉතිරි කරයි. Tailscale පැනලයේ අනිත් සම්බන්ධතාව තෝරන්න සහ `b` ඔබන්න (හෝ එහි bridge බොත්තම), browser එකේ එයට පුරනය වන්න, සහ Tailscale ඇති තැනම තිබියදී එහි යන්ත්‍ර ssh හරහා `<machine>.<tailnet>.local` හිදී පිළිතුරු දෙයි:

```
ssh server.example.com.local
```

එය ssh හරහා යන හැම දෙයක්ම ආවරණය කරයි, git, rsync, scp, සහ remote terminals වැනි. එහි වෙබ් අඩවි Chromium, Chrome, සහ Brave හිදී ඔවුන්ගේම නම් වලින් විවෘත වේ, `https://server.example.com` හෝ යන්ත්‍රයේ `ts.net` නම වැනි, bridging කිරීමෙන් පසු browser එක නැවත ආරම්භ වූ පසු, එය Omarchy ඔබට කර දීමට ඉදිරිපත් වේ. bridge එක අක්‍රියව තිබියදී, එම අඩවි කෙලින්ම සම්බන්ධ වේ, ඒ නිසා Tailscale එකම එම tailnet එක මත ඇති විටද ඒවා තවමත් විවෘත වේ. bridge එක අනිත් tailnet එකේ එයටම අයත් යන්ත්‍රයක් ලෙස පෙන්වයි, මෙයට `-bridge` අවසානයේ එක් කර නම් කර ඇත, සහ ඔබ නැවත වරක් `b` ඔබන තුරු සෑම පුරනය වීමකදීම එය නැවත ආරම්භ වේ. එය එයින් ඉවත් කරයි, එය යමෙකු admin console එකේ එය ඉවත් කරන තුරු අනිත් tailnet එකේ යන්ත්‍ර ලැයිස්තුවේ offline ලෙස එය තබයි. එහි යන්ත්‍ර පැනලයේ Machines යටතේද පෙන්වයි, ssh ඒවා වෙත ළඟා වන නමින්, සහ Taildrop එහි ඔබේම devices සමඟ දෙආකාරයෙන්ම වැඩ කරයි: පැනලයෙන් ඔවුන්ට ගොනු යවන්න, සහ ඔවුන් bridge එකට එවන දේ වෙනත් ඕනෑම දෙයක් මෙන් `~/Downloads` වෙත වැටෙයි. ටර්මිනලයේ සමාන දෙය `omarchy tailscale bridge add|remove|list` වේ.

## වෙනත් VPNs

Tailscale සහ NordVPN සඳහා _Install > Service_ යටතේ installers ඇත (බලන්න [වාණිජ යෙදුම් සහ සේවා](22-commercial-apps-services.md)). ඔබේ සේවාදායකයා හෝ provider config file එකක් ලෙස ඔබට ලබා දෙන VPN එකක් සඳහා, ඔබ ටර්මිනලයෙන් කෙලින්ම NetworkManager භාවිතා කරයි. ජාල පැනලය VPN සම්බන්ධතා ලැයිස්තු නොකරයි, ඒ නිසා ඒවා ක්‍රියාත්මක කිරීම සහ අක්‍රිය කිරීමද එහි සිදු වේ.

**WireGuard** සඳහා කිසිවක් ස්ථාපනය කිරීම අවශ්‍ය නැත. ඔබට ලබා දුන් `.conf` ගොනුව සමඟ:

```
nmcli connection import type wireguard file ~/Downloads/work.conf
nmcli connection up work
nmcli connection down work
```

සම්බන්ධතාව ගොනුව අනුව නම් කර ඇත. NetworkManager ආයාත කරන ලද tunnel එක සඳහා automatic connection සක්‍රිය කරයි. අතින් ආරම්භ කිරීමට ඔබට අවශ්‍ය සම්බන්ධතාවක් සඳහා, `nmcli connection modify work connection.autoconnect no` ධාවනය කරන්න. මුල් configuration file එක පුද්ගලිකව තබා ගන්න, මන්ද එහි ඔබේ private key අඩංගු වේ.

**OpenVPN** සඳහා පළමුව NetworkManager හි plugin එක අවශ්‍ය වේ, එය පෙර-ස්ථාපනය කර නැත:

```
omarchy pkg add networkmanager-openvpn
nmcli connection import type openvpn file ~/Downloads/work.ovpn
nmcli --ask connection up work
```

VPN එකට ඒවා අවශ්‍ය නම් `--ask` පරිශීලක නාමය සහ මුරපදය ඉල්ලා සිටියි. `nmtui` ට _Activate a connection_ යටතේ ඕනෑම වර්ගයක් ක්‍රියාත්මක කිරීමට සහ අක්‍රිය කිරීමටද හැක.

## එය වැඩ කිරීම නතර වූ විට

reboot කිරීමට පෙර, වරදකාරී කොටස තනිවම නැවත ආරම්භ කිරීමට උත්සාහ කරන්න: Omarchy මෙනුවේ _Update > Hardware > Wi-Fi_. බලන්න [දෝෂ නිරාකරණය](50-troubleshooting.md#wi-fi-bluetooth-audio-or-the-trackpad-just-stopped-working).

Wi-Fi සහ Bluetooth දෘඩාංග කිසිසේත් වැඩ කරන්නේ දැයි පරීක්ෂා කිරීමට, `omarchy rollcall` ධාවනය කරන්න. බලන්න [මගේ සියලු දෘඩාංග වැඩ කරනවාද?](50-troubleshooting.md#is-all-my-hardware-working).
