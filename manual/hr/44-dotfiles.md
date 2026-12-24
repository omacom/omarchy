# Konfiguracijske datoteke (Dotfiles)

Gotovo sve u Omarchyju postavljeno je u običnim tekstualnim datotekama, a promjena vaše postavke znači uređivanje jedne od njih. Na Linuxu se zovu dotfiles, jer se nalaze u skrivenim mapama čija imena počinju točkom. Postoje dva mjesta koja trebate znati:

- `~/.config` sadrži vaše datoteke, za vaše promjene. Ažuriranja ih ostavljaju na miru, osim u rijetkim prilikama kada ažuriranje mora vratiti konfiguraciju na izvornu, a tada se vaša verzija čuva pokraj nje kao datoteka `.bak.<timestamp>`.
- `/usr/share/omarchy` sadrži vlastite zadane postavke Omarchyja. Nemojte ih uređivati: pripadaju paketu Omarchy, pa se vaše promjene jednostavno prebrišu pri sljedećem ažuriranju. Da biste promijenili zadanu postavku, umjesto toga nadjačajte njezinu vrijednost u `~/.config`.

Najlakši ulaz je izbornik Omarchy (`Super + Space`): _Setup > Keyboard > Keybindings_, _Setup > Input_ i _Setup > Config > [file]_ otvaraju ključne konfiguracije u vašem uređivaču (Plain na novim instalacijama, Neovim na računalima instaliranima prije 4.6; promijenite ga pod _Setup > Defaults > Editor_). Kada datoteku uređujete na ovaj način, sve što treba ponovno pokrenuti ponovno se pokreće za vas kada zatvorite uređivač.

### Ključne datoteke

