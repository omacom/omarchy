# Rješavanje problema

Ovo poglavlje je za slučaj kad nešto ne radi. Dolje pronađi svoj simptom. Za pitanja tipa „kako da...“ pogledaj [česta pitanja](51-faq.md).

Ako tvog problema ovdje nema, pokreni `omarchy debug` u terminalu. Odaberi _Upload log_ i podijeli poveznicu u #omarchy-help na [Discord](https://omarchy.org/discord). Ako si izvan mreže, odaberi _Save in current directory_ i podijeli zapisnik kad se vratiš na mrežu.

## Instalacija i pokretanje

### USB stik se ne pokreće

Isključi **Secure Boot** u postavkama UEFI-ja (zaslon za postavljanje firmvera, koji se naziva i BIOS) prije pokretanja stika, ali ostavi **TPM 2.0** uključen. Instalacijski program se ne može pokrenuti dok je Secure Boot uključen. Secure Boot ćeš [ponovno postaviti Secure Boot](49-security.md#secure-boot) nakon što Omarchy bude instaliran. Pogledaj [Instalacija Omarchyja](02-getting-started.md).

### Ne mogu upisati lozinku diska pri pokretanju

Vjerojatno si na Bluetooth tipkovnici. Lozinka diska pri pokretanju se ne može upisati s takve tipkovnice, baš kao što Bluetooth tipkovnicu ne možeš koristiti ni za ulazak u BIOS na PC-ju. Koristi tipkovnicu s kabelom ili s dongleom od 2.4GHz. Pogledaj [Instalacija Omarchyja](02-getting-started.md).

### Windows je nestao iz izbornika za pokretanje

Pokreni `omarchy boot backend` da vidiš koji bootloader imaš. Kod `systemd-boot` drži `Space` dok se računalo pokreće da se prikaže izbornik, a ako Windows nije na popisu, umjesto toga odaberi Windows Boot Manager iz vlastitog izbornika za pokretanje svog računala. Kod `limine` pokreni `limine-scan` da dodaš Windows. Pogledaj [dvostruko pokretanje](04-dual-boot-install.md#choosing-your-os-at-boot).

### Windows traži ključ za oporavak za BitLocker

To se događa kad se Windows s BitLockerom pokrene iz izbornika za pokretanje Omarchyja. Umjesto toga ga pokreni iz vlastitog izbornika za pokretanje svog računala. Pogledaj [dvostruko pokretanje](04-dual-boot-install.md#turning-bitlocker-back-on).

### Postavljanje Secure Boota ne uspijeva ili javlja pogrešku

Pogledaj [tablicu za rješavanje problema sa Secure Bootom](49-security.md#troubleshooting).

## Ažuriranja

### Ažuriranje mi je pokvarilo sustav

Vrati se na snimku napravljenu neposredno prije ažuriranja: pogledaj [snimke sustava](48-system-snapshots.md). Ako to ne riješi problem, pokreni `omarchy debug`, odaberi _Upload log_ i podijeli poveznicu u #omarchy-help na [Discord](https://omarchy.org/discord). U krajnjem slučaju, `omarchy reinstall` vraća svaki zadani paket i konfiguraciju i prepisuje tvoje vlastite izmjene konfiguracije. Pogledaj [vraćanje na zadane postavke](44-dotfiles.md#resetting-to-the-defaults).

## Prijava

### Moja se lozinka odbija pri prijavi ili kod sudo

Vjerojatno si je deset puta krivo upisao i ostao zaključan van. Zaključavanje se samo uklanja nakon dvije minute.

Ako imaš drugi administratorski račun, pritisni `Ctrl + Alt + F2` da se na njega prijaviš na tekstualnoj konzoli i pokreni `sudo faillock --reset --user <your-username>`. U suprotnom pričekaj da se zaključavanje ukloni prije nego što pokušaš ponovno.

### Lozinka mi je prihvaćena, ali se vraćam na zaslon za prijavu

Pokvarena datoteka okruženja sesije može spriječiti pokretanje radne površine čak i kad ti je lozinka točna. To je osobito vrijedno provjeriti nakon uređivanja `~/.config/uwsm/env.d/`.

Pritisni `Ctrl + Alt + F2`, prijavi se svojim uobičajenim korisničkim imenom i lozinkom i provjeri korisnički zapisnik trenutnog pokretanja:

```bash
journalctl -b -t omarchy-session --no-pager
journalctl --user -b -u omarchy-hyprland.service --no-pager
```

Potraži pogrešku koja imenuje jednu od tvojih datoteka okruženja i premjesti tu datoteku iz `env.d` prije nego što se ponovno pokušaš prijaviti. Na primjer, ako pogreška imenuje `99-custom`:

```bash
mkdir -p ~/.config/uwsm/disabled
mv -i ~/.config/uwsm/env.d/99-custom ~/.config/uwsm/disabled/
```

Kobna pogreška dok se izvršava datoteka za nadjačavanje može spriječiti pokretanje radne površine. Vraćanje na snimku sustava ostavlja ove datoteke u `/home` kakve jesu.

Kad se budeš mogao prijaviti, popravi spremljenu kopiju prije nego što je vratiš natrag. `bash -n` hvata sintaktičke pogreške bez izvršavanja datoteke. Dok testiraš izmjene, drži otvoren terminal koji radi.

### Radna površina se ne pokreće ili računalo ima premalo memorije za nju

Tiny je Omarchy kojem je oduzeto sve osim upravitelja prozora. Dobivaš Hyprland sa svojim prečacima i pravim prozorima, malu statusnu traku s radnim prostorima, satom i baterijom te mali pokretač na `Super + Space` koji otvara aplikacije i ponovno pokreće ili gasi računalo. Gornja traka, paneli, obavijesti i animacije ostaju isključeni.

Htjet ćeš ga u dva slučaja: kao način da se vratiš unutra kad se puna radna površina ne želi podići ili da pokreneš računalo s vrlo malo memorije (prijenosno računalo od 2 GB, Raspberry Pi) ili ono koje svu svoju memoriju treba dati jednom poslu, poput lokalnog modela.

Da uđeš za jedno pokretanje, kad radna površina ne radi:

1. Otvori izbornik za pokretanje dok se računalo pokreće. Na systemd-boot drži `Space`. Na Limine pritisni bilo koju tipku čim se pojavi. (`omarchy boot backend` ti je rekao koji imaš, još dok je sve radilo; ako ne znaš, isprobaj oba.)
2. Na systemd-boot odaberi _Tiny Omarchy_. Na Limine pritisni `e` na stavci Omarchy i dodaj `omarchy.tiny` na kraj naredbenog retka kernela.
3. Prijavi se, otvori terminal i popravi što ne radi. Sljedeće pokretanje opet je puna radna površina.

Da ostaneš u Tinyju dok ti ne kažeš drugačije:

1. Otvori izbornik System (`Super + Escape`), drži `Ctrl` i _Reboot_ se pretvara u _Reboot into Tiny_. Ili pokreni `omarchy system tiny on`.
2. Da se vratiš, pokreni `omarchy system tiny off`, što se ponovno pokreće u punu radnu površinu.

`omarchy system tiny status` ti govori u kojem si i koji će biti sljedeće pokretanje.

Nekoliko stvari u Tinyju radi drugačije, jer dijelovi koji ih inače rade nisu pokrenuti:

- Zaključavanje pomoću `Super + Ctrl + L`, zatvaranje poklopca ili obustava odjavljuje te na zaslon za prijavu. Kad računalo miruje, ništa se ne zaključava, ali na prijenosnom računalu zaslon se gasi nakon deset minuta bez tipkanja ili pomicanja pokazivača (samo skrolanje, klikanje ili dodirivanje ne broji se), a bilo koja tipka ga ponovno pali. Videozapisi i igre ga drže upaljenim.
- Nema obavijesti.
- Wi-Fi i Bluetooth postavljaju se iz terminala: `nmtui` za Wi-Fi i `omarchy bluetooth start` da uključiš Bluetooth prije nego što koristiš `omarchy bluetooth`.
- Sve što bi inače iskočilo s upitom za lozinku umjesto toga treba `sudo` u terminalu.
- Teme se mijenjaju pomoću `omarchy theme set`.

## Tipkovnica i zaslon

### Svi moji prečaci sa Super prestali su raditi

Na nekim prijenosnim računalima ASUS ROG i TUF, `Fn + Super` je akord koji se lako previdi i koji uključuje i isključuje zaključavanje Windows tipke u firmveru (namijenjeno igranju, da slučajno ne izađeš iz igre). Ništa na zaslonu ti ne govori da se to dogodilo. Dok je zaključavanje uključeno, Super uopće ništa ne šalje, pa svaki prečac Omarchyja koji koristi Super jednostavno prestane raditi i izgleda kao da se Hyprland pokvario.

Pritisni `Fn + Super` jednom prije nego što počneš kopati po `~/.config/hypr/`, a ako to ne vrati Super, pritisni ga ponovno da zaključavanje ne ostaviš uključeno. To nije Fn-lock, koji mijenja samo ono što radi red F-tipki.

### Neke su aplikacije ogromne na mom zaslonu

GTK i X11 aplikacije u početku se crtaju za zaslon od 2x. Ako si na zaslonu od 1x, odaberi 1x za njega u panelu zaslona (`Super + Ctrl + D`), zatim ponovno pokreni svaku aplikaciju koja je prevelika. Pogledaj [monitori](34-monitors.md#when-some-apps-come-out-oversized).

Za Spotify možeš koristiti `Ctrl + Minus` da smanjiš sučelje (i `Ctrl + Plus` da ga povećaš).

## Hardver

### Radi li sav moj hardver?

Pokreni `omarchy rollcall` u terminalu. Provjerava stvari koje obično nedostaju na novom ili neobičnom hardveru i za svaku kaže prolazi, ne prolazi ili preskače, s razlogom:

| Provjera | Prolazi kad |
| --- | --- |
| `wifi` | Wi-Fi adapter ima upravljački program i NetworkManager ga može koristiti |
| `bluetooth` | Bluetooth kontroler ima upravljački program i uključen je |
| `audio-output` | Zvučnici ili slušalice dopiru do zvučnog sustava |
| `audio-input` | Ugrađeni mikrofon također dopire (prijenosna računala) |
| `panel` | Ugrađeni zaslon je spojen (prijenosna računala) |
| `backlight` | Svjetlina ugrađenog zaslona može se postaviti (prijenosna računala) |
| `touchpad` | Ugrađeni touchpad je otkriven (prijenosna računala) |
| `graphics` | Radnu površinu crta GPU, a ne CPU |
| `battery` | Napunjenost i zdravlje baterije mogu se pročitati |
| `services` | Nijedna usluga sustava nije zakazala |

Hardver koji tvoje računalo nema preskače se, a tako i radio koji si sam isključio. Hardver koji je tu, ali bez upravljačkog programa koji radi, je neuspjeh.

Imenuj provjere da pokreneš samo neke, poput `omarchy rollcall wifi bluetooth`. Ništa ne mijenja i ne treba lozinku.

Izvješće izostavlja sve osobno, poput naziva mreža, serijskih brojeva i tvog korisničkog imena, pa ga možeš zalijepiti izravno u [issue na GitHubu](https://github.com/omacom/omarchy/issues) ili u #omarchy-help na Discord.

### Wi-Fi, Bluetooth, zvuk ili trackpad upravo su prestali raditi

Prije nego što ponovno pokreneš računalo, pokušaj samostalno ponovno pokrenuti problematični dio. _Update > Hardware_ u izborniku Omarchyja (`Super + Space`) ima Wi-Fi, Bluetooth, Audio i Trackpad, a ponovno učitavanje jednog od njih rješava većinu situacija tipa „radilo je prije pet minuta“: Bluetooth slušalice koje se neće ponovno spojiti, trackpad koji je prestao raditi nakon obustave, zvuk koji je nestao kad si isključio monitor.

### Moji vanjski zvučnici ne reproduciraju zvuk

Vjerojatno zato što nisu postavljeni kao primarni izlaz. Klikni ikonu zvučnika na desnoj strani gornje trake i otvorit će se panel glasnoće u kojem možeš odabrati izlazni uređaj (i miješati glasnoću za svaku aplikaciju također).

### Zvučnici mog prijenosnog računala zvuče čudno

Na nekim prijenosnim računalima Omarchy automatski primjenjuje ugađanje zvučnika koje ispravlja frekvencijski odziv ugrađenih zvučnika. `omarchy audio tuning status` ti govori je li jedno aktivno na tvom računalu, a `omarchy audio tuning off` ga isključuje ako radije slušaš zvučnike sirove.

### Obustava ili hibernacija ne radi pouzdano

Ne spava sav hardver dobro. Obustavu možeš sakriti pomoću `omarchy toggle suspend`, a hibernaciju ukloniti pomoću `omarchy hibernation remove`. Pogledaj [napajanje, spavanje i hibernacija](37-system-sleep.md).

### Kamera na mom Intel Macu se ne pojavljuje

Njezin firmver preuzima se nakon što Mac bude na mreži. Pogledaj [kameru FaceTime HD](05-mac-support.md#the-facetime-hd-camera).

## Aplikacije

### Upiti za autorizaciju 1Passworda za SSH agent ili CLI ne pojavljuju se

Dva su moguća razloga:

1. Hardversko ubrzanje je isključeno. Da bi se pojavio bogati upit za odobrenje, _Settings > Advanced > Use Hardware Acceleration_ mora biti uključen u 1Passwordu. Da bi to počelo raditi, potrebno je ponovno pokretanje.
2. Nisi pokrenuo 1Password od pokretanja računala. Pokreni ga i upiti će se pojaviti.

![Napredne postavke 1Passworda s označenom opcijom Use Hardware Acceleration](images/troubleshooting-1password.webp)
