# Penyesuaian Umum

Ini adalah perubahan-perubahan kecil yang paling sering dilakukan orang terhadap tampilan Omarchy. Untuk mengetahui lokasi file konfigurasi dan cara kerjanya, lihat [file konfigurasi](44-dotfiles.md).

Terkadang pembaruan sistem harus mengembalikan konfigurasi ke kondisi aslinya. Jika ini terjadi, perubahan Anda tidak hilang, melainkan dimasukkan ke dalam file `.bak.<timestamp>` di samping file aslinya.

Jika Anda mengacaukan sesuatu, Anda dapat memulihkan konfigurasi individual melalui _Update > Config_ di menu Omarchy (`Super + Space`). Jika Anda _benar-benar_ mengacaukan semuanya, lihat [mengatur ulang ke default](44-dotfiles.md#resetting-to-the-defaults).

### Tampilkan semua ikon tray setiap saat

Secara default, ikon tray, seperti Dropbox, 1Password, atau Steam, tersembunyi di balik panah expander tray di bar atas, yang menampilkannya saat Anda mengarahkan kursor ke atasnya. Jika Anda ingin ikon-ikon itu selalu terlihat, klik kanan panah expander untuk membuka pengelola ikon tray, lalu sematkan ikon yang ingin tetap terlihat. Anda juga dapat menyembunyikan ikon yang tidak pernah ingin Anda lihat.

### Sudut jendela membulat

Desain default Omarchy menggunakan sudut persegi, tetapi jika Anda ingin membuatnya sedikit lebih lembut, pilih _Appearance > Windows > Window Corners > Rounded Corners_ di menu Omarchy, atau jalankan `omarchy hyprland corners rounded`. _Theme Corners_ kembali ke apa pun yang digunakan tema.

Untuk memilih radius Anda sendiri, tetap gunakan _Theme Corners_ (`omarchy hyprland corners theme`), karena Rounded dan Sharp dimuat setelah konfigurasi Anda dan menimpanya. Kemudian batalkan komentar pada rounding di `~/.config/hypr/looknfeel.lua`:

```lua
hl.config({
  decoration = {
    -- Use round window corners.
    rounding = 8,
  },
})
```

### Hilangkan celah jendela

Di layar laptop, sebagian orang lebih suka tidak membuang piksel apa pun untuk celah jendela (atau bahkan bar atas, yang dapat Anda aktif/nonaktifkan dengan `Super + Shift + Space`). Matikan semua celah dan border dengan _Appearance > Windows > Window Gaps Off_ di menu Omarchy, atau `Super + Shift + Backspace`. Semuanya tetap mati sampai Anda mengaktifkannya kembali.

### Membuat sesuatu lebih mudah dilihat

Omarchy memiliki beberapa pengaturan untuk saat layar sulit dibaca atau terlalu ramai:

- **Zoom seluruh layar.** `Super + Ctrl + Z` memperbesar di posisi pointer, dan tampilan mengikuti pointer saat Anda bergerak. Tekan lagi untuk memperbesar lebih jauh, dan `Super + Ctrl + Alt + Z` untuk memperkecil kembali sepenuhnya.
- **Teks lebih besar di mana-mana.** Panel display di bar atas memiliki pengaturan ukuran teks yang menskalakan teks di menu dan panel Omarchy sendiri, di aplikasi, dan di terminal, tanpa membuat hal lain menjadi lebih besar. `omarchy display text size 16` melakukannya dari terminal, dan `omarchy display text size reset` untuk kembali.
- **Semuanya lebih besar.** `Super + /` menaikkan penskalaan display satu tingkat dan `Super + Alt + /` menurunkannya. Lihat [monitor](34-monitors.md).
- **Tanpa gerakan.** _Appearance > Animations Off_ di menu Omarchy mematikan animasi, blur, dan bayangan.
- **Jendela solid.** _Appearance > Windows > Window Opacity > Opaque Windows_ menghentikan apa pun yang terlihat tembus di balik apa yang sedang Anda baca.
- **Dikte alih-alih mengetik.** Tahan `Right Alt` dan bicaralah. Lihat [dikte](15-text-extraction-dictation.md).

Omarchy tidak dilengkapi dengan pembaca layar, keyboard di layar, atau sticky keys.
