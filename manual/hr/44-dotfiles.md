# Konfiguracijske datoteke (Dotfiles)

Gotovo sve u sustavu Omarchy postavljeno je u običnim tekstualnim datotekama, a promjena vaše postavke znači uređivanje jedne od njih. Na Linuxu se nazivaju dotfiles jer se nalaze u skrivenim mapama čija imena počinju točkom. Postoje dva mjesta koja treba znati:

- `~/.config` sadržava vaše datoteke, za vaše izmjene. Ažuriranja ih ostavljaju na miru, osim u rijetkim prilikama kada ažuriranje mora vratiti konfiguraciju na izvornu, a tada se vaša verzija čuva pokraj nje kao datoteka `.bak.<timestamp>`.
- `/usr/share/omarchy` sadržava zadane postavke samog sustava Omarchy. Nemojte ih uređivati: pripadaju paketu Omarchy, pa će vaše izmjene jednostavno biti prepisane pri sljedećem ažuriranju. Da biste promijenili zadanu vrijednost, umjesto toga nadjačajte njezinu vrijednost u `~/.config`.

Najlakši ulaz je izbornik Omarchy (`Super + Space`): _Setup > Keyboard > Keybindings_, _Setup > Input_ i _Setup > Config > [file]_ otvaraju ključne konfiguracije u vašem uređivaču (Plain na novim instalacijama, Neovim na računalima instaliranim prije verzije 4.6; promijenite ga pod _Setup > Defaults > Editor_). Kada datoteku uređujete na ovaj način, sve što treba ponovno pokrenuti ponovno se pokreće za vas kada zatvorite uređivač.

### Ključne datoteke

