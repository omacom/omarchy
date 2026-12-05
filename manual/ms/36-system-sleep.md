# Tidur sistem

Omarchy mendayakan suspend secara lalai, dan hibernasi sebaik sahaja ia disediakan, tetapi jika anda menghadapi masalah dengan mana-mana satu daripadanya pada mesin anda, anda boleh mematikannya.

Pada mesin NVIDIA GB10, seperti DGX Spark dan ASUS Ascent GX10, suspend dan hibernasi dimatikan, sama seperti dalam DGX OS NVIDIA, kerana tidur belum terbukti berfungsi pada perkakasan itu lagi. Togol suspend dan persediaan hibernasi tidak terpakai di sana. Untuk menghidupkan semula tidur, alih keluar `/etc/systemd/sleep.conf.d/omarchy-sleep-disabled.conf` dengan `sudo rm`; Suspend kemudian kembali ke menu, dan hibernasi boleh disediakan seperti pada mesin lain. Menjalankan `sudo omarchy apply hardware --install-user "$USER"` meletakkan fail itu kembali.

### Profil kuasa

Pada komputer riba, Omarchy mengingati profil kuasa anda secara berasingan untuk keadaan dipasang pada kuasa dan berjalan menggunakan bateri, dan bertukar antara kedua-duanya apabila anda memasang dan mencabut plag. Secara lalai, itu bermakna prestasi pada AC dan seimbang pada bateri.

Cara terpantas untuk menukarnya ialah panel kuasa di bar atas (`Super + Ctrl + P`), yang menyenaraikan profil yang ditawarkan oleh mesin anda. Pada komputer riba yang disokong, ia juga menetapkan had pengecasan, dengan pengecasan penuh kepada 100% untuk apabila anda dalam perjalanan.

Anda boleh melihat apa yang ditawarkan oleh mesin anda dengan `omarchy powerprofiles list`, dan tetapkan profil yang anda mahu untuk keadaan anda sekarang dengan `omarchy powerprofiles set autodetect power-saver`. Untuk menetapkan keadaan yang satu lagi tanpa mencabut apa-apa, namakannya secara terus: `omarchy powerprofiles set battery power-saver`. Apa sahaja yang anda pilih ialah apa yang anda akan dapat semula pada kali seterusnya anda berada dalam keadaan itu.

### Togol suspend

Anda menogol suspend dengan menjalankan `omarchy toggle suspend` dari terminal. Itu hanya menunjukkan/menyembunyikan pilihan di bawah _System_ (atau `Super + Esc`), dan kemudian anda boleh melihat sama ada ia berfungsi secara konsisten pada sistem anda. Jika tidak, anda boleh menyembunyikannya semula dengan arahan yang sama.

### Togol hibernasi

Anda menyediakan hibernasi dengan menjalankan `omarchy hibernation setup` dari terminal (ia tidak tersedia pada Mac Apple Silicon). Hibernasi mencipta subvolum /swap pada pemacu but anda sebesar peruntukan RAM fizikal anda, jadi pastikan anda mempunyai banyak ruang kosong yang mencukupi. Pada mesin 32GB, anda akan sentiasa memerlukan 32GB+ kosong untuk volum ini. Hibernasi berfungsi dengan kedua-dua systemd-boot dan Limine, tetapi tidak semasa [Secure Boot](48-security.md#secure-boot) dihidupkan.

Apabila telah disediakan, anda akan melihat pilihan hibernate di bawah _System_ (atau `Super + Esc`), dan kemudian anda boleh melihat sama ada ia berfungsi secara konsisten pada sistem anda. Jika tidak, anda boleh mengalih keluarnya semula dengan menjalankan `omarchy hibernation remove`.
