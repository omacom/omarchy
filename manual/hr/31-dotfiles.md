# Dotfiles

Omarchy se prvenstveno konfigurira putem takozvanih dotfiles datoteka koje se nalaze u `~/.config`. One se smatraju vašim datotekama za vaše izmjene. Datoteke koje se nalaze u `/usr/share/omarchy` pripadaju samom Omarchyju i ne biste ih trebali dirati. Ako trebate promijeniti bilo što u `/usr/share/omarchy`, umjesto toga trebali biste prebrisati vrijednost u `~/.config`.

Ključne konfiguracije mogu se uređivati izravno iz izbornika Omarchy (`Super + Space`), poput _Setup > Keyboard > Keybindings_, _Setup > Input_ i _Setup > Config > [file]_. Kada to radite na ovaj način, svaki proces koji se nakon uređivanja konfiguracije treba ponovno pokrenuti automatski će se ponovno pokrenuti nakon što zatvorite uređivač (Plain na novim instalacijama, Neovim na računalima instaliranima prije verzije 4.6; promijenite ga putem _Setup > Defaults > Editor_).

Evo popisa ključnih datoteka u `~/.config` i čime upravljaju:

| File                  | Purpose              |
| ----------------------- | --------------------- |
| `~/.config/hypr/hyprland.lua` | Glavna konfiguracija za Hyprland. Učitava zadane postavke Omarchyja plus vaše datoteke s prebrisivanjima u nastavku. [Saznajte više o konfiguracijama za Hyprland](https://wiki.hypr.land/Configuring/).  |
| `~/.config/hypr/bindings.lua` | Vaši vlastiti tipkovnički prečaci i prebrisivanja zadanih. |
| `~/.config/hypr/monitors.lua` | Postavke monitora koje ploča za monitor ne pokriva, poput rotacije, dodatnih načina rada ili držanja monitora isključenim. |
| `~/.config/hypr/input.lua` | Upravlja rasporedom tipkovnice, mišem i postavkama dodirne plohe. |
| `~/.config/hypr/looknfeel.lua` | Upravlja razmacima, obrubima, animacijama i ostatkom izgleda. |
| `~/.config/hypr/autostart.lua` | Upravlja dodatnim procesima koji se pokreću sa sesijom. |
| `~/.config/omarchy/shell.json` | Upravlja ljuskom Omarchy: položajem trake, rasporedom i widgetima, plus čuvarom zaslona, zaključavanjem i vremenima mirovanja. |
| `~/.config/foot/foot.ini` | Upravlja vašim terminalom (foot je zadani). |
| `~/.XCompose` | Definira vaše emojije za brzi pristup i automatsko dovršavanje imena/e-pošte. Obavezno pokrenite `omarchy-restart-xcompose` nakon izmjena. |

Ako na kraju napravite mnogo izmjena kako biste prilagodili vlastitu postavu, dobra je ideja sigurnosno kopirati sve te dotfiles datoteke. [Stow je odličan način za to](https://www.youtube.com/watch?v=NoFiYOqnC4o).

### Pokretanje vlastitih aplikacija sa sesijom

Ako želite da se nešto pokreće svaki put kada se prijavite — demon za sinkronizaciju, aplikacija za chat, vaša vlastita skripta — stavite to u `~/.config/hypr/autostart.lua`:

```lua
o.launch_on_start("my-service")
```

Time se naredba pokreće kao dio sesije, pa se pravilno čisti kada se ponovno odjavite.

### Pokretanje skripti pri događajima sustava

Omarchy aktivira hookove u nekoliko trenutaka, a na njih možete objesiti vlastite skripte. Nalaze se u `~/.config/omarchy/hooks/<event>.d/`, jedan direktorij po događaju, a svaka datoteka u njemu koja ne završava na `.sample` pokreće se s bash kada se događaj dogodi:

| Event | When it runs |
| ----- | ------------ |
| `post-boot` | Odmah nakon što se radna površina pokrenula |
| `post-update` | Pred kraj `omarchy update`, nakon paketa, migracija i ponovnog pokretanja usluga, prije ažuriranja mise alata |
| `pre-refresh-pacman` | Nakon što `omarchy refresh pacman` ponovno sinkronizira konfiguraciju paketa, prije nego što ažurira pakete; promjena kanala pokreće ga tijekom istog koraka osvježavanja |
| `theme-set` | Nakon promjene teme (naziv teme u `$1`) |
| `font-set` | Nakon promjene fonta (naziv fonta u `$1`) |
| `battery-low` | Kada je baterija niska (postotak u `$1`) |

Hook `pre-refresh-pacman` mjesto je gdje pripadaju prilagođeni repozitoriji ili retci `IgnorePkg`, budući da se pokreće prije transakcije paketa. Oba se pokreću kao vaš korisnik. `post-update` pokreće se dok je sudo autorizacija od `omarchy update` još uvijek svježa, pa hook koji koristi `sudo` neće ponovno tražiti vašu lozinku; `pre-refresh-pacman` pokreće se odmah nakon što je `omarchy refresh pacman` sam upotrijebio sudo.

Svaki od tih direktorija već sadrži datoteku `.sample` koja pokazuje oblik hooka — uklonite `.sample` iz naziva kako biste ga stavili u funkciju. Za instalaciju skripte koju ste napisali drugdje upotrijebite `omarchy hook install post-boot ~/my-hook`, što je kopira i čini izvršnom.

### Dodavanje vlastitih stavki izbornika

Izbornik Omarchy (`Super + Space`) može se proširiti vlastitim retcima uređivanjem `~/.config/omarchy/extensions/omarchy-menu.jsonc`. Stavke su označene točkastim id-jem, a id je ono što ih smješta u stablo, pa se `personal` pojavljuje u korijenskom izborniku, a `personal.notes` pojavljuje unutar njega:

```jsonc
"personal": {"icon":"","label":"Personal"},
"personal.notes": {"icon":"󰎞","label":"Notes","action":"omarchy-launch-editor ~/notes"},
```

Ponovnom upotrebom postojećeg id-ja prebrisujete taj redak umjesto da dodate novi. Datoteka se isporučuje sa svim dostupnim poljima dokumentiranima kao komentari.

### Dodavanje vlastitih izvoza ljuske, funkcija i aliasa

Omarchy se isporučuje s hrpom ergonomskih aliasa i korisnih funkcija, ali vrlo je uobičajeno željeti dodati vlastite. I aliase, i funkcije, i izvoze trebali biste dodati u `~/.bashrc`. Ova datoteka neće biti prebrisana pri ažuriranjima. Ako želite promijeniti bilo koju od zadanih postavki Omarchyja, možete ih sigurno dodati i ovdje.

### Postavljanje varijabli okruženja za radnu površinu

Izvozi sesije radne površine pripadaju u `~/.config/uwsm/env.d/`. Te se datoteke pokreću prije pokretanja vaše radne površine, pa vas pogreška ljuske može vratiti na zaslon za prijavu. Držite otvoren terminal koji radi dok ih uređujete. Za onemogućavanje prebrisivanja premjestite ga iz `env.d`. Pogledajte [oporavak prijave](45-troubleshooting.md#my-password-is-accepted-but-i-return-to-the-login-screen) ako promjena sprječava prijavu.

### Mijenjanje internih datoteka Omarchyja

Gledajte, ovo je vaše računalo. Možete s njim raditi što god želite, ali savjetovao bih da ne mijenjate datoteke u `/usr/share/omarchy` izravno. Pripadaju pacman paketu Omarchy, pa će vaše izmjene jednostavno biti prebrisane pri sljedećem ažuriranju. Bolje vam je umjesto toga samo prebrisati sve zadane vrijednosti koje vam se ne sviđaju u mapi `~/.config/*`.

Na taj način možete promijeniti gotovo sve, poput zadanih tipkovničkih prečaca. Samo uredite `~/.config/hypr/bindings.lua` da, recimo, zamijenite [Obsidian](https://obsidian.md/) s [Joplin](https://joplinapp.org/) (instalirajte s `omarchy-pkg-add joplin-bin`):

```lua
o.rebind("SUPER + SHIFT + O", "Joplin", "joplin-desktop")
```

`o.rebind` uklanja postojeću vezu prije dodavanja njezine zamjene. Prima iste argumente kao `o.bind`, uključujući pomoćnike za pokretanje i opcije vezanja. Upotrijebite `o.bind` za dodavanje veze ili `hl.unbind` za uklanjanje veze bez zamjene.

Ako inzistirate na hakiranju internih datoteka Omarchyja, prebacite se na dev kanal putem _Update > Channel > Dev_. Time se Omarchy povezuje s git checkoutom izvornog koda u `~/omarchy`, koji slobodno možete mijenjati do mile volje. Nitko vam ovdje neće govoriti što da radite!

### Vraćanje svih izmjena

Ako na kraju napravite nered u konfiguracijama, uvijek ih možete vratiti na zadane putem _Update > Config_ u izborniku Omarchy. Ili pokretanjem `omarchy reinstall configs` za resetiranje svega.
