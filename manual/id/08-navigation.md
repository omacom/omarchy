# Jendela & Ruang Kerja

Omarchy adalah desktop tiling: jendela menata dirinya sendiri untuk memenuhi layar alih-alih tumpang tindih, dan Anda berpindah di antara jendela, dan di antara ruang kerja (desktop virtual), dari keyboard. Semuanya di Omarchy terjadi lewat keyboard. _SEMUANYA!_

Saat sistem pertama kali menyala, Anda mendapatkan ruang kerja kosong dengan bilah atas dan dock, dan Anda bisa mengeklik aplikasi di dock atau logo Omarchy di bilah atas. Tapi cara cepatnya adalah menekan `Super + Space` untuk membuka menu Omarchy, dan dari sini Anda bisa melakukan hampir segala hal.

![Ruang kerja kosong dengan bilah atas di atas dan dock aplikasi yang disematkan di bawah](images/navigation-dock.webp)

Tapi menu Omarchy bahkan tidak dimaksudkan sebagai cara utama untuk mengoperasikan sistem sebagian besar waktu. Anda bisa lebih cepat dari itu! Semua aplikasi terpenting terikat langsung ke tombol pintas tersendiri. Anda memulai terminal dengan `Super + Return` dan browser dengan `Super + Shift + Return`. Coba lakukan satu setelah yang lain, dan Anda akan melihat keajaiban tiling Hyprland bekerja:

![Browser dan terminal yang ditata bersebelahan](images/navigation-browser-terminal.webp)

Lalu Anda bisa menekan `Super + J` untuk menumpuknya satu di atas yang lain alih-alih bersebelahan:

![Browser ditumpuk di atas terminal](images/navigation-stacked.webp)

Tekan `Super + J` lagi untuk mengembalikannya ke posisi bersebelahan. Lalu coba `Super + Shift + Arrow Right` saat berada di browser untuk menukar jendelanya.

Sekarang coba `Super + Shift + T` untuk memulai Activity Monitor. Itu akan muncul sebagai jendela melayang, dengan bilah judul untuk menyeretnya dan tombol untuk meminimalkan, memaksimalkan, menata, dan menutupnya. Setiap jendela melayang mendapatkannya, di mana pun ia berada. Anda bisa menatanya menggunakan tombol tatanya atau `Super + T` (dan tekan itu lagi untuk membuatnya melayang lagi, karena jendela yang ditata tidak punya bilah judul). Sekarang tekan `Super + Shift + F` untuk membuka manajer file. Anda akan punya susunan empat arah yang rapi:

![Empat jendela yang ditata: browser, terminal, activity monitor, dan manajer file](images/navigation-fourway-tiling.webp)

### Berpindah-pindah

Inilah tombol-tombol pintas yang akan Anda gunakan sepanjang hari. Daftar lengkapnya ada di [tombol pintas](10-hotkeys.md), dan `Super + K` menampilkannya di layar.

| Tombol Pintas | Fungsi |
| --- | --- |
| `Super + Arrow` | Memindahkan fokus ke jendela ke arah tersebut. Kursor berpindah ke tengahnya, dan di tepi layar, fokus berlanjut ke monitor di sisi tersebut |
| `Super + Shift + Arrow` | Menukar jendela dengan jendela ke arah tersebut |
| `Super + 2` | Pergi ke ruang kerja kedua |
| `Super + Shift + 2` | Memindahkan jendela yang terfokus ke ruang kerja kedua (`Super + Shift + 1` memindahkannya kembali) |
| `Super + Shift + Alt + 2` | Memindahkan jendela yang terfokus ke ruang kerja kedua tanpa beralih ke sana |
| `Super + W` atau `Super + Q` | Menutup jendela |
| `Ctrl + Alt + Delete` | Menutup semua jendela |
| `Super + F` | Layar penuh |
| `Super + Alt + F` | Lebar penuh, dengan tetap mempertahankan bilah atas |
| `Super + Ctrl + F` | Layar penuh di dalam jendela (bagus untuk YouTube!) |

