# Dual Boot dengan Windows

Kamu bisa memasang Omarchy di samping Windows (atau OS lain) pada drive yang sama, dan memilih di antara keduanya saat komputer menyala. Omarchy hanya membutuhkan ruang yang belum dialokasikan, yang kamu buat dengan mengecilkan Windows. Sisi Omarchy terenkripsi persis seperti pemasangan satu drive penuh, dengan LUKS, enkripsi disk standar Linux.

Seluruh prosesnya terdiri dari empat langkah:

1. Matikan [BitLocker](#bitlocker) di Windows, jika fitur itu aktif.
2. [Buat ruang](#making-space-on-windows) dengan mengecilkan partisi Windows.
3. [Pasang Omarchy](#installing-omarchy) ke ruang kosong tersebut.
4. [Pilih OS kamu](#choosing-your-os-at-boot) saat boot.

Cadangkan apa pun yang tidak sanggup kamu kehilangan sebelum memulai. Mengubah ukuran partisi adalah hal rutin, tetapi tetap saja ini operasi bedah pada drive kamu.

## BitLocker

BitLocker adalah enkripsi disk Windows, dan pemasang Omarchy akan berhenti jika disk masih menggunakannya. Jadi matikan dulu:

1. Di Windows, matikan BitLocker untuk setiap drive pada disk tersebut di **Control Panel > BitLocker Drive Encryption**, atau matikan **Settings > Privacy & security > Device encryption**.
2. Tunggu sampai proses dekripsinya selesai sebelum kamu mengecilkan volume.

Menangguhkan BitLocker saja tidak cukup di sini. (Menangguhkan adalah hal yang kamu lakukan sebelum [menyiapkan Secure Boot](49-security.md#windows-and-bitlocker), yang merupakan pekerjaan yang berbeda.)

![Pengaturan Windows dengan Device encryption dimatikan](images/dual-boot-7.webp)

## Membuat Ruang di Windows

1. Ketik `disk management` di menu Start dan pilih opsi **Create and format hard disk partitions**.

![Mencari "disk management" di menu Start Windows](images/dual-boot-1.webp)

2. Klik kanan partisi Windows dan pilih **Shrink Volume**.

![Mengklik kanan partisi C: di Disk Management dan memilih Shrink Volume](images/dual-boot-2.webp)

3. Masukkan jumlah yang ingin kamu gunakan untuk mengecilkan volume. Ini akan menjadi ukuran pemasangan Omarchy kamu kelak, termasuk partisi boot-nya.

![Dialog Shrink dengan 51200 MB dimasukkan sebagai jumlah yang akan dikecilkan](images/dual-boot-3.webp)

Setelah selesai, kamu akan melihat sesuatu seperti ini, dengan bagian 50GB sebagai tempat Omarchy akan dipasang dalam contoh ini.

![Disk Management yang menampilkan 50 GB ruang yang belum dialokasikan setelah partisi C:](images/dual-boot-4.webp)

## Memasang Omarchy

Boot stik USB Omarchy dan jalani pemasang seperti di [Memasang Omarchy](02-getting-started.md). Satu-satunya perbedaan muncul setelah kamu memilih disk: kamu diberi opsi **Free space install**. Pilih opsi itu agar pemasang tidak menghapus seluruh disk.

![Pemasang dengan "Free space install (alongside existing data)" terpilih](images/dual-boot-5.webp)

Konfirmasikan bahwa semuanya terlihat benar dan tunggu pemasangan selesai seperti biasa.

![Pemasang yang meminta konfirmasi untuk memasang Omarchy di 50 GB ruang kosong](images/dual-boot-6.webp)

## Memilih OS kamu saat boot

Cara kamu memilih antara Omarchy dan Windows bergantung pada bootloader kamu, program kecil yang memulai sistem operasi. Jalankan `omarchy boot backend` untuk melihat bootloader mana yang kamu miliki:

| Yang ditampilkan | Cara menuju Windows |
| --- | --- |
| `systemd-boot` | Windows muncul di menu boot dengan sendirinya. Jika menu tidak muncul, tahan `Space` saat komputer menyala. Jika Windows tidak tercantum, pilih Windows Boot Manager dari menu boot komputer kamu sendiri sebagai gantinya. |
| `limine` | Jalankan `limine-scan` untuk menambahkan Windows ke menu. Tekan tombol apa saja segera setelah Limine mulai untuk membuka menu. |

## Mengaktifkan BitLocker kembali

Jika kamu mengaktifkan BitLocker kembali nanti, mulai Windows dari menu boot komputer kamu sendiri, bukan dari menu Omarchy. Jika dimulai dari menu Omarchy, Windows akan meminta kunci pemulihan BitLocker-nya.

Dan jika kamu menyiapkan Secure Boot setelahnya, [tangguhkan BitLocker](49-security.md#windows-and-bitlocker) sebelum melakukannya.

## Memasang Ulang Windows

Jika komputer ini dikirim dengan Windows, kunci produknya tersimpan di firmware. Jalankan `omarchy windows key` untuk mencetaknya, agar kamu bisa mengaktifkan Windows lagi jika suatu saat kamu memasangnya ulang di mesin ini.
