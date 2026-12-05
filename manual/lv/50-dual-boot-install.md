# Instalēšana ar divkāršu sāknēšanu

Omarchy var instalēt vienā nodalījumā blakus Windows vai citām instalācijām.

Šī instalēšanas metode nodalījumu joprojām šifrē ar LUKS, tāpēc tā faktiski neatšķiras no instalēšanas visā diskā un vienkārši prasa, lai diskā būtu pieejama brīva vieta.

## Vietas atbrīvošana Windows sistēmā

Lai instalētu blakus Windows, sākuma izvēlnē ieraksti `disk management` un izvēlies opciju **Create and format hard disk partitions**.

 ![dual-boot-1](images/dual-boot-1.webp)

Ja Windows izmanto BitLocker, vispirms [izslēdz to](#bitlocker). Pēc tam ar peles labo pogu noklikšķini uz nodalījuma un izvēlies **Shrink Volume**.

![dual-boot-2](images/dual-boot-2.webp)

 Ievadi lielumu, par cik vēlies samazināt sējumu. Ņem vērā, ka tas būs tavas nākotnes Omarchy instalācijas lielums, ieskaitot sāknēšanas nodalījumu.

 ![dual-boot-3](images/dual-boot-3.webp)

Kad esi pabeidzis, tev vajadzētu redzēt kaut ko līdzīgu šim, kur 50GB sadaļa šajā piemērā ir vieta, kur instalēsim Omarchy.

 ![dual-boot-4](images/dual-boot-4.webp)

## Omarchy instalēšana

Omarchy instalēšanas process faktiski ir tāds pats kā parasti. Pēc diska izvēles tev tiks piedāvāta opcija **Free space install**. Izvēlies šo opciju, lai novērstu visa diska dzēšanu.

 ![dual-boot-5](images/dual-boot-5.webp)

Apstiprini, ka viss izskatās labi, un gaidi, līdz instalēšana pabeidzas kā parasti.
 ![dual-boot-6](images/dual-boot-6.webp)

## Sistēmas izvēle sāknēšanas laikā

Palaid `omarchy-boot-backend`, lai redzētu, kura sāknēšanas izvēlne tev ir:

- **`systemd-boot`:** Windows izvēlnē parādās pati no sevis. Ja izvēlne neparādās, datora startēšanas laikā turi nospiestu `Space`. Ja Windows nav sarakstā, tā vietā izvēlies Windows Boot Manager sava datora paša sāknēšanas izvēlnē.
- **`limine`:** Palaid `limine-scan`, lai pievienotu Windows izvēlnei. Tiklīdz Limine startējas, nospied jebkuru taustiņu, lai atvērtu izvēlni.

## BitLocker

Instalētājs apstājas, ja disks joprojām izmanto BitLocker. Windows sistēmā izslēdz BitLocker katram šī diska diskdzinim sadaļā **Control Panel > BitLocker Drive Encryption** vai izslēdz **Settings > Privacy & security > Device encryption**. Pagaidi, līdz atšifrēšana ir pabeigta, pirms samazini sējumu. Ar BitLocker apturēšanu nepietiek.

 ![dual-boot-7](images/dual-boot-7.webp)

Ja vēlāk BitLocker ieslēdz atpakaļ, startē Windows no sava datora paša sāknēšanas izvēlnes, nevis no Omarchy izvēlnes. Startējot no Omarchy izvēlnes, Windows prasa savu BitLocker atkopšanas atslēgu. Un [apturi BitLocker](48-security.md#windows-and-bitlocker) pirms Secure Boot iestatīšanas.

## Windows pārinstalēšana

Ja šis dators tika piegādāts ar Windows, tā produkta atslēga ir saglabāta aparātprogrammatūrā. Palaid `omarchy windows key`, lai to izdrukātu, lai varētu Windows atkal aktivizēt, ja kādreiz to pārinstalēsi šajā datorā.
