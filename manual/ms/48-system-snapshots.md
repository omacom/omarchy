# Syot Sistem

Syot ialah salinan simpanan sistem anda yang boleh anda but semula apabila sesuatu rosak. Omarchy mengambil satu syot secara automatik sebelum setiap kemas kini, jadi kemas kini yang bermasalah tidak pernah lebih daripada satu mula semula untuk dibatalkan. Anda boleh mengambil syot anda sendiri pada bila-bila masa dengan `omarchy snapshot create`.

Syot melindungi sistem, bukan fail peribadi anda. Syot memulihkan sistem fail root, iaitu tempat sistem pengendalian dan pakejnya berada, tetapi bukan `/home`. Jadi syot ialah penyelesaian untuk kemas kini sistem yang rosak, dan bukan cara untuk memulihkan fail peribadi yang hilang. Untuk fail tersebut, anda memerlukan sandaran anda sendiri: lihat [syot bukan sandaran](#snapshots-are-not-backups).

## Bootloader yang manakah anda gunakan?

Bootloader ialah program kecil yang memulakan Omarchy apabila mesin dihidupkan, dan di situlah juga syot disenaraikan semasa but. Omarchy menggunakan salah satu daripada dua bootloader, dan langkah-langkahnya berbeza. Jalankan `omarchy boot backend` untuk melihat bootloader yang anda gunakan:

| Ia memaparkan | Anda menggunakan | Terdapat pada |
| --- | --- | --- |
| `systemd-boot` | systemd-boot | Pemasangan UEFI baharu |
| `limine` | Limine | Pemasangan lama, mesin BIOS dan Mac Intel |

## Dengan systemd-boot

1. **But syot.** Pilih _System > Snapshots_ dalam menu Omarchy (`Super + Space`) dan pilih syot yang anda mahu but. Mesin akan dimulakan semula ke dalam syot itu sekali. Jika sistem tidak dapat dimulakan cukup jauh untuk berbuat demikian, tahan `Space` semasa mesin dimulakan untuk melihat menu but, yang menyenaraikan setiap syot dengan yang terbaharu dahulu bersama versi Omarchy dan tarikhnya.
2. **Cubanya.** Syot dibut dengan lapisan sementara di atasnya, jadi anda boleh menggunakannya seperti biasa, tetapi apa-apa yang anda ubah akan hilang pada but semula berikutnya.
3. **Jadikannya sistem anda.** Klik pemberitahuan yang muncul apabila anda log masuk, pilih _System > Snapshots > Restore This Snapshot_, atau jalankan `omarchy snapshot restore`. Pemulihan berlaku semasa mesin dimulakan semula.

Sistem seperti sebelum pemulihan kekal dalam menu but sebagai _Before restore_, dan `omarchy snapshot restore backup` memulihkannya semula.

Dari terminal:

| Perintah | Fungsinya |
| --- | --- |
| `omarchy snapshot list` | Menyenaraikan syot yang boleh anda but |
| `omarchy snapshot boot 12` | Memulakan semula ke dalam syot 12 sekali |
| `omarchy snapshot restore 12` | Menjadikan syot 12 sebagai sistem pada mula semula berikutnya |
| `omarchy snapshot restore --cancel` | Membatalkan keputusan anda sebelum mula semula tersebut |

## Dengan Limine

1. **Buka menu but.** Menu ini kekal tersembunyi secara lalai, jadi tekan sebarang kekunci sebaik sahaja Limine bermula untuk memaparkannya.
2. **But syot.** Pilih syot yang anda mahu but berdasarkan tarikh dan versinya. Versi Omarchy pada masa syot diambil ditunjukkan di sudut kiri bawah.

   ![Menu but Limine dengan senarai syot bertarikh di bawah Omarchy](images/snapshots-bootloader.webp)

3. **Jadikannya sistem anda.** Sebaik sahaja anda log masuk, satu pemberitahuan akan muncul memberitahu anda bahawa anda berada dalam syot yang boleh dibut. Klik pemberitahuan itu untuk memulakan pemulihan, atau jalankan `omarchy snapshot restore`.

   ![Pemberitahuan yang menyatakan anda berada dalam syot dan perlu memulihkannya sebelum but semula](images/snapshots-restore.webp)

Pemasangan Limine beralih kepada systemd-boot apabila anda menjalankan _Setup > Security > Secure Boot_ (lihat [Secure Boot](49-security.md#secure-boot)). Peralihan itu tidak boleh dibatalkan dan memadamkan syot yang diambil sebelum itu, jadi pastikan dahulu bahawa anda tidak memerlukan mana-mana syot tersebut.

## Perkara yang tidak disentuh oleh pemulihan

Oleh kerana `/home` tidak dibatalkan, dua perkara boleh mengejutkan anda selepas pemulihan:

- **Direktori `~/.config` anda dikekalkan seperti sedia ada.** Jika anda kembali kepada versi terdahulu bagi pustaka atau aplikasi yang menyimpan fail konfigurasinya dalam format yang lebih baharu, anda perlu menyelesaikannya sendiri secara manual.
- **Rekod Omarchy tentang migrasi yang telah dijalankan juga dikekalkan.** Rekod itu berada dalam direktori home anda, jadi migrasi yang dijalankan selepas syot diambil kekal ditandakan sebagai selesai, walaupun perubahan yang dibuatnya pada sistem fail root telah dibatalkan, dan `omarchy update` seterusnya tidak akan menjalankannya semula. Jadi jika anda mengemas kini semula selepas pemulihan dan sesuatu yang telah disediakan oleh kemas kini terdahulu masih tiada, itulah kemungkinan puncanya.

## Syot bukan sandaran

Syot melindungi sistem, bukan kerja anda. Syot tidak merangkumi direktori home anda, dan syot berada pada pemacu yang sama dengan segala-galanya, jadi syot tidak boleh memulihkan fail yang anda padamkan, dan syot akan hilang jika pemacu rosak atau komputer riba dicuri. Omarchy tidak membuat sandaran fail anda untuk anda. Anda perlu memilih satu cara dan menyediakannya.

Perkara yang berbaloi disimpan semuanya berada dalam direktori home anda: dokumen, gambar dan projek anda, tetapan anda dalam `~/.config`, dan kunci anda dalam `~/.ssh`. Tiga cara mudah untuk menyimpan salinan kedua:

- **Segerakkan ke awan.** Pasang Dropbox dengan _Install > Service > Dropbox_ dan simpan dokumen anda dalam foldernya. Lihat [aplikasi dan perkhidmatan komersial](22-commercial-apps-services.md).
- **Salin ke pemacu luaran.** Sambungkannya dan semak tempat ia muncul dalam Files. Jika ia dilekapkan pada `/run/media/$USER/Backup`, jalankan `rsync -a ~/ "/run/media/$USER/Backup/home/"`. Salinan berikutnya menyalin fail yang telah berubah dan mengekalkan fail yang telah anda padamkan daripada komputer riba. Gunakan pemacu yang disulitkan jika anda menyalin fail sensitif seperti kunci SSH.
- **Salin ke mesin lain.** `rsync` yang sama berfungsi melalui SSH: `rsync -a ~/Work/ nas:Work/`. Untuk folder yang anda mahu cerminkan secara berterusan semasa anda bekerja, lihat `rsw` dalam [fungsi shell](28-shell-functions.md).

Kod paling selamat apabila ditolak ke remote git. Untuk mengetahui fail tetapan yang mana milik anda untuk disimpan, lihat [dotfiles](44-dotfiles.md).

Walau mana satu pun yang anda pilih, sandaran yang berada dalam beg yang sama dengan komputer riba hanya melindungi separuh daripada perkara yang boleh berlaku.
