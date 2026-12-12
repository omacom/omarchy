# Topeltkäivitus koos Windowsiga

Saad installida Omarchy samale kettale Windowsi (või mõne muu operatsioonisüsteemi) kõrvale ja valida nende vahel arvuti käivitamisel. Omarchy vajab ainult jaotamata ruumi, mille lood Windowsi kahandades. Omarchy pool on krüptitud täpselt nagu kogu ketta installi puhul, kasutades LUKS-i, standardset Linuxi kettakrüptimist.

Kogu asi koosneb neljast sammust:

1. Lülita Windowsis [BitLocker](#bitlocker) välja, kui see on sisse lülitatud.
2. [Loo ruumi](#making-space-on-windows) Windowsi partitsiooni kahandades.
3. [Installi Omarchy](#installing-omarchy) vabasse ruumi.
4. [Vali oma operatsioonisüsteem](#choosing-your-os-at-boot) käivitamisel.

Tee enne alustamist varukoopia kõigest, mille kaotamist sa endale lubada ei saa. Partitsioonide suuruse muutmine on rutiinne, kuid see on ikkagi operatsioon sinu kettal.

## BitLocker

BitLocker on Windowsi kettakrüptimine ja Omarchy installer peatub, kui ketas seda endiselt kasutab. Nii et lülita see esmalt välja:

1. Lülita Windowsis selle ketta iga ketta puhul BitLocker välja jaotises **Control Panel > BitLocker Drive Encryption** või lülita välja **Settings > Privacy & security > Device encryption**.
2. Oota, kuni dekrüptimine on lõppenud, enne kui köidet kahandad.

BitLockeri peatamisest siin ei piisa. (Peatamine on see, mida teed enne [Secure Booti seadistamist](49-security.md#windows-and-bitlocker), mis on teine töö.)

![Windowsi sätted, kus Device encryption on välja lülitatud](images/dual-boot-7.webp)

## Ruumi tegemine Windowsis

1. Tipi Start-menüüsse `disk management` ja vali suvand **Create and format hard disk partitions**.

![Windowsi Start-menüüst otsitakse teksti "disk management"](images/dual-boot-1.webp)

2. Tee Windowsi partitsioonil paremklõps ja vali **Shrink Volume**.

![C: partitsioonil tehakse Disk Managementis paremklõps ja valitakse Shrink Volume](images/dual-boot-2.webp)

3. Sisesta maht, mille võrra soovid köidet kahandada. See jääb sinu tulevase Omarchy installi suuruseks, sealhulgas selle alglaadimispartitsioon.

![Kahandamise dialoog, kuhu on kahandamise mahuks sisestatud 51200 MB](images/dual-boot-3.webp)

Kui oled lõpetanud, peaksid nägema midagi sellist, kus 50 GB suurune osa on selles näites koht, kuhu Omarchy installitakse.

![Disk Management näitab C: partitsiooni järel 50 GB jaotamata ruumi](images/dual-boot-4.webp)

## Omarchy installimine

Käivita Omarchy USB-mälupulgalt ja läbi installer samamoodi nagu jaotises [Omarchy installimine](02-getting-started.md). Ainus erinevus tuleb pärast ketta valimist: sulle antakse võimalus **Free space install**. Vali see, et installer ei kustutaks kogu ketast.

![Installer, kus on valitud "Free space install (alongside existing data)"](images/dual-boot-5.webp)

Veendu, et kõik näeb hea välja, ja oota, kuni install tavapäraselt lõpeb.

![Installer küsib kinnitust Omarchy installimiseks 50 GB vabasse ruumi](images/dual-boot-6.webp)

## Operatsioonisüsteemi valimine käivitamisel

See, kuidas valid Omarchy ja Windowsi vahel, sõltub sinu alglaadurist, väikesest programmist, mis käivitab operatsioonisüsteemi. Käivita `omarchy boot backend`, et näha, kumb sul on:

| Mida see väljastab | Kuidas Windowsini jõuda |
| --- | --- |
| `systemd-boot` | Windows ilmub alglaadimismenüüsse iseenesest. Kui menüü ei ilmu, hoia arvuti käivitumisel all klahvi `Space`. Kui Windowsit loendis pole, vali selle asemel oma arvuti enda alglaadimismenüüst Windows Boot Manager. |
| `limine` | Käivita Windowsi menüüsse lisamiseks `limine-scan`. Menüü avamiseks vajuta Limine käivitumisel kohe suvalist klahvi. |

## BitLockeri uuesti sisselülitamine

Kui lülitad BitLockeri hiljem uuesti sisse, käivita Windows Omarchy menüü asemel oma arvuti enda alglaadimismenüüst. Omarchy menüüst käivitatuna küsib Windows oma BitLockeri taastevõtit.

Ja kui seadistad hiljem Secure Booti, [peata BitLocker](49-security.md#windows-and-bitlocker) enne seda.

## Windowsi uuesti installimine

Kui see arvuti tarniti koos Windowsiga, on selle tootevõti salvestatud püsivarasse. Käivita selle väljatrükkimiseks `omarchy windows key`, et saaksid Windowsi uuesti aktiveerida, kui selle kunagi sellesse masinasse uuesti installid.
