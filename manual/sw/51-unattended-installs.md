# Usakinishaji Bila Mtumiaji

ISO ya Omarchy inaweza kujisakinisha bila mtu yeyote kwenye kibodi. Ikiwa kisakinishaji kitakuta hifadhi ya pili yenye lebo `cidata` iliyobeba faili zake za usanidi, hukinakili, huruka mchawi wa usanidi kabisa, na huwasha upya yenyewe kwenye mfumo uliokamilika. Hakuna muundo maalum wa ISO, hakuna kipengee cha ziada kwenye menyu ya kuwasha — bila hifadhi kama hiyo iliyounganishwa, hakuna kinachobadilika na unapata mchawi wa kawaida.

Hii hufanya Omarchy kuwa bora kama picha ya msingi kwa mazingira ya maendeleo yanayotumika na kutupwa: unda VM katika Proxmox au kwa Packer, iwashe, andika nenosiri la diski inapowasha upya, ingia kwa SSH. `cidata` ni lebo ya cloud-init `NoCloud`, kwa hivyo zana zote za kawaida za kuunda mashine pepe tayari zinajua jinsi ya kuunganisha hifadhi kama hiyo.

## Faili za usanidi

Faili hizo ni hasa zile ambazo mchawi wa kisakinishaji chenyewe huandika, kwa hivyo njia rahisi zaidi ya kupata seti ya kuanzia ni kufanya usakinishaji mmoja wa maingiliano (katika VM, kwa mfano) na kunakili kile kilichoandikwa kwenye `/root`:

| Faili | Inahitajika | Kusudi |
|------|----------|---------|
| `user_configuration.json` | Ndiyo | Diski, jina la mwenyeji, saa za eneo, kibodi |
| `user_credentials.json` | Ndiyo | Jina la mtumiaji na hashi ya nenosiri, na kaulisiri ya LUKS |
| `authorized_keys` | Hapana | Funguo za umma za SSH, moja kwa kila mstari |
| `tailscale_authkey` | Hapana | Ufunguo wa uthibitishaji wa Tailscale kwa kujiunga na tailnet yako kwenye kuwasha kwa kwanza |

Tengeneza hashi ya nenosiri kwa `user_credentials.json` kwa `openssl passwd -6 "yourpassword"`.

Jina na barua pepe kwa ajili ya commit za git si sehemu ya usakinishaji. Viweke mara tu mashine inapokuwa imewashwa, kwa SSH kwa mfano, kwa `omarchy setup git --name "Jane Doe" --email jane@example.com`.

Unaweza pia kuweka faili tupu yenye jina `defer-provisioning` badala ya `user_credentials.json`. Hiyo huendesha [usakinishaji wa kumwandalia mmiliki mwingine](02-getting-started.md) ule ule ambao unaweza kuuanzisha kwa maingiliano: mashine husakinishwa bila taarifa zozote za kibinafsi, na yeyote anayeiwasha kwanza huchagua kibodi yake na kuunda mtumiaji wake. Hiyo ndiyo hali kwa ajili ya vifaa vya kuunda picha, ambapo hifadhi haipaswi kubeba sifa za mtu yeyote kabisa.

## Ufikiaji wa SSH

Wakati `authorized_keys` ipo, usakinishaji huweka funguo hizo kama `~/.ssh/authorized_keys` ya mtumiaji, huwasha `sshd`, na kuifungulia firewall. (Usakinishaji wa kawaida wa Omarchy huja na openssh huku huduma ikiwa imezimwa na mlango ukiwa umefungwa, kwa hivyo mashine isiyosimamiwa isingeweza kufikiwa vinginevyo.) Usakinishaji huongeza funguo zako tu — hailegezi mipangilio mingine yoyote ya uthibitishaji ya daemon ya SSH.

Wakati `tailscale_authkey` ipo, mashine hujiunga na tailnet yako kwenye kuwasha kwa kwanza badala yake: Tailscale husakinishwa kutoka kwenye vifurushi vilivyojumuishwa kwenye ISO, firewall huruhusu kiolesura cha tailnet, na kazi ya nyuma huendesha uunganishaji mara tu mashine inapopata mtandao kweli, ikijaribu tena hadi ifanikiwe. Tumia ufunguo unaoweza kutumika tena, ulioidhinishwa mapema ili picha moja ya hifadhi iweze kuhudumia mashine nyingi.

## Kuunda hifadhi ya cidata

Mfumo wowote wa faili wenye lebo sahihi utafanya kazi. ISO ndogo ndiyo njia rahisi:

```bash
mkdir cidata
cp user_configuration.json user_credentials.json authorized_keys cidata/
genisoimage -output cidata.iso -volid cidata -joliet -rock cidata/
```

Kisha iunganishe kwenye VM pamoja na ISO ya Omarchy. Huu hapa ni mfano kamili wa Proxmox:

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

Mpangilio wa kuwasha huorodhesha diski kwanza kwa makusudi: diski tupu huendelea hadi kwenye ISO kwenye kuwasha kwa kwanza, na mfumo uliosakinishwa huwasha kutoka kwenye diski milele baada ya hapo.

## Maonyo mawili

Kila usakinishaji umesimbwa kwa fiche, kwa hivyo usakinishaji bila mtumiaji si bila mtumiaji kabisa — bado mtu lazima aandike kaulisiri ya LUKS kwenye kila kuwasha. Mashine ambayo lazima iwashe bila mtu yeyote pale inaweza kuwasha [Kuingia bila nenosiri](48-security.md#passwordless-login) baada ya kuwasha kwake kwa kwanza. Ukiwa na `defer-provisioning`, kuwasha kwa kwanza hujifungua yenyewe kwa ajili ya usanidi, na nenosiri lililochaguliwa pale huifungua hifadhi kuanzia hapo na kuendelea.

Kaulisiri huenda kwenye kiwango cha juu cha `user_credentials.json` kama `encryption_password` — archinstall huisoma pale, si kutoka kwenye kizuizi cha `disk_encryption` katika `user_configuration.json` — kwa hivyo ichukulie hifadhi ya cidata kama siri ilivyo. Bila kaulisiri, isipokuwa uandalizi umeahirishwa, usakinishaji husimama kabla haujagusa diski.
