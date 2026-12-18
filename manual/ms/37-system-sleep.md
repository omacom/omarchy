# Kuasa, Tidur & Hibernasi

Bab ini merangkumi cara mesin anda menjimatkan kuasa: profil kuasa yang digunakannya, penangguhan (tidur, dengan sesi anda kekal dalam memori), dan hibernasi (sesi anda disimpan ke cakera dan mesin dimatikan). Penangguhan dihidupkan secara lalai. Hibernasi hanya memerlukan satu perintah untuk disediakan. Jika mana-mana satu berkelakuan tidak elok pada perkakasan anda, anda boleh mematikannya.

### Profil kuasa

Profil kuasa menukargantikan prestasi dengan hayat bateri. Pada komputer riba, Omarchy mengingati profil anda secara berasingan untuk keadaan dipasang pada kuasa dan berjalan menggunakan bateri, dan bertukar antara kedua-duanya apabila anda memasang dan mencabut plag. Secara lalai, ini bermakna prestasi pada AC dan seimbang pada bateri.

Cara paling pantas untuk menukarnya ialah panel kuasa di bar atas (`Super + Ctrl + P`), yang menyenaraikan profil yang ditawarkan oleh mesin anda. Pada komputer riba yang disokong, ia juga menetapkan had pengecasan, dengan pengisian penuh hingga 100% untuk ketika anda dalam perjalanan.

![Panel kuasa yang menunjukkan cas bateri, kesihatan, sejarah bateri selama sehari, dan tiga profil kuasa](images/power-panel.webp)

Daripada terminal:

| Perintah | Apa yang dilakukannya |
| --- | --- |
| `omarchy powerprofiles list` | Menunjukkan profil yang ditawarkan oleh mesin anda |
| `omarchy powerprofiles set autodetect power-saver` | Menetapkan profil untuk keadaan anda berada sekarang |
| `omarchy powerprofiles set battery power-saver` | Menetapkan profil untuk sesuatu keadaan mengikut nama, tanpa mencabut apa-apa plag |

Apa sahaja yang anda pilih, itulah yang anda akan dapat semula pada kali seterusnya anda berada dalam keadaan itu.

Pada mesin dengan memori yang sangat sedikit, atau mesin yang sepatutnya memberikan segala yang ada padanya untuk satu tugas sahaja, anda boleh menjalankan Omarchy tanpa bar atas, panel, dan animasi langsung. Lihat [Kecil](50-troubleshooting.md#the-desktop-wont-start-or-the-machine-has-too-little-memory-for-it).

### Togol penangguhan

Penangguhan ada dalam menu sistem, di bawah _System_ dalam menu Omarchy atau pada `Super + Esc`. Menutup penutup komputer riba semasa menggunakan bateri juga akan menangguhkannya (lihat [monitor](34-monitors.md#extending-and-mirroring-laptop-displays) untuk mengetahui apa yang dilakukan oleh penutup apabila anda dipasang pada kuasa).

Jika penangguhan tidak berfungsi secara konsisten pada mesin anda, jalankan `omarchy toggle suspend` dalam terminal untuk menyembunyikan pilihan itu daripada menu sistem. Perintah yang sama akan memaparkannya semula.

### Togol hibernasi

Hibernasi tidak disediakan sehingga anda memintanya:

1. Pastikan anda mempunyai ruang cakera yang mencukupi. Hibernasi mencipta volum `/swap` pada pemacu but anda sebesar RAM anda, jadi pada mesin 32GB, anda akan sentiasa memerlukan 32GB+ ruang kosong untuknya.
2. Jalankan `omarchy hibernation setup` dalam terminal.
3. Cari pilihan hibernasi dalam menu sistem (_System_ atau `Super + Esc`), dan lihat sama ada ia berfungsi secara konsisten pada sistem anda.

Jika tidak, alih keluar ia semula dengan `omarchy hibernation remove`.

Hibernasi berfungsi dengan kedua-dua pemuat but (systemd-boot atau Limine), tetapi tidak semasa [Secure Boot](49-security.md#secure-boot) dihidupkan, dan ia tidak tersedia pada Mac Apple Silicon.

### Mesin NVIDIA DGX Spark dan GB10 lain

Pada mesin NVIDIA GB10, seperti DGX Spark dan ASUS Ascent GX10, penangguhan dan hibernasi dimatikan, sama seperti dalam DGX OS NVIDIA, kerana tidur belum terbukti berfungsi pada perkakasan itu lagi. Togol penangguhan dan penyediaan hibernasi tidak terpakai di sana.

Untuk menghidupkan semula tidur walau apa pun, alih keluar `/etc/systemd/sleep.conf.d/omarchy-sleep-disabled.conf` dengan `sudo rm`. Penangguhan kemudian akan kembali ke menu, dan hibernasi boleh disediakan seperti pada mesin lain. Menjalankan `sudo omarchy apply hardware --install-user "$USER"` akan meletakkan fail itu kembali.
