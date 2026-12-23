# Suiteálacha Gan Freastal

Tá an chaibidil seo do dhaoine a shuiteálann Omarchy ar go leor meaisíní nó meaisíní fíorúla (VMs) agus nach dteastaíonn uathu ceisteanna an tsuiteálaí a fhreagairt gach uair. Má tá do ríomhaire féin á shuiteáil agat, is féidir leat é a scipeáil.

Is féidir le ISO Omarchy é féin a shuiteáil gan éinne ag an méarchlár. Tugann tú a fhreagraí dó mar roinnt comhad ar an dara tiomántán beag. Má aimsíonn an suiteálaí an dara tiomántán leis an lipéad `cidata` agus na comhaid sin air, cóipeálann sé as iad, scipeálann sé an draoi socraithe go hiomlán, agus atosaíonn sé isteach sa chóras críochnaithe leis féin. Níl aon tógáil ISO ar leith ann agus níl aon iontráil bhreise ar an roghchlár tosaithe: gan tiomántán mar sin ceangailte, ní athraíonn tada agus faigheann tú an draoi gnáthúil.

Déanann sé seo Omarchy iontach mar bhuníomhá do thimpeallachtaí forbartha indiúscartha: cruthaigh VM in Proxmox nó le Packer, tosaigh é, clóscríobh pasfhocal an diosca nuair a atosaíonn sé, logáil isteach le SSH. Ní Omarchy a chum an lipéad `cidata`. Is é an ceann é a úsáideann cloud-init, an uirlis chaighdeánach chun meaisíní néil a chumrú, dá thiomántáin `NoCloud`, mar sin tá a fhios ag na huirlisí fíorúlaithe coitianta ar fad conas tiomántán mar sin a cheangal cheana féin.

## Na comhaid cumraíochta

Is iad na comhaid go díreach a scríobhann draoi an tsuiteálaí féin, mar sin is é an bealach is éasca le tacar tosaigh a fháil ná suiteáil idirghníomhach amháin a rith (in VM, mar shampla) agus cóip a dhéanamh de na rudaí a scríobh sé isteach in `/root`:

| File | Required | Purpose |
|------|----------|---------|
| `user_configuration.json` | Yes | Disk, hostname, timezone, keyboard |
| `user_credentials.json` | Yes | Username and password hash, and the disk encryption password |
| `authorized_keys` | No | SSH public keys, one per line |
| `tailscale_authkey` | No | Tailscale auth key for joining your tailnet (your private Tailscale network) on first boot |

Cúpla mionsonra faoina líonadh isteach:

- Gin an haise pasfhocail do `user_credentials.json` le `openssl passwd -6 "yourpassword"`.
- Téann pasfhocal criptithe an diosca ag an leibhéal uachtarach de `user_credentials.json` mar `encryption_password`. Sin an áit a léann an suiteálaí é as, ní ón mbloc `disk_encryption` in `user_configuration.json`. Gan é, mura gcuirtear an soláthar ar athló, stopann an tsuiteáil sula dteagmhálann sí le diosca.
- Níl an t-ainm agus an ríomhphost do choimití git mar chuid den tsuiteáil. Socraigh iad nuair a bheidh an meaisín ar bun, thar SSH mar shampla, le `omarchy setup git --name "Jane Doe" --email jane@example.com`.

Toisc go bhfuil pasfhocal an diosca aige, caith leis an tiomántán cidata mar an rún is ea é.

### Suiteáil gan úinéir go fóill

Is féidir leat comhad folamh darb ainm `defer-provisioning` a chur isteach in áit `user_credentials.json` freisin. Ritheann sé sin an [suiteáil ullmhúcháin d'úinéir eile](02-getting-started.md) chéanna is féidir leat a thionscnamh go hidirghníomhach: suiteálann an meaisín gan aon sonraí pearsanta, agus roghnaíonn cibé duine a thosaíonn ar dtús é a méarchlár agus cruthaíonn sé a úsáideoir. Sin é an mód do rigí íomháithe, áit nár cheart don tiomántán dintiúir éinne ar bith a iompar.

## Rochtain SSH

Nuair a bhíonn `authorized_keys` ann, socraíonn an tsuiteáil na heochracha mar `~/.ssh/authorized_keys` an úsáideora, cumasaíonn sí `sshd` (an tseirbhís a ghlacann le logálacha isteach SSH), agus osclaíonn sí an balla dóiteáin dó. Tagann suiteáil chaighdeánach Omarchy agus an tseirbhís sin díchumasaithe agus an port dúnta, mar sin níorbh fhéidir teacht ar mheaisín gan freastal ar shlí eile. Ní chuireann an tsuiteáil isteach ach d'eochracha. Ní scaoileann sí aon cheann de shocruithe fíordheimhnithe eile an deamhan SSH.

Nuair a bhíonn `tailscale_authkey` ann, téann an meaisín isteach i do tailnet ar an gcéad tosú ina áit sin: suiteáiltear Tailscale ó phacáistí cuachta an ISO, ceadaíonn an balla dóiteáin comhéadan an tailnet, agus ritheann jab sa chúlra an teacht isteach chomh luath agus a bhíonn líonra ag an meaisín i ndáiríre, ag athiarracht go dtí go n-éiríonn leis. Bain úsáid as eochair in-athúsáidte réamhúdaraithe ionas gur féidir le híomhá tiomántáin amháin freastal ar go leor meaisíní.

## An tiomántán cidata a thógáil

Oibríonn aon chóras comhad leis an lipéad ceart. Is é ISO beag bídeach an bealach éasca:

```bash
mkdir cidata
cp user_configuration.json user_credentials.json authorized_keys cidata/
genisoimage -output cidata.iso -volid cidata -joliet -rock cidata/
```

Ansin ceangail é leis an VM taobh leis an ISO Omarchy. Seo sampla iomlán Proxmox:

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

Liostaíonn an t-ord tosaithe an diosca ar dtús d'aon ghnó: ar an gcéad tosú, titeann an diosca folamh tríd go dtí an ISO, agus ón am sin amach tosaíonn an córas suiteáilte ón diosca go deo.

## Pasfhocal an diosca ag an tosú

Bíonn gach suiteáil criptithe, mar sin ní bhíonn suiteálacha gan freastal go hiomlán gan freastal: caithfidh duine pasfhocal an diosca a chlóscríobh fós ag gach tosú.

- Is féidir le meaisín nach mór dó tosú gan éinne ann [logáil isteach gan phasfhocal](49-security.md#passwordless-login) a chur ar siúl tar éis a chéad tosaithe.
- Le `defer-provisioning`, díghlasálann an chéad tosú é féin don socrú, agus díghlasálann an pasfhocal a roghnaítear ansin an tiomántán ón am sin amach.
