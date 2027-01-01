# Snapshot Sistem

Snapshot adalah salinan tersimpan dari sistem Anda yang dapat Anda boot kembali ketika sesuatu rusak. Omarchy mengambil satu secara otomatis sebelum setiap pembaruan, jadi pembaruan yang buruk tidak pernah lebih dari satu restart untuk dibatalkan. Anda dapat mengambil snapshot Anda sendiri kapan saja dengan `omarchy snapshot create`.

Snapshot mencakup sistem, bukan file Anda sendiri. Snapshot ini mengembalikan root filesystem, tempat sistem operasi dan paket-paketnya berada, tetapi bukan `/home`. Jadi ini adalah perbaikan untuk pembaruan sistem yang rusak, dan bukan cara untuk memulihkan file pribadi yang hilang. Untuk itu Anda memerlukan cadangan Anda sendiri: lihat [snapshot bukan cadangan](#snapshots-are-not-backups).

## Bootloader apa yang Anda miliki?

Bootloader adalah program kecil yang memulai Omarchy ketika mesin dinyalakan, dan di sanalah juga snapshot tercantum saat boot. Omarchy menggunakan salah satu dari dua bootloader, dan langkah-langkahnya berbeda. Jalankan `omarchy boot backend` untuk melihat bootloader apa yang Anda miliki:

| Yang tercetak | Yang Anda miliki | Ditemukan pada |
| --- | --- | --- |
| `systemd-boot` | systemd-boot | Instalasi UEFI baru |
| `limine` | Limine | Instalasi lama, mesin BIOS, dan Mac Intel |

## Dengan systemd-boot

1. **Boot snapshot.** Pilih _System > Snapshots_ di menu Omarchy (`Super + Space`) dan pilih snapshot yang ingin Anda boot. Mesin akan restart ke snapshot itu sekali. Jika sistem tidak dapat mulai cukup jauh untuk melakukan itu, tahan `Space` saat mesin mulai untuk melihat menu boot, tempat setiap snapshot tercantum dengan yang terbaru di atas beserta versi Omarchy dan tanggalnya.
2. **Coba dulu.** Snapshot boot dengan lapisan sementara di atasnya, jadi Anda dapat menggunakannya seperti biasa, tetapi apa pun yang Anda ubah akan hilang pada reboot berikutnya.
3. **Jadikan sebagai sistem Anda.** Klik notifikasi yang muncul ketika Anda login, pilih _System > Snapshots > Restore This Snapshot_, atau jalankan `omarchy snapshot restore`. Pemulihan terjadi saat mesin restart.

Sistem seperti sebelum pemulihan tetap berada di menu boot sebagai _Before restore_, dan `omarchy snapshot restore backup` mengembalikannya.

Dari terminal:

| Perintah | Fungsinya |
| --- | --- |
| `omarchy snapshot list` | Mencantumkan snapshot yang dapat Anda boot |
| `omarchy snapshot boot 12` | Restart ke snapshot 12 sekali |
| `omarchy snapshot restore 12` | Menjadikan snapshot 12 sebagai sistem pada restart berikutnya |
| `omarchy snapshot restore --cancel` | Membatalkan keputusan Anda sebelum restart tersebut |

## Dengan Limine

1. **Buka menu boot.** Menu ini tetap tersembunyi secara default, jadi tekan tombol apa saja segera setelah Limine mulai untuk memunculkannya.
2. **Boot snapshot.** Pilih snapshot yang ingin Anda boot berdasarkan tanggal dan versi. Versi Omarchy pada saat snapshot diambil ditampilkan di sudut kiri bawah.

   ![Menu boot Limine dengan daftar snapshot bertanggal di bawah Omarchy](images/snapshots-bootloader.webp)

3. **Jadikan sebagai sistem Anda.** Setelah Anda login, sebuah notifikasi akan muncul yang memberi tahu Anda bahwa Anda berada dalam snapshot yang dapat di-boot. Klik notifikasi itu untuk memulai pemulihan, atau jalankan `omarchy snapshot restore`.

   ![Notifikasi yang mengatakan Anda berada dalam snapshot dan harus memulihkannya sebelum reboot](images/snapshots-restore.webp)

Instalasi Limine berpindah ke systemd-boot ketika Anda menjalankan _Setup > Security > Secure Boot_ (lihat [Secure Boot](49-security.md#secure-boot)). Perpindahan itu tidak dapat dibatalkan dan menghapus snapshot yang diambil sebelumnya, jadi pastikan Anda tidak membutuhkan salah satu di antaranya terlebih dahulu.

## Apa yang tidak disentuh oleh pemulihan

Karena `/home` tidak dikembalikan, dua hal dapat mengejutkan Anda setelah pemulihan:

- **Direktori `~/.config` Anda tetap apa adanya.** Jika Anda kembali ke versi yang lebih lama dari sebuah library atau aplikasi yang menyimpan file konfigurasinya dalam format yang lebih baru, Anda harus membereskannya secara manual.
- **Catatan Omarchy tentang migrasi mana yang telah dijalankan juga tetap disimpan.** Catatan itu berada di direktori home Anda, jadi migrasi yang dijalankan setelah snapshot diambil tetap ditandai sebagai selesai, meskipun perubahan yang mereka buat pada root filesystem telah dibatalkan, dan `omarchy update` berikutnya tidak akan menjalankannya lagi. Jadi jika Anda memperbarui lagi setelah pemulihan dan sesuatu yang telah disiapkan oleh pembaruan sebelumnya masih hilang, itulah kemungkinan alasannya.

## Snapshot bukan cadangan

Snapshot melindungi sistem, bukan pekerjaan Anda. Snapshot tidak mencakup direktori home Anda, dan snapshot berada di drive yang sama dengan segala sesuatu lainnya, jadi snapshot tidak dapat mengembalikan file yang Anda hapus, dan snapshot akan hilang jika drive mati atau laptop dicuri. Omarchy tidak mencadangkan file Anda untuk Anda. Anda harus memilih caranya dan menyiapkannya.

Hal-hal yang layak disimpan semuanya berada di direktori home Anda: dokumen, gambar, dan proyek Anda, pengaturan Anda di `~/.config`, dan kunci Anda di `~/.ssh`. Tiga cara mudah untuk menyimpan salinan kedua:

- **Sinkronkan ke cloud.** Instal Dropbox dengan _Install > Service > Dropbox_ dan simpan dokumen Anda di foldernya. Lihat [aplikasi dan layanan komersial](22-commercial-apps-services.md).
- **Salin ke drive eksternal.** Colokkan drive itu dan periksa di mana drive itu muncul di Files. Jika drive itu di-mount di `/run/media/$USER/Backup`, jalankan `rsync -a ~/ "/run/media/$USER/Backup/home/"`. Proses berikutnya menyalin file yang berubah dan tetap menyimpan file yang telah Anda hapus dari laptop. Gunakan drive terenkripsi jika Anda menyalin file sensitif seperti kunci SSH.
- **Salin ke mesin lain.** `rsync` yang sama berfungsi melalui SSH: `rsync -a ~/Work/ nas:Work/`. Untuk folder yang ingin Anda cerminkan terus-menerus saat Anda bekerja, lihat `rsw` di [fungsi shell](28-shell-functions.md).

Kode paling aman jika di-push ke remote git. Untuk file pengaturan mana yang menjadi milik Anda untuk disimpan, lihat [dotfiles](44-dotfiles.md).

Apa pun yang Anda pilih, cadangan yang berada di tas yang sama dengan laptop hanya menanggung setengah dari hal yang bisa salah.
