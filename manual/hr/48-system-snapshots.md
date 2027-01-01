# Snimke sustava

Snimka je spremljena kopija vašeg sustava u koju se možete ponovno pokrenuti kad se nešto pokvari. Omarchy automatski stvara jednu prije svakog ažuriranja, pa loše ažuriranje nikad nije udaljenije od jednog ponovnog pokretanja da bi se poništilo. Vlastitu možete stvoriti u bilo kojem trenutku pomoću `omarchy snapshot create`.

Snimka obuhvaća sustav, a ne vaše datoteke. Vraća korijenski datotečni sustav, gdje žive operacijski sustav i njegovi paketi, ali ne i `/home`. Zato je to rješenje za pokvareno ažuriranje sustava, a ne način za oporavak izgubljenih osobnih datoteka. Za to vam treba vlastita sigurnosna kopija: pogledajte [snimke nisu sigurnosne kopije](#snapshots-are-not-backups).

## Koji bootloader imate?

Bootloader je mali program koji pokreće Omarchy kad se računalo uključi, a to je i mjesto gdje se snimke navode pri pokretanju. Omarchy koristi jedan od dva, a koraci se razlikuju. Pokrenite `omarchy boot backend` da vidite koji imate:

| Ispisuje | Imate | Nalazi se na |
| --- | --- | --- |
| `systemd-boot` | systemd-boot | Novim UEFI instalacijama |
| `limine` | Limine | Starijim instalacijama, BIOS računalima i Intel Mac računalima |

## Sa systemd-boot

1. **Pokrenite snimku.** Odaberite _Sustav > Snimke_ u izborniku Omarchy (`Super + Space`) i odaberite snimku u koju se želite pokrenuti. Računalo se jednom ponovno pokreće u nju. Ako se sustav ne pokrene dovoljno daleko za to, držite `Space` dok se računalo pokreće da biste vidjeli izbornik za pokretanje, gdje je svaka snimka navedena od najnovije prema najstarijoj, sa svojom verzijom Omarchy i datumom.
2. **Isprobajte je.** Snimka se pokreće s privremenim slojem na vrhu, pa je možete koristiti kao i obično, ali sve što promijenite nestaje pri sljedećem ponovnom pokretanju.
3. **Učinite je svojim sustavom.** Kliknite obavijest koja se pojavi kad se prijavite, odaberite _Sustav > Snimke > Vrati ovu snimku_ ili pokrenite `omarchy snapshot restore`. Vraćanje se događa dok se računalo ponovno pokreće.

Sustav kakav je bio prije vraćanja ostaje u izborniku za pokretanje kao _Prije vraćanja_, a `omarchy snapshot restore backup` vraća ga natrag.

Iz terminala:

| Naredba | Što radi |
| --- | --- |
| `omarchy snapshot list` | Navodi snimke koje možete pokrenuti |
| `omarchy snapshot boot 12` | Jednom se ponovno pokreće u snimku 12 |
| `omarchy snapshot restore 12` | Čini snimku 12 sustavom pri sljedećem ponovnom pokretanju |
| `omarchy snapshot restore --cancel` | Omogućuje vam da se predomislite prije tog ponovnog pokretanja |

## S Limine

1. **Otvorite izbornik za pokretanje.** Prema zadanim postavkama ostaje skriven, pa pritisnite bilo koju tipku čim se Limine pokrene da ga prikažete.
2. **Pokrenite snimku.** Odaberite snimku u koju se želite pokrenuti na temelju datuma i verzije. Verzija Omarchy u vrijeme snimke prikazana je u donjem lijevom kutu.

   ![Izbornik za pokretanje Limine s popisom datiranih snimki pod Omarchy](images/snapshots-bootloader.webp)

3. **Učinite je svojim sustavom.** Kad se prijavite, pojavit će se obavijest koja vam govori da ste u snimci koja se može pokrenuti. Kliknite je da biste započeli vraćanje ili pokrenite `omarchy snapshot restore`.

   ![Obavijest koja kaže da ste u snimci i da je trebate vratiti prije ponovnog pokretanja](images/snapshots-restore.webp)

Instalacija s Limine prelazi na systemd-boot kad pokrenete _Postavljanje > Sigurnost > Secure Boot_ (pogledajte [Secure Boot](49-security.md#secure-boot)). Taj se prelazak ne može poništiti i briše snimke stvorene prije njega, pa se najprije uvjerite da vam nijedna od njih ne treba.

## Što vraćanje ne dira

Budući da se `/home` ne vraća, dvije vas stvari nakon vraćanja mogu iznenaditi:

- **Vaš direktorij `~/.config` ostaje kakav jest.** Ako se vraćate na raniju verziju biblioteke ili aplikacije koja svoje konfiguracijske datoteke pohranjuje u novijem formatu, to ćete morati riješiti ručno.
- **Ostaje i Omarchyjeva evidencija o tome koje su migracije pokrenute.** Ona živi u vašem početnom direktoriju, pa migracije koje su pokrenute nakon stvaranja snimke ostaju označene kao dovršene, iako su promjene koje su napravile u korijenskom datotečnom sustavu poništene, a sljedeći `omarchy update` neće ih ponovno pokrenuti. Dakle, ako nakon vraćanja ponovno ažurirate i nešto što je ranije ažuriranje postavilo i dalje nedostaje, to je vjerojatni razlog.

## Snimke nisu sigurnosne kopije

Snimke štite sustav, a ne vaš rad. Ne uključuju vaš početni direktorij i žive na istom disku kao i sve ostalo, pa ne mogu vratiti datoteku koju ste izbrisali, a nestaju ako disk otkaže ili laptop bude ukraden. Omarchy ne stvara sigurnosne kopije vaših datoteka umjesto vas. Morate odabrati način i postaviti ga.

Sve što vrijedi sačuvati nalazi se u vašem početnom direktoriju: vaši dokumenti, slike i projekti, vaše postavke u `~/.config` i vaši ključevi u `~/.ssh`. Tri jednostavna načina da zadržite drugu kopiju:

- **Sinkronizirajte s oblakom.** Instalirajte Dropbox pomoću _Instaliraj > Usluga > Dropbox_ i držite svoje dokumente u njegovoj mapi. Pogledajte [komercijalne aplikacije i usluge](22-commercial-apps-services.md).
- **Kopirajte na vanjski disk.** Priključite ga i provjerite gdje se pojavljuje u Files. Ako se montira na `/run/media/$USER/Backup`, pokrenite `rsync -a ~/ "/run/media/$USER/Backup/home/"`. Kasnija pokretanja kopiraju izmijenjene datoteke i zadržavaju datoteke koje ste izbrisali s laptopa. Koristite šifrirani disk ako kopirate osjetljive datoteke kao što su SSH ključevi.
- **Kopirajte na drugo računalo.** Isti `rsync` radi preko SSH: `rsync -a ~/Work/ nas:Work/`. Za mapu koju želite neprekidno zrcaliti dok radite, pogledajte `rsw` u [funkcijama ljuske](28-shell-functions.md).

Kod je najsigurniji kad ga gurnete na git udaljeni repozitorij. Za to koje su datoteke s postavkama vaše i trebate ih zadržati, pogledajte [dotfiles](44-dotfiles.md).

Što god odabrali, sigurnosna kopija koja stoji u istoj torbi kao i laptop pokriva samo polovicu onoga što može poći po zlu.
