# Memulai

Omarchy diinstal menggunakan ISO. Anda dapat memilih antara instalasi full-disk, yang mengambil alih seluruh drive, atau instalasi free-space, yang menempatkan Omarchy di ruang yang belum dialokasikan pada sebuah drive — begitulah cara Anda melakukan dual boot bersama Windows atau OS lain (lihat [instalasi dual-boot](50-dual-boot-install.md) — perlu diingat bahwa Anda harus mematikan BitLocker di Windows terlebih dahulu). Apa pun pilihannya, instalasi secara default menggunakan enkripsi penuh, dan opsi full-disk akan menghapus drive yang dipilih, jadi pastikan untuk membuat cadangan sebelum menggunakan drive yang sudah ada!

Di Mac Apple Silicon, Anda menginstalnya dari macOS sebagai gantinya, tanpa ISO atau stik USB. Lihat [Omarchy untuk Apple Silicon](44-mac-support.md#omarchy-for-apple-silicon).

[Unduh ISO Omarchy](https://omarchy.org/) terlebih dahulu, taruh di stik USB (gunakan [Rufus](https://rufus.ie/) di Windows, [balenaEtcher](https://etcher.balena.io/) di Mac, atau [caligula](https://github.com/ifd3f/caligula) di Linux), lalu boot dari stik tersebut.

_Anda harus mematikan Secure Boot dan/atau TPM di BIOS. Anda harus mematikannya agar dapat menginstal Omarchy. Keduanya adalah skema keamanan Microsoft yang ditujukan untuk Windows dan distribusi Linux yang berafiliasi dengan Microsoft._

Kemudian jawab pertanyaan konfigurasi, dan konfirmasikan seperti ini:

 ![install-config](images/install-config.webp)

Kemudian pilih drive untuk instalasi Anda, lalu duduk santai dan saksikan pertunjukan instalasinya. Ini bisa selesai dalam waktu kurang dari satu menit di mesin modern tercepat, tetapi tidak akan memakan waktu lebih dari 5 menit bahkan di komputer yang lebih lama.

 ![install-done](images/install-done.webp)

Sekarang Anda siap ber-Omarchy!

### Gunakan keyboard berkabel atau 2.4ghz!

Enkripsi full-disk tidak akan memungkinkan Anda memasukkan kata sandi dari keyboard Bluetooth saat startup. Sama seperti Anda tidak bisa menggunakan keyboard Bluetooth untuk masuk BIOS di PC. Anda akan membutuhkan keyboard yang menggunakan dongle 2.4ghz atau kabel (yang jauh lebih menyenangkan untuk latensi!). Saya pribadi sangat menyukai [Lofree Flow84](https://www.lofree.co/products/lofree-flow-the-smoothest-mechanical-keyboard)!

### Menginstal untuk pemilik lain

Jika Anda menyiapkan mesin untuk orang lain — anggota keluarga, karyawan baru, pembeli — Anda tidak seharusnya menjawab pertanyaan pribadi atas nama mereka. Tekan `Ctrl + C` di layar paling pertama installer (pemilihan keyboard), dan Omarchy akan menawarkan untuk menyiapkan mesin untuk pemilik lain sebagai gantinya. Sistem langsung terinstal, tetapi semua penyiapan pribadi — tata letak keyboard, nama pengguna, kata sandi — ditunda hingga mesin boot untuk pertama kalinya. Drive tetap terenkripsi secara default, dan kata sandi yang dipilih pemilik baru pada boot pertama itu juga menjadi kata sandi enkripsi. (Mesin yang sudah Anda gunakan juga dapat diserahkan tanpa instal ulang — lihat [mengatur ulang komputer](48-security.md).)

### Instalasi tanpa pengawasan

ISO juga dapat menginstal sepenuhnya sendiri — tanpa keyboard, tanpa wizard — ketika diberikan konfigurasinya di drive kedua. Itulah cara memperlakukan Omarchy sebagai citra dasar untuk VM dan mesin-mesin dalam armada. Lihat [instalasi tanpa pengawasan](51-unattended-installs.md).

### Enkripsi

Omarchy selalu diinstal dengan enkripsi. Ini adalah pilihan yang aman dan bertanggung jawab untuk komputer mana pun yang mungkin hilang atau dicuri. Anda tidak ingin siapa pun yang memiliki akses ke perangkat keras Anda bisa mendapatkan data Anda!

Untuk mesin yang harus boot tanpa ada siapa pun di sana untuk mengetikkan kata sandi disk, seperti mesin jarak jauh atau mesin yang telah Anda serahkan kepada agent, aktifkan [Login tanpa kata sandi](48-security.md#passwordless-login) sebagai gantinya.

### Bahasa

Omarchy berbicara dalam 50 bahasa — rangkaian yang sama seperti omarchy.org — dan bahasa Inggris adalah default-nya. Untuk beralih, buka menu Omarchy dan pergi ke _Setup > Region > Language_, atau jalankan `omarchy language <code>` di terminal (`omarchy language list` menampilkan kode-kodenya). Menu, desktop, dan notifikasi Omarchy sendiri langsung berubah bahasa, dan setiap aplikasi yang Anda buka setelahnya juga mengikuti. Aplikasi yang sudah terbuka akan beralih setelah Anda memulai ulangnya.

Untuk mempertahankan bahasa tetapi menulis tanggal, waktu, angka, uang, satuan, dan ukuran kertas dengan cara yang dilakukan wilayah lain (misalnya bahasa Inggris dengan tanggal Eropa dan jam 24 jam), pilih wilayah di bawah _Setup > Region > Formats_, di mana setiap pilihan menampilkan contoh, atau jalankan `omarchy region formats <code>` (`omarchy region formats list` menampilkan kode-kodenya). _Same as language_ kembali ke format bawaan bahasa tersebut. Seperti peralihan bahasa, ini berlaku untuk aplikasi yang Anda buka setelahnya.

Omarchy hadir dalam dua edisi. Edisi China memiliki mirror China Omarchy, dan aplikasi yang berfungsi di Tiongkok daratan sebagai pengganti aplikasi yang diblokir, beserta hotkey-nya; edisi global adalah untuk semua yang lainnya. Installer memilih edisi China berdasarkan zona waktu Tiongkok daratan. Untuk beralih, pilih _China_ atau _Global_ di bawah _Setup > Region > Edition_, atau jalankan `omarchy region set cn` atau `omarchy region set global`. Ini langsung menambahkan aplikasi dan hotkey edisi tersebut serta memperbarui sistem dari mirror-nya; alat pengembang seperti npm, pip, dan Go mengikuti setelah restart Anda berikutnya.

### Bantuan jika Anda mentok

Jika Anda mentok, Anda biasanya dapat menemukan seseorang yang bersedia membantu di kanal _#omarchy-help_ di [Discord komunitas](https://omarchy.org/discord).
