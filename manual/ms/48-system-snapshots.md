# Syot Kilat Sistem

Syot kilat ialah salinan sistem anda yang disimpan dan boleh anda but semula apabila sesuatu rosak. Omarchy mengambil satu secara automatik sebelum setiap kemas kini, jadi kemas kini yang buruk tidak pernah lebih daripada satu mula semula untuk dibatalkan. Anda boleh mengambil syot kilat anda sendiri pada bila-bila masa dengan `omarchy snapshot create`.

Syot kilat meliputi sistem, bukan fail anda sendiri. Ia membawa kembali sistem fail root, iaitu tempat sistem pengendalian dan pakej-pakejnya berada, tetapi bukan `/home`. Jadi ia adalah pembaikan untuk kemas kini sistem yang rosak, dan bukan cara untuk memulihkan fail peribadi yang hilang. Untuk itu anda memerlukan sandaran anda sendiri: lihat [syot kilat bukan sandaran](#snapshots-are-not-backups).

## Pemuat but yang mana anda miliki?

Pemuat but ialah program kecil yang memulakan Omarchy apabila mesin dihidupkan, dan di situlah juga syot kilat disenaraikan semasa but. Omarchy menggunakan salah satu daripada dua, dan langkah-langkahnya berbeza. Jalankan `omarchy boot backend` untuk melihat yang mana anda miliki:

| Ia mencetak | Anda mempunyai | Ditemui pada |
| --- | --- | --- |
| `systemd-boot` | systemd-boot | Pemasangan UEFI baharu |
| `limine` | Limine | Pemasangan lama, mesin BIOS, dan Intel Macs |

## Dengan systemd-boot

1. **But syot kilat.** Pilih _System > Snapshots_ dalam menu Omarchy (`Super + Space`) dan pilih syot kilat yang anda mahu but ke dalamnya. Mesin dimulakan semula ke dalamnya sekali. Jika sistem tidak dapat bermula cukup jauh untuk itu, tahan `Space` semasa mesin bermula untuk melihat menu but, di mana setiap syot kilat disenaraikan dengan yang terbaharu dahulu bersama versi Omarchy dan tarikhnya.
2. **Cubanya.** Syot kilat dibut dengan lapisan sementara di atasnya, jadi anda boleh menggunakannya seperti biasa, tetapi apa-apa yang anda ubah akan hilang pada but semula seterusnya.
3. **Jadikannya sistem anda.** Klik pemberitahuan yang muncul apabila anda log masuk, pilih _System > Snapshots > Restore This Snapshot_, atau jalankan `omarchy snapshot restore`. Pemulihan berlaku semasa mesin dimulakan semula.

Sistem seperti sebelum pemulihan kekal dalam menu but sebagai _Before restore_, dan `omarchy snapshot restore backup` mengembalikannya semula.

Daripada terminal:

| Perintah | Apa yang dilakukannya |
| --- | --- |
| `omarchy snapshot list` | Menyenaraikan syot kilat yang anda boleh but |
| `omarchy snapshot boot 12` | Dimulakan semula ke syot kilat 12 sekali |
| `omarchy snapshot restore 12` | Menjadikan syot kilat 12 sebagai sistem pada mula semula seterusnya |
| `omarchy snapshot restore --cancel` | Membatalkan keputusan anda sebelum mula semula itu |

## Dengan Limine

1. **Buka menu but.** Ia kekal tersembunyi secara lalai, jadi tekan sebarang kekunci sebaik sahaja Limine bermula untuk memaparkannya.
2. **But syot kilat.** Pilih syot kilat yang anda mahu but ke dalamnya berdasarkan tarikh dan versi. Versi Omarchy pada masa syot kilat itu ditunjukkan di penjuru kiri bawah.

![Menu but Limine dengan senarai syot kilat bertarikh di bawah Omarchy](images/snapshots-bootloader.webp)

3. **Jadikannya sistem anda.** Sebaik sahaja anda log masuk, satu pemberitahuan muncul memberitahu anda bahawa anda berada dalam syot kilat yang boleh dibut. Klik pemberitahuan itu untuk memulakan pemulihan, atau jalankan `omarchy snapshot restore`.

![Pemberitahuan yang mengatakan anda berada dalam syot kilat dan perlu memulihkannya sebelum but semula](images/snapshots-restore.webp)

Pemasangan Limine berpindah ke systemd-boot apabila anda menjalankan _Setup > Security > Secure Boot_ (lihat [Secure Boot](49-security.md#secure-boot)). Perpindahan itu tidak boleh dibatalkan dan memadam syot kilat yang diambil sebelumnya, jadi pastikan anda tidak memerlukan mana-mana daripadanya terlebih dahulu.

## Apa yang tidak disentuh oleh pemulihan

Oleh kerana `/home` tidak digulung balik, dua perkara boleh mengejutkan anda selepas pemulihan:

- **Direktori `~/.config` anda dikekalkan sebagaimana adanya.** Jika anda bergulung balik ke versi terdahulu bagi pustaka atau aplikasi yang menyimpan fail konfigurasinya dalam format yang lebih baharu, anda perlu menyelesaikannya sendiri secara manual.
- **Rekod Omarchy tentang migrasi mana yang telah dijalankan juga dikekalkan.** Ia berada dalam direktori rumah anda, jadi migrasi yang dijalankan selepas syot kilat diambil kekal ditanda sebagai selesai, walaupun perubahan yang dibuatnya pada sistem fail root telah digulung balik, dan `omarchy update` yang seterusnya tidak akan menjalankannya lagi. Jadi jika anda mengemas kini semula selepas pemulihan dan sesuatu yang telah disediakan oleh kemas kini terdahulu masih tiada, itulah sebab yang paling mungkin.

## Syot kilat bukan sandaran

Syot kilat melindungi sistem, bukan kerja anda. Ia tidak termasuk direktori rumah anda, dan ia berada pada pemacu yang sama seperti segala-galanya, jadi ia tidak boleh membawa kembali fail yang anda padam, dan ia akan hilang jika pemacu rosak atau komputer riba dicuri. Omarchy tidak membuat sandaran fail anda untuk anda. Anda perlu memilih satu cara dan menyediakannya sendiri.

Perkara yang berbaloi disimpan semuanya berada dalam direktori rumah anda: dokumen, gambar, dan projek anda, tetapan anda dalam `~/.config`, dan kunci anda dalam `~/.ssh`. Tiga cara mudah untuk menyimpan salinan kedua:

- **Segerakkan ke awan.** Pasang Dropbox dengan _Install > Service > Dropbox_ dan simpan dokumen anda dalam foldernya. Lihat [aplikasi dan perkhidmatan komersial](22-commercial-apps-services.md).
- **Salin ke pemacu luaran.** Palamkannya dan semak di mana ia muncul dalam Files. Jika ia melekap pada `/run/media/$USER/Backup`, jalankan `rsync -a ~/ "/run/media/$USER/Backup/home/"`. Jalankan kemudian menyalin fail yang berubah dan mengekalkan fail yang telah anda padam daripada komputer riba. Gunakan pemacu tersulit jika anda menyalin fail sensitif seperti kunci SSH.
- **Salin ke mesin lain.** `rsync` yang sama berfungsi melalui SSH: `rsync -a ~/Work/ nas:Work/`. Untuk folder yang anda mahu dicerminkan secara berterusan semasa anda bekerja, lihat `rsw` dalam [fungsi shell](28-shell-functions.md).

Kod paling selamat apabila ditolak ke remote git. Untuk fail tetapan mana yang milik anda untuk disimpan, lihat [dotfiles](44-dotfiles.md).

Mana-mana yang anda pilih, sandaran yang berada dalam beg yang sama dengan komputer riba hanya melindungi separuh daripada apa yang boleh berlaku salah.
