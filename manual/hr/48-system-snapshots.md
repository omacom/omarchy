# Snimke sustava

Snimka je spremljena kopija vašeg sustava u koju se možete ponovno pokrenuti kad se nešto pokvari. Omarchy je automatski izrađuje prije svakog ažuriranja, pa loše ažuriranje nikad nije udaljeno više od jednog ponovnog pokretanja od poništavanja. Vlastitu možete izraditi u bilo kojem trenutku naredbom `omarchy snapshot create`.

Snimka pokriva sustav, a ne vaše vlastite datoteke. Vraća korijenski datotečni sustav, gdje žive operativni sustav i njegovi paketi, ali ne i `/home`. Dakle, to je rješenje za pokvareno ažuriranje sustava, a ne način za vraćanje izgubljenih osobnih datoteka. Za to vam treba vlastita sigurnosna kopija: pogledajte [snimke nisu sigurnosne kopije](#snapshots-are-not-backups).

## Koji bootloader imate?

Bootloader je mali program koji pokreće Omarchy kad se računalo uključi, a u njemu se pri pokretanju navode i snimke. Omarchy koristi jedan od dva, a koraci se razlikuju. Pokrenite `omarchy boot backend` da vidite koji imate:

| Ispisuje | Imate | Gdje se nalazi |
| --- | --- | --- |
| `systemd-boot` | systemd-boot | Nove UEFI instalacije |
| `limine` | Limine | Starije instalacije, BIOS računala i Intel Macovi |

## Sa systemd-boot

1. **Pokrenite snimku.** Odaberite _System > Snapshots_ u izborniku Omarchy (`Super + Space`) i odaberite snimku u koju se želite pokrenuti. Računalo se jednom ponovno pokreće u nju. Ako se sustav ne može pokrenuti dovoljno daleko za to, držite `Space` dok se računalo pokreće da vidite izbornik za pokretanje, u kojem je svaka snimka navedena od najnovije prema najstarijoj, uz svoju verziju sustava Omarchy i datum.
2. **Isprobajte je.** Snimka se pokreće s privremenim slojem na vrhu, pa je možete normalno koristiti, ali sve što promijenite nestaje pri sljedećem ponovnom pokretanju.
3. **Učinite je svojim sustavom.** Kliknite obavijest koja se pojavi kad se prijavite, odaberite _System > Snapshots > Restore This Snapshot_ ili pokrenite `omarchy snapshot restore`. Vraćanje se događa tijekom ponovnog pokretanja računala.

Sustav kakav je bio prije vraćanja ostaje u izborniku za pokretanje kao _Before restore_, a `omarchy snapshot restore backup` vraća ga natrag.

Iz terminala:

| Naredba | Što radi |
| --- | --- |
| `omarchy snapshot list` | Navodi snimke u koje se možete pokrenuti |
| `omarchy snapshot boot 12` | Jednom se ponovno pokreće u snimku 12 |
| `omarchy snapshot restore 12` | Čini snimku 12 sustavom pri sljedećem ponovnom pokretanju |
| `omarchy snapshot restore --cancel` | Predomišljanje prije tog ponovnog pokretanja |

## S Limine

1. **Otvorite izbornik za pokretanje.** Prema zadanim postavkama ostaje skriven, pa pritisnite bilo koju tipku čim se Limine pokrene da ga prikažete.
2. **Pokrenite snimku.** Odaberite snimku u koju se želite pokrenuti na temelju datuma i verzije. Verzija sustava Omarchy u vrijeme snimke prikazana je u donjem lijevom kutu.

![Izbornik za pokretanje Limine s popisom datiranih snimki pod Omarchy](images/snapshots-bootloader.webp)

3. **Učinite je svojim sustavom.** Kad se prijavite, pojavi se obavijest koja vam govori da ste u snimci koja se može pokrenuti. Kliknite je da započnete vraćanje ili pokrenite `omarchy snapshot restore`.

![Obavijest koja govori da ste u snimci i da je trebate vratiti prije ponovnog pokretanja](images/snapshots-restore.webp)

Instalacija s Limine prelazi na systemd-boot kad pokrenete _Setup > Security > Secure Boot_ (pogledajte [Secure Boot](49-security.md#secure-boot)). Taj se prelazak ne može poništiti i briše snimke izrađene prije njega, pa se prvo uvjerite da vam nijedna od njih ne treba.

## Što vraćanje ne dira

Budući da se `/home` ne vraća, dvije vas stvari mogu iznenaditi nakon vraćanja:

- **Vaš direktorij `~/.config` ostaje kakav jest.** Ako se vraćate na raniju verziju knjižnice ili aplikacije koja svoje konfiguracijske datoteke sprema u novijem formatu, to ćete morati riješiti ručno.
- **Omarchyjeva evidencija o tome koje su migracije pokrenute također se čuva.** Živi u vašem početnom direktoriju, pa migracije koje su pokrenute nakon izrade snimke ostaju označene kao dovršene, iako su promjene koje su napravile u korijenskom datotečnom sustavu poništene, a sljedeći `omarchy update` neće ih ponovno pokrenuti. Dakle, ako nakon vraćanja ponovno ažurirate i još uvijek nedostaje nešto što je ranije ažuriranje postavilo, to je vjerojatni razlog.

## Snimke nisu sigurnosne kopije

Snimke štite sustav, a ne vaš rad. Ne uključuju vaš početni direktorij i žive na istom disku kao i sve ostalo, pa ne mogu vratiti datoteku koju ste izbrisali i nestaju ako disk otkaže ili laptop ukradu. Omarchy ne izrađuje sigurnosne kopije vaših datoteka umjesto vas. Morate odabrati način i postaviti ga.

Stvari koje vrijedi sačuvati sve su u vašem početnom direktoriju: vaši dokumenti, slike i projekti, vaše postavke u `~/.config` i vaši ključevi u `~/.ssh`. Tri jednostavna načina za čuvanje druge kopije:

- **Sinkronizacija u oblak.** Instalirajte Dropbox putem _Install > Service > Dropbox_ i držite svoje dokumente u njegovoj mapi. Pogledajte [komercijalne aplikacije i usluge](22-commercial-apps-services.md).
- **Kopiranje na vanjski disk.** Priključite ga i provjerite gdje se pojavljuje u Files. Ako se montira na `/run/media/$USER/Backup`, pokrenite `rsync -a ~/ "/run/media/$USER/Backup/home/"`. Kasnija pokretanja kopiraju izmijenjene datoteke i čuvaju datoteke koje ste izbrisali s laptopa. Koristite šifrirani disk ako kopirate osjetljive datoteke poput SSH ključeva.
- **Kopiranje na drugo računalo.** Isti `rsync` radi preko SSH: `rsync -a ~/Work/ nas:Work/`. Za mapu koju želite kontinuirano zrcaliti dok radite, pogledajte `rsw` u [funkcijama ljuske](28-shell-functions.md).

Kod je najsigurniji kad se pošalje na git remote. Za to koje su datoteke postavki vaše i trebate ih čuvati, pogledajte [dotfiles](44-dotfiles.md).

Koji god odabrali, sigurnosna kopija koja stoji u istoj torbi kao i laptop pokriva samo pola onoga što može poći po zlu.
