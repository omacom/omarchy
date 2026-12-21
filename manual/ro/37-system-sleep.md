# Energie, suspendare și hibernare

Acest capitol explică cum economisește energie mașina ta: profilul de energie în care rulează, suspendarea (repausul, cu sesiunea păstrată în memorie) și hibernarea (sesiunea ta salvată pe disc și mașina oprită). Suspendarea este activată implicit. Hibernarea se configurează cu o singură comandă. Dacă vreuna dintre ele se comportă prost pe hardware-ul tău, o poți dezactiva.

### Profiluri de energie

Un profil de energie echilibrează performanța cu autonomia bateriei. Pe un laptop, Omarchy reține profilul tău separat pentru funcționarea conectat la priză și pentru funcționarea pe baterie și comută între cele două pe măsură ce conectezi și deconectezi alimentarea. Implicit, asta înseamnă performanță pe AC și echilibrat pe baterie.

Cel mai rapid mod de a-l schimba este panoul de energie din bara de sus (`Super + Ctrl + P`), care listează profilurile oferite de mașina ta. Pe laptopurile compatibile, setează și o limită de încărcare, cu o completare până la 100% pentru atunci când călătorești.

![Panoul de energie, care arată încărcarea bateriei, starea de sănătate, o zi de istoric al bateriei și cele trei profiluri de energie](images/power-panel.webp)

Din terminal:

| Comandă | Ce face |
| --- | --- |
| `omarchy powerprofiles list` | Afișează profilurile oferite de mașina ta |
| `omarchy powerprofiles set autodetect power-saver` | Setează profilul pentru starea în care te afli în prezent |
| `omarchy powerprofiles set battery power-saver` | Setează profilul pentru o stare după nume, fără să deconectezi nimic |

Orice alegi, asta vei primi înapoi data viitoare când te vei afla în starea respectivă.

Pe o mașină cu foarte puțină memorie sau una care trebuie să dea tot ce are unei singure sarcini, poți rula Omarchy fără bara de sus, panouri și animații deloc. Vezi [Tiny](50-troubleshooting.md#the-desktop-wont-start-or-the-machine-has-too-little-memory-for-it).

### Comutarea suspendării

Suspendarea se află în meniul de sistem, sub _System_ în meniul Omarchy sau cu `Super + Esc`. Închiderea capacului unui laptop aflat pe baterie îl suspendă și ea (vezi [monitoare](34-monitors.md#extending-and-mirroring-laptop-displays) pentru ce face capacul când ești conectat la priză).

Dacă suspendarea nu funcționează constant pe mașina ta, rulează `omarchy toggle suspend` în terminal ca să ascunzi opțiunea din meniul de sistem. Aceeași comandă o readuce.

### Comutarea hibernării

Hibernarea nu este configurată până nu o ceri tu:

1. Asigură-te că ai spațiul pe disc necesar. Hibernarea creează un volum `/swap` pe unitatea ta de pornire, de dimensiunea memoriei RAM, așa că pe o mașină de 32GB vei avea întotdeauna nevoie de 32GB+ liberi pentru ea.
2. Rulează `omarchy hibernation setup` în terminal.
3. Caută opțiunea de hibernare în meniul de sistem (_System_ sau `Super + Esc`) și vezi dacă funcționează constant pe sistemul tău.

Dacă nu funcționează, elimin-o din nou cu `omarchy hibernation remove`.

Hibernarea funcționează cu oricare bootloader (systemd-boot sau Limine), dar nu cât timp [Secure Boot](49-security.md#secure-boot) este activat, și nu este disponibilă pe Mac-urile Apple Silicon.

### NVIDIA DGX Spark și alte mașini GB10

Pe mașinile NVIDIA GB10, cum sunt DGX Spark și ASUS Ascent GX10, suspendarea și hibernarea sunt dezactivate, la fel ca în DGX OS de la NVIDIA, pentru că încă nu s-a demonstrat că repausul funcționează pe acel hardware. Comutatorul de suspendare și configurarea hibernării nu se aplică acolo.

Ca să reactivezi totuși repausul, elimină `/etc/systemd/sleep.conf.d/omarchy-sleep-disabled.conf` cu `sudo rm`. Suspendarea revine apoi în meniu, iar hibernarea poate fi configurată ca pe celelalte mașini. Rularea comenzii `sudo omarchy apply hardware --install-user "$USER"` pune fișierul la loc.
