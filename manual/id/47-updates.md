# Pembaruan

Satu entri menu menjaga semuanya tetap mutakhir: _Pembaruan > Omarchy_ di menu Omarchy (`Super + Space`), atau `omarchy update` di terminal. Ini memperbarui Omarchy itu sendiri dan setiap paket di sistem, dan mengambil [snapshot](48-system-snapshots.md) terlebih dahulu, jadi pembaruan yang buruk tidak pernah lebih jauh dari satu restart untuk dibatalkan.

Ketika rilis baru keluar, ikon panah melingkar muncul di sebelah kanan jam Anda. Klik ikon itu dan proses pembaruan akan dimulai.

![Ikon pembaruan di sebelah jam di bilah atas](images/update-available.webp)

### Apa yang dilakukan pembaruan

Omarchy itu sendiri diinstal sebagai paket pacman biasa (pacman adalah manajer paket Arch) dari [Omarchy Package Repository](https://github.com/omacom-io/omarchy-pkgs). Sebuah pembaruan:

1. Mengambil snapshot sistem apa adanya.
2. Menginstal [rilis Omarchy terbaru](https://github.com/omacom/omarchy/releases) dan memperbarui semua paket sistem dari [Omarchy Arch Mirror](https://github.com/omacom-io/omarchy-mirror).
3. Menjalankan migrasi yang masih tertunda, skrip-skrip kecil yang menyelaraskan pengaturan Anda yang ada dengan rilis baru.
4. Memperbarui paket dari [AUR](https://aur.archlinux.org/), jika Anda telah menginstal paket apa pun dari sana.

### Jangan memperbarui dengan pacman atau yay secara langsung

Jika Anda sudah familiar dengan Arch, Anda mungkin tergoda untuk langsung menjalankan `pacman -Syu` atau `yay -Syu` sendiri. Tapi dengan begitu Anda akan melewatkan snapshot, migrasi, dan pembaruan konfigurasi yang dijalankan Omarchy bersama dengan paket-paket baru. Karena itulah Omarchy menghentikan peningkatan sistem secara langsung dan mengarahkan Anda ke `omarchy update` sebagai gantinya. (Jika Anda benar-benar tahu apa yang Anda lakukan, pelindung ini akan memberi tahu Anda cara melewatinya untuk satu transaksi.)

### Mengembalikan pembaruan yang buruk

Jika Anda mengalami masalah setelah pembaruan, kembalikan sistem ke snapshot yang diambil tepat sebelum pembaruan itu. Pilih _Sistem > Snapshots_ di menu Omarchy, atau tahan `Space` saat mesin menyala, dan pilih snapshot dari sebelum pembaruan. Pada instalasi lama yang boot dengan Limine, tekan tombol apa saja saat Limine mulai dan pilih snapshot di sana. Lihat [snapshot sistem](48-system-snapshots.md) untuk prosedur lengkapnya, termasuk apa yang harus dilakukan ketika mesin tidak mau menyala sama sekali.

Jika file konfigurasi Anda yang rusak dan bukan pembaruannya, lihat [mengatur ulang ke default](44-dotfiles.md#resetting-to-the-defaults).

### Pembaruan firmware

Paket Anda bukan satu-satunya hal yang bisa menjadi usang. Banyak laptop dan periferal mengirimkan firmware BIOS, SSD, dan dock melalui Linux Vendor Firmware Service, dan _Pembaruan > Firmware_ di menu Omarchy akan mengambil dan menginstal apa pun yang sedang menunggu untuk perangkat keras Anda. Ini menginstal `fwupd` saat pertama kali Anda menjalankannya. Banyak firmware hanya bisa ditulis saat reboot, jadi jangan kaget jika Anda diminta untuk melakukannya.

Ketika Anda perlu mengubah pengaturan di BIOS itu sendiri, tahan `Alt` di menu sistem (`Super + Escape`) dan _Reboot_ berubah menjadi _Reboot ke BIOS_, yang melakukan restart langsung ke pengaturan firmware tanpa harus menekan tombol yang tepat saat boot. Dari terminal, perintahnya adalah `omarchy system firmware`.

### Empat saluran

Saluran menentukan seberapa segar pembaruan Anda. Kebanyakan orang sebaiknya tetap di stable.

| Saluran | Apa yang Anda dapatkan | Untuk siapa |
| --- | --- | --- |
| stable | [Rilis resmi](https://github.com/omacom/omarchy/releases/), plus [mirror Arch Omarchy stable](https://github.com/omacom-io/omarchy-mirror), yang tertinggal satu bulan di belakang paket Arch terbaru sehingga inkompatibilitas baru tertangkap sebelum menimbulkan masalah bagi Anda | Semua orang. Instalasi baru mulai di sini (edge di Apple Silicon, di mana Anda bisa memilih stable di bawah _Pembaruan > Saluran_). |
| RC | Kandidat rilis dari rilis besar berikutnya, untuk validasi akhir | Siapa saja yang ingin membantu penyempurnaan akhir. Ayo bergabung di #omarchy-release-candidates di Discord. |
| edge | Build pengembangan Omarchy terbaru, dan paket Arch terbaru segera setelah tersedia | Orang yang berpengalaman dengan Linux yang tahu cara memulihkan sistem yang bermasalah, dan ingin membantu menemukan masalah sejak dini. |
| dev | Omarchy yang ditautkan langsung ke checkout git kode sumber di `~/omarchy`, dikombinasikan dengan paket edge | Pengguna Linux berpengalaman yang bekerja langsung di Omarchy, dan bersedia menoleransi kerusakan. |

Beralih antar saluran menggunakan _Pembaruan > Saluran_ dari menu Omarchy, atau `omarchy channel set <stable|rc|edge|dev>` di terminal, dengan `omarchy channel current` untuk melihat Anda berada di mana.

### Mengganti kernel

Kernel adalah inti Linux, bagian yang berkomunikasi dengan perangkat keras Anda. Omarchy boot dengan kernel `linux-omarchy` miliknya sendiri, tetapi Anda bisa tetap menginstal kernel lain di sampingnya, seperti kernel Arch bawaan `linux` atau build eksperimental yang sedang Anda uji.

Ketika ada lebih dari satu, _Pembaruan > Kernel_ di menu Omarchy mencantumkannya dengan tanda centang di sebelah kernel yang boot secara default. Pilih yang lain, masukkan kata sandi Anda sekali, dan kernel itu akan boot setelah restart berikutnya. Kernel lain tetap berada di menu boot, jadi Anda masih bisa memilihnya secara manual jika default baru memberi Anda masalah.

Di terminal:

- `omarchy kernel` menunjukkan default saat ini.
- `omarchy kernel list` menunjukkan apa yang terinstal.
- `omarchy kernel set <kernel>` mengganti.
