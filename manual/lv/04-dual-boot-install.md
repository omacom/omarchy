# Duālā sāknēšana ar Windows

Tu vari instalēt Omarchy līdzās Windows (vai citai OS) tajā pašā diskā un izvēlēties starp tām, kad dators startējas. Omarchy ir nepieciešama tikai nepiešķirta vieta, ko tu izveido, samazinot Windows. Omarchy puse ir šifrēta tieši tāpat kā pilna diska instalācijā, ar LUKS, standarta Linux diska šifrēšanu.

Viss process sastāv no četriem soļiem:

1. Izslēdz [BitLocker](#bitlocker) sistēmā Windows, ja tas ir ieslēgts.
2. [Atbrīvo vietu](#making-space-on-windows), samazinot Windows nodalījumu.
3. [Instalē Omarchy](#installing-omarchy) brīvajā vietā.
4. Sāknēšanas laikā [izvēlies savu OS](#choosing-your-os-at-boot).

Dublē visu, ko nevari atļauties zaudēt, pirms sāc. Nodalījumu izmēru maiņa ir ierasta lieta, bet tā tomēr ir ķirurģija tavam diskam.

## BitLocker

BitLocker ir Windows diska šifrēšana, un Omarchy instalētājs apstājas, ja disks to joprojām izmanto. Tāpēc vispirms to izslēdz:

1. Sistēmā Windows izslēdz BitLocker katram diskdzinim šajā diskā sadaļā **Control Panel > BitLocker Drive Encryption** vai izslēdz **Settings > Privacy & security > Device encryption**.
2. Pagaidi, līdz atšifrēšana ir pabeigta, pirms samazini sējumu.

BitLocker apturēšana šeit ar to nepietiek. (Apturēšana ir tas, ko dari pirms [Secure Boot iestatīšanas](49-security.md#windows-and-bitlocker), kas ir pavisam cits darbs.)

![Windows Settings ar izslēgtu Device encryption](images/dual-boot-7.webp)

## Vietas atbrīvošana sistēmā Windows

1. Ieraksti `disk management` izvēlnē Start un izvēlies opciju **Create and format hard disk partitions**.

   ![Windows izvēlnē Start tiek meklēts "disk management"](images/dual-boot-1.webp)

2. Noklikšķini ar labo peles pogu uz Windows nodalījuma un izvēlies **Shrink Volume**.

   ![Disk Management logā tiek noklikšķināts ar labo peles pogu uz C: nodalījuma un izvēlēts Shrink Volume](images/dual-boot-2.webp)

3. Ievadi apjomu, par kuru vēlies samazināt sējumu. Tas būs tavas nākamās Omarchy instalācijas lielums, ieskaitot tās sāknēšanas nodalījumu.

   ![Dialogs Shrink ar ievadītiem 51200 MB kā samazinājuma apjomu](images/dual-boot-3.webp)

Kad pabeigsi, vajadzētu izskatīties apmēram tā, kur šajā piemērā 50 GB sadaļa ir vieta, kur tiks instalēta Omarchy.

![Disk Management parāda 50 GB nepiešķirtas vietas aiz C: nodalījuma](images/dual-boot-4.webp)

## Omarchy instalēšana

Sāknē no Omarchy USB zibatmiņas un veic instalēšanu tā, kā aprakstīts sadaļā [Omarchy instalēšana](02-getting-started.md). Vienīgā atšķirība ir pēc diska izvēles: tev tiek piedāvāta iespēja **Free space install**. Izvēlies to, lai instalētājs neiztīrītu visu disku.

![Instalētājs ar izvēlētu "Free space install (alongside existing data)"](images/dual-boot-5.webp)

Apstiprini, ka viss izskatās labi, un, kā parasti, pagaidi, līdz instalēšana beidzas.

![Instalētājs lūdz apstiprināt Omarchy instalēšanu 50 GB brīvajā vietā](images/dual-boot-6.webp)

## OS izvēle sāknēšanas laikā

Tas, kā izvēlēties starp Omarchy un Windows, ir atkarīgs no tava sāknētājlādētāja, mazās programmas, kas palaiž operētājsistēmu. Palaid `omarchy boot backend`, lai redzētu, kurš tev ir:

| Tas izdrukā | Kā nokļūt līdz Windows |
| --- | --- |
| `systemd-boot` | Windows sāknēšanas izvēlnē parādās pats no sevis. Ja izvēlne neparādās, turi nospiestu `Space`, kamēr dators startējas. Ja Windows nav sarakstā, tā vietā izvēlies Windows Boot Manager sava datora paša sāknēšanas izvēlnē. |
| `limine` | Palaid `limine-scan`, lai pievienotu Windows izvēlnei. Nospied jebkuru taustiņu, tiklīdz Limine startējas, lai atvērtu izvēlni. |

## BitLocker atkārtota ieslēgšana

Ja vēlāk BitLocker atkal ieslēgsi, palaid Windows no sava datora paša sāknēšanas izvēlnes, nevis no Omarchy izvēlnes. Ja Windows palaiž no Omarchy izvēlnes, tas pieprasa savu BitLocker atkopšanas atslēgu.

Un, ja pēc tam iestatīsi Secure Boot, pirms tam [apturi BitLocker](49-security.md#windows-and-bitlocker).

## Windows pārinstalēšana

Ja šis dators tika piegādāts ar Windows, tā produkta atslēga ir saglabāta programmaparatūrā. Palaid `omarchy windows key`, lai to izdrukātu, tā tu vari atkal aktivizēt Windows, ja kādreiz to šajā datorā pārinstalēsi.
