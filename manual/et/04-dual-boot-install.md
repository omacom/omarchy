# Kaksikkäivitus Windowsiga

Saad paigaldada Omarchy Windowsi (või mõne muu operatsioonisüsteemi) kõrvale samale kettale ja valida nende vahel, kui arvuti käivitub. Omarchy vajab ainult jaotamata ruumi, mille saad, kui kahandad Windowsi partitsiooni. Omarchy pool krüpteeritakse täpselt samamoodi nagu kogu ketta paigalduse puhul, LUKS-iga, mis on Linuxi standardne kettakrüpteering.

Kogu asi koosneb neljast sammust:

1. Lülita Windowsis [BitLocker](#bitlocker) välja, kui see on sisse lülitatud.
2. [Tee ruumi](#making-space-on-windows), kahandades Windowsi partitsiooni.
3. [Paigalda Omarchy](#installing-omarchy) vabasse ruumi.
4. [Vali oma operatsioonisüsteem](#choosing-your-os-at-boot) käivitamisel.

Varunda enne alustamist kõik, mille kaotamist sa endale lubada ei saa. Partitsioonide suuruse muutmine on rutiinne töö, aga see on siiski sinu ketta opereerimine.

## BitLocker

BitLocker on Windowsi kettakrüpteering ja Omarchy paigaldusprogramm peatub, kui ketas seda endiselt kasutab. Nii et lülita see esmalt välja:

1. Lülita Windowsis selle ketta iga ketta puhul BitLocker välja asukohas **Juhtpaneel > BitLocker Drive Encryption** või lülita välja **Seaded > Privaatsus ja turve > Seadme krüpteerimine**.
2. Oota, kuni dekrüpteerimine on lõppenud, enne kui köidet kahandad.

BitLockeri ajutisest peatamisest siin ei piisa. (Ajutine peatamine on see, mida teed enne [Secure Booti seadistamist](49-security.md#windows-and-bitlocker), mis on teine töö.)

![Windowsi seaded, kus seadme krüpteerimine on välja lülitatud](images/dual-boot-7.webp)

## Ruumi tegemine Windowsis

1. Sisesta Start-menüüsse `disk management` ja vali suvand **Kõvaketta partitsioonide loomine ja vormindamine**.

   ![Windowsi Start-menüüs otsitakse teksti "disk management"](images/dual-boot-1.webp)

2. Tee Windowsi partitsioonil paremklõps ja vali **Kahanda köidet**.

   ![Paremklõps C: partitsioonil kettahalduses ja valitakse Kahanda köidet](images/dual-boot-2.webp)

3. Sisesta maht, mille võrra soovid köidet kahandada. Sellest saab sinu tulevase Omarchy paigalduse suurus koos selle alglaadimispartitsiooniga.

   ![Kahandamise dialoog, kuhu on sisestatud kahandamise mahuks 51200 MB](images/dual-boot-3.webp)

Kui oled lõpetanud, peaksid nägema midagi sellist, kus 50GB osa on selles näites koht, kuhu Omarchy paigaldatakse.

![Kettahaldus kuvab C: partitsiooni järel 50 GB jaotamata ruumi](images/dual-boot-4.webp)

## Omarchy paigaldamine

Käivita arvuti Omarchy USB-mälupulgalt ja läbi paigaldusprogramm nagu jaotises [Omarchy paigaldamine](02-getting-started.md). Ainus erinevus tuleb pärast ketta valimist: sulle antakse suvand **Paigaldus vabasse ruumi**. Vali see, et paigaldusprogramm ei kustutaks kogu ketast.

![Paigaldusprogramm, kus on valitud "Paigaldus vabasse ruumi (olemasolevate andmete kõrvale)"](images/dual-boot-5.webp)

Kinnita, et kõik näeb hea välja, ja oota, kuni paigaldus tavapäraselt lõpeb.

![Paigaldusprogramm küsib kinnitust Omarchy paigaldamiseks 50 GB vabasse ruumi](images/dual-boot-6.webp)

## Operatsioonisüsteemi valimine käivitamisel

See, kuidas valid Omarchy ja Windowsi vahel, sõltub sinu alglaadurist, väikesest programmist, mis operatsioonisüsteemi käivitab. Käivita `omarchy boot backend`, et näha, milline sul on:

| Mida see väljastab | Kuidas Windowsini jõuda |
| --- | --- |
| `systemd-boot` | Windows ilmub alglaadimismenüüsse iseenesest. Kui menüüd ei ilmu, hoia arvuti käivitumise ajal all klahvi `Space`. Kui Windowsit loendis ei ole, vali selle asemel oma arvuti enda alglaadimismenüüst Windows Boot Manager. |
| `limine` | Käivita `limine-scan`, et lisada Windows menüüsse. Vajuta menüü avamiseks kohe Limine käivitumisel suvalist klahvi. |

## BitLockeri uuesti sisselülitamine

Kui lülitad BitLockeri hiljem uuesti sisse, käivita Windows Omarchy menüü asemel oma arvuti enda alglaadimismenüüst. Omarchy menüüst käivitatuna küsib Windows oma BitLockeri taastevõtit.

Ja kui seadistad hiljem Secure Booti, [peata BitLocker ajutiselt](49-security.md#windows-and-bitlocker), enne kui seda teed.

## Windowsi uuesti paigaldamine

Kui see arvuti tuli koos Windowsiga, on selle tootevõti salvestatud püsivarasse. Käivita `omarchy windows key`, et see välja trükkida, nii saad Windowsi uuesti aktiveerida, kui selle kunagi sellesse masinasse uuesti paigaldad.