| Datoteka                  | Svrha              |
| ----------------------- | --------------------- |
| `~/.config/hypr/hyprland.lua` | Glavna konfiguracija sustava Hyprland. Učitava zadane postavke sustava Omarchy plus vaše datoteke za nadjačavanje u nastavku. [Saznajte više o konfiguracijama sustava Hyprland](https://wiki.hypr.land/Configuring/).  |
| `~/.config/hypr/bindings.lua` | Vaši vlastiti tipkovni prečaci i nadjačavanja zadanih. |
| `~/.config/hypr/monitors.lua` | Postavke monitora koje ploča za monitor ne pokriva, poput rotacije, dodatnih načina rada ili držanja monitora isključenim. |
| `~/.config/hypr/input.lua` | Upravlja rasporedom tipkovnice, postavkama miša i dodirne pločice. |
| `~/.config/hypr/looknfeel.lua` | Upravlja razmacima, obrubima, animacijama i ostatkom izgleda. |
| `~/.config/hypr/autostart.lua` | Upravlja dodatnim procesima pokrenutim sa sesijom. |
| `~/.config/omarchy/shell.json` | Upravlja ljuskom Omarchy: položajem trake, rasporedom i widgetima, plus vremenima čuvara zaslona, zaključavanja i mirovanja. |
| `~/.config/foot/foot.ini` | Upravlja vašim terminalom (foot je zadani). |
| `~/.XCompose` | Definira vaše emojije za brzi pristup i automatsko dovršavanje imena/e-pošte. Svakako pokrenite `omarchy restart xcompose` nakon unošenja izmjena. |

Ako na kraju unesete mnogo izmjena da biste prilagodili vlastitu postavku, dobra je ideja sigurnosno kopirati sve te dotfiles. [Stow je odličan način za to](https://www.youtube.com/watch?v=NoFiYOqnC4o).

### Vraćanje na zadane postavke

Ako napravite nered u svojoj konfiguraciji, postoje tri razine poništavanja, od blage do drastične:

| Što | Kako | Što radi |
| --- | --- | --- |
| Jedna konfiguracija | _Update > Config_ u izborniku Omarchy | Vraća konfiguraciju koju odaberete na zadanu vrijednost sustava Omarchy |
| Sve konfiguracije | `omarchy reinstall configs` | Vraća svaku konfiguraciju na zadanu vrijednost |
| Konfiguracije i paketi | `omarchy reinstall` | Ponovno instalira sve zadane pakete sustava Omarchy, postavlja vas na stabilni kanal (edge na Apple Silicon), vraća na stariju verziju sve pakete koji su previše novi i vraća sve konfiguracijske datoteke na zadano |

Sva tri načina prepisuju vaše vlastite izmjene konfiguracija koje vraćaju, pa prvo kopirajte sve što želite zadržati.

Ako je problem nastao zbog ažuriranja, a ne zbog vaših vlastitih izmjena, umjesto toga [vratite se na snimku](48-system-snapshots.md).

### Promjena tipkovnog prečaca

Možete promijeniti gotovo svaku zadanu vrijednost iz `~/.config`, poput zadanih tipkovnih prečaca. Uredite `~/.config/hypr/bindings.lua` da biste, recimo, zamijenili [Obsidian](https://obsidian.md/) s [Joplin](https://joplinapp.org/) (instalirajte pomoću `omarchy pkg add joplin-bin`):

```lua
o.rebind("SUPER + SHIFT + O", "Joplin", "joplin-desktop")
```

`o.rebind` uklanja postojeću poveznicu prije dodavanja njezine zamjene. Prima iste argumente kao `o.bind`, uključujući pomoćne funkcije za pokretanje i opcije povezivanja. Upotrijebite `o.bind` za dodavanje poveznice ili `hl.unbind` za uklanjanje poveznice bez zamjene.

### Pokretanje vlastitih aplikacija sa sesijom

Ako želite da se nešto pokreće svaki put kada se prijavite, poput demona za sinkronizaciju, aplikacije za razgovor ili vlastite skripte, stavite to u `~/.config/hypr/autostart.lua`:

```lua
o.launch_on_start("my-service")
```

Time se naredba pokreće kao dio sesije, pa se ispravno čisti kada se ponovno odjavite.

### Dodavanje vlastitih izvoza ljuske, funkcija i aliasa

Omarchy dolazi s hrpom ergonomskih aliasa i korisnih funkcija, ali vrlo je uobičajeno htjeti dodati vlastite. Dodajte aliase, funkcije i izvoze u `~/.bashrc`. Ova datoteka neće biti prepisana pri ažuriranjima. Ako želite promijeniti bilo koju zadanu vrijednost sustava Omarchy, to također možete sigurno učiniti ovdje.

### Postavljanje varijabli okruženja za radnu površinu

Varijable koje bi trebala vidjeti cijela radna površina, a ne samo vaš terminal, pripadaju datotekama pod `~/.config/uwsm/env.d/` (UWSM je upravitelj sesije koji pokreće radnu površinu). Te se datoteke pokreću prije pokretanja radne površine, pa vas pogreška ljuske u jednoj od njih može vratiti na zaslon za prijavu. Držite ispravan terminal otvorenim dok ih uređujete. Da biste onemogućili nadjačavanje, premjestite ga izvan `env.d`. Pogledajte [oporavak prijave](50-troubleshooting.md#my-password-is-accepted-but-i-return-to-the-login-screen) ako promjena spriječi prijavu.

### Dodavanje vlastitih stavki izbornika

Izbornik Omarchy (`Super + Space`) može se proširiti vlastitim redcima uređivanjem `~/.config/omarchy/extensions/omarchy-menu.jsonc`. Stavke su označene točkastim id-om, a id je ono što ih smješta u stablo, pa se `personal` prikazuje na korijenskom izborniku, a `personal.notes` unutar njega:

```jsonc
"personal": {"icon":"","label":"Personal"},
"personal.notes": {"icon":"󰎞","label":"Notes","action":"omarchy-launch-editor ~/notes"},
```

Ponovno upotrijebite postojeći id i nadjačat ćete taj redak umjesto dodavanja novog. Datoteka dolazi sa svim dostupnim poljima dokumentiranim kao komentari.

### Pokretanje skripti pri događajima sustava

Omarchy pokreće kuke u nekoliko trenutaka, a na njih možete objesiti vlastite skripte. One se nalaze u `~/.config/omarchy/hooks/<event>.d/`, po jedan direktorij po događaju, a svaka datoteka u njemu koja ne završava s `.sample` pokreće se s bash, kao vaš korisnik, kada se događaj dogodi:

| Događaj | Kada se pokreće |
| ----- | ------------ |
| `post-boot` | Odmah nakon pokretanja radne površine |
| `post-update` | Pri kraju `omarchy update`, nakon paketa, migracija i ponovnog pokretanja usluga, prije ažuriranja alata mise |
| `pre-refresh-pacman` | Nakon što `omarchy refresh pacman` ponovno sinkronizira konfiguraciju paketa, prije nego što ažurira pakete; promjena kanala pokreće ga tijekom istog koraka osvježavanja |
| `theme-set` | Nakon promjene teme (naziv teme u `$1`) |
| `font-set` | Nakon promjene fonta (naziv fonta u `$1`) |
| `battery-low` | Kada je baterija niska (postotak u `$1`) |

Svaki od tih direktorija već sadržava datoteku `.sample` koja pokazuje oblik kuke. Uklonite `.sample` iz naziva da biste je stavili u pogon. Da biste instalirali skriptu koju ste napisali drugdje, upotrijebite `omarchy hook install post-boot ~/my-hook`, što je kopira unutra i čini izvršnom.

Dvije napomene za kuke paketa:

- `pre-refresh-pacman` je mjesto gdje pripadaju prilagođeni repozitoriji ili retci `IgnorePkg`, jer se pokreće prije transakcije paketa.
- Kuka koja koristi `sudo` neće ponovno tražiti vašu lozinku: `post-update` se pokreće dok je autorizacija sudo za `omarchy update` još svježa, a `pre-refresh-pacman` se pokreće odmah nakon što je `omarchy refresh pacman` sam upotrijebio sudo.

### Hakiranje samog sustava Omarchy

Gle, ovo je vaše računalo. Možete s njim raditi što god želite. Ali ako inzistirate na promjeni internih datoteka sustava Omarchy, nemojte uređivati `/usr/share/omarchy`. Umjesto toga prijeđite na razvojni kanal putem _Update > Channel > Dev_. To povezuje Omarchy s git kopijom izvornog koda u `~/omarchy`, koju slobodno možete mijenjati koliko god želite. Nitko vam ovdje neće govoriti što da radite!
