# Dual Boot dengan Windows

Anda bisa menginstal Omarchy di samping Windows (atau OS lain) pada drive yang sama, dan memilih di antara keduanya saat komputer dinyalakan. Omarchy hanya membutuhkan ruang yang belum dialokasikan, yang Anda buat dengan mengecilkan Windows. Sisi Omarchy dienkripsi persis seperti instalasi satu drive penuh, dengan LUKS, enkripsi disk standar Linux.

Seluruh prosesnya terdiri dari empat langkah:

1. Matikan [BitLocker](#bitlocker) di Windows, jika sedang aktif.
2. [Buat ruang](#making-space-on-windows) dengan mengecilkan partisi Windows.
3. [Instal Omarchy](#installing-omarchy) ke ruang kosong tersebut.
4. [Pilih OS Anda](#choosing-your-os-at-boot) saat boot.

Cadangkan semua hal yang tidak sanggup Anda kehilangan sebelum memulai. Mengubah ukuran partisi adalah hal rutin, tetapi tetap saja ini operasi bedah pada drive Anda.

## BitLocker

BitLocker adalah enkripsi disk Windows, dan installer Omarchy akan berhenti jika disk masih menggunakannya. Jadi matikan dulu:

1. Di Windows, matikan BitLocker untuk setiap drive pada disk tersebut di **Control Panel > BitLocker Drive Encryption**, atau matikan **Settings > Privacy & security > Device encryption**.
2. Tunggu sampai proses dekripsinya selesai sebelum Anda mengecilkan volume.

Menangguhkan BitLocker saja tidak cukup di sini. (Menangguhkan adalah hal yang Anda lakukan sebelum [menyiapkan Secure Boot](49-security.md#windows-and-bitlocker), yang merupakan pekerjaan yang berbeda.)

![Pengaturan Windows dengan Device encryption dimatikan](images/dual-boot-7.webp)

## Membuat Ruang di Windows

1. Ketik `disk management` di menu Start dan pilih opsi **Create and format hard disk partitions**.

   ![Mencari "disk management" di menu start Windows](images/dual-boot-1.webp)

2. Klik kanan partisi Windows dan pilih **Shrink Volume**.

   ![Mengklik kanan partisi C: di Disk Management dan memilih Shrink Volume](images/dual-boot-2.webp)

3. Masukkan jumlah yang ingin Anda kecilkan dari volume tersebut. Jumlah ini akan menjadi ukuran instalasi Omarchy Anda nanti, termasuk partisi boot-nya.

   ![Dialog Shrink dengan 51200 MB dimasukkan sebagai jumlah yang akan dikecilkan](images/dual-boot-3.webp)

Setelah selesai, Anda akan melihat sesuatu seperti ini, di mana bagian 50GB adalah tempat Omarchy akan diinstal dalam contoh ini.

![Disk Management yang menampilkan 50 GB ruang yang belum dialokasikan setelah partisi C:](images/dual-boot-4.webp)

## Menginstal Omarchy

Boot stik USB Omarchy dan jalankan installer seperti di [Menginstal Omarchy](02-getting-started.md). Satu-satunya perbedaan muncul setelah Anda memilih disk: Anda diberi opsi **Free space install**. Pilih opsi itu agar installer tidak menghapus seluruh disk.

![Installer dengan "Free space install (alongside existing data)" dipilih](images/dual-boot-5.webp)

Konfirmasi bahwa semuanya terlihat benar dan tunggu instalasi selesai seperti biasa.

![Installer yang meminta konfirmasi untuk menginstal Omarchy di 50 GB ruang kosong](images/dual-boot-6.webp)

## Memilih OS Anda saat Boot

Cara Anda memilih antara Omarchy dan Windows bergantung pada bootloader Anda, program kecil yang memulai sistem operasi. Jalankan `omarchy boot backend` untuk melihat bootloader mana yang Anda miliki:

| Yang ditampilkan | Cara masuk ke Windows |
| --- | --- |
| `systemd-boot` | Windows muncul di menu boot dengan sendirinya. Jika menu tidak muncul, tahan `Space` saat komputer dinyalakan. Jika Windows tidak terdaftar, pilih Windows Boot Manager dari menu boot komputer Anda sendiri sebagai gantinya. |
| `limine` | Jalankan `limine-scan` untuk menambahkan Windows ke menu. Tekan tombol apa saja segera setelah Limine dimulai untuk membuka menu. |

## Mengaktifkan Kembali BitLocker

Jika Anda mengaktifkan kembali BitLocker nanti, jalankan Windows dari menu boot komputer Anda sendiri, bukan dari menu Omarchy. Jika dijalankan dari menu Omarchy, Windows akan meminta kunci pemulihan BitLocker-nya.

Dan jika Anda menyiapkan Secure Boot setelahnya, [tangguhkan BitLocker](49-security.md#windows-and-bitlocker) sebelum melakukannya.

## Menginstal Ulang Windows

Jika komputer ini dikirim dengan Windows, kunci produknya tersimpan di firmware. Jalankan `omarchy windows key` untuk mencetaknya, agar Anda bisa mengaktifkan Windows lagi jika suatu saat Anda menginstal ulangnya di mesin ini.
