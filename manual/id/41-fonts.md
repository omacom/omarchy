# Font

Omarchy menggunakan satu font monospace untuk semuanya: terminal, bar atas, dan apa pun lainnya yang memintanya. Secara bawaan, itulah JetBrainsMono Nerd Font, kecuali pada pemasangan dalam Bahasa Tionghoa Sederhana, yang dimulai dengan Maple Mono CN (lihat di bawah).

![Neovim menampilkan kode Ruby dalam JetBrainsMono Nerd Font](images/fonts-jetbrainsmono.webp)

Ubah di bawah _Tampilan > Font_ dalam menu Omarchy (`Super + Space`).

Daftarnya juga memiliki font pemrograman populer lainnya: Cascadia Mono (sebagai CaskaydiaMono), Meslo LG Mono, Fira Code, Victor Mono, Bitstream Vera Mono (sebagai BitstromWera), Iosevka, dan Maple Mono CN. Pilih satu yang belum Anda miliki, dan Omarchy mengunduhnya sebelum beralih ke font itu. Font-font itu hadir dalam versi Nerd Font masing-masing, yang menambahkan glif ikon yang diandalkan bar atas dan terminal.

## Bahasa Tionghoa, Jepang, dan Korea

Bahasa Tionghoa, Jepang, dan Korea berbagi banyak karakter tetapi menggambar beberapa di antaranya secara berbeda, sehingga karakter yang sama terlihat benar bagi satu pembaca dan asing bagi pembaca lain. Memilih salah satu dari bahasa ini di bawah _Pengaturan > Wilayah > Bahasa_, atau metode inputnya, akan mengatur bentuk yang cocok untuk Anda.

Untuk memilihnya sendiri, jalankan `omarchy font cjk` di terminal dengan salah satu dari ini:

| Argumen | Bentuk |
| --- | --- |
| `jp` | Jepang |
| `kr` | Korea |
| `sc` | Tionghoa Sederhana |
| `tc` | Tionghoa Tradisional (Taiwan) |
| `hk` | Tionghoa Tradisional (Hong Kong) |
| `default` | Pilihan sistem, yaitu bentuk Jepang |

Dua hal tetap mempertahankan bentuknya sendiri apa pun yang Anda atur: teks yang ditandai halaman web atau dokumen dengan bahasanya sendiri, dan seluruh desktop selama bahasanya adalah salah satu dari ketiga bahasa ini.

Untuk terminal yang menampilkan Bahasa Tionghoa, gunakan Maple Mono CN. Font ini menggambar karakter Han sendiri, masing-masing tepat selebar dua sel, dengan gaya yang sama seperti huruf Latin dan ikonnya. Omarchy yang dipasang dalam Bahasa Tionghoa Sederhana dimulai dengan font ini, dan mengganti bahasa nanti tidak mengubah font.

Maple Mono CN selalu menggambar karakter Han dalam bentuk Tiongkok daratan. Jadi di mana pun font ini menjadi font monospace Anda, teks Han monospace terlihat dengan caranya, dan baik pengaturan bentuk di atas maupun tag bahasa milik halaman itu sendiri tidak mengubahnya. Keduanya hanya memengaruhi font lain.
