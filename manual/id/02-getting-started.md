# Menginstal Omarchy

Di Mac Apple Silicon, kamu menginstal dari macOS saja, tanpa ISO atau stik USB. Lihat [Omarchy untuk Apple Silicon](05-mac-support.md#omarchy-for-apple-silicon).

Di mesin lain yang didukung, Omarchy terinstal dari stik USB dalam waktu kurang dari satu menit di mesin modern tercepat dan tidak lebih dari 5 menit bahkan di komputer yang lebih lama. Instalasi selalu terenkripsi penuh, dan instalasi full-disk akan menghapus drive yang dipilih, jadi pastikan untuk membuat cadangan sebelum menggunakan drive yang sudah ada!

1. [Unduh ISO Omarchy](https://omarchy.org/) untuk mesinmu (lihat [ISO yang mana](#which-iso) di bawah).
2. Taruh di stik USB. Gunakan [Rufus](https://rufus.ie/) di Windows, [balenaEtcher](https://etcher.balena.io/) di Mac, atau [caligula](https://github.com/ifd3f/caligula) di Linux.
3. Matikan **Secure Boot** di pengaturan UEFI-mu (layar firmware yang disebut BIOS oleh PC lama), tapi biarkan **TPM 2.0** tetap menyala. Omarchy mendukung Secure Boot, tapi stik USB itu sendiri belum bisa mulai dengan fitur itu aktif, jadi kamu [mengaturnya](49-security.md#secure-boot) setelah Omarchy terinstal.
4. Boot dari stik tersebut.
5. Jawab pertanyaan konfigurasi, dan konfirmasi seperti ini:

![Tabel tinjauan installer berisi jawabanmu, dengan Yes dan "No, change it" di bawahnya](images/install-config.webp)

6. Pilih drive untuk instalasimu, dan duduk santai menonton pertunjukan instalasinya.

![Installer melaporkan bahwa Omarchy terinstal dalam 2.51 detik, dengan tombol Reboot Now](images/install-done.webp)

Sekarang kamu siap ber-Omarchy!

Belum siap menginstal? Tekan `Space` di layar sambutan installer untuk mencoba desktop Omarchy lengkap tanpa menyentuh disk-mu. Perangkat keras dan driver mesinmu disiapkan untuk sesi tersebut, jadi kamu bisa menguji Wi-Fi, suara, tema, dan aplikasi secara nyata.

### ISO yang mana

Ada tiga ISO, jadi pilih yang sesuai untuk mesinmu:

- **x86** untuk PC dengan prosesor Intel atau AMD.
- **ARM** untuk NVIDIA DGX Spark, laptop RTX Spark dari ASUS dan Dell, dan Raspberry Pi 4.
- **Snapdragon** untuk laptop dengan prosesor Qualcomm Snapdragon.

Di Tiongkok daratan, unduh ISO edisi Tiongkok dari [omarchy.cn](https://omarchy.cn/) sebagai gantinya.

### Full disk atau dual boot

Installer menawarkan dua jenis instalasi:

- **Instalasi full-disk** mengambil alih seluruh drive dan menghapusnya.
- **Instalasi free-space** menempatkan Omarchy di ruang yang belum dialokasikan pada sebuah drive. Begitulah cara kamu dual boot bersama Windows atau OS lain. Kamu harus mematikan BitLocker di Windows terlebih dahulu. Lihat [instalasi dual-boot](04-dual-boot-install.md).

### Gunakan keyboard berkabel atau 2.4ghz!

Enkripsi full-disk tidak akan mengizinkanmu memasukkan kata sandi dari keyboard Bluetooth saat startup, sama seperti kamu tidak bisa menggunakan keyboard Bluetooth untuk masuk ke BIOS di PC. Kamu akan membutuhkan keyboard yang menggunakan dongle 2.4ghz atau kabel (yang lagipula jauh lebih enak untuk latensi!). Saya pribadi suka banget [Lofree Flow84](https://www.lofree.co/products/lofree-flow-the-smoothest-mechanical-keyboard)!

### Menginstal untuk pemilik lain

Jika kamu menyiapkan mesin untuk orang lain (anggota keluarga, karyawan baru, pembeli), kamu tidak seharusnya menjawab pertanyaan pribadi atas nama mereka. Tekan `Ctrl + C` di layar paling pertama installer (pemilihan keyboard), dan Omarchy akan menawarkan untuk menyiapkan mesin untuk pemilik lain sebagai gantinya.

Sistem langsung terinstal, tapi semua penyiapan pribadi (tata letak keyboard, nama pengguna, kata sandi) ditunda sampai mesin boot untuk pertama kalinya. Drive tetap terenkripsi, dan kata sandi yang dipilih pemilik baru pada boot pertama itu juga menjadi kata sandi enkripsi.

Mesin yang sudah kamu gunakan juga bisa diserahkan tanpa instal ulang. Lihat [mengatur ulang komputer](49-security.md).

### Instalasi tanpa pengawasan

ISO juga bisa menginstal sepenuhnya sendiri, tanpa keyboard dan tanpa wizard, ketika konfigurasinya diberikan pada drive kedua. Itulah cara memperlakukan Omarchy sebagai base image untuk VM dan mesin-mesin fleet. Lihat [instalasi tanpa pengawasan](06-unattended-installs.md).

### Enkripsi

Tidak ada opsi untuk menginstal tanpa enkripsi. Itu pilihan yang aman dan bertanggung jawab untuk komputer mana pun yang bisa hilang atau dicuri. Kamu tidak ingin siapa pun yang punya akses ke perangkat kerasmu bisa mendapatkan datamu!

Untuk mesin yang harus boot tanpa ada orang di sana untuk mengetik kata sandi disk, seperti mesin jarak jauh atau mesin yang sudah kamu serahkan ke agent, aktifkan [Login tanpa kata sandi](49-security.md#passwordless-login) sebagai gantinya.

### Bahasa

Omarchy berbicara dalam 50 bahasa, kumpulan yang sama seperti omarchy.org, dan bahasa Inggris adalah default-nya. Untuk beralih, buka menu Omarchy dan pergi ke _Pengaturan > Wilayah > Bahasa_, atau jalankan `omarchy language <code>` di terminal (`omarchy language list` menampilkan kode-kodenya). Menu, desktop, dan notifikasi Omarchy sendiri langsung berubah bahasa, dan setiap aplikasi yang kamu buka setelahnya juga mengikutinya. Aplikasi yang sudah terbuka akan beralih setelah kamu memulai ulangnya.

![Menu Omarchy beralih antara bahasa Inggris, Catalan, Yunani, Polandia, dan Sinhala](images/language-menu.webp)

Untuk mempertahankan bahasa tapi menulis tanggal, waktu, angka, uang, satuan dan ukuran kertas dengan cara wilayah lain (bahasa Inggris dengan tanggal Eropa dan jam 24 jam, misalnya), pilih wilayah di bawah _Pengaturan > Wilayah > Format_, di mana setiap pilihan menampilkan contoh, atau jalankan `omarchy region formats <code>` (`omarchy region formats list` menampilkan kode-kodenya). _Sama seperti bahasa_ kembali ke format bawaan bahasa tersebut. Seperti pergantian bahasa, ini berlaku untuk aplikasi yang kamu buka setelahnya.

Omarchy hadir dalam dua edisi. Edisi China memiliki mirror China milik Omarchy (server tempat unduhan pembaruan berasal), dan aplikasi yang berfungsi di Tiongkok daratan sebagai pengganti aplikasi yang diblokir, beserta hotkey-nya. Edisi global adalah semua yang lainnya. Installer memilih edisi China dari zona waktu Tiongkok daratan.

Untuk beralih, pilih _China_ atau _Global_ di bawah _Pengaturan > Wilayah > Edisi_, atau jalankan `omarchy region set cn` atau `omarchy region set global`. Ini langsung menambahkan aplikasi dan hotkey edisi tersebut dan memperbarui sistem dari mirror-nya; alat pengembang seperti npm, pip dan Go mengikuti setelah restart berikutnya.

### Bantuan jika kamu mentok

Jika kamu mentok, kamu biasanya bisa menemukan seseorang yang bersedia membantu di kanal _#omarchy-help_ di [Discord komunitas](https://omarchy.org/discord).
