# Instantanee de sistem

Creăm instantanee automat la fiecare actualizare Omarchy, dar dacă vrei să creezi una proprie, poți folosi `omarchy-snapshot create`.

Modul în care pornești și restaurezi o instantanee depinde de bootloader-ul cu care pornește mașina ta. Instalările noi UEFI folosesc systemd-boot; instalările mai vechi, mașinile BIOS și Mac-urile Intel folosesc Limine. `omarchy-boot-backend` îți spune pe care îl ai. O instalare mai veche trece la systemd-boot atunci când rulezi _Setup > Security > Secure Boot_ (vezi [Secure Boot](48-security.md#secure-boot)). Această trecere nu poate fi anulată și șterge instantaneele realizate înaintea ei, așa că asigură-te mai întâi că nu ai nevoie de niciuna dintre ele.

## Cu systemd-boot

Alege _Sistem > Instantanee_ în meniul Omarchy și selectează instantaneea în care vrei să pornești. Mașina repornește o singură dată în ea. Sau ține apăsat Space în timp ce mașina pornește pentru a vedea meniul de pornire, unde fiecare instantanee este listată cu cea mai nouă prima, împreună cu versiunea Omarchy și data ei.

O instantanee pornește cu un strat temporar deasupra, așa că o poți folosi normal, dar orice modifici dispare la următoarea repornire. Pentru a o păstra, fă-o sistemul tău: dă clic pe notificarea care apare când te autentifici, alege _Sistem > Instantanee > Restaurează această instantanee_ sau rulează `omarchy-snapshot restore`. Restaurarea are loc în timp ce mașina repornește. Sistemul așa cum era înainte rămâne în meniul de pornire ca _Înainte de restaurare_, iar `omarchy-snapshot restore backup` îl readuce.

Din terminal:

- `omarchy-snapshot list` enumeră instantaneele în care poți porni;
- `omarchy-snapshot boot 12` repornește o singură dată în instantaneea 12;
- `omarchy-snapshot restore 12` face din instantaneea 12 sistemul la următoarea repornire, iar `omarchy-snapshot restore --cancel` te răzgândește înainte de acea repornire.

## Cu Limine

Pentru a porni și restaura o instantanee, o selectezi din bootloader-ul Limine. Meniul de pornire rămâne ascuns implicit, așa că apasă orice tastă imediat ce pornește Limine pentru a-l afișa.

Din acel ecran, alege instantaneea în care vrei să pornești în funcție de dată și versiune. Versiunea Omarchy de la momentul instantaneei poate fi văzută în colțul din stânga jos.

 ![snapshots-bootloader](images/snapshots-bootloader.webp)

Când ajungi în interior, va apărea o notificare care te anunță că te afli într-o instantanee bootabilă și, dacă dai clic pe ea, va începe procesul de restaurare. Alternativ, poți utiliza `omarchy-snapshot restore`.

 ![snapshots-restore](images/snapshots-restore.webp)

## Ce acoperă o restaurare

O restaurare readuce sistemul de fișiere rădăcină, dar nu și `/home`. Așa că funcționează pentru anularea unei actualizări de sistem defectuoase, dar nu pentru recuperarea fișierelor personale pierdute.

Asta înseamnă, de asemenea, că directorul tău `~/.config` este păstrat ca atare. Așa că, dacă revii la o versiune mai veche a unei biblioteci sau a unei aplicații care stochează fișiere de configurare într-un format nou, va trebui să rezolvi manual acest lucru.

Același lucru este valabil și pentru evidența proprie a Omarchy privind migrările care au rulat deja: aceasta se află în directorul tău personal, așa că supraviețuiește restaurării. Migrările care au rulat după realizarea instantaneei rămân marcate ca finalizate, chiar dacă modificările pe care le-au făcut în sistemul de fișiere rădăcină au fost anulate, iar următoarea `omarchy update` nu le va rula din nou. Așa că, dacă actualizezi din nou după o restaurare și încă lipsește ceva ce configurase o actualizare anterioară, acesta este motivul probabil.
