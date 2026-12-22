# Latar Belakang

Setiap tema dikirim dengan set latar belakangnya sendiri. Tekan `Super + Ctrl + W` untuk memilih di antara latar belakang untuk tema kamu saat ini. Tema yang tidak punya latar belakang sendiri akan mendapatkan satu yang digambar dari warnanya: logo Omarchy dalam warna aksen tema di atas warna latar belakangnya.

## Menambahkan latar belakang sendiri

Latar belakang tambahan disimpan per tema, jadi latar belakang yang kamu tambahkan hanya muncul dengan tema tempat kamu menambahkannya. Untuk menambahkan satu:

1. Buka _Install > Style > Background_ di menu Omarchy (`Super + Space`). Itu akan membuka folder tempat latar belakang untuk tema kamu saat ini disimpan.
2. Tekan `Super + Shift + F` untuk membuka file manager lain, temukan latar belakang kamu, dan salin ke folder itu.
3. Tekan `Super + Ctrl + W`, dan latar belakang itu sudah termasuk dalam pilihan.

Menambahkan latar belakang sendiri ke tema yang sebelumnya tidak punya akan menggantikan latar belakang logo yang digambar.

Kamu bisa menemukan koleksi besar latar belakang keren yang dikurasi di [dharmx/walls](https://github.com/dharmx/walls).

## Latar belakang video

Latar belakang bisa berupa video juga selain gambar diam. Letakkan file `mp4`, `m4v`, `mov`, `webm`, `mkv`, atau `avi` di folder yang sama dan file itu akan muncul di samping gambar-gambarnya.

Video diputar oleh mesin wallpaper OWE. Mesin ini mendekode video sekali untuk semua monitor, memutar suaranya lewat output audio default, dan menghentikan pemutaran kapan pun tidak ada yang bisa melihatnya. Wallpaper video tetap menghabiskan jauh lebih banyak daya daripada wallpaper diam.

Layar kunci menampilkan satu frame diam dari latar belakang video, sama seperti cara layar kunci menampilkan satu frame diam dari GIF animasi.

## Intro dan loop

Sebuah tema bisa memberikan latar belakang diam dua jenis video pendamping. Keduanya tidak muncul di pemilih latar belakang.

| | Intro | Loop |
| --- | --- | --- |
| Apa itu | Video pendek yang diputar sekali, lalu kembali ke gambar diam | Versi tenang dari gambar yang sama yang terus bergerak, ditampilkan menggantikan gambar diam |
| File untuk `backgrounds/road.webp` | `backgrounds/intros/road.mp4` | `backgrounds/loops/road.mp4` |
| Kapan diputar | Saat boot, saat beralih ke tema dengan latar belakang itu terpilih, dan saat memilih latar belakang itu. Tidak saat menyegarkan tema. | Sepanjang waktu, setelah intro jika ada. Saat pakai baterai, gambar diam yang ditampilkan, dan loop kembali begitu kamu mencolokkan daya. |

Memilih _Appearance > Animations Off_ mematikan intro dan loop sekaligus, dan Omarchy melakukan ini secara default di mesin virtual. Untuk mematikan intro saja, jalankan `omarchy theme bg intro toggle`.
