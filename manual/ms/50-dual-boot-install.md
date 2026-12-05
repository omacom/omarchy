# Pemasangan Dwi-But

Anda boleh memasang Omarchy pada satu partition di samping Windows atau pemasangan lain.

Kaedah pemasangan ini masih menyulitkan partition dengan LUKS, jadi ia sebenarnya tidak berbeza dengan pemasangan keseluruhan pemacu dan hanya memerlukan ruang kosong tersedia pada cakera.

## Membuat Ruang pada Windows

Untuk memasang di samping Windows, taip `disk management` dalam menu mula dan pilih pilihan **Cipta dan format partition cakera keras**.

 ![dual-boot-1](images/dual-boot-1.webp)

Jika Windows menggunakan BitLocker, [matikan BitLocker itu](#bitlocker) terlebih dahulu. Kemudian klik kanan partition dan pilih **Kecilkan Volum**.

![dual-boot-2](images/dual-boot-2.webp)

 Masukkan jumlah yang anda mahu kecilkan volum tersebut. Ambil perhatian bahawa jumlah ini akan menjadi saiz pemasangan Omarchy anda pada masa hadapan termasuk partition but.

 ![dual-boot-3](images/dual-boot-3.webp)

Apabila anda selesai, anda sepatutnya melihat sesuatu seperti ini di mana bahagian 50GB ialah tempat kami akan memasang Omarchy dalam contoh ini.

 ![dual-boot-4](images/dual-boot-4.webp)

## Memasang Omarchy

Proses pemasangan Omarchy sebenarnya sama seperti biasa. Selepas anda memilih cakera anda, anda akan diberi pilihan **Pemasangan ruang kosong**. Pilih pilihan itu untuk mengelakkan keseluruhan cakera dipadamkan.

 ![dual-boot-5](images/dual-boot-5.webp)

Sahkan semuanya kelihatan baik dan tunggu pemasangan selesai seperti biasa.
 ![dual-boot-6](images/dual-boot-6.webp)

## Memilih OS anda semasa but

Jalankan `omarchy-boot-backend` untuk melihat menu but yang anda ada:

- **`systemd-boot`:** Windows muncul dalam menu dengan sendirinya. Jika menu tidak muncul, tahan `Space` semasa komputer dimulakan. Jika Windows tidak disenaraikan, pilih Windows Boot Manager daripada menu but komputer anda sendiri sebaliknya.
- **`limine`:** Jalankan `limine-scan` untuk menambah Windows pada menu. Tekan sebarang kekunci sebaik sahaja Limine bermula untuk membuka menu.

## BitLocker

Pemasang akan berhenti jika cakera masih menggunakan BitLocker. Dalam Windows, matikan BitLocker untuk setiap pemacu pada cakera itu dalam **Control Panel > BitLocker Drive Encryption**, atau matikan **Settings > Privacy & security > Device encryption**. Tunggu sehingga penyahsulitannya selesai sebelum anda mengecilkan volum. Menggantung BitLocker tidak mencukupi.

 ![dual-boot-7](images/dual-boot-7.webp)

Jika anda menghidupkan semula BitLocker kemudian, mulakan Windows daripada menu but komputer anda sendiri dan bukannya menu but Omarchy. Jika dimulakan daripada menu Omarchy, Windows akan meminta kunci pemulihan BitLocker-nya. Dan [gantung BitLocker](48-security.md#windows-and-bitlocker) sebelum menyediakan Secure Boot.

## Memasang Semula Windows

Jika komputer ini disertakan dengan Windows, kunci produknya disimpan dalam firmware. Jalankan `omarchy windows key` untuk mencetaknya, supaya anda boleh mengaktifkan Windows semula jika anda memasangnya semula pada mesin ini pada suatu hari nanti.
