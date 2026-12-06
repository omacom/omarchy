# Jendela & Ruang Kerja

Omarchy adalah desktop tiling: jendela-jendela menata diri sendiri untuk memenuhi layar alih-alih saling tumpang tindih, dan kamu berpindah di antara jendela-jendela itu, dan di antara ruang kerja (desktop virtual), dari keyboard. Segala sesuatu di Omarchy terjadi lewat keyboard. _SEMUANYA!_

Saat sistem pertama kali menyala, kamu mendapatkan ruang kerja kosong dengan bar atas dan dock, dan kamu bisa mengklik aplikasi di dock atau logo Omarchy di bar atas. Tapi cara cepatnya adalah menekan `Super + Space` untuk memunculkan menu Omarchy, dan dari sini kamu bisa melakukan hampir segala hal.

![Ruang kerja kosong dengan bar atas di atas dan dock aplikasi yang disematkan di bawah](images/navigation-dock.webp)

Tapi menu Omarchy bahkan tidak dimaksudkan sebagai cara utama untuk mengoperasikan sistem hampir sepanjang waktu. Kamu bisa lebih cepat dari itu! Semua aplikasi terpenting terikat langsung ke hotkey tersendiri. Kamu membuka terminal dengan `Super + Return` dan browser dengan `Super + Shift + Return`. Coba lakukan satu demi satu, dan kamu akan melihat keajaiban tiling Hyprland beraksi:

![Browser dan terminal yang di-tile berdampingan](images/navigation-browser-terminal.webp)

Lalu kamu bisa menekan `Super + J` untuk menumpuknya satu di atas yang lain alih-alih berdampingan:

![Browser yang ditumpuk di atas terminal](images/navigation-stacked.webp)

Tekan `Super + J` lagi untuk mengembalikannya ke posisi berdampingan. Lalu coba `Super + Shift + Arrow Right` saat berada di browser untuk menukar jendela-jendelanya.

Sekarang coba `Super + Shift + T` untuk membuka Activity Monitor. Itu akan muncul sebagai jendela mengambang, dengan titlebar untuk menyeretnya dan tombol-tombol untuk meminimalkan, memaksimalkan, men-tile, dan menutupnya. Setiap jendela mengambang mendapatkan satu, di mana pun ia berada. Kamu bisa men-tile-nya menggunakan tombol tile-nya atau `Super + T` (dan tekan itu lagi untuk membuatnya mengambang lagi, karena jendela yang di-tile tidak punya titlebar). Sekarang tekan `Super + Shift + F` untuk membuka file manager. Kamu akan mendapatkan susunan empat arah yang rapi:

![Empat jendela yang di-tile: browser, terminal, activity monitor, dan file manager](images/navigation-fourway-tiling.webp)

### Berpindah ke Sana Kemari

Ini adalah hotkey-hotkey yang akan kamu pakai sepanjang hari. Daftar lengkapnya ada di [hotkey](10-hotkeys.md), dan `Super + K` menampilkannya di layar.

| Hotkey | Fungsi |
| --- | --- |
| `Super + Arrow` | Memindahkan fokus ke jendela ke arah tersebut. Kursor berpindah ke tengahnya, dan di tepi layar, fokus berlanjut ke monitor di sisi tersebut |
| `Super + Shift + Arrow` | Menukar jendela dengan jendela ke arah tersebut |
| `Super + 2` | Pergi ke ruang kerja kedua |
| `Super + Shift + 2` | Memindahkan jendela yang difokuskan ke ruang kerja kedua (`Super + Shift + 1` memindahkannya kembali) |
| `Super + Shift + Alt + 2` | Memindahkan jendela yang difokuskan ke ruang kerja kedua tanpa beralih ke sana |
| `Super + W` atau `Super + Q` | Menutup jendela |
| `Ctrl + Alt + Delete` | Menutup semua jendela |
| `Super + F` | Layar penuh |
| `Super + Alt + F` | Lebar penuh, dengan bar atas tetap tampil |
| `Super + Ctrl + F` | Layar penuh di dalam jendela (bagus untuk YouTube!) |

