# Snapshot Sistem

Snapshot adalah salinan tersimpan dari sistem Anda yang dapat Anda boot kembali ketika ada yang rusak. Omarchy mengambil satu snapshot secara otomatis sebelum setiap pembaruan, jadi pembaruan yang buruk tidak pernah lebih dari satu restart untuk dibatalkan. Anda dapat mengambil snapshot sendiri kapan saja dengan `omarchy snapshot create`.

Snapshot mencakup sistem, bukan file-file Anda sendiri. Snapshot mengembalikan root filesystem, yaitu tempat sistem operasi dan paket-paketnya berada, tetapi bukan `/home`. Jadi ini adalah perbaikan untuk pembaruan sistem yang rusak, dan bukan cara untuk memulihkan file pribadi yang hilang. Untuk itu Anda memerlukan backup Anda sendiri: lihat [snapshot bukan backup](#snapshots-are-not-backups).

## Bootloader mana yang Anda miliki?

Bootloader adalah program kecil yang memulai Omarchy ketika mesin dinyalakan, dan di sanalah juga snapshot dicantumkan saat boot. Omarchy menggunakan salah satu dari dua bootloader, dan langkah-langkahnya berbeda. Jalankan `omarchy boot backend` untuk melihat mana yang Anda miliki:

| Yang ditampilkan | Yang Anda miliki | Ditemukan pada |
| --- | --- | --- |
| `systemd-boot` | systemd-boot | Instalasi UEFI baru |
| `limine` | Limine | Instalasi lama, mesin BIOS, dan Mac Intel |

## Dengan systemd-boot

1. **Boot snapshot.** Pilih _System > Snapshots_ di menu Omarchy (`Super + Space`) dan pilih snapshot yang ingin Anda boot. Mesin akan restart ke dalamnya satu kali. Jika sistem tidak dapat menyala cukup jauh untuk melakukan itu, tahan `Space` saat mesin menyala untuk melihat menu boot, tempat setiap snapshot dicantumkan dengan yang terbaru di urutan pertama beserta versi Omarchy dan tanggalnya.
2. **Cobalah.** Sebuah snapshot boot dengan lapisan sementara di atasnya, jadi Anda dapat menggunakannya seperti biasa, tetapi apa pun yang Anda ubah akan hilang pada reboot berikutnya.
3. **Jadikan sebagai sistem Anda.** Klik notifikasi yang muncul ketika Anda masuk, pilih _System > Snapshots > Restore This Snapshot_, atau jalankan `omarchy snapshot restore`. Pemulihan terjadi saat mesin restart.

Sistem sebagaimana adanya sebelum pemulihan tetap berada di menu boot sebagai _Before restore_, dan `omarchy snapshot restore backup` mengembalikannya.

Dari terminal:

| Perintah | Apa yang dilakukannya |
| --- | --- |
| `omarchy snapshot list` | Mencantumkan snapshot yang dapat Anda boot |
| `omarchy snapshot boot 12` | Restart ke snapshot 12 satu kali |
| `omarchy snapshot restore 12` | Menjadikan snapshot 12 sebagai sistem pada restart berikutnya |
| `omarchy snapshot restore --cancel` | Mengubah pikiran Anda sebelum restart tersebut |

## Dengan Limine

1. **Buka menu boot.** Menu ini tetap tersembunyi secara default, jadi tekan sembarang tombol segera setelah Limine dimulai untuk menampilkannya.
2. **Boot snapshot.** Pilih snapshot yang ingin Anda boot berdasarkan tanggal dan versinya. Versi Omarchy pada saat snapshot diambil ditampilkan di pojok kiri bawah.

![Menu boot Limine dengan daftar snapshot bertanggal di bawah Omarchy](images/snapshots-bootloader.webp)

3. **Jadikan sebagai sistem Anda.** Setelah Anda masuk, sebuah notifikasi akan muncul yang memberi tahu Anda bahwa Anda berada dalam snapshot yang dapat di-boot. Klik notifikasi itu untuk memulai pemulihan, atau jalankan `omarchy snapshot restore`.

![Notifikasi yang mengatakan Anda berada dalam snapshot dan harus memulihkannya sebelum reboot](images/snapshots-restore.webp)

Instalasi Limine berpindah ke systemd-boot ketika Anda menjalankan _Setup > Security > Secure Boot_ (lihat [Secure Boot](49-security.md#secure-boot)). Perpindahan itu tidak dapat dibatalkan dan menghapus snapshot yang diambil sebelumnya, jadi pastikan dulu Anda tidak memerlukan satu pun dari snapshot tersebut.

## Apa yang tidak disentuh oleh pemulihan

Karena `/home` tidak dikembalikan, dua hal dapat mengejutkan Anda setelah pemulihan:

- **Direktori `~/.config` Anda dipertahankan apa adanya.** Jika Anda kembali ke versi yang lebih lama dari sebuah library atau aplikasi yang menyimpan file konfigurasinya dalam format yang lebih baru, Anda harus membereskannya sendiri secara manual.
- **Catatan Omarchy tentang migrasi mana saja yang telah dijalankan juga tetap dipertahankan.** Catatan itu berada di direktori home Anda, jadi migrasi yang dijalankan setelah snapshot diambil tetap ditandai sebagai selesai, meskipun perubahan yang dibuatnya pada root filesystem telah dibatalkan, dan `omarchy update` berikutnya tidak akan menjalankannya lagi. Jadi jika Anda memperbarui lagi setelah pemulihan dan sesuatu yang telah disiapkan oleh pembaruan sebelumnya masih hilang, itulah alasan yang paling mungkin.

## Snapshot bukan backup

Snapshot melindungi sistem, bukan pekerjaan Anda. Snapshot tidak mencakup direktori home Anda, dan snapshot berada di drive yang sama dengan segala sesuatu lainnya, jadi snapshot tidak dapat mengembalikan file yang Anda hapus, dan snapshot akan hilang jika drive mati atau laptop dicuri. Omarchy tidak membackup file Anda untuk Anda. Anda harus memilih caranya dan menyiapkannya.

Hal-hal yang layak disimpan semuanya berada di direktori home Anda: dokumen, gambar, dan proyek Anda, pengaturan Anda di `~/.config`, dan kunci Anda di `~/.ssh`. Tiga cara mudah untuk menyimpan salinan kedua:

- **Sinkronkan ke cloud.** Instal Dropbox dengan _Install > Service > Dropbox_ dan simpan dokumen Anda di foldernya. Lihat [aplikasi dan layanan komersial](22-commercial-apps-services.md).
- **Salin ke drive eksternal.** Colokkan drive tersebut dan periksa di mana drive itu muncul di Files. Jika drive itu ter-mount di `/run/media/$USER/Backup`, jalankan `rsync -a ~/ "/run/media/$USER/Backup/home/"`. Penyalinan berikutnya akan menyalin file yang berubah dan mempertahankan file yang telah Anda hapus dari laptop. Gunakan drive terenkripsi jika Anda menyalin file sensitif seperti kunci SSH.
- **Salin ke mesin lain.** `rsync` yang sama berfungsi melalui SSH: `rsync -a ~/Work/ nas:Work/`. Untuk folder yang ingin Anda cerminkan terus-menerus saat Anda bekerja, lihat `rsw` di [fungsi shell](28-shell-functions.md).

Kode paling aman jika di-push ke git remote. Untuk mengetahui file pengaturan mana saja yang menjadi milik Anda untuk disimpan, lihat [dotfiles](44-dotfiles.md).

Apa pun yang Anda pilih, backup yang berada di tas yang sama dengan laptop hanya mencakup setengah dari hal-hal yang dapat menjadi masalah.
