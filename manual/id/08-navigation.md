# Jendela & Ruang Kerja

Omarchy adalah desktop tiling: jendela-jendela menata diri untuk memenuhi layar alih-alih bertumpuk, dan kamu berpindah di antara jendela, dan di antara ruang kerja (desktop virtual), dari keyboard. Semua hal di Omarchy terjadi lewat keyboard. _SEMUANYA!_

Saat sistem pertama kali menyala, kamu mendapatkan ruang kerja kosong dengan bar atas dan dock, dan kamu bisa mengklik aplikasi di dock atau logo Omarchy di bar atas. Tapi cara cepatnya adalah menekan `Super + Space` untuk membuka menu Omarchy, dan dari sini kamu bisa melakukan hampir semua hal.

![Ruang kerja kosong dengan bar atas di atas dan dock aplikasi yang disematkan di bawah](images/navigation-dock.webp)

Tapi menu Omarchy bahkan tidak dimaksudkan sebagai cara utama untuk mengoperasikan sistem di sebagian besar waktu. Kamu bisa lebih cepat dari itu! Semua aplikasi terpenting terikat langsung ke tombol pintas individual. Kamu membuka terminal dengan `Super + Return` dan browser dengan `Super + Shift + Return`. Coba lakukan satu demi satu, dan kamu akan melihat keajaiban tiling Hyprland beraksi:

![Browser dan terminal yang ditata bersebelahan](images/navigation-browser-terminal.webp)

Kamu lalu bisa menekan `Super + J` untuk menyusunnya bertumpuk satu sama lain alih-alih bersebelahan:

![Browser yang ditumpuk di atas terminal](images/navigation-stacked.webp)

Tekan `Super + J` lagi untuk mengembalikannya ke posisi bersebelahan. Lalu coba `Super + Shift + Arrow Right` saat berada di browser untuk menukar jendela.

Sekarang coba `Super + Shift + T` untuk membuka Activity Monitor. Itu akan muncul sebagai jendela mengambang, dengan titlebar untuk menyeretnya dan tombol untuk meminimalkan, memaksimalkan, menata, dan menutupnya. Setiap jendela mengambang mendapatkannya, di mana pun ia berada. Kamu bisa menatanya menggunakan tombol tile-nya atau `Super + T` (dan tekan lagi untuk membuatnya mengambang lagi, karena jendela yang ditata tidak punya titlebar). Sekarang tekan `Super + Shift + F` untuk membuka file manager. Kamu akan memiliki penataan empat arah yang rapi:

![Empat jendela yang ditata: browser, terminal, activity monitor, dan file manager](images/navigation-fourway-tiling.webp)

### Berpindah-pindah

Ini adalah tombol pintas yang akan kamu gunakan sepanjang hari. Daftar lengkapnya ada di [tombol pintas](10-hotkeys.md), dan `Super + K` menampilkannya di layar.

| Tombol pintas | Fungsi |
| --- | --- |
| `Super + Arrow` | Pindahkan fokus ke jendela ke arah tersebut. Kursor berpindah ke tengahnya, dan di tepi layar, fokus berlanjut ke monitor di sisi tersebut |
| `Super + Shift + Arrow` | Tukar jendela dengan jendela ke arah tersebut |
| `Super + 2` | Pergi ke ruang kerja kedua |
| `Super + Shift + 2` | Pindahkan jendela yang difokuskan ke ruang kerja kedua (`Super + Shift + 1` memindahkannya kembali) |
| `Super + Shift + Alt + 2` | Pindahkan jendela yang difokuskan ke ruang kerja kedua tanpa beralih ke sana |
| `Super + W` atau `Super + Q` | Tutup jendela |
| `Ctrl + Alt + Delete` | Tutup semua jendela |
| `Super + F` | Layar penuh |
| `Super + Alt + F` | Lebar penuh, tetap menampilkan bar atas |
| `Super + Ctrl + F` | Layar penuh di dalam jendela (bagus untuk YouTube!) |

