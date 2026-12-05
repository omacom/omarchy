# Pembaruan

Omarchy dan paket-paket Anda tetap diperbarui melalui _Pembaruan > Omarchy_ di menu Omarchy (`Super + Space`).

Omarchy itu sendiri terpasang sebagai paket pacman biasa dari [Omarchy Package Repository](https://github.com/omacom-io/omarchy-pkgs), jadi pembaruan akan memasang [rilis Omarchy terbaru](https://github.com/omacom/omarchy/releases), menjalankan migrasi yang tertunda untuk menyelaraskan sistem Anda dengan versi terbaru, dan memperbarui semua paket sistem dari [Omarchy Arch Mirror](https://github.com/omacom-io/omarchy-mirror) dan [AUR](https://aur.archlinux.org/) (jika Anda telah memasang paket AUR apa pun).

Ketika rilis baru dibuat, ikon panah melingkar akan muncul di sebelah kanan jam Anda. Klik ikon tersebut dan proses pembaruan akan dimulai.

![update-available](images/update-available.webp)

### Empat saluran

Omarchy diperbarui melalui empat saluran: stable, RC, edge, dan dev. Instalasi baru dimulai di saluran stable (edge di Apple Silicon, tempat Anda dapat memilih stable di _Pembaruan > Saluran_), yang mengikuti [rilis resmi](https://github.com/omacom/omarchy/releases/), serta [mirror Arch Omarchy stable](https://github.com/omacom-io/omarchy-mirror) yang berjalan satu bulan di belakang versi terbaru, sehingga kami dapat menangkap ketidakcocokan baru yang memerlukan perubahan konfigurasi sebelum hal itu menyebabkan masalah bagi pengguna.

Namun jika Anda ingin membantu menemukan potensi masalah tersebut, Anda dapat menggunakan saluran edge. Saluran itu akan membuat paket Omarchy Anda mengikuti build pengembangan terbaru, dan memungkinkan Anda memperbarui ke paket Arch terbaru segera setelah tersedia. Anda hanya boleh melakukan ini jika Anda berpengalaman dengan Linux, dan tahu cara memulihkan sistem yang bermasalah.

Sebelum rilis besar baru apa pun, kami akan melakukan validasi akhir menggunakan saluran RC. Jika Anda tertarik membantu penyempurnaan akhir, datanglah berkumpul di #omarchy-release-candidates di Discord.

Terakhir, ada saluran dev, yang menghubungkan Omarchy langsung ke checkout git dari kode sumber di `~/omarchy`, digabungkan dengan paket edge. Anda hanya boleh menggunakan saluran ini jika Anda pengguna Linux berpengalaman, bekerja langsung pada Omarchy, dan bersedia menoleransi kerusakan.

Anda dapat berpindah antar saluran menggunakan _Pembaruan > Saluran_ dari menu Omarchy (atau `omarchy channel set <stable|rc|edge|dev>` di terminal, dengan `omarchy channel current` untuk melihat posisi Anda saat ini).

### Berpindah kernel

Omarchy mem-boot kernel `linux-omarchy` miliknya sendiri, tetapi Anda dapat mempertahankan kernel lain terpasang di sampingnya, seperti kernel Arch bawaan `linux` atau build eksperimental yang sedang Anda uji. Ketika ada lebih dari satu, _Pembaruan > Kernel_ di menu Omarchy mencantumkannya dengan tanda centang di samping kernel yang mem-boot secara default. Pilih yang lain, masukkan kata sandi Anda sekali, dan kernel itu akan mem-boot setelah restart berikutnya. Kernel lain tetap berada di menu boot, jadi Anda masih dapat memilih salah satu secara manual jika default baru memberi Anda masalah. Di terminal, gunakan `omarchy kernel` untuk melihat default saat ini, `omarchy kernel list` untuk melihat yang terpasang, dan `omarchy kernel set <kernel>` untuk berpindah.

### Pembaruan firmware

Paket Anda bukan satu-satunya yang menjadi usang. Banyak laptop dan periferal mengirimkan firmware BIOS, SSD, dan dock melalui Linux Vendor Firmware Service, dan _Pembaruan > Firmware_ di menu Omarchy akan mengambil dan memasang apa pun yang menunggu untuk perangkat keras Anda. Ini akan memasang `fwupd` saat pertama kali Anda menjalankannya. Banyak firmware hanya dapat ditulis saat reboot, jadi jangan terkejut jika Anda diminta untuk melakukannya.

Ketika Anda perlu mengubah pengaturan di BIOS itu sendiri, tahan `Alt` di menu sistem (`Super + Escape`) dan _Reboot_ berubah menjadi _Reboot to BIOS_, yang me-restart langsung ke pengaturan firmware tanpa harus menekan tombol yang tepat saat boot. Dari terminal, gunakan `omarchy system firmware`.

### Peringatan tentang pembaruan langsung pacman/yay

Jika Anda sudah familiar dengan Arch, Anda mungkin tergoda untuk langsung menjalankan `pacman -Syu` atau `yay -Syu` sendiri, tetapi jika Anda melakukannya, Anda akan melewatkan snapshot, migrasi, dan pembaruan konfigurasi yang dijalankan Omarchy bersama paket baru. Itulah mengapa Omarchy justru akan menghentikan peningkatan sistem langsung dan mengarahkan Anda ke `omarchy update` sebagai gantinya. (Jika Anda benar-benar tahu apa yang Anda lakukan, pelindung itu akan memberi tahu Anda cara melewatinya untuk satu transaksi.)

### Mengembalikan pembaruan yang buruk

Jika Anda pernah mengalami masalah setelah melakukan pembaruan, Anda dapat mengembalikan sistem Anda ke snapshot yang diambil sebelum pembaruan. Pada instalasi baru, pilih _Sistem > Snapshot_ di menu Omarchy, atau tahan `Space` saat mesin menyala, dan pilih snapshot dari sebelum pembaruan. Pada instalasi lama yang mem-boot dengan Limine, tekan tombol apa pun saat Limine dimulai dan pilih snapshot di sana. Lihat [snapshot sistem](47-system-snapshots.md) untuk menjadikan snapshot sebagai sistem Anda lagi.

![bootloader](images/bootloader.webp)

Jika entah bagaimana file konfigurasi Anda rusak, Anda juga dapat melakukan instalasi ulang Omarchy menggunakan `omarchy reinstall` di terminal. Ini akan memasang ulang semua paket default Omarchy, menempatkan Anda di stable (edge di Apple Silicon) dan menurunkan versi paket apa pun yang terlalu baru, serta mengatur ulang semua file konfigurasi. Perhatikan bahwa semua perubahan konfigurasi pengguna Anda terhadap default Omarchy akan ditimpa saat melakukan ini!
