# Windows VM

Kada postoji Windows program koji vam apsolutno mora biti dostupan, poput Microsoft Officea, možete pokrenuti Windows 11 u virtualnom stroju (VM) izravno na svojoj Omarchy radnoj površini. Namijenjen je običnim aplikacijama: nema GPU passthrougha, pa nije prikladan za igranje ni uređivanje videa. Dostupan je samo na x86_64 strojevima.

## Instalacija

Prije nego što počnete, provjerite dvije stvari:

- **Virtualizacija.** Vašem stroju treba KVM, virtualizacija ugrađena u Linux, koju podržava većina strojeva. Ponekad je isključena u BIOS-u, a instalacijski program reći će vam ako je to slučaj.
- **Prostor na disku.** Treba vam onoliko koliko date Windowsu, plus oko 10GB za samu sliku.

Zatim:

1. Odaberite _Install > Windows_ iz Omarchy izbornika (`Super + Space`).
2. Odgovorite koliko RAM-a, koliko CPU jezgri i koliko diska želite predati (64GB ili više razumna je donja granica).
3. Odaberite Windows korisničko ime i lozinku. Ostavite ih praznima i dobit ćete `docker` / `admin`.
4. Pričekajte preuzimanje. 10-15 minuta je normalno, a napredak možete pratiti u pregledniku na `http://127.0.0.1:8006`. Preglednik traži isto korisničko ime i lozinku prije otvaranja konzole.

![Windows radna površina s otvorenim Outlookom, pokrenuta u prozoru na Omarchyju](images/windows-vm.webp)

## Korištenje

Nakon što je instaliran, pokrenite _Windows_ iz Omarchy izbornika (`Super + Space`). To pokreće VM ako već ne radi i povezuje vas s njim preko cijelog zaslona putem RDP-a, Windowsova vlastitog protokola za udaljenu radnu površinu. Dajte mu 15-30 sekundi pri hladnom pokretanju.

Sesija prenosi zvuk, vaš mikrofon i zajednički međuspremnik, pa kopiranje teksta između Linuxa i Windowsa jednostavno radi. Razlučivost prati vaš prozor, a Omarchy prosljeđuje skaliranje vašeg zaslona, pa to nije mutna zbrka na HiDPI zaslonu.

Kada zatvorite prozor, VM se automatski gasi. Ako ga radije želite ostaviti da radi, recimo da vam nešto u njemu radi u pozadini, pokrenite ga umjesto toga s `omarchy windows vm launch --keep-alive`.

Ostale kontrole nalaze se na istoj naredbi:

```bash
omarchy windows vm status    # is it running?
omarchy windows vm stop      # shut it down
omarchy windows vm launch    # start and connect
```

## Dijeljenje datoteka

Direktorij `~/Windows` u vašem početnom direktoriju automatski se dijeli s VM-om. Stavite datoteke tamo ako želite da budu dostupne Windowsu. Vlastiti virtualni disk VM-a nalazi se u `~/.windows`.

Windows ne može dosegnuti ništa drugo na vašem datotečnom sustavu, pa ste sigurni od bilo čega gadnog na Windows strani. Ništa na vašoj mreži također ne može dosegnuti Windows: njegovi portovi odgovaraju samo na localhostu, a web konzola na portu 8006 traži Windows korisničko ime i lozinku, pa drugi lokalni račun ne može upravljati VM-om.

Obje mape mogu biti simboličke poveznice na direktorije u vašem vlasništvu, što je zgodno kada virtualni disk želite na većem pogonu. Instalacijski program mjeri slobodan prostor na datotečnom sustavu koji zapravo drži `~/.windows`. Držite ih kao dva odvojena direktorija i nemojte stavljati jedan unutar drugoga: uklanjanje prazni direktorij diska i čuva dijeljeni, a Omarchy odbija ukloniti bilo što ako ih ne može razlikovati.

## Licenciranje

Instalirana verzija je Windows 11 Pro, neaktivirana. Trebat će vam vlastiti licencni ključ za korištenje ograničenih značajki.

Ako je ovo računalo isporučeno s Windowsom, OEM ključ i dalje je u firmveru čak i nakon instalacije Omarchyja. Ispišite ga s `omarchy windows key`. Taj ključ vezan je uz ovaj stroj. Aktivirat će Windows ponovno instaliran na ovom hardveru, ali obično neće aktivirati VM.

## Mijenjanje ili uklanjanje

Za kasniju promjenu dodjele resursa pokrenite `omarchy windows vm install` u terminalu, što ponovno zapisuje konfiguraciju VM-a na temelju vaših odgovora.

Docker Compose datoteka VM-a nalazi se na `/var/lib/omarchy/windows/docker-compose.yml` i u vlasništvu je roota, pa je proces koji radi kao vi ne može ponovno zapisati. Ako je morate ručno urediti (na primjer za montiranje USB uređaja), uredite je sa `sudo` i pogledajte sve opcije na [projektu Dockur Windows](https://github.com/dockur/windows).

Da biste se riješili svega, upotrijebite _Remove > Windows_ iz Omarchy izbornika. Time se briše disk VM-a u `~/.windows` i sve instalirano unutar Windowsa, pa prvo kopirajte sve što vam treba iz VM-a. Vaša dijeljena mapa `~/Windows` ostaje netaknuta.
