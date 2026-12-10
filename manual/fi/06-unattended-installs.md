# Valvomattomat asennukset

Tämä luku on tarkoitettu ihmisille, jotka asentavat Omarchyn monille koneille tai virtuaalikoneille (VM) eivätkä halua vastata asentajan kysymyksiin joka kerta. Jos asennat omaa tietokonettasi, voit ohittaa tämän.

Omarchyn ISO voi asentaa itsensä ilman ketään näppäimistön ääressä. Annat sille vastaukset muutamana tiedostona pienellä toisella levyllä. Jos asennusohjelma löytää toisen levyn nimellä `cidata`, jossa nuo tiedostot ovat, se kopioi ne talteen, ohittaa asetusvelhon kokonaan ja käynnistyy uudelleen valmiiseen järjestelmään itsestään. Ei tarvita erikoista ISO-versiota eikä ylimääräistä käynnistysvalikon kohtaa: jos sellaista levyä ei ole liitetty, mikään ei muutu ja saat normaalin velhon.

Tämän ansiosta Omarchy sopii erinomaisesti kertakäyttöisten kehitysympäristöjen pohjaotokseksi: luo VM Proxmoxissa tai Packerilla, käynnistä se, kirjoita levyn salasana, kun se käynnistyy uudelleen, ja ota SSH-yhteys. `cidata`-nimi ei ole Omarchyn keksintö. Se on nimi, jota cloud-init, pilvikoneiden määrityksen vakiotyökalu, käyttää `NoCloud`-levyistään, joten kaikki yleiset virtualisointityökalut osaavat jo liittää sellaisen levyn.

## Määritystiedostot

Tiedostot ovat täsmälleen niitä, joita asentajan oma velho kirjoittaa, joten helpoin tapa saada aloitusjoukko on ajaa yksi interaktiivinen asennus (esimerkiksi VM:ssä) ja kopioida, mitä se kirjoitti sijaintiin `/root`:

| Tiedosto | Pakollinen | Tarkoitus |
|------|----------|---------|
| `user_configuration.json` | Kyllä | Levy, isäntänimi, aikavyöhyke, näppäimistö |
| `user_credentials.json` | Kyllä | Käyttäjätunnus ja salasanan hajautusarvo sekä levyn salauksen salasana |
| `authorized_keys` | Ei | SSH-julkiset avaimet, yksi per rivi |
| `tailscale_authkey` | Ei | Tailscale-todennusavain tailnetiisi (yksityiseen Tailscale-verkkoosi) liittymiseen ensimmäisellä käynnistyksellä |

Muutama yksityiskohta niiden täyttämisestä:

- Luo salasanan hajautusarvo tiedostoa `user_credentials.json` varten komennolla `openssl passwd -6 "yourpassword"`.
- Levyn salauksen salasana sijoitetaan tiedoston `user_credentials.json` ylätasolle nimellä `encryption_password`. Asentaja lukee sen sieltä, ei tiedoston `user_configuration.json` lohkosta `disk_encryption`. Ilman sitä asennus pysähtyy ennen kuin se koskee levyyn, ellei käyttöönottoa ole lykätty.
- Git-toimitusten nimi ja sähköposti eivät ole osa asennusta. Aseta ne, kun kone on käynnissä, esimerkiksi SSH:n kautta komennolla `omarchy setup git --name "Jane Doe" --email jane@example.com`.

Koska sillä on levyn salasana, käsittele cidata-levyä salaisuutena, joka se on.

### Asennus ilman omistajaa vielä

Voit myös sijoittaa tyhjän tiedoston nimellä `defer-provisioning` tiedoston `user_credentials.json` tilalle. Se ajaa saman [valmistele toiselle omistajalle -asennuksen](02-getting-started.md), jonka voit käynnistää interaktiivisesti: kone asennetaan ilman henkilökohtaisia tietoja, ja se, joka käynnistää sen ensimmäisenä, valitsee näppäimistönsä ja luo käyttäjänsä. Tämä on tila levyotosten tekoympäristöjä varten, joissa levyllä ei pitäisi olla kenenkään tunnistetietoja lainkaan.

## SSH-yhteys

Kun `authorized_keys` on mukana, asennus asettaa avaimet käyttäjän tiedostoksi `~/.ssh/authorized_keys`, ottaa käyttöön `sshd`:n (palvelun, joka hyväksyy SSH-kirjautumiset) ja avaa palomuurin sille. Tavallisessa Omarchy-asennuksessa tuo palvelu on pois käytöstä ja portti suljettu, joten valvomaton kone olisi muuten tavoittamattomissa. Asennus lisää vain avaimesi. Se ei löysää mitään SSH-taustaprosessin muita todennusasetuksia.

Kun `tailscale_authkey` on mukana, kone liittyy sen sijaan tailnetiisi ensimmäisellä käynnistyksellä: Tailscale asennetaan ISOn mukana tulevista paketeista, palomuuri sallii tailnet-liitännän ja taustatyö suorittaa liittämisen heti, kun koneella todella on verkko, yrittäen uudelleen, kunnes se onnistuu. Käytä uudelleenkäytettävää, valmiiksi valtuutettua avainta, jotta yksi levyotos voi palvella monia koneita.

## cidata-levyn rakentaminen

Mikä tahansa tiedostojärjestelmä oikealla nimellä toimii. Pieni ISO on helppo tapa:

```bash
mkdir cidata
cp user_configuration.json user_credentials.json authorized_keys cidata/
genisoimage -output cidata.iso -volid cidata -joliet -rock cidata/
```

Liitä se sitten VM:ään Omarchyn ISOn rinnalle. Tässä on täydellinen Proxmox-esimerkki:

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

Käynnistysjärjestyksessä levy on tarkoituksella ensimmäisenä: tyhjä levy putoaa ensimmäisellä käynnistyksellä ISO:on, ja asennettu järjestelmä käynnistyy levyltä siitä lähtien aina.

## Levyn salasana käynnistyksessä

Jokainen asennus on salattu, joten valvomattomat asennukset eivät ole täysin valvomattomia: jonkun on silti kirjoitettava levyn salasana jokaisella käynnistyksellä.

- Kone, jonka on käynnistyttävä ilman ketään paikalla, voi ottaa käyttöön [Salasanattoman kirjautumisen](49-security.md#passwordless-login) ensimmäisen käynnistyksensä jälkeen.
- Kun käytössä on `defer-provisioning`, ensimmäinen käynnistys avaa lukituksen itse asetuksia varten, ja siellä valittu salasana avaa levyn lukituksen siitä lähtien.
