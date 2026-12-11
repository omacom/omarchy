# FAQ

Jawaban singkat untuk pertanyaan-pertanyaan yang ditanyakan orang-orang dalam beberapa minggu pertama, dengan tautan ke bab yang memuat cerita lengkapnya. Jika ada yang rusak, bukan tidak diketahui, lihat [Pemecahan Masalah](50-troubleshooting.md).

## Hari pertama

### Bagaimana cara membuka menu atau memulai aplikasi?

Tekan `Super + Space`. Itu membuka menu Omarchy, yang juga merupakan peluncur aplikasi: mulai ketik nama aplikasi dan tekan `Enter`. `Super + Alt + Space` menampilkan setiap aplikasi sebagai grid. Lihat [jendela dan ruang kerja](08-navigation.md).

### Bagaimana cara menutup jendela?

`Super + W`. Lihat [jendela dan ruang kerja](08-navigation.md) untuk memindahkan, mengubah ukuran, dan selebihnya.

### Bagaimana cara melihat semua hotkey?

`Super + K` menampilkan semua yang utama di layar. Lihat [hotkey](10-hotkeys.md) untuk referensi lengkapnya.

### Bagaimana cara menginstal aplikasi?

Pilih _Install > Package_ di menu Omarchy dan ketik namanya. Jika tidak ada di sana, coba _Install > AUR_. Lihat [menginstal dan menghapus perangkat lunak](17-other-packages.md).

### Bagaimana cara menyingkirkan semua perangkat lunak tambahan?

Jika Anda tidak menginginkan program seperti Obsidian atau LibreOffice atau semua bawaan prainstal lainnya, Anda dapat menghapusnya dengan sangat mudah:

- **Satu paket setiap kali:** jalankan _Remove > Package_ untuk melihat setiap paket yang terinstal. Pilih paket mana pun yang ingin Anda hapus dengan `Tab`, lalu hapus semua yang telah Anda pilih dengan `Return`.
- **Aplikasi web:** gunakan _Remove > Web App_ untuk menghapus aplikasi web prainstal mana pun yang tidak Anda inginkan.
- **Semuanya sekaligus:** jalankan _Remove > Preinstalls_ untuk menyapu bersih semua tambahan prainstal (aplikasi web, TUI, dan aplikasi opsional) dalam sekali jalan. Hotkey yang meluncurkannya ikut hilang bersama mereka, jadi Anda akan memiliki rangkaian binding yang bersih untuk diisi dengan binding Anda sendiri di bawah _Setup > Keyboard > Keybindings_.

### Bagaimana cara membatalkan pembaruan yang bermasalah?

Boot kembali ke snapshot yang diambil Omarchy sebelum pembaruan. Lihat [snapshot sistem](48-system-snapshots.md).

### Bagaimana cara mengubah kata sandi saya?

