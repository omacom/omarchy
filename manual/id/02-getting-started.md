# Memulai

Omarchy diinstal menggunakan ISO. Kamu bisa memilih antara instalasi full-disk, yang mengambil alih seluruh drive, atau instalasi free-space, yang menempatkan Omarchy di ruang yang belum dialokasikan pada sebuah drive — begitulah caranya kamu melakukan dual boot bersama Windows atau OS lain (lihat [instalasi dual-boot](50-dual-boot-install.md) — perlu diperhatikan bahwa kamu harus mematikan BitLocker di Windows terlebih dahulu). Apa pun pilihannya, instalasi secara default menggunakan enkripsi penuh, dan opsi full-disk akan menghapus drive yang dipilih, jadi pastikan untuk membuat cadangan sebelum menggunakan drive yang sudah ada!

Di Mac Apple Silicon, kamu menginstalnya dari macOS sebagai gantinya, tanpa ISO atau stik USB. Lihat [Omarchy untuk Apple Silicon](44-mac-support.md#omarchy-for-apple-silicon).

[Unduh ISO Omarchy](https://omarchy.org/) terlebih dahulu, masukkan ke stik USB (gunakan [Rufus](https://rufus.ie/) di Windows, [balenaEtcher](https://etcher.balena.io/) di Mac, atau [caligula](https://github.com/ifd3f/caligula) di Linux), dan boot dari stik tersebut.

_Kamu harus mematikan Secure Boot dan/atau TPM di BIOS. Kamu harus mematikan ini agar bisa menginstal Omarchy. Ini adalah skema keamanan Microsoft yang dimaksudkan untuk Windows dan distribusi Linux yang berafiliasi dengan Microsoft._

Lalu jawab pertanyaan konfigurasinya, dan konfirmasikan seperti ini:

 ![install-config](images/install-config.webp)

Lalu pilih drive untuk instalasimu, dan duduk santai menyaksikan pertunjukan instalasinya berjalan. Prosesnya bisa selesai dalam waktu kurang dari satu menit di mesin modern tercepat, tapi seharusnya tidak memakan waktu lebih dari 5 menit bahkan di komputer yang lebih tua.

 ![install-done](images/install-done.webp)

Sekarang kamu siap menggunakan Omarchy!

### Gunakan keyboard berkabel atau 2.4ghz!

Enkripsi full-disk tidak akan mengizinkanmu memasukkan kata sandi dari keyboard Bluetooth saat startup. Sama seperti kamu tidak bisa menggunakan keyboard Bluetooth untuk masuk ke BIOS di PC. Kamu akan membutuhkan keyboard yang menggunakan dongle 2.4ghz atau kabel (yang juga jauh lebih enak soal latensi!). Saya pribadi sangat menyukai [Lofree Flow84](https://www.lofree.co/products/lofree-flow-the-smoothest-mechanical-keyboard)!

### Menginstal untuk pemilik lain

Jika kamu sedang menyiapkan mesin untuk orang lain — anggota keluarga, karyawan baru, pembeli — kamu tidak seharusnya menjawab pertanyaan-pertanyaan pribadi atas nama mereka. Tekan `Ctrl + C` di layar paling pertama installer (pemilihan keyboard), dan Omarchy akan menawarkan untuk menyiapkan mesin untuk pemilik lain sebagai gantinya. Sistemnya langsung terinstal, tapi semua penyiapan pribadi — tata letak keyboard, nama pengguna, kata sandi — ditunda sampai mesin boot untuk pertama kalinya. Drive tetap terenkripsi secara default, dan kata sandi yang dipilih pemilik baru pada boot pertama itu juga menjadi kata sandi enkripsinya. (Mesin yang sudah pernah kamu gunakan juga bisa diserahkan tanpa instal ulang — lihat [mereset komputer](48-security.md).)

### Instalasi tanpa pengawasan

ISO ini juga bisa menginstal sepenuhnya sendiri — tanpa keyboard, tanpa wizard — ketika diberi konfigurasinya pada drive kedua. Itulah cara memperlakukan Omarchy sebagai citra dasar untuk VM dan mesin-mesin dalam jumlah besar. Lihat [instalasi tanpa pengawasan](51-unattended-installs.md).

### Enkripsi

Omarchy selalu diinstal dengan enkripsi. Itu adalah pilihan yang aman dan bertanggung jawab untuk komputer mana pun yang mungkin hilang atau dicuri. Kamu tidak ingin siapa pun yang memiliki akses ke perangkat kerasmu bisa mendapatkan datamu!

Untuk mesin yang harus boot tanpa ada siapa pun di sana untuk mengetikkan kata sandi disk, seperti mesin jarak jauh atau mesin yang sudah kamu serahkan kepada agent, aktifkan [Login tanpa kata sandi](48-security.md#passwordless-login) sebagai gantinya.

### Bahasa

Omarchy berbicara dalam 50 bahasa — rangkaian yang sama seperti di omarchy.org — dan bahasa Inggris adalah default-nya. Untuk beralih, buka menu Omarchy dan buka _Setup > Region > Language_, atau jalankan `omarchy language <code>` di terminal (`omarchy language list` menampilkan kode-kodenya). Menu, desktop, dan notifikasi Omarchy sendiri langsung berubah bahasa, dan setiap aplikasi yang kamu buka setelahnya juga mengikutinya. Aplikasi yang sudah terbuka akan beralih begitu kamu memulai ulangnya.

Untuk mempertahankan bahasanya tapi menulis tanggal, waktu, angka, uang, satuan, dan ukuran kertas dengan cara yang digunakan wilayah lain (misalnya, bahasa Inggris dengan tanggal Eropa dan jam 24 jam), pilih wilayah di _Setup > Region > Formats_, di mana setiap pilihan menampilkan contoh, atau jalankan `omarchy region formats <code>` (`omarchy region formats list` menampilkan kode-kodenya). _Same as language_ kembali ke format bawaan bahasa itu sendiri. Seperti pergantian bahasa, ini berlaku untuk aplikasi yang kamu buka setelahnya.

### Bantuan jika kamu mentok

Jika kamu mentok, kamu biasanya bisa menemukan seseorang yang bersedia membantu di kanal _#omarchy-help_ di [Discord komunitas](https://omarchy.org/discord).
