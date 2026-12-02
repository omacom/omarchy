# Memulai

Omarchy diinstal menggunakan ISO. Anda dapat memilih antara instalasi full-disk, yang mengambil alih seluruh drive, atau instalasi free-space, yang menempatkan Omarchy di ruang yang belum dialokasikan pada sebuah drive — begitulah cara Anda melakukan dual boot bersama Windows atau OS lain (lihat [instalasi dual-boot](50-dual-boot-install.md) — perlu diingat bahwa Anda harus mematikan BitLocker di Windows terlebih dahulu). Apa pun pilihannya, instalasi secara default menggunakan enkripsi penuh, dan opsi full-disk akan menghapus drive yang dipilih, jadi pastikan untuk membuat cadangan sebelum menggunakan drive yang sudah ada!

Pada Mac Apple Silicon, Anda menginstal dari macOS sebagai gantinya, tanpa ISO atau stik USB. Lihat [Omarchy untuk Apple Silicon](44-mac-support.md#omarchy-for-apple-silicon).

[Unduh ISO Omarchy](https://omarchy.org/) terlebih dahulu, letakkan di stik USB (gunakan [Rufus](https://rufus.ie/) di Windows, [balenaEtcher](https://etcher.balena.io/) di Mac, atau [caligula](https://github.com/ifd3f/caligula) di Linux), dan boot dari stik tersebut.

_Anda harus mematikan Secure Boot dan/atau TPM di BIOS. Anda harus mematikannya agar dapat menginstal Omarchy. Keduanya adalah skema keamanan Microsoft yang ditujukan untuk Windows dan distribusi Linux yang berafiliasi dengan Microsoft._

Kemudian jawab pertanyaan konfigurasi, dan konfirmasikan seperti ini:

 ![install-config](images/install-config.webp)

Kemudian pilih drive untuk instalasi Anda, dan duduk santai sambil menyaksikan pertunjukan instalasi berjalan. Prosesnya dapat selesai dalam waktu kurang dari satu menit pada mesin modern tercepat, tetapi seharusnya tidak memakan waktu lebih dari 5 menit bahkan pada komputer yang lebih lama.

 ![install-done](images/install-done.webp)

Sekarang Anda siap untuk Omarchy!

### Gunakan keyboard berkabel atau 2.4ghz!

Enkripsi full-disk tidak akan memungkinkan Anda memasukkan kata sandi dari keyboard Bluetooth saat startup. Sama seperti Anda tidak dapat menggunakan keyboard Bluetooth untuk masuk ke BIOS pada PC. Anda akan memerlukan keyboard yang menggunakan dongle 2.4ghz atau kabel (yang jauh lebih baik untuk latensi!). Secara pribadi saya sangat menyukai [Lofree Flow84](https://www.lofree.co/products/lofree-flow-the-smoothest-mechanical-keyboard)!

### Menginstal untuk pemilik lain

Jika Anda menyiapkan mesin untuk orang lain — anggota keluarga, karyawan baru, pembeli — Anda tidak seharusnya menjawab pertanyaan pribadi atas nama mereka. Tekan `Ctrl + C` pada layar paling pertama installer (pemilihan keyboard), dan Omarchy akan menawarkan untuk menyiapkan mesin untuk pemilik lain sebagai gantinya. Sistem langsung terinstal, tetapi semua pengaturan pribadi — tata letak keyboard, nama pengguna, kata sandi — ditunda hingga mesin boot untuk pertama kalinya. Drive tetap terenkripsi, dan kata sandi yang dipilih pemilik baru pada boot pertama tersebut juga menjadi kata sandi enkripsi. (Mesin yang sudah Anda gunakan juga dapat diserahkan tanpa instalasi ulang — lihat [menyetel ulang komputer](48-security.md).)

### Instalasi tanpa pengawasan

ISO juga dapat menginstal sepenuhnya dengan sendirinya — tanpa keyboard, tanpa wizard — ketika konfigurasinya diberikan pada drive kedua. Itulah cara memperlakukan Omarchy sebagai image dasar untuk VM dan mesin-mesin dalam armada. Lihat [instalasi tanpa pengawasan](51-unattended-installs.md).

### Enkripsi

Omarchy selalu diinstal dengan enkripsi. Itu adalah pilihan yang aman dan bertanggung jawab untuk komputer mana pun yang mungkin hilang atau dicuri. Anda tidak ingin siapa pun yang memiliki akses ke perangkat keras Anda dapat memperoleh data Anda!

Untuk mesin yang harus boot tanpa ada orang di sana untuk mengetikkan kata sandi disk, seperti mesin jarak jauh atau mesin yang telah Anda serahkan kepada agent, aktifkan [Login tanpa kata sandi](48-security.md#passwordless-login) sebagai gantinya.

### Bahasa

Omarchy berbicara dalam 50 bahasa — set yang sama dengan omarchy.org — dan bahasa Inggris adalah default-nya. Untuk beralih, buka menu Omarchy dan buka _Pengaturan > Wilayah > Bahasa_, atau jalankan `omarchy language <code>` di terminal (`omarchy language list` menampilkan kode-kodenya). Menu, desktop, dan notifikasi Omarchy sendiri langsung berubah bahasa, dan setiap aplikasi yang Anda buka setelahnya juga mengikutinya. Aplikasi yang sudah terbuka akan beralih setelah Anda memulai ulangnya.

Untuk mempertahankan bahasa tetapi menulis tanggal, waktu, angka, uang, satuan, dan ukuran kertas dengan cara wilayah lain (misalnya bahasa Inggris dengan tanggal Eropa dan jam 24 jam), pilih wilayah di bawah _Pengaturan > Wilayah > Format_, di mana setiap pilihan menampilkan contoh, atau jalankan `omarchy region formats <code>` (`omarchy region formats list` menampilkan kode-kodenya). _Sama seperti bahasa_ kembali ke format bawaan bahasa tersebut. Seperti peralihan bahasa, ini berlaku untuk aplikasi yang Anda buka setelahnya.

Omarchy tersedia dalam dua edisi. Edisi China memiliki mirror China Omarchy, dan aplikasi yang bekerja di China daratan sebagai pengganti aplikasi yang diblokir, beserta hotkey-nya; edisi global adalah semua yang lainnya. Installer memilih edisi China dari zona waktu China daratan. Untuk beralih, pilih _China_ atau _Global_ di bawah _Pengaturan > Wilayah > Edisi_, atau jalankan `omarchy region set cn` atau `omarchy region set global`. Ini langsung menambahkan aplikasi dan hotkey edisi tersebut dan memperbarui sistem dari mirror-nya; alat pengembang seperti npm, pip, dan Go akan mengikuti setelah restart berikutnya.

### Bantuan jika Anda buntu

Jika Anda buntu, Anda biasanya dapat menemukan seseorang yang bersedia membantu di kanal _#omarchy-help_ di [Discord komunitas](https://omarchy.org/discord).
