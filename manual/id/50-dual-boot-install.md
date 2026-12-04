# Instalasi Dual Boot

Anda dapat menginstal Omarchy ke satu partisi di samping Windows atau instalasi lainnya.

Metode instalasi ini tetap mengenkripsi partisi dengan LUKS, jadi pada dasarnya tidak berbeda dengan instalasi satu drive penuh dan hanya memerlukan ruang kosong yang tersedia di disk.

## Membuat Ruang di Windows

Untuk menginstal di samping Windows, ketik `disk management` di menu start dan pilih opsi **Create and format hard disk partitions**.

 ![dual-boot-1](images/dual-boot-1.webp)

Jika Windows menggunakan BitLocker, [matikan](#bitlocker) terlebih dahulu. Kemudian klik kanan partisi dan pilih **Shrink Volume**.

![dual-boot-2](images/dual-boot-2.webp)

 Masukkan jumlah yang ingin Anda gunakan untuk mengecilkan volume. Perhatikan bahwa ini akan menjadi ukuran instalasi Omarchy Anda di masa mendatang termasuk partisi boot.

 ![dual-boot-3](images/dual-boot-3.webp)

Setelah selesai, Anda akan melihat sesuatu seperti ini, di mana bagian 50GB adalah tempat kita akan menginstal Omarchy dalam contoh ini.

 ![dual-boot-4](images/dual-boot-4.webp)

## Menginstal Omarchy

Proses instalasi Omarchy pada dasarnya sama seperti biasanya. Setelah Anda memilih disk, Anda akan diberi opsi **Free space install**. Pilih opsi tersebut untuk mencegah penghapusan seluruh disk.

 ![dual-boot-5](images/dual-boot-5.webp)

Konfirmasikan bahwa semuanya terlihat baik dan tunggu instalasi selesai seperti biasanya.
 ![dual-boot-6](images/dual-boot-6.webp)

## Memilih OS Anda saat Boot

Jalankan `omarchy-boot-backend` untuk melihat menu boot yang Anda miliki:

- **`systemd-boot`:** Windows muncul di menu dengan sendirinya. Jika menu tidak muncul, tahan `Space` saat komputer menyala. Jika Windows tidak tercantum, pilih Windows Boot Manager dari menu boot komputer Anda sendiri sebagai gantinya.
- **`limine`:** Jalankan `limine-scan` untuk menambahkan Windows ke menu. Tekan tombol apa saja segera setelah Limine dimulai untuk membuka menu.

## BitLocker

Installer berhenti jika disk masih menggunakan BitLocker. Di Windows, matikan BitLocker untuk setiap drive di disk tersebut di **Control Panel > BitLocker Drive Encryption**, atau matikan **Settings > Privacy & security > Device encryption**. Tunggu sampai selesai mendekripsi sebelum Anda mengecilkan volume. Menangguhkan BitLocker tidak cukup.

 ![dual-boot-7](images/dual-boot-7.webp)

Jika Anda mengaktifkan BitLocker kembali nanti, mulai Windows dari menu boot komputer Anda sendiri, bukan dari menu Omarchy. Jika dimulai dari menu Omarchy, Windows akan meminta kunci pemulihan BitLocker-nya. Dan [tangguhkan BitLocker](48-security.md#windows-and-bitlocker) sebelum menyiapkan Secure Boot.

## Menginstal Ulang Windows

Jika komputer ini dikirim dengan Windows, kunci produknya disimpan di firmware. Jalankan `omarchy windows key` untuk mencetaknya, sehingga Anda dapat mengaktifkan Windows lagi jika Anda pernah menginstal ulangnya di mesin ini.