Jika kamu menahan `Super` dan menggunakan mouse untuk mengklik sebuah jendela, kamu akan bisa menata ulang letaknya. Jika kamu menahan `Super` dan menggunakan tombol kanan pada mouse, kamu bisa mengubah ukuran jendela dengan bebas.

### Lebih dari satu monitor

Dengan lebih dari satu monitor, setiap monitor memiliki ruang kerja 1 sampai 10 sendiri, dan bar atas setiap monitor menampilkan ruang kerjanya sendiri dan ruang kerja yang sedang ditampilkannya.

- `Super + 2` pergi ke ruang kerja kedua dari monitor tempat kamu berada.
- `Super + Tab` berpindah bergiliran di antara ruang kerja pada monitor tempat kamu berada.
- `Super + Shift + Ctrl + Arrows` memindahkan jendela tempat kamu berada ke monitor ke arah tersebut, ke ruang kerja yang sedang ditampilkannya.
- `Super + Shift + Alt + Arrows` memindahkan ruang kerja tempat kamu berada ke monitor ke arah tersebut, di mana ia mengambil nomor yang sama jika kosong.

Sebuah monitor mempertahankan ruang kerjanya saat kamu mencabutnya: ruang-ruang kerja itu bergabung dengan layar lain, diberi nomor setelah yang sudah dimilikinya, dan kembali dengan nomor lamanya saat monitor kembali.

### Layout dwindle vs scrolling

Layout default Omarchy disebut dwindle. Layout ini menjaga semua jendela yang kamu buka pada satu ruang kerja tetap terlihat setiap saat, bahkan jika ia harus mengecilkannya.

![Layout dwindle dengan tiga jendela yang berbagi satu ruang kerja](images/navigation-dwindle-layout.webp)

Tapi kamu juga bisa memilih mengubah ruang kerja menjadi layout scrolling di mana jendela-jendela berbaris bersebelahan, melampaui tepi layar yang terlihat. Atau kamu bisa membuatnya floating, di mana jendela saling tumpang tindih dengan bebas dan kamu menempatkannya sendiri.

![Layout scrolling dengan dua jendela setinggi penuh dan pemberitahuan bahwa layout ruang kerja diatur ke scrolling](images/navigation-scrolling-layout.webp)

Menekan `Super + L` mengubah satu ruang kerja menjadi floating, menekannya lagi mengubahnya menjadi scrolling, dan tekanan ketiga mengembalikannya ke dwindle. `Super + Alt + L` melewatinya ke arah sebaliknya.

Bar atas menandai ruang kerja tempat kamu berada dengan layout-nya: persegi untuk dwindle, segitiga untuk floating, dan lingkaran untuk scrolling. Mengklik tanda itu juga menggilir layout, begitu juga tombol display pada laptop yang memilikinya.

Pilihannya per ruang kerja, dan ia menetap. Jadi kamu bisa menjaga ruang kerja 1 pada dwindle untuk browsing dan ruang kerja 2 pada scrolling untuk coding, dan mereka akan kembali seperti itu setelah restart.

Jendela yang memang mengambang (yang kamu keluarkan dengan `Super + T`, atau aplikasi yang selalu terbuka mengambang) tetap mengambang saat ruang kerja kembali ke tiling.

### Layout default

Ruang kerja baru, dan ruang kerja mana pun yang belum kamu beri layout sendiri dengan `Super + L`, menggunakan layout default. Pilih di bawah _Appearance > Workspace Layout_: Tiling, Floating, atau Scrolling. `omarchy hyprland workspace layout default scrolling` mengaturnya dari terminal.

Mengubah default mengatur ulang setiap ruang kerja tanpa jendela ke layout itu, sementara yang memiliki jendela di atasnya mempertahankan layout yang dimilikinya. Jendela yang diminimalkan ke dock tetap dihitung sebagai jendela pada ruang kerja yang ditinggalkannya.

### Ruang kerja floating

Ruang kerja floating bekerja seperti desktop tradisional: jendela saling tumpang tindih, dan kamu memindahkan serta mengatur ukurannya sendiri. Setiap jendela mendapatkan titlebar dalam warna tema kamu, dengan tombol untuk meminimalkan, memaksimalkan, menata, dan menutup.

