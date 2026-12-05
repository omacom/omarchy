# Valvomattomat asennukset

Omarchy ISO voi asentaa itsensä niin, ettei kukaan ole näppäimistön ääressä. Jos asennusohjelma löytää toisen aseman, jonka nimiö on `cidata` ja jolla on sen määritystiedostot, se kopioi ne talteen, ohittaa ohjatun asennuksen kokonaan ja käynnistyy uudestaan valmiiseen järjestelmään omatoimisesti. Ei erityistä ISO-koontiversiota, ei ylimääräistä kohtaa käynnistysvalikossa — ilman tällaista asemaa mikään ei muutu ja saat normaalin ohjatun asennuksen.

Tämän ansiosta Omarchy sopii erinomaisesti pohjalevykuvaksi kertakäyttöisiin kehitysympäristöihin: luo VM Proxmoxissa tai Packerilla, käynnistä se, kirjoita levyn salasana kerran sen käynnistyttyä uudelleen ja kirjaudu sisään SSH:lla. `cidata` on cloud-initin `NoCloud`-nimiö, joten kaikki yleiset virtualisointityökalut osaavat jo liittää tällaisen aseman.

## Määritystiedostot

Tiedostot ovat täsmälleen samoja, jotka asennusohjelman oma ohjattu toiminto kirjoittaa, joten helpoin tapa saada aloitusjoukko on tehdä yksi vuorovaikutteinen asennus (vaikkapa VM:ssä) ja kopioida, mitä se kirjoitti `/root`-hakemistoon:

| Tiedosto | Pakollinen | Tarkoitus |
|------|----------|---------|
| `user_configuration.json` | Kyllä | Levy, isäntänimi, aikavyöhyke, näppäimistö |
| `user_credentials.json` | Kyllä | Käyttäjätunnus ja salasanan tiiviste sekä LUKS-salasana |
| `authorized_keys` | Ei | SSH-julkiset avaimet, yksi per rivi |
| `tailscale_authkey` | Ei | Tailscale-todennusavain tailnetiin liittymiseen ensimmäisellä käynnistyksellä |

Luo salasanan tiiviste tiedostoa `user_credentials.json` varten komennolla `openssl passwd -6 "yourpassword"`.

Git-commiteissa käytettävät nimi ja sähköpostiosoite eivät kuulu asennukseen. Aseta ne, kun kone on käynnissä, esimerkiksi SSH:n kautta komennolla `omarchy setup git --name "Jane Doe" --email jane@example.com`.

Voit myös laittaa tiedoston `user_credentials.json` tilalle tyhjän tiedoston nimeltä `defer-provisioning`. Se ajaa saman [toiselle omistajalle valmisteltavan asennuksen](02-getting-started.md), jonka voit käynnistää vuorovaikutteisesti: kone asennetaan ilman henkilökohtaisia tietoja, ja se, joka käynnistää sen ensimmäisenä, valitsee näppäimistönsä ja luo käyttäjänsä. Tämä on tila levykuvia tekeville koneille, joissa asemalla ei pidä olla kenenkään tunnistetietoja lainkaan.

## SSH-käyttö

Kun `authorized_keys` on mukana, asennus määrittää avaimet käyttäjän tiedostoksi `~/.ssh/authorized_keys`, ottaa `sshd`:n käyttöön ja avaa sille palomuurin. (Tavallisessa Omarchy-asennuksessa openssh tulee mukana, mutta palvelu on pois käytöstä ja portti suljettu, joten valvomaton kone olisi muuten tavoittamattomissa.) Asennus lisää vain avaimesi — se ei löysennä mitään muuta SSH-daemonin todennusasetuksista.

Kun `tailscale_authkey` on mukana, kone liittyy sen sijaan tailnetiisi ensimmäisellä käynnistyksellä: Tailscale asennetaan ISOn mukana tulevista paketeista, palomuuri sallii tailnet-liitännän, ja taustatyö suorittaa liittymisen heti, kun koneella todella on verkkoyhteys, ja yrittää uudelleen, kunnes se onnistuu. Käytä uudelleenkäytettävää, valmiiksi valtuutettua avainta, jotta yksi asemakuva voi palvella monia koneita.

## cidata-aseman luominen

Mikä tahansa tiedostojärjestelmä, jolla on oikea nimiö, toimii. Pieni ISO on helppo tapa:

```bash
mkdir cidata
cp user_configuration.json user_credentials.json authorized_keys cidata/
genisoimage -output cidata.iso -volid cidata -joliet -rock cidata/
```

Liitä se sitten VM:ään Omarchy ISOn rinnalle. Tässä on täydellinen Proxmox-esimerkki:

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

Käynnistysjärjestyksessä levy on tarkoituksella ensimmäisenä: tyhjä levy putoaa ISOn kautta ensimmäisellä käynnistyksellä, ja asennettu järjestelmä käynnistyy levyltä siitä lähtien aina.

## Kaksi varausta

Jokainen asennus on salattu, joten valvomattomat asennukset eivät ole täysin valvomattomia — jonkun on silti kirjoitettava LUKS-salasana jokaisella käynnistyksellä. Kone, jonka on käynnistyttävä kenenkään olematta paikalla, voi ottaa käyttöön [salasanattoman kirjautumisen](48-security.md#passwordless-login) ensimmäisen käynnistyksensä jälkeen. Kun käytössä on `defer-provisioning`, ensimmäinen käynnistys avaa lukituksen itse asennusta varten, ja siellä valittu salasana avaa aseman lukituksen siitä lähtien.

Salasana sijoitetaan tiedoston `user_credentials.json` ylätasolle nimellä `encryption_password` — archinstall lukee sen sieltä, ei tiedoston `user_configuration.json` lohkosta `disk_encryption` — joten kohtele cidata-asemaa sellaisena salaisuutena kuin se on. Ilman salasanaa asennus pysähtyy, ennen kuin se koskee levyyn, ellei käyttöönottoa ole lykätty.
