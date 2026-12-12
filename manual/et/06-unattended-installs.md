# Järelevalveta paigaldused

See peatükk on mõeldud inimestele, kes paigaldavad Omarchy paljudesse masinatesse või virtuaalmasinatesse (VM) ega taha iga kord paigaldaja küsimustele vastata. Kui paigaldad omaenda arvutit, võid selle vahele jätta.

Omarchy ISO suudab end ise paigaldada, ilma et keegi klaviatuuri taga oleks. Annad sellele vastused mõne failina väikesel teisel kettal. Kui paigaldaja leiab teise ketta sildiga `cidata`, mis neid faile kannab, kopeerib ta need sealt maha, jätab seadistusviisardi täielikult vahele ja taaskäivitub omal käel valmis süsteemi. Eraldi ISO koosteversiooni ega täiendavat käivitusmenüü kirjet pole: kui sellist ketast ühendatud pole, ei muutu midagi ja saad tavalise viisardi.

See teeb Omarchy suurepäraseks baaskujutiseks ühekordsete arenduskeskkondade jaoks: loo VM Proxmoxis või Packeriga, käivita see, sisesta kettaparool, kui see taaskäivitub, logi SSH abil sisse. Silt `cidata` pole Omarchy leiutis. See on see, mida cloud-init, pilvemasinate seadistamise standardtööriist, kasutab oma `NoCloud` ketaste puhul, nii et kõik levinud virtualiseerimistööriistad teavad juba, kuidas sellist ketast ühendada.

## Konfiguratsioonifailid

Failid on täpselt need, mida paigaldaja enda viisard kirjutab, nii et algkomplekti saamiseks on lihtsaim viis teha üks interaktiivne paigaldus (näiteks VM-is) ja kopeerida see, mis see `/root` alla kirjutas:

| Fail | Kohustuslik | Otstarve |
|------|----------|---------|
| `user_configuration.json` | Jah | Ketas, hostinimi, ajavöönd, klaviatuur |
| `user_credentials.json` | Jah | Kasutajanimi ja parooliräsi ning ketta krüpteerimise parool |
| `authorized_keys` | Ei | SSH avalikud võtmed, üks iga rea kohta |
| `tailscale_authkey` | Ei | Tailscale'i autentimisvõti sinu tailnetiga (sinu privaatse Tailscale'i võrguga) liitumiseks esimesel käivitamisel |

Mõned üksikasjad nende täitmise kohta:

- Loo faili `user_credentials.json` parooliräsi käsuga `openssl passwd -6 "yourpassword"`.
- Ketta krüpteerimise parool läheb faili `user_credentials.json` ülemisele tasemele kujul `encryption_password`. Sealt paigaldaja seda loebki, mitte faili `user_configuration.json` plokist `disk_encryption`. Ilma selleta, välja arvatud juhul, kui ettevalmistus on edasi lükatud, peatub paigaldus enne, kui see ketast puudutab.
- Git-commitide nimi ja e-posti aadress pole paigalduse osa. Määra need, kui masin on üleval, näiteks SSH kaudu käsuga `omarchy setup git --name "Jane Doe" --email jane@example.com`.

Kuna see hoiab kettaparooli, käsitle cidata-ketast saladusena, mis see on.

### Paigaldamine ilma omanikuta

Võid faili `user_credentials.json` asemele paigutada ka tühja faili nimega `defer-provisioning`. See käivitab sama [teisele omanikule ettevalmistamise paigalduse](02-getting-started.md), mille saad interaktiivselt käivitada: masin paigaldatakse ilma isiklike andmeteta ning see, kes selle esimesena käivitab, valib oma klaviatuuri ja loob oma kasutaja. See on režiim kujutiste loomise seadmete jaoks, kus ketas ei peaks üldse kellegi identimisandmeid kandma.

## SSH-juurdepääs

Kui `authorized_keys` on olemas, seadistab paigaldus võtmed kasutaja failiks `~/.ssh/authorized_keys`, lubab teenuse `sshd` (teenus, mis võtab SSH sisselogimisi vastu) ja avab selle jaoks tulemüüri. Tavaline Omarchy paigaldus tarnitakse nii, et see teenus on keelatud ja port suletud, nii et järelevalveta masin oleks muidu kättesaamatu. Paigaldus lisab ainult sinu võtmed. See ei lõdvenda ühtegi muud SSH deemoni autentimissätet.

Kui `tailscale_authkey` on olemas, liitub masin selle asemel esimesel käivitamisel sinu tailnetiga: Tailscale paigaldatakse ISO-ga kaasas olevatest pakettidest, tulemüür lubab tailneti liidest ja taustatöö käivitab liitumise niipea, kui masinal on tegelikult võrk, proovides uuesti, kuni see õnnestub. Kasuta korduvkasutatavat, eelautoriseeritud võtit, et üks kettakujutis saaks teenindada paljusid masinaid.

## cidata-ketta loomine

Toimib iga õige sildiga failisüsteem. Pisike ISO on lihtne viis:

```bash
mkdir cidata
cp user_configuration.json user_credentials.json authorized_keys cidata/
genisoimage -output cidata.iso -volid cidata -joliet -rock cidata/
```

Seejärel ühenda see VM-i külge koos Omarchy ISO-ga. Siin on täielik Proxmoxi näide:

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

Käivitusjärjekord loetleb ketta tahtlikult esimesena: tühi ketas liigub esimesel käivitamisel edasi ISO juurde ja paigaldatud süsteem käivitub edaspidi alati kettalt.

## Kettaparool käivitamisel

Iga paigaldus on krüpteeritud, nii et järelevalveta paigaldused pole täielikult järelevalveta: keegi peab siiski igal käivitamisel kettaparooli sisestama.

- Masin, mis peab käivituma ilma kellegita kohal, saab pärast esimest käivitamist sisse lülitada [paroolita sisselogimise](49-security.md#passwordless-login).
- Režiimi `defer-provisioning` puhul avab esimene käivitus end seadistamiseks ise ja seal valitud parool avab ketta edaspidi.
