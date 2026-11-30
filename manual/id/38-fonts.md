# Font

Omarchy menggunakan JetBrainsMono Nerd Font sebagai font terminal sekaligus font sistem secara default, kecuali pada instalasi untuk Tiongkok daratan (wilayah `cn`), yang dimulai dengan Maple Mono CN (lihat di bawah).

 ![fonts-jetbrainsmono](images/fonts-jetbrainsmono.webp)

Anda dapat mengubahnya melalui menu _Tampilan > Font_ di menu Omarchy (`Super + Space`). Itu mengatur font monospace di mana-mana: terminal, bar, dan apa pun lainnya yang memintanya.

Anda dapat menginstal font pemrograman populer lainnya melalui _Instal > Gaya > Font_ di menu Omarchy: Cascadia Mono, Meslo LG Mono, Fira Code, Victor Code, Bitstream Vera Mono, Iosevka, dan Maple Mono CN semuanya hanya berjarak satu klik, dalam versi Nerd Font mereka sehingga glif di bar dan terminal tetap berfungsi. Menginstal salah satunya juga mengalihkan seluruh sistem ke font tersebut, dan Anda dapat beralih kembali kapan saja di bawah _Tampilan > Font_.

## Tionghoa, Jepang, dan Korea

Bahasa Tionghoa, Jepang, dan Korea berbagi banyak karakter tetapi menggambar sebagian di antaranya secara berbeda, sehingga karakter yang sama terlihat benar bagi satu pembaca dan asing bagi pembaca lain. Memilih salah satu bahasa ini di bawah _Pengaturan > Wilayah > Bahasa_, atau metode inputnya, mengatur bentuk yang sesuai. Untuk memilihnya sendiri, jalankan `omarchy font cjk jp`, `kr`, `sc`, `tc` (Taiwan), atau `hk` (Hong Kong) di terminal; `omarchy font cjk default` kembali ke pilihan sistem, yaitu bentuk Jepang. Teks yang ditandai halaman web atau dokumen dengan bahasanya sendiri, dan seluruh desktop selama berada dalam salah satu bahasa ini, mempertahankan bentuk bahasa tersebut.

Untuk terminal yang menampilkan bahasa Tionghoa, Maple Mono CN menggambar karakter Han sendiri, masing-masing tepat selebar dua sel, dengan gaya yang sama seperti huruf Latin dan ikonnya. Instalasi untuk Tiongkok daratan dimulai dengan font ini. Karena font ini menggambar Han sendiri, dalam bentuk Tiongkok daratan, pengaturan bentuk di atas dan bahasa yang ditandai halaman atau dokumen pada teksnya hanya menjangkau font fallback: di mana pun Maple Mono adalah font monospace, Han dalam teks monospace digambar dengan caranya.
