# Jendela & Workspace

Omarchy adalah desktop tiling: jendela tersusun sendiri untuk memenuhi layar alih-alih saling tumpang tindih, dan Anda berpindah di antaranya, dan di antara workspace (desktop virtual), dari keyboard. Semua hal di Omarchy terjadi lewat keyboard. _SEGALANYA!_

Saat sistem pertama kali menyala, Anda mendapatkan workspace kosong dengan bilah atas dan dock, dan Anda bisa mengklik aplikasi di dock atau logo Omarchy di bilah atas. Tapi cara cepatnya adalah menekan `Super + Space` untuk menampilkan menu Omarchy, dan dari sini Anda bisa melakukan hampir segala hal.

![Workspace kosong dengan bilah atas di atas dan dock aplikasi yang disematkan di bawah](images/navigation-dock.webp)

Tapi menu Omarchy bahkan tidak dimaksudkan sebagai cara utama untuk mengoperasikan sistem sebagian besar waktu. Anda bisa lebih cepat dari itu! Semua aplikasi terpenting terikat langsung ke hotkey masing-masing. Anda memulai terminal dengan `Super + Return` dan browser dengan `Super + Shift + Return`. Coba lakukan satu demi satu, dan Anda akan melihat keajaiban tiling Hyprland beraksi:

![Browser dan terminal yang di-tile berdampingan](images/navigation-browser-terminal.webp)

Lalu Anda bisa menekan `Super + J` untuk menumpuknya satu di atas yang lain alih-alih berdampingan:

![Browser yang ditumpuk di atas terminal](images/navigation-stacked.webp)

Tekan `Super + J` lagi untuk mengembalikannya ke posisi berdampingan. Lalu coba `Super + Shift + Arrow Right` saat berada di browser untuk menukar jendela.

Sekarang coba `Super + Shift + T` untuk memulai Activity Monitor. Itu akan muncul sebagai jendela floating, dengan titlebar untuk menyeretnya dan tombol untuk minimize, maximize, tile, dan menutupnya. Setiap jendela floating mendapatkan satu, di mana pun ia berada. Anda bisa men-tile-nya menggunakan tombol tile-nya atau `Super + T` (dan tekan lagi untuk membuatnya floating lagi, karena jendela yang di-tile tidak memiliki titlebar). Sekarang tekan `Super + Shift + F` untuk membuka file manager. Anda akan memiliki susunan empat arah yang rapi:

![Empat jendela yang di-tile: browser, terminal, activity monitor, dan file manager](images/navigation-fourway-tiling.webp)

### Berpindah-pindah

Inilah hotkey yang akan Anda gunakan sepanjang hari. Daftar lengkapnya ada di [hotkeys](10-hotkeys.md), dan `Super + K` menampilkannya di layar.

| Hotkey | Fungsi |
| --- | --- |
| `Super + Arrow` | Pindahkan fokus ke jendela ke arah tersebut. Kursor berpindah ke tengahnya, dan di tepi layar, fokus berlanjut ke monitor di sisi tersebut |
| `Super + Shift + Arrow` | Tukar jendela dengan jendela ke arah tersebut |
| `Super + 2` | Buka workspace kedua |
| `Super + Shift + 2` | Pindahkan jendela yang difokuskan ke workspace kedua (`Super + Shift + 1` memindahkannya kembali) |
| `Super + Shift + Alt + 2` | Pindahkan jendela yang difokuskan ke workspace kedua tanpa berpindah ke workspace tersebut |
| `Super + W` atau `Super + Q` | Tutup jendela |
| `Ctrl + Alt + Delete` | Tutup semua jendela |
| `Super + F` | Layar penuh |
| `Super + Alt + F` | Lebar penuh, dengan bilah atas tetap tampil |
| `Super + Ctrl + F` | Layar penuh di dalam jendela (bagus untuk YouTube!) |

