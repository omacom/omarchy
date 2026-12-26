# Jendela & Workspace

Omarchy adalah desktop tiling: jendela-jendela menata diri untuk memenuhi layar alih-alih saling tumpang tindih, dan kamu berpindah di antara jendela-jendela itu, dan di antara workspace (desktop virtual), dari keyboard. Segalanya di Omarchy terjadi lewat keyboard. _SEGALANYA!_

Saat sistem pertama kali dimulai, kamu mendapatkan workspace kosong dengan bilah atas dan dock, dan kamu bisa mengklik aplikasi di dock atau logo Omarchy di bilah atas. Tapi cara cepatnya adalah menekan `Super + Space` untuk membuka menu Omarchy, dan dari sini kamu bisa melakukan hampir segala hal.

![Workspace kosong dengan bilah atas di bagian atas dan dock aplikasi yang disematkan di bagian bawah](images/navigation-dock.webp)

Tapi menu Omarchy bahkan tidak dimaksudkan sebagai cara utama untuk mengoperasikan sistem di sebagian besar waktu. Kamu bisa lebih cepat dari itu! Semua aplikasi terpenting terikat langsung ke hotkey tersendiri. Kamu memulai terminal dengan `Super + Return` dan browser dengan `Super + Shift + Return`. Coba lakukan satu demi satu, dan kamu akan melihat keajaiban tiling Hyprland beraksi:

![Browser dan terminal yang ditata berdampingan](images/navigation-browser-terminal.webp)

Lalu kamu bisa menekan `Super + J` untuk menumpuknya satu di atas yang lain alih-alih berdampingan:

![Browser yang ditumpuk di atas terminal](images/navigation-stacked.webp)

Tekan `Super + J` lagi untuk mengembalikannya ke posisi berdampingan. Lalu coba `Super + Shift + Arrow Right` saat berada di browser untuk menukar jendelanya.

Sekarang coba `Super + Shift + T` untuk memulai Activity Monitor. Itu akan muncul sebagai jendela mengambang, dengan bilah judul untuk menyeretnya dan tombol-tombol untuk memperkecil, memperbesar, menatanya, dan menutupnya. Setiap jendela mengambang mendapatkannya, di mana pun ia berada. Kamu bisa menatanya menggunakan tombol tata atau `Super + T` (dan tekan itu lagi untuk membuatnya mengambang lagi, karena jendela yang ditata tidak memiliki bilah judul). Sekarang tekan `Super + Shift + F` untuk membuka manajer file. Kamu akan memiliki susunan empat arah yang rapi:

![Empat jendela yang ditata: browser, terminal, activity monitor, dan manajer file](images/navigation-fourway-tiling.webp)

### Berpindah-pindah

Ini adalah hotkey yang akan kamu gunakan sepanjang hari. Daftar lengkapnya ada di [hotkeys](10-hotkeys.md), dan `Super + K` menampilkannya di layar.

| Hotkey | Fungsi |
| --- | --- |
| `Super + Arrow` | Memindahkan fokus ke jendela ke arah tersebut. Kursor berpindah ke tengah jendela itu, dan di tepi layar, fokus berlanjut ke monitor di sisi tersebut |
| `Super + Shift + Arrow` | Menukar jendela dengan jendela ke arah tersebut |
| `Super + 2` | Pergi ke workspace kedua |
| `Super + Shift + 2` | Memindahkan jendela yang difokuskan ke workspace kedua (`Super + Shift + 1` memindahkannya kembali) |
| `Super + Shift + Alt + 2` | Memindahkan jendela yang difokuskan ke workspace kedua tanpa beralih ke sana |
| `Super + W` atau `Super + Q` | Menutup jendela |
| `Ctrl + Alt + Delete` | Menutup semua jendela |
| `Super + F` | Layar penuh |
| `Super + Alt + F` | Lebar penuh, dengan bilah atas tetap ditampilkan |
| `Super + Ctrl + F` | Layar penuh di dalam jendela (bagus untuk YouTube!) |

