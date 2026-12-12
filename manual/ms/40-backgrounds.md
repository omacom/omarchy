# Latar Belakang

Setiap tema disertakan dengan set latar belakangnya sendiri. Tekan `Super + Ctrl + W` untuk memilih antara latar belakang bagi tema semasa anda. Tema yang tidak mempunyai latar belakang sendiri akan mendapat satu latar belakang yang dilukis daripada warnanya: logo Omarchy dalam warna aksen tema itu pada warna latar belakangnya.

## Menambah latar belakang anda sendiri

Latar belakang tambahan disimpan mengikut tema, jadi latar belakang yang anda tambah hanya muncul dengan tema yang anda tambahkannya. Untuk menambah satu:

1. Pergi ke _Install > Style > Background_ dalam menu Omarchy (`Super + Space`). Itu akan membuka folder tempat latar belakang bagi tema semasa anda disimpan.
2. Tekan `Super + Shift + F` untuk membuka pengurus fail lain, cari latar belakang anda, dan salinnya ke folder itu.
3. Tekan `Super + Ctrl + W`, dan latar belakang itu kini termasuk dalam pilihan.

Menambah latar belakang anda sendiri pada tema yang sebelum ini tiada latar belakang akan menggantikan latar belakang logo yang dilukis itu.

Anda boleh menemui koleksi besar latar belakang terpilih yang menarik di [dharmx/walls](https://github.com/dharmx/walls).

## Latar belakang video

Latar belakang boleh berupa video dan juga imej pegun. Letakkan fail `mp4`, `m4v`, `mov`, `webm`, `mkv`, atau `avi` dalam folder yang sama dan ia akan muncul bersama-sama imej.

Video dimainkan oleh enjin kertas dinding OWE. Ia menyahkod video sekali untuk semua monitor, memainkan bunyinya melalui output audio lalai, dan menghentikan main balik apabila tiada apa-apa yang dapat melihatnya. Kertas dinding video masih menggunakan kuasa yang jauh lebih banyak berbanding kertas dinding pegun.

Skrin kunci memaparkan satu bingkai pegun daripada latar belakang video, sama seperti ia memaparkan satu bingkai pegun daripada GIF beranimasi.

## Intro dan gelung

Sebuah tema boleh memberikan latar belakang pegun dua jenis video pendamping. Kedua-duanya tidak muncul dalam pemilih latar belakang.

| | Intro | Gelung |
| --- | --- | --- |
| Apakah itu | Video pendek yang dimainkan sekali, kemudian kembali kepada imej pegun | Versi gambar yang sama yang lebih tenang dan terus bergerak, dipaparkan menggantikan imej pegun |
| Fail untuk `backgrounds/road.webp` | `backgrounds/intros/road.mp4` | `backgrounds/loops/road.mp4` |
| Bila ia dimainkan | Semasa but, apabila bertukar kepada tema dengan latar belakang itu dipilih, dan apabila memilih latar belakang itu. Bukan apabila menyegarkan tema. | Sepanjang masa, selepas intro jika ada. Ketika menggunakan bateri, imej pegun dipaparkan sebaliknya, dan gelung kembali sebaik sahaja anda menyambungkan kuasa. |

Memilih _Appearance > Animations Off_ mematikan kedua-dua intro dan gelung, dan Omarchy melakukan ini secara lalai dalam mesin maya. Untuk mematikan intro sahaja, jalankan `omarchy theme bg intro toggle`.
