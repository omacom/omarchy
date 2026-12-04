# Tidur sistem

Omarchy mengaktifkan suspend secara bawaan, dan hibernasi setelah diatur, tetapi jika Anda mengalami masalah dengan salah satunya di mesin Anda, Anda dapat menonaktifkannya.

Pada mesin NVIDIA GB10, seperti DGX Spark dan ASUS Ascent GX10, suspend dan hibernasi dimatikan, sama seperti di DGX OS dari NVIDIA, karena tidur belum terbukti berfungsi pada perangkat keras tersebut. Pengalih suspend dan pengaturan hibernasi tidak berlaku di sana. Untuk mengaktifkan kembali tidur, hapus `/etc/systemd/sleep.conf.d/omarchy-sleep-disabled.conf` dengan `sudo rm`; Suspend kemudian kembali ke menu, dan hibernasi dapat diatur seperti pada mesin lain. Menjalankan `sudo omarchy apply hardware --install-user "$USER"` akan mengembalikan file tersebut.

### Profil daya

Pada laptop, Omarchy mengingat profil daya Anda secara terpisah untuk kondisi tercolok dan berjalan dengan baterai, serta beralih di antara keduanya saat Anda mencolokkan dan mencabut. Secara bawaan itu berarti performa saat AC dan seimbang saat baterai.

Cara tercepat untuk mengubahnya adalah panel daya di bilah atas (`Super + Ctrl + P`), yang mencantumkan profil yang ditawarkan mesin Anda. Pada laptop yang didukung, panel ini juga mengatur batas pengisian daya, dengan pengisian tambahan hingga 100% untuk saat Anda bepergian.

Anda dapat melihat apa yang ditawarkan mesin Anda dengan `omarchy powerprofiles list`, dan mengatur yang Anda inginkan untuk status Anda saat ini dengan `omarchy powerprofiles set autodetect power-saver`. Untuk mengatur status lainnya tanpa mencabut apa pun, sebutkan langsung: `omarchy powerprofiles set battery power-saver`. Apa pun yang Anda pilih adalah yang akan Anda dapatkan kembali saat berikutnya Anda berada dalam status tersebut.

### Alihkan suspend

Anda mengalihkan suspend dengan menjalankan `omarchy toggle suspend` dari terminal. Itu hanya menampilkan/menyembunyikan opsi di bawah _System_ (atau `Super + Esc`), lalu Anda dapat melihat apakah itu berfungsi secara konsisten di sistem Anda. Jika tidak, Anda dapat menyembunyikannya lagi dengan perintah yang sama.

### Alihkan hibernasi

Anda mengatur hibernasi dengan menjalankan `omarchy hibernation setup` dari terminal (tidak tersedia di Mac Apple Silicon). Hibernasi membuat subvolume /swap di drive boot Anda sebesar alokasi RAM fisik Anda, jadi pastikan Anda memiliki banyak ruang luang. Pada mesin 32GB, Anda akan selalu membutuhkan ruang kosong 32GB+ untuk volume ini. Hibernasi berfungsi dengan systemd-boot dan Limine, tetapi tidak saat [Secure Boot](48-security.md#secure-boot) aktif.

Setelah diatur, Anda akan melihat opsi hibernasi di bawah _System_ (atau `Super + Esc`), lalu Anda dapat melihat apakah itu berfungsi secara konsisten di sistem Anda. Jika tidak, Anda dapat menghapusnya lagi dengan menjalankan `omarchy hibernation remove`.
