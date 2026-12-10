# Memasang Omarchy

Pada Mac Apple Silicon, anda memasang daripada macOS sebaliknya, tanpa ISO atau batang USB. Lihat [Omarchy untuk Apple Silicon](05-mac-support.md#omarchy-for-apple-silicon).

Pada mesin lain yang disokong, Omarchy memasang daripada batang USB dalam masa kurang seminit pada mesin moden terpantas dan tidak lebih daripada 5 minit walaupun pada komputer yang lebih lama. Pemasangan ini sentiasa disulitkan sepenuhnya, dan pemasangan cakera penuh akan memadam pemacu yang dipilih, jadi pastikan anda membuat sandaran sebelum menggunakan pemacu sedia ada!

1. [Muat turun ISO Omarchy](https://omarchy.org/) untuk mesin anda (lihat [ISO yang mana](#which-iso) di bawah).
2. Letakkannya pada batang USB. Gunakan [Rufus](https://rufus.ie/) pada Windows, [balenaEtcher](https://etcher.balena.io/) pada Mac, atau [caligula](https://github.com/ifd3f/caligula) pada Linux.
3. Matikan **Secure Boot** dalam tetapan UEFI anda (skrin firmware yang PC lama panggil BIOS), tetapi biarkan **TPM 2.0** hidup. Omarchy menyokong Secure Boot, tetapi batang USB itu sendiri belum boleh bermula dengannya hidup, jadi anda [menyediakannya](49-security.md#secure-boot) sebaik sahaja Omarchy dipasang.
4. But daripada batang itu.
5. Jawab soalan konfigurasi, dan sahkannya seperti ini:

![Jadual semakan pemasang bagi jawapan anda, dengan Yes dan "No, change it" di bawah](images/install-config.webp)

6. Pilih pemacu untuk pemasangan anda, dan duduk bersandar sambil menonton persembahan pemasangan berlangsung.

![Pemasang melaporkan bahawa Omarchy telah dipasang dalam 2.51 saat, dengan butang Reboot Now](images/install-done.webp)

Kini anda bersedia untuk Omarchy!

Belum bersedia untuk memasang? Tekan `Space` pada skrin alu-aluan pemasang untuk mencuba desktop Omarchy penuh tanpa menyentuh cakera anda. Perkakasan dan pemacu mesin anda disediakan untuk sesi itu, jadi anda boleh menguji Wi-Fi, bunyi, tema, dan aplikasi secara sebenar.

### ISO Yang Mana

Terdapat tiga ISO, jadi pilih yang sesuai untuk mesin anda:

- **x86** untuk PC dengan pemproses Intel atau AMD.
- **ARM** untuk NVIDIA DGX Spark, komputer riba RTX Spark daripada ASUS dan Dell, dan Raspberry Pi 4.
- **Snapdragon** untuk komputer riba dengan pemproses Qualcomm Snapdragon.

Di tanah besar China, muat turun ISO edisi China daripada [omarchy.cn](https://omarchy.cn/) sebaliknya.

### Cakera penuh atau dwi-but

Pemasang menawarkan dua jenis pemasangan:

- **Pemasangan cakera penuh** mengambil alih keseluruhan pemacu dan memadamnya.
- **Pemasangan ruang kosong** meletakkan Omarchy dalam ruang yang tidak diperuntukkan pada pemacu. Begitulah cara anda membuat dwi-but bersama Windows atau OS lain. Anda perlu mematikan BitLocker dalam Windows terlebih dahulu. Lihat [pemasangan dwi-but](04-dual-boot-install.md).

### Gunakan papan kekunci berwayar atau 2.4ghz!

Penyulitan cakera penuh tidak akan membenarkan anda memasukkan kata laluan daripada papan kekunci Bluetooth semasa permulaan, sama seperti anda tidak boleh menggunakan papan kekunci Bluetooth untuk memasuki BIOS pada PC. Anda memerlukan papan kekunci yang sama ada menggunakan dongle 2.4ghz atau kabel (yang jauh lebih baik untuk kependaman lagipun!). Saya sendiri amat menyukai [Lofree Flow84](https://www.lofree.co/products/lofree-flow-the-smoothest-mechanical-keyboard)!

### Memasang untuk pemilik lain

Jika anda menyediakan mesin untuk orang lain (ahli keluarga, pekerja baharu, pembeli), anda tidak sepatutnya menjawab soalan peribadi bagi pihak mereka. Tekan `Ctrl + C` pada skrin paling pertama pemasang (pemilihan papan kekunci), dan Omarchy akan menawarkan untuk menyediakan mesin untuk pemilik lain sebaliknya.

Sistem dipasang serta-merta, tetapi semua persediaan peribadi (susun atur papan kekunci, nama pengguna, kata laluan) ditangguhkan sehingga mesin dibut buat kali pertama. Pemacu masih disulitkan, dan kata laluan yang dipilih oleh pemilik baharu pada but pertama itu menjadi kata laluan penyulitan juga.

Mesin yang anda sudah gunakan juga boleh diserahkan tanpa pemasangan semula. Lihat [menetapkan semula komputer](49-security.md).

### Pemasangan tanpa pengawasan

ISO juga boleh memasang sepenuhnya sendiri, tanpa papan kekunci dan tanpa wizard, apabila konfigurasinya diserahkan kepadanya pada pemacu kedua. Itulah cara untuk menganggap Omarchy sebagai imej asas untuk VM dan mesin fleet. Lihat [pemasangan tanpa pengawasan](06-unattended-installs.md).

### Penyulitan

Tiada pilihan untuk memasang tanpa penyulitan. Ia pilihan yang selamat dan bertanggungjawab untuk mana-mana komputer yang mungkin hilang atau dicuri. Anda tidak mahu sesiapa yang mempunyai capaian kepada perkakasan anda dapat mendapatkan data anda!

Untuk mesin yang perlu dibut tanpa sesiapa di situ untuk menaip kata laluan cakera, seperti mesin jauh atau mesin yang anda serahkan kepada agent, hidupkan [Log masuk tanpa kata laluan](49-security.md#passwordless-login) sebaliknya.

### Bahasa

Omarchy bertutur dalam 50 bahasa, set yang sama seperti omarchy.org, dan bahasa Inggeris ialah lalai. Untuk menukar, buka menu Omarchy dan pergi ke _Setup > Region > Language_, atau jalankan `omarchy language <code>` dalam terminal (`omarchy language list` menunjukkan kod-kodnya). Menu, desktop, dan notifikasi Omarchy sendiri bertukar bahasa serta-merta, dan setiap aplikasi yang anda buka selepas itu turut mengikutinya. Aplikasi yang sudah terbuka akan bertukar sebaik sahaja anda memulakannya semula.

![Menu Omarchy bertukar antara bahasa Inggeris, Catalan, Yunani, Poland, dan Sinhala](images/language-menu.webp)

Untuk mengekalkan bahasa tetapi menulis tarikh, masa, nombor, wang, unit dan saiz kertas mengikut cara rantau lain (bahasa Inggeris dengan tarikh Eropah dan jam 24 jam, contohnya), pilih rantau di bawah _Setup > Region > Formats_, di mana setiap pilihan menunjukkan contoh, atau jalankan `omarchy region formats <code>` (`omarchy region formats list` menunjukkan kod-kodnya). _Same as language_ kembali kepada format bahasa itu sendiri. Seperti pertukaran bahasa, ia mencapai aplikasi yang anda buka selepas itu.

Omarchy hadir dalam dua edisi. Edisi China mempunyai mirror China Omarchy (pelayan tempat kemas kini dimuat turun), dan aplikasi yang berfungsi di tanah besar China menggantikan aplikasi yang disekat, dengan hotkey mereka. Edisi global ialah segala-galanya yang lain. Pemasang memilih edisi China berdasarkan zon masa tanah besar China.

Untuk menukar, pilih _China_ atau _Global_ di bawah _Setup > Region > Edition_, atau jalankan `omarchy region set cn` atau `omarchy region set global`. Ia menambah aplikasi dan hotkey edisi itu serta mengemas kini sistem daripada mirrornya serta-merta; alat pembangun seperti npm, pip dan Go akan mengikut selepas permulaan semula anda yang seterusnya.

### Bantuan jika anda tersangkut

Jika anda tersangkut, anda biasanya boleh mencari seseorang yang sedia membantu dalam saluran _#omarchy-help_ di [Discord komuniti](https://omarchy.org/discord).
