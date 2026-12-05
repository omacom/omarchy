# Repausul sistemului

Omarchy activează suspendarea în mod implicit, și hibernarea odată ce este configurată, dar dacă ai probleme cu oricare dintre ele pe mașina ta, le poți dezactiva.

Pe mașinile NVIDIA GB10, cum ar fi DGX Spark și ASUS Ascent GX10, suspendarea și hibernarea sunt dezactivate, la fel ca în DGX OS de la NVIDIA, deoarece nu s-a demonstrat încă faptul că repausul funcționează pe acel hardware. Comutatorul pentru suspendare și configurarea hibernării nu se aplică acolo. Pentru a reactiva repausul, șterge `/etc/systemd/sleep.conf.d/omarchy-sleep-disabled.conf` cu `sudo rm`; Suspend va reveni apoi în meniu, iar hibernarea poate fi configurată ca pe alte mașini. Rularea comenzii `sudo omarchy apply hardware --install-user "$USER"` pune fișierul la loc.

### Profiluri de energie

Pe un laptop, Omarchy reține profilul tău de energie separat pentru alimentarea la priză și pentru funcționarea pe baterie, și comută între cele două pe măsură ce conectezi și deconectezi alimentarea. Din fabrică, asta înseamnă performance pe AC și balanced pe baterie.

Cel mai rapid mod de a-l schimba este panoul de energie din bara de sus (`Super + Ctrl + P`), care listează profilurile pe care le oferă mașina ta. Pe laptopurile compatibile, setează și o limită de încărcare, cu o completare până la 100% pentru când călătorești.

Poți vedea ce oferă mașina ta cu `omarchy powerprofiles list` și poți seta profilul dorit pentru starea în care te afli în prezent cu `omarchy powerprofiles set autodetect power-saver`. Pentru a seta cealaltă stare fără să deconectezi nimic, numește-o direct: `omarchy powerprofiles set battery power-saver`. Orice alegi este ceea ce vei primi înapoi data viitoare când te vei afla în acea stare.

### Comută suspendarea

Comuți suspendarea rulând `omarchy toggle suspend` din terminal. Asta doar afișează/ascunde opțiunea de sub _System_ (sau `Super + Esc`), iar apoi poți vedea dacă funcționează constant pe sistemul tău. Dacă nu, o poți ascunde din nou cu aceeași comandă.

### Comută hibernarea

Configurezi hibernarea rulând `omarchy hibernation setup` din terminal (nu este disponibilă pe Mac-urile Apple Silicon). Hibernarea creează un subvolum /swap pe unitatea ta de boot, de dimensiunea alocării tale de RAM fizic, așa că asigură-te că ai destul spațiu liber. Pe o mașină cu 32GB, vei avea întotdeauna nevoie de 32GB+ liberi pentru acest volum. Hibernarea funcționează atât cu systemd-boot, cât și cu Limine, dar nu cât timp [Secure Boot](48-security.md#secure-boot) este activat.

Odată configurată, vei vedea opțiunea de hibernare sub _System_ (sau `Super + Esc`), iar apoi poți vedea dacă funcționează constant pe sistemul tău. Dacă nu, o poți elimina din nou rulând `omarchy hibernation remove`.
