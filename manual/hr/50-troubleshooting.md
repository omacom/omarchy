# Rješavanje problema

Ovo poglavlje služi za slučajeve kad je nešto pokvareno. Pronađite svoj simptom u nastavku. Za pitanja tipa „kako da...” pogledajte [Česta pitanja](51-faq.md).

Ako vašeg problema ovdje nema, pokrenite `omarchy debug` u terminalu. Odaberite _Upload log_ i podijelite poveznicu u #omarchy-help na [Discordu](https://omarchy.org/discord). Ako ste izvan mreže, odaberite _Save in current directory_ i podijelite zapisnik kad se vratite na mrežu.

## Instaliranje i pokretanje

### USB stick se ne pokreće

Isključite **Secure Boot** u postavkama UEFI-ja (zaslon za postavljanje firmvera, koji se naziva i BIOS) prije pokretanja sa sticka, ali ostavite **TPM 2.0** uključen. Instalacijski se program ne može pokrenuti dok je Secure Boot uključen. Secure Boot ćete [ponovno postaviti](49-security.md#secure-boot) nakon što Omarchy bude instaliran. Pogledajte [Instaliranje Omarchyja](02-getting-started.md).

### Ne mogu upisati lozinku diska pri pokretanju

Vjerojatno koristite Bluetooth tipkovnicu. Lozinku diska pri pokretanju nije moguće unijeti s takve tipkovnice, baš kao što Bluetooth tipkovnicu ne možete koristiti ni za ulazak u BIOS na PC-ju. Koristite tipkovnicu s kabelom ili s dongleom od 2.4GHz. Pogledajte [Instaliranje Omarchyja](02-getting-started.md).

### Windows je nestao iz izbornika za pokretanje

Pokrenite `omarchy boot backend` da vidite koji bootloader imate. Kod `systemd-boot` držite `Space` dok se računalo pokreće da se prikaže izbornik, a ako Windows nije na popisu, umjesto toga odaberite Windows Boot Manager iz vlastitog izbornika za pokretanje vašeg računala. Kod `limine` pokrenite `limine-scan` da dodate Windows. Pogledajte [dvostruko pokretanje](04-dual-boot-install.md#choosing-your-os-at-boot).

### Windows traži ključ za oporavak BitLockera

To se događa kad se Windows s BitLockerom pokrene iz Omarchyjeva izbornika za pokretanje. Umjesto toga pokrenite ga iz vlastitog izbornika za pokretanje vašeg računala. Pogledajte [dvostruko pokretanje](04-dual-boot-install.md#turning-bitlocker-back-on).

### Postavljanje Secure Boota ne uspijeva ili javlja pogrešku

Pogledajte [tablicu za rješavanje problema sa Secure Bootom](49-security.md#troubleshooting).

## Ažuriranja

### Ažuriranje mi je pokvarilo sustav

Vratite se na snimku napravljenu neposredno prije ažuriranja: pogledajte [snimke sustava](48-system-snapshots.md). Ako to ne riješi problem, pokrenite `omarchy debug`, odaberite _Upload log_ i podijelite poveznicu u #omarchy-help na [Discordu](https://omarchy.org/discord). Kao posljednje rješenje, `omarchy reinstall` vraća svaki zadani paket i konfiguraciju te prepisuje vaše vlastite izmjene konfiguracije. Pogledajte [vraćanje na zadane postavke](44-dotfiles.md#resetting-to-the-defaults).

## Prijava

### Lozinka mi se odbija pri prijavi ili kod sudo

Vjerojatno ste je deset puta pogrešno upisali i zaključali se van. Zaključavanje se samo od sebe uklanja nakon dvije minute.

Ako imate drugi administratorski račun, pritisnite `Ctrl + Alt + F2` da se na njega prijavite na tekstualnoj konzoli i pokrenite `sudo faillock --reset --user <your-username>`. U suprotnom pričekajte da zaključavanje istekne prije ponovnog pokušaja.

### Lozinka mi je prihvaćena, ali se vraćam na zaslon za prijavu

Pokvarena datoteka okruženja sesije može spriječiti pokretanje radne površine čak i kad je lozinka ispravna. To posebno vrijedi provjeriti nakon uređivanja `~/.config/uwsm/env.d/`.

Pritisnite `Ctrl + Alt + F2`, prijavite se svojim uobičajenim korisničkim imenom i lozinkom te pregledajte korisnički dnevnik trenutnog pokretanja:

```bash
journalctl -b -t omarchy-session --no-pager
journalctl --user -b -u omarchy-hyprland.service --no-pager
```

Potražite pogrešku koja imenuje neku od vaših datoteka okruženja i premjestite tu datoteku iz `env.d` prije nego što se ponovno pokušate prijaviti. Na primjer, ako pogreška imenuje `99-custom`:

```bash
mkdir -p ~/.config/uwsm/disabled
mv -i ~/.config/uwsm/env.d/99-custom ~/.config/uwsm/disabled/
```

Kobna pogreška tijekom izvođenja premoštenja može spriječiti pokretanje radne površine. Vraćanje na snimku sustava ostavlja ove datoteke u `/home` kakve jesu.

Kad se budete mogli prijaviti, popravite spremljenu kopiju prije nego što je vratite. `bash -n` hvata sintaktičke pogreške bez izvođenja datoteke. Tijekom testiranja izmjena držite otvoren terminal koji radi.

### Radna površina se ne pokreće ili računalo ima premalo memorije za nju

Tiny je Omarchy kojem je oduzeto sve osim upravitelja prozora. Dobivate Hyprland sa svojim tipkovničkim prečacima i pravim prozorima, malu traku stanja s radnim prostorima, satom i baterijom te mali pokretač na `Super + Space` koji otvara aplikacije i ponovno pokreće ili gasi računalo. Gornja traka, paneli, obavijesti i animacije ostaju isključeni.

Htjet ćete ga u dva slučaja: kao način povratka kad se puna radna površina ne diže ili za pokretanje računala s vrlo malo memorije (prijenosno računalo s 2 GB, Raspberry Pi) ili onoga koje svu svoju memoriju treba dati jednom poslu, poput lokalnog modela.

Da uđete za jedno pokretanje, kad je radna površina pokvarena:

1. Prikažite izbornik za pokretanje dok se računalo pokreće. Na systemd-boot držite `Space`. Na Limine pritisnite bilo koju tipku čim se pojavi. (`omarchy boot backend` rekao vam je koji imate, dok je sve još radilo; ako ne znate, isprobajte oba.)
2. Na systemd-boot odaberite _Tiny Omarchy_. Na Limine pritisnite `e` na unosu za Omarchy i dodajte `omarchy.tiny` na kraj naredbenog retka kernela.
3. Prijavite se, otvorite terminal i popravite što je pokvareno. Sljedeće pokretanje opet je puna radna površina.

Da ostanete u Tinyju dok ne kažete suprotno:

1. Otvorite izbornik System (`Super + Escape`), držite `Ctrl` i _Reboot_ se pretvara u _Reboot into Tiny_. Ili pokrenite `omarchy system tiny on`.
2. Da se vratite, pokrenite `omarchy system tiny off`, što ponovno pokreće računalo u punu radnu površinu.

`omarchy system tiny status` govori vam u kojem ste i koji će biti pri sljedećem pokretanju.

Nekoliko stvari u Tinyju radi drukčije jer dijelovi koji ih inače rade nisu pokrenuti:

- Zaključavanje sa `Super + Ctrl + L`, zatvaranje poklopca ili suspendiranje odjavljuje vas na zaslon za prijavu. Ništa se ne zaključava dok računalo miruje, ali na prijenosnom računalu zaslon se gasi nakon deset minuta bez tipkanja ili pomicanja pokazivača (samo skrolanje, klikanje ili dodirivanje ne računa se), a bilo koja tipka ponovno ga pali. Videozapisi i igre drže ga uključenim.
- Nema obavijesti.
- Wi-Fi i Bluetooth postavljaju se iz terminala: `nmtui` za Wi-Fi, a `omarchy bluetooth start` za uključivanje Bluetootha prije nego što upotrijebite `omarchy bluetooth`.
- Sve što bi inače iskočilo s upitom za lozinku umjesto toga treba `sudo` u terminalu.
- Teme se mijenjaju s `omarchy theme set`.

## Tipkovnica i zaslon

### Svi moji prečaci sa Super prestali su raditi

Na nekim prijenosnim računalima ASUS ROG i TUF, `Fn + Super` kombinacija je tipki koju je lako previdjeti, a prebacuje firmversko zaključavanje Windows tipke (namijenjeno igranju da slučajno ne izađete iz igre). Ništa na zaslonu ne govori vam da se to dogodilo. Dok je zaključavanje uključeno, Super uopće ništa ne emitira, pa svaki Omarchyjev prečac koji koristi Super jednostavno prestaje raditi i izgleda kao da se Hyprland pokvario.

Pritisnite `Fn + Super` jednom prije nego što počnete kopati po `~/.config/hypr/`, a ako to ne vrati Super, pritisnite ga ponovno da ne ostavite zaključavanje uključeno. To nije Fn-lock, koji mijenja samo što radi red F tipki.

### Neke su aplikacije prevelike ili premale na mom zaslonu

GTK i X11 aplikacije dijele jedno mjerilo na svim zaslonima. Kad je spojeno više zaslona, aplikacije na gušćem mogu izgledati male. Ako su aplikacije prevelike, provjerite postoji li premoštenje `GDK_SCALE` u `~/.config/hypr/monitors.lua`. Odaberite mjerilo za svoj zaslon na panelu zaslona (`Super + Ctrl + D`) i ponovno pokrenite zahvaćene aplikacije. Pogledajte [monitore](34-monitors.md#when-some-apps-come-out-oversized).

Za Spotify možete koristiti `Ctrl + Minus` da smanjite sučelje (i `Ctrl + Plus` da ga povećate).

## Hardver

### Radi li sav moj hardver?

Pokrenite `omarchy rollcall` u terminalu. Provjerava stvari koje obično nedostaju na novom ili neobičnom hardveru i za svaku kaže prolazi, ne prolazi ili preskače, s razlogom:

| Provjera | Prolazi kada |
| --- | --- |
| `wifi` | Wi-Fi adapter ima upravljački program i NetworkManager ga može koristiti |
| `bluetooth` | Bluetooth kontroler ima upravljački program i uključen je |
| `audio-output` | Zvučnici ili slušalice dosežu zvučni sustav |
| `audio-input` | Ugrađeni mikrofon također (prijenosna računala) |
| `panel` | Ugrađeni zaslon je spojen (prijenosna računala) |
| `backlight` | Svjetlina ugrađenog zaslona može se postaviti (prijenosna računala) |
| `touchpad` | Ugrađeni touchpad je otkriven (prijenosna računala) |
| `graphics` | Radnu površinu crta GPU, a ne CPU |
| `battery` | Napunjenost i zdravlje baterije mogu se pročitati |
| `services` | Nijedna usluga sustava nije zakazala |

Hardver koji vaše računalo nema preskače se, a tako i radio koji ste sami isključili. Hardver koji je tu bez ispravnog upravljačkog programa je neuspjeh.

Imenujte provjere da pokrenete samo neke, poput `omarchy rollcall wifi bluetooth`. Ništa ne mijenja i ne treba lozinku.

Izvještaj izostavlja sve osobno, poput naziva mreža, serijskih brojeva i vašeg korisničkog imena, pa ga možete izravno zalijepiti u [GitHub issue](https://github.com/omacom/omarchy/issues) ili u #omarchy-help na Discordu.

### Wi-Fi, Bluetooth, zvuk ili trackpad upravo su prestali raditi

Prije ponovnog pokretanja pokušajte ponovno pokrenuti samo problematični dio. _Update > Hardware_ u Omarchyjevu izborniku (`Super + Space`) ima Wi-Fi, Bluetooth, Audio i Trackpad, a ponovno učitavanje jednog od njih rješava većinu situacija tipa „radilo je prije pet minuta”: Bluetooth slušalice koje se neće ponovno spojiti, trackpad koji je umro nakon suspendiranja, zvuk koji je nestao kad ste isključili monitor.

### Moji vanjski zvučnici ne reproduciraju zvuk

Vjerojatno zato što nisu postavljeni kao primarni izlaz. Kliknite ikonu zvučnika na desnoj strani gornje trake i otvorit će se panel glasnoće na kojem možete odabrati izlazni uređaj (i podešavati glasnoću za svaku aplikaciju).

### Zvučnici mog prijenosnog računala zvuče krivo

Na nekim prijenosnim računalima Omarchy automatski primjenjuje ugađanje zvučnika koje ispravlja frekvencijski odziv ugrađenih zvučnika. `omarchy audio tuning status` govori vam je li neko aktivno na vašem računalu, a `omarchy audio tuning off` isključuje ga ako radije želite čuti zvučnike sirove.

### Suspendiranje ili hibernacija ne radi pouzdano

Ne spava sav hardver dobro. Suspendiranje možete sakriti s `omarchy toggle suspend`, a hibernaciju ukloniti s `omarchy hibernation remove`. Pogledajte [napajanje, spavanje i hibernaciju](37-system-sleep.md).

### Kamera na mom Intel Macu ne pojavljuje se

Njezin firmver preuzima se nakon što Mac bude na mreži. Pogledajte [FaceTime HD kameru](05-mac-support.md#the-facetime-hd-camera).

## Aplikacije

### 1Passwordovi upiti za autorizaciju za SSH agent ili CLI ne pojavljuju se

Dva su moguća razloga:

1. Hardversko ubrzanje je isključeno. Da bi se pojavio bogati upit za odobrenje, _Settings > Advanced > Use Hardware Acceleration_ mora biti uključeno u 1Passwordu. Da bi počelo raditi, potrebno je ponovno pokretanje.
2. Niste pokrenuli 1Password od pokretanja računala. Pokrenite ga i upiti će se pojaviti.

![Napredne postavke 1Passworda s označenim Use Hardware Acceleration](images/troubleshooting-1password.webp)
