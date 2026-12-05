# Snapshot sistem

Kami mencipta snapshot secara automatik pada setiap kemas kini Omarchy, tetapi jika anda mahu mencipta snapshot anda sendiri, anda boleh menggunakan `omarchy-snapshot create`.

Cara anda but dan memulihkan snapshot bergantung pada pemuat but yang digunakan mesin anda semasa bermula. Pemasangan UEFI baharu menggunakan systemd-boot; pemasangan lama, mesin BIOS, dan Mac Intel menggunakan Limine. `omarchy-boot-backend` memberitahu anda yang mana satu anda gunakan. Pemasangan lama akan berpindah ke systemd-boot apabila anda menjalankan _Setup > Security > Secure Boot_ (lihat [Secure Boot](48-security.md#secure-boot)). Perpindahan itu tidak boleh dibatalkan dan akan memadam snapshot yang diambil sebelum itu, jadi pastikan dahulu anda tidak memerlukan mana-mana snapshot tersebut.

## Dengan systemd-boot

Pilih _System > Snapshots_ dalam menu Omarchy dan pilih snapshot yang anda mahu but masuk. Mesin akan dimulakan semula ke dalamnya sekali. Atau tahan Space semasa mesin bermula untuk melihat menu but, di mana setiap snapshot disenaraikan dengan yang terbaharu dahulu bersama versi Omarchy dan tarikhnya.

Snapshot dibut dengan lapisan sementara di atasnya, jadi anda boleh menggunakannya seperti biasa, tetapi apa-apa yang anda ubah akan hilang pada but semula seterusnya. Untuk mengekalkannya, jadikannya sistem anda: klik pemberitahuan yang muncul apabila anda log masuk, pilih _System > Snapshots > Restore This Snapshot_, atau jalankan `omarchy-snapshot restore`. Pemulihan berlaku semasa mesin dimulakan semula. Sistem seperti keadaannya sebelum ini kekal dalam menu but sebagai _Before restore_, dan `omarchy-snapshot restore backup` akan mengembalikannya.

Daripada terminal:

- `omarchy-snapshot list` menyenaraikan snapshot yang boleh anda but;
- `omarchy-snapshot boot 12` memulakan semula ke dalam snapshot 12 sekali;
- `omarchy-snapshot restore 12` menjadikan snapshot 12 sebagai sistem pada permulaan semula seterusnya, dan `omarchy-snapshot restore --cancel` membatalkan keputusan anda sebelum permulaan semula itu.

## Dengan Limine

Untuk but dan memulihkan snapshot, anda memilihnya daripada pemuat but Limine. Menu but kekal tersembunyi secara lalai, jadi tekan sebarang kekunci sebaik sahaja Limine bermula untuk memaparkannya.

Daripada skrin itu, pilih snapshot yang anda mahu but masuk berdasarkan tarikh dan versi. Versi Omarchy pada masa snapshot itu boleh dilihat di sudut kiri bawah.

 ![snapshots-bootloader](images/snapshots-bootloader.webp)

Apabila anda tiba di dalamnya, satu pemberitahuan akan muncul memaklumkan anda bahawa anda berada dalam snapshot yang boleh dibut dan jika anda mengkliknya, proses pemulihan akan bermula. Sebagai alternatif, anda boleh menggunakan `omarchy-snapshot restore`.

 ![snapshots-restore](images/snapshots-restore.webp)

## Apa yang diliputi oleh pemulihan

Pemulihan mengembalikan sistem fail root anda, tetapi bukan `/home` anda. Jadi ia berkesan untuk membatalkan kemas kini sistem yang rosak, tetapi bukan untuk memulihkan fail peribadi yang hilang.

Ini juga bermakna direktori `~/.config` anda dikekalkan seperti sedia ada. Jadi jika anda kembali kepada versi terdahulu bagi pustaka atau aplikasi yang menyimpan fail konfigurasi dalam format baharu, anda perlu menyelesaikannya sendiri secara manual.

Begitu juga dengan rekod Omarchy sendiri tentang migrasi mana yang telah dijalankan: ia berada dalam direktori home anda, jadi ia kekal selepas pemulihan. Migrasi yang dijalankan selepas snapshot diambil kekal ditandakan sebagai selesai, walaupun perubahan yang dibuatnya pada sistem fail root telah dibatalkan, dan `omarchy update` seterusnya tidak akan menjalankannya lagi. Jadi jika anda mengemas kini semula selepas pemulihan dan sesuatu yang telah disediakan oleh kemas kini terdahulu masih tiada, itulah kemungkinan besar sebabnya.
