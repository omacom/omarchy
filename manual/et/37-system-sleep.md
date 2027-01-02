# Toide, unerežiim ja talveuni

See peatükk käsitleb seda, kuidas su masin energiat säästab: toiteprofiili, millega see töötab, peatamist (unerežiimi, mille puhul su seanss jääb mällu) ja talveund (su seanss salvestatakse kettale ja masin lülitatakse välja). Peatamine on vaikimisi sisse lülitatud. Talveune seadistamiseks kulub üks käsk. Kui kumbki neist su riistvaral korralikult ei käitu, saad selle välja lülitada.

### Toiteprofiilid

Toiteprofiil vahetab jõudlust aku tööea vastu. Sülearvutil jätab Omarchy su profiili eraldi meelde vooluvõrku ühendatuna ja akutoitel töötamise jaoks ning vahetab nende vahel, kui sa juhtme ühendad ja lahti ühendad. Karbist võttes tähendab see vooluvõrgus jõudlust ja akutoitel tasakaalustatud režiimi.

Kõige kiirem viis selle muutmiseks on ülemisel ribal asuv toitepaneel (`Super + Ctrl + P`), mis loetleb profiilid, mida su masin pakub. Kui su sülearvutil on jõudlusklahv, liigub see nende vahel ringi. Toetatud sülearvutitel määrab see ka laadimispiirangu, koos 100%-ni täislaadimise võimalusega reisimise ajaks.

![Toitepaneel, mis näitab aku laetust, seisukorda, ühe päeva akuajalugu ja kolme toiteprofiili](images/power-panel.webp)

Terminalist:

| Käsk | Mida see teeb |
| --- | --- |
| `omarchy powerprofiles list` | Näitab profiile, mida su masin pakub |
| `omarchy powerprofiles set autodetect power-saver` | Määrab profiili oleku jaoks, milles sa praegu oled |
| `omarchy powerprofiles set battery power-saver` | Määrab profiili olekule nime järgi, ilma et peaksid midagi lahti ühendama |

Mida iganes sa valid, selle saad tagasi järgmisel korral, kui sa selles olekus oled.

Väga vähese mäluga masinal või masinal, mis peaks andma kõik, mis tal on, üheleainsale tööle, saad Omarchy käitada üldse ilma ülemise riba, paneelide ja animatsioonideta. Vaata [Tiny](50-troubleshooting.md#the-desktop-wont-start-or-the-machine-has-too-little-memory-for-it).

### Peatamise sisse- ja väljalülitamine

Peatamine asub süsteemimenüüs, Omarchy menüüs _System_ all või `Super + Esc` all. Sülearvuti kaane sulgemine akutoitel olles peatab samuti (vaata [kuvarid](34-monitors.md#extending-and-mirroring-laptop-displays) selle kohta, mida kaas teeb, kui sa oled vooluvõrku ühendatud).

Kui peatamine ei tööta su masinal järjepidevalt, käivita terminalis `omarchy toggle suspend`, et peita see valik süsteemimenüüst. Sama käsk toob selle tagasi.

### Talveune sisse- ja väljalülitamine

Talveuni pole seadistatud enne, kui sa seda palud:

1. Veendu, et sul on kettaruumi. Talveuni loob su alglaadimiskettale `/swap` köite, mis on sama suur kui su RAM, nii et 32GB masinal vajad selle jaoks alati 32GB+ vaba ruumi.
2. Käivita terminalis `omarchy hibernation setup`.
3. Otsi süsteemimenüüst talveune valikut (_System_ või `Super + Esc`) ja vaata, kas see töötab su süsteemis järjepidevalt.

Kui see ei tööta, eemalda see uuesti käsuga `omarchy hibernation remove`.

Talveuni töötab mõlema alglaaduriga (systemd-boot või Limine), kuid mitte siis, kui [Secure Boot](49-security.md#secure-boot) on sisse lülitatud, ja see pole Apple Silicon Macidel saadaval.

### NVIDIA DGX Spark ja teised GB10 masinad

NVIDIA GB10 masinatel, nagu DGX Spark ja ASUS Ascent GX10, on peatamine ja talveuni välja lülitatud, nagu need on ka NVIDIA DGX OS-is, sest unerežiimi toimimine sellel riistvaral pole veel tõestatud. Peatamise lüliti ja talveune seadistamine seal ei kehti.

Unerežiimi siiski uuesti sisselülitamiseks eemalda `/etc/systemd/sleep.conf.d/omarchy-sleep-disabled.conf` käsuga `sudo rm`. Peatamine naaseb seejärel menüüsse ja talveune saab seadistada nagu teistel masinatel. `sudo omarchy apply hardware --install-user "$USER"` käivitamine paneb faili tagasi.