Jika kamu menahan `Super` dan menggunakan mouse untuk mengklik sebuah jendela, kamu akan bisa mengatur ulang posisi duduknya. Jika kamu menahan `Super` dan menggunakan tombol kanan pada mouse, kamu bisa mengubah ukuran jendela dengan bebas.

### Lebih dari satu monitor

Dengan lebih dari satu monitor, setiap monitor memiliki ruang kerja 1 sampai 10 sendiri, dan bar atas setiap monitor menampilkan ruang kerjanya sendiri dan yang sedang ditampilkannya.

- `Super + 2` pergi ke ruang kerja kedua dari monitor yang sedang kamu pakai.
- `Super + Tab` berpindah-pindah di antara ruang kerja pada monitor yang sedang kamu pakai.
- `Super + Shift + Ctrl + Arrows` memindahkan jendela yang sedang kamu pakai ke monitor ke arah tersebut, ke ruang kerja yang sedang ditampilkannya.
- `Super + Shift + Alt + Arrows` memindahkan ruang kerja yang sedang kamu pakai ke monitor ke arah tersebut, di mana ia mengambil nomor yang sama jika kosong.

Sebuah monitor mempertahankan ruang kerjanya saat kamu mencabutnya: ruang-ruang kerja itu bergabung dengan layar lain, diberi nomor setelah yang sudah dimilikinya, dan kembali dengan nomor lamanya saat monitor itu kembali.

### Layout dwindle vs scrolling

Layout default Omarchy disebut dwindle. Ia membuat semua jendela yang kamu buka pada satu ruang kerja tetap terlihat setiap saat, bahkan jika ia harus mengecilkannya.

![Layout dwindle dengan tiga jendela berbagi satu ruang kerja](images/navigation-dwindle-layout.webp)

Tapi kamu juga bisa memilih untuk mengubah sebuah ruang kerja menjadi layout scrolling di mana jendela-jendela berjajar berdampingan, melampaui tepi layar yang terlihat. Atau kamu bisa membuatnya mengambang, di mana jendela-jendela saling tumpang tindih dengan bebas dan kamu menempatkannya sendiri.

![Layout scrolling dengan dua jendela setinggi penuh dan pemberitahuan bahwa layout ruang kerja diatur ke scrolling](images/navigation-scrolling-layout.webp)

Menekan `Super + L` mengubah satu ruang kerja menjadi mengambang, menekannya lagi mengubahnya menjadi scrolling, dan tekanan ketiga mengembalikannya ke dwindle. `Super + Alt + L` melaluinya ke arah sebaliknya.

Bar atas menandai ruang kerja yang sedang kamu pakai dengan layout-nya: persegi untuk dwindle, segitiga untuk mengambang, dan lingkaran untuk scrolling. Mengklik tanda itu juga berpindah-pindah layout, begitu pula tombol display pada laptop yang memilikinya.

Pilihan ini berlaku per ruang kerja, dan ia melekat. Jadi kamu bisa membiarkan ruang kerja 1 pada dwindle untuk browsing dan ruang kerja 2 pada scrolling untuk kode, dan mereka akan kembali seperti itu setelah restart.

Jendela yang memang mengambang (yang kamu keluarkan dengan `Super + T`, atau aplikasi yang selalu terbuka mengambang) tetap mengambang saat ruang kerja kembali ke tiling.

### Layout default

Ruang kerja baru, dan yang belum kamu beri layout sendiri dengan `Super + L`, menggunakan layout default. Pilih di bawah _Tampilan > Layout Ruang Kerja_: Tiling, Floating, atau Scrolling. `omarchy hyprland workspace layout default scrolling` mengaturnya dari terminal.

Mengubah default akan mengatur ulang setiap ruang kerja tanpa jendela ke nilai itu, sementara yang memiliki jendela tetap mempertahankan layout yang dimilikinya. Jendela yang diminimalkan ke dock tetap dihitung sebagai jendela pada ruang kerja yang ditinggalkannya.

