# Kuasa, Tidur & Hibernasi

Bab ini menerangkan cara mesin anda menjimatkan kuasa: profil kuasa yang digunakannya, gantung (tidur, dengan sesi anda kekal dalam memori), dan hibernasi (sesi anda disimpan ke cakera dan mesin dimatikan). Gantung dihidupkan secara lalai. Hibernasi hanya memerlukan satu perintah untuk disediakan. Jika mana-mana satu berkelakuan tidak betul pada perkakasan anda, anda boleh mematikannya.

### Profil kuasa

Profil kuasa menukar prestasi dengan hayat bateri. Pada komputer riba, Omarchy mengingati profil anda secara berasingan untuk keadaan dipasang pada kuasa dan berjalan menggunakan bateri, dan bertukar antara kedua-duanya apabila anda memasang dan mencabut palam. Secara lalai, ini bermakna prestasi pada AC dan seimbang pada bateri.

Cara terpantas untuk menukarnya ialah panel kuasa di bar atas (`Super + Ctrl + P`), yang menyenaraikan profil yang ditawarkan oleh mesin anda. Jika komputer riba anda mempunyai kekunci prestasi, kekunci itu akan menukar profil secara bergilir. Pada komputer riba yang disokong, panel ini juga menetapkan had cas, dengan pengecasan penuh hingga 100% untuk kegunaan semasa anda dalam perjalanan.

![Panel kuasa yang menunjukkan cas bateri, kesihatan, sejarah bateri selama sehari, dan tiga profil kuasa](images/power-panel.webp)

Dari terminal:

| Perintah | Fungsinya |
| --- | --- |
| `omarchy powerprofiles list` | Menunjukkan profil yang ditawarkan oleh mesin anda |
| `omarchy powerprofiles set autodetect power-saver` | Menetapkan profil untuk keadaan anda berada sekarang |
| `omarchy powerprofiles set battery power-saver` | Menetapkan profil untuk sesuatu keadaan mengikut nama, tanpa mencabut apa-apa palam |

Apa sahaja yang anda pilih ialah apa yang anda akan dapat semula pada kali seterusnya anda berada dalam keadaan itu.

Pada mesin dengan memori yang sangat sedikit, atau mesin yang sepatutnya memberikan segala yang ada padanya kepada satu tugas sahaja, anda boleh menjalankan Omarchy tanpa bar atas, panel, dan animasi langsung. Lihat [Tiny](50-troubleshooting.md#the-desktop-wont-start-or-the-machine-has-too-little-memory-for-it).

### Togol gantung

Gantung terdapat dalam menu sistem, di bawah _System_ dalam menu Omarchy atau pada `Super + Esc`. Menutup penutup komputer riba semasa menggunakan bateri juga akan menggantungnya (lihat [monitors](34-monitors.md#extending-and-mirroring-laptop-displays) untuk tindakan penutup apabila anda dipasang pada kuasa).

Jika gantung tidak berfungsi secara konsisten pada mesin anda, jalankan `omarchy toggle suspend` dalam terminal untuk menyembunyikan pilihan itu daripada menu sistem. Perintah yang sama akan memaparkannya semula.

### Togol hibernasi

Hibernasi tidak disediakan sehingga anda memintanya:

1. Pastikan anda mempunyai ruang cakera. Hibernasi mencipta volum `/swap` pada pemacu but anda sebesar RAM anda, jadi pada mesin 32GB, anda akan sentiasa memerlukan 32GB+ ruang kosong untuknya.
2. Jalankan `omarchy hibernation setup` dalam terminal.
3. Cari pilihan hibernate dalam menu sistem (_System_ atau `Super + Esc`), dan lihat sama ada pilihan itu berfungsi secara konsisten pada sistem anda.

Jika tidak, alih keluar semula dengan `omarchy hibernation remove`.

Hibernasi berfungsi dengan mana-mana pemuat but (systemd-boot atau Limine), tetapi tidak semasa [Secure Boot](49-security.md#secure-boot) dihidupkan, dan tidak tersedia pada Mac Apple Silicon.

### NVIDIA DGX Spark dan mesin GB10 lain

Pada mesin NVIDIA GB10, seperti DGX Spark dan ASUS Ascent GX10, gantung dan hibernasi dimatikan, sama seperti dalam DGX OS keluaran NVIDIA, kerana tidur belum terbukti berfungsi pada perkakasan itu lagi. Togol gantung dan persediaan hibernasi tidak terpakai di situ.

Untuk menghidupkan semula tidur walau apa pun, alih keluar `/etc/systemd/sleep.conf.d/omarchy-sleep-disabled.conf` dengan `sudo rm`. Gantung kemudian akan kembali ke menu, dan hibernasi boleh disediakan seperti pada mesin lain. Menjalankan `sudo omarchy apply hardware --install-user "$USER"` akan meletakkan fail itu semula.
