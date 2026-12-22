# Usakinishaji Bila Kuhitaji Mtu

Sura hii ni kwa ajili ya watu wanaosakinisha Omarchy kwenye mashine nyingi au mashine pepe (VMs) na hawataki kujibu maswali ya kisakinishi kila wakati. Ikiwa unasakinisha kompyuta yako mwenyewe, unaweza kuiruka.

ISO ya Omarchy inaweza kujisakinisha yenyewe bila mtu yeyote kwenye kibodi. Unaipa majibu yake kama faili chache kwenye kiendeshi kidogo cha pili. Ikiwa kisakinishi kitapata kiendeshi cha pili kilichoandikwa `cidata` kinachobeba faili hizo, kinazinakili, kinaruka kabisa mchawi wa usanidi, na kinawasha upya chenyewe kwenye mfumo uliokamilika. Hakuna toleo maalum la ISO na hakuna chaguo la ziada kwenye menyu ya kuwasha: bila kiendeshi kama hicho kushikamana, hakuna kinachobadilika na unapata mchawi wa kawaida.

Hii inaifanya Omarchy kuwa bora kama taswira ya msingi kwa mazingira ya uendelezaji yanayotupwa: unda VM katika Proxmox au kwa Packer, iwasha, andika nenosiri la diski mara moja inapowasha upya, ingia kwa SSH. Lebo ya `cidata` si uvumbuzi wa Omarchy. Ndiyo ile ambayo cloud-init, zana ya kawaida ya kusanidi mashine za wingu, hutumia kwa viendeshi vyake vya `NoCloud`, kwa hivyo zana zote za kawaida za upepe tayari zinajua jinsi ya kushikamanisha kiendeshi kama hicho.

## Faili za usanidi

Faili hizi ni hasa zile ambazo mchawi wa kisakinishi chenyewe huandika, kwa hivyo njia rahisi zaidi ya kupata seti ya kuanzia ni kuendesha usakinishaji mmoja wa maingiliano (katika VM, kwa mfano) na kunakili kilichoandika kwenye `/root`:

| Faili | Inahitajika | Madhumuni |
|------|----------|---------|
| `user_configuration.json` | Ndiyo | Diski, jina la mwenyeji, ukanda wa saa, kibodi |
| `user_credentials.json` | Ndiyo | Jina la mtumiaji na heshi ya nenosiri, na nenosiri la usimbaji fiche wa diski |
| `authorized_keys` | Hapana | Funguo za umma za SSH, moja kwa kila mstari |
| `tailscale_authkey` | Hapana | Ufunguo wa uthibitishaji wa Tailscale kwa kujiunga na tailnet yako (mtandao wako wa faragha wa Tailscale) kwenye kuwasha kwa kwanza |

Maelezo machache kuhusu kuzijaza:

- Tengeneza heshi ya nenosiri kwa `user_credentials.json` kwa `openssl passwd -6 "yourpassword"`.
- Nenosiri la usimbaji fiche wa diski huenda kwenye kiwango cha juu cha `user_credentials.json` kama `encryption_password`. Hapo ndipo kisakinishi kinapolisoma, si kutoka kwenye kizuizi cha `disk_encryption` katika `user_configuration.json`. Bila hilo, isipokuwa utoaji umeahirishwa, usakinishaji husimama kabla haujagusa diski.
- Jina na barua pepe kwa ajili ya ahadi za git si sehemu ya usakinishaji. Viweke mara mashine ikiwa imewashwa, kwa SSH kwa mfano, kwa `omarchy setup git --name "Jane Doe" --email jane@example.com`.

Kwa sababu inashikilia nenosiri la diski, kitendee kiendeshi cha cidata kama siri ilivyo.

### Kusakinisha bila mmiliki bado

Unaweza pia kuweka faili tupu lenye jina `defer-provisioning` badala ya `user_credentials.json`. Hiyo huendesha [usakinishaji ule ule wa kuandaa-kwa-mmiliki-mwingine](02-getting-started.md) ambao unaweza kuuanzisha kwa maingiliano: mashine husakinisha bila maelezo yoyote ya kibinafsi, na yeyote anayeiwasha kwanza huchagua kibodi yake na kuunda mtumiaji wake. Hiyo ndiyo hali kwa ajili ya mitambo ya kutengeneza taswira, ambapo kiendeshi hakipaswi kubeba sifa za mtu yeyote hata kidogo.

## Ufikiaji wa SSH

Wakati `authorized_keys` ipo, usakinishaji huweka funguo hizo kama `~/.ssh/authorized_keys` ya mtumiaji, huwezesha `sshd` (huduma inayokubali kuingia kwa SSH), na huifungulia ngome ya moto. Usakinishaji wa kawaida wa Omarchy huja na huduma hiyo ikiwa imezimwa na mlango ukiwa umefungwa, kwa hivyo mashine isiyo na usimamizi isingefikika vinginevyo. Usakinishaji huongeza funguo zako tu. Haupumzishi mipangilio mingine yoyote ya uthibitishaji ya daemon ya SSH.

Wakati `tailscale_authkey` ipo, mashine hujiunga na tailnet yako kwenye kuwasha kwa kwanza badala yake: Tailscale husakinishwa kutoka kwenye vifurushi vilivyofungwa vya ISO, ngome ya moto huruhusu kiolesura cha tailnet, na kazi ya chinichini huendesha uunganishaji mara tu mashine inapopata mtandao kweli, ikijaribu tena hadi ifanikiwe. Tumia ufunguo unaoweza kutumika tena, ulioidhinishwa mapema ili taswira moja ya kiendeshi iweze kuhudumia mashine nyingi.

## Kutengeneza kiendeshi cha cidata

Mfumo wowote wa faili wenye lebo sahihi hufanya kazi. ISO ndogo ndiyo njia rahisi:

```bash
mkdir cidata
cp user_configuration.json user_credentials.json authorized_keys cidata/
genisoimage -output cidata.iso -volid cidata -joliet -rock cidata/
```

Kisha ishikamanishe kwenye VM pamoja na ISO ya Omarchy. Hapa kuna mfano kamili wa Proxmox:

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

Mpangilio wa kuwasha huorodhesha diski kwanza kwa makusudi: diski tupu huangukia kwenye ISO kwenye kuwasha kwa kwanza, na mfumo uliosakinishwa huwasha kutoka kwenye diski milele baada ya hapo.

## Nenosiri la diski wakati wa kuwasha

Kila usakinishaji umesimbwa kwa fiche, kwa hivyo usakinishaji usio na usimamizi si usio na usimamizi kabisa: mtu bado analazimika kuandika nenosiri la diski kila kuwasha.

- Mashine ambayo lazima iwashe bila mtu yeyote hapo inaweza kuwasha [Kuingia bila nenosiri](49-security.md#passwordless-login) baada ya kuwasha kwake kwa kwanza.
- Kwa `defer-provisioning`, kuwasha kwa kwanza hujifungua chenyewe kwa usanidi, na nenosiri lililochaguliwa hapo huifungua kiendeshi kuanzia hapo na kuendelea.
