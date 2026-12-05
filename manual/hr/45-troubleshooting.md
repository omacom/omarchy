# Rješavanje problema

### Pokvario sam svoj sustav ažuriranjem!

Prvo pokušajte [vratiti svoj sustav](47-system-snapshots.md) na verziju prije nedavnog ažuriranja. Ako to ne uspije, upotrijebite `omarchy-debug` kako biste svoj problem podijelili na #omarchy-help na Discordu. A ako sve to ne uspije, zadane konfiguracije i pakete možete ponovno instalirati pomoću `omarchy-reinstall`.

### Zašto su neke aplikacije tako velike na mom zaslonu?

Omarchy za GTK i X11 aplikacije pretpostavlja 2x zaslon visoke razlučivosti, pa postavlja `GDK_SCALE` na 2 dok ne odaberete razmjer u ploči zaslona (`Super + Ctrl + D`). Ako ste na 1x zaslonu i GTK ili X11 aplikacije ispadnu prevelike, odaberite 1x za njega u ploči zaslona ili dodajte `hl.env("GDK_SCALE", "1")` u `~/.config/hypr/monitors.lua` (i zatim ponovno pokrenite svaku aplikaciju koja je prevelika). Pogledajte [priručnik o monitorima](33-monitors.md).

Za Spotify možete koristiti `Ctrl + Minus` za smanjivanje sučelja (i `Ctrl + Plus` za povećavanje).

### Zašto su sve moje Super kombinacije tipki prestale raditi?

Na nekim ASUS ROG i TUF prijenosnim računalima `Fn + Super` je kombinacija koju je lako previdjeti, a koja uključuje i isključuje zaključavanje Windows tipke u firmwareu (namijenjeno igranju, da slučajno ne izađete iz igre). Ništa na zaslonu ne govori vam da se to dogodilo. Dok je zaključavanje uključeno, Super uopće ništa ne šalje — pa svaka Omarchy kombinacija koja koristi Super jednostavno prestane raditi i izgleda kao da se Hyprland pokvario.

Pritisnite `Fn + Super` jednom prije nego što počnete kopati po `~/.config/hypr/`, a ako to ne vrati Super, pritisnite ga ponovno da ne biste ostavili zaključavanje uključeno. Ovo nije Fn-lock, koji mijenja samo ono što radi red F-tipki.

### Moj Wi-Fi, Bluetooth, zvuk ili trackpad upravo su prestali raditi

Prije ponovnog pokretanja računala pokušajte problematični podsustav ponovno pokrenuti zasebno. _Update > Hardware_ u izborniku Omarchy sadrži Wi-Fi, Bluetooth, Audio i Trackpad, a ponovno učitavanje jednog od njih rješava većinu situacija tipa „radilo je prije pet minuta“ — Bluetooth slušalice koje se ne žele ponovno povezati, trackpad koji je prestao raditi nakon suspendiranja, zvuk koji je nestao kada ste isključili monitor.

### Zašto moji vanjski zvučnici ne reproduciraju zvuk?

Vjerojatno zato što nisu postavljeni kao primarni izlaz. Kliknite ikonu zvučnika na desnoj strani trake i otvorit će se skočni prozor za glasnoću u kojem možete odabrati izlazni uređaj (i miješati glasnoću po pojedinoj aplikaciji).

### Zvučnici mog prijenosnog računala zvuče čudno

Na nekim prijenosnim računalima Omarchy automatski primjenjuje ugađanje zvučnika koje ispravlja frekvencijski odziv ugrađenih zvučnika. `omarchy audio tuning status` govori vam je li ugađanje aktivno na vašem računalu, a `omarchy audio tuning off` isključuje ga ako radije želite čuti zvučnike u izvornom obliku.

### Zašto se ne mogu prijaviti ni koristiti sudo sa svojom lozinkom?

Vjerojatno ste je deset puta pogrešno upisali i ostali zaključani. Zaključavanje se samo uklanja nakon dvije minute. Ako ne možete čekati, a ovo se događa na zaključanom zaslonu, možete pritisnuti `CTRL + ALT + F2` kako biste pokrenuli novi TTY u kojem se možete prijaviti kao root, a zatim pokrenuti `faillock --reset --user [your-username]`. Time ćete resetirati zaključavanje i spremni ste za dalje.

### Lozinka mi je prihvaćena, ali vraćam se na zaslon za prijavu

Neispravna datoteka okruženja sesije može spriječiti pokretanje radne površine čak i kada je vaša lozinka točna. To je posebno vrijedno provjeriti nakon uređivanja `~/.config/uwsm/env.d/`.

Pritisnite `Ctrl + Alt + F2`, prijavite se svojim uobičajenim korisničkim imenom i lozinkom te pregledajte korisnički dnevnik trenutnog pokretanja:

```bash
journalctl --user -b -t uwsm_env-preloader --no-pager
```

Potražite pogrešku koja imenuje jednu od vaših datoteka okruženja, kao što je `bad substitution`, neposredno prije poruke da oznaka izlaza okruženja nije pronađena. Premjestite tu datoteku iz `env.d` prije nego što se ponovno pokušate prijaviti. Na primjer, ako pogreška imenuje `99-custom`:

```bash
mkdir -p ~/.config/uwsm/disabled
mv -i ~/.config/uwsm/env.d/99-custom ~/.config/uwsm/disabled/
```

UWSM preskače datoteku sa sintaksnom pogreškom, ali fatalna pogreška koja se pojavljuje tek dok se datoteka izvodi, kao što je `bad substitution`, i dalje može spriječiti pokretanje radne površine. Vraćanje snimke sustava ne popravlja ove datoteke jer se `/home` ne vraća.

Kada se budete mogli prijaviti, popravite spremljenu kopiju prije nego što je vratite natrag. `sh -n` hvata sintaksne pogreške bez pokretanja datoteke, ali ne može uhvatiti svaku pogrešku koja se dogodi kada se datoteka učitava. Držite radni terminal otvorenim dok testirate promjene.

### Zašto se ne pojavljuju moji 1Password upiti za autorizaciju za 1Password SSH Agent / CLI?

To se može dogoditi iz 2 razloga:

Da bi se pojavio bogati upit za odobrenje, Settings > Advanced > Use Hardware Acceleration mora biti uključeno. _Napomena: Da bi počelo raditi, potrebno je ponovno pokretanje._

 ![troubleshooting-1password](images/troubleshooting-1password.webp)

Ili, ako niste pokrenuli 1Password od pokretanja računala, upit se neće pojaviti.
