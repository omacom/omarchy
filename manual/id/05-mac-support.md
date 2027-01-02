# Dukungan Mac

Omarchy berjalan di kedua jenis Mac, tetapi kedua instalasinya hampir tidak memiliki kesamaan:

- **[Mac Apple Silicon](#omarchy-for-apple-silicon)** (M1, M2, M3 dan MacBook Neo) diinstal dari macOS, dan Omarchy hidup berdampingan dengan macOS.
- **[Mac Intel](#intel-macs)** diinstal dari stik USB seperti PC, dan Omarchy menggantikan macOS.

Mendapat pemberitahuan tentang Omarchy Mac? Buka [Berasal dari Omarchy Mac](#coming-from-omarchy-mac).

## Omarchy untuk Apple Silicon

Omarchy untuk Apple Silicon adalah solusi resmi Omacom. Ia diinstal berdampingan dengan macOS, dan Anda memilih di antara keduanya saat Mac Anda menyala.

Ia berjalan di Mac-Mac ini:

| Mac | Chip |
| --- | --- |
| MacBook Air | M1, M2, M3 |
| MacBook Pro | M1, M1 Pro, M1 Max, M2, M2 Pro, M2 Max, M3, M3 Pro, M3 Max |
| MacBook Neo | A18 Pro |
| Mac mini | M1, M2, M2 Pro |
| Mac Studio | M1 Max, M1 Ultra, M2 Max, M2 Ultra |
| iMac | M1, M3 |
| Mac Pro | M2 Ultra |

Mac M4 dan yang lebih baru belum didukung. Dukungan M4 sedang diuji di channel edge dan akan menyusul berikutnya. Installer memeriksa Mac Anda sebelum mengubah apa pun.

Di Mac Apple Silicon mana pun, termasuk M4 dan yang lebih baru, Anda dapat menjalankan Omarchy di mesin virtual dengan [Try Omarchy](https://github.com/omacom/try-omarchy).

### Yang Anda butuhkan

- macOS 15 Sequoia atau yang lebih baru, dan akun administrator
- Ruang disk kosong untuk Omarchy. Installer menyarankan sebuah ukuran dan memungkinkan Anda mengubahnya.
- Cadangan Mac Anda, daya, dan koneksi internet. Instalasi mengunduh beberapa gigabita.

### Menginstal

Anda menginstal dari macOS. macOS tetap ada di disk dan tidak diperlukan drive USB.

1. Dapatkan Omarchy Installer. Instal dengan [Homebrew](https://brew.sh):

   ```sh
   brew install omacom/mac/omarchy
   ```

   Atau unduh dari [omarchy.org](https://omarchy.org/#install) dan buka.

2. Jalankan installer. Ia memeriksa Mac Anda, menunjukkan rencananya kepada Anda, dan menyediakan ruang untuk Omarchy dengan mengecilkan partisi macOS.
3. Setelah tahap pertama selesai, selesaikan penyiapan di macOS Recovery, sebagaimana installer memandu Anda: matikan, tahan tombol daya hingga "Loading startup options" muncul, pilih Omarchy, dan ikuti langkah-langkahnya.
4. Saat boot pertama, pilih kata sandi yang mengenkripsi disk Omarchy. Tidak ada kunci pemulihan: jika Anda lupa kata sandinya, file Omarchy Anda tidak dapat dipulihkan.

### Beralih antara Omarchy dan macOS

Matikan, lalu tahan tombol daya hingga opsi startup muncul dan pilih salah satu.

### Perlu diketahui

- Di MacBook M1 dan M2, bangunkan dari tidur dengan membuka penutupnya atau menekan tombol daya.
- Instalasi baru dimulai di [channel](47-updates.md#four-channels) edge. Ada channel stabil seperti di setiap mesin Omarchy lainnya: beralihlah di bawah _Update > Channel_ di menu Omarchy.
- Hibernasi dan Secure Boot tidak tersedia di Mac Apple Silicon.
- Pertanyaan atau masalah: tanyakan di [Discord](https://discord.gg/tXFUdasqhY).

[README installer](https://github.com/omacom/omarchy-mac-installer#readme) membahas channel rilis, memperbarui installer, dan menghapus Omarchy.

## Mac Intel

Dalam sebuah pengujian sederhana, MacBook Pro 2019 memperoleh peningkatan performa 36% hanya dengan menginstal Omarchy.

![Rangkaian pengujian yang sama selesai dalam 396 detik di macOS dan 253 detik di Omarchy](images/macbook-omarchy.webp)

Di Mac Intel, Omarchy harus menjadi **satu-satunya** OS yang terinstal. Selama instalasi, drive dihapus dan macOS tidak akan bisa di-boot lagi. Anda tetap dapat memulihkan macOS nanti melalui Internet Recovery jika Anda mau.

### Menginstal di Mac Intel

Baca [Menginstal Omarchy](02-getting-started.md) terlebih dahulu dan siapkan stik USB Anda dengan ISO x86. Lalu ada dua bagian khusus Mac: membiarkan Mac melakukan boot dari USB, dan memulai dari stik tersebut.

#### 1. Nonaktifkan Secure Boot

Secure Boot Apple harus mati untuk melakukan boot baik dari stik USB maupun Omarchy itu sendiri:

1. Matikan Mac Anda.
2. Nyalakan dan _segera_ tekan dan tahan `Cmd + R` hingga Anda melihat layar pemuatan muncul.
3. Pilih pengguna Anda dan masukkan kata sandi Anda jika diminta.
4. Setelah berada di layar pemulihan, pilih _Utilities > Startup Security Utility_ dari bilah menu.
5. Masukkan kata sandi Anda saat diminta untuk mengautentikasi.
6. Pilih **No Security** dari opsi Secure Boot.
7. Pilih **Allow booting from external or removable media** dari opsi External Boot.

#### 2. Mulai instalasi

1. Masukkan stik USB.
2. Mulai ulang Mac Anda dan _segera_ tekan dan tahan `Option` hingga Anda melihat layar berisi perangkat boot.
3. Pilih perangkat EFI Boot berwarna oranye.
4. Lanjutkan dengan [instalasi seperti biasa](02-getting-started.md).

Installer mendeteksi perangkat keras Mac dan menerapkan perbaikan yang diperlukan secara otomatis:

- Driver dan firmware Wi-Fi Broadcom.
- Driver kamera FaceTime HD di mesin dengan Broadcom 1570. Firmware-nya diunduh dari Apple setelah Mac online, karena installer bekerja secara offline.
- Driver keyboard SPI di model MacBook yang membutuhkannya, dan perbaikan suspend NVMe untuk model-model yang sama tersebut.

### Mac Intel mana saja yang bekerja, dan seberapa baik

Apa yang bekerja sebagian besar bergantung pada chip keamanan Apple mana yang dimiliki Mac tersebut.

| Mac | Model | Chip | Yang bisa diharapkan |
| --- | --- | --- | --- |
| MacBook Pro 13 inci (2011) | A1278 (MacBookPro8,1) | Tidak ada | Disiapkan secara otomatis |
| MacBook Pro 13 inci (2016, dua port Thunderbolt 3) | A1706 | T1 | Touch Bar dan suara tidak bekerja |
| MacBook Pro 13 inci (2016, empat port Thunderbolt 3) | A1708 | T1 | Touch Bar dan suara tidak bekerja |
| MacBook Pro 15 inci (2016) | A1707 | T1 | Touch Bar dan suara tidak bekerja |
| iMac (Retina 5K, 27 inci, 2017) | A1419 | Tidak ada | Lihat [di bawah](#imac-retina-5k-2017) |
| iMac Pro (2017) | A1862 | T2 | Disiapkan secara otomatis |
| MacBook Pro 13 inci (2018, empat port Thunderbolt 3) | A1989 | T2 | Disiapkan secara otomatis |
| MacBook Pro 15 inci (2018) | A1990 | T2 | Disiapkan secara otomatis |
| MacBook Air (Retina, 13 inci, 2018) | A1932 | T2 | Disiapkan secara otomatis |
| Mac mini (2018) | A1998 | T2 | Disiapkan secara otomatis |
| MacBook Pro 13 inci (2019, dua port Thunderbolt 3) | A2159 | T2 | Disiapkan secara otomatis |
| MacBook Pro 13 inci (2019, empat port Thunderbolt 3) | A2178 | T2 | Disiapkan secara otomatis |
| MacBook Pro 15 inci (2019) | A1990 | T2 | Disiapkan secara otomatis |
| iMac (Retina 5K, 27 inci, 2020) | A2115 (iMac20,1 dan iMac20,2) | T2 | Disiapkan secara otomatis |
| MacBook Pro 13 inci (2020, dua port Thunderbolt 3) | A2265 | T2 | Disiapkan secara otomatis |
| MacBook Pro 15 inci (2020) | A1990 | T2 | Disiapkan secara otomatis |

Chip T1 hanya digunakan di model MacBook Pro generasi pertama dengan Touch Bar, dari akhir 2016. Chip T2 menyusul pada 2017 dan bertahan hingga perpindahan ke Apple Silicon pada 2020.

Di model T2, installer secara otomatis menyiapkan kernel `linux-t2` yang telah dipatch, konfigurasi audio T2, firmware Wi-Fi/Bluetooth Broadcom Apple, dan kontrol kipas melalui `t2fanrd`. Touch Bar berjalan dengan dukungan bawaan kernel bergaya Boot Camp.

Komunitas terus-menerus mengerjakan celah yang tersisa, jadi jika salah satunya menjadi masalah bagi Anda, bergabunglah dengan #omarchy-on-other di [Discord](https://discord.gg/tXFUdasqhY) dan lihat apakah ada perbaikan terbaru.

#### iMac Retina 5K (2017)

iMac 27 inci 2017 tidak memiliki chip T2, jadi installer menyiapkannya seperti Mac Intel lainnya. Ia memiliki masalah yang diketahui berikut ini:

- Layar tidak berjalan pada resolusi aslinya 5120×2880: panelnya terdiri dari dua tile, dan driver bawaan hanya menyalakan satu.
- Suara tidak bekerja.
- Kontrol kecerahan tidak berpengaruh.
- Tidur membuat mesin hang, dan hanya siklus daya yang memulihkannya.

Patcher komunitas untuk model ini memperbaiki layar, suara, dan kecerahan: [omarchy-imac18-3](https://github.com/ahmadtv/omarchy-imac18-3).

### Kamera FaceTime HD

Dua hal yang perlu diketahui tentang kamera bawaan di Mac Intel:

**Ia hanya bekerja setelah Mac pernah online.** Firmware kamera diunduh dari Apple. Unduhan dimulai saat boot dan dicoba lagi setiap 15 menit selama jaringan menjadi masalahnya; jika file Apple telah berubah, ia berhenti dan menunggu pembaruan Omarchy. Jika kamera tidak muncul:

| Perintah | Fungsinya |
| --- | --- |
| `journalctl -u facetimehd-firmware-fetcher` | Menjelaskan mengapa unduhan gagal |
| `sudo systemctl restart facetimehd-firmware-fetcher` | Mencoba mengunduh lagi |

Jika unduhan selesai tetapi kamera tetap tidak ada, lakukan reboot untuk memuat driver.

**Tutup aplikasi kamera sebelum Anda melakukan hibernasi.** Driver kamera membuat mesin hang jika ia dimuat saat Mac melakukan hibernasi, jadi Omarchy membongkarnya terlebih dahulu, dan ia tidak dapat dibongkar selama sebuah aplikasi membuka kamera. Dalam kasus itu hibernasi dibatalkan dengan pemberitahuan yang menyebutkan nama aplikasinya: tutup aplikasi tersebut dan lakukan hibernasi lagi. Itu termasuk melakukan hibernasi secara otomatis saat baterai kritis, dan suspend-then-hibernate, yang ditolak sebelum ia melakukan suspend. Suspend biasa ditolak oleh driver itu sendiri selama kamera terbuka, tanpa pemberitahuan.

## Berasal dari Omarchy Mac

Omarchy Mac, Omarchy terdahulu untuk Mac Apple Silicon, kini menjadi bagian dari Omarchy untuk Apple Silicon, dan setiap Mac yang menjalankannya didukung. Instalasi Anda saat ini tetap berjalan, dan paket sistemnya tetap diperbarui, tetapi ia tidak lagi mendapatkan pembaruan Omarchy.

Tidak ada tenggat waktu dan tidak ada peningkatan di tempat: Anda mencadangkan, menghapus instalasi lama, menginstal dari awal, dan memulihkan. Langkah 2 sampai 5 terjadi di macOS, jadi buka halaman ini di ponsel Anda sebelum Anda memulai ulang.

1. **Cadangkan dari Omarchy, di luar Mac.** Menghapus instalasi lama akan menghapusnya, dan macOS tidak dapat membaca disk Omarchy. Salin folder home Anda ke drive eksternal atau komputer lain, termasuk kunci SSH dan GPG, profil browser, dan pekerjaan yang belum di-push. Simpan daftar paket Anda dengan `pacman -Qqe > ~/packages.txt`. Cadangkan macOS juga, karena menghapus dan menginstal keduanya mengubah ukuran disknya.
2. **Nyalakan Mac Anda di macOS.** Matikan, tahan tombol daya hingga opsi startup muncul, dan pilih macOS.
3. **Instal Omarchy Installer** seperti ditunjukkan di [Menginstal](#installing).
4. **Hapus instalasi lama.** Buka Omarchy Installer dan pilih _Installation > Remove Omarchy_. Ia menunjukkan apa yang akan dihapusnya dan mengembalikan ruangnya ke macOS. Jika ia tidak mengenali instalasi Anda, ia berhenti tanpa mengubah disk. Minta bantuan di [Discord](https://discord.gg/tXFUdasqhY) daripada menghapus partisi dengan tangan, yang dapat menghapus macOS.
5. **Instal Omarchy untuk Apple Silicon** dengan installer.
6. **Pulihkan file Anda.** Kembalikan pengaturan Anda sepotong demi sepotong daripada menyalin seluruh `~/.config` menimpa default baru, karena pengaturan lama dapat menimpanya.
