# Järelevalveta paigaldamine

Omarchy ISO suudab end ise paigaldada ka siis, kui kedagi pole klaviatuuri juures. Kui paigaldaja leiab selle konfiguratsioonifaile kandva teise ketta sildiga `cidata`, kopeerib ta need sealt maha, jätab seadistusviisardi täielikult vahele ja taaskäivitab end omal käel valmis süsteemi. Ei mingit spetsiaalset ISO koosteversiooni, ei mingit lisakirjet alglaadimismenüüs — kui sellist ketast ühendatud pole, ei muutu midagi ja saad tavalise viisardi.

See teeb Omarchyst suurepärase baaskujutise ühekordsetele arenduskeskkondadele: loo VM Proxmoxis või Packeriga, käivita see, sisesta pärast taaskäivitust ketta parool, logi SSH kaudu sisse. `cidata` on cloud-init `NoCloud` silt, nii et kõik levinud virtualiseerimistööriistad oskavad juba sellist ketast ühendada.

## Konfiguratsioonifailid

Failid on täpselt need, mida paigaldaja oma viisard ise kirjutab, nii et lihtsaim viis algkomplekti saamiseks on teha üks interaktiivne paigaldus (näiteks VM-is) ja kopeerida see, mis see `/root` alla kirjutas:

| Fail | Nõutav | Eesmärk |
|------|----------|---------|
| `user_configuration.json` | Jah | Ketas, hostinimi, ajavöönd, klaviatuur |
| `user_credentials.json` | Jah | Kasutajanimi ja parooli räsi ning LUKS paroolifraas |
| `authorized_keys` | Ei | SSH avalikud võtmed, üks rea kohta |
| `tailscale_authkey` | Ei | Tailscale autentimisvõti sinu tailnetiga liitumiseks esimesel käivitamisel |

Loo `user_credentials.json` jaoks parooli räsi käsuga `openssl passwd -6 "yourpassword"`.

Git commit'ide nimi ja e-posti aadress ei kuulu paigalduse juurde. Määra need siis, kui masin töötab, näiteks SSH kaudu käsuga `omarchy setup git --name "Jane Doe" --email jane@example.com`.

Samuti võid `user_credentials.json` asemel lisada tühja faili nimega `defer-provisioning`. See käivitab sama [teisele omanikule ettevalmistamise paigalduse](02-getting-started.md), mille saad käivitada ka interaktiivselt: masin paigaldatakse ilma isiklike andmeteta ning selle esimesena käivitaja valib oma klaviatuuri ja loob oma kasutaja. See on režiim kujutiste tegemise seadmetele, kus ketas ei tohiks üldse kellegi volitusi kanda.

## SSH juurdepääs

Kui `authorized_keys` on olemas, seadistab paigaldus võtmed kasutaja `~/.ssh/authorized_keys` failina, lubab `sshd` ja avab sellele tulemüüri. (Omarchy tavapaigaldus tarnitakse openssh-ga, mille teenus on keelatud ja port suletud, nii et järelevalveta masin oleks muidu kättesaamatu.) Paigaldus lisab ainult sinu võtmed — see ei lõdvenda SSH deemoni ühtegi muud autentimissätet.

Kui `tailscale_authkey` on olemas, liitub masin selle asemel esimesel käivitamisel sinu tailnetiga: Tailscale paigaldatakse ISO-ga kaasas olevatest pakettidest, tulemüür lubab tailneti liidest ja taustatöö käivitab liitumise niipea, kui masinal on tegelikult võrk olemas, proovides uuesti, kuni see õnnestub. Kasuta korduvkasutatavat, eelnevalt autoriseeritud võtit, et üks kettakujutis saaks teenindada paljusid masinaid.

## cidata ketta loomine

Töötab iga õige sildiga failisüsteem. Pisike ISO on lihtne viis:

```bash
mkdir cidata
cp user_configuration.json user_credentials.json authorized_keys cidata/
genisoimage -output cidata.iso -volid cidata -joliet -rock cidata/
```

Seejärel ühenda see VM-iga koos Omarchy ISO-ga. Siin on täielik Proxmoxi näide:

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

Alglaadimisjärjekorras on ketas tahtlikult esimesel kohal: tühi ketas langeb esimesel käivitamisel ISO juurde läbi ja paigaldatud süsteem käivitub edaspidi alati kettalt.

## Kaks hoiatust

Iga paigaldus on krüptitud, nii et järelevalveta paigaldused pole täielikult järelevalveta — keegi peab ikkagi igal käivitamisel LUKS paroolifraasi sisestama. Masin, mis peab käivituma ilma kellegi juuresolekuta, saab pärast esimest käivitamist sisse lülitada [paroolita sisselogimise](48-security.md#passwordless-login). `defer-provisioning` korral avab esimene käivitus end seadistamiseks ise ja seal valitud parool avab ketta sellest alates.

Paroolifraas läheb `user_credentials.json` ülemisele tasemele kujul `encryption_password` — archinstall loeb seda sealt, mitte `user_configuration.json` plokist `disk_encryption` — nii et kohtle cidata ketast sellise saladusena, nagu see on. Ilma paroolifraasita, välja arvatud juhul, kui ettevalmistamine on edasi lükatud, peatub paigaldus enne, kui see ketast puutub.
