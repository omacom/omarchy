# Datang dari Mac atau Windows

Jika Anda sudah bertahun-tahun memakai macOS atau Windows, jari-jari Anda tahu seratus hal yang otak Anda sudah lupa pernah dipelajari. Bab ini adalah lapisan penerjemahnya: ke mana insting-insting itu pergi di Omarchy. Fitur-fiturnya sendiri dibahas secara mendalam di tempat lain. Ini hanya petanya.

### Super adalah pusat dari segalanya

Semua memori otot yang telah Anda bangun di sekitar Cmd atau tombol Windows berpindah ke satu tombol: Super. Itu adalah tombol Windows di keyboard PC, dan tombol itu adalah jangkar untuk hampir semua hotkey di Omarchy.

Refleks Spotlight atau Raycast atau menu Start Anda menjadi `Super + Space`. Itu membuka menu Omarchy, yang meluncurkan aplikasi, mengubah pengaturan, menginstal perangkat lunak, menangkap layar, dan hampir semua hal lainnya. Mulailah mengetik untuk memfilter. `Super + Alt + Space` menampilkan setiap aplikasi dalam satu kisi, seperti yang dilakukan Launchpad. Lihat [jendela & workspace](08-navigation.md).

### Tidak ada ikon desktop, dan dock menjauh agar tidak mengganggu

