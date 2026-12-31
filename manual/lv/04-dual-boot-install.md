# Dubultā sāknēšana ar Windows

Jūs varat instalēt Omarchy blakus Windows (vai citai OS) tajā pašā diskā un izvēlēties starp tām, kad dators startējas. Omarchy nepieciešama tikai nepiešķirta vieta, kuru izveidojat, samazinot Windows. Omarchy puse ir šifrēta tieši tāpat kā pilna diska instalācijā ar LUKS, standarta Linux diska šifrēšanu.

Viss process sastāv no četriem soļiem:

1. Izslēdziet [BitLocker](#bitlocker) operētājsistēmā Windows, ja tas ir ieslēgts.
2. [Atbrīvojiet vietu](#making-space-on-windows), samazinot Windows nodalījumu.
3. [Instalējiet Omarchy](#installing-omarchy) brīvajā vietā.
4. [Izvēlieties savu OS](#choosing-your-os-at-boot) sāknēšanas laikā.

Pirms sākat, izveidojiet dublējumu visam, ko nevarat atļauties zaudēt. Nodalījumu izmēru maiņa ir ierasta darbība, taču tā joprojām ir jūsu diska operācija.

## BitLocker

BitLocker ir Windows diska šifrēšana, un Omarchy instalētājs apstājas, ja disks to joprojām izmanto. Tāpēc vispirms to izslēdziet:

1. Operētājsistēmā Windows izslēdziet BitLocker katram diskam šajā diskā sadaļā **Control Panel > BitLocker Drive Encryption** vai izslēdziet **Settings > Privacy & security > Device encryption**.
2. Uzgaidiet, līdz atšifrēšana ir pabeigta, pirms samazināt sējumu.

BitLocker apturēšana šeit nav pietiekama. (Apturēšana ir tas, ko darāt pirms [Secure Boot iestatīšanas](49-security.md#windows-and-bitlocker), kas ir cits darbs.)

![Windows iestatījumi ar izslēgtu Device encryption](images/dual-boot-7.webp)

## Vietas atbrīvošana operētājsistēmā Windows

1. Ierakstiet `disk management` izvēlnē Start un atlasiet opciju **Create and format hard disk partitions**.

![Windows sākuma izvēlnē tiek meklēts "disk management"](images/dual-boot-1.webp)

2. Ar peles labo pogu noklikšķiniet uz Windows nodalījuma un izvēlieties **Shrink Volume**.

![Ar peles labo pogu tiek noklikšķināts uz C: nodalījuma programmā Disk Management un izvēlēts Shrink Volume](images/dual-boot-2.webp)

3. Ievadiet apjomu, par kādu vēlaties samazināt sējumu. Tas būs jūsu nākamās Omarchy instalācijas lielums, ieskaitot tās sāknēšanas nodalījumu.

![Dialogs Shrink ar ievadītiem 51200 MB kā samazinājuma apjomu](images/dual-boot-3.webp)

Kad esat pabeidzis, jums vajadzētu redzēt kaut ko līdzīgu, kur 50GB sadaļa šajā piemērā ir vieta, kur tiks instalēta Omarchy.

![Disk Management rāda 50 GB nepiešķirtas vietas pēc C: nodalījuma](images/dual-boot-4.webp)

## Omarchy instalēšana

Sāknējiet no Omarchy USB atmiņas un veiciet instalēšanu, kā aprakstīts sadaļā [Omarchy instalēšana](02-getting-started.md). Vienīgā atšķirība rodas pēc tam, kad esat atlasījis savu disku: jums tiek piedāvāta opcija **Free space install**. Atlasiet to, lai neļautu instalētājam izdzēst visu disku.

![Instalētājs ar atlasītu opciju "Free space install (alongside existing data)"](images/dual-boot-5.webp)

Apstipriniet, ka viss izskatās labi, un gaidiet, līdz instalēšana pabeidzas kā parasti.

![Instalētājs lūdz apstiprināt Omarchy instalēšanu 50 GB brīvajā vietā](images/dual-boot-6.webp)

## OS izvēle sāknēšanas laikā

Tas, kā izvēlaties starp Omarchy un Windows, ir atkarīgs no jūsu sāknēšanas ielādētāja — mazās programmas, kas startē operētājsistēmu. Palaidiet `omarchy boot backend`, lai redzētu, kurš jums ir:

| Ko tas izvada | Kā nokļūt līdz Windows |
| --- | --- |
| `systemd-boot` | Windows sāknēšanas izvēlnē parādās pati no sevis. Ja izvēlne neparādās, turiet nospiestu `Space`, kamēr dators startējas. Ja Windows nav sarakstā, tā vietā izvēlieties Windows Boot Manager sava datora sāknēšanas izvēlnē. |
| `limine` | Palaidiet `limine-scan`, lai pievienotu Windows izvēlnei. Nospiediet jebkuru taustiņu, tiklīdz startējas Limine, lai atvērtu izvēlni. |

## BitLocker atkārtota ieslēgšana

Ja vēlāk atkal ieslēdzat BitLocker, startējiet Windows no sava datora sāknēšanas izvēlnes, nevis no Omarchy izvēlnes. Startējot no Omarchy izvēlnes, Windows pieprasa savu BitLocker atkopšanas atslēgu.

Un, ja pēc tam iestatāt Secure Boot, pirms tam [apturiet BitLocker](49-security.md#windows-and-bitlocker).

## Windows pārinstalēšana

Ja šis dators tika piegādāts ar Windows, tā produkta atslēga ir saglabāta aparātprogrammatūrā. Palaidiet `omarchy windows key`, lai to izdrukātu, lai varētu atkal aktivizēt Windows, ja kādreiz to pārinstalēsiet šajā datorā.
