# Penalaan Lazim

Ini ialah perubahan kecil yang paling kerap dibuat orang pada Omarchy. Untuk lokasi fail konfigurasi dan cara ia berfungsi, lihat [fail konfigurasi](44-dotfiles.md).

Kadangkala kemas kini sistem perlu memulihkan konfigurasi kepada keadaan asalnya. Jika ini berlaku, perubahan anda tidak hilang, tetapi disimpan dalam fail `.bak.<timestamp>` di sebelah fail asal.

Jika anda tersilap, anda boleh memulihkan konfigurasi individu melalui _Update > Config_ dalam menu Omarchy (`Super + Space`). Jika anda _benar-benar_ merosakkan semuanya, lihat [menetapkan semula kepada tetapan lalai](44-dotfiles.md#resetting-to-the-defaults).

### Dedahkan semua ikon dulang sepanjang masa

Secara lalai, ikon dulang, seperti Dropbox, 1Password, atau Steam, tersembunyi di sebalik anak panah pengembang dulang di bar atas, yang mendedahkannya apabila anda melayangkan kursor di atasnya. Jika anda mahu ikon itu sentiasa terdedah, klik kanan anak panah pengembang untuk membuka pengurus ikon dulang, kemudian pin ikon yang anda mahu kekalkan kelihatan. Anda juga boleh menyembunyikan ikon yang tidak mahu anda lihat langsung.

### Sudut tetingkap bulat

Reka bentuk lalai Omarchy ialah sudut segi empat sama, tetapi jika anda mahu melembutkannya sedikit, pilih _Appearance > Windows > Corners > Rounded_ dalam menu Omarchy, atau jalankan `omarchy hyprland corners rounded`. _Theme_ kembali kepada apa sahaja yang digunakan tema.

Untuk memilih radius anda sendiri, kekal pada _Theme_ (`omarchy hyprland corners theme`), kerana Rounded dan Sharp dimuatkan selepas konfigurasi anda dan mengatasinya. Kemudian nyahkomen rounding dalam `~/.config/hypr/looknfeel.lua`:

```lua
hl.config({
  decoration = {
    -- Use round window corners.
    rounding = 8,
  },
})
```

### Buang jurang tetingkap

Pada paparan komputer riba, sesetengah orang lebih suka tidak membazirkan sebarang piksel pada jurang tetingkap (atau malah bar atas, yang boleh anda togol matikan dengan `Super + Shift + Space`). Matikan semua jurang dan sempadan dengan _Appearance > Windows > Gaps Off_ dalam menu Omarchy, atau `Super + Shift + Backspace`. Ia kekal mati sehingga anda menghidupkannya semula.

### Menjadikan sesuatu lebih mudah dilihat

Omarchy mempunyai beberapa tetapan untuk apabila skrin sukar dibaca atau terlalu sesak:

- **Zum seluruh skrin.** `Super + Ctrl + Z` menzum masuk pada kedudukan penunjuk, dan paparan mengikut penunjuk semasa anda bergerak. Tekan lagi untuk zum lebih besar, dan `Super + Ctrl + Alt + Z` untuk menzum keluar sepenuhnya.
- **Teks lebih besar di mana-mana.** Panel paparan di bar atas mempunyai tetapan saiz teks yang menskalakan teks dalam menu dan panel Omarchy sendiri, dalam aplikasi, dan dalam terminal, tanpa menjadikan segala-galanya lebih besar. `omarchy display text size 16` melakukannya dari terminal, dan `omarchy display text size reset` kembali kepada asal.
- **Semua lebih besar.** `Super + /` menaikkan penskalaan paparan setingkat dan `Super + Alt + /` menurunkannya setingkat. Lihat [monitor](34-monitors.md).
- **Tiada pergerakan.** _Appearance > Animations Off_ dalam menu Omarchy mematikan animasi, kabur, dan bayang.
- **Tetingkap pejal.** _Appearance > Windows > Opacity > Opaque_ menghalang apa-apa daripada kelihatan melalui belakang apa yang anda baca.
- **Dikte dan bukannya menaip.** Tahan `Right Alt` dan bercakap. Lihat [dikte](15-text-extraction-dictation.md).

Omarchy tidak disertakan dengan pembaca skrin, papan kekunci pada skrin, atau kekunci melekit.

### Bahasa dan rantau

Omarchy bertutur dalam 50 bahasa, set yang sama seperti omarchy.org, dan bahasa Inggeris ialah lalai. Untuk bertukar, buka menu Omarchy dan pergi ke _Setup > Region > Language_, atau jalankan `omarchy language <code>` dalam terminal (`omarchy language list` menunjukkan kod tersebut). Menu, desktop, dan pemberitahuan Omarchy sendiri bertukar bahasa serta-merta, dan setiap aplikasi yang anda buka selepas itu turut mengikut. Aplikasi yang sudah dibuka bertukar sebaik sahaja anda memulakannya semula.

![Menu Omarchy bertukar antara bahasa Inggeris, Katalan, Yunani, Poland, dan Sinhala](images/language-menu.webp)

Untuk mengekalkan bahasa tetapi menulis tarikh, masa, nombor, wang, unit dan saiz kertas seperti yang dilakukan rantau lain (bahasa Inggeris dengan tarikh Eropah dan jam 24 jam, contohnya), pilih rantau di bawah _Setup > Region > Formats_, di mana setiap pilihan menunjukkan sampel, atau jalankan `omarchy region formats <code>` (`omarchy region formats list` menunjukkan kod tersebut). _Same as language_ kembali kepada format bahasa itu sendiri. Seperti pertukaran bahasa, ia sampai kepada aplikasi yang anda buka selepas itu.

Omarchy didatangkan dalam dua edisi. Edisi China mempunyai cermin China Omarchy (pelayan tempat kemas kini dimuat turun), dan aplikasi yang berfungsi di tanah besar China bagi menggantikan yang disekat, dengan kekunci pintasnya. Edisi global ialah semua yang lain. Pemasang memilih edisi China berdasarkan zon waktu tanah besar China.

Untuk bertukar, pilih _China_ atau _Global_ di bawah _Setup > Region > Edition_, atau jalankan `omarchy region set cn` atau `omarchy region set global`. Ia menambah aplikasi dan kekunci pintas edisi itu dan mengemas kini sistem daripada cerminnya serta-merta; alat pembangun seperti npm, pip dan Go mengikut selepas anda memulakan semula yang seterusnya.
