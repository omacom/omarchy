# Konfiguracijske datoteke (Dotfiles)

Gotovo sve u Omarchyju postavljeno je u običnim tekstualnim datotekama, a promjena vaše postavke znači uređivanje jedne od njih. Na Linuxu se one nazivaju dotfiles, jer se nalaze u skrivenim mapama čija imena počinju točkom. Postoje dva mjesta koja trebate znati:

- `~/.config` sadrži vaše datoteke, za vaše izmjene. Ažuriranja ih ostavljaju na miru, osim u rijetkim prilikama kada ažuriranje mora vratiti konfiguraciju na izvornu, a tada se vaša verzija čuva pokraj nje kao datoteka `.bak.<timestamp>`.
- `/usr/share/omarchy` sadrži zadane postavke samog Omarchyja. Nemojte ih uređivati: pripadaju paketu Omarchy, pa će vaše izmjene jednostavno biti prepisane pri sljedećem ažuriranju. Da biste promijenili zadanu vrijednost, umjesto toga nadjačajte njezinu vrijednost u `~/.config`.

Najlakši ulaz je izbornik Omarchy (`Super + Space`): _Postavke > Tipkovnica > Tipkovničke prečice_, _Postavke > Hardver > Unos_ i _Postavke > Konfiguracija > [datoteka]_ otvaraju ključne konfiguracije u vašem uređivaču (Plain na novim instalacijama, Neovim na računalima instaliranim prije verzije 4.6; promijenite ga pod _Postavke > Zadane postavke > Uređivač_). Kad datoteku uređujete na ovaj način, sve što se mora ponovno pokrenuti ponovno će se pokrenuti za vas kad zatvorite uređivač.

### Ključne datoteke

