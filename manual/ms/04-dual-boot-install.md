# Dual Boot dengan Windows

Anda boleh memasang Omarchy di sebelah Windows (atau OS lain) pada pemacu yang sama, dan memilih antara keduanya apabila komputer dimulakan. Omarchy hanya memerlukan ruang yang belum diperuntukkan, yang anda hasilkan dengan mengecilkan Windows. Bahagian Omarchy disulitkan sama seperti pemasangan pemacu penuh, dengan LUKS, penyulitan cakera Linux standard.

Seluruh proses ini terdiri daripada empat langkah:

1. Matikan [BitLocker](#bitlocker) dalam Windows, jika ia dihidupkan.
2. [Buat ruang](#making-space-on-windows) dengan mengecilkan partition Windows.
3. [Pasang Omarchy](#installing-omarchy) ke dalam ruang kosong itu.
4. [Pilih OS anda](#choosing-your-os-at-boot) semasa but.

Sandarkan apa-apa sahaja yang anda tidak sanggup hilang sebelum anda bermula. Mengubah saiz partition adalah rutin, tetapi ia tetap pembedahan pada pemacu anda.

## BitLocker

BitLocker ialah penyulitan cakera Windows, dan pemasang Omarchy akan berhenti jika cakera masih menggunakannya. Jadi matikannya dahulu:

1. Dalam Windows, matikan BitLocker untuk setiap pemacu pada cakera itu dalam **Control Panel > BitLocker Drive Encryption**, atau matikan **Settings > Privacy & security > Device encryption**.
2. Tunggu sehingga penyahsulitannya selesai sebelum anda mengecilkan volum.

Menangguhkan sementara BitLocker tidak mencukupi di sini. (Penangguhan sementara ialah perkara yang anda lakukan sebelum [menyediakan Secure Boot](49-security.md#windows-and-bitlocker), iaitu kerja yang berbeza.)

![Tetapan Windows dengan Device encryption dimatikan](images/dual-boot-7.webp)

## Membuat Ruang pada Windows

1. Taip `disk management` dalam menu Start dan pilih pilihan untuk **Create and format hard disk partitions**.

![Mencari "disk management" dalam menu Start Windows](images/dual-boot-1.webp)

2. Klik kanan partition Windows dan pilih **Shrink Volume**.

![Mengklik kanan partition C: dalam Disk Management dan memilih Shrink Volume](images/dual-boot-2.webp)

3. Masukkan jumlah yang anda mahu kecilkan volum tersebut. Ini akan menjadi saiz pemasangan Omarchy anda pada masa hadapan, termasuk partition butnya.

![Dialog Shrink dengan 51200 MB dimasukkan sebagai jumlah untuk dikecilkan](images/dual-boot-3.webp)

Apabila anda selesai, anda sepatutnya melihat sesuatu seperti ini, dengan bahagian 50GB ialah tempat Omarchy akan dipasang dalam contoh ini.

![Disk Management menunjukkan 50 GB ruang yang belum diperuntukkan selepas partition C:](images/dual-boot-4.webp)

## Memasang Omarchy

But kayu USB Omarchy dan ikuti pemasang seperti dalam [Memasang Omarchy](02-getting-started.md). Satu-satunya perbezaan muncul selepas anda memilih cakera anda: anda diberikan pilihan **Free space install**. Pilihnya untuk menghalang pemasang daripada memadam keseluruhan cakera.

![Pemasang dengan "Free space install (alongside existing data)" dipilih](images/dual-boot-5.webp)

Sahkan bahawa semuanya kelihatan baik dan tunggu pemasangan selesai seperti biasa.

![Pemasang meminta pengesahan untuk memasang Omarchy dalam 50 GB ruang kosong](images/dual-boot-6.webp)

## Memilih OS anda semasa but

Cara anda memilih antara Omarchy dan Windows bergantung pada bootloader anda, program kecil yang memulakan sistem pengendalian. Jalankan `omarchy boot backend` untuk melihat yang mana satu anda gunakan:

| Apa yang dipaparkan | Cara untuk ke Windows |
| --- | --- |
| `systemd-boot` | Windows muncul dalam menu but dengan sendirinya. Jika menu tidak muncul, tahan `Space` semasa komputer dimulakan. Jika Windows tidak disenaraikan, pilih Windows Boot Manager daripada menu but komputer anda sendiri sebaliknya. |
| `limine` | Jalankan `limine-scan` untuk menambah Windows ke dalam menu. Tekan sebarang kekunci sebaik sahaja Limine bermula untuk membuka menu. |

## Menghidupkan semula BitLocker

Jika anda menghidupkan semula BitLocker kemudian, mulakan Windows daripada menu but komputer anda sendiri dan bukannya menu Omarchy. Jika dimulakan daripada menu Omarchy, Windows akan meminta kunci pemulihan BitLockernya.

Dan jika anda menyediakan Secure Boot selepas itu, [tangguhkan sementara BitLocker](49-security.md#windows-and-bitlocker) sebelum anda berbuat demikian.

## Memasang semula Windows

Jika komputer ini disertakan dengan Windows, kunci produknya disimpan dalam firmware. Jalankan `omarchy windows key` untuk mencetaknya, supaya anda boleh mengaktifkan Windows semula jika anda memasangnya semula pada mesin ini pada bila-bila masa.
