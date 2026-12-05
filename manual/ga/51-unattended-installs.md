# Suiteálacha Gan Freastal

Is féidir le ISO Omarchy é féin a shuiteáil gan éinne ar an méarchlár. Má aimsíonn an suiteálaí an dara diosca leis an lipéad `cidata` air agus a chomhaid chumraíochta á n-iompar aige, cóipeálann sé as iad, scipeálann sé an treoraí socraithe ar fad, agus atosaíonn sé isteach sa chóras críochnaithe leis féin. Ní gá tógáil ISO ar leith, ní gá iontráil bhreise ar an roghchlár tosaithe — gan diosca mar sin ceangailte, ní athraíonn rud ar bith agus faigheann tú an treoraí gnáthúil.

Fágann sé sin go bhfuil Omarchy ar fheabhas mar íomhá bhunúsach do thimpeallachtaí forbartha indiúscartha: cruthaigh VM in Proxmox nó le Packer, tosaithe é, clóscríobh pasfhocal an diosca nuair a atosaíonn sé, téigh isteach le SSH. Is é `cidata` lipéad `NoCloud` cloud-init, mar sin tá a fhios ag na huirlisí coitianta fíorúlaithe go léir cheana féin conas diosca mar sin a cheangal.

## Na comhaid chumraíochta

Is iad na comhaid go díreach an méid a scríobhann treoraí an tsuiteálaí féin, mar sin is é an bealach is éasca le sraith tosaigh a fháil ná suiteáil idirghníomhach amháin a rith (in VM, cuir i gcás) agus an méid a scríobh sé isteach in `/root` a chóipeáil:

| Comhad | Riachtanach | Cuspóir |
|------|----------|---------|
| `user_configuration.json` | Tá | Diosca, óstainm, crios ama, méarchlár |
| `user_credentials.json` | Tá | Ainm úsáideora agus haiseáil pasfhocail, agus pasfhrása LUKS |
| `authorized_keys` | Níl | Eochracha poiblí SSH, ceann in aghaidh na líne |
| `tailscale_authkey` | Níl | Eochair fíordheimhnithe Tailscale chun dul isteach i do tailnet ar an gcéad tosaithe |

Gin an haiseáil pasfhocail do `user_credentials.json` le `openssl passwd -6 "yourpassword"`.

Níl an t-ainm agus an ríomhphost do thiomantasanna git mar chuid den tsuiteáil. Socraigh iad nuair a bhíonn an meaisín ar bun, trí SSH mar shampla, le `omarchy setup git --name "Jane Doe" --email jane@example.com`.

Is féidir leat comhad folamh darb ainm `defer-provisioning` a chur isteach in áit `user_credentials.json` freisin. Ritheann sé sin an tsuiteáil chéanna [ullmhaithe d'úinéir eile](02-getting-started.md) is féidir leat a thionscnamh go hidirghníomhach: suiteálann an meaisín gan aon sonraí pearsanta, agus roghnaíonn an chéad duine a thosaíonn é a mhéarchlár agus cruthaíonn siad a n-úsáideoir. Sin é an mód do rigí íomháithe, áit nach cóir don diosca dintiúir éinne ar bith a iompar.

## Rochtain SSH

Nuair a bhíonn `authorized_keys` ann, socraíonn an tsuiteáil na heochracha mar `~/.ssh/authorized_keys` an úsáideora, cumasaíonn sí `sshd`, agus osclaíonn sí an balla dóiteáin dó. (Tagann suiteáil réamhshocraithe Omarchy le openssh agus an tseirbhís díchumasaithe agus an port dúnta, mar sin ní bheadh meaisín gan freastal insroichte murach sin.) Ní chuireann an tsuiteáil ach d'eochracha leis — ní scaoileann sí aon cheann de shocruithe fíordheimhnithe eile an deamhain SSH.

Nuair a bhíonn `tailscale_authkey` ann, téann an meaisín isteach i do tailnet ar an gcéad tosaithe ina ionad sin: suiteáiltear Tailscale ó phacáistí cuachta an ISO, ceadaíonn an balla dóiteáin comhéadan an tailnet, agus ritheann jab cúlra an teacht isteach a luaithe a bhíonn líonra ag an meaisín i ndáiríre, ag athiarraidh go dtí go n-éiríonn leis. Úsáid eochair in-athúsáidte, réamhúdaraithe ionas gur féidir le híomhá diosca amháin freastal ar go leor meaisíní.

## An diosca cidata a thógáil

Oibríonn aon chóras comhad a bhfuil an lipéad ceart air. Is é ISO beag bídeach an bealach éasca:

```bash
mkdir cidata
cp user_configuration.json user_credentials.json authorized_keys cidata/
genisoimage -output cidata.iso -volid cidata -joliet -rock cidata/
```

Ansin ceangail é leis an VM in éineacht le ISO Omarchy. Seo sampla iomlán Proxmox:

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

Liostaíonn ord an tosaithe an diosca ar dtús d'aon ghnó: thiteann an diosca folamh ar aghaidh go dtí an ISO ar an gcéad tosaithe, agus tosaíonn an córas suiteáilte ón diosca go deo ina dhiaidh sin.

## Dhá rabhadh

Tá gach suiteáil criptithe, mar sin níl suiteálacha gan freastal go hiomlán gan freastal — caithfidh duine éigin pasfhrása LUKS a chlóscríobh ag gach tosaithe fós. Is féidir le meaisín a chaithfidh tosú gan éinne ann [Logáil isteach gan phasfhocal](48-security.md#passwordless-login) a chur ar siúl tar éis a chéad tosaithe. Le `defer-provisioning`, dhíghlasálann an chéad tosaithe é féin le haghaidh socraithe, agus díghlasálann an pasfhocal a roghnaítear ansin an diosca as sin amach.

Téann an pasfhrása ag barrleibhéal `user_credentials.json` mar `encryption_password` — léann archinstall ansin é, ní ón mbloc `disk_encryption` in `user_configuration.json` — mar sin caith leis an diosca cidata mar an rún is é. Gan an pasfhrása, mura gcuirtear an soláthar siar, stopann an tsuiteáil sula dteagmhálann sí le diosca.