Jika kamu menahan `Super` dan menggunakan mouse untuk mengklik jendela, kamu akan bisa mengatur ulang tempat jendela itu berada. Jika kamu menahan `Super` dan menggunakan tombol kanan pada mouse, kamu bisa mengubah ukuran jendela dengan bebas.

### Lebih dari satu monitor

Dengan lebih dari satu monitor, setiap monitor memiliki workspace 1 sampai 10 sendiri, dan bilah atas setiap monitor menampilkan workspace-nya sendiri dan workspace yang sedang ditampilkannya.

- `Super + 2` pergi ke workspace kedua dari monitor tempat kamu berada.
- `Super + Tab` berputar melalui workspace pada monitor tempat kamu berada.
- `Super + Shift + Ctrl + Arrows` memindahkan jendela tempat kamu berada ke monitor ke arah tersebut, ke workspace yang sedang ditampilkannya.
- `Super + Shift + Alt + Arrows` memindahkan workspace tempat kamu berada ke monitor ke arah tersebut, di mana workspace itu mengambil nomor yang sama jika nomor tersebut kosong.

Monitor mempertahankan workspace-nya saat kamu mencabutnya: workspace-workspace itu bergabung dengan layar lain, dinomori setelah workspace yang sudah dimilikinya, dan kembali dengan nomor lamanya saat monitor kembali.

### Layout dwindle vs scrolling

Layout default Omarchy disebut dwindle. Layout ini menjaga semua jendela yang kamu buka pada satu workspace tetap terlihat setiap saat, bahkan jika harus mengecilkannya.

![Layout dwindle dengan tiga jendela yang berbagi satu workspace](images/navigation-dwindle-layout.webp)

Tapi kamu juga bisa memilih untuk mengubah workspace menjadi layout scrolling di mana jendela-jendela berjajar berdampingan, melampaui tepi layar yang terlihat. Atau kamu bisa membuatnya mengambang, di mana jendela-jendela tumpang tindih dengan bebas dan kamu menempatkannya sendiri.

![Layout scrolling dengan dua jendela setinggi penuh dan pemberitahuan bahwa layout workspace diatur ke scrolling](images/navigation-scrolling-layout.webp)

Menekan `Super + L` mengubah satu workspace menjadi mengambang, menekannya lagi mengubahnya menjadi scrolling, dan tekanan ketiga mengembalikannya ke dwindle. `Super + Alt + L` melewatinya ke arah sebaliknya.

Bilah atas menandai workspace tempat kamu berada dengan layoutnya: persegi untuk dwindle, segitiga untuk mengambang, dan lingkaran untuk scrolling. Mengklik tanda itu juga mengganti layout secara berputar, begitu pula tombol display pada laptop yang memilikinya.

Pilihan ini berlaku per workspace, dan tetap bertahan. Jadi kamu bisa mempertahankan workspace 1 pada dwindle untuk browsing dan workspace 2 pada scrolling untuk kode, dan keduanya akan kembali seperti itu setelah restart.

Jendela yang memang mengambang (yang kamu keluarkan dengan `Super + T`, atau aplikasi yang selalu terbuka dalam keadaan mengambang) tetap mengambang saat workspace kembali ke tiling.

### Layout default

Workspace baru, dan workspace mana pun yang belum kamu beri layout sendiri dengan `Super + L`, menggunakan layout default. Pilih layout itu di _Appearance > Workspace Layout_: Tiling, Floating, atau Scrolling. `omarchy hyprland workspace layout default scrolling` mengaturnya dari terminal.

Mengubah layout default mengatur ulang setiap workspace tanpa jendela ke layout itu, sementara workspace yang memiliki jendela di dalamnya tetap mempertahankan layout yang dimilikinya. Jendela yang diperkecil ke dock tetap dihitung sebagai jendela pada workspace yang ditinggalkannya.

### Workspace mengambang

Workspace mengambang bekerja seperti desktop tradisional: jendela-jendela tumpang tindih, dan kamu memindahkan serta mengatur ukurannya sendiri. Setiap jendela mendapatkan bilah judul dengan warna tema kamu, dengan tombol-tombol untuk memperkecil, memperbesar, menata, dan menutup.

