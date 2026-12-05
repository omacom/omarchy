# Süsteemi uni

Omarchy lubab vaikimisi peatamist ja pärast selle seadistamist ka talveune, kuid kui teil on oma masinas kummagiga probleeme, saate need välja lülitada.

NVIDIA GB10 masinatel, nagu DGX Spark ja ASUS Ascent GX10, on peatamine ja talveuni välja lülitatud, nagu ka NVIDIA DGX OS-is, sest uni ei ole sellel riistvaral veel töötavatena näidatud. Peatamise lüliti ja talveune seadistamine seal ei kehti. Une uuesti sisselülitamiseks eemaldage `/etc/systemd/sleep.conf.d/omarchy-sleep-disabled.conf` käsuga `sudo rm`; Peatamine naaseb siis menüüsse ja talveune saab seadistada nagu teistel masinatel. Käsu `sudo omarchy apply hardware --install-user "$USER"` käivitamine paneb faili tagasi.

### Toiteprofiilid

Sülearvutil mäletab Omarchy teie toiteprofiili eraldi vooluvõrku ühendatuna ja akul töötades ning lülitub nende kahe vahel ümber, kui te ühendate ja lahti ühendate. Karbist võttes tähendab see jõudlust AC puhul ja tasakaalustatut aku puhul.

Kiireim viis selle muutmiseks on ülemisel ribal olev toitepaneel (`Super + Ctrl + P`), mis loetleb profiilid, mida teie masin pakub. Toetatud sülearvutitel määrab see ka laadimispiirangu, koos täislaadimisega 100%-ni reisimise ajaks.

Näete, mida teie masin pakub, käsuga `omarchy powerprofiles list` ja saate seada soovitu oleku jaoks, milles te praegu olete, käsuga `omarchy powerprofiles set autodetect power-saver`. Teise oleku seadmiseks ilma midagi lahti ühendamata nimetage see otse: `omarchy powerprofiles set battery power-saver`. Mida iganes te valite, selle saate järgmisel korral selles olekus olles tagasi.

### Peatamise sisse- ja väljalülitamine

Lülitate peatamist terminalist käsuga `omarchy toggle suspend`. See lihtsalt näitab/peidab valiku jaotise _System_ all (või `Super + Esc`) ja siis näete, kas see töötab teie süsteemis järjepidevalt. Kui mitte, saate selle sama käsuga uuesti peita.

### Talveune sisse- ja väljalülitamine

Seadistate talveune terminalist käsuga `omarchy hibernation setup` (see ei ole Apple Silicon Macidel saadaval). Talveuni loob teie käivitusdraivile /swap alamköite, mille suurus on teie füüsilise RAM-i eralduse suurune, nii et veenduge, et teil on piisavalt vaba ruumi. 32GB masinal vajate selle köite jaoks alati 32GB+ vaba ruumi. Talveuni töötab nii systemd-boot kui ka Limine puhul, kuid mitte siis, kui [Secure Boot](48-security.md#secure-boot) on sisse lülitatud.

Kui see on seadistatud, näete talveune valikut jaotise _System_ all (või `Super + Esc`) ja siis näete, kas see töötab teie süsteemis järjepidevalt. Kui mitte, saate selle uuesti eemaldada käsuga `omarchy hibernation remove`.
