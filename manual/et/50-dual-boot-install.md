# Topeltkäivitusega paigaldus

Sa saad paigaldada Omarchy ühele partitsioonile Windowsi või muude paigalduste kõrvale.

See paigaldusviis krüpteerib partitsiooni ikkagi LUKS-iga, seega ei erine see tegelikult kogu ketta paigaldusest ja nõuab lihtsalt, et kettal oleks vaba ruumi.

## Ruumi tegemine Windowsis

Windowsi kõrvale paigaldamiseks kirjuta Start-menüüsse `disk management` ja vali suvand **Kõvaketta partitsioonide loomine ja vormindamine**.

 ![dual-boot-1](images/dual-boot-1.webp)

Kui Windows kasutab BitLockerit, [lülita see](#bitlocker) esmalt välja. Seejärel tee partitsioonil paremklõps ja vali **Kahanda köidet**.

![dual-boot-2](images/dual-boot-2.webp)

 Sisesta maht, mille võrra soovid köidet kahandada. Pane tähele, et see saab olema sinu tulevase Omarchy paigalduse suurus koos alglaadimispartitsiooniga.

 ![dual-boot-3](images/dual-boot-3.webp)

Kui oled lõpetanud, peaksid nägema midagi sellist, kus 50 GB suurune osa on see, kuhu me selles näites Omarchy paigaldame.

 ![dual-boot-4](images/dual-boot-4.webp)

## Omarchy paigaldamine

Omarchy paigaldusprotsess on tegelikult sama mis tavaliselt. Pärast ketta valimist antakse sulle suvand **Paigaldus vabale ruumile**. Vali see suvand, et vältida kogu ketta kustutamist.

 ![dual-boot-5](images/dual-boot-5.webp)

Kinnita, et kõik näeb hea välja, ja oota, kuni paigaldus tavapäraselt lõpeb.
 ![dual-boot-6](images/dual-boot-6.webp)

## Operatsioonisüsteemi valimine käivitamisel

Käivita `omarchy-boot-backend`, et näha, milline alglaadimismenüü sul on:

- **`systemd-boot`:** Windows ilmub menüüsse iseenesest. Kui menüüd ei ilmu, hoia arvuti käivitumise ajal all klahvi `Space`. Kui Windowsit loendis pole, vali selle asemel arvuti enda alglaadimismenüüst Windows Boot Manager.
- **`limine`:** Käivita `limine-scan`, et lisada Windows menüüsse. Vajuta Limine käivitumisel kohe suvalist klahvi, et menüü avada.

## BitLocker

Paigaldusprogramm peatub, kui ketas kasutab endiselt BitLockerit. Lülita Windowsis BitLocker välja kõigi selle ketta draivide puhul asukohas **Juhtpaneel > BitLocker Drive Encryption** või lülita välja **Seaded > Privaatsus ja turve > Seadme krüpteerimine**. Oota enne köite kahandamist, kuni dekrüpteerimine on lõppenud. BitLockeri peatamisest ei piisa.

 ![dual-boot-7](images/dual-boot-7.webp)

Kui lülitad BitLockeri hiljem uuesti sisse, käivita Windows Omarchy menüü asemel arvuti enda alglaadimismenüüst. Omarchy menüüst käivitatuna küsib Windows oma BitLockeri taastevõtit. Ja [peata BitLocker](48-security.md#windows-and-bitlocker) enne Secure Boot seadistamist.

## Windowsi uuesti paigaldamine

Kui see arvuti tuli koos Windowsiga, on selle tootevõti salvestatud püsivarasse. Käivita `omarchy windows key`, et see välja trükkida, nii saad Windowsi uuesti aktiveerida, kui selle kunagi sellesse masinasse uuesti paigaldad.
