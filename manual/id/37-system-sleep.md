# Daya, Tidur & Hibernasi

Bab ini membahas cara mesin Anda menghemat daya: profil daya yang dijalankannya, suspend (tidur, dengan sesi Anda tetap berada di memori), dan hibernasi (sesi Anda disimpan ke disk dan mesin dimatikan). Suspend aktif secara default. Hibernasi hanya butuh satu perintah untuk disiapkan. Jika salah satunya bermasalah di perangkat keras Anda, Anda bisa mematikannya.

### Profil daya

Profil daya menukar performa dengan daya tahan baterai. Di laptop, Omarchy mengingat profil Anda secara terpisah untuk saat terhubung ke listrik dan saat berjalan dengan baterai, dan beralih di antara keduanya saat Anda mencolokkan dan mencabutnya. Secara bawaan, itu berarti performance saat AC dan balanced saat baterai.

Cara tercepat untuk mengubahnya adalah panel daya di bar atas (`Super + Ctrl + P`), yang mencantumkan profil yang ditawarkan mesin Anda. Di laptop yang didukung, panel ini juga mengatur batas pengisian daya, dengan pengisian penuh hingga 100% untuk saat Anda bepergian.

![Panel daya yang menampilkan daya baterai, kesehatan, riwayat baterai selama sehari, dan tiga profil daya](images/power-panel.webp)

Dari terminal:

| Perintah | Fungsi |
| --- | --- |
| `omarchy powerprofiles list` | Menampilkan profil yang ditawarkan mesin Anda |
| `omarchy powerprofiles set autodetect power-saver` | Mengatur profil untuk keadaan Anda saat ini |
| `omarchy powerprofiles set battery power-saver` | Mengatur profil untuk suatu keadaan berdasarkan namanya, tanpa mencabut apa pun |

Apa pun yang Anda pilih adalah yang akan Anda dapatkan kembali saat berikutnya Anda berada dalam keadaan itu.

Di mesin dengan memori yang sangat sedikit, atau mesin yang harus memberikan semua yang dimilikinya untuk satu pekerjaan saja, Anda dapat menjalankan Omarchy tanpa bar atas, panel, dan animasi sama sekali. Lihat [Tiny](50-troubleshooting.md#the-desktop-wont-start-or-the-machine-has-too-little-memory-for-it).

### Aktif/nonaktifkan suspend

Suspend ada di menu sistem, di bawah _System_ di menu Omarchy atau pada `Super + Esc`. Menutup penutup laptop saat menggunakan baterai juga melakukan suspend (lihat [monitor](34-monitors.md#extending-and-mirroring-laptop-displays) untuk apa yang dilakukan penutup saat Anda terhubung ke listrik).

Jika suspend tidak bekerja secara konsisten di mesin Anda, jalankan `omarchy toggle suspend` di terminal untuk menyembunyikan opsi tersebut dari menu sistem. Perintah yang sama akan memunculkannya kembali.

### Aktif/nonaktifkan hibernasi

Hibernasi belum disiapkan sampai Anda memintanya:

1. Pastikan Anda memiliki ruang disk. Hibernasi membuat volume `/swap` di drive boot Anda sebesar RAM Anda, jadi di mesin 32GB, Anda akan selalu membutuhkan ruang kosong 32GB+ untuk itu.
2. Jalankan `omarchy hibernation setup` di terminal.
3. Cari opsi hibernate di menu sistem (_System_ atau `Super + Esc`), dan lihat apakah opsi itu bekerja secara konsisten di sistem Anda.

Jika tidak, hapus lagi dengan `omarchy hibernation remove`.

Hibernasi bekerja dengan kedua bootloader (systemd-boot atau Limine), tetapi tidak saat [Secure Boot](49-security.md#secure-boot) aktif, dan tidak tersedia di Mac Apple Silicon.

### NVIDIA DGX Spark dan mesin GB10 lainnya

Di mesin NVIDIA GB10, seperti DGX Spark dan ASUS Ascent GX10, suspend dan hibernasi dimatikan, seperti di DGX OS dari NVIDIA, karena tidur belum terbukti bekerja di perangkat keras tersebut. Toggle suspend dan penyiapan hibernasi tidak berlaku di sana.

Untuk mengaktifkan kembali tidur, hapus `/etc/systemd/sleep.conf.d/omarchy-sleep-disabled.conf` dengan `sudo rm`. Suspend kemudian kembali ke menu, dan hibernasi dapat disiapkan seperti di mesin lain. Menjalankan `sudo omarchy apply hardware --install-user "$USER"` akan mengembalikan file tersebut.
