# Ubah Suai Lazim

Inilah perubahan kecil yang paling kerap orang buat pada rupa Omarchy. Untuk mengetahui di mana fail konfigurasi berada dan cara ia berfungsi, lihat [fail konfigurasi](44-dotfiles.md).

Kadangkala kemas kini sistem terpaksa memulihkan sesuatu konfigurasi kepada keadaan asalnya. Jika ini berlaku, perubahan anda tidak hilang, tetapi dimasukkan ke dalam fail `.bak.<timestamp>` di sebelah fail asal.

Jika anda merosakkan sesuatu, anda boleh memulihkan konfigurasi individu melalui _Kemas Kini > Konfigurasi_ dalam menu Omarchy (`Super + Space`). Jika anda _benar-benar_ merosakkan segala-galanya, lihat [menetapkan semula kepada tetapan lalai](44-dotfiles.md#resetting-to-the-defaults).

### Tunjukkan semua ikon dulang sepanjang masa

Secara lalai, ikon dulang, seperti Dropbox, 1Password atau Steam, tersembunyi di sebalik anak panah pengembang dulang di bar atas, yang menunjukkannya apabila anda menghover di atasnya. Jika anda mahu ikon itu terdedah sepanjang masa, klik kanan anak panah pengembang untuk membuka pengurus ikon dulang, kemudian pin ikon yang anda mahu kekal kelihatan. Anda juga boleh menyembunyikan ikon yang anda tidak mahu lihat langsung.

### Sudut tetingkap bulat

Reka bentuk lalai Omarchy ialah sudut segi empat sama, tetapi jika anda mahu melembutkannya sedikit, pilih _Penampilan > Tetingkap > Sudut > Bulat_ dalam menu Omarchy, atau jalankan `omarchy hyprland corners rounded`. _Tema_ kembali kepada apa sahaja yang digunakan oleh tema.

Untuk memilih radius anda sendiri, kekal pada _Tema_ (`omarchy hyprland corners theme`), kerana Bulat dan Tajam dimuatkan selepas konfigurasi anda dan mengatasinya. Kemudian nyahkomen pembulatan dalam `~/.config/hypr/looknfeel.lua`:

```lua
hl.config({
  decoration = {
    -- Use round window corners.
    rounding = 8,
  },
})
```

### Buang celah tetingkap

Pada paparan komputer riba, sesetengah orang lebih suka tidak membazirkan sebarang piksel pada celah tetingkap (atau malah bar atas, yang boleh anda togol matikan dengan `Super + Shift + Space`). Matikan semua celah dan sempadan dengan _Penampilan > Tetingkap > Celah Mati_ dalam menu Omarchy, atau `Super + Shift + Backspace`. Ia kekal mati sehingga anda menghidupkannya semula.

### Menjadikan sesuatu lebih mudah dilihat

Omarchy mempunyai beberapa tetapan untuk apabila skrin sukar dibaca atau terlalu berserabut:

- **Zum keseluruhan skrin.** `Super + Ctrl + Z` membesarkan zum di tempat penunjuk berada, dan paparan mengikut penunjuk semasa anda bergerak. Tekannya lagi untuk zum lebih lagi, dan `Super + Ctrl + Alt + Z` untuk zum keluar semula sepenuhnya.
- **Teks lebih besar di mana-mana.** Panel paparan di bar atas mempunyai tetapan saiz teks yang menskalakan teks dalam menu dan panel Omarchy sendiri, dalam aplikasi, dan dalam terminal, tanpa menjadikan benda lain lebih besar. `omarchy display text size 16` melakukannya dari terminal, dan `omarchy display text size reset` mengembalikannya.
- **Semua benda lebih besar.** `Super + /` meningkatkan penskalaan paparan selangkah dan `Super + Alt + /` menurunkannya selangkah. Lihat [monitor](34-monitors.md).
- **Tiada pergerakan.** _Penampilan > Animasi Mati_ dalam menu Omarchy mematikan animasi, kabur dan bayang.
- **Tetingkap pejal.** _Penampilan > Tetingkap > Kelegapan > Legap_ menghalang apa-apa daripada kelihatan menembusi di belakang apa yang anda sedang baca.
- **Imalak dan bukannya menaip.** Tahan `Right Alt` dan bercakap. Lihat [imalak](15-text-extraction-dictation.md).

Omarchy tidak disertakan dengan pembaca skrin, papan kekunci pada skrin atau kekunci lekat.