![Workspace mengambang dengan jendela-jendela yang tumpang tindih, masing-masing dengan bilah judul dan tombol memperkecil, memperbesar, menata, dan menutup](images/navigation-floating-workspace.webp)

- Klik jendela untuk membawanya ke depan.
- Ubah ukurannya dari tepi atau sudut mana pun.
- Klik dua kali bilah judul untuk memperbesar jendela sambil tetap menampilkan bilah atas, dan klik dua kali lagi untuk mendapatkan ukuran lamanya kembali.
- `Super + M` juga memperkecil jendela yang difokuskan. Jendela yang diperkecil menunggu di dock; klik aplikasinya untuk membawanya kembali.

Chrome dan browser berbasis Chromium lainnya mendapatkan bilah judul yang sama, karena Omarchy mengaturnya untuk menggunakan bilah judul sistem. Browser yang telah kamu alihkan kembali ke frame-nya sendiri melewatkan bilah judul dan menggunakan header-nya sendiri sebagai gantinya; `Super + Alt + F` memperbesarnya, dan `Super + M` memperkecilnya.

### Dock

Setiap workspace memiliki dock, dengan aplikasi yang kamu sematkan, semua yang sedang berjalan, dan tombol aplikasi yang membuka grid berisi setiap aplikasi. `Super + Alt + Space` dan _Apps_ di menu Omarchy juga membuka grid itu. Dock tetap muncul saat workspace kosong, dan setelah workspace memiliki jendela, dock bersembunyi hingga pointer mencapai tepinya. Jendela layar penuh menyembunyikannya sepenuhnya.

![Dock yang ditampilkan di atas dua jendela yang ditata, manajer file dan Neovim](images/navigation-dock-windows.webp)

![Grid aplikasi dengan bidang pencarian dan ikon untuk setiap aplikasi yang terinstal](images/navigation-apps-grid.webp)

| Lakukan ini | Untuk |
| --- | --- |
| Klik aplikasi | Membukanya, atau membawa jendelanya ke depan. Klik lagi untuk berputar melalui jendela-jendelanya |
| Klik tengah aplikasi | Membuka jendela baru |
| Klik kanan aplikasi | Mempertahankannya di dock, mengeluarkannya, atau menutupnya |
| Seret ikon di sepanjang dock | Memindahkannya. Menyeret aplikasi yang sedang berjalan ke tengah-tengah aplikasi lain akan mempertahankannya di sana |
| Seret tombol aplikasi ke arah tepi layar lain | Memindahkan dock ke sana |
| Klik kanan tombol aplikasi | Mengatur _Position_, _Layout_, _Visibility_, dan _Background_ |
| Klik kanan aplikasi pada grid, atau tekan `Delete` | Menghapus instalasinya |

Beberapa aplikasi merespons klik secara berbeda. Files hanya membawa kembali jendela dari workspace tempat kamu berada dan jika tidak ada, ia membuka jendela baru. Terminal dan Agent selalu memulai jendela lain, meskipun jendela yang diperkecil akan kembali terlebih dahulu. Aplikasi yang kamu pertahankan di dock memudar saat tidak sedang berjalan.

Menu tombol aplikasi, _Appearance_ di menu Omarchy, dan perintah di terminal semuanya mengubah pengaturan yang sama:

