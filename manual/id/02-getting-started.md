# Memulai

Omarchy dipasang menggunakan ISO. Kamu bisa memilih antara pemasangan full-disk, yang mengambil alih seluruh drive, atau pemasangan free-space, yang menempatkan Omarchy di ruang yang belum dialokasikan pada sebuah drive — begitulah caramu dual boot bersama Windows atau OS lain (lihat [pemasangan dual-boot](50-dual-boot-install.md) — perlu diingat bahwa kamu harus mematikan BitLocker di Windows terlebih dahulu). Apa pun pilihannya, pemasangan secara default menggunakan enkripsi penuh, dan opsi full-disk akan menghapus drive yang dipilih, jadi pastikan untuk membuat cadangan sebelum menggunakan drive yang sudah ada!

Di Mac Apple Silicon, kamu memasangnya dari macOS saja, tanpa ISO atau stik USB. Lihat [Omarchy untuk Apple Silicon](44-mac-support.md#omarchy-for-apple-silicon).

[Unduh ISO Omarchy](https://omarchy.org/) terlebih dahulu, letakkan di stik USB (gunakan [Rufus](https://rufus.ie/) di Windows, [balenaEtcher](https://etcher.balena.io/) di Mac, atau [caligula](https://github.com/ifd3f/caligula) di Linux), dan boot dari stik tersebut.

_Kamu harus mematikan Secure Boot dan/atau TPM di BIOS. Kamu harus mematikan ini agar bisa memasang Omarchy. Keduanya adalah skema keamanan Microsoft yang ditujukan untuk Windows dan distribusi Linux yang berafiliasi dengan Microsoft._

Kemudian jawab pertanyaan konfigurasi, dan konfirmasikan seperti ini:

 ![install-config](images/install-config.webp)

Kemudian pilih drive untuk pemasanganmu, dan duduk santai sambil menonton pertunjukan pemasangannya berlangsung. Pemasangan bisa selesai dalam waktu kurang dari satu menit di mesin modern tercepat, tetapi tidak akan memakan waktu lebih dari 5 menit bahkan di komputer yang lebih tua.

 ![install-done](images/install-done.webp)

Sekarang kamu siap menggunakan Omarchy!

### Gunakan keyboard kabel atau 2.4ghz!

Enkripsi full-disk tidak akan memungkinkanmu memasukkan kata sandi dari keyboard Bluetooth saat startup. Sama seperti kamu tidak bisa menggunakan keyboard Bluetooth untuk masuk ke BIOS di PC. Kamu akan membutuhkan keyboard yang menggunakan dongle 2.4ghz atau kabel (yang jauh lebih enak untuk latensi, lagipula!). Aku pribadi sangat suka [Lofree Flow84](https://www.lofree.co/products/lofree-flow-the-smoothest-mechanical-keyboard)!

### Memasang untuk pemilik lain

Jika kamu menyiapkan mesin untuk orang lain — anggota keluarga, karyawan baru, pembeli — kamu tidak seharusnya menjawab pertanyaan pribadi atas nama mereka. Tekan `Ctrl + C` di layar paling pertama installer (pilihan keyboard), dan Omarchy akan menawarkan untuk menyiapkan mesin untuk pemilik lain. Sistem langsung dipasang, tetapi semua penyiapan pribadi — tata letak keyboard, nama pengguna, kata sandi — ditunda hingga mesin boot untuk pertama kalinya. Drive tetap terenkripsi secara default, dan kata sandi yang dipilih pemilik baru pada boot pertama itu juga menjadi kata sandi enkripsi. (Mesin yang sudah kamu gunakan juga bisa diserahkan tanpa pemasangan ulang — lihat [mengatur ulang komputer](48-security.md).)

### Pemasangan tanpa pengawasan

ISO juga bisa memasang sepenuhnya sendiri — tanpa keyboard, tanpa wizard — ketika konfigurasinya diberikan pada drive kedua. Itulah cara untuk memperlakukan Omarchy sebagai citra dasar untuk VM dan mesin-mesin dalam armada besar. Lihat [pemasangan tanpa pengawasan](51-unattended-installs.md).

### Enkripsi

Omarchy selalu dipasang dengan enkripsi. Ini adalah pilihan yang aman dan bertanggung jawab untuk komputer mana pun yang mungkin bisa hilang atau dicuri. Kamu tidak ingin siapa pun yang punya akses ke perangkat kerasmu bisa mendapatkan datamu!

Untuk mesin yang harus boot tanpa ada siapa pun di sana untuk mengetikkan kata sandi disk, seperti mesin jarak jauh atau mesin yang sudah kamu serahkan ke agent, aktifkan [Login tanpa kata sandi](48-security.md#passwordless-login) saja.

### Bahasa

Omarchy mendukung 50 bahasa — set yang sama dengan omarchy.org — dan bahasa Inggris adalah default-nya. Untuk beralih, buka menu Omarchy dan buka _Pengaturan > Wilayah > Bahasa_, atau jalankan `omarchy language <code>` di terminal (`omarchy language list` menampilkan kodenya). Menu, desktop, dan notifikasi Omarchy sendiri langsung berubah bahasa, dan setiap aplikasi yang kamu buka setelahnya juga mengikutinya. Aplikasi yang sudah terbuka akan beralih setelah kamu memulai ulangnya.

Untuk mempertahankan bahasanya tetapi menulis tanggal, waktu, angka, uang, satuan, dan ukuran kertas dengan cara wilayah lain (misalnya bahasa Inggris dengan tanggal Eropa dan jam 24 jam), pilih wilayah di _Pengaturan > Wilayah > Format_, tempat setiap pilihan menampilkan contoh, atau jalankan `omarchy region formats <code>` (`omarchy region formats list` menampilkan kodenya). _Sama seperti bahasa_ kembali ke format bahasanya sendiri. Seperti peralihan bahasa, ini menjangkau aplikasi yang kamu buka setelahnya.

Omarchy hadir dalam dua edisi. Edisi Tiongkok memiliki mirror Omarchy untuk Tiongkok, dan aplikasi yang berfungsi di Tiongkok daratan sebagai pengganti aplikasi yang diblokir, beserta hotkey-nya; edisi global adalah semua yang lainnya. Installer memilih edisi Tiongkok dari zona waktu Tiongkok daratan. Untuk beralih, pilih _Tiongkok_ atau _Global_ di _Pengaturan > Wilayah > Edisi_, atau jalankan `omarchy region set cn` atau `omarchy region set global`. Ini langsung menambahkan aplikasi dan hotkey edisi tersebut serta memperbarui sistem dari mirror-nya; alat pengembang seperti npm, pip, dan Go mengikuti setelah restart berikutnya. Di mesin ARM, paket sistem tetap berasal dari mirror global, karena mirror Tiongkok sejauh ini hanya membawa paket x86.

### Bantuan jika kamu mentok

Jika kamu mentok, kamu biasanya bisa menemukan seseorang yang bersedia membantu di kanal _#omarchy-help_ di [Discord komunitas](https://omarchy.org/discord).