| Datoteka                  | Svrha              |
| ----------------------- | --------------------- |
| `~/.config/hypr/hyprland.lua` | Glavna konfiguracija za Hyprland. Učitava zadane postavke Omarchyja plus vaše datoteke za nadjačavanje navedene u nastavku. [Saznajte više o konfiguracijama za Hyprland](https://wiki.hypr.land/Configuring/).  |
| `~/.config/hypr/bindings.lua` | Vaši vlastiti prečaci i nadjačavanja zadanih postavki. |
| `~/.config/hypr/monitors.lua` | Postavke monitora koje ploča za monitore ne pokriva, poput rotacije, dodatnih načina rada ili držanja monitora isključenim. |
| `~/.config/hypr/input.lua` | Upravlja rasporedom tipkovnice, mišem i postavkama dodirne pločice. |
| `~/.config/hypr/looknfeel.lua` | Upravlja razmacima, obrubima, animacijama i ostatkom izgleda. |
| `~/.config/hypr/autostart.lua` | Upravlja dodatnim procesima koji se pokreću sa sesijom. |
| `~/.config/omarchy/shell.json` | Upravlja ljuskom Omarchy: položajem trake, rasporedom i widgetima, plus čuvarom zaslona, zaključavanjem i vremenima mirovanja. |
| `~/.config/foot/foot.ini` | Upravlja vašim terminalom (foot je zadani). |
| `~/.XCompose` | Definira vaše emojije za brzi pristup i automatsko dovršavanje imena i e-pošte. Obavezno pokrenite `omarchy restart xcompose` nakon što napravite promjene. |

Ako na kraju napravite mnogo promjena kako biste prilagodili vlastitu postavku, dobra je ideja napraviti sigurnosnu kopiju svih tih dotfileova. [Stow je izvrstan način za to](https://www.youtube.com/watch?v=NoFiYOqnC4o).

### Vraćanje na zadane postavke

Ako zbrkate svoju konfiguraciju, postoje tri razine poništavanja, od blage do drastične:

| Što | Kako | Što radi |
| --- | --- | --- |
| Jedna konfiguracija | _Update > Config_ u izborniku Omarchy | Vraća konfiguraciju koju odaberete na zadanu postavku Omarchyja |
| Sve konfiguracije | `omarchy reinstall configs` | Vraća svaku konfiguraciju na zadanu vrijednost |
| Konfiguracije i paketi | `omarchy reinstall` | Ponovno instalira sve zadane pakete Omarchyja, stavlja vas na stabilni kanal (edge na Apple Silicon), vraća na stariju verziju sve pakete koji su previše novi i vraća sve konfiguracijske datoteke na početne vrijednosti |

Sva tri prebrišu vaše vlastite promjene u konfiguracijama koje vraćaju, pa prvo kopirajte sve što želite zadržati.

Ako je problem nastao zbog ažuriranja, a ne zbog vaših vlastitih uređivanja, umjesto toga [vratite se na snimku](48-system-snapshots.md).

### Mijenjanje prečaca

Možete promijeniti gotovo svaku zadanu postavku iz `~/.config`, poput zadanih prečaca. Uredite `~/.config/hypr/bindings.lua` da biste, recimo, zamijenili [Obsidian](https://obsidian.md/) s [Joplin](https://joplinapp.org/) (instalirajte s `omarchy pkg add joplin-bin`):

```lua
o.rebind("SUPER + SHIFT + O", "Joplin", "joplin-desktop")
```

`o.rebind` uklanja postojeći prečac prije nego što doda njegovu zamjenu. Prima iste argumente kao `o.bind`, uključujući pomoćne funkcije za pokretanje i opcije povezivanja. Upotrijebite `o.bind` da biste dodali prečac ili `hl.unbind` da biste uklonili jedan bez zamjene.

### Pokretanje vlastitih aplikacija sa sesijom

Ako želite da se nešto pokreće svaki put kada se prijavite, poput demona za sinkronizaciju, aplikacije za razgovor ili vlastite skripte, stavite to u `~/.config/hypr/autostart.lua`:

```lua
o.launch_on_start("my-service")
```

Time se naredba pokreće kao dio sesije, pa se ispravno počisti kada se ponovno odjavite.

### Dodavanje vlastitih izvoza, funkcija i aliasa ljuske

Omarchy dolazi s hrpom ergonomskih aliasa i korisnih funkcija, ali vrlo je uobičajeno da želite dodati vlastite. Dodajte aliase, funkcije i izvoze u `~/.bashrc`. Ova datoteka neće biti prebrisana pri ažuriranjima. Ako želite promijeniti bilo koju zadanu postavku Omarchyja, to također možete sigurno učiniti ovdje.

### Postavljanje varijabli okruženja za radnu površinu

Varijable koje bi trebala vidjeti cijela radna površina, uključujući grafičke aplikacije, pripadaju u datoteke pod `~/.config/uwsm/env.d/`. Pomoćnik za sesiju Omarchy čita te Bash datoteke prije pokretanja Hyprlanda. Držite ispravan terminal otvorenim dok ih uređujete. Da biste onemogućili nadjačavanje, premjestite ga iz `env.d`. Pogledajte [oporavak prijave](50-troubleshooting.md#my-password-is-accepted-but-i-return-to-the-login-screen) ako promjena sprječava prijavu.

### Dodavanje vlastitih stavki izbornika

Izbornik Omarchy (`Super + Space`) može se proširiti vlastitim redcima uređivanjem `~/.config/omarchy/extensions/omarchy-menu.jsonc`. Stavke imaju ključ u obliku točkastog id-ja, a taj id ih smješta u stablo, pa se `personal` prikazuje u korijenskom izborniku, a `personal.notes` prikazuje se unutar njega:

```jsonc
"personal": {"icon":"","label":"Personal"},
"personal.notes": {"icon":"󰎞","label":"Notes","action":"omarchy-launch-editor ~/notes"},
```

Ponovno upotrijebite postojeći id i nadjačat ćete taj redak umjesto da dodate novi. Datoteka dolazi sa svim dostupnim poljima dokumentiranima kao komentari.

### Pokretanje skripti pri događajima sustava

Omarchy aktivira hookove u nekoliko trenutaka, a na njih možete objesiti vlastite skripte. Nalaze se u `~/.config/omarchy/hooks/<event>.d/`, po jedan direktorij za svaki događaj, a svaka datoteka u njemu koja ne završava s `.sample` pokreće se s bash, kao vaš korisnik, kada se događaj dogodi:

| Događaj | Kada se pokreće |
| ----- | ------------ |
| `post-boot` | Odmah nakon što se radna površina pokrenula |
| `post-update` | Pri kraju `omarchy update`, nakon paketa, migracija i ponovnog pokretanja usluga, prije nego što se alati mise ažuriraju |
| `pre-refresh-pacman` | Nakon što `omarchy refresh pacman` ponovno sinkronizira konfiguraciju paketa, prije nego što ažurira pakete; promjena kanala pokreće ga tijekom istog koraka osvježavanja |
| `theme-set` | Nakon promjene teme (naziv teme u `$1`) |
| `font-set` | Nakon promjene fonta (naziv fonta u `$1`) |
| `battery-low` | Kada je baterija niska (postotak u `$1`) |

Svaki od tih direktorija već sadrži datoteku `.sample` koja pokazuje oblik hooka. Uklonite `.sample` iz imena da biste ga stavili u pogon. Da biste instalirali skriptu koju ste napisali drugdje, upotrijebite `omarchy hook install post-boot ~/my-hook`, što je kopira unutra i čini je izvršnom.

Dvije napomene za hookove za pakete:

- `pre-refresh-pacman` je mjesto gdje pripadaju prilagođeni repozitoriji ili retci `IgnorePkg`, jer se pokreće prije transakcije paketa.
- Hook koji koristi `sudo` neće vas ponovno tražiti lozinku: `post-update` se pokreće dok je autorizacija sudo za `omarchy update` još svježa, a `pre-refresh-pacman` se pokreće odmah nakon što je `omarchy refresh pacman` sam upotrijebio sudo.

### Hakiranje samog Omarchyja

Gledajte, ovo je vaše računalo. S njim možete raditi što god želite. Ali ako inzistirate na mijenjanju internih datoteka Omarchyja, nemojte uređivati `/usr/share/omarchy`. Umjesto toga prebacite se na razvojni kanal putem _Update > Channel > Dev_. To povezuje Omarchy s git izvatkom izvornog koda u `~/omarchy`, koji slobodno možete mijenjati koliko god želite. Nema ovdje nikoga tko će vam govoriti što da radite!
