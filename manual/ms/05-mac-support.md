# Sokongan Mac

Omarchy berjalan pada kedua-dua jenis Mac, tetapi kedua-dua pemasangannya tidak banyak persamaan:

- **[Mac Apple Silicon](#omarchy-for-apple-silicon)** (M1, M2, M3 dan MacBook Neo) dipasang daripada macOS, dan Omarchy tinggal bersebelahan dengan macOS.
- **[Mac Intel](#intel-macs)** dipasang daripada batang USB seperti PC, dan Omarchy menggantikan macOS.

Menerima notis tentang Omarchy Mac? Pergi ke [Berasal daripada Omarchy Mac](#coming-from-omarchy-mac).

## Omarchy untuk Apple Silicon

Omarchy untuk Apple Silicon ialah penyelesaian rasmi Omacom. Ia dipasang bersebelahan dengan macOS, dan anda memilih antara kedua-duanya apabila Mac anda dimulakan.

Ia berjalan pada Mac ini:

| Mac | Cip |
| --- | --- |
| MacBook Air | M1, M2, M3 |
| MacBook Pro | M1, M1 Pro, M1 Max, M2, M2 Pro, M2 Max, M3, M3 Pro, M3 Max |
| MacBook Neo | A18 Pro |
| Mac mini | M1, M2, M2 Pro |
| Mac Studio | M1 Max, M1 Ultra, M2 Max, M2 Ultra |
| iMac | M1, M3 |
| Mac Pro | M2 Ultra |

Mac M4 dan yang lebih baharu belum disokong lagi. Sokongan M4 sedang diuji pada saluran edge dan akan datang seterusnya. Pemasang menyemak Mac anda sebelum ia mengubah apa-apa.

Pada mana-mana Mac Apple Silicon, termasuk M4 dan yang lebih baharu, anda boleh menjalankan Omarchy dalam mesin maya dengan [Try Omarchy](https://github.com/omacom/try-omarchy).

### Apa yang anda perlukan

- macOS 15 Sequoia atau lebih baharu, dan akaun pentadbir
- Ruang cakera kosong untuk Omarchy. Pemasang mencadangkan saiz dan membenarkan anda mengubahnya.
- Sandaran Mac anda, kuasa, dan sambungan internet. Pemasangan memuat turun beberapa gigabait.

### Pemasangan

Anda memasang daripada macOS. macOS kekal pada cakera dan tiada pemacu USB diperlukan.

1. Dapatkan Omarchy Installer. Sama ada pasangkannya dengan [Homebrew](https://brew.sh):

   ```sh
   brew install omacom/mac/omarchy
   ```

   Atau muat turunnya daripada [omarchy.org](https://omarchy.org/#install) dan bukanya.

2. Jalankan pemasang. Ia menyemak Mac anda, menunjukkan pelan kepada anda, dan menyediakan ruang untuk Omarchy dengan mengecilkan partition macOS.
3. Apabila peringkat pertama selesai, selesaikan persediaan dalam macOS Recovery, seperti yang pemasang pandu anda melaluinya: matikan, tahan butang kuasa sehingga "Loading startup options" muncul, pilih Omarchy, dan ikuti langkah-langkahnya.
4. Pada but pertama, pilih kata laluan yang menyulitkan cakera Omarchy. Tiada kunci pemulihan: jika anda terlupa kata laluan, fail Omarchy anda tidak boleh dipulihkan.

### Bertukar antara Omarchy dan macOS

Matikan, kemudian tahan butang kuasa sehingga pilihan permulaan muncul dan pilih satu.

### Perkara yang perlu diketahui

- Pada MacBook M1 dan M2, bangun daripada tidur dengan membuka penutup atau menekan butang kuasa.
- Pemasangan baharu bermula pada [saluran](47-updates.md#four-channels) edge. Terdapat saluran stabil seperti pada setiap mesin Omarchy yang lain: tukar di bawah _Update > Channel_ dalam menu Omarchy.
- Hibernasi dan Secure Boot tidak tersedia pada Mac Apple Silicon.
- Soalan atau masalah: tanya dalam [Discord](https://discord.gg/tXFUdasqhY).

[README pemasang](https://github.com/omacom/omarchy-mac-installer#readme) merangkumi saluran keluaran, mengemas kini pemasang dan membuang Omarchy.

## Mac Intel

Dalam ujian mudah, MacBook Pro 2019 memperoleh peningkatan prestasi sebanyak 36% hanya dengan memasang Omarchy.

![Suite ujian yang sama selesai dalam 396 saat pada macOS dan 253 saat pada Omarchy](images/macbook-omarchy.webp)

Pada Mac Intel, Omarchy mesti menjadi **satu-satunya** OS yang dipasang. Semasa pemasangan, pemacu dipadamkan dan macOS tidak lagi boleh dibut. Anda masih boleh memulihkan macOS kemudian melalui Internet Recovery jika anda mahu.

### Memasang pada Mac Intel

Baca [Memasang Omarchy](02-getting-started.md) dahulu dan sediakan batang USB anda dengan ISO x86. Kemudian terdapat dua bahagian khusus Mac: membenarkan Mac but daripada USB, dan memulakan daripada batang tersebut.

#### 1. Lumpuhkan Secure Boot

Secure Boot Apple mesti dimatikan untuk but kedua-dua batang USB dan Omarchy itu sendiri:

1. Matikan Mac anda.
2. Hidupkannya dan _serta-merta_ tekan dan tahan `Cmd + R` sehingga anda melihat skrin pemuatan muncul.
3. Pilih pengguna anda dan masukkan kata laluan anda jika diminta.
4. Setelah berada dalam skrin pemulihan, pilih _Utilities > Startup Security Utility_ daripada bar menu.
5. Masukkan kata laluan anda apabila diminta untuk mengesahkan.
6. Pilih **No Security** daripada pilihan Secure Boot.
7. Pilih **Allow booting from external or removable media** daripada pilihan External Boot.

#### 2. Mulakan pemasangan

1. Masukkan batang USB.
2. Mulakan semula Mac anda dan _serta-merta_ tekan dan tahan `Option` sehingga anda melihat skrin peranti but.
3. Pilih peranti EFI Boot berwarna oren.
4. Teruskan dengan [pemasangan seperti biasa](02-getting-started.md).

Pemasang mengesan perkakasan Mac dan menggunakan pembaikan yang diperlukan secara automatik:

- Pemacu dan perisian tegar Wi-Fi Broadcom.
- Pemacu kamera FaceTime HD pada mesin dengan Broadcom 1570. Perisian tegarnya dimuat turun daripada Apple sebaik sahaja Mac dalam talian, kerana pemasang berfungsi di luar talian.
- Pemacu papan kekunci SPI pada model MacBook yang memerlukannya, dan pembaikan gantung NVMe untuk model yang sama tersebut.

### Mac Intel mana yang berfungsi, dan sejauh mana baiknya

Apa yang berfungsi kebanyakannya bergantung pada cip keselamatan Apple yang dimiliki oleh Mac tersebut.

| Mac | Model | Cip | Apa yang boleh dijangka |
| --- | --- | --- | --- |
| MacBook Pro 13-inch (2016, two Thunderbolt 3 ports) | A1706 | T1 | Touch Bar dan bunyi tidak berfungsi |
| MacBook Pro 13-inch (2016, four Thunderbolt 3 ports) | A1708 | T1 | Touch Bar dan bunyi tidak berfungsi |
| MacBook Pro 15-inch (2016) | A1707 | T1 | Touch Bar dan bunyi tidak berfungsi |
| iMac (Retina 5K, 27-inch, 2017) | A1419 | Tiada | Lihat [di bawah](#imac-retina-5k-2017) |
| iMac Pro (2017) | A1862 | T2 | Disediakan secara automatik |
| MacBook Pro 13-inch (2018, four Thunderbolt 3 ports) | A1989 | T2 | Disediakan secara automatik |
| MacBook Pro 15-inch (2018) | A1990 | T2 | Disediakan secara automatik |
| MacBook Air (Retina, 13-inch, 2018) | A1932 | T2 | Disediakan secara automatik |
| Mac mini (2018) | A1998 | T2 | Disediakan secara automatik |
| MacBook Pro 13-inch (2019, two Thunderbolt 3 ports) | A2159 | T2 | Disediakan secara automatik |
| MacBook Pro 13-inch (2019, four Thunderbolt 3 ports) | A2178 | T2 | Disediakan secara automatik |
| MacBook Pro 15-inch (2019) | A1990 | T2 | Disediakan secara automatik |
| iMac (Retina 5K, 27-inch, 2020) | A2115 (iMac20,1 and iMac20,2) | T2 | Disediakan secara automatik |
| MacBook Pro 13-inch (2020, two Thunderbolt 3 ports) | A2265 | T2 | Disediakan secara automatik |
| MacBook Pro 15-inch (2020) | A1990 | T2 | Disediakan secara automatik |

Cip T1 hanya digunakan dalam model MacBook Pro generasi pertama dengan Touch Bar, dari lewat 2016. Cip T2 menyusul pada 2017 dan bertahan sehingga peralihan kepada Apple Silicon pada 2020.

Pada model T2, pemasang secara automatik menyediakan kernel `linux-t2` yang ditampal, konfigurasi audio T2, perisian tegar Wi-Fi/Bluetooth Broadcom Apple, dan kawalan kipas melalui `t2fanrd`. Touch Bar berjalan pada sokongan gaya Boot Camp terbina dalam kernel.

Komuniti sentiasa berusaha mengatasi jurang yang masih tinggal, jadi jika salah satunya menjadi masalah untuk anda, sertai #omarchy-on-other dalam [Discord](https://discord.gg/tXFUdasqhY) dan lihat jika terdapat pembaikan terkini.

#### iMac Retina 5K (2017)

iMac 27-inch 2017 tidak mempunyai cip T2, jadi pemasang menyediakannya seperti Mac Intel yang lain. Ia mempunyai isu yang diketahui ini:

- Paparan tidak berjalan pada resolusi asalnya 5120×2880: panel terdiri daripada dua jubin, dan pemacu stok hanya menyalakan satu.
- Bunyi tidak berfungsi.
- Kawalan kecerahan tidak mempunyai kesan.
- Tidur menyebabkan mesin tergantung, dan hanya kitaran kuasa memulihkannya.

Penampal komuniti untuk model ini membaiki paparan, bunyi dan kecerahan: [omarchy-imac18-3](https://github.com/ahmadtv/omarchy-imac18-3).

### Kamera FaceTime HD

Dua perkara yang perlu diketahui tentang kamera terbina dalam pada Mac Intel:

**Ia hanya berfungsi sebaik sahaja Mac telah dalam talian.** Perisian tegar kamera dimuat turun daripada Apple. Muat turun bermula pada but dan dicuba semula setiap 15 minit selagi rangkaian menjadi masalah; jika fail Apple telah berubah, ia berhenti dan menunggu kemas kini Omarchy. Jika kamera tidak muncul:

| Perintah | Apa yang dilakukannya |
| --- | --- |
| `journalctl -u facetimehd-firmware-fetcher` | Menyatakan sebab muat turun gagal |
| `sudo systemctl restart facetimehd-firmware-fetcher` | Mencuba muat turun semula |

Jika muat turun selesai tetapi kamera masih tiada, but semula untuk memuatkan pemacu.

**Tutup aplikasi kamera sebelum anda berhibernasi.** Pemacu kamera menyebabkan mesin tergantung jika ia dimuatkan apabila Mac berhibernasi, jadi Omarchy menyahmuatkannya dahulu, dan ia tidak boleh dinyahmuatkan selagi aplikasi membuka kamera. Dalam kes itu hibernasi dibatalkan dengan pemberitahuan yang menamakan aplikasi tersebut: tutupnya dan berhibernasi semula. Itu termasuk berhibernasi secara automatik pada bateri kritikal, dan gantung-kemudian-hibernasi, yang ditolak sebelum ia menggantung. Gantung biasa ditolak oleh pemacu itu sendiri selagi kamera terbuka, tanpa pemberitahuan.

## Berasal daripada Omarchy Mac

Omarchy Mac, Omarchy terdahulu untuk Mac Apple Silicon, kini sebahagian daripada Omarchy untuk Apple Silicon, dan setiap Mac yang menjalankannya disokong. Pemasangan semasa anda terus berjalan, dan pakej sistemnya masih dikemas kini, tetapi ia tidak lagi menerima kemas kini Omarchy.

Tiada tarikh akhir dan tiada naik taraf di tempat: anda membuat sandaran, membuang pemasangan lama, memasang baharu, dan memulihkan. Langkah 2 hingga 5 berlaku dalam macOS, jadi buka halaman ini pada telefon anda sebelum anda memulakan semula.

1. **Buat sandaran daripada Omarchy, di luar Mac.** Membuang pemasangan lama memadamkannya, dan macOS tidak boleh membaca cakera Omarchy. Salin folder rumah anda ke pemacu luaran atau komputer lain, termasuk kunci SSH dan GPG, profil pelayar dan kerja yang belum ditolak. Simpan senarai pakej anda dengan `pacman -Qqe > ~/packages.txt`. Buat sandaran macOS juga, kerana membuang dan memasang kedua-duanya mengubah saiz cakeranya.
2. **Mulakan Mac anda dalam macOS.** Matikan, tahan butang kuasa sehingga pilihan permulaan muncul, dan pilih macOS.
3. **Pasang Omarchy Installer** seperti yang ditunjukkan dalam [Pemasangan](#installing).
4. **Buang pemasangan lama.** Buka Omarchy Installer dan pilih _Installation > Remove Omarchy_. Ia menunjukkan apa yang akan dipadamkannya dan memulangkan ruang kepada macOS. Jika ia tidak mengenali pemasangan anda, ia berhenti tanpa mengubah cakera. Minta bantuan dalam [Discord](https://discord.gg/tXFUdasqhY) daripada memadam partition dengan tangan, yang boleh memadamkan macOS.
5. **Pasang Omarchy untuk Apple Silicon** dengan pemasang.
6. **Pulihkan fail anda.** Bawa kembali tetapan anda sedikit demi sedikit daripada menyalin semua `~/.config` ke atas lalai baharu, kerana tetapan lama boleh mengatasinya.
