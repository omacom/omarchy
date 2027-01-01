# Jendela & Ruang Kerja

Omarchy adalah desktop tiling: jendela menata dirinya sendiri untuk memenuhi layar alih-alih saling tumpang tindih, dan kamu berpindah di antara jendela-jendela itu, dan di antara ruang kerja (desktop virtual), dari keyboard. Semuanya di Omarchy terjadi lewat keyboard. _SEMUANYA!_

Cara tercepat untuk mempelajarinya adalah membiarkan Omi menunjukkannya kepadamu: pilih _Learn > Tour with Omi_ di menu Omarchy, atau klik notifikasi yang kamu dapatkan pada instalasi baru. Dia membuka beberapa aplikasi, memindah-mindahkannya, lalu menyuruhmu mencoba sendiri hotkey-nya. Ini butuh waktu beberapa menit, menyalakan suaramu jika sedang dibisukan, dan berhenti dengan `Super + D`.

Saat sistem pertama kali menyala, kamu mendapatkan ruang kerja kosong dengan bilah atas dan dock, dan kamu bisa mengklik aplikasi di dock atau logo Omarchy di bilah atas. Tapi cara cepatnya adalah menekan `Super + Space` untuk memunculkan menu Omarchy, dan dari sini kamu bisa melakukan hampir segala hal.

![Ruang kerja kosong dengan bilah atas di atas dan dock berisi aplikasi yang disematkan di bawah](images/navigation-dock.webp)

Tapi menu Omarchy bahkan tidak dimaksudkan sebagai cara utama untuk mengoperasikan sistem di sebagian besar waktu. Kamu bisa lebih cepat dari itu! Semua aplikasi terpenting terikat langsung ke hotkey tersendiri. Kamu memulai terminal dengan `Super + Return` dan browser dengan `Super + Shift + Return`. Coba lakukan satu demi satu, dan kamu akan melihat keajaiban tiling Hyprland beraksi:

![Browser dan terminal yang di-tile berdampingan](images/navigation-browser-terminal.webp)

Lalu kamu bisa menekan `Super + J` untuk menumpuknya satu di atas yang lain alih-alih berdampingan:

![Browser ditumpuk di atas terminal](images/navigation-stacked.webp)

Tekan `Super + J` lagi untuk mengembalikannya ke posisi berdampingan. Lalu coba `Super + Shift + Arrow Right` saat berada di browser untuk menukar jendelanya.

Sekarang coba `Super + Shift + T` untuk memulai Activity Monitor. Itu akan muncul sebagai jendela mengambang, dengan titlebar untuk menyeretnya dan tombol untuk meminimalkan, memaksimalkan, men-tile, dan menutupnya. Setiap jendela mengambang mendapatkannya, di mana pun ia berada. Kamu bisa men-tile-nya menggunakan tombol tile-nya atau `Super + T` (dan tekan itu lagi untuk membuatnya mengambang lagi, karena jendela yang di-tile tidak punya titlebar). Sekarang tekan `Super + Shift + F` untuk membuka file manager. Kamu akan mendapatkan susunan empat arah yang rapi:

![Empat jendela yang di-tile: browser, terminal, activity monitor, dan file manager](images/navigation-fourway-tiling.webp)

### Berpindah-pindah

Ini adalah hotkey yang akan kamu pakai sepanjang hari. Daftar lengkapnya ada di [hotkey](10-hotkeys.md), dan `Super + K` menampilkannya di layar.

| Hotkey | Fungsi |
| --- | --- |
| `Super + Arrow` | Pindahkan fokus ke jendela ke arah tersebut. Kursor berpindah ke tengahnya, dan di tepi layar, fokus berlanjut ke monitor di sisi tersebut |
| `Super + Shift + Arrow` | Tukar jendela dengan jendela ke arah tersebut |
| `Super + 2` | Pergi ke ruang kerja kedua |
| `Super + Shift + 2` | Pindahkan jendela yang terfokus ke ruang kerja kedua (`Super + Shift + 1` memindahkannya kembali) |
| `Super + Shift + Alt + 2` | Pindahkan jendela yang terfokus ke ruang kerja kedua tanpa beralih ke sana |
| `Super + W` atau `Super + Q` | Tutup jendela |
| `Ctrl + Alt + Delete` | Tutup semua jendela |
| `Super + F` | Layar penuh |
| `Super + Alt + F` | Lebar penuh, dengan tetap mempertahankan bilah atas |
| `Super + Ctrl + F` | Layar penuh di dalam jendela (bagus untuk YouTube!) |

