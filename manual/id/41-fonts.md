# Font

Omarchy menggunakan satu font monospace untuk segalanya: terminal, bilah atas, dan apa pun lainnya yang memintanya. Secara bawaan itu adalah JetBrainsMono Nerd Font, kecuali pada instalasi dalam Simplified Chinese, yang dimulai dengan Maple Mono CN (lihat di bawah).

![Neovim menampilkan kode Ruby dalam JetBrainsMono Nerd Font](images/fonts-jetbrainsmono.webp)

Ubah di bawah _Appearance > Font_ di menu Omarchy (`Super + Space`).

Instal font pemrograman populer lainnya melalui _Install > Style > Font_: Cascadia Mono, Meslo LG Mono, Fira Code, Victor Code, Bitstream Vera Mono, Iosevka, dan Maple Mono CN semuanya hanya berjarak satu klik. Font-font tersebut hadir dalam versi Nerd Font mereka, yang menambahkan glif ikon yang diandalkan bilah atas dan terminal. Menginstal salah satunya juga mengalihkan seluruh sistem ke font tersebut, dan Anda dapat beralih kembali kapan saja di bawah _Appearance > Font_.

## Tionghoa, Jepang, dan Korea

Tionghoa, Jepang, dan Korea berbagi banyak karakter tetapi menggambar beberapa di antaranya secara berbeda, jadi karakter yang sama terlihat benar bagi satu pembaca dan asing bagi pembaca lain. Memilih salah satu bahasa ini di bawah _Setup > Region > Language_, atau metode inputnya, akan mengatur bentuk yang sesuai untuk Anda.

Untuk memilihnya sendiri, jalankan `omarchy font cjk` di terminal dengan salah satu dari ini:

| Argument | Forms |
| --- | --- |
| `jp` | Jepang |
| `kr` | Korea |
| `sc` | Tionghoa Sederhana |
| `tc` | Tionghoa Tradisional (Taiwan) |
| `hk` | Tionghoa Tradisional (Hong Kong) |
| `default` | Pilihan sistem, yaitu bentuk Jepang |

Dua hal tetap mempertahankan bentuknya sendiri apa pun yang Anda atur: teks yang ditandai halaman web atau dokumen dengan bahasanya sendiri, dan seluruh desktop selama bahasanya adalah salah satu dari ketiga bahasa ini.

Untuk terminal yang menampilkan bahasa Tionghoa, gunakan Maple Mono CN. Font ini menggambar karakter Han sendiri, masing-masing tepat selebar dua sel, dengan gaya yang sama seperti huruf Latin dan ikonnya. Omarchy yang diinstal dalam Tionghoa Sederhana dimulai dengan font ini, dan mengganti bahasa nanti tidak mengubah font.

Maple Mono CN selalu menggambar karakter Han dalam bentuk Tiongkok daratan. Jadi di mana pun font ini menjadi font monospace Anda, teks Han monospace akan terlihat dengan caranya, dan baik pengaturan bentuk di atas maupun tag bahasa milik halaman itu sendiri tidak mengubahnya. Itu hanya menjangkau font-font lainnya.
