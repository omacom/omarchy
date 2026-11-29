# Divkāršās palaišanas instalēšana

Omarchy var instalēt vienā nodalījumā līdzās Windows vai citām instalācijām.

Šī instalēšanas metode pēc noklusējuma joprojām piedāvā nodalījuma LUKS šifrēšanu, tāpēc tā faktiski neatšķiras no instalēšanas visā diskā un vienkārši prasa, lai diskā būtu pieejama brīva vieta.

## Vietas atbrīvošana Windows sistēmā

Lai instalētu līdzās Windows, sākuma izvēlnē ieraksti `disk management` un izvēlies opciju **Create and format hard disk partitions**.

 ![dual-boot-1](images/dual-boot-1.webp)

Atrodi atbilstošo nodalījumu, noklikšķini uz tā ar labo pogu un izvēlies **Shrink Volume**.

![dual-boot-2](images/dual-boot-2.webp)

 Ievadi apjomu, par kādu vēlies samazināt sējumu. Ņem vērā, ka tas būs tavas nākamās Omarchy instalācijas lielums, ieskaitot sāknēšanas nodalījumu.

 ![dual-boot-3](images/dual-boot-3.webp)

Kad būsi pabeidzis, vajadzētu redzēt kaut ko līdzīgu šim, kur 50GB sadaļa ir vieta, kurā šajā piemērā instalēsim Omarchy.

 ![dual-boot-4](images/dual-boot-4.webp)

## Omarchy instalēšana

Omarchy instalēšanas process faktiski ir tāds pats kā parasti. Kad būsi izvēlējies disku, tev tiks piedāvāta opcija **Free space install**. Izvēlies šo opciju, lai netiktu izdzēsts viss disks.

 ![dual-boot-5](images/dual-boot-5.webp)

Pārliecinies, ka viss izskatās labi, un gaidi, līdz instalēšana pabeigsies kā parasti.
 ![dual-boot-6](images/dual-boot-6.webp)

## Citu instalāciju pievienošana sāknēšanas ielādētājam

Kad Omarchy instalēšana būs pabeigta, pamanīsi, ka tagad noklusējuma sāknēšanas ielādētājs ir Limine. Ar to Limine vari pievienot arī opcijas citām instalācijām, piemēram, Windows.

Lai pievienotu citas operētājsistēmas, palaid `limine-scan` un izpildi norādījumus, lai Limine konfigurācijai pievienotu vajadzīgos ierakstus. Sāknēšanas izvēlne pēc noklusējuma paliek paslēpta un pēc vienas sekundes palaiž Omarchy. Lai izvēlētos Windows vai citu ierakstu, nospied jebkuru taustiņu, tiklīdz Limine sāk darboties; kad izvēlne parādās, izmanto bulttaustiņus, lai izvēlētos ierakstu, un nospied Enter. Ja Omarchy palaižas, pirms paspēj nospiest taustiņu, restartē un mēģini vēlreiz.

## Bitlocker

Svarīgi ņemt vērā, ka šī instalēšanas metode nav saderīga ar Bitlocker, jo tas šifrē visu disku, nevis tikai nodalījumu. Ja redzi kļūdu, ka Bitlocker ir iespējots, palaid Windows, dodies uz **Settings -> Privacy & Security -> Device encryption** un izslēdz Bitlocker. Diska atšifrēšana var aizņemt kādu laiku.

 ![dual-boot-7](images/dual-boot-7.webp)

## Windows pārinstalēšana

Ja šis dators tika piegādāts ar Windows, tā produkta atslēga ir saglabāta aparātprogrammatūrā. Palaid `omarchy windows key`, lai to izdrukātu, lai varētu Windows atkal aktivizēt, ja kādreiz to šajā datorā pārinstalēsi.