Jika Anda menahan `Super` dan menggunakan mouse untuk mengeklik sebuah jendela, Anda akan bisa menata ulang letaknya. Jika Anda menahan `Super` dan menggunakan tombol kanan pada mouse, Anda bisa mengubah ukuran jendela dengan bebas.

### Lebih dari satu monitor

Dengan lebih dari satu monitor, setiap monitor memiliki ruang kerja 1 sampai 10 sendiri, dan bilah atas setiap monitor menampilkan ruang kerjanya sendiri dan ruang kerja yang sedang ditampilkannya.

- `Super + 2` pergi ke ruang kerja kedua dari monitor tempat Anda berada.
- `Super + Tab` berputar melalui ruang-ruang kerja pada monitor tempat Anda berada.
- `Super + Shift + Ctrl + Arrows` memindahkan jendela tempat Anda berada ke monitor ke arah tersebut, ke ruang kerja yang sedang ditampilkannya.
- `Super + Shift + Alt + Arrows` memindahkan ruang kerja tempat Anda berada ke monitor ke arah tersebut, di mana ia mengambil nomor yang sama jika nomor itu kosong.

Sebuah monitor mempertahankan ruang kerjanya saat Anda mencabutnya: ruang-ruang kerja itu bergabung dengan ruang kerja layar lain, diberi nomor setelah ruang kerja yang sudah dimilikinya, dan kembali dengan nomor lamanya saat monitor itu kembali.

### Tata letak dwindle vs scrolling

Tata letak default Omarchy disebut dwindle. Ia membuat semua jendela yang Anda buka pada satu ruang kerja selalu terlihat setiap saat, bahkan jika ia harus mengecilkannya.

![Tata letak dwindle dengan tiga jendela berbagi satu ruang kerja](images/navigation-dwindle-layout.webp)

Tapi Anda juga bisa memilih untuk mengubah sebuah ruang kerja menjadi tata letak scrolling di mana jendela-jendela berjajar bersebelahan, melampaui tepi layar yang terlihat. Atau Anda bisa membuatnya melayang, di mana jendela-jendela tumpang tindih dengan bebas dan Anda menempatkannya sendiri.

![Tata letak scrolling dengan dua jendela setinggi penuh dan pemberitahuan bahwa tata letak ruang kerja diatur ke scrolling](images/navigation-scrolling-layout.webp)

Menekan `Super + L` membuat satu ruang kerja menjadi melayang, menekannya lagi membuatnya menjadi scrolling, dan tekanan ketiga mengembalikannya ke dwindle. `Super + Alt + L` melewatinya ke arah sebaliknya.

Bilah atas menandai ruang kerja tempat Anda berada dengan tata letaknya: persegi untuk dwindle, segitiga untuk melayang, dan lingkaran untuk scrolling. Mengeklik tanda itu juga memutar tata letaknya, begitu pula tombol display pada laptop yang memilikinya.

Pilihannya berlaku per ruang kerja, dan ia melekat. Jadi Anda bisa mempertahankan ruang kerja 1 pada dwindle untuk browsing dan ruang kerja 2 pada scrolling untuk kode, dan keduanya akan kembali seperti itu setelah restart.

Jendela yang memang melayang (yang Anda keluarkan dengan `Super + T`, atau aplikasi yang selalu terbuka melayang) tetap melayang saat ruang kerjanya kembali ke tiling.

### Tata letak default

Ruang kerja baru, dan ruang kerja mana pun yang belum Anda beri tata letaknya sendiri dengan `Super + L`, menggunakan tata letak default. Pilih di bawah _Tampilan > Tata Letak Ruang Kerja_: Tiling, Melayang, atau Scrolling. `omarchy hyprland workspace layout default scrolling` mengaturnya dari terminal.

Mengubah default akan mengatur ulang setiap ruang kerja tanpa jendela ke tata letak itu, sementara ruang kerja yang memiliki jendela di dalamnya mempertahankan tata letak yang dimilikinya. Jendela yang diminimalkan ke dock tetap dihitung sebagai jendela pada ruang kerja yang ditinggalkannya.

