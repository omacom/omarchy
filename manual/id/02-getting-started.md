# Memulai

Omarchy diinstal menggunakan ISO. Anda dapat memilih antara instalasi full-disk, yang mengambil alih seluruh drive, atau instalasi free-space, yang menempatkan Omarchy di ruang yang belum dialokasikan pada sebuah drive — begitulah cara Anda melakukan dual boot bersama Windows atau OS lain (lihat [instalasi dual-boot](50-dual-boot-install.md) — perlu diingat bahwa Anda harus menonaktifkan BitLocker di Windows terlebih dahulu). Bagaimanapun juga, instalasinya selalu terenkripsi penuh, dan opsi full-disk akan menghapus drive yang dipilih, jadi pastikan untuk membuat backup sebelum menggunakan drive yang sudah ada!

Di Mac Apple Silicon, Anda menginstal dari macOS sebagai gantinya, tanpa ISO atau stik USB. Lihat [Omarchy untuk Apple Silicon](44-mac-support.md#omarchy-for-apple-silicon).

[Unduh ISO Omarchy](https://omarchy.org/) terlebih dahulu, taruh di stik USB (gunakan [Rufus](https://rufus.ie/) di Windows, [balenaEtcher](https://etcher.balena.io/) di Mac, atau [caligula](https://github.com/ifd3f/caligula) di Linux), lalu boot dari stik tersebut.

Ada tiga ISO, jadi pilih yang sesuai untuk mesin Anda:

- **x86** untuk PC dengan prosesor Intel atau AMD.
- **ARM** untuk NVIDIA DGX Spark, laptop RTX Spark dari ASUS dan Dell, dan Raspberry Pi 4.
- **Snapdragon** untuk laptop dengan prosesor Qualcomm Snapdragon.

Di Tiongkok daratan, unduh ISO edisi China dari [omarchy.cn](https://omarchy.cn/) sebagai gantinya.

Omarchy mendukung Secure Boot, dan Anda [mengaturnya](48-security.md#secure-boot) setelah Omarchy terinstal. Stik USB itu sendiri belum dapat dijalankan dengan fitur tersebut aktif, jadi nonaktifkan **Secure Boot** di pengaturan UEFI Anda sebelum mem-boot stik, tetapi biarkan **TPM 2.0** tetap aktif.

Belum siap menginstal? Tekan `Space` di layar sambutan installer untuk mencoba desktop Omarchy lengkap tanpa menyentuh disk Anda. Perangkat keras dan driver mesin Anda disiapkan untuk sesi tersebut, sehingga Anda dapat menguji Wi-Fi, suara, tema, dan aplikasi secara nyata.

Kemudian jawab pertanyaan konfigurasinya, dan konfirmasikan seperti ini:

 ![install-config](images/install-config.webp)

Kemudian pilih drive untuk instalasi Anda, lalu duduk santai dan saksikan pertunjukan instalasinya berjalan. Prosesnya dapat selesai dalam waktu kurang dari satu menit di mesin modern tercepat, tetapi seharusnya tidak memakan waktu lebih dari 5 menit bahkan di komputer yang lebih lama.

 ![install-done](images/install-done.webp)

Sekarang Anda siap ber-Omarchy!

### Gunakan keyboard berkabel atau 2.4ghz!

Enkripsi full-disk tidak akan mengizinkan Anda memasukkan kata sandi dari keyboard Bluetooth saat startup. Sama seperti Anda tidak dapat menggunakan keyboard Bluetooth untuk masuk ke BIOS di PC. Anda memerlukan keyboard yang menggunakan dongle 2.4ghz atau kabel (yang jauh lebih enak untuk latensi juga!). Saya pribadi sangat menyukai [Lofree Flow84](https://www.lofree.co/products/lofree-flow-the-smoothest-mechanical-keyboard)!

### Menginstal untuk pemilik lain

Jika Anda menyiapkan mesin untuk orang lain — anggota keluarga, karyawan baru, pembeli — Anda tidak seharusnya menjawab pertanyaan pribadi atas nama mereka. Tekan `Ctrl + C` di layar paling pertama installer (pilihan keyboard), dan Omarchy akan menawarkan untuk menyiapkan mesin untuk pemilik lain sebagai gantinya. Sistem langsung terinstal, tetapi semua pengaturan pribadi — tata letak keyboard, username, kata sandi — ditunda sampai mesin boot untuk pertama kalinya. Drive tetap terenkripsi, dan kata sandi yang dipilih pemilik baru pada boot pertama tersebut juga menjadi kata sandi enkripsinya. (Mesin yang sudah Anda gunakan juga dapat diserahkan tanpa instal ulang — lihat [mereset komputer](48-security.md).)

### Instalasi tanpa pendamping

ISO juga dapat menginstal sepenuhnya dengan sendirinya — tanpa keyboard, tanpa wizard — ketika diberikan konfigurasinya di drive kedua. Itulah cara untuk memperlakukan Omarchy sebagai base image untuk VM dan mesin-mesin fleet. Lihat [instalasi tanpa pendamping](51-unattended-installs.md).

### Enkripsi

Omarchy selalu diinstal dengan enkripsi. Itulah pilihan yang aman dan bertanggung jawab untuk komputer mana pun yang mungkin hilang atau dicuri. Anda tidak ingin siapa pun yang memiliki akses ke perangkat keras Anda dapat mengambil data Anda!

Untuk mesin yang harus boot tanpa ada orang di sana untuk mengetikkan kata sandi disk, seperti mesin remote atau mesin yang telah Anda serahkan kepada agent, aktifkan [Login tanpa kata sandi](48-security.md#passwordless-login) sebagai gantinya.

### Bahasa

Omarchy tersedia dalam 50 bahasa — kumpulan yang sama seperti omarchy.org — dan bahasa Inggris adalah default-nya. Untuk beralih, buka menu Omarchy dan masuk ke _Setup > Region > Language_, atau jalankan `omarchy language <code>` di terminal (`omarchy language list` menampilkan kode-kodenya). Menu, desktop, dan notifikasi Omarchy sendiri langsung berubah bahasa, dan setiap aplikasi yang Anda buka setelahnya juga mengikuti. Aplikasi yang sudah terbuka akan beralih setelah Anda me-restart aplikasi tersebut.

Untuk mempertahankan bahasa tetapi menulis tanggal, waktu, angka, uang, satuan, dan ukuran kertas dengan cara wilayah lain (bahasa Inggris dengan tanggal Eropa dan jam 24 jam, misalnya), pilih wilayah di _Setup > Region > Formats_, di mana setiap pilihan menampilkan contoh, atau jalankan `omarchy region formats <code>` (`omarchy region formats list` menampilkan kode-kodenya). _Same as language_ kembali ke format bawaan bahasa tersebut. Seperti pergantian bahasa, ini berlaku untuk aplikasi yang Anda buka setelahnya.

Omarchy hadir dalam dua edisi. Edisi China memiliki mirror China milik Omarchy, dan aplikasi yang berfungsi di Tiongkok daratan sebagai pengganti aplikasi yang diblokir, beserta hotkey-nya; edisi global adalah semua yang lainnya. Installer memilih edisi China dari zona waktu Tiongkok daratan. Untuk beralih, pilih _China_ atau _Global_ di _Setup > Region > Edition_, atau jalankan `omarchy region set cn` atau `omarchy region set global`. Itu akan menambahkan aplikasi dan hotkey edisi tersebut dan langsung memperbarui sistem dari mirror-nya; alat pengembang seperti npm, pip, dan Go akan mengikuti setelah restart berikutnya.

### Bantuan jika Anda mentok

Jika Anda mentok, Anda biasanya dapat menemukan seseorang yang bersedia membantu di channel _#omarchy-help_ di [Discord komunitas](https://omarchy.org/discord).