Jika Anda menahan `Super` dan menggunakan mouse untuk mengklik sebuah jendela, Anda akan bisa mengatur ulang posisinya. Jika Anda menahan `Super` dan menggunakan tombol kanan pada mouse, Anda bisa mengubah ukuran jendela dengan bebas.

### Lebih dari satu monitor

Dengan lebih dari satu monitor, setiap monitor memiliki workspace 1 sampai 10 sendiri, dan bilah atas setiap monitor menampilkan workspace-nya sendiri dan workspace yang sedang ditampilkannya.

- `Super + 2` membuka workspace kedua dari monitor yang sedang Anda gunakan.
- `Super + Tab` berpindah bergantian di antara workspace pada monitor yang sedang Anda gunakan.
- `Super + Shift + Ctrl + Arrows` memindahkan jendela yang sedang Anda gunakan ke monitor ke arah tersebut, ke workspace yang sedang ditampilkannya.
- `Super + Shift + Alt + Arrows` memindahkan workspace yang sedang Anda gunakan ke monitor ke arah tersebut, di mana workspace itu mengambil nomor yang sama jika kosong.

Sebuah monitor tetap menyimpan workspace-nya saat Anda mencabutnya: workspace tersebut bergabung dengan workspace layar lain, diberi nomor setelah workspace yang sudah ada di sana, dan kembali dengan nomor lamanya saat monitor kembali.

### Layout dwindle vs scrolling

Layout default Omarchy disebut dwindle. Layout ini membuat semua jendela yang Anda buka di satu workspace selalu terlihat setiap saat, bahkan jika harus mengecilkannya.

![Layout dwindle dengan tiga jendela yang berbagi satu workspace](images/navigation-dwindle-layout.webp)

Tapi Anda juga bisa memilih untuk mengubah sebuah workspace menjadi layout scrolling, di mana jendela berjajar berdampingan, melampaui tepi layar yang terlihat. Atau Anda bisa membuatnya floating, di mana jendela saling tumpang tindih dengan bebas dan Anda menempatkannya sendiri.

![Layout scrolling dengan dua jendela setinggi penuh dan pemberitahuan bahwa layout workspace diatur ke scrolling](images/navigation-scrolling-layout.webp)

Menekan `Super + L` mengubah satu workspace menjadi floating, menekannya lagi mengubahnya menjadi scrolling, dan penekanan ketiga mengembalikannya ke dwindle. `Super + Alt + L` melewatinya ke arah sebaliknya.

Bilah atas menandai workspace yang sedang Anda gunakan dengan layout-nya: persegi untuk dwindle, segitiga untuk floating, dan lingkaran untuk scrolling. Mengklik tanda itu juga mengganti layout secara bergantian, begitu juga tombol display pada laptop yang memilikinya.

Pilihan ini berlaku per workspace, dan tetap dipertahankan. Jadi Anda bisa mempertahankan workspace 1 pada dwindle untuk browsing dan workspace 2 pada scrolling untuk kode, dan keduanya akan kembali seperti itu setelah restart.

Jendela yang memang floating (yang Anda keluarkan dengan `Super + T`, atau aplikasi yang selalu terbuka dalam keadaan floating) tetap floating saat workspace kembali ke tiling.

### Layout default

Workspace baru, dan workspace mana pun yang belum Anda beri layout sendiri dengan `Super + L`, menggunakan layout default. Pilih layout tersebut di _Appearance > Workspace Layout_: Tiling, Floating, atau Scrolling. `omarchy hyprland workspace layout default scrolling` mengaturnya dari terminal.

Mengubah layout default akan mereset setiap workspace tanpa jendela ke layout tersebut, sementara workspace yang memiliki jendela tetap mempertahankan layout yang dimilikinya. Jendela yang di-minimize ke dock tetap dihitung sebagai jendela pada workspace yang ditinggalkannya.

### Workspace floating

Workspace floating bekerja seperti desktop tradisional: jendela saling tumpang tindih, dan Anda memindahkan serta mengatur ukurannya sendiri. Setiap jendela mendapatkan titlebar dengan warna tema Anda, dengan tombol untuk minimize, maximize, tile, dan menutup.

