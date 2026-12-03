# Uppsetningar án viðveru

Omarchy ISO-diskurinn getur sett sig upp án þess að nokkur sé við lyklaborðið. Ef uppsetningarforritið finnur annað drif merkt `cidata` með stillingarskrám sínum afritar það þær, sleppir uppsetningarhjálpinni alveg og endurræsir sjálft inn í tilbúið kerfi. Engin sérstök ISO-útgáfa, ekkert auka atriði í ræsivalmynd — án slíks drifs tengds breytist ekkert og þú færð venjulegu hjálpina.

Þetta gerir Omarchy frábært sem grunnmynd fyrir einnota þróunarumhverfi: búðu til VM í Proxmox eða með Packer, ræstu hana, sláðu inn lykilorð disksins þegar hún endurræsist, tengstu inn með SSH. `cidata` er cloud-init `NoCloud` merkið, svo öll algeng sýndarvélaverkfæri kunna þegar að tengja slíkt drif.

## Stillingarskrárnar

Skrárnar eru nákvæmlega það sem uppsetningarhjálp forritsins skrifar sjálf, svo auðveldasta leiðin til að fá byrjunarsett er að keyra eina gagnvirka uppsetningu (í VM, til dæmis) og afrita það sem hún skrifaði í `/root`:

| Skrá | Nauðsynleg | Tilgangur |
|------|----------|---------|
| `user_configuration.json` | Já | Diskur, vélarheiti, tímabelti, lyklaborð |
| `user_credentials.json` | Já | Notandanafn og lykilorðstætigildi, og LUKS-aðgangsorðið |
| `authorized_keys` | Nei | SSH-dreifilyklar, einn í hverri línu |
| `tailscale_authkey` | Nei | Tailscale auðkenningarlykill til að tengjast tailnet-inu þínu við fyrstu ræsingu |

Búðu til lykilorðstætigildið fyrir `user_credentials.json` með `openssl passwd -6 "yourpassword"`.

Nafn og netfang fyrir git-innsetningar eru ekki hluti af uppsetningunni. Stilltu þau þegar vélin er komin í gang, yfir SSH til dæmis, með `omarchy setup git --name "Jane Doe" --email jane@example.com`.

Þú getur líka sett inn tóma skrá með heitinu `defer-provisioning` í stað `user_credentials.json`. Það keyrir sömu [uppsetningu til undirbúnings fyrir annan eiganda](02-getting-started.md) og þú getur ræst gagnvirkt: vélin er sett upp án persónulegra upplýsinga, og sá sem ræsir hana fyrst velur lyklaborðið sitt og býr til notandann sinn. Þetta er hamurinn fyrir myndagerðarvélar, þar sem drifið á alls ekki að geyma innskráningarupplýsingar neins.

## SSH-aðgangur

Þegar `authorized_keys` er til staðar setur uppsetningin lykla þína upp sem `~/.ssh/authorized_keys` notandans, virkjar `sshd` og opnar eldvegginn fyrir það. (Venjuleg Omarchy-uppsetning fylgir með openssh þar sem þjónustan er óvirk og portið lokað, svo vél án viðveru væri annars óaðgengileg.) Uppsetningin bætir aðeins lyklunum þínum við — hún slakar ekki á neinum öðrum auðkenningarstillingum SSH-þjónsins.

Þegar `tailscale_authkey` er til staðar tengist vélin þess í stað tailnet-inu þínu við fyrstu ræsingu: Tailscale er sett upp úr pökkum sem fylgja ISO-inu, eldveggurinn leyfir tailnet-netviðmótið, og bakgrunnsverk framkvæmir tenginguna um leið og vélin er í raun komin á netið og reynir aftur þar til það tekst. Notaðu endurnotanlegan, fyrirfram heimilaðan lykil svo ein drifmynd geti þjónað mörgum vélum.

## Að búa til cidata-drifið

Öll skráarkerfi með rétta merkinu virka. Lítið ISO er auðveldasta leiðin:

```bash
mkdir cidata
cp user_configuration.json user_credentials.json authorized_keys cidata/
genisoimage -output cidata.iso -volid cidata -joliet -rock cidata/
```

Tengdu það síðan við VM-ina samhliða Omarchy ISO-inu. Hér er fullt dæmi fyrir Proxmox:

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

Ræsingarröðin setur diskinn fyrst viljandi: auði diskurinn fellur í gegn til ISO-sins við fyrstu ræsingu, og uppsetta kerfið ræsist af diski upp frá því.

## Tveir fyrirvarar

Sérhver uppsetning er dulkóðuð, svo uppsetningar án viðveru eru ekki alveg án viðveru — einhver þarf samt að slá inn LUKS-aðgangsorðið við hverja ræsingu. Vél sem verður að ræsa án þess að nokkur sé viðstöddur getur kveikt á [innskráningu án lykilorðs](48-security.md#passwordless-login) eftir fyrstu ræsingu sína. Með `defer-provisioning` opnast fyrsta ræsingin sjálf fyrir uppsetningu, og lykilorðið sem valið er þar opnar drifið upp frá því.

Aðgangsorðið fer á efsta stig `user_credentials.json` sem `encryption_password` — archinstall les það þaðan, ekki úr `disk_encryption` blokkinni í `user_configuration.json` — svo farðu með cidata-drifið sem þann leyndarmál sem það er. Án aðgangsorðsins, nema úthlutun sé frestað, stöðvast uppsetningin áður en hún snertir disk.
