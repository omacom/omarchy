# Permulaan

Omarchy dipasang menggunakan ISO. Anda boleh memilih antara pemasangan cakera penuh, yang mengambil alih keseluruhan pemacu, atau pemasangan ruang kosong, yang meletakkan Omarchy dalam ruang yang belum diperuntukkan pada pemacu — begitulah caranya anda melakukan dwi-but bersama Windows atau OS lain (lihat [pemasangan dwi-but](50-dual-boot-install.md) — ambil perhatian bahawa anda perlu mematikan BitLocker dalam Windows terlebih dahulu). Walau apa pun cara yang dipilih, pemasangan secara lalai menggunakan penyulitan penuh, dan pilihan cakera penuh akan memadamkan pemacu yang dipilih, jadi pastikan anda membuat sandaran sebelum menggunakan pemacu sedia ada!

Pada Mac Apple Silicon, anda memasangnya daripada macOS pula, tanpa ISO atau batang USB. Lihat [Omarchy untuk Apple Silicon](44-mac-support.md#omarchy-for-apple-silicon).

[Muat turun ISO Omarchy](https://omarchy.org/) terlebih dahulu, letakkannya pada batang USB (gunakan [Rufus](https://rufus.ie/) pada Windows, [balenaEtcher](https://etcher.balena.io/) pada Mac, atau [caligula](https://github.com/ifd3f/caligula) pada Linux), dan but daripadanya.

_Anda mesti mematikan Secure Boot dan/atau TPM dalam BIOS. Anda perlu mematikan kedua-duanya untuk dapat memasang Omarchy. Kedua-duanya ialah skim keselamatan Microsoft yang dimaksudkan untuk Windows dan pengedaran Linux yang bersekutu dengan Microsoft._

Kemudian jawab soalan konfigurasi, dan sahkannya seperti ini:

 ![install-config](images/install-config.webp)

Kemudian pilih pemacu untuk pemasangan anda, dan duduk bersandar sambil menonton persembahan pemasangan berjalan. Ia boleh selesai dalam masa kurang daripada seminit pada mesin moden terpantas, tetapi tidak sepatutnya mengambil masa lebih daripada 5 minit walaupun pada komputer yang lebih lama.

 ![install-done](images/install-done.webp)

Kini anda sudah bersedia untuk Omarchy!

### Gunakan papan kekunci berwayar atau 2.4ghz!

Penyulitan cakera penuh tidak akan membenarkan anda memasukkan kata laluan daripada papan kekunci Bluetooth semasa permulaan. Sama seperti anda tidak boleh menggunakan papan kekunci Bluetooth untuk memasuki BIOS pada PC. Anda memerlukan papan kekunci yang sama ada menggunakan dongle 2.4ghz atau kabel (yang juga jauh lebih baik dari segi kependaman!). Secara peribadi saya sangat menyukai [Lofree Flow84](https://www.lofree.co/products/lofree-flow-the-smoothest-mechanical-keyboard)!

### Memasang untuk pemilik lain

Jika anda menyediakan mesin untuk orang lain — ahli keluarga, pekerja baharu, pembeli — anda tidak sepatutnya menjawab soalan peribadi bagi pihak mereka. Tekan `Ctrl + C` pada skrin pertama pemasang (pemilihan papan kekunci), dan Omarchy akan menawarkan untuk menyediakan mesin untuk pemilik lain sebaliknya. Sistem akan dipasang serta-merta, tetapi semua persediaan peribadi — susun atur papan kekunci, nama pengguna, kata laluan — ditangguhkan sehingga mesin but buat kali pertama. Pemacu masih disulitkan secara lalai, dan kata laluan yang dipilih pemilik baharu pada but pertama itu juga menjadi kata laluan penyulitan. (Mesin yang telah anda gunakan juga boleh diserahkan tanpa pemasangan semula — lihat [menetapkan semula komputer](48-security.md).)

### Pemasangan tanpa pengawasan

ISO juga boleh dipasang sepenuhnya dengan sendiri — tanpa papan kekunci, tanpa wizard — apabila konfigurasinya diberikan pada pemacu kedua. Itulah cara untuk melayan Omarchy sebagai imej asas untuk VM dan kumpulan mesin. Lihat [pemasangan tanpa pengawasan](51-unattended-installs.md).

### Penyulitan

Omarchy sentiasa dipasang dengan penyulitan. Ia adalah pilihan yang selamat dan bertanggungjawab untuk mana-mana komputer yang mungkin hilang atau dicuri. Anda tidak mahu sesiapa yang mempunyai akses kepada perkakasan anda dapat mendapatkan data anda!

Untuk mesin yang perlu but tanpa sesiapa di sana untuk menaip kata laluan cakera, seperti mesin jauh atau mesin yang telah anda serahkan kepada agent, hidupkan [Log masuk tanpa kata laluan](48-security.md#passwordless-login) sebaliknya.

### Bahasa

Omarchy bertutur dalam 50 bahasa — set yang sama seperti omarchy.org — dan bahasa Inggeris ialah bahasa lalai. Untuk menukar, buka menu Omarchy dan pergi ke _Tetapan > Wilayah > Bahasa_, atau jalankan `omarchy language <code>` dalam terminal (`omarchy language list` menunjukkan kod-kodnya). Menu, desktop, dan pemberitahuan Omarchy sendiri bertukar bahasa serta-merta, dan setiap aplikasi yang anda buka selepas itu juga mengikutinya. Aplikasi yang telah dibuka akan bertukar setelah anda memulakannya semula.

Untuk mengekalkan bahasa tetapi menulis tarikh, masa, nombor, wang, unit dan saiz kertas seperti yang dilakukan oleh wilayah lain (bahasa Inggeris dengan tarikh Eropah dan jam 24 jam, sebagai contoh), pilih wilayah di bawah _Tetapan > Wilayah > Format_, di mana setiap pilihan menunjukkan contoh, atau jalankan `omarchy region formats <code>` (`omarchy region formats list` menunjukkan kod-kodnya). _Sama seperti bahasa_ kembali kepada format bahasa itu sendiri. Seperti pertukaran bahasa, ia akan mencapai aplikasi yang anda buka selepas itu.

Omarchy hadir dalam dua edisi. Edisi China mempunyai cermin China Omarchy, dan aplikasi yang berfungsi di tanah besar China sebagai ganti aplikasi yang disekat, dengan kekunci pintasnya; edisi global ialah segala-galanya yang lain. Pemasang memilih edisi China daripada zon masa tanah besar China. Untuk menukar, pilih _China_ atau _Global_ di bawah _Tetapan > Wilayah > Edisi_, atau jalankan `omarchy region set cn` atau `omarchy region set global`. Ia menambah aplikasi dan kekunci pintas edisi itu dan mengemas kini sistem daripada cerminnya serta-merta; alat pembangun seperti npm, pip dan Go akan menyusul selepas anda memulakan semula komputer pada kali seterusnya. Pada Apple Silicon, pakej Asahi masih datang daripada GitHub, jadi mengemas kini di sana memerlukan GitHub boleh dicapai.

### Bantuan jika anda tersekat

Jika anda tersekat, anda biasanya boleh menemui seseorang yang sudi membantu dalam saluran _#omarchy-help_ di [Discord komuniti](https://omarchy.org/discord).