![Workspace floating dengan jendela yang saling tumpang tindih, masing-masing dengan titlebar dan tombol minimize, maximize, tile, dan close](images/navigation-floating-workspace.webp)

- Klik sebuah jendela untuk membawanya ke depan.
- Ubah ukurannya dari tepi atau sudut mana pun.
- Klik dua kali titlebar untuk maximize jendela sambil tetap menampilkan bilah atas, dan klik dua kali lagi untuk mendapatkan kembali ukuran lamanya.
- `Super + M` juga me-minimize jendela yang difokuskan. Jendela yang di-minimize menunggu di dock; klik aplikasinya untuk membawanya kembali.

Chrome dan browser berbasis Chromium lainnya mendapatkan titlebar yang sama, karena Omarchy mengaturnya untuk menggunakan title bar sistem. Browser yang Anda alihkan kembali ke frame-nya sendiri akan melewati titlebar dan menggunakan header-nya sendiri sebagai gantinya; `Super + Alt + F` me-maximize-nya, dan `Super + M` me-minimize-nya.

### Dock

Setiap workspace memiliki dock, dengan aplikasi yang Anda sematkan, semua yang sedang berjalan, dan tombol apps yang membuka grid berisi setiap aplikasi. `Super + Alt + Space` dan _Apps_ di menu Omarchy juga membuka grid tersebut. Dock tetap tampil saat workspace kosong, dan setelah workspace memiliki jendela, dock bersembunyi sampai pointer mencapai tepinya. Jendela fullscreen menyembunyikannya sepenuhnya.

![Dock yang ditampilkan di atas dua jendela yang di-tile, file manager dan Neovim](images/navigation-dock-windows.webp)

![Grid apps dengan bidang pencarian dan ikon untuk setiap aplikasi yang terinstal](images/navigation-apps-grid.webp)

| Lakukan ini | Untuk |
| --- | --- |
| Klik sebuah aplikasi | Membukanya, atau membawa jendelanya ke depan. Klik lagi untuk berpindah bergantian di antara jendelanya |
| Klik tengah sebuah aplikasi | Membuka jendela baru |
| Klik kanan sebuah aplikasi | Mempertahankannya di dock, mengeluarkannya, atau menutupnya |
| Seret ikon di sepanjang dock | Memindahkannya. Menyeret aplikasi yang sedang berjalan ke antara aplikasi lain akan mempertahankannya di sana |
| Seret tombol apps ke tepi layar yang lain | Memindahkan dock ke sana |
| Klik kanan tombol apps | Mengatur _Position_, _Layout_, _Visibility_, dan _Background_ |
| Klik kanan aplikasi pada grid, atau tekan `Delete` | Menghapus instalasinya |

Beberapa aplikasi merespons klik secara berbeda. Files hanya membawa kembali jendela dari workspace yang sedang Anda gunakan dan selain itu membuka jendela baru. Terminal dan Agent selalu memulai jendela lain, meskipun jendela yang di-minimize akan kembali terlebih dahulu. Aplikasi yang Anda pertahankan di dock tampil memudar saat tidak sedang berjalan.

Menu tombol apps, _Appearance_ di menu Omarchy, dan perintah di terminal semuanya mengubah pengaturan yang sama:

