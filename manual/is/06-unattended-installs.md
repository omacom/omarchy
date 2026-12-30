# Uppsetningar án viðveru

Þessi kafli er fyrir fólk sem setur Omarchy upp á mörgum vélum eða sýndarvélum (VMs) og vill ekki svara spurningum uppsetningarforritsins í hvert skipti. Ef þú ert að setja upp þína eigin tölvu geturðu sleppt honum.

Omarchy ISO-ið getur sett sig upp án þess að nokkur sé við lyklaborðið. Þú gefur því svörin sem nokkrar skrár á litlum öðrum diski. Ef uppsetningarforritið finnur annan disk merktan `cidata` sem inniheldur þessar skrár afritar það þær, sleppir uppsetningarleiðsagnarforritinu alfarið og endurræsir sjálft inn í fullbúna kerfið. Það þarf enga sérstaka ISO-útgáfu og enga aukafærslu í ræsivalmynd: án slíks disks breytist ekkert og þú færð venjulega leiðsagnarforritið.

Þetta gerir Omarchy frábært sem grunnmynd fyrir einnota þróunarumhverfi: búðu til VM í Proxmox eða með Packer, ræstu hana, sláðu inn lykilorð disksins þegar hún endurræsist og tengstu inn með SSH. Merkimiðinn `cidata` er ekki uppfinning Omarchy. Hann er sá sem cloud-init, staðlaða tólið til að stilla skýjavélar, notar fyrir `NoCloud` diska sína, svo öll algeng sýndarvæðingartól vita þegar hvernig á að tengja slíkan disk.

## Stillingarskrárnar

Skrárnar eru nákvæmlega það sem leiðsagnarforrit uppsetningarforritsins sjálft skrifar, svo auðveldasta leiðin til að fá byrjunarsett er að keyra eina gagnvirka uppsetningu (í VM, til dæmis) og afrita það sem það skrifaði í `/root`:

| Skrá | Nauðsynleg | Tilgangur |
|------|----------|---------|
| `user_configuration.json` | Já | Diskur, vélarnafn, tímabelti, lyklaborð |
| `user_credentials.json` | Já | Notandanafn og lykilorðatætigildi og lykilorð diskdulkóðunar |
| `authorized_keys` | Nei | SSH dreifilyklar, einn í hverri línu |
| `tailscale_authkey` | Nei | Tailscale auðkenningarlykill til að tengjast tailnet-inu þínu (einka Tailscale netinu þínu) við fyrstu ræsingu |

Nokkur atriði um að fylla þær út:

- Búðu til lykilorðatætigildið fyrir `user_credentials.json` með `openssl passwd -6 "yourpassword"`.
- Lykilorð diskdulkóðunar fer á efsta stig `user_credentials.json` sem `encryption_password`. Þaðan les uppsetningarforritið það, ekki úr `disk_encryption` blokkinni í `user_configuration.json`. Án þess, nema útvegun sé frestað, stöðvast uppsetningin áður en hún snertir disk.
- Nafn og netfang fyrir git commit eru ekki hluti af uppsetningunni. Stilltu þau þegar vélin er komin í gang, yfir SSH til dæmis, með `omarchy setup git --name "Jane Doe" --email jane@example.com`.

Þar sem drifið geymir lykilorð disksins skaltu meðhöndla cidata drifið sem það leyndarmál sem það er.

### Uppsetning án eiganda ennþá

Þú getur líka sett inn tóma skrá sem heitir `defer-provisioning` í stað `user_credentials.json`. Það keyrir sömu [uppsetningu þar sem vélin er undirbúin fyrir annan eiganda](02-getting-started.md) og þú getur ræst gagnvirkt: vélin er sett upp án persónuupplýsinga og sá sem ræsir hana fyrst velur lyklaborðið sitt og býr til notandann sinn. Það er hamurinn fyrir myndgerðarstöðvar, þar sem drifið á alls ekki að geyma skilríki nokkurs.

## SSH aðgangur

Þegar `authorized_keys` er til staðar setur uppsetningin lyklana upp sem `~/.ssh/authorized_keys` notandans, virkjar `sshd` (þjónustuna sem tekur við SSH innskráningum) og opnar eldvegginn fyrir hana. Venjuleg Omarchy uppsetning kemur með þessa þjónustu óvirka og portið lokað, svo vél án viðveru væri annars óaðgengileg. Uppsetningin bætir aðeins við lyklunum þínum. Hún slakar ekki á neinum öðrum auðkenningarstillingum SSH þjónsins.

Þegar `tailscale_authkey` er til staðar tengist vélin tailnet-inu þínu við fyrstu ræsingu í staðinn: Tailscale er sett upp úr meðfylgjandi pökkum ISO-sins, eldveggurinn leyfir viðmót tailnet-sins og bakgrunnsverk keyrir tenginguna um leið og vélin hefur í raun net, og reynir aftur þar til það tekst. Notaðu endurnotanlegan, fyrirfram heimilaðan lykil svo ein diskmynd geti þjónað mörgum vélum.

## Að búa til cidata drifið

Hvaða skráarkerfi sem er með réttum merkimiða virkar. Lítið ISO er auðveld leið:

```bash
mkdir cidata
cp user_configuration.json user_credentials.json authorized_keys cidata/
genisoimage -output cidata.iso -volid cidata -joliet -rock cidata/
```

Tengdu það síðan við VM-ina við hlið Omarchy ISO-sins. Hér er fullt Proxmox dæmi:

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

Ræsiröðin listar diskinn fyrst viljandi: auði diskurinn fellur í gegn að ISO-inu við fyrstu ræsingu og uppsetta kerfið ræsist af diski upp frá því.

## Lykilorð disksins við ræsingu

Sérhver uppsetning er dulkóðuð, svo uppsetningar án viðveru eru ekki alveg án viðveru: einhver þarf samt að slá inn lykilorð disksins við hverja ræsingu.

- Vél sem verður að ræsa án þess að nokkur sé þar getur kveikt á [Innskráning án lykilorðs](49-security.md#passwordless-login) eftir fyrstu ræsingu hennar.
- Með `defer-provisioning` aflæsir fyrsta ræsingin sér sjálf fyrir uppsetningu og lykilorðið sem valið er þar aflæsir drifinu upp frá því.
