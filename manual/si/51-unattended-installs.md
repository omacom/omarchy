# අවධානයෙන් තොරව කරන ස්ථාපනයන්

Omarchy ISO එකට කිසිවෙකු යතුරුපුවරුව අසල නොමැතිවම තනිවම ස්ථාපනය විය හැක. ස්ථාපකයට එහි වින්‍යාස ගොනු රැගත් `cidata` ලෙස ලේබල් කළ දෙවන drive එකක් හමු වුවහොත්, එය ඒවා පිටපත් කර ගනී, සැකසුම් wizard එක සම්පූර්ණයෙන්ම මඟ හරියි, සහ තනිවම නිම කළ පද්ධතියට reboot වේ. විශේෂ ISO build එකක් නැත, අමතර boot menu entry එකක් නැත — එවැනි drive එකක් සම්බන්ධ කර නොමැති නම්, කිසිවක් වෙනස් නොවන අතර ඔබට සාමාන්‍ය wizard එක ලැබේ.

මෙය Omarchy, ඉවත දැමිය හැකි dev environments සඳහා පදනම් image එකක් ලෙස විශිෂ්ට කරයි: Proxmox තුළ හෝ Packer සමඟ VM එකක් සාදන්න, එය boot කරන්න, එය restart වූ පසු disk password එක එක් වරක් type කරන්න, SSH හරහා ඇතුළු වන්න. `cidata` යනු cloud-init `NoCloud` ලේබලයයි, එබැවින් පොදු virtualization මෙවලම් සියල්ලම දැනටමත් එවැනි drive එකක් සම්බන්ධ කරන ආකාරය දනී.

## වින්‍යාස ගොනු

එම ගොනු යනු ස්ථාපකයේම wizard එක ලියන දේමයි, එබැවින් ආරම්භක කට්ටලයක් ලබා ගැනීමට ඇති පහසුම ක්‍රමය නම් එක් interactive ස්ථාපනයක් (උදාහරණයක් ලෙස VM එකක) ක්‍රියාත්මක කර එය `/root` තුළට ලියූ දේ පිටපත් කිරීමයි:

| ගොනුව | අවශ්‍යද | අරමුණ |
|------|----------|---------|
| `user_configuration.json` | ඔව් | තැටිය, ධාරක නාමය, වේලා කලාපය, යතුරුපුවරුව |
| `user_credentials.json` | ඔව් | පරිශීලක නාමය සහ මුරපද hash එක, සහ LUKS passphrase එක |
| `authorized_keys` | නැත | SSH මහජන යතුරු, පේළියකට එක බැගින් |
| `tailscale_authkey` | නැත | පළමු boot එකේදී ඔබේ tailnet එකට සම්බන්ධ වීම සඳහා Tailscale auth key එක |

`user_credentials.json` සඳහා මුරපද hash එක `openssl passwd -6 "yourpassword"` සමඟ ජනනය කරන්න.

git commits සඳහා නම සහ email එක ස්ථාපනයේ කොටසක් නොවේ. උදාහරණයක් ලෙස SSH හරහා, යන්ත්‍රය ක්‍රියාත්මක වූ පසු `omarchy setup git --name "Jane Doe" --email jane@example.com` සමඟ ඒවා එක් වරක් සකසන්න.

ඔබට `user_credentials.json` වෙනුවට `defer-provisioning` නමැති හිස් ගොනුවක් ද තැබිය හැක. එය ඔබ interactive ආකාරයට ද ක්‍රියාත්මක කළ හැකි [තවත් අයිතිකරුවෙකු සඳහා සූදානම් කරන ස්ථාපනයම](02-getting-started.md) ක්‍රියාත්මක කරයි: යන්ත්‍රය කිසිදු පුද්ගලික විස්තරයකින් තොරව ස්ථාපනය වන අතර, එය පළමුව boot කරන ඕනෑම අයෙකු තම යතුරුපුවරුව තෝරා තම පරිශීලකයා නිර්මාණය කරයි. එය imaging rigs සඳහා වන ප්‍රකාරයයි, එහිදී drive එක කිසිවෙකුගේ credentials කිසිසේත් රැගෙන නොයා යුතුය.

## SSH ප්‍රවේශය