| Pengaturan | Fungsinya | Di menu Omarchy | Dari terminal |
| --- | --- | --- | --- |
| _Position_ | Memilih tepi layar tempat dock berada | _Appearance > Dock > Position_ | `omarchy dock position left` |
| _Layout_ | Mengatur [layout default](#the-default-layout) | _Appearance > Workspace Layout_ | `omarchy hyprland workspace layout default scrolling` |
| _Visibility_ | Mempertahankan dock selalu aktif, membuat aplikasi pertama menyembunyikannya, atau mempertahankannya selalu tersembunyi | _Appearance > Dock > Visibility_ | `omarchy dock visibility always` |
| _Background_ | Mempertahankan ikon _Glassy_ atau _Clear_ selalu | _Appearance > Dock > Background_ | `omarchy dock background glassy` |

Kecuali kamu mengatur background, ikon-ikon berdiri tanpa latar pada workspace kosong, dan pada rak kaca yang mengaburkan apa pun di belakangnya setelah workspace memiliki jendela.

Untuk mematikan dock, gunakan _Appearance > Dock > Visibility > Disable_ atau `omarchy dock visibility off`.

### Ikon desktop

Desktop kosong sebagaimana adanya. _Appearance > Desktop Icons_ menaruh ikon-ikon di sisi kiri atau kanan desktop, untuk komputer kamu, folder home, dokumen, disk, jaringan, browser, terminal, pengaturan, dan tempat sampah. Klik dua kali salah satunya untuk membukanya.

Untuk hanya memiliki beberapa di antaranya, sebutkan yang kamu inginkan, secara berurutan:

```bash
omarchy desktop icons left home documents trash
omarchy desktop icons off
```

### Mengelompokkan jendela

Grup adalah beberapa jendela yang berbagi satu ubin, seperti tab. Kamu mengelompokkan jendela menggunakan `Super + G`. Setelah kamu berada dalam grup, setiap jendela yang kamu mulai saat grup itu aktif akan menjadi bagian dari grup. Kamu bisa berpindah di antara jendela-jendela yang dikelompokkan ini menggunakan `Super + Ctrl + Arrow Left/Right` atau `Super + Alt + 1/2/3/4` untuk pergi langsung ke jendela-jendela yang dikelompokkan secara berurutan.

Kamu bisa memindahkan jendela keluar dari pengelompokan dengan `Super + Alt + G` atau membongkar seluruh grup dengan menekan `Super + G` lagi. Terakhir, kamu bisa memindahkan jendela di luar grup ke dalamnya dengan `Super + Alt + Arrows`.

### Mengeluarkan jendela

Kamu bisa mengeluarkan jendela dari alokasi workspace-nya dengan `Super + O`. Itu akan menyematkannya sebagai jendela mengambang yang mengikuti kamu ke workspace mana pun yang kamu tuju. Bagus untuk pemutar video dan sejenisnya.

![Activity monitor yang dikeluarkan dan mengambang di atas dua jendela yang ditata](images/navigation-popped-window.webp)

### Workspace scratchpad

Ada workspace scratchpad khusus berukuran penuh yang melapisi workspace apa pun yang sedang kamu gunakan. Kamu mengakses apa yang ada di dalamnya menggunakan `Super + S`, dan kamu menempatkan jendela di sana menggunakan `Super + Alt + S`.

Ini bekerja dengan baik untuk kontrol atau terminal yang ingin kamu ajak berinteraksi dengan cepat tanpa meninggalkan workspace saat ini.

### Konsol Quake

Terakhir, ada konsol Quake setengah tinggi yang turun menutupi workspace apa pun yang sedang kamu gunakan. Aktifkan dan nonaktifkan dengan `Super + the key above Tab` (grave pada layout US), dan tempatkan jendela di sana menggunakan `Super + Shift + the key above Tab`.

Pertama kali dibuka, ia memulai terminal. Jika kamu lebih suka memiliki [agent](32-ai.md) default kamu di sana, pilih di _Setup > Keyboard > Qconsole_. Mesin yang diinstal sebelum pengaturan ini ada tetap menggunakan agent hingga kamu mengubahnya.

Saat konsol menampung satu jendela, ia turun sebagai panel yang terpusat alih-alih membentang memenuhi layar. Taruh aplikasi kedua di dalamnya dan ia kembali ke lebar penuh, sehingga keduanya memiliki ruang untuk duduk berdampingan.

Untuk memindahkan jendela dari scratchpad atau konsol, kirim langsung ke workspace lain dengan sesuatu seperti `Super + Shift + 1`.

### Memang butuh pembiasaan!

Butuh sedikit waktu untuk terbiasa menavigasi desktop kamu seperti ini, tapi setelah kamu terbiasa, akan sulit untuk kembali ke pengalaman desktop tradisional yang digerakkan oleh mouse!