### Ruang kerja melayang

Ruang kerja melayang bekerja seperti desktop tradisional: jendela-jendela tumpang tindih, dan Anda memindahkan serta mengubah ukurannya sendiri. Setiap jendela mendapatkan bilah judul dengan warna tema Anda, dengan tombol untuk meminimalkan, memaksimalkan, menata, dan menutup.

![Ruang kerja melayang dengan jendela-jendela yang tumpang tindih, masing-masing dengan bilah judul dan tombol minimalkan, maksimalkan, tata, dan tutup](images/navigation-floating-workspace.webp)

- Klik sebuah jendela untuk membawanya ke depan.
- Ubah ukurannya dari tepi atau sudut mana pun.
- Klik dua kali bilah judul untuk memaksimalkan jendela sambil tetap mempertahankan bilah atas tetap terlihat, dan sekali lagi untuk mendapatkan kembali ukuran lamanya.
- `Super + M` juga meminimalkan jendela yang terfokus. Jendela yang diminimalkan menunggu di dock; klik aplikasinya untuk membawanya kembali.

Chrome dan browser berbasis Chromium lainnya mendapatkan bilah judul yang sama, karena Omarchy mengaturnya untuk menggunakan bilah judul sistem. Browser yang sudah Anda alihkan kembali ke bingkainya sendiri melewatkan bilah judul dan menggunakan headernya sendiri sebagai gantinya; `Super + Alt + F` memaksimalkannya, dan `Super + M` meminimalkannya.

### Dock

Setiap ruang kerja memiliki dock, dengan aplikasi yang Anda sematkan, semua yang sedang berjalan, dan tombol aplikasi yang membuka kisi berisi setiap aplikasi. `Super + Alt + Space` dan _Aplikasi_ di menu Omarchy juga membuka kisi itu. Dock tetap tampil saat ruang kerja kosong, dan begitu ruang kerja memiliki jendela ia bersembunyi sampai penunjuk mencapai tepinya. Jendela layar penuh menyembunyikannya sama sekali.

![Dock ditampilkan di atas dua jendela yang ditata, manajer file dan Neovim](images/navigation-dock-windows.webp)

![Kisi aplikasi dengan bidang pencarian dan ikon untuk setiap aplikasi yang terinstal](images/navigation-apps-grid.webp)

| Lakukan ini | Untuk |
| --- | --- |
| Klik sebuah aplikasi | Membukanya, atau membawa jendelanya ke depan. Klik lagi untuk berputar melalui jendela-jendelanya |
| Klik tengah sebuah aplikasi | Membuka jendela baru |
| Klik kanan sebuah aplikasi | Mempertahankannya di dock, mengeluarkannya, atau menutupnya |
| Seret ikon di sepanjang dock | Memindahkannya. Menyeret aplikasi yang sedang berjalan masuk di antara aplikasi lainnya akan mempertahankannya di sana |
| Seret tombol aplikasi ke arah tepi layar yang lain | Memindahkan dock ke sana |
| Klik kanan tombol aplikasi | Mengatur _Posisi_, _Tata Letak_, _Visibilitas_, dan _Latar Belakang_ |
| Klik kanan aplikasi pada kisi, atau tekan `Delete` | Menghapus instalasinya |

Beberapa aplikasi merespons klik secara berbeda. Files hanya membawa kembali jendela dari ruang kerja tempat Anda berada dan jika tidak akan membuka yang baru. Terminal dan Agent selalu memulai jendela lain, meskipun jendela yang diminimalkan akan kembali lebih dulu. Aplikasi yang Anda pertahankan di dock tampak pudar saat tidak sedang berjalan.

Menu tombol aplikasi, _Tampilan_ di menu Omarchy, dan perintah di terminal semuanya mengubah pengaturan yang sama:

