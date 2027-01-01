# Menginstal Omarchy

Di Mac Apple Silicon, Anda menginstal dari macOS sebagai gantinya, tanpa ISO atau stik USB. Lihat [Omarchy untuk Apple Silicon](05-mac-support.md#omarchy-for-apple-silicon).

Di mesin lain yang didukung, Omarchy terinstal dari stik USB hanya dalam beberapa detik pada mesin modern tercepat dan tidak lebih dari 30 detik bahkan pada komputer yang lebih lama. Instalasi selalu terenkripsi penuh, dan instalasi full-disk menghapus seluruh isi drive yang dipilih, jadi pastikan untuk membuat cadangan sebelum menggunakan drive yang sudah ada!

1. [Unduh ISO Omarchy](https://omarchy.org/) untuk mesin Anda (lihat [ISO yang mana](#which-iso) di bawah).
2. Taruh di stik USB. Gunakan [Rufus](https://rufus.ie/) di Windows, [balenaEtcher](https://etcher.balena.io/) di Mac, atau [caligula](https://github.com/ifd3f/caligula) di Linux.
3. Matikan **Secure Boot** di pengaturan UEFI Anda (layar firmware yang disebut BIOS oleh PC lama), tetapi biarkan **TPM 2.0** tetap menyala. Omarchy mendukung Secure Boot, tetapi stik USB-nya sendiri belum bisa menyala dengan fitur itu aktif, jadi Anda [mengaturnya](49-security.md#secure-boot) setelah Omarchy terinstal.
4. Boot dari stik tersebut.
5. Jawab pertanyaan konfigurasi, dan konfirmasikan seperti ini:

   ![Tabel tinjauan installer berisi jawaban Anda, dengan Yes dan "No, change it" di bawahnya](images/install-config.webp)

6. Pilih drive untuk instalasi Anda, lalu duduk santai dan saksikan pertunjukan instalasinya.

   ![Installer melaporkan bahwa Omarchy terinstal dalam 2.51 detik, dengan tombol Reboot Now](images/install-done.webp)

Sekarang Anda siap ber-Omarchy!

Belum siap menginstal? Tekan `Space` di layar sambutan installer untuk mencoba desktop Omarchy lengkap tanpa menyentuh disk Anda. Perangkat keras dan driver mesin Anda diatur untuk sesi tersebut, jadi Anda bisa menguji Wi-Fi, suara, tema, dan aplikasi secara nyata.

### ISO yang Mana

Ada tiga ISO, jadi pilih yang sesuai untuk mesin Anda:

- **x86** untuk PC dengan prosesor Intel atau AMD.
- **ARM** untuk NVIDIA DGX Spark, laptop RTX Spark dari ASUS dan Dell, dan Raspberry Pi 4.
- **Snapdragon** untuk laptop dengan prosesor Qualcomm Snapdragon.

Di Tiongkok daratan, unduh ISO edisi China dari [omarchy.cn](https://omarchy.cn/) sebagai gantinya.

### Full disk atau dual boot

Installer menawarkan dua jenis instalasi:

- **Instalasi full-disk** mengambil alih seluruh drive dan menghapus seluruh isinya.
- **Instalasi free-space** menempatkan Omarchy di ruang yang belum teralokasi pada sebuah drive. Begitulah cara Anda melakukan dual boot bersama Windows atau OS lain. Anda harus mematikan BitLocker di Windows terlebih dahulu. Lihat [instalasi dual-boot](04-dual-boot-install.md).

### Gunakan keyboard berkabel atau 2.4ghz!

Enkripsi full-disk tidak akan mengizinkan Anda memasukkan kata sandi dari keyboard Bluetooth saat startup, sama seperti Anda tidak bisa menggunakan keyboard Bluetooth untuk masuk ke BIOS di PC. Anda membutuhkan keyboard yang menggunakan dongle 2.4ghz atau kabel (yang juga jauh lebih enak untuk latensi!). Saya pribadi menyukai [Lofree Flow84](https://www.lofree.co/products/lofree-flow-the-smoothest-mechanical-keyboard)!

### Menginstal untuk pemilik lain

Jika Anda menyiapkan mesin untuk orang lain (anggota keluarga, karyawan baru, pembeli), Anda tidak seharusnya menjawab pertanyaan pribadi atas nama mereka. Tekan `Ctrl + C` di layar paling pertama installer (pemilihan keyboard), dan Omarchy akan menawarkan untuk menyiapkan mesin untuk pemilik lain sebagai gantinya.

Sistem langsung terinstal, tetapi semua pengaturan pribadi (tata letak keyboard, nama pengguna, kata sandi) ditunda hingga mesin boot untuk pertama kalinya. Drive tetap terenkripsi, dan kata sandi yang dipilih pemilik baru pada boot pertama itu juga menjadi kata sandi enkripsi.

Mesin yang sudah pernah Anda gunakan juga bisa diserahkan tanpa instal ulang. Lihat [mengatur ulang komputer](49-security.md).

### Instalasi tanpa pengawasan

ISO juga bisa menginstal sepenuhnya sendiri, tanpa keyboard dan tanpa wizard, ketika diberikan konfigurasinya pada drive kedua. Itulah cara memperlakukan Omarchy sebagai image dasar untuk VM dan mesin-mesin dalam armada. Lihat [instalasi tanpa pengawasan](06-unattended-installs.md).

### Enkripsi

Tidak ada opsi untuk menginstal tanpa enkripsi. Itu pilihan yang aman dan bertanggung jawab untuk komputer mana pun yang mungkin hilang atau dicuri. Anda tidak ingin siapa pun yang punya akses ke perangkat keras Anda bisa mendapatkan data Anda!

Untuk mesin yang harus boot tanpa ada orang di sana untuk mengetikkan kata sandi disk, seperti mesin jarak jauh atau mesin yang Anda serahkan kepada agent, aktifkan [Login tanpa kata sandi](49-security.md#passwordless-login) sebagai gantinya.

### Bantuan jika Anda mengalami kesulitan

Jika Anda mengalami kesulitan, Anda biasanya bisa menemukan seseorang yang bersedia membantu di kanal _#omarchy-help_ di [Discord komunitas](https://omarchy.org/discord).
