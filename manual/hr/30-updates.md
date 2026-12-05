# Ažuriranja

Omarchy i vaši paketi održavaju se ažurnima putem _Ažuriranje > Omarchy_ u izborniku Omarchy (`Super + Space`).

Sam Omarchy instalira se kao obični pacman paketi iz [Omarchy Package Repository](https://github.com/omacom-io/omarchy-pkgs), pa ažuriranje instalira [najnovije izdanje Omarchyja](https://github.com/omacom/omarchy/releases), pokreće sve migracije na čekanju kako bi vaš sustav uskladilo s najnovijim i ažurira sve pakete sustava iz [Omarchy Arch Mirror](https://github.com/omacom-io/omarchy-mirror) i [AUR](https://aur.archlinux.org/) (ako ste instalirali bilo kakve AUR pakete).

Kada izađu nova izdanja, desno od vašeg sata pojavit će se ikona kružne strelice. Kliknite je i postupak ažuriranja će započeti.

![update-available](images/update-available.webp)

### Četiri kanala

Omarchy se ažurira kroz četiri kanala: stable, RC, edge i dev. Nove instalacije počinju na kanalu stable (edge na Apple Siliconu, gdje možete odabrati stable pod _Ažuriranje > Kanal_), koji prati [službena izdanja](https://github.com/omacom/omarchy/releases/), kao i [stabilni Omarchy Arch mirror](https://github.com/omacom-io/omarchy-mirror) koji kasni mjesec dana za najnovijim, kako bismo mogli uhvatiti sve nove nekompatibilnosti koje zahtijevaju promjene konfiguracije prije nego što ljudima stvore probleme.

Ali ako želite pomoći u uočavanju tih potencijalnih problema, možete koristiti kanal edge. Tako će vaši Omarchy paketi pratiti najnovije razvojne buildove i moći ćete ažurirati na najnovije Arch pakete čim postanu dostupni. To biste trebali raditi samo ako ste iskusni s Linuxom i znate kako oporaviti sustav koji ima probleme.

Prije svakog novog većeg izdanja, završnu provjeru radit ćemo putem kanala RC. Ako ste zainteresirani pomoći u završnom dotjerivanju, dođite se družiti u #omarchy-release-candidates na Discordu.

Na kraju, tu je kanal dev, koji Omarchy izravno povezuje s git checkoutom izvornog koda u `~/omarchy`, u kombinaciji s edge paketima. Ovaj kanal trebali biste koristiti samo ako ste iskusni korisnik Linuxa, radite izravno na Omarchyju i spremni ste tolerirati lomove.

Između kanala možete se prebacivati putem _Ažuriranje > Kanal_ u izborniku Omarchy (ili `omarchy channel set <stable|rc|edge|dev>` u terminalu, uz `omarchy channel current` da vidite gdje ste).

### Promjena kernela

Omarchy pokreće vlastiti `linux-omarchy` kernel, ali uz njega možete imati instalirane i druge, poput standardnog Arch `linux` kernela ili eksperimentalnog builda koji testirate. Kada ih ima više od jednog, _Ažuriranje > Kernel_ u izborniku Omarchy navodi ih s kvačicom pokraj onoga koji se pokreće prema zadanim postavkama. Odaberite drugi, jednom unesite lozinku i pokrenut će se nakon sljedećeg ponovnog pokretanja. Ostali kerneli ostaju u izborniku za pokretanje, pa i dalje možete ručno odabrati jedan ako vam novi zadani stvara probleme. U terminalu, `omarchy kernel` prikazuje trenutni zadani, `omarchy kernel list` što je instalirano, a `omarchy kernel set <kernel>` služi za prebacivanje.

### Ažuriranja firmvera

Vaši paketi nisu jedino što zastarijeva. Mnogi laptopi i periferni uređaji isporučuju BIOS, SSD i firmver za dockove putem Linux Vendor Firmware Service, a _Ažuriranje > Firmver_ u izborniku Omarchy dohvatit će i instalirati sve što vaš hardver čeka. Prvi put kada ga pokrenete instalira `fwupd`. Mnogo firmvera može se zapisati samo tijekom ponovnog pokretanja, pa se nemojte iznenaditi ako vas zatraži jedno.

Kada trebate promijeniti postavku u samom BIOS-u, držite `Alt` u izborniku sustava (`Super + Escape`) i _Ponovno pokretanje_ pretvara se u _Ponovno pokretanje u BIOS_, što se ponovno pokreće izravno u postavke firmvera bez potrebe da pri pokretanju hvatate pravu tipku. U terminalu je to `omarchy system firmware`.

### Upozorenje o izravnim pacman/yay ažuriranjima

Ako već poznajete Arch, možda ćete doći u iskušenje da sami jednostavno pokrenete `pacman -Syu` ili `yay -Syu`, ali ako to učinite, propustit ćete snimku, migracije i ažuriranja konfiguracije koje Omarchy pokreće zajedno s novim paketima. Zato će Omarchy zapravo zaustaviti izravnu nadogradnju sustava i umjesto toga vas uputiti na `omarchy update`. (Ako doista znate što radite, zaštita će vam reći kako je zaobići za jednu transakciju.)

### Vraćanje nakon loših ažuriranja

Ako ikada imate problem nakon ažuriranja, sustav možete vratiti na snimku snimljenu prije ažuriranja. Na novim instalacijama odaberite _Sustav > Snimke_ u izborniku Omarchy ili držite `Space` dok se računalo pokreće i odaberite snimku od prije ažuriranja. Na starijim instalacijama koje se pokreću s Limine, pritisnite bilo koju tipku dok se Limine pokreće i tamo odaberite snimku. Pogledajte [snimke sustava](47-system-snapshots.md) za vraćanje snimke kao vašeg sustava.

![bootloader](images/bootloader.webp)

Ako su vam se konfiguracijske datoteke nekako oštetile, možete također izvršiti ponovnu instalaciju Omarchyja pomoću `omarchy reinstall` u terminalu. Time ćete ponovno instalirati sve zadane Omarchy pakete, staviti vas na stable (edge na Apple Siliconu) i vratiti na nižu verziju sve pakete koji su previše novi te resetirati sve konfiguracijske datoteke. Imajte na umu da će time sve vaše korisničke izmjene konfiguracije u odnosu na zadane postavke Omarchyja biti prebrisane!
