# Dukungan Mac

## Omarchy untuk Apple Silicon

Omarchy untuk Apple Silicon adalah solusi resmi Omacom, pertama kali dirilis bersama Omarchy 4.5. Omarchy terpasang berdampingan dengan macOS, dan Anda memilih di antara keduanya saat Mac menyala.

Menerima pemberitahuan tentang Omarchy Mac? Buka [Beralih dari Omarchy Mac](#coming-from-omarchy-mac).

Omarchy berjalan di Mac berikut:

| Mac | Chip |
| --- | --- |
| MacBook Air | M1, M2, M3 |
| MacBook Pro | M1, M1 Pro, M1 Max, M2, M2 Pro, M2 Max, M3, M3 Pro, M3 Max |
| MacBook Neo | A18 Pro |
| Mac mini | M1, M2, M2 Pro |
| Mac Studio | M1 Max, M1 Ultra, M2 Max, M2 Ultra |
| iMac | M1, M3 |
| Mac Pro | M2 Ultra |

Mac M4 dan yang lebih baru belum didukung. Dukungan M4 sedang diuji di channel edge dan akan hadir berikutnya. Installer memeriksa Mac Anda sebelum mengubah apa pun.

Di Mac Apple Silicon mana pun, termasuk M4 dan yang lebih baru, Anda dapat menjalankan Omarchy di mesin virtual dengan [Try Omarchy](https://github.com/omacom/try-omarchy).

### Yang Anda butuhkan

- macOS 15 Sequoia atau lebih baru, dan akun administrator
- Ruang disk kosong untuk Omarchy. Installer menyarankan ukuran dan memungkinkan Anda mengubahnya.
- Cadangan Mac Anda, daya, dan koneksi internet. Instalasi mengunduh beberapa gigabita.

### Memasang

Anda memasang dari macOS. Pasang Omarchy Installer dengan [Homebrew](https://brew.sh):

```sh
brew install omacom/mac/omarchy
```

Atau unduh Omarchy Installer dari [omarchy.org](https://omarchy.org/#install) dan buka.

Installer memeriksa Mac Anda, menunjukkan rencananya kepada Anda, dan menyediakan ruang untuk Omarchy dengan menyusutkan partisi macOS. macOS tetap berada di disk dan tidak diperlukan drive USB. Setelah tahap pertama selesai, installer memandu Anda menyelesaikan penyiapan di macOS Recovery: matikan, tahan tombol daya sampai "Loading startup options" muncul, pilih Omarchy, dan ikuti langkah-langkahnya.

Saat boot pertama, Omarchy meminta kata sandi yang mengenkripsi disknya. Tidak ada kunci pemulihan: jika Anda lupa kata sandinya, file Omarchy Anda tidak dapat dipulihkan.

Untuk beralih antara Omarchy dan macOS nantinya, matikan, lalu tahan tombol daya sampai opsi startup muncul dan pilih salah satu.

### Beralih dari Omarchy Mac

Omarchy Mac kini menjadi bagian dari Omarchy untuk Apple Silicon, dan setiap Mac yang menjalankannya didukung. Instalasi Anda saat ini tetap berjalan, dan paket sistemnya tetap diperbarui, tetapi tidak lagi menerima pembaruan Omarchy. Tidak ada tenggat waktu dan tidak ada upgrade di tempat: Anda mencadangkan, menghapus instalasi lama, memasang dari awal, dan memulihkan. Langkah 2 sampai 5 berlangsung di macOS, jadi buka halaman ini di ponsel Anda sebelum memulai ulang.

1. **Cadangkan dari Omarchy, di luar Mac.** Menghapus instalasi lama akan menghapusnya, dan macOS tidak dapat membaca disk Omarchy. Salin folder home Anda ke drive eksternal atau komputer lain, termasuk kunci SSH dan GPG, profil browser, dan pekerjaan yang belum di-push. Simpan daftar paket Anda dengan `pacman -Qqe > ~/packages.txt`. Cadangkan juga macOS, karena menghapus dan memasang sama-sama mengubah ukuran disknya.
2. **Nyalakan Mac Anda di macOS.** Matikan, tahan tombol daya sampai opsi startup muncul, dan pilih macOS.
3. **Pasang Omarchy Installer** seperti ditunjukkan di [Memasang](#installing).
4. **Hapus instalasi lama.** Buka Omarchy Installer dan pilih Installation > Remove Omarchy. Installer menunjukkan apa yang akan dihapus dan mengembalikan ruangnya ke macOS. Jika installer tidak mengenali instalasi Anda, installer berhenti tanpa mengubah disk. Minta bantuan di [Discord](https://discord.gg/tXFUdasqhY) daripada menghapus partisi secara manual, yang dapat menghapus macOS.
5. **Pasang Omarchy untuk Apple Silicon** dengan installer.
6. **Pulihkan file Anda.** Kembalikan pengaturan Anda sedikit demi sedikit, bukan menyalin seluruh `~/.config` menimpa default baru, karena pengaturan lama dapat menimpanya.

### Perlu diketahui

- Di MacBook M1 dan M2, bangunkan dari tidur dengan membuka tutupnya atau menekan tombol daya.
- Omarchy untuk Apple Silicon memiliki channel stable seperti setiap mesin Omarchy lainnya. Beralihlah di _Update > Channel_ di menu Omarchy.
- Pertanyaan atau masalah: tanyakan di [Discord](https://discord.gg/tXFUdasqhY) kami.

[README installer](https://github.com/omacom/omarchy-mac-installer#readme) mencakup channel rilis, memperbarui installer, dan menghapus Omarchy.

## Mac Intel

Dalam pengujian sederhana, kami berhasil meraih peningkatan performa 36% pada MacBook Pro 2019 hanya dengan memasang Omarchy.

 ![macbook-omarchy](images/macbook-omarchy.webp)

### Memasang Omarchy di Mac

Omarchy saat ini hanya mendukung menjadi **satu-satunya** OS yang terpasang. Selama instalasi, drive akan dihapus dan MacOS tidak lagi dapat di-boot.

Anda tetap dapat memulihkannya nanti melalui Internet Recovery jika mau.

Untuk bagian ini, kami anggap Anda sudah membaca [Memulai](02-getting-started.md) dan drive USB Anda sudah siap. Jika belum, silakan lakukan sekarang.

#### Nonaktifkan Secure Boot

Secure Boot Apple harus dinonaktifkan agar dapat mem-boot USB yang dapat di-boot, begitu juga OS-nya. Untuk menonaktifkannya, lakukan hal berikut:

1. Matikan Mac Anda
2. Nyalakan dan _segera_ tekan dan tahan Command-R sampai Anda melihat layar pemuatan muncul
3. Pilih pengguna Anda dan masukkan kata sandi jika diminta
4. Setelah berada di layar recovery, pilih **Utilities > Startup Security Utility** dari bilah menu
5. Masukkan kata sandi Anda saat diminta untuk mengautentikasi
6. Pilih "No Security" dari opsi Secure Boot
7. Pilih "Allow booting from external or removable media" dari opsi External Boot

#### Mulai Instalasi

1. Masukkan drive USB
2. Mulai ulang Mac Anda dan _segera_ tekan dan tahan Option sampai Anda melihat layar perangkat boot
3. Pilih perangkat EFI Boot berwarna oranye
4. Lanjutkan dengan [instalasi seperti biasa](02-getting-started.md)

Installer mendeteksi perangkat keras Mac dan menerapkan perbaikan yang diperlukan secara otomatis: driver dan firmware Wi-Fi Broadcom, driver kamera FaceTime HD pada mesin dengan Broadcom 1570 (firmware-nya diunduh dari Apple setelah Mac online, karena installer bekerja offline), driver keyboard SPI pada model MacBook yang membutuhkannya, dan perbaikan suspend NVMe untuk model yang sama.

### Keterbatasan yang Diketahui

Anggota komunitas terus mengerjakan solusi untuk tantangan ini, jadi jika ini bermasalah bagi Anda, bergabunglah dengan #omarchy-on-other di [Discord](https://discord.gg/tXFUdasqhY) kami dan lihat apakah ada metode terbaru untuk mengatasinya.

#### Kamera FaceTime HD

Driver kamera membuat mesin hang jika dimuat saat Mac berhibernasi, jadi driver tersebut dibongkar terlebih dahulu. Driver tidak dapat dibongkar saat ada aplikasi yang membuka kamera, jadi hibernasi dibatalkan dengan pemberitahuan yang menyebutkan nama aplikasinya: tutup aplikasi tersebut dan hibernasi lagi. Itu termasuk hibernasi otomatis saat baterai kritis, dan suspend-then-hibernate, yang ditolak sebelum mesin suspend. Suspend biasa ditolak oleh driver itu sendiri saat kamera terbuka, tanpa pemberitahuan.

Firmware kamera diunduh dari Apple, jadi kamera hanya berfungsi setelah Mac pernah online. Pengunduhan dimulai saat boot dan dicoba ulang setiap 15 menit selama masalahnya adalah jaringan; jika file dari Apple telah berubah, pengunduhan berhenti dan menunggu pembaruan Omarchy. Jika kamera tidak muncul, `journalctl -u facetimehd-firmware-fetcher` menjelaskan alasannya, `sudo systemctl restart facetimehd-firmware-fetcher` mencoba lagi, dan reboot akan memuat driver jika pengunduhan selesai tetapi kamera masih belum muncul.

#### Perangkat dengan Chip T1

Chip Apple T1 diperkenalkan pada akhir 2016 dan hanya digunakan pada model MacBook Pro generasi pertama dengan Touch Bar.
- MacBook Pro 13-inch (2016, two Thunderbolt 3 ports) – Model: A1706
- MacBook Pro 13-inch (2016, four Thunderbolt 3 ports) – Model: A1708
- MacBook Pro 15-inch (2016) – Model: A1707

#### Masalah yang Diketahui

- Touch Bar tidak berfungsi
- Suara tidak berfungsi

#### Perangkat dengan Chip T2

Chip Keamanan Apple T2 diperkenalkan pada 2017. Chip T2 dihentikan seiring transisi ke Apple silicon (chip seri M) mulai 2020.

- iMac Pro (2017) – Model: A1862
- MacBook Pro 13-inch (2018, four Thunderbolt 3 ports) – Model: A1989
- MacBook Pro 15-inch (2018) – Model: A1990
- MacBook Air (Retina, 13-inch, 2018) – Model: A1932
- Mac mini (2018) – Model: A1998
- MacBook Pro 13-inch (2019, two Thunderbolt 3 ports) – Model: A2159
- MacBook Pro 13-inch (2019, four Thunderbolt 3 ports) – Model: A2178
- MacBook Pro 15-inch (2019) – Model: A1990
- iMac (Retina 5K, 27-inch, 2020) – Model: A2115 (iMac20,1 and iMac20,2)
- MacBook Pro 13-inch (2020, two Thunderbolt 3 ports) – Model: A2265
- MacBook Pro 15-inch (2020) – Model: A1990

Pada model-model ini, installer secara otomatis menyiapkan kernel `linux-t2` yang telah dipatch, konfigurasi audio T2, firmware Wi-Fi/Bluetooth Broadcom dari Apple, dan kontrol kipas melalui `t2fanrd`. Touch Bar berjalan dengan dukungan bawaan kernel bergaya Boot Camp.

#### iMac Retina 5K (2017)

27-inch iMac tahun 2017 tidak memiliki chip T2, jadi installer menyiapkannya seperti Mac Intel lainnya.

- iMac (Retina 5K, 27-inch, 2017) – Model: A1419

#### Masalah yang Diketahui

- Layar tidak berjalan pada resolusi asli 5120×2880: panelnya terdiri dari dua tile, dan driver bawaan hanya menyalakan satu
- Suara tidak berfungsi
- Kontrol kecerahan tidak berpengaruh
- Tidur membuat mesin hang; hanya mematikan dan menyalakan kembali yang bisa memulihkannya

Patch komunitas untuk model ini memperbaiki layar, suara, dan kecerahan: [omarchy-imac18-3](https://github.com/ahmadtv/omarchy-imac18-3).
