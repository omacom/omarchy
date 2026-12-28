# Latar Belakang

Setiap tema disertakan dengan set latar belakangnya sendiri. Tekan `Super + Ctrl + W` untuk memilih antara latar belakang bagi tema semasa anda. Tema yang tiada latar belakangnya sendiri akan mendapat satu latar yang dilukis daripada warnanya: logo Omarchy dalam warna aksen tema itu pada warna latar belakangnya.

## Menambah latar anda sendiri

Latar belakang tambahan disimpan mengikut tema, jadi latar yang anda tambah hanya muncul dengan tema yang anda tambahkannya. Untuk menambah satu:

1. Pergi ke _Appearance > Background > Install_ dalam menu Omarchy (`Super + Space`). Itu akan membuka folder tempat latar belakang bagi tema semasa anda disimpan.
2. Tekan `Super + Shift + F` untuk memulakan pengurus fail lain, cari latar belakang anda, dan salinnya ke sana.
3. Tekan `Super + Ctrl + W`, dan latar itu akan disertakan dalam pilihan.

Menambah latar anda sendiri pada tema yang asalnya tiada latar akan menggantikan latar logo yang dilukis itu.

Anda boleh menemui koleksi besar latar belakang terpilih yang menarik di [dharmx/walls](https://github.com/dharmx/walls).

## Latar belakang video

Latar belakang boleh berupa video dan juga imej pegun. Letakkan fail `mp4`, `m4v`, `mov`, `webm`, `mkv`, atau `avi` dalam folder yang sama dan ia akan muncul di samping imej-imej.

Video dimainkan oleh enjin kertas dinding OWE. Ia menyahkod video sekali untuk semua monitor, memainkan bunyinya melalui output audio lalai, dan menghentikan main semula apabila tiada apa-apa yang dapat melihatnya. Kertas dinding video masih menggunakan jauh lebih banyak kuasa berbanding kertas dinding pegun.

Skrin kunci menunjukkan satu bingkai pegun daripada latar belakang video, dengan cara yang sama ia menunjukkan satu bingkai pegun daripada GIF beranimasi.

## Intro dan gelung

Sesebuah tema boleh memberikan latar belakang pegun dua jenis video pendamping. Kedua-duanya tidak muncul dalam pemilih latar belakang.

| | Intro | Gelung |
| --- | --- | --- |
| Apakah ia | Video pendek yang dimainkan sekali, kemudian kembali kepada imej pegun | Versi senyap bagi gambar yang sama yang terus bergerak, dipaparkan menggantikan imej pegun |
| Fail untuk `backgrounds/road.webp` | `backgrounds/intros/road.mp4` | `backgrounds/loops/road.mp4` |
| Bila ia dimainkan | Semasa but, semasa bertukar kepada tema dengan latar belakang itu dipilih, dan semasa memilih latar belakang itu. Bukan semasa menyegar semula tema. | Sepanjang masa, selepas intro jika ada. Apabila menggunakan bateri, imej pegun dipaparkan sebaliknya, dan gelung kembali sebaik sahaja anda memasang palam. |

Memilih _Appearance > Animations Off_ akan mematikan kedua-dua intro dan gelung, dan Omarchy melakukan ini secara lalai dalam mesin maya. Untuk mematikan intro sahaja, jalankan `omarchy theme bg intro toggle`.
