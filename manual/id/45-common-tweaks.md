# Penyesuaian Umum

Ini adalah perubahan-perubahan kecil yang paling sering dilakukan orang pada Omarchy. Untuk mengetahui di mana berkas konfigurasinya berada dan cara kerjanya, lihat [berkas konfigurasi](44-dotfiles.md).

Kadang-kadang pembaruan sistem harus memulihkan sebuah konfigurasi ke kondisi aslinya. Jika ini terjadi, perubahanmu tidak hilang, tetapi dipindahkan ke berkas `.bak.<timestamp>` di samping berkas aslinya.

Jika kamu mengacaukan sesuatu, kamu bisa memulihkan konfigurasi satu per satu melalui _Update > Config_ di menu Omarchy (`Super + Space`). Jika kamu _benar-benar_ mengacaukan semuanya, lihat [mengatur ulang ke default](44-dotfiles.md#resetting-to-the-defaults).

### Tampilkan semua ikon tray setiap saat

Secara default, ikon tray, seperti Dropbox, 1Password, atau Steam, tersembunyi di balik panah expander tray di bilah atas, yang menampilkannya saat kamu mengarahkan kursor ke atasnya. Jika kamu ingin ikon-ikon itu selalu terlihat, klik kanan panah expander untuk membuka pengelola ikon tray, lalu sematkan ikon yang ingin kamu pertahankan agar tetap terlihat. Kamu juga bisa menyembunyikan ikon yang tidak pernah ingin kamu lihat.

### Sudut jendela membulat

Desain default Omarchy adalah sudut persegi, tetapi jika kamu ingin sedikit melunakkannya, pilih _Appearance > Windows > Corners > Rounded_ di menu Omarchy, atau jalankan `omarchy hyprland corners rounded`. _Theme_ kembali ke apa pun yang digunakan tema.

Untuk memilih radiusmu sendiri, tetaplah pada _Theme_ (`omarchy hyprland corners theme`), karena Rounded dan Sharp dimuat setelah konfigurasimu dan menimpanya. Lalu batalkan komentar pada rounding di `~/.config/hypr/looknfeel.lua`:

```lua
hl.config({
  decoration = {
    -- Use round window corners.
    rounding = 8,
  },
})
```

### Hapus celah jendela

Pada layar laptop, sebagian orang lebih suka tidak menyia-nyiakan satu piksel pun untuk celah jendela (atau bahkan bilah atas, yang bisa kamu matikan dengan `Super + Shift + Space`). Matikan semua celah dan border dengan _Appearance > Windows > Gaps Off_ di menu Omarchy, atau `Super + Shift + Backspace`. Semuanya tetap mati sampai kamu menyalakannya kembali.

### Membuat semuanya lebih mudah dilihat

Omarchy memiliki beberapa pengaturan untuk saat layar sulit dibaca atau terlalu ramai:

- **Zoom seluruh layar.** `Super + Ctrl + Z` memperbesar tampilan di tempat penunjuk berada, dan tampilan mengikuti penunjuk saat kamu bergerak. Tekan lagi untuk memperbesar lebih jauh, dan `Super + Ctrl + Alt + Z` untuk kembali ke tampilan semula sepenuhnya.
- **Teks lebih besar di mana-mana.** Panel tampilan di bilah atas memiliki pengaturan ukuran teks yang menskalakan teks di menu dan panel Omarchy sendiri, di aplikasi, dan di terminal, tanpa membuat hal lain menjadi lebih besar. `omarchy display text size 16` melakukannya dari terminal, dan `omarchy display text size reset` mengembalikannya.
- **Semuanya lebih besar.** `Super + /` menaikkan penskalaan tampilan selangkah dan `Super + Alt + /` menurunkannya selangkah. Lihat [monitor](34-monitors.md).
- **Tanpa gerakan.** _Appearance > Animations Off_ di menu Omarchy mematikan animasi, blur, dan bayangan.
- **Jendela solid.** _Appearance > Windows > Opacity > Opaque_ menghentikan apa pun agar tidak terlihat menembus di balik apa yang sedang kamu baca.
- **Dikte alih-alih mengetik.** Tahan `Right Alt` dan bicaralah. Lihat [dikte](15-text-extraction-dictation.md).

Omarchy tidak disertai pembaca layar, keyboard di layar, atau sticky keys.

### Bahasa dan wilayah

Omarchy mendukung 50 bahasa, set yang sama seperti omarchy.org, dan bahasa Inggris adalah default-nya. Untuk beralih, buka menu Omarchy dan buka _Setup > Region > Language_, atau jalankan `omarchy language <code>` di terminal (`omarchy language list` menampilkan kode-kodenya). Menu, desktop, dan notifikasi Omarchy sendiri langsung berubah bahasa, dan setiap aplikasi yang kamu buka setelahnya juga mengikutinya. Aplikasi yang sudah terbuka akan beralih setelah kamu memulai ulangnya.

![Menu Omarchy beralih antara bahasa Inggris, Katalan, Yunani, Polandia, dan Sinhala](images/language-menu.webp)

Untuk mempertahankan bahasa tetapi menulis tanggal, waktu, angka, uang, satuan, dan ukuran kertas seperti yang dilakukan wilayah lain (bahasa Inggris dengan tanggal Eropa dan jam 24 jam, misalnya), pilih wilayah di bawah _Setup > Region > Formats_, di mana setiap pilihan menampilkan contoh, atau jalankan `omarchy region formats <code>` (`omarchy region formats list` menampilkan kode-kodenya). _Same as language_ kembali ke format bawaan bahasa itu sendiri. Seperti pergantian bahasa, ini berlaku untuk aplikasi yang kamu buka setelahnya.

Omarchy hadir dalam dua edisi. Edisi China memiliki mirror China milik Omarchy (server tempat pembaruan diunduh), dan aplikasi yang berfungsi di Tiongkok daratan untuk menggantikan aplikasi yang diblokir, beserta hotkey-nya. Edisi global adalah semua yang lainnya. Penginstal memilih edisi China berdasarkan zona waktu Tiongkok daratan.

Untuk beralih, pilih _China_ atau _Global_ di bawah _Setup > Region > Edition_, atau jalankan `omarchy region set cn` atau `omarchy region set global`. Ini langsung menambahkan aplikasi dan hotkey edisi tersebut serta memperbarui sistem dari mirror-nya; alat pengembang seperti npm, pip, dan Go mengikuti setelah kamu memulai ulang berikutnya.