Jika kamu menahan `Super` dan menggunakan mouse untuk mengklik sebuah jendela, kamu akan bisa mengatur ulang letaknya. Jika kamu menahan `Super` dan menggunakan tombol kanan pada mouse, kamu bisa mengubah ukuran jendela dengan bebas.

### Lebih dari satu monitor

Dengan lebih dari satu monitor, setiap monitor memiliki ruang kerja 1 sampai 10 sendiri, dan bilah atas setiap monitor menunjukkan ruang kerjanya sendiri dan yang sedang ditampilkannya.

- `Super + 2` pergi ke ruang kerja kedua dari monitor tempatmu berada.
- `Super + Tab` berputar melalui ruang kerja pada monitor tempatmu berada.
- `Super + Shift + Ctrl + Arrows` memindahkan jendela tempatmu berada ke monitor ke arah tersebut, ke ruang kerja yang sedang ditampilkannya.
- `Super + Shift + Alt + Arrows` memindahkan ruang kerja tempatmu berada ke monitor ke arah tersebut, di mana ia mengambil nomor yang sama jika kosong.

Sebuah monitor mempertahankan ruang kerjanya saat kamu mencabutnya: ruang kerja itu bergabung dengan layar lain, dinomori setelah yang sudah dimilikinya, dan kembali dengan nomor lamanya saat monitor itu kembali.

### Layout dwindle vs scrolling

Layout default Omarchy disebut dwindle. Ia menjaga semua jendela yang kamu buka pada satu ruang kerja tetap terlihat setiap saat, bahkan jika ia harus mengecilkannya.

![Layout dwindle dengan tiga jendela berbagi satu ruang kerja](images/navigation-dwindle-layout.webp)

Tapi kamu juga bisa memilih untuk mengubah ruang kerja menjadi layout scrolling di mana jendela berjajar berdampingan, melampaui tepi layar yang terlihat. Atau kamu bisa membuatnya mengambang, di mana jendela saling tumpang tindih dengan bebas dan kamu menempatkannya sendiri.

![Layout scrolling dengan dua jendela setinggi penuh dan pemberitahuan bahwa layout ruang kerja diatur ke scrolling](images/navigation-scrolling-layout.webp)

Menekan `Super + L` mengubah satu ruang kerja menjadi mengambang, menekannya lagi mengubahnya menjadi scrolling, dan penekanan ketiga mengembalikannya ke dwindle. `Super + Alt + L` melewatinya ke arah sebaliknya.

Bilah atas menandai ruang kerja tempatmu berada dengan layout-nya: persegi untuk dwindle, segitiga untuk mengambang, dan lingkaran untuk scrolling. Mengklik tanda itu juga memutar layout-nya, begitu juga tombol display pada laptop yang memilikinya.

Pilihan ini berlaku per ruang kerja, dan ia menetap. Jadi kamu bisa menjaga ruang kerja 1 pada dwindle untuk browsing dan ruang kerja 2 pada scrolling untuk kode, dan keduanya akan kembali seperti itu setelah restart.

Jendela yang tetap mengambang (yang kamu keluarkan dengan `Super + T`, atau aplikasi yang selalu terbuka mengambang) tetap mengambang saat ruang kerja kembali ke tiling.

### Layout default

Ruang kerja baru, dan ruang kerja mana pun yang belum kamu beri layout sendiri dengan `Super + L`, menggunakan layout default. Pilih di bawah _Appearance > Workspace Layout_: Tiling, Floating, atau Scrolling. `omarchy hyprland workspace layout default scrolling` mengaturnya dari terminal.

Mengubah default akan mengatur ulang setiap ruang kerja tanpa jendela ke layout tersebut, sementara ruang kerja dengan jendela di atasnya mempertahankan layout yang dimilikinya. Jendela yang diminimalkan ke dock tetap dihitung sebagai jendela pada ruang kerja yang ditinggalkannya.

### Ruang kerja mengambang