| Datoteka                  | Svrha              |
| ----------------------- | --------------------- |
| `~/.config/hypr/hyprland.lua` | Glavna Hyprland konfiguracija. Učitava zadane postavke Omarchyja i vaše datoteke za nadjačavanje navedene u nastavku. [Saznajte više o Hyprland konfiguracijama](https://wiki.hypr.land/Configuring/).  |
| `~/.config/hypr/bindings.lua` | Vaše vlastite tipkovničke prečice i nadjačavanja zadanih postavki. |
| `~/.config/hypr/monitors.lua` | Postavke monitora koje ploča za monitore ne pokriva, poput rotacije, dodatnih načina rada ili držanja monitora isključenim. |
| `~/.config/hypr/input.lua` | Upravlja rasporedom tipkovnice, mišem i postavkama dodirne plohe. |
| `~/.config/hypr/looknfeel.lua` | Upravlja razmacima, obrubima, animacijama i ostatkom izgleda. |
| `~/.config/hypr/autostart.lua` | Upravlja dodatnim procesima koji se pokreću sa sesijom. |
| `~/.config/omarchy/shell.json` | Upravlja Omarchy ljuskom: položajem trake, rasporedom i widgetima, te vremenima čuvara zaslona, zaključavanja i mirovanja. |
| `~/.config/foot/foot.ini` | Upravlja vašim terminalom (foot je zadani). |
| `~/.XCompose` | Definira vaše emojije za brzi pristup i automatsko dovršavanje imena/e-pošte. Nakon izmjena obavezno pokrenite `omarchy restart xcompose`. |

Ako na kraju napravite mnogo izmjena kako biste prilagodili vlastitu postavku, dobra je ideja sigurnosno kopirati sve te dotfiles datoteke. [Stow je odličan način za to](https://www.youtube.com/watch?v=NoFiYOqnC4o).

### Vraćanje na zadane postavke

Ako napravite zbrku u svojoj konfiguraciji, postoje tri razine poništavanja, od blage do drastične:

| Što | Kako | Što radi |
| --- | --- | --- |
| Jedna konfiguracija | _Ažuriranje > Konfiguracija_ u izborniku Omarchy | Vraća konfiguraciju koju odaberete na zadanu postavku Omarchyja |
| Sve konfiguracije | `omarchy reinstall configs` | Vraća svaku konfiguraciju na zadanu |
| Konfiguracije i paketi | `omarchy reinstall` | Ponovno instalira sve zadane pakete Omarchyja, prebacuje vas na stabilni kanal (edge na Apple Silicon), vraća na stariju verziju sve pakete koji su previše novi i vraća sve konfiguracijske datoteke na zadane postavke |

Sve tri mogućnosti prepisuju vaše vlastite izmjene konfiguracija koje vraćaju, pa prvo kopirajte sve što želite zadržati.

Ako je problem nastao zbog ažuriranja, a ne zbog vaših vlastitih izmjena, umjesto toga [vratite se na snimku](48-system-snapshots.md).

### Promjena tipkovničke prečice

Iz `~/.config` možete promijeniti gotovo svaku zadanu postavku, poput zadanih tipkovničkih prečica. Uredite `~/.config/hypr/bindings.lua` da biste, recimo, zamijenili [Obsidian](https://obsidian.md/) s [Joplin](https://joplinapp.org/) (instalirajte naredbom `omarchy pkg add joplin-bin`):

```lua
o.rebind("SUPER + SHIFT + O", "Joplin", "joplin-desktop")
```

`o.rebind` uklanja postojeću prečicu prije dodavanja njezine zamjene. Prima iste argumente kao `o.bind`, uključujući pomoćne funkcije za pokretanje i mogućnosti prečica. Koristite `o.bind` za dodavanje prečice ili `hl.unbind` za uklanjanje prečice bez zamjene.

### Pokretanje vlastitih aplikacija sa sesijom

Ako želite da se nešto pokreće svaki put kad se prijavite, poput demona za sinkronizaciju, aplikacije za razgovor ili vlastite skripte, stavite to u `~/.config/hypr/autostart.lua`:

```lua
o.launch_on_start("my-service")
```

To pokreće naredbu kao dio sesije, pa se ispravno uklanja kad se ponovno odjavite.

### Dodavanje vlastitih izvoza, funkcija i aliasa ljuske

Omarchy dolazi s hrpom ergonomskih aliasa i korisnih funkcija, ali vrlo je uobičajeno da želite dodati vlastite. Dodajte aliase, funkcije i izvoze u `~/.bashrc`. Ova datoteka neće biti prepisana pri ažuriranjima. Ako želite promijeniti bilo koju od zadanih postavki Omarchyja, to također možete sigurno učiniti ovdje.

### Postavljanje varijabli okruženja za radnu površinu

Varijable koje bi cijela radna površina trebala vidjeti, uključujući grafičke aplikacije, pripadaju datotekama pod `~/.config/uwsm/env.d/`. Pomoćnik za sesiju Omarchyja čita te Bash datoteke prije pokretanja Hyprlanda. Dok ih uređujete, držite otvoren terminal koji radi. Da biste onemogućili nadjačavanje, premjestite ga iz `env.d`. Pogledajte [oporavak prijave](50-troubleshooting.md#my-password-is-accepted-but-i-return-to-the-login-screen) ako vas neka promjena sprječava da se prijavite.

### Dodavanje vlastitih stavki izbornika

Izbornik Omarchy (`Super + Space`) može se proširiti vlastitim redcima uređivanjem `~/.config/omarchy/extensions/omarchy-menu.jsonc`. Stavke su označene točkastim id-jem, a taj id određuje njihovo mjesto u stablu, pa se `personal` prikazuje u korijenskom izborniku, a `personal.notes` unutar njega:

```jsonc
"personal": {"icon":"","label":"Personal"},
"personal.notes": {"icon":"󰎞","label":"Notes","action":"omarchy-launch-editor ~/notes"},
```

Ponovnom uporabom postojećeg id-ja nadjačavate taj redak umjesto da dodate novi. Datoteka dolazi sa svim dostupnim poljima dokumentiranim kao komentari.

### Pokretanje skripti pri događajima sustava

Omarchy pokreće hookove u nekoliko trenutaka, a na njih možete objesiti vlastite skripte. Nalaze se u `~/.config/omarchy/hooks/<event>.d/`, po jedan direktorij za svaki događaj, a svaka datoteka u njemu koja ne završava s `.sample` pokreće se pomoću basha, kao vaš korisnik, kad se događaj dogodi:

| Događaj | Kada se pokreće |
| ----- | ------------ |
| `post-boot` | Odmah nakon pokretanja radne površine |
| `post-update` | Pri kraju `omarchy update`, nakon paketa, migracija i ponovnog pokretanja usluga, prije ažuriranja mise alata |
| `pre-refresh-pacman` | Nakon što `omarchy refresh pacman` ponovno sinkronizira konfiguraciju paketa, a prije nego što ažurira pakete; prebacivanje kanala pokreće ga tijekom istog koraka osvježavanja |
| `theme-set` | Nakon promjene teme (naziv teme u `$1`) |
| `font-set` | Nakon promjene fonta (naziv fonta u `$1`) |
| `battery-low` | Kad je baterija slaba (postotak u `$1`) |

Svaki od tih direktorija već sadrži datoteku `.sample` koja pokazuje oblik hooka. Uklonite `.sample` iz naziva da biste ga aktivirali. Da biste instalirali skriptu koju ste napisali drugdje, upotrijebite `omarchy hook install post-boot ~/my-hook`, što je kopira unutra i čini izvršnom.

Dvije napomene za hookove za pakete:

- `pre-refresh-pacman` mjesto je gdje pripadaju prilagođeni repozitoriji ili retci `IgnorePkg`, budući da se pokreće prije transakcije paketa.
- Hook koji koristi `sudo` neće ponovno tražiti vašu lozinku: `post-update` se pokreće dok je sudo autorizacija naredbe `omarchy update` još svježa, a `pre-refresh-pacman` se pokreće odmah nakon što je `omarchy refresh pacman` sam upotrijebio sudo.

### Hakiranje samog Omarchyja

Slušajte, ovo je vaše računalo. S njim možete raditi što god želite. Ali ako inzistirate na mijenjanju internih datoteka Omarchyja, nemojte uređivati `/usr/share/omarchy`. Umjesto toga, prebacite se na dev kanal putem _Ažuriranje > Kanal > Dev_. To povezuje Omarchy s git checkoutom izvornog koda u `~/omarchy`, koji slobodno možete mijenjati koliko god vam srce želi. Ovdje nema nikoga tko će vam govoriti što da radite!