`authorized_keys` ඇති විට, ස්ථාපනය එම යතුරු පරිශීලකයාගේ `~/.ssh/authorized_keys` ලෙස සකසයි, `sshd` සක්‍රීය කරයි, සහ ඒ සඳහා firewall එක විවෘත කරයි. (සාමාන්‍ය Omarchy ස්ථාපනයක් openssh සමඟ එන්නේ service එක අක්‍රීය කර port එක වසා ඇතිවයි, එබැවින් අවධානයෙන් තොරව ස්ථාපනය කළ යන්ත්‍රයකට වෙනත් ආකාරයකින් ළඟා විය නොහැකි වනු ඇත.) ස්ථාපනය ඔබේ යතුරු එකතු කිරීම පමණක් කරයි — එය SSH daemon එකේ අනෙකුත් සත්‍යාපන සැකසුම් කිසිවක් ලිහිල් නොකරයි.

`tailscale_authkey` ඇති විට, ඒ වෙනුවට යන්ත්‍රය පළමු boot එකේදී ඔබේ tailnet එකට සම්බන්ධ වේ: Tailscale ISO එකේ බණ්ඩල් කර ඇති packages වෙතින් ස්ථාපනය වේ, firewall එක tailnet interface එකට ඉඩ දෙයි, සහ යන්ත්‍රයට සැබවින්ම network එක ලැබුණු වහාම පසුබිම් job එකක් සම්බන්ධ වීම ක්‍රියාත්මක කරමින්, එය සාර්ථක වන තෙක් නැවත නැවතත් උත්සාහ කරයි. එක් drive image එකකට බොහෝ යන්ත්‍රවලට සේවය කළ හැකි වන පරිදි නැවත භාවිත කළ හැකි, පූර්ව-අවසර ලත් key එකක් භාවිත කරන්න.

## cidata drive එක ගොඩනැගීම

නිවැරදි ලේබලය ඇති ඕනෑම filesystem එකක් ක්‍රියා කරයි. කුඩා ISO එකක් පහසුම ක්‍රමයයි:

```bash
mkdir cidata
cp user_configuration.json user_credentials.json authorized_keys cidata/
genisoimage -output cidata.iso -volid cidata -joliet -rock cidata/
```

ඉන්පසු එය Omarchy ISO එක සමඟ VM එකට සම්බන්ධ කරන්න. මෙන්න සම්පූර්ණ Proxmox උදාහරණයක්:

```bash
qm create 101 --name my-omarchy \
  --bios ovmf --machine q35 --cpu host --cores 4 --memory 8192 \
  --ostype l26 --scsihw virtio-scsi-single \
  --efidisk0 local-lvm:0,efitype=4m,pre-enrolled-keys=0 \
  --scsi0 local-lvm:40,discard=on,iothread=1 \
  --net0 virtio,bridge=vmbr0 --vga virtio --serial0 socket \
  --ide2 local:iso/omarchy.iso,media=cdrom \
  --ide3 local:iso/cidata.iso,media=cdrom \
  --boot order='scsi0;ide2'

qm start 101
```

boot order එකේ තැටිය පළමුව ලැයිස්තුගත කර ඇත්තේ ඕනෑම අරමුණක් ඇතුවයි: හිස් තැටිය පළමු boot එකේදී ISO එකට මඟ හැරෙයි, සහ ස්ථාපිත පද්ධතිය ඊට පසු සැමවිටම තැටියෙන් boot වේ.

## අවවාද දෙකක්

සෑම ස්ථාපනයක්ම සංකේතනය කර ඇති බැවින්, අවධානයෙන් තොරව කරන ස්ථාපනයන් සම්පූර්ණයෙන්ම අවධානයෙන් තොර ඒවා නොවේ — සෑම boot එකකදීම කිසිවෙකු තවමත් LUKS passphrase එක type කළ යුතුය. කිසිවෙකු එහි නොමැතිව boot විය යුතු යන්ත්‍රයකට එහි පළමු boot එකෙන් පසු [මුරපදයකින් තොරව පිවිසීම](48-security.md#passwordless-login) සක්‍රීය කළ හැක. `defer-provisioning` සමඟ, පළමු boot එක සැකසුම සඳහා තනිවම අගුළු ඇර ගනී, සහ එහිදී තෝරා ගන්නා මුරපදය ඉන් පසුව drive එක අගුළු අරියි.

passphrase එක `user_credentials.json` හි ඉහළ මට්ටමේ `encryption_password` ලෙස යයි — archinstall එය කියවන්නේ එතැනින් මිස `user_configuration.json` හි `disk_encryption` block එකෙන් නොවේ — එබැවින් cidata drive එක එය වන රහස ලෙසම සලකන්න. provisioning කල් නොදැමුවහොත්, passphrase එක නොමැතිව, ස්ථාපනය තැටියකට ස්පර්ශ කිරීමට පෙර නතර වේ.
