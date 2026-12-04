# Memulai

Omarchy diinstal menggunakan ISO. Kamu bisa memilih antara instalasi full-disk, yang mengambil alih seluruh drive, atau instalasi free-space, yang menempatkan Omarchy di ruang yang belum dialokasikan pada sebuah drive — begitulah caramu dual boot bersama Windows atau OS lain (lihat [instalasi dual-boot](50-dual-boot-install.md) — perlu diingat kamu harus mematikan BitLocker di Windows terlebih dahulu). Apa pun pilihannya, instalasi secara default menggunakan enkripsi penuh, dan opsi full-disk akan menghapus drive yang dipilih, jadi pastikan untuk membuat cadangan sebelum menggunakan drive yang sudah ada!

Di Mac Apple Silicon, kamu menginstalnya dari macOS saja, tanpa ISO atau stik USB. Lihat [Omarchy untuk Apple Silicon](44-mac-support.md#omarchy-for-apple-silicon).

[Unduh ISO Omarchy](https://omarchy.org/) terlebih dahulu, letakkan di stik USB (gunakan [Rufus](https://rufus.ie/) di Windows, [balenaEtcher](https://etcher.balena.io/) di Mac, atau [caligula](https://github.com/ifd3f/caligula) di Linux), lalu boot dari stik tersebut.

Matikan **Secure Boot** di pengaturan UEFI sebelum mem-boot stik USB, tetapi biarkan **TPM 2.0** tetap menyala. Kamu bisa [menyiapkan Secure Boot](48-security.md#secure-boot) setelah Omarchy terinstal.

Lalu jawab pertanyaan konfigurasi, dan konfirmasikan seperti ini:

 ![install-config](images/install-config.webp)

Lalu pilih drive untuk instalasimu, dan duduk santai sambil menonton pertunjukan instalasinya. Ini bisa selesai dalam waktu kurang dari satu menit di mesin modern tercepat, tetapi seharusnya tidak memakan waktu lebih dari 5 menit bahkan di komputer yang lebih lama.

 ![install-done](images/install-done.webp)

Sekarang kamu siap untuk Omarchy!

### Gunakan keyboard berkabel atau 2.4ghz!

Enkripsi full-disk tidak akan mengizinkanmu memasukkan kata sandi dari keyboard Bluetooth saat startup. Sama seperti kamu tidak bisa menggunakan keyboard Bluetooth untuk masuk ke BIOS di PC. Kamu akan membutuhkan keyboard yang menggunakan dongle 2.4ghz atau kabel (yang jauh lebih enak untuk latensi lagipula!). Saya pribadi sangat menyukai [Lofree Flow84](https://www.lofree.co/products/lofree-flow-the-smoothest-mechanical-keyboard)!

### Menginstal untuk pemilik lain

Jika kamu menyiapkan mesin untuk orang lain — anggota keluarga, karyawan baru, pembeli — kamu tidak seharusnya menjawab pertanyaan pribadi atas nama mereka. Tekan `Ctrl + C` di layar paling pertama installer (pemilihan keyboard), dan Omarchy akan menawarkan untuk menyiapkan mesin untuk pemilik lain sebagai gantinya. Sistem langsung terinstal, tetapi semua pengaturan pribadi — tata letak keyboard, nama pengguna, kata sandi — ditunda sampai mesin boot untuk pertama kalinya. Drive tetap terenkripsi, dan kata sandi yang dipilih pemilik baru pada boot pertama itu juga menjadi kata sandi enkripsi. (Mesin yang sudah pernah kamu gunakan juga bisa diserahkan tanpa instal ulang — lihat [mengatur ulang komputer](48-security.md).)

### Instalasi tanpa pengawasan

ISO juga bisa menginstal sepenuhnya sendiri — tanpa keyboard, tanpa wizard — ketika diberikan konfigurasinya di drive kedua. Itulah cara untuk memperlakukan Omarchy sebagai image dasar untuk VM dan mesin-mesin dalam armada. Lihat [instalasi tanpa pengawasan](51-unattended-installs.md).

### Enkripsi

Omarchy selalu diinstal dengan enkripsi. Itulah pilihan yang aman dan bertanggung jawab untuk komputer mana pun yang bisa saja hilang atau dicuri. Kamu tidak ingin siapa pun yang memiliki akses ke perangkat kerasmu bisa mendapatkan datamu!

Untuk mesin yang harus boot tanpa ada siapa pun di sana untuk mengetikkan kata sandi disk, seperti mesin jarak jauh atau mesin yang sudah kamu serahkan ke agent, aktifkan [Login tanpa kata sandi](48-security.md#passwordless-login) sebagai gantinya.

### Bahasa

Omarchy mendukung 50 bahasa — set yang sama seperti omarchy.org — dan bahasa Inggris adalah default-nya. Untuk beralih, buka menu Omarchy dan pergi ke _Setup > Region > Language_, atau jalankan `omarchy language <code>` di terminal (`omarchy language list` menampilkan kode-kodenya). Menu, desktop, dan notifikasi Omarchy sendiri langsung berubah bahasa, dan setiap aplikasi yang kamu buka setelahnya juga mengikutinya. Aplikasi yang sudah terbuka akan beralih setelah kamu memulai ulang aplikasi tersebut.

Untuk tetap menggunakan bahasa yang sama tetapi menulis tanggal, waktu, angka, uang, satuan, dan ukuran kertas seperti yang dilakukan wilayah lain (bahasa Inggris dengan tanggal Eropa dan jam 24 jam, misalnya), pilih wilayah di bawah _Setup > Region > Formats_, di mana setiap pilihan menampilkan contoh, atau jalankan `omarchy region formats <code>` (`omarchy region formats list` menampilkan kode-kodenya). _Same as language_ kembali ke format bawaan bahasa tersebut. Seperti pergantian bahasa, ini berlaku untuk aplikasi yang kamu buka setelahnya.

Omarchy hadir dalam dua edisi. Edisi China memiliki mirror China milik Omarchy, dan aplikasi yang berfungsi di Tiongkok daratan sebagai pengganti aplikasi yang diblokir, beserta hotkey-nya; edisi global adalah untuk semua tempat lain. Installer memilih edisi China berdasarkan zona waktu Tiongkok daratan. Untuk beralih, pilih _China_ atau _Global_ di bawah _Setup > Region > Edition_, atau jalankan `omarchy region set cn` atau `omarchy region set global`. Ini langsung menambahkan aplikasi dan hotkey edisi tersebut serta memperbarui sistem dari mirror-nya; alat pengembang seperti npm, pip, dan Go akan menyusul setelah restart berikutnya.

### Bantuan jika kamu mentok

Jika kamu mentok, kamu biasanya bisa menemukan seseorang yang bersedia membantu di channel _#omarchy-help_ di [Discord komunitas](https://omarchy.org/discord).
