# FAQ

Jawaban singkat untuk pertanyaan-pertanyaan yang ditanyakan orang dalam beberapa minggu pertama mereka, dengan tautan ke bab yang memuat cerita lengkapnya. Jika ada sesuatu yang rusak, bukan sekadar belum diketahui, lihat [Pemecahan Masalah](50-troubleshooting.md).

## Hari pertama

### Bagaimana cara membuka menu atau memulai aplikasi?

Tekan `Super + Space`. Itu membuka menu Omarchy, yang juga merupakan peluncur aplikasi: mulai ketik nama aplikasinya dan tekan `Enter`. `Super + Alt + Space` menampilkan setiap aplikasi sebagai kisi. Lihat [jendela dan workspace](08-navigation.md).

### Bagaimana cara menutup jendela?

`Super + W`. Lihat [jendela dan workspace](08-navigation.md) untuk cara memindahkan, mengubah ukuran, dan selebihnya.

### Bagaimana cara melihat semua hotkey?

`Super + K` menampilkan semua hotkey utama di layar. Lihat [hotkey](10-hotkeys.md) untuk referensi lengkapnya.

### Bagaimana cara menginstal aplikasi?

Pilih _Install > Package_ di menu Omarchy dan ketik namanya. Jika aplikasi itu tidak ada di sana, coba _Install > AUR_. Lihat [menginstal dan menghapus perangkat lunak](17-other-packages.md).

### Bagaimana cara menyingkirkan semua perangkat lunak tambahan?

Jika kamu tidak menginginkan program seperti Obsidian atau LibreOffice atau semua bawaan lain yang sudah terinstal, kamu bisa menghapusnya dengan sangat mudah:

- **Satu paket dalam satu waktu:** jalankan _Remove > Package_ untuk melihat setiap paket yang terinstal. Pilih paket mana pun yang ingin kamu hapus dengan `Tab`, lalu hapus semua yang sudah kamu pilih dengan `Return`.
- **Aplikasi web:** gunakan _Remove > Web App_ untuk menghapus aplikasi web bawaan mana pun yang tidak kamu inginkan.
- **Semuanya sekaligus:** jalankan _Remove > Preinstalls_ untuk menyapu bersih semua tambahan bawaan (aplikasi web, TUI, dan aplikasi opsional) dalam sekali jalan. Hotkey yang meluncurkannya akan ikut hilang bersamanya, jadi kamu akan ditinggalkan dengan daftar binding yang bersih untuk diisi dengan binding milikmu sendiri di bawah _Setup > Keyboard > Keybindings_.

### Bagaimana cara membatalkan pembaruan yang bermasalah?

Boot kembali ke snapshot yang diambil Omarchy sebelum pembaruan. Lihat [snapshot sistem](48-system-snapshots.md).

### Bagaimana cara mengubah kata sandi saya?

