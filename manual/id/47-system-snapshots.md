# Snapshot sistem

Kami membuat snapshot secara otomatis pada setiap pembaruan Omarchy, tetapi jika Anda ingin membuat snapshot sendiri, Anda dapat menggunakan `omarchy-snapshot create`.

Cara Anda melakukan boot dan memulihkan snapshot tergantung pada boot loader yang digunakan mesin Anda saat mulai. Instalasi UEFI baru menggunakan systemd-boot; instalasi lama, mesin BIOS, dan Intel Mac menggunakan Limine. `omarchy-boot-backend` memberi tahu Anda mana yang Anda miliki. Instalasi lama berpindah ke systemd-boot saat Anda menjalankan _Setup > Security > Secure Boot_ (lihat [Secure Boot](48-security.md#secure-boot)). Perpindahan itu tidak dapat dibatalkan dan menghapus snapshot yang diambil sebelumnya, jadi pastikan dahulu Anda tidak membutuhkan satu pun di antaranya.

## Dengan systemd-boot

Pilih _System > Snapshots_ di menu Omarchy dan pilih snapshot yang ingin Anda gunakan untuk boot. Mesin akan restart sekali ke dalamnya. Atau tahan Space saat mesin mulai untuk melihat menu boot, tempat setiap snapshot dicantumkan dari yang terbaru dengan versi Omarchy dan tanggalnya.

Snapshot melakukan boot dengan lapisan sementara di atasnya, jadi Anda dapat menggunakannya seperti biasa, tetapi apa pun yang Anda ubah akan hilang pada reboot berikutnya. Untuk mempertahankannya, jadikan itu sistem Anda: klik notifikasi yang muncul saat Anda masuk, pilih _System > Snapshots > Restore This Snapshot_, atau jalankan `omarchy-snapshot restore`. Pemulihan terjadi saat mesin restart. Sistem seperti sebelumnya tetap berada di menu boot sebagai _Before restore_, dan `omarchy-snapshot restore backup` mengembalikannya.

Dari terminal:

- `omarchy-snapshot list` mencantumkan snapshot yang dapat Anda gunakan untuk boot;
- `omarchy-snapshot boot 12` melakukan restart sekali ke snapshot 12;
- `omarchy-snapshot restore 12` menjadikan snapshot 12 sebagai sistem pada restart berikutnya, dan `omarchy-snapshot restore --cancel` membatalkan keputusan itu sebelum restart tersebut.

## Dengan Limine

Untuk melakukan boot dan memulihkan snapshot, Anda memilihnya dari boot loader Limine. Menu boot tetap tersembunyi secara default, jadi tekan tombol apa saja segera setelah Limine mulai untuk memunculkannya.

Dari layar itu, pilih snapshot yang ingin Anda gunakan untuk boot berdasarkan tanggal dan versi. Versi Omarchy pada saat snapshot diambil dapat dilihat di sudut kiri bawah.

 ![snapshots-bootloader](images/snapshots-bootloader.webp)

Saat Anda tiba di dalamnya, sebuah notifikasi akan muncul memberi tahu Anda bahwa Anda berada di snapshot yang dapat di-boot dan jika Anda mengkliknya, proses pemulihan akan dimulai. Sebagai alternatif, Anda dapat menggunakan `omarchy-snapshot restore`.

 ![snapshots-restore](images/snapshots-restore.webp)

## Apa saja yang dicakup pemulihan

Pemulihan mengembalikan filesystem root Anda, tetapi bukan `/home` Anda. Jadi ini berguna untuk membatalkan pembaruan sistem yang rusak, tetapi bukan untuk memulihkan file pribadi yang hilang.

Ini juga berarti direktori `~/.config` Anda tetap dipertahankan apa adanya. Jadi jika Anda kembali ke versi library atau aplikasi yang lebih lama yang menyimpan file konfigurasi dalam format baru, Anda harus membereskannya secara manual.

Hal yang sama berlaku untuk catatan Omarchy sendiri tentang migrasi mana yang sudah dijalankan: catatan itu berada di direktori home Anda, jadi tetap bertahan setelah pemulihan. Migrasi yang dijalankan setelah snapshot diambil tetap ditandai selesai, meskipun perubahan yang mereka buat pada filesystem root telah dibatalkan, dan `omarchy update` berikutnya tidak akan menjalankannya lagi. Jadi jika Anda memperbarui lagi setelah pemulihan dan sesuatu yang telah disiapkan pembaruan sebelumnya masih hilang, kemungkinan besar itulah alasannya.
