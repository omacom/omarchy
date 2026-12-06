# Mga Pag-install na Hindi Binabantayan

Ang kabanatang ito ay para sa mga taong nag-i-install ng Omarchy sa maraming makina o virtual machine (VMs) at ayaw nang sagutin ang mga tanong ng installer sa bawat pagkakataon. Kung sarili mong computer ang ini-install mo, maaari mo itong laktawan.

Kaya ng Omarchy ISO na i-install ang sarili nito nang walang tao sa keyboard. Ibibigay mo ang mga sagot nito bilang ilang file sa isang maliit na pangalawang drive. Kung makakahanap ang installer ng pangalawang drive na may label na `cidata` na naglalaman ng mga file na iyon, kokopyahin nito ang mga iyon, lalaktawan nang buo ang setup wizard, at magre-reboot papunta sa tapos nang sistema nang mag-isa. Walang espesyal na build ng ISO at walang dagdag na entry sa boot menu: kung walang nakakabit na ganoong drive, walang magbabago at makukuha mo ang normal na wizard.

Dahil dito, mahusay ang Omarchy bilang base image para sa mga disposable na dev environment: gumawa ng VM sa Proxmox o gamit ang Packer, i-boot ito, i-type ang password ng disk kapag nag-restart ito, at mag-SSH papasok. Hindi imbensyon ng Omarchy ang label na `cidata`. Ito ang ginagamit ng cloud-init, ang karaniwang tool para sa pag-configure ng mga cloud machine, para sa mga `NoCloud` drive nito, kaya alam na ng lahat ng karaniwang virtualization tooling kung paano magkabit ng ganoong drive.

## Ang mga configuration file

Ang mga file ay eksaktong isinusulat ng sariling wizard ng installer, kaya ang pinakamadaling paraan para makakuha ng panimulang set ay magpatakbo ng isang interactive na pag-install (sa isang VM, halimbawa) at kopyahin ang isinulat nito sa `/root`:

| File | Kinakailangan | Layunin |
|------|----------|---------|
| `user_configuration.json` | Oo | Disk, hostname, timezone, keyboard |
| `user_credentials.json` | Oo | Username at hash ng password, at ang password para sa disk encryption |
| `authorized_keys` | Hindi | Mga SSH public key, isa bawat linya |
| `tailscale_authkey` | Hindi | Tailscale auth key para sa pagsali sa iyong tailnet (ang pribado mong Tailscale network) sa unang boot |

Ilang detalye sa pagpuno sa mga ito:

- Buuin ang hash ng password para sa `user_credentials.json` gamit ang `openssl passwd -6 "yourpassword"`.
- Napupunta ang password para sa disk encryption sa top level ng `user_credentials.json` bilang `encryption_password`. Doon ito binabasa ng installer, hindi mula sa block na `disk_encryption` sa `user_configuration.json`. Kung wala ito, maliban kung ipinagpaliban ang provisioning, hihinto ang pag-install bago pa nito galawin ang isang disk.
- Hindi bahagi ng pag-install ang pangalan at email para sa mga git commit. Itakda ang mga ito kapag gumagana na ang makina, sa pamamagitan ng SSH halimbawa, gamit ang `omarchy setup git --name "Jane Doe" --email jane@example.com`.

Dahil hawak nito ang password ng disk, tratuhin ang cidata drive bilang sikreto—dahil sikreto talaga ito.

### Pag-install na wala pang may-ari

Maaari ka ring maglagay ng walang lamang file na pinangalanang `defer-provisioning` kapalit ng `user_credentials.json`. Pinapatakbo nito ang parehong [pag-install na paghahanda para sa ibang may-ari](02-getting-started.md) na maaari mong simulan nang interactive: nag-i-install ang makina nang walang personal na detalye, at kung sino man ang unang mag-boot nito ang pipili ng kanilang keyboard at gagawa ng kanilang user. Iyon ang mode para sa mga imaging rig, kung saan hindi dapat magdala ang drive ng credentials ng kahit sino.

## Access sa SSH

Kapag mayroong `authorized_keys`, itinatakda ng pag-install ang mga key bilang `~/.ssh/authorized_keys` ng user, pinapagana ang `sshd` (ang serbisyong tumatanggap ng mga SSH login), at binubuksan ang firewall para dito. Ang karaniwang pag-install ng Omarchy ay may naka-disable na serbisyong iyon at saradong port, kaya hindi maaabot ang isang makinang walang tagapagbantay kung hindi dahil dito. Idinaragdag lang ng pag-install ang iyong mga key. Hindi nito niluluwagan ang alinman sa iba pang setting ng authentication ng SSH daemon.

Kapag mayroong `tailscale_authkey`, sumasali naman ang makina sa iyong tailnet sa unang boot: ini-install ang Tailscale mula sa mga bundled na package ng ISO, pinapayagan ng firewall ang tailnet interface, at isang background job ang nagpapatakbo ng pagsali sa sandaling magkaroon talaga ng network ang makina, at uulit ito hanggang sa magtagumpay. Gumamit ng reusable at pre-authorized na key para makapagsilbi ang isang drive image sa maraming makina.

## Paggawa ng cidata drive

Gumagana ang anumang filesystem na may tamang label. Ang maliit na ISO ang madaling paraan:

```bash
mkdir cidata
cp user_configuration.json user_credentials.json authorized_keys cidata/
genisoimage -output cidata.iso -volid cidata -joliet -rock cidata/
```

Pagkatapos, ikabit ito sa VM kasama ng Omarchy ISO. Narito ang isang buong halimbawa sa Proxmox:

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

Sadya na inililista ng boot order ang disk bilang una: ang walang lamang disk ay dumadaan papunta sa ISO sa unang boot, at ang naka-install na sistema ay magbu-boot mula sa disk magpakailanman pagkatapos noon.

## Ang password ng disk sa boot

Naka-encrypt ang bawat pag-install, kaya hindi ganap na walang tagapagbantay ang mga unattended na pag-install: may kailangan pa ring mag-type ng password ng disk sa bawat boot.

- Ang makinang kailangang mag-boot nang walang tao roon ay maaaring mag-on ng [Pag-login nang walang password](49-security.md#passwordless-login) pagkatapos ng unang boot nito.
- Sa `defer-provisioning`, ina-unlock ng unang boot ang sarili nito para sa setup, at ang password na pipiliin doon ang mag-a-unlock sa drive mula noon.