_Update > Password_ di menu Omarchy mengubah kata sandi login dan kata sandi disk kamu secara bersamaan. Lihat [keamanan](49-security.md#changing-your-passwords).

### Bagaimana cara menjalankan Omarchy di samping Windows?

Lihat [dual boot dengan Windows](04-dual-boot-install.md). Untuk menjalankan Windows di dalam Omarchy sebagai gantinya, lihat [Windows VM](24-windows-vm.md).

## Keyboard, jam, dan wilayah

### Bagaimana cara beralih antar tata letak keyboard?

Pilih tata letak yang kamu inginkan di bawah _Setup > Keyboard > Layouts_ di menu Omarchy, lalu tekan `Super + I` untuk berpindah melaluinya satu per satu, dan `Super + Shift + I` untuk kembali. Bilah atas menampilkan tata letakmu saat ini setelah kamu punya lebih dari satu, dan kamu juga bisa mengkliknya untuk beralih. Lihat [Keyboard, Mouse, Trackpad](35-keyboard-mouse-trackpad.md).

### Bagaimana cara mengubah format jam menjadi 12 jam?

Klik kanan jam di bilah atas untuk berpindah melalui format-format yang umum, termasuk format 12 jam. Kamu juga bisa mengatur formatnya secara langsung:

```
omarchy bar set omarchy.clock format "dddd h:mm AP"
```

Ini akan menampilkan Minggu 10:55 AM.

### Bagaimana cara mengubah zona waktu saya?

Jalankan _Setup > Region > Timezone_ di menu Omarchy dan pilih dari daftar. Jika zona waktunya sudah benar tetapi jamnya sendiri telah bergeser, _Update > Time_ akan memulai ulang sinkronisasi waktu untukmu.

## Jaringan dan disk

### Bagaimana cara mengubah DNS saya, membagikan Wi-Fi saya, atau memeriksa kecepatan koneksi saya?

DNS berada di bawah _Setup > Network > DNS_, _Setup > Network > QR Code_ menampilkan kode yang bisa dipindai ponsel untuk bergabung ke Wi-Fi kamu, dan _Trigger > Speed Test > Network_ mengukur koneksi kamu. Lihat [jaringan](36-networking.md).

### Bagaimana cara memeriksa seberapa cepat disk saya?

_Trigger > Speed Test > Disk_ mengukur kecepatan baca dan tulis langsung di drive kamu, atau `omarchy disk speedtest` dari terminal.

## Printer dan layar

### Bagaimana cara menambahkan printer?

Pencetakan sudah disiapkan dan berjalan sejak awal, tetapi printer di jaringan tidak muncul dengan sendirinya, jadi kamu menambahkan masing-masing printer sendiri:

1. Buka _Print Settings_ dari kisi aplikasi (`Super + Alt + Space`).
2. Pilih _Add_, dan beri waktu sejenak untuk mencari. Printer yang dihubungkan melalui USB, dan sebagian besar printer jaringan, akan ditemukan untukmu.
3. Jika printermu tidak ada dalam daftar, pilih _Network Printer > Internet Printing Protocol (ipp)_ dan masukkan alamatnya. Layar printer itu sendiri atau halaman webnya akan memberitahumu apa alamat itu, biasanya sesuatu seperti `192.168.1.50` dengan antrean `ipp/print`.
4. Pilih _Forward_ dan pilih driver. Printer modern bekerja paling baik dengan profil driverless _IPP Everywhere_, dan printer yang lebih lama menginginkan driver milik model itu sendiri.

Klik kanan printer dan pilih _Set as Default_ untuk memilih printer mana yang akan digunakan aplikasimu terlebih dahulu, dan _Properties_ untuk mengatur ukuran kertas, duplex, dan kualitas.

Mencetak ke file PDF bekerja tanpa printer sama sekali.

### Bagaimana cara membuat speaker + webcam berfungsi di Apple Studio Display saya?

Kamu mungkin mengira semuanya seharusnya langsung bekerja hanya dengan mencolokkan USB-C, tetapi sayangnya bukan begitu caranya. Solusi yang saya temukan agar itu bekerja dengan andal adalah menggunakan [kabel WJESOG DisplayPort + USB-A => USB-C](https://www.amazon.com/WJESOG-DisplayPort-Adapter-Converter-Thunderbolt/dp/B0BNX7MS6N/). Setelah itu speaker dan webcam bekerja dengan sangat baik.

Kontrol kecerahan untuk layar Apple (baik Studio maupun XDR) sudah terpasang, pada tombol kecerahan keyboard biasa. Lihat [monitor](34-monitors.md#apple-displays).

## Berkas

### Bagaimana cara mengubah tempat tangkapan layar atau perekaman layar disimpan?

Tangkapan layar yang disimpan masuk ke `~/Pictures/Screenshots` secara default. Untuk menggunakan direktori lain, tambahkan ini ke berkas di bawah `~/.config/uwsm/env.d/` (seperti `~/.config/uwsm/env.d/capture`):

```
export OMASNAP_SCREENSHOT_DIR="$HOME/Pictures/Captures"
```

Kamu bisa melakukan hal yang sama untuk perekaman layar menggunakan `OMARCHY_SCREENRECORD_DIR`.

Omasnap, alat tangkapan layar, membuat direktori tangkapan layarnya secara otomatis. Buat direktori perekaman layar sendiri, lalu mulai ulang Omarchy agar salah satu perubahan itu mulai berlaku.
