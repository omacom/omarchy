# Pelarasan Lazim

Ini ialah perubahan kecil yang paling kerap orang buat pada rupa Omarchy. Untuk mengetahui di mana fail konfigurasi berada dan cara ia berfungsi, lihat [fail konfigurasi](44-dotfiles.md).

Kadangkala kemas kini sistem terpaksa memulihkan sesuatu konfigurasi kepada keadaan asalnya. Jika ini berlaku, perubahan anda tidak hilang, tetapi disimpan dalam fail `.bak.<timestamp>` di sebelah fail asal.

Jika anda buat silap, anda boleh memulihkan konfigurasi individu melalui _Kemas Kini > Konfigurasi_ dalam menu Omarchy (`Super + Space`). Jika anda _betul-betul_ buat silap besar, lihat [menetapkan semula kepada tetapan lalai](44-dotfiles.md#resetting-to-the-defaults).

### Dedahkan semua ikon dulang sepanjang masa

Secara lalai, ikon dulang, seperti Dropbox, 1Password, atau Steam, tersembunyi di sebalik anak panah pengembang dulang di bar atas, yang mendedahkannya apabila anda melayangkan kursor di atasnya. Jika anda mahu ikon tersebut terdedah sepanjang masa, klik kanan anak panah pengembang untuk membuka pengurus ikon dulang, kemudian pin ikon yang anda mahu kekal kelihatan. Anda juga boleh menyembunyikan ikon yang anda tidak mahu lihat langsung.

### Sudut tetingkap bulat

Reka bentuk lalai Omarchy ialah sudut bersegi empat sama, tetapi jika anda mahu melembutkannya sedikit, pilih _Rupa > Tetingkap > Sudut Tetingkap > Sudut Bulat_ dalam menu Omarchy, atau jalankan `omarchy hyprland corners rounded`. _Sudut Tema_ kembali kepada apa sahaja yang digunakan oleh tema.

Untuk memilih radius anda sendiri, kekal pada _Sudut Tema_ (`omarchy hyprland corners theme`), kerana Bulat dan Tajam dimuatkan selepas konfigurasi anda dan mengatasinya. Kemudian nyahkomen rounding dalam `~/.config/hypr/looknfeel.lua`:

```lua
hl.config({
  decoration = {
    -- Use round window corners.
    rounding = 8,
  },
})
```

### Buang jurang tetingkap

Pada paparan komputer riba, sesetengah orang lebih suka tidak membazirkan sebarang piksel pada jurang tetingkap (atau malah bar atas, yang anda boleh togol matikan dengan `Super + Shift + Space`). Matikan semua jurang dan sempadan dengan _Rupa > Tetingkap > Jurang Tetingkap Dimatikan_ dalam menu Omarchy, atau `Super + Shift + Backspace`. Ia kekal dimatikan sehingga anda menghidupkannya semula.

### Menjadikan perkara lebih mudah dilihat

Omarchy mempunyai beberapa tetapan untuk apabila skrin sukar dibaca atau terlalu berserabut:

- **Zum keseluruhan skrin.** `Super + Ctrl + Z` menzum masuk pada kedudukan penunjuk, dan paparan mengikuti penunjuk semasa anda bergerak. Tekan sekali lagi untuk zum lebih banyak, dan `Super + Ctrl + Alt + Z` untuk zum keluar sepenuhnya.
- **Teks lebih besar di mana-mana.** Panel paparan di bar atas mempunyai tetapan saiz teks yang menskalakan teks dalam menu dan panel Omarchy sendiri, dalam aplikasi, dan dalam terminal, tanpa menjadikan perkara lain lebih besar. `omarchy display text size 16` melakukannya dari terminal, dan `omarchy display text size reset` kembali kepada asal.
- **Segala-galanya lebih besar.** `Super + /` meningkatkan penskalaan paparan selangkah dan `Super + Alt + /` menurunkannya selangkah. Lihat [monitor](34-monitors.md).
- **Tiada gerakan.** _Rupa > Animasi Dimatikan_ dalam menu Omarchy mematikan animasi, kabur, dan bayang.
- **Tetingkap pejal.** _Rupa > Tetingkap > Kelegapan Tetingkap > Tetingkap Legap_ menghalang apa-apa daripada kelihatan di sebalik apa yang anda sedang baca.
- **Dikte dan bukannya menaip.** Tahan `Right Alt` dan bercakap. Lihat [dikte](15-text-extraction-dictation.md).

Omarchy tidak disertakan dengan pembaca skrin, papan kekunci pada skrin, atau kekunci melekit.
