# Rješavanje problema

Ovo je poglavlje za slučajeve kada nešto ne radi. U nastavku pronađite svoj simptom. Za pitanja tipa „kako mogu...“ pogledajte [česta pitanja](51-faq.md).

Ako vaš problem nije ovdje, pokrenite `omarchy debug` u terminalu. Odaberite _Prenesi zapisnik_ i podijelite poveznicu u kanalu #omarchy-help na [Discordu](https://omarchy.org/discord). Ako niste povezani s internetom, odaberite _Spremi u trenutni direktorij_ i podijelite zapisnik kada se ponovno povežete.

## Instalacija i pokretanje

### USB memorija se ne pokreće

Isključite **Secure Boot** u postavkama UEFI-ja (zaslon za postavljanje firmvera, koji se naziva i BIOS) prije pokretanja s memorije, ali ostavite **TPM 2.0** uključen. Instalacijski program ne može se pokrenuti dok je Secure Boot uključen. [Secure Boot](49-security.md#secure-boot) ponovno postavljate nakon što instalirate Omarchy. Pogledajte [Instalacija Omarchyja](02-getting-started.md).

### Ne mogu upisati lozinku diska pri pokretanju

Vjerojatno koristite Bluetooth tipkovnicu. Lozinku diska pri pokretanju ne možete unijeti s takve tipkovnice, baš kao što Bluetooth tipkovnicu ne možete koristiti za ulazak u BIOS na PC-ju. Upotrijebite tipkovnicu s kabelom ili s prijamnikom od 2.4GHz. Pogledajte [Instalacija Omarchyja](02-getting-started.md).

### Windows je nestao iz izbornika za pokretanje

Pokrenite `omarchy boot backend` da biste vidjeli koji program za pokretanje sustava imate. Uz `systemd-boot` držite `Space` dok se računalo pokreće da biste prikazali izbornik, a ako Windows nije na popisu, umjesto toga odaberite Windows Boot Manager u vlastitom izborniku za pokretanje računala. Uz `limine` pokrenite `limine-scan` da biste dodali Windows. Pogledajte [dvostruko pokretanje](04-dual-boot-install.md#choosing-your-os-at-boot).

### Windows traži BitLocker ključ za oporavak

To se događa kada se Windows s BitLockerom pokrene iz izbornika za pokretanje Omarchyja. Umjesto toga pokrenite ga iz vlastitog izbornika za pokretanje računala. Pogledajte [dvostruko pokretanje](04-dual-boot-install.md#turning-bitlocker-back-on).

### Postavljanje Secure Boota ne uspijeva ili prikazuje pogrešku

Pogledajte [tablicu za rješavanje problema sa Secure Bootom](49-security.md#troubleshooting).

## Ažuriranja

### Ažuriranje je pokvarilo moj sustav

Vratite se na snimku napravljenu neposredno prije ažuriranja: pogledajte [snimke sustava](48-system-snapshots.md). Ako to ne riješi problem, pokrenite `omarchy debug`, odaberite _Prenesi zapisnik_ i podijelite poveznicu u kanalu #omarchy-help na [Discordu](https://omarchy.org/discord). U krajnjem slučaju, `omarchy reinstall` vraća svaki zadani paket i konfiguraciju te prepisuje vaše izmjene konfiguracije. Pogledajte [vraćanje na zadane postavke](44-dotfiles.md#resetting-to-the-defaults).

## Prijava

### Lozinka mi je odbijena pri prijavi ili za sudo

Vjerojatno ste je deset puta pogrešno upisali i pristup vam je zaključan. Zaključavanje će se samo ukinuti nakon dvije minute.

Ako imate drugi administratorski račun, pritisnite `Ctrl + Alt + F2` da biste se u njega prijavili na tekstualnoj konzoli i pokrenite `sudo faillock --reset --user <your-username>`. U suprotnom pričekajte da se zaključavanje ukine prije nego što pokušate ponovno.

### Lozinka je prihvaćena, ali vraćam se na zaslon za prijavu

Neispravna datoteka okruženja sesije može spriječiti pokretanje radne površine čak i kada je lozinka točna. To je osobito vrijedno provjeriti nakon uređivanja direktorija `~/.config/uwsm/env.d/`.

Pritisnite `Ctrl + Alt + F2`, prijavite se svojim uobičajenim korisničkim imenom i lozinkom te pregledajte korisnički dnevnik trenutnog pokretanja:

```bash
journalctl --user -b -t uwsm_env-preloader --no-pager
```

Potražite pogrešku koja imenuje jednu od vaših datoteka okruženja, kao što je `bad substitution`, neposredno prije poruke da oznaka izlaza okruženja nije pronađena. Premjestite tu datoteku iz direktorija `env.d` prije nego što se ponovno pokušate prijaviti. Na primjer, ako pogreška imenuje `99-custom`:

```bash
mkdir -p ~/.config/uwsm/disabled
mv -i ~/.config/uwsm/env.d/99-custom ~/.config/uwsm/disabled/
```

UWSM, upravitelj sesije koji pokreće radnu površinu, preskače datoteku sa sintaksnom pogreškom, ali fatalna pogreška koja se pojavi tek dok se datoteka izvršava, kao što je `bad substitution`, i dalje može spriječiti pokretanje radne površine. Vraćanje na snimku sustava ne popravlja te datoteke jer se `/home` ne vraća na snimku.

Kada se uspijete prijaviti, popravite spremljenu kopiju prije nego što je vratite. `sh -n` otkriva sintaksne pogreške bez izvršavanja datoteke, ali ne može otkriti svaku pogrešku koja se dogodi kada se datoteka učitava. Tijekom testiranja izmjena držite otvoren terminal koji radi.

### Radna površina se ne pokreće ili računalo nema dovoljno memorije za nju

Tiny je Omarchy iz kojega je uklonjeno sve osim upravitelja prozora. Dobivate Hyprland sa svojim prečacima i pravim prozorima, malu statusnu traku s radnim prostorima, satom i baterijom te mali pokretač na `Super + Space` koji otvara aplikacije i ponovno pokreće ili gasi računalo. Gornja traka, ploče, obavijesti i animacije ostaju isključene.

Željet ćete ga u dva slučaja: kao način povratka kada se puna radna površina ne pokreće ili za pokretanje računala s vrlo malo memorije (prijenosno računalo s 2 GB, Raspberry Pi) ili računala koje svu svoju memoriju treba dati jednom poslu, kao što je lokalni model.

Da biste ušli za jedno pokretanje, kada radna površina ne radi:

1. Pokažite izbornik za pokretanje dok se računalo pokreće. Na systemd-bootu držite `Space`. Na Limineu pritisnite bilo koju tipku čim se pojavi. (`omarchy boot backend` rekao vam je koji imate, dok je sve još radilo; ako ne znate, isprobajte oba.)
2. Na systemd-bootu odaberite _Tiny Omarchy_. Na Limineu pritisnite `e` na stavci Omarchy i dodajte `omarchy.tiny` na kraj naredbenog retka kernela.
3. Prijavite se, otvorite terminal i popravite što ne radi. Pri sljedećem pokretanju ponovno ćete dobiti punu radnu površinu.

Da biste ostali u Tinyju dok ne kažete suprotno:

1. Otvorite izbornik System (`Super + Escape`), držite `Ctrl` i _Ponovno pokretanje_ pretvorit će se u _Ponovno pokretanje u Tiny_. Ili pokrenite `omarchy system tiny on`.
2. Za povratak pokrenite `omarchy system tiny off`, čime se računalo ponovno pokreće u punu radnu površinu.

`omarchy system tiny status` govori vam u kojem ste načinu rada i koji će se način pokrenuti pri sljedećem pokretanju.

Nekoliko stvari u Tinyju radi drugačije jer dijelovi koji ih inače obavljaju nisu pokrenuti:

- Zaključavanje pomoću `Super + Ctrl + L`, zatvaranje poklopca ili obustava odjavljuje vas na zaslon za prijavu. Ništa se ne zaključava dok računalo miruje.
- Nema obavijesti.
- Wi-Fi i Bluetooth postavljaju se iz terminala: `nmtui` za Wi-Fi i `omarchy bluetooth start` za uključivanje Bluetootha prije nego što upotrijebite `omarchy bluetooth`.
- Sve što bi inače prikazalo upit za lozinku umjesto toga treba `sudo` u terminalu.
- Teme se mijenjaju naredbom `omarchy theme set`.

## Tipkovnica i zaslon

### Svi moji prečaci sa Super prestali su raditi

Na nekim prijenosnim računalima ASUS ROG i TUF `Fn + Super` akord je koji se lako previdi, a uključuje i isključuje firmversko zaključavanje Windows tipke (namijenjeno igranju da igru ne biste napustili slučajno). Ništa na zaslonu ne govori vam da se to dogodilo. Dok je zaključavanje uključeno, Super uopće ništa ne šalje, pa svaki prečac Omarchyja koji koristi Super jednostavno prestaje raditi i izgleda kao da se Hyprland pokvario.

Pritisnite `Fn + Super` jednom prije nego što počnete kopati po `~/.config/hypr/`, a ako to ne vrati Super, pritisnite ga ponovno da zaključavanje ne biste ostavili uključeno. To nije Fn-lock, koji mijenja samo rad reda tipki F.

### Neke su aplikacije ogromne na mom zaslonu

Aplikacije GTK i X11 u početku se crtaju za zaslon od 2x. Ako ste na zaslonu od 1x, odaberite 1x za njega na ploči zaslona (`Super + Ctrl + D`), a zatim ponovno pokrenite svaku aplikaciju koja je prevelika. Pogledajte [zasloni](34-monitors.md#when-some-apps-come-out-oversized).

Za Spotify možete upotrijebiti `Ctrl + Minus` za smanjivanje korisničkog sučelja (i `Ctrl + Plus` za povećavanje).

## Hardver

### Radi li sav moj hardver?

Pokrenite `omarchy rollcall` u terminalu. Provjerava stvari koje obično nedostaju na novom ili neobičnom hardveru i za svaku kaže je li prošla, nije prošla ili je preskočena, uz razlog:

| Provjera | Prolazi kada |
| --- | --- |
| `wifi` | Wi-Fi adapter ima upravljački program i NetworkManager ga može koristiti |
| `bluetooth` | Bluetooth kontroler ima upravljački program i uključen je |
| `audio-output` | Zvučnici ili slušalice dopiru do zvučnog sustava |
| `audio-input` | To čini i ugrađeni mikrofon (prijenosna računala) |
| `panel` | Ugrađeni zaslon je povezan (prijenosna računala) |
| `backlight` | Svjetlina ugrađenog zaslona može se postaviti (prijenosna računala) |
| `touchpad` | Ugrađeni touchpad je otkriven (prijenosna računala) |
| `graphics` | Radnu površinu crta GPU, a ne CPU |
| `battery` | Napunjenost i zdravlje baterije mogu se očitati |
| `services` | Nijedna usluga sustava nije zakazala |

Hardver koji vaše računalo nema preskače se, kao i radio koji ste sami isključili. Hardver koji postoji, ali nema ispravan upravljački program, nije prošao provjeru.

Imenujte provjere da biste pokrenuli samo neke, kao što je `omarchy rollcall wifi bluetooth`. Ne mijenja ništa i ne treba lozinku.

Izvješće izostavlja sve osobno, kao što su nazivi mreža, serijski brojevi i vaše korisničko ime, pa ga možete izravno zalijepiti u [prijavu problema na GitHubu](https://github.com/omacom/omarchy/issues) ili u #omarchy-help na Discordu.

### Wi-Fi, Bluetooth, zvuk ili trackpad upravo su prestali raditi

Prije ponovnog pokretanja pokušajte ponovno pokrenuti samo dio koji ne radi. _Ažuriranje > Hardver_ u izborniku Omarchyja (`Super + Space`) sadrži Wi-Fi, Bluetooth, Audio i Trackpad, a ponovno učitavanje jednog od njih rješava većinu situacija tipa „radilo je prije pet minuta“: Bluetooth slušalice koje se ne žele ponovno povezati, trackpad koji je prestao raditi nakon obustave, zvuk koji je nestao kada ste isključili zaslon.

### Vanjski zvučnici ne reproduciraju zvuk

Vjerojatno zato što nisu postavljeni kao primarni izlaz. Kliknite ikonu zvučnika na desnoj strani gornje trake i otvorit će se ploča glasnoće na kojoj možete odabrati izlazni uređaj (i miješati glasnoće pojedinih aplikacija).

### Zvučnici mog prijenosnog računala zvuče čudno

Na nekim prijenosnim računalima Omarchy automatski primjenjuje ugađanje zvučnika koje ispravlja frekvencijski odziv ugrađenih zvučnika. `omarchy audio tuning status` govori vam je li ugađanje aktivno na vašem računalu, a `omarchy audio tuning off` isključuje ga ako zvučnike radije želite čuti sirove.

### Obustava ili hibernacija ne radi pouzdano

Ne spava sav hardver dobro. Obustavu možete sakriti naredbom `omarchy toggle suspend`, a hibernaciju ukloniti naredbom `omarchy hibernation remove`. Pogledajte [napajanje, spavanje i hibernacija](37-system-sleep.md).

### Kamera na mom Intel Macu se ne pojavljuje

Njezin firmver preuzima se nakon što Mac bude povezan s internetom. Pogledajte [kameru FaceTime HD](05-mac-support.md#the-facetime-hd-camera).

## Aplikacije

### Upiti za autorizaciju 1Passworda za SSH agent ili CLI se ne pojavljuju

Moguća su dva razloga:

1. Hardversko ubrzanje je isključeno. Da bi se pojavio bogati upit za odobrenje, u 1Passwordu mora biti uključeno _Postavke > Napredno > Koristi hardversko ubrzanje_. Da bi počelo raditi, potrebno je ponovno pokretanje.
2. Niste pokrenuli 1Password od pokretanja računala. Pokrenite ga i upiti će se pojaviti.

![Napredne postavke 1Passworda s označenom opcijom Koristi hardversko ubrzanje](images/troubleshooting-1password.webp)