![Ruang kerja floating dengan jendela yang tumpang tindih, masing-masing dengan titlebar dan tombol minimize, maximize, tile, dan close](images/navigation-floating-workspace.webp)

- Klik sebuah jendela untuk membawanya ke depan.
- Ubah ukurannya dari tepi atau sudut mana pun.
- Klik dua kali titlebar untuk memaksimalkan jendela sambil tetap menampilkan bar atas, dan lagi untuk mendapatkan kembali ukuran lamanya.
- `Super + M` juga meminimalkan jendela yang difokuskan. Jendela yang diminimalkan menunggu di dock; klik aplikasinya untuk membawanya kembali.

Chrome dan browser berbasis Chromium lainnya mendapatkan titlebar yang sama, karena Omarchy mengaturnya untuk menggunakan title bar sistem. Browser yang kamu alihkan kembali ke frame-nya sendiri melewatkan titlebar dan menggunakan header-nya sendiri sebagai gantinya; `Super + Alt + F` memaksimalkannya, dan `Super + M` meminimalkannya.

### Dock

Setiap ruang kerja memiliki dock, dengan aplikasi yang kamu sematkan, semua yang sedang berjalan, dan tombol apps yang membuka grid setiap aplikasi. `Super + Alt + Space` dan _Apps_ di menu Omarchy juga membuka grid itu. Dock tetap tampil saat ruang kerja kosong, dan begitu ruang kerja memiliki jendela ia bersembunyi sampai pointer mencapai tepinya. Jendela fullscreen menyembunyikannya sepenuhnya.

![Dock yang ditampilkan di atas dua jendela yang ditata, file manager dan Neovim](images/navigation-dock-windows.webp)

![Grid apps dengan bidang pencarian dan ikon untuk setiap aplikasi yang terinstal](images/navigation-apps-grid.webp)

| Lakukan ini | Untuk |
| --- | --- |
| Klik sebuah aplikasi | Membukanya, atau membawa jendelanya ke depan. Klik lagi untuk berpindah bergiliran di antara jendelanya |
| Klik tengah sebuah aplikasi | Membuka jendela baru |
| Klik kanan sebuah aplikasi | Menjaganya di dock, mengeluarkannya, atau menutupnya |
| Seret ikon di sepanjang dock | Memindahkannya. Menyeret aplikasi yang sedang berjalan di antara yang lain menjaganya di sana |
| Seret tombol apps ke arah tepi layar lainnya | Memindahkan dock ke sana |
| Klik kanan tombol apps | Mengatur _Position_, _Layout_, _Visibility_, dan _Background_ |
| Klik kanan aplikasi pada grid, atau tekan `Delete` | Menghapus instalasinya |

Beberapa aplikasi merespons klik secara berbeda. Files hanya membawa kembali jendela dari ruang kerja tempat kamu berada dan jika tidak demikian membuka yang baru. Terminal dan Agent selalu membuka jendela lain, meskipun jendela yang diminimalkan kembali terlebih dahulu. Aplikasi yang kamu jaga di dock memudar saat tidak sedang berjalan.

Menu tombol apps, _Appearance_ di menu Omarchy, dan perintah di terminal semuanya mengubah pengaturan yang sama:

| Pengaturan | Apa yang dilakukannya | Di menu Omarchy | Dari terminal |
| --- | --- | --- | --- |
| _Position_ | Memilih tepi layar tempat dock berada | _Appearance > Dock > Position_ | `omarchy dock position left` |
| _Layout_ | Mengatur [layout default](#the-default-layout) | _Appearance > Workspace Layout_ | `omarchy hyprland workspace layout default scrolling` |
| _Visibility_ | Menjaga dock selalu tampil, membuat aplikasi pertama menyembunyikannya, atau menjaganya selalu tersembunyi | _Appearance > Dock > Visibility_ | `omarchy dock visibility always` |
| _Background_ | Menjaga ikon selalu _Glassy_ atau _Clear_ | _Appearance > Dock > Background_ | `omarchy dock background glassy` |

Kecuali kamu mengatur background, ikon-ikon berdiri polos pada ruang kerja kosong, dan pada rak kaca yang mengaburkan apa pun di belakangnya begitu ruang kerja memiliki jendela.

Untuk mematikan dock, gunakan _Appearance > Dock > Visibility > Disable_ atau `omarchy dock visibility off`. Ia kemudian hanya muncul saat jendela diminimalkan, agar kamu bisa mendapatkan jendela itu kembali, kecuali bar memiliki [daftar jendela atau menu bar](09-the-top-bar.md#a-taskbar-or-a-menu-bar).

### Ikon desktop

Desktop polos seperti aslinya. _Appearance > Desktop Icons_ meletakkan ikon di sisi kiri atau kanan, untuk komputer kamu, folder home, documents, disk, network, browser, terminal, settings dan trash. Klik dua kali salah satunya untuk membukanya.

Untuk hanya memiliki beberapa di antaranya, sebutkan yang kamu inginkan, secara berurutan:

```bash
omarchy desktop icons left home documents trash
omarchy desktop icons off
```

### Mengelompokkan jendela

Sebuah grup adalah beberapa jendela yang berbagi satu tile, seperti tab. Kamu mengelompokkan jendela menggunakan `Super + G`. Begitu kamu berada dalam grup, setiap jendela yang kamu buka saat itu aktif akan menjadi milik grup. Kamu bisa berpindah di antara jendela-jendela yang dikelompokkan ini menggunakan `Super + Ctrl + Arrow Left/Right` atau `Super + Alt + 1/2/3/4` untuk pergi langsung ke jendela yang dikelompokkan secara berurutan.

Kamu bisa memindahkan jendela keluar dari pengelompokan dengan `Super + Alt + G` atau membongkar seluruh grup dengan menekan `Super + G` lagi. Terakhir, kamu bisa memindahkan jendela di luar grup ke dalamnya dengan `Super + Alt + Arrows`.

### Mengeluarkan jendela

Kamu bisa mengeluarkan jendela dari alokasi ruang kerjanya dengan `Super + O`. Itu akan menyematkannya sebagai jendela mengambang yang mengikutimu ke ruang kerja mana pun kamu pergi. Bagus untuk pemutar video dan sejenisnya.

![Activity monitor yang dikeluarkan dan mengambang di atas dua jendela yang ditata](images/navigation-popped-window.webp)

### Ruang kerja scratchpad

Ada ruang kerja scratchpad khusus berukuran penuh yang melapisi ruang kerja mana pun yang sedang kamu gunakan. Kamu mengakses apa yang ada di atasnya menggunakan `Super + S`, dan kamu menempatkan jendela di sana menggunakan `Super + Alt + S`.

Ia bekerja dengan baik untuk kontrol atau terminal yang ingin kamu gunakan dengan cepat tanpa meninggalkan ruang kerja saat ini.

### Konsol Quake

Terakhir, ada konsol Quake setengah tinggi yang turun ke atas ruang kerja mana pun yang sedang kamu gunakan. Alihkan dengan `Super + the key above Tab` (grave pada layout US), dan tempatkan jendela di sana menggunakan `Super + Shift + the key above Tab`.

Pertama kali ia dibuka, ia membuka terminal. Jika kamu lebih suka [agent](32-ai.md) default kamu di sana, pilih di bawah _Setup > Keyboard > Qconsole_. Mesin yang diinstal sebelum pengaturan ini ada tetap pada agent sampai kamu mengubahnya.

Saat konsol menampung satu jendela, ia turun sebagai panel yang terpusat alih-alih membentang di layar. Letakkan aplikasi kedua di atasnya dan ia kembali ke lebar penuh, sehingga keduanya memiliki ruang untuk duduk bersebelahan.

Untuk memindahkan jendela dari scratchpad atau konsol, kirim langsung ke ruang kerja lain dengan sesuatu seperti `Super + Shift + 1`.

### Butuh sedikit membiasakan diri!

Butuh sedikit waktu untuk membiasakan diri menavigasi desktop kamu seperti ini, tetapi begitu kamu terbiasa, akan sulit untuk kembali ke pengalaman desktop tradisional yang digerakkan mouse!
