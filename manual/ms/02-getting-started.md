# Bermula

Omarchy dipasang menggunakan ISO. Anda boleh memilih antara pemasangan cakera penuh, yang mengambil alih keseluruhan pemacu, atau pemasangan ruang kosong, yang meletakkan Omarchy dalam ruang yang belum diperuntukkan pada pemacu — begitulah cara anda membuat dwi-but bersama Windows atau OS lain (lihat [pemasangan dwi-but](50-dual-boot-install.md) — ambil perhatian bahawa anda perlu mematikan BitLocker dalam Windows terlebih dahulu). Walau apa pun caranya, pemasangan secara lalai menggunakan penyulitan penuh, dan pilihan cakera penuh akan memadam pemacu yang dipilih, jadi pastikan anda membuat sandaran sebelum menggunakan pemacu sedia ada!

Pada Mac Apple Silicon, anda memasangnya dari macOS pula, tanpa ISO atau batang USB. Lihat [Omarchy untuk Apple Silicon](44-mac-support.md#omarchy-for-apple-silicon).

[Muat turun ISO Omarchy](https://omarchy.org/) terlebih dahulu, letakkannya pada batang USB (gunakan [Rufus](https://rufus.ie/) pada Windows, [balenaEtcher](https://etcher.balena.io/) pada Mac, atau [caligula](https://github.com/ifd3f/caligula) pada Linux), dan but daripadanya.

_Anda mesti mematikan Secure Boot dan/atau TPM dalam BIOS. Anda perlu mematikan ini untuk dapat memasang Omarchy. Ini skim keselamatan Microsoft yang dimaksudkan untuk Windows dan pengedaran Linux yang bersekutu dengan Microsoft._

Kemudian jawab soalan konfigurasi, dan sahkannya seperti ini:

 ![install-config](images/install-config.webp)

Kemudian pilih pemacu untuk pemasangan anda, dan duduk berehat sambil menonton persembahan pemasangan berjalan. Ia boleh selesai dalam masa kurang seminit pada mesin moden terpantas, tetapi tidak sepatutnya mengambil masa lebih daripada 5 minit walaupun pada komputer yang lebih lama.

 ![install-done](images/install-done.webp)

Kini anda bersedia untuk Omarchy!

### Gunakan papan kekunci berwayar atau 2.4ghz!

Penyulitan cakera penuh tidak akan membenarkan anda memasukkan kata laluan daripada papan kekunci Bluetooth semasa permulaan. Sama seperti anda tidak boleh menggunakan papan kekunci Bluetooth untuk memasuki BIOS pada PC. Anda memerlukan papan kekunci yang sama ada menggunakan dongle 2.4ghz atau kabel (yang jauh lebih baik untuk kependaman lagipun!). Saya sendiri amat menyukai [Lofree Flow84](https://www.lofree.co/products/lofree-flow-the-smoothest-mechanical-keyboard)!

### Memasang untuk pemilik lain

Jika anda menyediakan mesin untuk orang lain — ahli keluarga, pekerja baharu, pembeli — anda tidak sepatutnya menjawab soalan peribadi bagi pihak mereka. Tekan `Ctrl + C` pada skrin pertama pemasang (pemilihan papan kekunci), dan Omarchy akan menawarkan untuk menyediakan mesin untuk pemilik lain pula. Sistem dipasang serta-merta, tetapi semua persediaan peribadi — susun atur papan kekunci, nama pengguna, kata laluan — ditangguhkan sehingga mesin dibut buat kali pertama. Pemacu masih disulitkan secara lalai, dan kata laluan yang dipilih oleh pemilik baharu pada but pertama itu juga menjadi kata laluan penyulitan. (Mesin yang telah anda gunakan juga boleh diserahkan tanpa pemasangan semula — lihat [menetapkan semula komputer](48-security.md).)

### Pemasangan tanpa pengawasan

ISO juga boleh dipasang sepenuhnya dengan sendiri — tanpa papan kekunci, tanpa wizard — apabila konfigurasinya diserahkan kepadanya pada pemacu kedua. Begitulah cara untuk menganggap Omarchy sebagai imej asas untuk VM dan mesin kumpulan. Lihat [pemasangan tanpa pengawasan](51-unattended-installs.md).

### Penyulitan

Omarchy sentiasa dipasang dengan penyulitan. Ini pilihan yang selamat dan bertanggungjawab untuk mana-mana komputer yang mungkin hilang atau dicuri. Anda tidak mahu sesiapa yang mempunyai akses kepada perkakasan anda dapat mendapatkan data anda!

Untuk mesin yang perlu dibut tanpa sesiapa di sana untuk menaip kata laluan cakera, seperti mesin jauh atau mesin yang telah anda serahkan kepada ejen, hidupkan [Log masuk tanpa kata laluan](48-security.md#passwordless-login) pula.

### Bahasa

Omarchy bertutur dalam 50 bahasa — set yang sama seperti omarchy.org — dan bahasa Inggeris ialah lalai. Untuk menukar, buka menu Omarchy dan pergi ke _Setup > Region > Language_, atau jalankan `omarchy language <code>` dalam terminal (`omarchy language list` menunjukkan kod-kodnya). Menu, desktop, dan pemberitahuan Omarchy sendiri bertukar bahasa serta-merta, dan setiap aplikasi yang anda buka selepas itu turut mengikutinya. Aplikasi yang sudah dibuka akan bertukar sebaik sahaja anda memulakannya semula.

Untuk mengekalkan bahasa tetapi menulis tarikh, masa, nombor, wang, unit dan saiz kertas mengikut cara rantau lain (bahasa Inggeris dengan tarikh Eropah dan jam 24 jam, contohnya), pilih rantau di bawah _Setup > Region > Formats_, yang setiap pilihannya menunjukkan sampel, atau jalankan `omarchy region formats <code>` (`omarchy region formats list` menunjukkan kod-kodnya). _Same as language_ kembali kepada format bahasa itu sendiri. Seperti pertukaran bahasa, ia menjangkau aplikasi yang anda buka selepas itu.

Omarchy hadir dalam dua edisi. Edisi China mempunyai cermin China Omarchy, dan aplikasi yang berfungsi di tanah besar China bagi menggantikan aplikasi yang disekat, dengan kekunci pintasnya; edisi global ialah semua yang lain. Pemasang memilih edisi China daripada zon waktu tanah besar China. Untuk menukar, pilih _China_ atau _Global_ di bawah _Setup > Region > Edition_, atau jalankan `omarchy region set cn` atau `omarchy region set global`. Ia menambah aplikasi dan kekunci pintas edisi itu dan mengemas kini sistem daripada cerminnya serta-merta; alat pembangun seperti npm, pip dan Go menyusul selepas anda memulakan semula kali seterusnya. Pada mesin ARM, pakej sistem terus datang daripada cermin global, kerana cermin China hanya membawa pakej x86 setakat ini.

### Bantuan jika anda tersangkut

Jika anda tersangkut, anda biasanya boleh menemui seseorang yang sudi membantu dalam saluran _#omarchy-help_ di [Discord komuniti](https://omarchy.org/discord).