### Ruang kerja mengambang

Ruang kerja mengambang bekerja seperti desktop tradisional: jendela-jendela saling tumpang tindih, dan kamu memindahkan serta mengubah ukurannya sendiri. Setiap jendela mendapatkan titlebar dalam warna tema kamu, dengan tombol-tombol untuk meminimalkan, memaksimalkan, men-tile, dan menutup.

![Ruang kerja mengambang dengan jendela-jendela yang saling tumpang tindih, masing-masing dengan titlebar dan tombol meminimalkan, memaksimalkan, men-tile, dan menutup](images/navigation-floating-workspace.webp)

- Klik sebuah jendela untuk membawanya ke depan.
- Ubah ukurannya dari tepi atau sudut mana pun.
- Klik dua kali titlebar untuk memaksimalkan jendela sambil menjaga bar atas tetap terlihat, dan sekali lagi untuk mendapatkan kembali ukuran lamanya.
- `Super + M` juga meminimalkan jendela yang difokuskan. Jendela yang diminimalkan menunggu di dock; klik aplikasinya untuk membawanya kembali.

Chrome dan browser berbasis Chromium lainnya mendapatkan titlebar yang sama, karena Omarchy mengaturnya untuk menggunakan title bar sistem. Browser yang sudah kamu alihkan kembali ke frame-nya sendiri melewati titlebar dan menggunakan header-nya sendiri; `Super + Alt + F` memaksimalkannya, dan `Super + M` meminimalkannya.

### Dock

Setiap ruang kerja memiliki dock, dengan aplikasi yang kamu sematkan, semua yang sedang berjalan, dan tombol apps yang membuka grid berisi setiap aplikasi. `Super + Alt + Space` dan _Apps_ di menu Omarchy juga membuka grid itu. Dock tetap muncul selagi ruang kerja kosong, dan begitu ruang kerja memiliki jendela ia bersembunyi sampai pointer mencapai tepinya. Jendela layar penuh menyembunyikannya sepenuhnya.

![Dock yang ditampilkan di atas dua jendela yang di-tile, file manager dan Neovim](images/navigation-dock-windows.webp)

![Grid apps dengan kolom pencarian dan ikon untuk setiap aplikasi yang terinstal](images/navigation-apps-grid.webp)

| Lakukan ini | Untuk |
| --- | --- |
| Klik sebuah aplikasi | Membukanya, atau membawa jendelanya ke depan. Klik lagi untuk berpindah-pindah di antara jendela-jendelanya |
| Klik tengah sebuah aplikasi | Membuka jendela baru |
| Klik kanan sebuah aplikasi | Menahannya di dock, mengeluarkannya, atau menutupnya |
| Seret ikon di sepanjang dock | Memindahkannya. Menyeret aplikasi yang sedang berjalan di antara yang lain menahannya di sana |
| Seret tombol apps ke tepi layar lain | Memindahkan dock ke sana |
| Klik kanan tombol apps | Mengatur _Position_, _Layout_, _Visibility_, dan _Background_ |
| Klik kanan aplikasi pada grid, atau tekan `Delete` | Menghapus instalasinya |

Beberapa aplikasi menanggapi klik secara berbeda. Files hanya membawa kembali jendela dari ruang kerja yang sedang kamu pakai dan selebihnya membuka yang baru. Terminal dan Agent selalu membuka jendela lain, meskipun jendela yang diminimalkan kembali lebih dulu. Aplikasi yang kamu tahan di dock memudar selagi tidak berjalan.

Menu tombol apps, _Tampilan_ di menu Omarchy, dan perintah di terminal semuanya mengubah pengaturan yang sama:

