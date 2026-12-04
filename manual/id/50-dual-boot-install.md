# Instalasi Dual Boot

Anda dapat menginstal Omarchy ke satu partisi bersamaan dengan Windows atau instalasi lain.

Metode instalasi ini tetap dilengkapi enkripsi LUKS untuk partisi tersebut secara default, jadi pada dasarnya tidak berbeda dengan instalasi ke seluruh drive dan hanya memerlukan ruang kosong yang tersedia di disk.

## Membuat Ruang di Windows

Untuk menginstal bersamaan dengan Windows, ketik `disk management` di menu start dan pilih opsi **Create and format hard disk partitions**.

 ![dual-boot-1](images/dual-boot-1.webp)

Jika Windows menggunakan BitLocker, [matikan terlebih dahulu](#bitlocker). Kemudian klik kanan partisi tersebut dan pilih **Shrink Volume**.

![dual-boot-2](images/dual-boot-2.webp)

 Masukkan jumlah yang ingin Anda gunakan untuk mengecilkan volume. Perlu diperhatikan bahwa jumlah ini akan menjadi ukuran instalasi Omarchy Anda nantinya, termasuk partisi boot.

 ![dual-boot-3](images/dual-boot-3.webp)

Setelah selesai, Anda akan melihat sesuatu seperti ini, dengan bagian berukuran 50GB sebagai tempat kita akan menginstal Omarchy dalam contoh ini.

 ![dual-boot-4](images/dual-boot-4.webp)

## Menginstal Omarchy

Proses instalasi Omarchy pada dasarnya sama seperti biasanya. Setelah Anda memilih disk, Anda akan diberi opsi **Free space install**. Pilih opsi tersebut untuk mencegah penghapusan seluruh disk.

 ![dual-boot-5](images/dual-boot-5.webp)

Pastikan semuanya sudah benar dan tunggu instalasi selesai seperti biasanya.
 ![dual-boot-6](images/dual-boot-6.webp)

## Memilih OS Anda saat boot

Jalankan `omarchy-boot-backend` untuk melihat menu boot mana yang Anda miliki:

- **`systemd-boot`:** Windows akan muncul di menu dengan sendirinya. Jika menu tidak muncul, tahan `Space` saat komputer menyala. Jika Windows tidak tercantum, pilih Windows Boot Manager dari menu boot komputer Anda sendiri.
- **`limine`:** Jalankan `limine-scan` untuk menambahkan Windows ke menu. Tekan tombol apa saja segera setelah Limine mulai untuk membuka menu.

## BitLocker

Installer akan berhenti jika disk masih menggunakan BitLocker. Di Windows, matikan BitLocker untuk setiap drive di disk tersebut melalui **Control Panel > BitLocker Drive Encryption**, atau matikan **Settings > Privacy & security > Device encryption**. Tunggu hingga proses dekripsi selesai sebelum Anda mengecilkan volume. Menangguhkan BitLocker saja tidak cukup.

 ![dual-boot-7](images/dual-boot-7.webp)

Jika Anda mengaktifkan kembali BitLocker nanti, [tangguhkan](48-security.md#windows-and-bitlocker) sebelum menyiapkan Secure Boot.

## Menginstal Ulang Windows

Jika komputer ini dikirim bersama Windows, kunci produknya tersimpan di firmware. Jalankan `omarchy windows key` untuk mencetaknya, agar Anda dapat mengaktifkan Windows lagi jika Anda pernah menginstal ulang Windows di mesin ini.
