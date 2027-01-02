# Memasang Omarchy

Pada Mac Apple Silicon, anda memasangnya dari macOS pula, tanpa ISO atau pemacu USB. Lihat [Omarchy untuk Apple Silicon](05-mac-support.md#omarchy-for-apple-silicon).

Pada mesin lain yang disokong, Omarchy dipasang dari pemacu USB dalam masa hanya beberapa saat pada mesin moden terpantas dan tidak lebih daripada 30 saat walaupun pada komputer yang lebih lama. Pemasangan ini sentiasa disulitkan sepenuhnya, dan pemasangan cakera penuh akan memadam pemacu yang dipilih, jadi pastikan anda membuat sandaran sebelum menggunakan pemacu sedia ada!

1. [Muat turun ISO Omarchy](https://omarchy.org/) untuk mesin anda (lihat [ISO yang mana](#which-iso) di bawah).
2. Letakkannya pada pemacu USB. Gunakan [Rufus](https://rufus.ie/) pada Windows, [balenaEtcher](https://etcher.balena.io/) pada Mac, atau [caligula](https://github.com/ifd3f/caligula) pada Linux.
3. Matikan **Secure Boot** dalam tetapan UEFI anda (skrin perisian tegar yang dipanggil BIOS oleh PC lama), tetapi biarkan **TPM 2.0** hidup. Omarchy menyokong Secure Boot, tetapi pemacu USB itu sendiri belum boleh dimulakan dengan ciri itu hidup, jadi anda [menyediakannya](49-security.md#secure-boot) sebaik sahaja Omarchy dipasang.
4. But dari pemacu tersebut.
5. Jawab soalan konfigurasi, dan sahkannya seperti ini:

   ![Jadual semakan pemasang bagi jawapan anda, dengan Yes dan "No, change it" di bawah](images/install-config.webp)

6. Pilih pemacu untuk pemasangan anda, dan duduk berehat sambil menonton pertunjukan pemasangan berlangsung.

   ![Pemasang melaporkan bahawa Omarchy telah dipasang dalam masa 2.51 saat, dengan butang Reboot Now](images/install-done.webp)

Sekarang anda sudah bersedia untuk menggunakan Omarchy!

Belum bersedia untuk memasang? Tekan `Space` pada skrin alu-aluan pemasang untuk mencuba desktop Omarchy penuh tanpa menyentuh cakera anda. Perkakasan dan pemacu mesin anda disediakan untuk sesi tersebut, jadi anda boleh menguji Wi-Fi, bunyi, tema dan aplikasi secara sebenar.

### ISO yang mana

Terdapat tiga ISO, jadi pilih yang sesuai untuk mesin anda:

- **x86** untuk PC dengan pemproses Intel atau AMD.
- **ARM** untuk NVIDIA DGX Spark, komputer riba RTX Spark dari ASUS dan Dell, dan Raspberry Pi 4.
- **Snapdragon** untuk komputer riba dengan pemproses Qualcomm Snapdragon.

Di tanah besar China, muat turun ISO edisi China dari [omarchy.cn](https://omarchy.cn/) pula.

### Cakera penuh atau dwi-but

Pemasang menawarkan dua jenis pemasangan:

- **Pemasangan cakera penuh** mengambil alih keseluruhan pemacu dan memadamnya.
- **Pemasangan ruang kosong** meletakkan Omarchy dalam ruang yang belum diperuntukkan pada pemacu. Begitulah cara anda melakukan dwi-but bersama Windows atau OS lain. Anda perlu mematikan BitLocker dalam Windows terlebih dahulu. Lihat [pemasangan dwi-but](04-dual-boot-install.md).

### Gunakan papan kekunci berwayar atau 2.4ghz!

Penyulitan cakera penuh tidak akan membenarkan anda memasukkan kata laluan dari papan kekunci Bluetooth semasa permulaan, sama seperti anda tidak boleh menggunakan papan kekunci Bluetooth untuk memasuki BIOS pada PC. Anda memerlukan papan kekunci yang sama ada menggunakan dongle 2.4ghz atau kabel (yang jauh lebih baik dari segi kependaman lagipun!). Secara peribadi, saya sangat menyukai [Lofree Flow84](https://www.lofree.co/products/lofree-flow-the-smoothest-mechanical-keyboard)!

### Memasang untuk pemilik lain

Jika anda menyediakan mesin untuk orang lain (ahli keluarga, pekerja baharu, pembeli), anda tidak sepatutnya menjawab soalan peribadi bagi pihak mereka. Tekan `Ctrl + C` pada skrin pertama pemasang (pemilihan papan kekunci), dan Omarchy akan menawarkan untuk menyediakan mesin untuk pemilik lain pula.

Sistem akan dipasang serta-merta, tetapi semua persediaan peribadi (susun atur papan kekunci, nama pengguna, kata laluan) ditangguhkan sehingga mesin dibut buat kali pertama. Pemacu tersebut masih disulitkan, dan kata laluan yang dipilih oleh pemilik baharu pada but pertama itu juga menjadi kata laluan penyulitan.

Mesin yang sudah anda gunakan juga boleh diserahkan tanpa pemasangan semula. Lihat [menetapkan semula komputer](49-security.md).

### Pemasangan tanpa pengawasan

ISO juga boleh dipasang sepenuhnya dengan sendiri, tanpa papan kekunci dan tanpa wizard, apabila konfigurasinya diberikan kepadanya pada pemacu kedua. Itulah cara untuk menjadikan Omarchy sebagai imej asas untuk VMs dan mesin dalam armada. Lihat [pemasangan tanpa pengawasan](06-unattended-installs.md).

### Penyulitan

Tiada pilihan untuk memasang tanpa penyulitan. Ia pilihan yang selamat dan bertanggungjawab untuk mana-mana komputer yang mungkin hilang atau dicuri. Anda tidak mahu sesiapa yang mempunyai akses kepada perkakasan anda dapat memperoleh data anda!

Untuk mesin yang perlu dibut tanpa sesiapa di sana untuk menaip kata laluan cakera, seperti mesin jauh atau mesin yang telah anda serahkan kepada ejen, hidupkan [Log masuk tanpa kata laluan](49-security.md#passwordless-login) pula.

### Bantuan jika anda tersekat

Jika anda tersekat, anda biasanya boleh menemui seseorang yang sudi membantu dalam saluran _#omarchy-help_ di [Discord komuniti](https://omarchy.org/discord).
