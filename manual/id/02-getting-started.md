# Memulai

Omarchy diinstal menggunakan ISO. Anda dapat memilih antara instalasi disk penuh, yang mengambil alih seluruh drive, atau instalasi ruang kosong, yang menempatkan Omarchy di ruang yang belum dialokasikan pada sebuah drive — begitulah cara Anda melakukan dual boot bersama Windows atau OS lain (lihat [instalasi dual-boot](50-dual-boot-install.md) — perlu diketahui bahwa Anda harus menonaktifkan BitLocker di Windows terlebih dahulu). Apa pun pilihannya, instalasi secara default menggunakan enkripsi penuh, dan opsi disk penuh akan menghapus drive yang dipilih, jadi pastikan untuk membuat cadangan sebelum menggunakan drive yang sudah ada!

Di Mac Apple Silicon, Anda menginstal dari macOS sebagai gantinya, tanpa ISO atau stik USB. Lihat [Omarchy untuk Apple Silicon](44-mac-support.md#omarchy-for-apple-silicon).

[Unduh ISO Omarchy](https://omarchy.org/) terlebih dahulu, taruh di stik USB (gunakan [Rufus](https://rufus.ie/) di Windows, [balenaEtcher](https://etcher.balena.io/) di Mac, atau [caligula](https://github.com/ifd3f/caligula) di Linux), lalu boot dari stik tersebut.

_Anda harus menonaktifkan Secure Boot dan/atau TPM di BIOS. Anda harus menonaktifkannya agar dapat menginstal Omarchy. Keduanya adalah skema keamanan Microsoft yang dimaksudkan untuk Windows dan distribusi Linux yang berafiliasi dengan Microsoft._

Kemudian jawab pertanyaan konfigurasi, dan konfirmasikan seperti ini:

 ![install-config](images/install-config.webp)

Kemudian pilih drive untuk instalasi Anda, lalu duduk santai dan saksikan pertunjukan instalasinya. Ini bisa selesai dalam waktu kurang dari satu menit di mesin modern tercepat, tetapi tidak akan memakan waktu lebih dari 5 menit bahkan di komputer yang lebih lama.

 ![install-done](images/install-done.webp)

Sekarang Anda siap ber-Omarchy!

### Gunakan keyboard kabel atau 2.4ghz!

Enkripsi disk penuh tidak akan mengizinkan Anda memasukkan kata sandi dari keyboard Bluetooth saat startup. Sama seperti Anda tidak dapat menggunakan keyboard Bluetooth untuk masuk ke BIOS di PC. Anda memerlukan keyboard yang menggunakan dongle 2.4ghz atau kabel (yang lagipula jauh lebih enak untuk latensi!). Saya pribadi sangat suka [Lofree Flow84](https://www.lofree.co/products/lofree-flow-the-smoothest-mechanical-keyboard)!

### Menginstal untuk pemilik lain

Jika Anda menyiapkan mesin untuk orang lain — anggota keluarga, karyawan baru, pembeli — Anda tidak boleh menjawab pertanyaan pribadi atas nama mereka. Tekan `Ctrl + C` di layar paling pertama installer (pilihan keyboard), dan Omarchy akan menawarkan untuk menyiapkan mesin untuk pemilik lain sebagai gantinya. Sistem langsung terinstal, tetapi semua pengaturan pribadi — tata letak keyboard, nama pengguna, kata sandi — ditunda sampai mesin boot untuk pertama kalinya. Drive tetap terenkripsi secara default, dan kata sandi yang dipilih pemilik baru pada boot pertama itu juga menjadi kata sandi enkripsi. (Mesin yang sudah pernah Anda gunakan juga dapat diserahkan tanpa instal ulang — lihat [menyetel ulang komputer](48-security.md).)

### Instalasi tanpa pengawasan

ISO juga dapat menginstal sepenuhnya sendiri — tanpa keyboard, tanpa wizard — jika konfigurasinya diberikan melalui drive kedua. Itulah cara memperlakukan Omarchy sebagai citra dasar untuk VM dan mesin-mesin dalam armada. Lihat [instalasi tanpa pengawasan](51-unattended-installs.md).

### Enkripsi

Omarchy selalu diinstal dengan enkripsi. Ini adalah pilihan yang aman dan bertanggung jawab untuk komputer mana pun yang bisa hilang atau dicuri. Anda tidak ingin siapa pun yang memiliki akses ke perangkat keras Anda dapat mengambil data Anda!

Untuk mesin yang harus boot tanpa ada orang di sana untuk mengetikkan kata sandi disk, seperti mesin jarak jauh atau mesin yang telah Anda serahkan kepada agen, aktifkan [Login tanpa kata sandi](48-security.md#passwordless-login) sebagai gantinya.

### Bahasa

Omarchy berbicara dalam 50 bahasa — set yang sama seperti omarchy.org — dan bahasa Inggris adalah default-nya. Untuk beralih, buka menu Omarchy dan pergi ke _Pengaturan > Wilayah > Bahasa_, atau jalankan `omarchy language <code>` di terminal (`omarchy language list` menampilkan kode-kodenya). Menu, desktop, dan notifikasi Omarchy sendiri langsung berubah bahasa, dan setiap aplikasi yang Anda buka setelahnya juga mengikutinya. Aplikasi yang sudah terbuka akan beralih setelah Anda memulai ulangnya.

Untuk mempertahankan bahasa tetapi menulis tanggal, waktu, angka, uang, satuan, dan ukuran kertas seperti yang dilakukan wilayah lain (misalnya bahasa Inggris dengan tanggal Eropa dan jam 24 jam), pilih wilayah di bawah _Pengaturan > Wilayah > Format_, di mana setiap pilihan menampilkan contoh, atau jalankan `omarchy region formats <code>` (`omarchy region formats list` menampilkan kode-kodenya). _Sama seperti bahasa_ kembali ke format bawaan bahasa tersebut. Seperti pergantian bahasa, ini berlaku untuk aplikasi yang Anda buka setelahnya.

Omarchy hadir dalam dua edisi. Edisi Tiongkok memiliki mirror Tiongkok Omarchy, dan aplikasi yang berfungsi di Tiongkok daratan sebagai pengganti aplikasi yang diblokir, beserta hotkey-nya; edisi global adalah sisanya. Installer memilih edisi Tiongkok dari zona waktu Tiongkok daratan. Untuk beralih, pilih _Tiongkok_ atau _Global_ di bawah _Pengaturan > Wilayah > Edisi_, atau jalankan `omarchy region set cn` atau `omarchy region set global`. Ini langsung menambahkan aplikasi dan hotkey edisi tersebut serta memperbarui sistem dari mirror-nya; alat pengembang seperti npm, pip, dan Go akan mengikuti setelah restart berikutnya. Di Apple Silicon, paket Asahi tetap berasal dari GitHub, jadi memperbarui di sana memerlukan GitHub agar dapat dijangkau.

### Bantuan jika Anda tersangkut

Jika Anda tersangkut, biasanya Anda dapat menemukan seseorang yang bersedia membantu di kanal _#omarchy-help_ di [Discord komunitas](https://omarchy.org/discord).
