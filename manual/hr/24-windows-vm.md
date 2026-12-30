# Windows VM

Kada postoji Windows program koji vam apsolutno treba, poput Microsoft Officea, možete pokrenuti Windows 11 u virtualnom stroju (VM) izravno na svojoj Omarchy radnoj površini. Namijenjen je običnim aplikacijama: nema GPU passthrough, pa nije prikladan za igranje ni uređivanje videa. Dostupan je na x86_64 i aarch64 strojevima (instalira Windows 11 on Arm na aarch64, uključujući Apple Silicon Macove na kojima radi Omarchy).

## Instalacija

Prije nego što počnete, provjerite dvije stvari:

- **Virtualizacija.** Vašem stroju treba KVM, virtualizacija ugrađena u Linux, koju podržava većina strojeva. Na x86_64 ponekad je isključena u BIOS-u; na aarch64 Linux se mora pokrenuti s pristupom načinu rada hypervisor (EL2). Instalacijski program reći će vam ako KVM nije dostupan.
- **Prostor na disku.** Trebate onoliko koliko date Windowsu, plus oko 10GB za samu sliku.

Zatim:

1. Odaberite _Install > Windows_ iz izbornika Omarchy (`Super + Space`).
2. Odgovorite koliko RAM-a, koliko CPU jezgri i koliko diska želite predati (64GB ili više razuman je minimum).
3. Odaberite korisničko ime i lozinku za Windows. Ostavite ih prazna i dobit ćete `docker` / `admin`.
4. Pričekajte preuzimanje. 10-15 minuta je normalno, a napredak možete pratiti u pregledniku na `http://127.0.0.1:8006`. Preglednik traži isto korisničko ime i lozinku prije otvaranja konzole.

![Windows radna površina s otvorenim Outlookom, pokrenuta u prozoru na Omarchyju](images/windows-vm.webp)

## Korištenje

Nakon što se instalira, pokrenite _Windows_ iz izbornika Omarchy (`Super + Space`). Time se VM pokreće ako već ne radi i povezuje vas s njim preko cijelog zaslona putem RDP-a, Windowsovog vlastitog protokola za udaljenu radnu površinu. Dajte mu 15-30 sekundi pri hladnom pokretanju.

Sesija prenosi zvuk, vaš mikrofon i zajednički međuspremnik, pa kopiranje teksta između Linuxa i Windowsa jednostavno radi. Razlučivost prati vaš prozor, a Omarchy prosljeđuje skaliranje vašeg zaslona, pa nije mutna zbrka na HiDPI zaslonu.

Kada zatvorite prozor, VM se automatski gasi. Ako ga radije želite ostaviti da radi, recimo da vam nešto u njemu radi, pokrenite ga umjesto toga s `omarchy windows vm launch --keep-alive`.

Ostale kontrole nalaze se na istoj naredbi:

```bash
omarchy windows vm status    # is it running?
omarchy windows vm stop      # shut it down
omarchy windows vm launch    # start and connect
```

## Dijeljenje datoteka

Direktorij `~/Windows` u vašem početnom direktoriju automatski se dijeli s VM-om. Stavite datoteke tamo ako želite da budu dostupne Windowsu. Vlastiti virtualni disk VM-a nalazi se u `~/.windows`.

Windows ne može dosegnuti ništa drugo na vašem datotečnom sustavu, pa ste sigurni od bilo čega gadnog na strani Windowsa. Ništa na vašoj mreži također ne može dosegnuti Windows: njegovi portovi odgovaraju samo na localhost, a web konzola na portu 8006 traži korisničko ime i lozinku za Windows, pa drugi lokalni račun ne može upravljati VM-om.

Obje mape mogu biti symlinkovi na direktorije koji su u vašem vlasništvu, što je zgodno kada virtualni disk želite na većem disku. Instalacijski program mjeri slobodan prostor na datotečnom sustavu koji zapravo sadrži `~/.windows`. Držite ih kao dva odvojena direktorija i nemojte stavljati jedan unutar drugoga: uklanjanje prazni direktorij diska i zadržava dijeljeni, a Omarchy odbija ukloniti bilo što ako ne može razlikovati ta dva.

## Licenciranje

Instalirana verzija je Windows 11 Pro, neaktivirana. Trebat će vam vlastiti licencni ključ za korištenje ograničenih značajki.

Ako je ovo računalo isporučeno s Windowsom, OEM ključ i dalje je u firmwareu čak i nakon instalacije Omarchyja. Ispišite ga s `omarchy windows key`. Taj je ključ vezan uz ovaj stroj. Aktivirat će Windows ponovno instaliran na ovom hardveru, ali obično neće aktivirati VM.

## Promjena ili uklanjanje

Za kasniju promjenu dodjele resursa pokrenite `omarchy windows vm install` u terminalu, što ponovno zapisuje konfiguraciju VM-a na temelju vaših odgovora.

Docker Compose datoteka VM-a nalazi se na `/var/lib/omarchy/windows/docker-compose.yml` i u vlasništvu je korisnika root, pa je proces koji radi kao vi ne može ponovno zapisati. Ako je trebate ručno urediti (na primjer za montiranje USB uređaja), uredite je sa `sudo` i pogledajte sve opcije na [projektu Dockur Windows](https://github.com/dockur/windows).

Da biste se riješili svega, upotrijebite _Remove > Windows_ iz izbornika Omarchy. Time se briše disk VM-a u `~/.windows` i sve instalirano unutar Windowsa, pa prvo kopirajte iz VM-a sve što vam treba. Vaša dijeljena mapa `~/Windows` ostaje netaknuta.
