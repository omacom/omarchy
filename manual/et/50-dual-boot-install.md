# Kaksikkäivituse paigaldus

Sa saad paigaldada Omarchy ühele partitsioonile Windowsi või muude paigalduste kõrvale.

Selle paigaldusmeetodi korral on partitsioonil vaikimisi ikkagi LUKS-krüpteering, nii et see ei erine sisuliselt kogu ketta paigaldusest ja nõuab lihtsalt, et kettal oleks vaba ruumi.

## Ruumi vabastamine Windowsis

Windowsi kõrvale paigaldamiseks kirjuta Start-menüüsse `disk management` ja vali suvand **Create and format hard disk partitions**.

 ![dual-boot-1](images/dual-boot-1.webp)

Kui Windows kasutab BitLockerit, [lülita see](#bitlocker) esmalt välja. Seejärel tee partitsioonil paremklõps ja vali **Shrink Volume**.

![dual-boot-2](images/dual-boot-2.webp)

 Sisesta maht, mille võrra soovid partitsiooni kahandada. Pane tähele, et see ongi sinu tulevase Omarchy paigalduse suurus koos käivituspartitsiooniga.

 ![dual-boot-3](images/dual-boot-3.webp)

Kui oled valmis, peaksid nägema midagi sellist, kus 50GB osa on see, kuhu meie selles näites Omarchy paigaldame.

 ![dual-boot-4](images/dual-boot-4.webp)

## Omarchy paigaldamine

Omarchy paigaldusprotsess on sisuliselt sama nagu tavaliselt. Pärast ketta valimist pakutakse sulle suvandit **Free space install**. Vali see suvand, et vältida kogu ketta kustutamist.

 ![dual-boot-5](images/dual-boot-5.webp)

Kinnita, et kõik paistab korras olevat, ja oota nagu tavaliselt, kuni paigaldus lõpeb.
 ![dual-boot-6](images/dual-boot-6.webp)

## Operatsioonisüsteemi valimine käivitamisel

Käivita käsk `omarchy-boot-backend`, et näha, milline käivitusmenüü sul on:

- **`systemd-boot`:** Windows ilmub menüüsse ise. Kui menüüd ei ilmu, hoia arvuti käivitumise ajal all `Space`. Kui Windowsit loendis ei ole, vali selle asemel oma arvuti enda käivitusmenüüst Windows Boot Manager.
- **`limine`:** Käivita käsk `limine-scan`, et lisada Windows menüüsse. Menüü avamiseks vajuta kohe pärast Limine käivitumist suvalist klahvi.

## BitLocker

Paigaldaja peatub, kui ketas kasutab ikka BitLockerit. Lülita Windowsis selle ketta iga draivi jaoks BitLocker välja valikus **Control Panel > BitLocker Drive Encryption** või lülita välja **Settings > Privacy & security > Device encryption**. Enne partitsiooni kahandamist oota, kuni dekrüpteerimine on lõppenud. BitLockeri peatamisest ei piisa.

 ![dual-boot-7](images/dual-boot-7.webp)

Kui lülitad BitLockeri hiljem tagasi sisse, [peata see](48-security.md#windows-and-bitlocker) enne Secure Booti seadistamist.

## Windowsi uuesti paigaldamine

Kui see arvuti tarniti koos Windowsiga, on selle tootevõti salvestatud püsivarasse. Käivita käsk `omarchy windows key`, et see kuvada, nii saad Windowsi uuesti aktiveerida, kui selle kunagi samasse masinasse uuesti paigaldad.