| Pengaturan | Fungsinya | Di menu Omarchy | Dari terminal |
| --- | --- | --- | --- |
| _Posisi_ | Memilih tepi layar tempat dock berada | _Tampilan > Dock > Posisi_ | `omarchy dock position left` |
| _Tata Letak_ | Mengatur [tata letak default](#the-default-layout) | _Tampilan > Tata Letak Ruang Kerja_ | `omarchy hyprland workspace layout default scrolling` |
| _Visibilitas_ | Membuat dock selalu tampil, membuat aplikasi pertama menyembunyikannya, atau membuatnya selalu tersembunyi | _Tampilan > Dock > Visibilitas_ | `omarchy dock visibility always` |
| _Latar Belakang_ | Membuat ikon selalu _Glassy_ atau _Clear_ | _Tampilan > Dock > Latar Belakang_ | `omarchy dock background glassy` |

Kecuali Anda mengatur latar belakang, ikon-ikon itu berdiri polos pada ruang kerja kosong, dan pada rak kaca yang mengaburkan apa pun di belakangnya begitu ruang kerja memiliki jendela.

Untuk mematikan dock, gunakan _Tampilan > Dock > Visibilitas > Nonaktifkan_ atau `omarchy dock visibility off`.

### Mengelompokkan jendela

Grup adalah beberapa jendela yang berbagi satu tile, seperti tab. Anda mengelompokkan jendela menggunakan `Super + G`. Begitu Anda berada dalam grup, setiap jendela yang Anda mulai saat grup itu aktif akan menjadi bagian dari grup. Anda bisa berpindah di antara jendela-jendela yang dikelompokkan ini menggunakan `Super + Ctrl + Arrow Left/Right` atau `Super + Alt + 1/2/3/4` untuk pergi langsung ke jendela-jendela yang dikelompokkan secara berurutan.

Anda bisa memindahkan jendela keluar dari pengelompokan dengan `Super + Alt + G` atau membongkar seluruh grup dengan menekan `Super + G` lagi. Terakhir, Anda bisa memindahkan jendela di luar grup ke dalamnya dengan `Super + Alt + Arrows`.

### Mengeluarkan jendela

Anda bisa mengeluarkan jendela dari alokasi ruang kerjanya dengan `Super + O`. Itu akan menyematkannya sebagai jendela melayang yang mengikuti Anda ke ruang kerja mana pun yang Anda tuju. Bagus untuk pemutar video dan sejenisnya.

![Activity monitor yang dikeluarkan dan melayang di atas dua jendela yang ditata](images/navigation-popped-window.webp)

### Ruang kerja scratchpad

Ada ruang kerja scratchpad khusus berukuran penuh yang melapisi ruang kerja mana pun yang sedang Anda gunakan. Anda mengakses apa yang ada di dalamnya menggunakan `Super + S`, dan Anda menempatkan jendela di sana menggunakan `Super + Alt + S`.

Ini bekerja dengan baik untuk kontrol atau terminal yang ingin Anda gunakan dengan cepat tanpa meninggalkan ruang kerja saat ini.

### Konsol Quake

Terakhir, ada konsol Quake setengah tinggi yang turun ke bawah melapisi ruang kerja mana pun yang sedang Anda gunakan. Alihkan dengan `Super + tombol di atas Tab` (grave pada tata letak US), dan tempatkan jendela di sana menggunakan `Super + Shift + tombol di atas Tab`.

Pertama kali ia terbuka, ia memulai [agent](32-ai.md) default Anda, atau meminta Anda memilih satu jika Anda belum memilihnya. Saat konsol menampung satu jendela, ia turun sebagai panel terpusat alih-alih membentang selebar layar. Taruh aplikasi kedua di dalamnya dan ia kembali ke lebar penuh, sehingga keduanya punya ruang untuk duduk bersebelahan.

Untuk memindahkan jendela dari scratchpad atau konsol, kirim langsung ke ruang kerja lain dengan sesuatu seperti `Super + Shift + 1`.

### Butuh waktu untuk terbiasa!

Butuh sedikit waktu untuk terbiasa menavigasi desktop Anda seperti ini, tapi begitu Anda terbiasa, akan sulit untuk kembali ke pengalaman desktop tradisional yang digerakkan mouse!
