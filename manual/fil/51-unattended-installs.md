# Mga Pag-install na Walang Nagbabantay

Kayang i-install ng Omarchy ISO ang sarili nito nang walang tao sa keyboard. Kung makakita ang installer ng pangalawang drive na may label na `cidata` na naglalaman ng mga configuration file nito, kokopyahin niya ang mga iyon, lalaktawan nang buo ang setup wizard, at magre-reboot nang kusa papasok sa natapos na sistema. Walang espesyal na ISO build, walang dagdag na boot menu entry — kung walang ganoong drive na nakakabit, walang magbabago at makukuha mo ang normal na wizard.

Dahil dito, mahusay ang Omarchy bilang base image para sa mga disposable na dev environment: gumawa ng VM sa Proxmox o gamit ang Packer, i-boot ito, i-type ang password ng disk kapag nag-restart ito, at mag-SSH papasok. Ang `cidata` ay ang cloud-init `NoCloud` label, kaya alam na ng lahat ng karaniwang virtualization tooling kung paano magkabit ng ganoong drive.

## Ang mga configuration file

Ang mga file ay eksaktong isinusulat ng sariling wizard ng installer, kaya ang pinakamadaling paraan para makakuha ng panimulang set ay magpatakbo ng isang interactive na pag-install (sa isang VM, halimbawa) at kopyahin ang isinulat nito sa `/root`:

| File | Kailangan | Layunin |
|------|----------|---------|
| `user_configuration.json` | Oo | Disk, hostname, timezone, keyboard |
| `user_credentials.json` | Oo | Username at hash ng password, at ang LUKS passphrase |
| `authorized_keys` | Hindi | Mga SSH public key, isa bawat linya |
| `tailscale_authkey` | Hindi | Tailscale auth key para sumali sa iyong tailnet sa unang boot |

Buuin ang hash ng password para sa `user_credentials.json` gamit ang `openssl passwd -6 "yourpassword"`.

Hindi bahagi ng pag-install ang pangalan at email para sa mga git commit. Itakda ang mga iyon kapag gumagana na ang makina, sa pamamagitan ng SSH halimbawa, gamit ang `omarchy setup git --name "Jane Doe" --email jane@example.com`.

Maaari ka ring maglagay ng walang lamang file na pinangalanang `defer-provisioning` kapalit ng `user_credentials.json`. Pinapatakbo niyon ang parehong [pag-install na paghahanda-para-sa-ibang-may-ari](02-getting-started.md) na maaari mong patakbuhin nang interactive: mai-install ang makina nang walang personal na detalye, at kung sino man ang unang mag-boot nito ang pipili ng kanilang keyboard at gagawa ng kanilang user. Iyon ang mode para sa mga imaging rig, kung saan hindi dapat magdala ang drive ng credentials ng kahit sino.

## Access sa SSH

Kapag naroon ang `authorized_keys`, ise-setup ng pag-install ang mga key bilang `~/.ssh/authorized_keys` ng user, ie-enable ang `sshd`, at bubuksan ang firewall para rito. (Ang karaniwang pag-install ng Omarchy ay may kasamang openssh na naka-disable ang serbisyo at sarado ang port, kaya kung hindi ay hindi maaabot ang isang makinang walang nagbabantay.) Idinaragdag lang ng pag-install ang iyong mga key — hindi nito niluluwagan ang alinman sa iba pang setting ng authentication ng SSH daemon.

Kapag naroon ang `tailscale_authkey`, sa halip ay sasali ang makina sa iyong tailnet sa unang boot: ii-install ang Tailscale mula sa mga bundled na package ng ISO, papayagan ng firewall ang tailnet interface, at patatakbuhin ng isang background job ang pagsali sa sandaling magkaroon talaga ng network ang makina, at uulit ito hanggang sa magtagumpay. Gumamit ng reusable at pre-authorized na key para makapagsilbi ang isang drive image sa maraming makina.

## Pagbuo ng cidata drive

Gagana ang anumang filesystem na may tamang label. Ang isang maliit na ISO ang madaling paraan:

```bash
mkdir cidata
cp user_configuration.json user_credentials.json authorized_keys cidata/
genisoimage -output cidata.iso -volid cidata -joliet -rock cidata/
```

Pagkatapos ay ikabit ito sa VM kasama ng Omarchy ISO. Narito ang isang buong halimbawa sa Proxmox:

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

Sinadya na unahin ng boot order ang disk: dadaan lang ang walang lamang disk papunta sa ISO sa unang boot, at mula noon ay palaging magbu-boot mula sa disk ang na-install na sistema.

## Dalawang paalala

Naka-encrypt ang bawat pag-install, kaya hindi ganap na walang nagbabantay ang mga pag-install na walang nagbabantay — may kailangan pa ring mag-type ng LUKS passphrase sa bawat boot. Ang makinang kailangang mag-boot nang walang tao roon ay maaaring mag-enable ng [Passwordless login](48-security.md#passwordless-login) pagkatapos ng una nitong boot. Sa `defer-provisioning`, bubuksan ng unang boot ang sarili nito para sa setup, at ang password na pipiliin doon ang magbubukas sa drive mula noon.

Mapupunta ang passphrase sa pinakamataas na antas ng `user_credentials.json` bilang `encryption_password` — doon ito binabasa ng archinstall, hindi mula sa `disk_encryption` block sa `user_configuration.json` — kaya ituring ang cidata drive bilang sikreto na tunay ngang taglay nito. Kung walang passphrase, maliban kung ipinagpaliban ang provisioning, hihinto ang pag-install bago pa nito galawin ang isang disk.
