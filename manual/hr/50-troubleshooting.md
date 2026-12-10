# Rješavanje problema

Ovo poglavlje je za slučajeve kad nešto ne radi. Pronađi svoj simptom u nastavku. Za pitanja „kako se radi...“ pogledaj [česta pitanja](51-faq.md).

Ako tvoj problem nije ovdje, pokreni `omarchy debug` u terminalu. Odaberi _Prenesi zapisnik_ i podijeli poveznicu u #omarchy-help na [Discordu](https://omarchy.org/discord). Ako si izvan mreže, odaberi _Spremi u trenutni direktorij_ i podijeli zapisnik kad se ponovno povežeš.

## Instalacija i pokretanje

### USB stick se neće pokrenuti

Isključi **Secure Boot** u postavkama UEFI-ja (zaslon za postavljanje firmvera, naziva se i BIOS) prije pokretanja sa sticka, ali ostavi **TPM 2.0** uključen. Instalacijski program ne može se pokrenuti dok je Secure Boot uključen. [Secure Boot ponovno postavljaš](49-security.md#secure-boot) nakon što je Omarchy instaliran. Pogledaj [Instalacija sustava Omarchy](02-getting-started.md).

### Ne mogu upisati lozinku diska pri pokretanju

Vjerojatno koristiš Bluetooth tipkovnicu. Lozinka diska pri pokretanju ne može se upisati s takve tipkovnice, baš kao što Bluetooth tipkovnicu ne možeš koristiti ni za ulazak u BIOS na PC-ju. Koristi tipkovnicu s kabelom ili s dongleom od 2.4GHz. Pogledaj [Instalacija sustava Omarchy](02-getting-started.md).

### Windows je nestao iz izbornika za pokretanje

Pokreni `omarchy boot backend` da vidiš koji bootloader imaš. Kod `systemd-boot` drži `Space` dok se računalo pokreće da se prikaže izbornik, a ako Windows nije na popisu, umjesto toga odaberi Windows Boot Manager iz vlastitog izbornika za pokretanje svog računala. Kod `limine` pokreni `limine-scan` da dodaš Windows. Pogledaj [dvostruko pokretanje](04-dual-boot-install.md#choosing-your-os-at-boot).

### Windows traži ključ za oporavak za BitLocker

To se događa kad se Windows s BitLockerom pokrene iz izbornika za pokretanje sustava Omarchy. Umjesto toga pokreni ga iz vlastitog izbornika za pokretanje svog računala. Pogledaj [dvostruko pokretanje](04-dual-boot-install.md#turning-bitlocker-back-on).

### Postavljanje Secure Boota ne uspijeva ili javlja pogrešku

Pogledaj [tablicu za rješavanje problema sa Secure Bootom](49-security.md#troubleshooting).

## Ažuriranja

### Ažuriranje je pokvarilo moj sustav

Vrati se na snimku napravljenu neposredno prije ažuriranja: pogledaj [snimke sustava](48-system-snapshots.md). Ako to ne riješi problem, pokreni `omarchy debug`, odaberi _Prenesi zapisnik_ i podijeli poveznicu u #omarchy-help na [Discordu](https://omarchy.org/discord). Kao posljednje rješenje, `omarchy reinstall` vraća svaki zadani paket i konfiguraciju te prepisuje tvoje vlastite promjene konfiguracije. Pogledaj [vraćanje na zadane postavke](44-dotfiles.md#resetting-to-the-defaults).

## Prijava

### Lozinka mi se odbija pri prijavi ili za sudo

Vjerojatno si je deset puta pogrešno upisao i ostao zaključan. Zaključavanje se samo uklanja nakon dvije minute.

Ako imaš drugi administratorski račun, pritisni `Ctrl + Alt + F2` da se na njega prijaviš na tekstnoj konzoli i pokreni `sudo faillock --reset --user <your-username>`. U suprotnom pričekaj da se zaključavanje ukloni prije nego što pokušaš ponovno.

### Lozinka se prihvaća, ali se vraćam na zaslon za prijavu

Pokvarena datoteka okruženja sesije može spriječiti pokretanje radne površine čak i kad je tvoja lozinka točna. To se posebno isplati provjeriti nakon uređivanja `~/.config/uwsm/env.d/`.

Pritisni `Ctrl + Alt + F2`, prijavi se svojim uobičajenim korisničkim imenom i lozinkom te pregledaj korisnički dnevnik trenutnog pokretanja:

```bash
journalctl --user -b -t uwsm_env-preloader --no-pager
```

Potraži pogrešku koja imenuje jednu od tvojih datoteka okruženja, poput `bad substitution`, neposredno prije poruke da oznaka izlaza env nije pronađena. Premjesti tu datoteku iz `env.d` prije nego što se ponovno pokušaš prijaviti. Na primjer, ako pogreška imenuje `99-custom`:

```bash
mkdir -p ~/.config/uwsm/disabled
mv -i ~/.config/uwsm/env.d/99-custom ~/.config/uwsm/disabled/
```

UWSM, upravitelj sesije koji pokreće radnu površinu, preskače datoteku sa sintaktičkom pogreškom, ali fatalna pogreška koja se pojavi tek dok se datoteka izvodi, poput `bad substitution`, i dalje može spriječiti pokretanje radne površine. Vraćanje na snimku sustava ne popravlja te datoteke jer se `/home` ne vraća.

Kad se budeš mogao prijaviti, popravi spremljenu kopiju prije nego što je vratiš. `sh -n` hvata sintaktičke pogreške bez izvođenja datoteke, ali ne može uhvatiti svaku pogrešku koja se dogodi kad se datoteka uvrsti. Drži ispravan terminal otvorenim dok testiraš promjene.

### Radna površina se ne pokreće ili računalo ima premalo memorije za nju

Tiny je Omarchy iz kojeg je uklonjeno sve osim upravitelja prozora. Dobivaš Hyprland sa svojim prečacima i pravim prozorima, malu statusnu traku s radnim prostorima, satom i baterijom te mali pokretač na `Super + Space` koji otvara aplikacije i ponovno pokreće ili gasi računalo. Gornja traka, paneli, obavijesti i animacije ostaju isključeni.

Treba ti u dvije situacije: kao način za povratak kad se puna radna površina ne pokreće ili za pokretanje računala s vrlo malo memorije (prijenosno računalo s 2 GB, Raspberry Pi) ili računala koje svu svoju memoriju treba dati jednom poslu, poput lokalnog modela.

Da uđeš za jedno pokretanje, kad je radna površina pokvarena:

1. Prikaži izbornik za pokretanje dok se računalo pokreće. Kod systemd-boot drži `Space`. Kod Limine pritisni bilo koju tipku čim se pojavi. (`omarchy boot backend` ti je rekao koji imaš, još dok je sve radilo; ako ne znaš, isprobaj oba.)
2. Kod systemd-boot odaberi _Tiny Omarchy_. Kod Limine pritisni `e` na stavci Omarchy i dodaj `omarchy.tiny` na kraj naredbenog retka kernela.
3. Prijavi se, otvori terminal i popravi što je pokvareno. Sljedeće pokretanje ponovno je puna radna površina.

Da ostaneš u Tinyju dok ne kažeš drugačije:

1. Otvori izbornik System (`Super + Escape`), drži `Ctrl` i _Reboot_ se pretvara u _Reboot into Tiny_. Ili pokreni `omarchy system tiny on`.
2. Za povratak pokreni `omarchy system tiny off`, što ponovno pokreće računalo u punu radnu površinu.

`omarchy system tiny status` ti govori u kojem si načinu i koji će biti pri sljedećem pokretanju.

Nekoliko stvari u Tinyju radi drugačije jer dijelovi koji ih inače obavljaju nisu pokrenuti:

- Zaključavanje pomoću `Super + Ctrl + L`, zatvaranje poklopca ili obustava odjavljuje te na zaslon za prijavu. Ništa se ne zaključava kad računalo miruje, ali na prijenosnom računalu zaslon se gasi nakon deset minuta bez tipkanja ili pomicanja pokazivača (samo pomicanje kotačićem, klikanje ili dodirivanje ne računa se), a bilo koja tipka ponovno ga uključuje. Videozapisi i igre drže ga uključenim.
- Nema obavijesti.
- Wi-Fi i Bluetooth postavljaju se iz terminala: `nmtui` za Wi-Fi i `omarchy bluetooth start` za uključivanje Bluetootha prije nego što upotrijebiš `omarchy bluetooth`.
- Sve što bi inače prikazalo upit za lozinku umjesto toga treba `sudo` u terminalu.
- Teme se mijenjaju pomoću `omarchy theme set`.

## Tipkovnica i zaslon

### Svi moji prečaci sa Super prestali su raditi

Na nekim prijenosnim računalima ASUS ROG i TUF, `Fn + Super` je akord koji se lako previdi, a koji uključuje i isključuje firmversko zaključavanje Windows tipke (namijenjeno igranju, da slučajno ne izađeš iz igre). Ništa na zaslonu ne govori ti da se to dogodilo. Dok je zaključavanje uključeno, Super uopće ništa ne emitira, pa svaki prečac sustava Omarchy koji koristi Super jednostavno prestaje raditi i izgleda kao da se Hyprland pokvario.

Pritisni `Fn + Super` jednom prije nego što počneš kopati po `~/.config/hypr/`, a ako to ne vrati Super, pritisni ga ponovno da zaključavanje ne ostaviš uključeno. To nije Fn-lock, koji mijenja samo ono što radi red tipki F.

### Neke su aplikacije ogromne na mom zaslonu

GTK i X11 aplikacije u početku se crtaju za zaslon od 2x. Ako si na zaslonu od 1x, odaberi 1x za njega na panelu zaslona (`Super + Ctrl + D`), zatim ponovno pokreni svaku aplikaciju koja je prevelika. Pogledaj [monitori](34-monitors.md#when-some-apps-come-out-oversized).

Za Spotify možeš koristiti `Ctrl + Minus` za smanjivanje korisničkog sučelja (i `Ctrl + Plus` za povećavanje).

## Hardver

### Radi li sav moj hardver?

Pokreni `omarchy rollcall` u terminalu. Provjerava stvari koje obično nedostaju na novom ili neobičnom hardveru i za svaku kaže prolazi, ne prolazi ili se preskače, s razlogom:

| Provjera | Prolazi kad |
| --- | --- |
| `wifi` | Wi-Fi adapter ima upravljački program i NetworkManager ga može koristiti |
| `bluetooth` | Bluetooth kontroler ima upravljački program i uključen je |
| `audio-output` | Zvučnici ili slušalice dopiru do zvučnog sustava |
| `audio-input` | Ugrađeni mikrofon također (prijenosna računala) |
| `panel` | Ugrađeni zaslon je povezan (prijenosna računala) |
| `backlight` | Svjetlina ugrađenog zaslona može se postaviti (prijenosna računala) |
| `touchpad` | Ugrađeni touchpad je otkriven (prijenosna računala) |
| `graphics` | Radnu površinu crta GPU, a ne CPU |
| `battery` | Napunjenost i zdravlje baterije mogu se pročitati |
| `services` | Nijedna usluga sustava nije zakazala |

Hardver koji tvoje računalo nema preskače se, a preskače se i radio koji si sam isključio. Hardver koji je tu bez ispravnog upravljačkog programa je neuspjeh.

Imenuj provjere da pokreneš samo neke, poput `omarchy rollcall wifi bluetooth`. Ne mijenja ništa i ne treba lozinku.

Izvješće izostavlja sve osobno, poput naziva mreža, serijskih brojeva i tvog korisničkog imena, pa ga možeš zalijepiti ravno u [prijavu problema na GitHubu](https://github.com/omacom/omarchy/issues) ili u #omarchy-help na Discordu.

### Wi-Fi, Bluetooth, zvuk ili trackpad upravo su prestali raditi

Prije ponovnog pokretanja pokušaj samostalno ponovno pokrenuti problematični dio. _Update > Hardware_ u izborniku Omarchy (`Super + Space`) ima Wi-Fi, Bluetooth, Audio i Trackpad, a ponovno učitavanje jednog od njih rješava većinu situacija „radilo je prije pet minuta“: Bluetooth slušalice koje se neće ponovno povezati, trackpad koji je prestao raditi nakon obustave, zvuk koji je nestao kad si isključio monitor.

### Moji vanjski zvučnici ne reproduciraju zvuk

Vjerojatno zato što nisu postavljeni kao primarni izlaz. Klikni ikonu zvučnika na desnoj strani gornje trake i otvorit će se panel glasnoće na kojem možeš odabrati izlazni uređaj (i miješati glasnoće po aplikacijama).

### Zvučnici mog prijenosnog računala zvuče čudno

Na nekim prijenosnim računalima Omarchy automatski primjenjuje ugađanje zvučnika koje ispravlja frekvencijski odziv ugrađenih zvučnika. `omarchy audio tuning status` ti govori je li jedno aktivno na tvom računalu, a `omarchy audio tuning off` ga isključuje ako radije slušaš zvučnike sirove.

### Obustava ili hibernacija ne radi pouzdano

Ne spava sav hardver dobro. Obustavu možeš sakriti pomoću `omarchy toggle suspend`, a hibernaciju ukloniti pomoću `omarchy hibernation remove`. Pogledaj [napajanje, spavanje i hibernacija](37-system-sleep.md).

### Kamera na mom Intel Macu se ne pojavljuje

Njezin firmver preuzima se nakon što Mac bude na mreži. Pogledaj [FaceTime HD kamera](05-mac-support.md#the-facetime-hd-camera).

## Aplikacije

### Upiti za autorizaciju 1Passworda za SSH agenta ili CLI se ne pojavljuju

Dva su moguća razloga:

1. Hardversko ubrzanje je isključeno. Da se pojavi bogati upit za odobrenje, u 1Passwordu mora biti uključeno _Settings > Advanced > Use Hardware Acceleration_. Da počne raditi, potrebno je ponovno pokretanje.
2. Nisi pokrenuo 1Password od pokretanja računala. Pokreni ga i upiti će se pojaviti.

![Napredne postavke 1Passworda s označenom opcijom Use Hardware Acceleration](images/troubleshooting-1password.webp)