| Pengaturan | Fungsinya | Di menu Omarchy | Dari terminal |
| --- | --- | --- | --- |
| _Position_ | Memilih tepi layar tempat dock berada | _Tampilan > Dock > Posisi Dock_ | `omarchy dock position left` |
| _Layout_ | Mengatur [layout default](#the-default-layout) | _Tampilan > Layout Ruang Kerja_ | `omarchy hyprland workspace layout default scrolling` |
| _Visibility_ | Menahan dock selalu tampil, membuat aplikasi pertama menyembunyikannya, atau menahannya selalu tersembunyi | _Tampilan > Dock > Visibilitas Dock_ | `omarchy dock visibility always` |
| _Background_ | Menahan ikon _Glassy_ atau _Clear_ selalu | _Tampilan > Dock > Latar Belakang Dock_ | `omarchy dock background glassy` |

Kecuali kamu mengatur latar belakang, ikon-ikon berdiri telanjang pada ruang kerja kosong, dan pada rak kaca yang mengaburkan apa pun di belakangnya begitu ruang kerja memiliki jendela.

Untuk mematikan dock, gunakan _Tampilan > Dock > Visibilitas Dock > Nonaktifkan Dock_ atau `omarchy dock visibility off`.

### Mengelompokkan jendela

Grup adalah beberapa jendela yang berbagi satu tile, seperti tab. Kamu mengelompokkan jendela menggunakan `Super + G`. Begitu kamu berada dalam grup, setiap jendela yang kamu buka selagi itu aktif akan menjadi milik grup tersebut. Kamu bisa berpindah di antara jendela-jendela yang dikelompokkan ini menggunakan `Super + Ctrl + Arrow Left/Right` atau `Super + Alt + 1/2/3/4` untuk pergi langsung ke jendela-jendela yang dikelompokkan secara berurutan.

Kamu bisa memindahkan jendela keluar dari pengelompokan dengan `Super + Alt + G` atau membongkar seluruh grup dengan menekan `Super + G` lagi. Terakhir, kamu bisa memindahkan jendela di luar grup ke dalamnya dengan `Super + Alt + Arrows`.

### Melepas jendela

Kamu bisa melepas jendela dari alokasi ruang kerjanya dengan `Super + O`. Itu akan menyematkannya sebagai jendela mengambang yang mengikutimu ke ruang kerja mana pun yang kamu tuju. Bagus untuk pemutar video dan sejenisnya.

![Activity monitor yang dilepas dan mengambang di atas dua jendela yang di-tile](images/navigation-popped-window.webp)

### Ruang kerja scratchpad

Ada ruang kerja scratchpad khusus berukuran penuh yang melapisi ruang kerja apa pun yang sedang kamu pakai. Kamu mengakses apa yang ada di sana menggunakan `Super + S`, dan kamu menempatkan jendela di sana menggunakan `Super + Alt + S`.

Ini bekerja dengan baik untuk kontrol atau terminal yang ingin kamu ajak berinteraksi dengan cepat tanpa meninggalkan ruang kerja saat ini.

### Konsol Quake

Terakhir, ada konsol Quake setengah tinggi yang turun di atas ruang kerja apa pun yang sedang kamu pakai. Aktifkan/nonaktifkan dengan `Super + the key above Tab` (grave pada layout US), dan tempatkan jendela di sana menggunakan `Super + Shift + the key above Tab`.

Pertama kali dibuka, ia membuka [agent](32-ai.md) default kamu, atau memintamu memilih satu jika kamu belum memilihnya. Selagi konsol hanya menampung satu jendela, ia turun sebagai panel yang berada di tengah alih-alih membentang memenuhi layar. Taruh aplikasi kedua di sana dan ia kembali ke lebar penuh, sehingga keduanya memiliki ruang untuk duduk berdampingan.

Untuk memindahkan jendela dari scratchpad atau konsol, kirim langsung ke ruang kerja lain dengan sesuatu seperti `Super + Shift + 1`.

### Memang perlu waktu untuk terbiasa!

Perlu sedikit waktu untuk terbiasa menavigasi desktop kamu seperti ini, tapi begitu terbiasa, akan sulit untuk kembali ke pengalaman desktop tradisional yang digerakkan mouse!