_Update > Password_ di menu Omarchy mengubah kata sandi login dan kata sandi disk Anda secara bersamaan. Lihat [keamanan](49-security.md#changing-your-passwords).

### Bagaimana cara menjalankan Omarchy di samping Windows?

Lihat [dual boot dengan Windows](04-dual-boot-install.md). Untuk menjalankan Windows di dalam Omarchy sebagai gantinya, lihat [Windows VM](24-windows-vm.md).

## Keyboard, jam, dan wilayah

### Bagaimana cara beralih antarlayout keyboard?

Pilih layout yang Anda inginkan di bawah _Setup > Keyboard > Keyboard Inputs_ di menu Omarchy, lalu tekan `Super + I` untuk beralih di antaranya satu per satu, dan `Super + Shift + I` untuk mundur. Bilah atas menunjukkan layout Anda saat ini setelah Anda memiliki lebih dari satu, dan Anda juga dapat mengkliknya untuk beralih. Lihat [Keyboard, Mouse, Trackpad](35-keyboard-mouse-trackpad.md).

### Bagaimana cara mengubah format jam menjadi 12 jam?

Klik kanan jam di bilah atas untuk beralih di antara format-format umum, termasuk format 12 jam. Anda juga dapat mengatur formatnya secara langsung:

```
omarchy bar set omarchy.clock format "dddd h:mm AP"
```

Ini akan menampilkan Minggu 10:55 AM.

### Bagaimana cara mengubah zona waktu saya?

Jalankan _Setup > Region > Timezone_ di menu Omarchy dan pilih dari daftar. Jika zona waktunya sudah benar tetapi jamnya sendiri telah bergeser, _Update > Time_ memulai ulang sinkronisasi waktu untuk Anda.

## Jaringan dan disk

### Bagaimana cara mengubah DNS saya, membagikan Wi-Fi saya, atau memeriksa kecepatan koneksi saya?

DNS berada di bawah _Setup > Network > DNS_, _Setup > Network > QR Code_ menampilkan kode yang dapat dipindai ponsel untuk bergabung dengan Wi-Fi Anda, dan _Trigger > Speed Test > Network Speed Test_ mengukur koneksi Anda. Lihat [jaringan](36-networking.md).

### Bagaimana cara memeriksa seberapa cepat disk saya?

_Trigger > Speed Test > Disk Speed Test_ mengukur kecepatan baca dan tulis langsung pada drive Anda, atau `omarchy disk speedtest` dari terminal.

## Printer dan layar

### Bagaimana cara menambahkan printer?

Pencetakan sudah disiapkan dan langsung berjalan sejak awal, tetapi printer di jaringan tidak muncul dengan sendirinya, jadi Anda menambahkan masing-masing sendiri:

1. Buka _Print Settings_ dari grid aplikasi (`Super + Alt + Space`).
2. Pilih _Add_, dan beri waktu sejenak untuk mencari. Printer yang terhubung melalui USB, dan sebagian besar printer jaringan, akan ditemukan untuk Anda.
3. Jika printer Anda tidak ada dalam daftar, pilih _Network Printer > Internet Printing Protocol (ipp)_ dan masukkan alamatnya. Layar printer itu sendiri atau halaman web-nya akan memberi tahu Anda apa alamat tersebut, biasanya sesuatu seperti `192.168.1.50` dengan antrean `ipp/print`.
4. Pilih _Forward_ dan pilih driver. Printer modern bekerja paling baik dengan profil driverless _IPP Everywhere_, dan printer yang lebih lama memerlukan driver bawaan modelnya sendiri.

Klik kanan printer dan pilih _Set as Default_ untuk memilih printer mana yang akan digunakan aplikasi Anda terlebih dahulu, dan _Properties_ untuk mengatur ukuran kertas, duplex, dan kualitas.

Mencetak ke file PDF berfungsi tanpa printer apa pun sama sekali.

### Bagaimana cara membuat speaker + webcam berfungsi pada Apple Studio Display saya?

Anda pasti mengira semuanya seharusnya langsung berfungsi hanya dengan mencolokkan USB-C, tetapi sayangnya tidak demikian. Solusi yang saya temukan agar ini bekerja dengan andal adalah menggunakan [kabel WJESOG DisplayPort + USB-A => USB-C](https://www.amazon.com/WJESOG-DisplayPort-Adapter-Converter-Thunderbolt/dp/B0BNX7MS6N/). Setelah itu speaker dan webcam berfungsi dengan sempurna.

Kontrol kecerahan untuk layar Apple (baik Studio maupun XDR) sudah terpasang, pada tombol kecerahan keyboard biasa. Lihat [monitor](34-monitors.md#apple-displays).

## Berkas

### Bagaimana cara mengubah tempat screenshot atau rekaman layar disimpan?

Screenshot yang disimpan secara default masuk ke `~/Pictures/Screenshots`. Untuk menggunakan direktori lain, tambahkan ini ke file di bawah `~/.config/uwsm/env.d/` (seperti `~/.config/uwsm/env.d/capture`):

```
export OMASNAP_SCREENSHOT_DIR="$HOME/Pictures/Captures"
```

Anda dapat melakukan hal yang sama untuk rekaman layar menggunakan `OMARCHY_SCREENRECORD_DIR`.

Omasnap, alat screenshot, membuat direktori screenshot-nya secara otomatis. Buat direktori rekaman layar sendiri, lalu mulai ulang Omarchy agar salah satu perubahan tersebut berlaku.
