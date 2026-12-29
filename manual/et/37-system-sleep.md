# Toide, uni ja talveuni

See peatükk käsitleb, kuidas sinu masin energiat säästab: toiteprofiili, millel see töötab, peatamist (uni, kus sinu seanss jääb mällu) ja talveune (sinu seanss salvestatakse kettale ja masin lülitatakse välja). Peatamine on vaikimisi sees. Talveune seadistamiseks on vaja üht käsku. Kui kumbki sinu riistvaral korralikult ei tööta, saad selle välja lülitada.

### Toiteprofiilid

Toiteprofiil vahetab jõudlust aku kestvuse vastu. Sülearvutil jätab Omarchy sinu profiili eraldi meelde vooluvõrku ühendatuna ja akul töötades ning vahetab nende kahe vahel, kui ühendad või lahti ühendad. Karbist võttes tähendab see jõudlust vooluvõrgul ja tasakaalustatud režiimi akul.

Kiireim viis selle muutmiseks on ülemisel ribal asuv toitepaneel (`Super + Ctrl + P`), mis loetleb profiilid, mida sinu masin pakub. Toetatud sülearvutitel määrab see ka laadimispiiri koos täislaadimisega 100%-ni reisimise ajaks.

![Toitepaneel, mis näitab aku laetust, tervist, ühe päeva aku ajalugu ja kolme toiteprofiili](images/power-panel.webp)

Terminalist:

| Käsk | Mida see teeb |
| --- | --- |
| `omarchy powerprofiles list` | Näitab profiile, mida sinu masin pakub |
| `omarchy powerprofiles set autodetect power-saver` | Määrab profiili olekule, milles sa praegu oled |
| `omarchy powerprofiles set battery power-saver` | Määrab profiili olekule nime järgi, ilma midagi lahti ühendamata |

Mida iganes valid, selle saad tagasi järgmine kord, kui oled selles olekus.

Väga vähese mäluga masinal või masinal, mis peaks andma kõik, mis tal on, ühele tööle, saad Omarchy käitada üldse ilma ülemise riba, paneelide ja animatsioonideta. Vaata [Pisivariant](50-troubleshooting.md#the-desktop-wont-start-or-the-machine-has-too-little-memory-for-it).

### Peatamise lülitamine

Peatamine on süsteemimenüüs, Omarchy menüüs _System_ all või `Super + Esc` abil. Sülearvuti kaane sulgemine akul olles peatab samuti (vaata [monitorid](34-monitors.md#extending-and-mirroring-laptop-displays) selle kohta, mida kaas teeb, kui oled vooluvõrku ühendatud).

Kui peatamine sinu masinal järjepidevalt ei tööta, käivita terminalis `omarchy toggle suspend`, et peita see valik süsteemimenüüst. Sama käsk toob selle tagasi.

### Talveune lülitamine

Talveuni ei ole seadistatud enne, kui seda küsid:

1. Veendu, et sul on kettaruumi. Talveuni loob sinu alglaadimiskettale `/swap` köite sinu RAM-i suurusena, nii et 32GB masinal vajad selleks alati 32GB+ vaba ruumi.
2. Käivita terminalis `omarchy hibernation setup`.
3. Otsi süsteemimenüüst talveune valikut (_System_ või `Super + Esc`) ja vaata, kas see töötab sinu süsteemis järjepidevalt.

Kui ei tööta, eemalda see uuesti käsuga `omarchy hibernation remove`.

Talveuni töötab mõlema alglaaduriga (systemd-boot või Limine), kuid mitte siis, kui [Secure Boot](49-security.md#secure-boot) on sees, ega ole saadaval Apple Silicon Macidel.

### NVIDIA DGX Spark ja muud GB10 masinad

NVIDIA GB10 masinatel, näiteks DGX Spark ja ASUS Ascent GX10, on peatamine ja talveuni välja lülitatud, nagu ka NVIDIA DGX OS-is, sest uni ei ole sellel riistvaral veel tõestatult tööle hakanud. Peatamise lüliti ja talveune seadistus seal ei kehti.

Et uni ikkagi tagasi sisse lülitada, eemalda `/etc/systemd/sleep.conf.d/omarchy-sleep-disabled.conf` käsuga `sudo rm`. Peatamine naaseb siis menüüsse ja talveune saab seadistada nagu teistel masinatel. Käsu `sudo omarchy apply hardware --install-user "$USER"` käivitamine paneb faili tagasi.
