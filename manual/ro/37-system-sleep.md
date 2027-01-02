# Alimentare, Repaus și Hibernare

Acest capitol acoperă modul în care mașina ta economisește energie: profilul de alimentare în care rulează, suspendarea (repaus, cu sesiunea păstrată în memorie) și hibernarea (sesiunea salvată pe disc și mașina oprită). Suspendarea este activată implicit. Hibernarea se configurează cu o singură comandă. Dacă vreuna dintre ele se comportă defectuos pe hardware-ul tău, o poți dezactiva.

### Profiluri de alimentare

Un profil de alimentare face un compromis între performanță și durata de viață a bateriei. Pe un laptop, Omarchy reține profilul separat pentru alimentarea la priză și pentru funcționarea pe baterie și comută între cele două atunci când conectezi sau deconectezi alimentatorul. Implicit, asta înseamnă performanță pe AC și echilibrat pe baterie.

Cea mai rapidă modalitate de a-l schimba este panoul de alimentare din bara superioară (`Super + Ctrl + P`), care listează profilurile oferite de mașina ta. Dacă laptopul tău are o tastă de performanță, aceasta parcurge ciclic profilurile. Pe laptopurile compatibile, setează și o limită de încărcare, cu o completare până la 100% pentru atunci când călătorești.

![Panoul de alimentare care arată încărcarea bateriei, starea de sănătate, istoricul bateriei pe o zi și cele trei profiluri de alimentare](images/power-panel.webp)

Din terminal:

| Comandă | Ce face |
| --- | --- |
| `omarchy powerprofiles list` | Afișează profilurile oferite de mașina ta |
| `omarchy powerprofiles set autodetect power-saver` | Setează profilul pentru starea în care te afli în prezent |
| `omarchy powerprofiles set battery power-saver` | Setează profilul pentru o stare după nume, fără să deconectezi nimic |

Orice alegi este ceea ce vei primi înapoi data viitoare când te vei afla în acea stare.

Pe o mașină cu foarte puțină memorie sau una care ar trebui să dedice tot ce are unei singure sarcini, poți rula Omarchy fără bara superioară, panourile și animațiile deloc. Vezi [Tiny](50-troubleshooting.md#the-desktop-wont-start-or-the-machine-has-too-little-memory-for-it).

### Comutarea suspendării

Suspendarea se află în meniul de sistem, sub _System_ în meniul Omarchy sau la `Super + Esc`. Închiderea capacului unui laptop aflat pe baterie îl suspendă, de asemenea (vezi [monitoare](34-monitors.md#extending-and-mirroring-laptop-displays) pentru ce face capacul atunci când ești conectat la priză).

Dacă suspendarea nu funcționează consecvent pe mașina ta, rulează `omarchy toggle suspend` în terminal pentru a ascunde opțiunea din meniul de sistem. Aceeași comandă o aduce înapoi.

### Comutarea hibernării

Hibernarea nu este configurată până când nu o ceri:

1. Asigură-te că ai spațiul pe disc. Hibernarea creează un volum `/swap` pe unitatea de boot, de dimensiunea memoriei tale RAM, așa că pe o mașină de 32GB, vei avea întotdeauna nevoie de 32GB+ liberi pentru ea.
2. Rulează `omarchy hibernation setup` în terminal.
3. Caută opțiunea de hibernare în meniul de sistem (_System_ sau `Super + Esc`) și vezi dacă funcționează consecvent pe sistemul tău.

Dacă nu funcționează, elimin-o din nou cu `omarchy hibernation remove`.

Hibernarea funcționează cu oricare bootloader (systemd-boot sau Limine), dar nu în timp ce [Secure Boot](49-security.md#secure-boot) este activat și nu este disponibilă pe Mac-urile Apple Silicon.

### NVIDIA DGX Spark și alte mașini GB10

Pe mașinile NVIDIA GB10, cum ar fi DGX Spark și ASUS Ascent GX10, suspendarea și hibernarea sunt dezactivate, așa cum sunt și în DGX OS de la NVIDIA, deoarece încă nu s-a demonstrat că repausul funcționează pe acel hardware. Comutatorul de suspendare și configurarea hibernării nu se aplică acolo.

Pentru a reactiva totuși repausul, șterge `/etc/systemd/sleep.conf.d/omarchy-sleep-disabled.conf` cu `sudo rm`. Suspendarea revine apoi în meniu, iar hibernarea poate fi configurată ca pe alte mașini. Rularea `sudo omarchy apply hardware --install-user "$USER"` pune fișierul la loc.
