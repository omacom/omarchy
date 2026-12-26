# Latar Belakang

Setiap tema dilengkapi dengan kumpulan latar belakangnya sendiri. Tekan `Super + Ctrl + W` untuk memilih di antara latar belakang untuk tema Anda saat ini. Tema yang tidak memiliki latar belakang sendiri akan mendapatkan satu latar yang digambar dari warnanya: logo Omarchy dalam warna aksen tema tersebut di atas warna latar belakangnya.

## Menambahkan latar belakang Anda sendiri

Latar belakang tambahan disimpan per tema, jadi latar yang Anda tambahkan hanya akan muncul bersama tema tempat Anda menambahkannya. Untuk menambahkan satu:

1. Buka _Appearance > Background > Install_ di menu Omarchy (`Super + Space`). Langkah ini akan membuka folder tempat latar belakang untuk tema Anda saat ini disimpan.
2. Tekan `Super + Shift + F` untuk membuka pengelola berkas lain, temukan latar belakang Anda, lalu salin ke folder tersebut.
3. Tekan `Super + Ctrl + W`, dan latar tersebut akan disertakan dalam pilihan.

Menambahkan latar Anda sendiri ke tema yang sebelumnya tidak memilikinya akan menggantikan latar logo yang digambar.

Anda dapat menemukan koleksi besar latar belakang pilihan yang keren di [dharmx/walls](https://github.com/dharmx/walls).

## Latar belakang video

Latar belakang dapat berupa video maupun gambar diam. Letakkan berkas `mp4`, `m4v`, `mov`, `webm`, `mkv`, atau `avi` di folder yang sama dan berkas tersebut akan muncul di samping gambar-gambar.

Video diputar oleh mesin wallpaper OWE. Mesin ini mendekode video satu kali untuk semua monitor, memutar suaranya melalui output audio default, dan menghentikan pemutaran setiap kali tidak ada yang dapat melihatnya. Wallpaper video tetap menghabiskan daya jauh lebih besar daripada wallpaper diam.

Layar kunci menampilkan bingkai diam dari latar belakang video, sama seperti layar kunci menampilkan bingkai diam dari GIF animasi.

## Intro dan loop

Sebuah tema dapat memberikan dua jenis video pendamping untuk latar belakang diam. Keduanya tidak muncul di pemilih latar belakang.

| | Intro | Loop |
| --- | --- | --- |
| Apa itu | Video pendek yang diputar satu kali, lalu kembali ke gambar diam | Versi tenang dari gambar yang sama yang terus bergerak, ditampilkan menggantikan gambar diam |
| Berkas untuk `backgrounds/road.webp` | `backgrounds/intros/road.mp4` | `backgrounds/loops/road.mp4` |
| Kapan diputar | Saat boot, saat beralih ke tema dengan latar belakang tersebut terpilih, dan saat memilih latar belakang tersebut. Tidak saat menyegarkan tema. | Sepanjang waktu, setelah intro jika ada. Saat menggunakan baterai, gambar diam yang ditampilkan, dan loop kembali muncul setelah Anda mencolokkan daya. |

Memilih _Appearance > Animations Off_ akan mematikan intro dan loop, dan Omarchy melakukan ini secara default di mesin virtual. Untuk mematikan intro saja, jalankan `omarchy theme bg intro toggle`.
