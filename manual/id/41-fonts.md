# Font

Omarchy menggunakan satu font monospace untuk segalanya: terminal, bilah atas, dan apa pun lain yang membutuhkannya. Secara bawaan, font itu adalah JetBrainsMono Nerd Font, kecuali pada pemasangan dalam bahasa Tionghoa Sederhana, yang dimulai dengan Maple Mono CN (lihat di bawah).

![Neovim menampilkan kode Ruby dalam JetBrainsMono Nerd Font](images/fonts-jetbrainsmono.webp)

Ubah font tersebut di _Appearance > Font_ dalam menu Omarchy (`Super + Space`).

Pasang font pemrograman populer lainnya melalui _Appearance > Font > Install_: Cascadia Mono, Meslo LG Mono, Fira Code, Victor Code, Bitstream Vera Mono, Iosevka, dan Maple Mono CN semuanya hanya berjarak satu klik. Semuanya hadir dalam versi Nerd Font, yang menambahkan glif ikon yang diandalkan bilah atas dan terminal. Memasang salah satunya juga mengalihkan seluruh sistem ke font tersebut, dan Anda dapat beralih kembali kapan saja di _Appearance > Font_.

## Tionghoa, Jepang, dan Korea

Bahasa Tionghoa, Jepang, dan Korea berbagi banyak karakter, tetapi menggambar sebagian di antaranya secara berbeda, sehingga karakter yang sama terlihat benar bagi seorang pembaca dan asing bagi pembaca lain. Memilih salah satu bahasa ini di _Setup > Region > Language_, atau metode inputnya, akan mengatur bentuk yang sesuai untuk Anda.

Untuk memilihnya sendiri, jalankan `omarchy font cjk` di terminal dengan salah satu argumen berikut:

| Argumen | Bentuk |
| --- | --- |
| `jp` | Jepang |
| `kr` | Korea |
| `sc` | Tionghoa Sederhana |
| `tc` | Tionghoa Tradisional (Taiwan) |
| `hk` | Tionghoa Tradisional (Hong Kong) |
| `default` | Pilihan sistem, yaitu bentuk Jepang |

Dua hal tetap mempertahankan bentuknya sendiri apa pun yang Anda atur: teks yang ditandai halaman web atau dokumen dengan bahasanya sendiri, dan seluruh desktop selama bahasanya adalah salah satu dari ketiga bahasa ini.

Untuk terminal yang menampilkan bahasa Tionghoa, gunakan Maple Mono CN. Font ini menggambar karakter Han sendiri, masing-masing tepat selebar dua sel, dengan gaya yang sama seperti huruf Latin dan ikonnya. Omarchy yang dipasang dalam bahasa Tionghoa Sederhana dimulai dengan font ini, dan mengganti bahasa di kemudian hari tidak mengubah font tersebut.

Maple Mono CN selalu menggambar karakter Han dalam bentuk Tiongkok daratan. Jadi di mana pun font ini menjadi font monospace Anda, teks Han monospace akan terlihat menurut caranya, dan baik pengaturan bentuk di atas maupun tag bahasa milik halaman itu sendiri tidak mengubah hal tersebut. Keduanya hanya menjangkau font-font lain.
