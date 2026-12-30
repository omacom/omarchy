# Penyesuaian Umum

Ini adalah perubahan-perubahan kecil yang paling sering dilakukan orang pada tampilan Omarchy. Untuk mengetahui di mana file konfigurasi berada dan cara kerjanya, lihat [file konfigurasi](44-dotfiles.md).

Terkadang pembaruan sistem harus mengembalikan konfigurasi ke kondisi aslinya. Jika ini terjadi, perubahan Anda tidak hilang, tetapi dipindahkan ke file `.bak.<timestamp>` di samping file aslinya.

Jika Anda mengacaukan sesuatu, Anda bisa mengembalikan konfigurasi individual lewat _Update > Config_ di menu Omarchy (`Super + Space`). Jika Anda _benar-benar_ mengacaukan semuanya, lihat [mengatur ulang ke default](44-dotfiles.md#resetting-to-the-defaults).

### Tampilkan semua ikon tray setiap saat

Secara default, ikon tray, seperti Dropbox, 1Password, atau Steam, tersembunyi di balik panah expander tray di bar atas, yang menampilkannya saat Anda mengarahkan kursor ke atasnya. Jika Anda ingin ikon-ikon tersebut selalu terlihat, klik kanan panah expander untuk membuka pengelola ikon tray, lalu sematkan ikon yang ingin tetap terlihat. Anda juga bisa menyembunyikan ikon yang tidak pernah ingin Anda lihat.

### Sudut jendela membulat

Desain default Omarchy menggunakan sudut kotak, tetapi jika Anda ingin sedikit melunakkannya, pilih _Appearance > Windows > Corners > Rounded_ di menu Omarchy, atau jalankan `omarchy hyprland corners rounded`. _Theme_ kembali ke apa pun yang digunakan tema.

Untuk memilih radius Anda sendiri, tetap di _Theme_ (`omarchy hyprland corners theme`), karena Rounded dan Sharp dimuat setelah konfigurasi Anda dan menimpanya. Lalu batalkan komentar pada rounding di `~/.config/hypr/looknfeel.lua`:

```lua
hl.config({
  decoration = {
    -- Use round window corners.
    rounding = 8,
  },
})
```

### Hilangkan celah jendela

Di layar laptop, sebagian orang lebih suka tidak membuang satu piksel pun untuk celah jendela (atau bahkan bar atas, yang bisa Anda matikan dengan `Super + Shift + Space`). Matikan semua celah dan border dengan _Appearance > Windows > Gaps Off_ di menu Omarchy, atau `Super + Shift + Backspace`. Semuanya tetap mati sampai Anda menyalakannya kembali.

### Membuat sesuatu lebih mudah dilihat

Omarchy memiliki beberapa pengaturan untuk saat layar sulit dibaca atau terlalu ramai:

- **Zoom seluruh layar.** `Super + Ctrl + Z` memperbesar tampilan di posisi pointer, dan tampilan mengikuti pointer saat Anda bergerak. Tekan lagi untuk memperbesar lebih jauh, dan `Super + Ctrl + Alt + Z` untuk kembali ke tampilan semula sepenuhnya.
- **Teks lebih besar di mana-mana.** Panel display di bar atas memiliki pengaturan ukuran teks yang menskalakan teks di menu dan panel Omarchy sendiri, di aplikasi, dan di terminal, tanpa membuat hal lain jadi lebih besar. `omarchy display text size 16` melakukannya dari terminal, dan `omarchy display text size reset` mengembalikannya.
- **Semuanya lebih besar.** `Super + /` menaikkan penskalaan display satu tingkat dan `Super + Alt + /` menurunkannya. Lihat [monitor](34-monitors.md).
- **Tanpa gerakan.** _Appearance > Animations Off_ di menu Omarchy mematikan animasi, blur, dan bayangan.
- **Jendela solid.** _Appearance > Windows > Opacity > Opaque_ menghentikan apa pun tampil tembus di balik yang sedang Anda baca.
- **Diktasi alih-alih mengetik.** Tahan `Right Alt` dan bicara. Lihat [diktasi](15-text-extraction-dictation.md).

Omarchy tidak dilengkapi dengan pembaca layar, keyboard di layar, atau sticky keys.
