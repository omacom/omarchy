# Snimke sustava

Automatski stvaramo snimke pri svakoj nadogradnji Omarchyja, ali ako želite stvoriti vlastitu, možete upotrijebiti `omarchy-snapshot create`.

Način na koji pokrećete i vraćate snimku ovisi o pokretaču sustava s kojim se vaše računalo pokreće. Nove UEFI instalacije koriste systemd-boot; starije instalacije, BIOS računala i Intel Macovi koriste Limine. `omarchy-boot-backend` govori vam koji imate. Starija instalacija prelazi na systemd-boot kada pokrenete _Setup > Security > Secure Boot_ (pogledajte [Secure Boot](48-security.md#secure-boot)). Taj se prijelaz ne može poništiti i briše snimke snimljene prije njega, pa se najprije uvjerite da vam nijedna od njih ne treba.

## Uz systemd-boot

U izborniku Omarchy odaberite _System > Snapshots_ i odaberite snimku u koju se želite pokrenuti. Računalo se jednom ponovno pokreće u nju. Ili držite Space dok se računalo pokreće da biste vidjeli izbornik za pokretanje, u kojem je svaka snimka navedena od najnovije prema najstarijoj, sa svojom verzijom Omarchyja i datumom.

Snimka se pokreće s privremenim slojem na vrhu, pa je možete koristiti kao i obično, ali sve što promijenite nestaje pri sljedećem ponovnom pokretanju. Da biste je zadržali, učinite je svojim sustavom: kliknite obavijest koja se pojavi kada se prijavite, odaberite _System > Snapshots > Restore This Snapshot_ ili pokrenite `omarchy-snapshot restore`. Vraćanje se događa dok se računalo ponovno pokreće. Sustav kakav je bio prije ostaje u izborniku za pokretanje kao _Before restore_, a `omarchy-snapshot restore backup` vraća ga natrag.

Iz terminala:

- `omarchy-snapshot list` navodi snimke u koje se možete pokrenuti;
- `omarchy-snapshot boot 12` jednom se ponovno pokreće u snimku 12;
- `omarchy-snapshot restore 12` čini snimku 12 sustavom pri sljedećem ponovnom pokretanju, a `omarchy-snapshot restore --cancel` poništava vašu odluku prije tog ponovnog pokretanja.

## Uz Limine

Da biste pokrenuli i vratili snimku, odabirete je iz pokretača sustava Limine. Izbornik za pokretanje prema zadanim postavkama ostaje skriven, pa pritisnite bilo koju tipku čim se Limine pokrene da biste ga prikazali.

Na tom zaslonu odaberite snimku u koju se želite pokrenuti na temelju datuma i verzije. Verzija Omarchyja u vrijeme snimke vidi se u donjem lijevom kutu.

 ![snapshots-bootloader](images/snapshots-bootloader.webp)

Kada stignete unutra, pojavit će se skočna obavijest koja vas obavještava da ste u snimci koju je moguće pokrenuti i, ako je kliknete, započet će postupak vraćanja. Alternativno možete upotrijebiti `omarchy-snapshot restore`.

 ![snapshots-restore](images/snapshots-restore.webp)

## Što vraćanje obuhvaća

Vraćanje vraća vaš korijenski datotečni sustav, ali ne i vaš `/home`. Zato funkcionira za vraćanje pokvarene nadogradnje sustava, ali ne i za oporavak izgubljenih osobnih datoteka.

To također znači da vaš direktorij `~/.config` ostaje kakav jest. Pa ako se vraćate na raniju verziju biblioteke ili aplikacije koja pohranjuje konfiguracijske datoteke u novom formatu, to ćete morati riješiti ručno.

Isto vrijedi i za Omarchyjevu vlastitu evidenciju o tome koje su migracije već pokrenute: ona živi u vašem početnom direktoriju, pa preživljava vraćanje. Migracije koje su pokrenute nakon što je snimka snimljena ostaju označene kao dovršene, iako su promjene koje su napravile u korijenskom datotečnom sustavu vraćene, i sljedeći `omarchy update` neće ih ponovno pokrenuti. Pa ako nakon vraćanja ponovno nadogradite i još uvijek nedostaje nešto što je ranija nadogradnja postavila, to je vjerojatan razlog.