Ruang kerja mengambang bekerja seperti desktop tradisional: jendela saling tumpang tindih, dan kamu memindahkan serta mengubah ukurannya sendiri. Setiap jendela mendapatkan titlebar dalam warna temamu, dengan tombol untuk meminimalkan, memaksimalkan, men-tile, dan menutup.

![Ruang kerja mengambang dengan jendela yang tumpang tindih, masing-masing dengan titlebar dan tombol minimize, maximize, tile, dan close](images/navigation-floating-workspace.webp)

- Klik sebuah jendela untuk membawanya ke depan.
- Ubah ukurannya dari tepi atau sudut mana pun.
- Klik dua kali titlebar untuk memaksimalkan jendela sambil tetap mempertahankan bilah atas terlihat, dan sekali lagi untuk mendapatkan kembali ukuran lamanya.
- `Super + M` juga meminimalkan jendela yang terfokus. Jendela yang diminimalkan menunggu di dock; klik aplikasinya untuk membawanya kembali.

Chrome dan browser berbasis Chromium lainnya mendapatkan titlebar yang sama, karena Omarchy mengaturnya untuk menggunakan system title bar. Browser yang kamu alihkan kembali ke frame-nya sendiri melewatkan titlebar dan menggunakan header-nya sendiri sebagai gantinya; `Super + Alt + F` memaksimalkannya, dan `Super + M` meminimalkannya.

### Dock

Setiap ruang kerja memiliki dock, dengan aplikasi yang kamu sematkan, semua yang sedang berjalan, dan tombol aplikasi yang membuka grid berisi setiap aplikasi. `Super + Alt + Space` dan _Apps_ di menu Omarchy juga membuka grid itu. Dock tetap muncul saat ruang kerja kosong, dan begitu ruang kerja memiliki jendela ia bersembunyi sampai penunjuk mencapai tepinya. Jendela layar penuh menyembunyikannya sepenuhnya.

![Dock ditampilkan di atas dua jendela yang di-tile, file manager dan Neovim](images/navigation-dock-windows.webp)

![Grid aplikasi dengan bidang pencarian dan ikon untuk setiap aplikasi yang terpasang](images/navigation-apps-grid.webp)

| Lakukan ini | Untuk |
| --- | --- |
| Klik sebuah aplikasi | Membukanya, atau membawa jendelanya ke depan. Klik lagi untuk berputar melalui jendela-jendelanya |
| Klik tengah sebuah aplikasi | Membuka jendela baru |
| Klik kanan sebuah aplikasi | Menjaganya di dock, mengeluarkannya, atau menutupnya |
| Seret ikon di sepanjang dock | Memindahkannya. Menyeret aplikasi yang sedang berjalan masuk di antara yang lain akan menjaganya di sana |
| Seret tombol aplikasi ke arah tepi layar yang lain | Memindahkan dock ke sana |
| Klik kanan tombol aplikasi | Mengatur _Position_, _Layout_, _Visibility_, dan _Background_ |
| Klik kanan aplikasi pada grid, atau tekan `Delete` | Meng-uninstall-nya |

Beberapa aplikasi merespons klik secara berbeda. Files hanya membawa kembali jendela dari ruang kerja tempatmu berada dan selain itu membuka yang baru. Terminal dan Agent selalu memulai jendela lain, meskipun jendela yang diminimalkan kembali lebih dulu. Aplikasi yang kamu jaga di dock memudar saat tidak sedang berjalan.

Menu tombol aplikasi, _Appearance_ di menu Omarchy, dan perintah di terminal semuanya mengubah pengaturan yang sama:

| Pengaturan | Apa fungsinya | Di menu Omarchy | Dari terminal |
| --- | --- | --- | --- |
| _Position_ | Memilih tepi layar tempat dock berada | _Appearance > Dock > Position_ | `omarchy dock position left` |
| _Layout_ | Mengatur [layout default](#the-default-layout) | _Appearance > Workspace Layout_ | `omarchy hyprland workspace layout default scrolling` |
| _Visibility_ | Menjaga dock selalu menyala, membuat aplikasi pertama menyembunyikannya, atau menjaganya selalu tersembunyi | _Appearance > Dock > Visibility_ | `omarchy dock visibility always` |
| _Background_ | Menjaga ikon _Glassy_ atau _Clear_ selalu | _Appearance > Dock > Background_ | `omarchy dock background glassy` |

Kecuali kamu mengatur background, ikon berdiri telanjang pada ruang kerja kosong, dan pada rak kaca yang mengaburkan apa pun di belakangnya begitu ruang kerja memiliki jendela.

Untuk mematikan dock, gunakan _Appearance > Dock > Visibility > Disable_ atau `omarchy dock visibility off`. Ia kemudian hanya muncul saat jendela diminimalkan, agar kamu bisa mendapatkan jendela itu kembali, kecuali bilah memiliki [daftar jendela atau bilah menu](09-the-top-bar.md#a-taskbar-or-a-menu-bar).

### Ikon desktop

Desktop telanjang sebagaimana adanya. _Appearance > Desktop Icons_ menempatkan ikon di sisi kiri atau kanan desktop, untuk komputer, folder home, dokumen, disk, jaringan, browser, terminal, pengaturan, dan sampahmu. Klik dua kali untuk membukanya.

Untuk hanya memiliki sebagian dari mereka, sebutkan yang kamu inginkan, secara berurutan:

```bash
omarchy desktop icons left home documents trash
omarchy desktop icons off
```

### Mengelompokkan jendela

Grup adalah beberapa jendela yang berbagi satu tile, seperti tab. Kamu mengelompokkan jendela menggunakan `Super + G`. Begitu kamu berada dalam grup, setiap jendela yang kamu mulai saat itu aktif akan menjadi bagian dari grup. Kamu bisa berpindah di antara jendela yang dikelompokkan ini menggunakan `Super + Ctrl + Arrow Left/Right` atau `Super + Alt + 1/2/3/4` untuk langsung pergi ke jendela yang dikelompokkan secara berurutan.

Kamu bisa memindahkan jendela keluar dari pengelompokan dengan `Super + Alt + G` atau membongkar seluruh grup dengan menekan `Super + G` lagi. Terakhir, kamu bisa memindahkan jendela di luar grup ke dalamnya dengan `Super + Alt + Arrows`.

### Mengeluarkan jendela

Kamu bisa mengeluarkan jendela dari alokasi ruang kerjanya dengan `Super + O`. Itu akan menyematkannya sebagai jendela mengambang yang mengikutimu ke ruang kerja mana pun yang kamu tuju. Bagus untuk pemutar video dan sejenisnya.

![Activity monitor dikeluarkan dan mengambang di atas dua jendela yang di-tile](images/navigation-popped-window.webp)

### Ruang kerja scratchpad

Ada ruang kerja scratchpad khusus berukuran penuh yang menutupi ruang kerja apa pun yang sedang kamu gunakan. Kamu mengakses apa yang ada di atasnya menggunakan `Super + S`, dan kamu menempatkan jendela di sana menggunakan `Super + Alt + S`.

Ini bekerja dengan baik untuk kontrol atau terminal yang ingin kamu gunakan dengan cepat tanpa meninggalkan ruang kerja saat ini.

### Konsol Quake

Terakhir, ada konsol Quake setengah tinggi yang turun ke bawah menutupi ruang kerja apa pun yang sedang kamu gunakan. Alihkan dengan `Super + the key above Tab` (grave pada layout US), dan tempatkan jendela di sana menggunakan `Super + Shift + the key above Tab`.

Pertama kali ia terbuka, ia memulai terminal. Jika kamu lebih suka [agent](32-ai.md) default-mu di sana, pilih di bawah _Setup > Keyboard > Qconsole_. Mesin yang dipasang sebelum pengaturan ini ada tetap menggunakan agent sampai kamu mengubahnya.

Saat konsol menampung satu jendela, ia turun sebagai panel yang terpusat alih-alih membentang memenuhi layar. Tempatkan aplikasi kedua di atasnya dan ia kembali ke lebar penuh, sehingga keduanya punya ruang untuk duduk berdampingan.

Untuk memindahkan jendela keluar dari scratchpad atau konsol, kirim langsung ke ruang kerja lain dengan sesuatu seperti `Super + Shift + 1`.

### Butuh waktu untuk membiasakan diri!

Butuh sedikit waktu untuk membiasakan diri menavigasi desktopmu seperti ini, tapi begitu kamu terbiasa, akan sulit untuk kembali ke pengalaman desktop tradisional yang digerakkan mouse!
