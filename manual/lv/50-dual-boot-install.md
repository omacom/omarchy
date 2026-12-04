# Instalēšana divkāršās sāknēšanas režīmā

Omarchy var instalēt vienā nodalījumā līdzās Windows vai citām instalācijām.

Šī instalēšanas metode pēc noklusējuma joprojām ietver nodalījuma LUKS šifrēšanu, tāpēc tā būtībā neatšķiras no instalēšanas visā diskā un vienkārši prasa, lai diskā būtu pieejama brīva vieta.

## Vietas atbrīvošana Windows sistēmā

Lai instalētu līdzās Windows, izvēlnē Sākt ierakstiet `disk management` un atlasiet opciju **Izveidot un formatēt cietā diska nodalījumus**.

 ![dual-boot-1](images/dual-boot-1.webp)

Ja Windows izmanto BitLocker, vispirms [izslēdziet to](#bitlocker). Pēc tam ar peles labo pogu noklikšķiniet uz nodalījuma un izvēlieties **Samazināt sējumu**.

![dual-boot-2](images/dual-boot-2.webp)

 Ievadiet apjomu, par kādu vēlaties samazināt sējumu. Ņemiet vērā, ka tas būs jūsu turpmākās Omarchy instalācijas lielums, ieskaitot sāknēšanas nodalījumu.

 ![dual-boot-3](images/dual-boot-3.webp)

Kad būsiet pabeiguši, vajadzētu redzēt kaut ko līdzīgu šim attēlam, kur 50GB sadaļa šajā piemērā ir vieta, kur instalēsim Omarchy.

 ![dual-boot-4](images/dual-boot-4.webp)

## Omarchy instalēšana

Omarchy instalēšanas process būtībā ir tāds pats kā parasti. Pēc diska izvēles jums tiks piedāvāta opcija **Instalēšana brīvajā vietā**. Izvēlieties šo opciju, lai novērstu visa diska dzēšanu.

 ![dual-boot-5](images/dual-boot-5.webp)

Pārbaudiet, vai viss izskatās pareizi, un gaidiet, līdz instalēšana beigsies kā parasti.
 ![dual-boot-6](images/dual-boot-6.webp)

## Operētājsistēmas izvēle sāknēšanas laikā

Palaidiet `omarchy-boot-backend`, lai redzētu, kura sāknēšanas izvēlne jums ir:

- **`systemd-boot`:** Windows izvēlnē parādās pats. Ja izvēlne neparādās, datora palaišanas laikā turiet nospiestu `Space`. Ja Windows nav sarakstā, tā vietā izvēlieties Windows Boot Manager sava datora sāknēšanas izvēlnē.
- **`limine`:** Palaidiet `limine-scan`, lai pievienotu Windows izvēlnei. Nospiediet jebkuru taustiņu, tiklīdz Limine sāk darboties, lai atvērtu izvēlni.

## BitLocker

Instalētājs apstājas, ja disks joprojām izmanto BitLocker. Windows sistēmā izslēdziet BitLocker katram diskam šajā diskā sadaļā **Vadības panelis > BitLocker Drive Encryption** vai izslēdziet **Iestatījumi > Konfidencialitāte un drošība > Ierīces šifrēšana**. Pirms sējuma samazināšanas pagaidiet, līdz atšifrēšana ir pabeigta. Ar BitLocker apturēšanu nepietiek.

 ![dual-boot-7](images/dual-boot-7.webp)

Ja vēlāk BitLocker atkal ieslēgsiet, pirms Secure Boot iestatīšanas [apturiet to](48-security.md#windows-and-bitlocker).

## Windows pārinstalēšana

Ja šis dators tika piegādāts ar Windows, tā produkta atslēga ir saglabāta aparātprogrammatūrā. Palaidiet `omarchy windows key`, lai to izdrukātu, lai varētu Windows atkal aktivizēt, ja kādreiz to šajā datorā pārinstalēsiet.