| Pengaturan | Fungsinya | Di menu Omarchy | Dari terminal |
| --- | --- | --- | --- |
| _Position_ | Memilih tepi layar tempat dock berada | _Appearance > Dock > Position_ | `omarchy dock position left` |
| _Layout_ | Mengatur [layout default](#the-default-layout) | _Appearance > Workspace Layout_ | `omarchy hyprland workspace layout default scrolling` |
| _Visibility_ | Mempertahankan dock selalu tampil, membuat aplikasi pertama menyembunyikannya, atau mempertahankannya selalu tersembunyi | _Appearance > Dock > Visibility_ | `omarchy dock visibility always` |
| _Background_ | Mempertahankan ikon _Glassy_ atau _Clear_ selalu | _Appearance > Dock > Background_ | `omarchy dock background glassy` |

Kecuali Anda mengatur background, ikon-ikon tersebut berdiri tanpa latar pada workspace kosong, dan pada rak glassy yang mengaburkan apa pun di belakangnya setelah workspace memiliki jendela.

Untuk mematikan dock, gunakan _Appearance > Dock > Visibility > Disable_ atau `omarchy dock visibility off`.

### Ikon desktop

Desktop tampil polos sebagaimana adanya. _Appearance > Desktop Icons_ menempatkan ikon di sisi kiri atau kanan desktop, untuk komputer, folder home, documents, disk, network, browser, terminal, settings, dan trash Anda. Klik dua kali salah satunya untuk membukanya.

Untuk hanya memiliki beberapa di antaranya, sebutkan yang Anda inginkan, secara berurutan:

```bash
omarchy desktop icons left home documents trash
omarchy desktop icons off
```

### Mengelompokkan jendela

Grup adalah beberapa jendela yang berbagi satu tile, seperti tab. Anda mengelompokkan jendela menggunakan `Super + G`. Setelah Anda berada dalam grup, setiap jendela yang Anda mulai saat grup itu aktif akan menjadi bagian dari grup tersebut. Anda bisa berpindah di antara jendela-jendela yang dikelompokkan ini menggunakan `Super + Ctrl + Arrow Left/Right` atau `Super + Alt + 1/2/3/4` untuk langsung menuju jendela yang dikelompokkan secara berurutan.

Anda bisa memindahkan jendela keluar dari pengelompokan dengan `Super + Alt + G` atau membongkar seluruh grup dengan menekan `Super + G` lagi. Terakhir, Anda bisa memindahkan jendela di luar grup ke dalamnya dengan `Super + Alt + Arrows`.

### Mengeluarkan jendela

Anda bisa mengeluarkan jendela dari alokasi workspace-nya dengan `Super + O`. Itu akan menyematkannya sebagai jendela floating yang mengikuti Anda ke workspace mana pun yang Anda buka. Bagus untuk pemutar video dan sejenisnya.

![Activity monitor yang dikeluarkan dan floating di atas dua jendela yang di-tile](images/navigation-popped-window.webp)

### Workspace scratchpad

Ada workspace scratchpad khusus berukuran penuh yang menutupi workspace apa pun yang sedang Anda gunakan. Anda mengakses apa yang ada di dalamnya menggunakan `Super + S`, dan Anda menempatkan jendela di sana menggunakan `Super + Alt + S`.

Ini bekerja dengan baik untuk kontrol atau terminal yang ingin Anda gunakan dengan cepat tanpa meninggalkan workspace saat ini.

### Konsol Quake

Terakhir, ada konsol Quake setengah tinggi yang muncul turun menutupi workspace apa pun yang sedang Anda gunakan. Aktif/nonaktifkan dengan `Super + the key above Tab` (grave pada layout US), dan tempatkan jendela di sana menggunakan `Super + Shift + the key above Tab`.

Pertama kali dibuka, konsol ini memulai [agent](32-ai.md) default Anda, atau meminta Anda memilih satu jika Anda belum memilihnya. Saat konsol hanya menampung satu jendela, konsol ini muncul turun sebagai panel di tengah alih-alih membentang selebar layar. Tempatkan aplikasi kedua di dalamnya dan konsol ini kembali ke lebar penuh, sehingga keduanya memiliki ruang untuk duduk berdampingan.

Untuk memindahkan jendela dari scratchpad atau konsol, kirim jendela tersebut langsung ke workspace lain dengan sesuatu seperti `Super + Shift + 1`.

### Perlu sedikit membiasakan diri!

Perlu sedikit waktu untuk membiasakan diri menavigasi desktop Anda seperti ini, tapi setelah terbiasa, akan sulit untuk kembali ke pengalaman desktop tradisional yang digerakkan mouse!
