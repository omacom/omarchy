# FAQ

### Bagaimana cara saya beralih di antara tata letak keyboard?

Pilih tata letak yang kamu inginkan di bawah _Pengaturan > Keyboard > Input Keyboard_ di menu Omarchy, lalu tekan `Super + I` untuk berpindah-pindah di antaranya, dan `Super + Shift + I` untuk kembali. Bar menampilkan tata letak kamu saat ini setelah kamu punya lebih dari satu, dan kamu juga bisa mengekliknya untuk beralih. Lihat [Keyboard, Mouse, Trackpad](34-keyboard-mouse-trackpad.md) untuk selengkapnya.

### Bagaimana cara saya mengubah format jam ke 12 jam?

Klik kanan jam di bar untuk berpindah-pindah di antara format yang umum, termasuk format 12 jam. Kamu juga bisa mengatur formatnya secara langsung:

```
omarchy bar set omarchy.clock format "dddd h:mm AP"
```

Ini akan menampilkan Minggu 10:55 AM.

### Bagaimana cara saya mengubah zona waktu saya?

Jalankan _Pengaturan > Wilayah > Zona Waktu_ di menu Omarchy dan pilih dari daftar. Jika zona waktunya sudah benar tetapi jamnya sendiri sudah bergeser, _Perbarui > Waktu_ akan memulai ulang sinkronisasi waktu untukmu.

### Bagaimana cara saya mengubah DNS saya, membagikan Wi-Fi saya, atau memeriksa kecepatan koneksi saya?

Semua itu ada di [jaringan](35-networking.md).

### Bagaimana cara saya memeriksa seberapa cepat disk saya?

_Pemicu > Uji Kecepatan > Uji Kecepatan Disk_ mengukur kecepatan baca dan tulis secara langsung di drive kamu, atau `omarchy disk speedtest` dari terminal.

### Bagaimana cara saya menambahkan printer?

Pencetakan sudah disiapkan dan langsung berjalan sejak awal, dan kamu menambahkan setiap printer sendiri dari _Print Settings_ di peluncur aplikasi (`Super + Alt + Space`).

Pilih _Tambah_, dan beri waktu sejenak untuk mencari: printer yang terhubung melalui USB, dan sebagian besar printer jaringan, akan ditemukan untukmu. Jika printer kamu tidak ada dalam daftar, pilih _Printer Jaringan > Internet Printing Protocol (ipp)_ dan masukkan alamatnya — layar printer itu sendiri atau halaman web-nya akan memberitahumu apa alamat itu, biasanya sesuatu seperti `192.168.1.50` dengan antrean `ipp/print`. _Maju_ lalu menawarkan driver, di mana printer modern bekerja paling baik dengan profil driverless _IPP Everywhere_ dan printer yang lebih lama menginginkan driver modelnya sendiri.

Klik kanan sebuah printer dan pilih _Atur sebagai Default_ untuk memilih mana yang pertama-tama dijangkau aplikasi kamu, dan _Properti_ untuk mengatur ukuran kertas, duplex, dan kualitas.

Penemuan otomatis, di mana printer di jaringan muncul tanpa ditambahkan, untuk sementara dimatikan sementara fitur ini dikerjakan ulang, itulah mengapa langkah pertama di atas adalah tanggung jawabmu dan bukan otomatis. Mencetak ke file PDF berfungsi tanpa printer apa pun sama sekali.

### Bagaimana cara saya mengubah tempat screenshot atau perekaman layar disimpan?

Screenshot yang disimpan secara default masuk ke `~/Pictures/Screenshots`. Untuk menggunakan direktori lain, tambahkan ini ke sebuah file di bawah `~/.config/uwsm/env.d/` (seperti `~/.config/uwsm/env.d/capture`):

```
export OMASNAP_SCREENSHOT_DIR="$HOME/Pictures/Captures"
```

Kamu bisa melakukan hal yang sama untuk perekaman layar menggunakan `OMARCHY_SCREENRECORD_DIR`.

Omasnap membuat direktori screenshot-nya secara otomatis. Buat sendiri direktori perekaman layarnya, lalu mulai ulang Omarchy agar salah satu perubahan environment tersebut berlaku.

### Bagaimana cara saya membuat speaker + webcam berfungsi di Apple Studio Display saya?

Mungkin kamu mengira semuanya seharusnya langsung berfungsi hanya dengan mencolokkan USB C, tapi sayangnya tidak begitu. Solusi yang saya temukan agar ini berfungsi dengan andal adalah menggunakan [kabel WJESOG DisplayPort + USB-A => USB-C](https://www.amazon.com/WJESOG-DisplayPort-Adapter-Converter-Thunderbolt/dp/B0BNX7MS6N/). Lalu speaker dan webcam berfungsi dengan sempurna.

Ingat bahwa kamu memiliki kontrol kecerahan bawaan di Omarchy untuk Apple Display (baik Studio maupun XDR) menggunakan tombol kecerahan keyboard biasa.

### Bagaimana cara saya menyingkirkan semua perangkat lunak ekstra?

Jika kamu tidak menginginkan program seperti Obsidian atau LibreOffice atau barang bawaan lainnya, kamu bisa menghapusnya dengan sangat mudah.

Jalankan _Hapus > Paket_ untuk melihat setiap paket yang terinstal. Lalu kamu bisa memilih paket apa pun yang ingin kamu hapus dengan tab, dan mulai menghapus semua yang telah kamu pilih dengan return.

Dan kamu bisa menggunakan _Hapus > Aplikasi Web_ dari menu Omarchy untuk menghapus aplikasi web bawaan apa pun yang tidak kamu inginkan.

Atau jalankan _Hapus > Pra-instal_ untuk menyapu bersih semua ekstra bawaan — aplikasi web, TUI, dan aplikasi opsional — dalam sekali jalan. Hotkey yang meluncurkannya ikut hilang bersamanya, jadi kamu ditinggalkan dengan lembaran binding yang bersih untuk diisi dengan binding kamu sendiri di `~/.config/hypr/bindings.lua`.

---

Untuk error dan hal-hal yang rusak, lihat [bagian Pemecahan Masalah](45-troubleshooting.md).