Tidak ada ikon untuk diatur di desktop. Memang ada dock, tetapi dock itu bersembunyi begitu sebuah workspace memiliki jendela, sampai Anda mendorong penunjuk ke tepi layarnya (tepi bawah kecuali Anda memindahkannya). Lihat [dock](08-navigation.md#the-dock).

Aplikasi dimulai dari hotkey atau dari menu: `Super + Return` untuk terminal, `Super + Shift + Return` untuk browser, dan `Super + K` untuk daftar semua yang terpetakan.

Satu-satunya bagian UI yang tetap bertahan adalah [bilah atas](09-the-top-bar.md), yang mencakup apa yang sebelumnya dilakukan oleh bilah menu, baki sistem, dan Notification Center untuk Anda. Hampir setiap widget di dalamnya melakukan sesuatu pada klik kiri, kanan, dan tengah.

### Jendela menempatkan dirinya sendiri

Pergeseran pola pikir terbesar: Anda tidak menyeret jendela ke sana kemari atau menempelkannya ke separuh layar. Buka sebuah jendela dan jendela itu mengambil seluruh layar. Buka jendela kedua dan keduanya membagi layar. Anda tidak pernah memancing jendela keluar dari bawah jendela lain, karena jendela tidak tumpang tindih.

Ketika Anda benar-benar membutuhkan jendela mengambang, `Super + T` mengeluarkan jendela aktif dari penataan ubin (dan mengembalikannya). Tetapi beri penataan ubin kesempatan yang sungguh-sungguh terlebih dahulu. Itulah jantung dari segalanya. [Jendela & workspace](08-navigation.md) memandu Anda melewatinya.

Workspace akan terasa familier: workspace adalah Spaces di macOS atau desktop virtual di Windows, kecuali Anda akan benar-benar menggunakannya, karena `Super + 1/2/3/4` melompat langsung ke salah satunya dan `Super + Shift + 1/2/3/4` mengirim jendela aktif ke sana. Tidak ada penundaan animasi, hanya lompatan instan. Ini berarti Anda bahkan mungkin tidak membutuhkan banyak monitor, jika sebelumnya Anda terbiasa dengan itu.

### Salin dan tempel langsung berfungsi

Di Mac Anda memiliki Cmd + C di mana-mana. Di Windows Anda memiliki Ctrl + C di mana-mana, kecuali terminal, di mana itu membunuh program Anda. Omarchy memberi Anda `Super + C`, `Super + X`, dan `Super + V`, dan semuanya berfungsi di mana-mana, termasuk terminal. Tidak ada refleks terpisah yang harus dipelajari untuk shell.

Pengguna Windows: riwayat clipboard Win + V Anda hidup di `Super + Ctrl + V`, dan itu menyimpan gambar maupun teks. Lihat [clipboard](11-unified-clipboard-history.md).

### Tabel penerjemah

| Yang biasa Anda cari | Di Omarchy |
| ------------- | ---------- |
| Spotlight / Raycast / Start menu | `Super + Space`, menu Omarchy |
| AirDrop | LocalSend, melalui `Super + Ctrl + S`. Lihat [aplikasi desktop](20-guis.md#localsend) |
| Cmd + Shift + 4 / Win + Shift + S | `Super + Ctrl + Alt + C` atau `Print Screen`. Lihat [tangkapan layar & perekaman](14-screenshots-recording.md) |
| Berbagi layar dalam panggilan | Mulai dari panggilan, lalu pilih layar, jendela, atau wilayah. Lihat [berbagi layar](14-screenshots-recording.md#sharing-your-screen-in-a-call) |
| Printers & Scanners | _Print Settings_ di kisi aplikasi (`Super + Alt + Space`). Lihat [bagaimana cara menambahkan printer?](51-faq.md#how-do-i-add-a-printer) |
| Notification Center | Riwayat notifikasi di `Super + Shift + Alt + ,` |
| Time Machine (untuk sistem) | [Snapshot sistem](48-system-snapshots.md) otomatis pada setiap pembaruan |
| App Store / mengunduh installer | _Install_ di menu, atau `omarchy pkg add`. Lihat [paket lain](17-other-packages.md) |
| System Settings / Control Panel | _Setup_ di menu, yang mengedit file konfigurasi biasa. Lihat [dotfiles](44-dotfiles.md) |
| Finder / File Explorer | Files, di `Super + Shift + F`. Lihat [aplikasi desktop](20-guis.md#files) |
| Safari / Edge | Google Chrome di `Super + Shift + Return`; pilih yang lain di bawah _Setup > Defaults > Browser_. Lihat [browser](18-browsers.md) |
| Preview / Photos | Omaview untuk gambar, video dan musik, Document Viewer untuk PDF. Lihat [aplikasi desktop](20-guis.md#omaview) |
| TextEdit / Notepad | Plain, di `Super + Shift + N`; pilih yang lain di bawah _Setup > Defaults > Editor_ |

### Beberapa hal memang benar-benar berbeda

Banyak pengaturan hidup di file teks yang Anda edit, bukan panel yang Anda klik satu per satu. Itu terdengar primitif sampai Anda menyadari itu berarti setiap penyesuaian dapat dilihat, disalin ke mesin Anda berikutnya, dan dimasukkan ke dalam version control. Menu _Setup_ mengantar Anda langsung ke file yang tepat dan memulai ulang apa pun yang perlu dimulai ulang ketika Anda selesai.

Pembaruan datang melalui satu perintah, _Update > Omarchy_, yang memperbarui Omarchy itu sendiri dan setiap paket di sistem, dengan mengambil snapshot terlebih dahulu. Tidak ada updater per aplikasi yang mengganggu Anda pada waktu acak. Lihat [pembaruan](47-updates.md).

Perangkat lunak datang dari package manager, bukan dari installer yang diunduh. Lihat [paket lain](17-other-packages.md).

Dan ketika Anda menutup jendela, aplikasinya benar-benar berhenti. Tidak ada limbo macOS di mana program tetap berjalan tanpa jendela. `Super + W` (atau `Super + Q`, jika itu memori jari yang Anda bawa) berarti hilang.

### Di perangkat keras Mac

Omarchy berjalan dengan baik di Mac Intel, dan di Mac M1, M2 dan M3 dengan Omarchy for Apple Silicon. Lihat [dukungan Mac](05-mac-support.md). Dan keyboard bersikap baik kepada Anda: Omarchy tidak memetakan ulang apa pun, dan Linux memperlakukan tombol Command sebagai Super, jadi Super duduk tepat di tempat Cmd selalu berada. Jempol Anda tidak akan menyadari perpindahannya.

### Beri waktu dua minggu

Insting-insting itu berpindah lebih cepat dari yang Anda kira. Baca sekilas bab [hotkeys](10-hotkeys.md) satu kali, dan setiap kali Anda lupa sebuah binding, tekan `Super + K`. Itu menampilkan semuanya kepada Anda. Itulah satu-satunya hotkey yang benar-benar harus Anda hafal.
