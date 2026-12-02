# Navigasi

Segala sesuatu di Omarchy terjadi lewat keyboard — _SEGALANYA!_ Saat sistem pertama kali menyala, kamu benar-benar tidak bisa melakukan apa pun hanya dengan mouse. Tapi kamu bisa menekan `Super + Space` untuk memunculkan Menu Omarchy dan dari sini kamu bisa melakukan hampir segala hal.

Namun menu Omarchy bahkan tidak dimaksudkan menjadi cara utama untuk mengoperasikan sistem hampir sepanjang waktu. Kita bisa lebih cepat dari itu! Semua aplikasi terpenting terikat langsung ke hotkey tersendiri. Kamu memulai terminal dengan `Super + Return` dan browser dengan `Super + Shift + Return`. Coba lakukan satu demi satu, dan kamu akan melihat keajaiban tiling Hyprland beraksi:

 ![navigation-browser-terminal](images/navigation-browser-terminal.webp)

Lalu kamu bisa menekan `Super + J` untuk menumpuknya satu di atas yang lain, bukan bersebelahan:

 ![navigation-stacked](images/navigation-stacked.webp)

Tekan `Super + J` lagi untuk mengembalikannya ke posisi bersebelahan. Lalu coba `Super + Shift + Arrow Right` saat berada di browser untuk menukar jendelanya.

Sekarang coba `Super + Shift + T` untuk memulai monitor Activity. Itu akan muncul sebagai jendela floating, dengan titlebar untuk menyeretnya dan tombol untuk meminimalkan, memaksimalkan, men-tile, dan menutupnya. Setiap jendela floating mendapatkan titlebar, di mana pun ia berada. Kamu bisa men-tile-nya menggunakan tombol tile-nya atau `Super + T` (dan tekan lagi untuk membuatnya floating lagi, karena jendela yang di-tile tidak punya titlebar). Sekarang tekan `Super + Shift + F` untuk membuka manajer file. Kamu akan mendapatkan susunan empat arah yang rapi:

 ![navigation-fourway-tiling](images/navigation-fourway-tiling.webp)

Kamu berpindah di antara jendela yang ingin kamu aktifkan dengan `Super + Arrow`. Ini akan mengalihkan fokus dan memindahkan kursor ke tengah aplikasi baru. Di tepi layar, perpindahan berlanjut ke monitor di sisi tersebut.

Jika kamu menekan `Super + Shift + 2`, kamu akan memindahkan aplikasi yang sedang difokuskan ke workspace kedua. `Super + Shift + 1` memindahkannya kembali. (Dan `Super + Shift + Alt + 2` akan memindahkan aplikasi yang sedang difokuskan ke workspace kedua tanpa berpindah ke sana).

Dengan lebih dari satu monitor, setiap monitor memiliki workspace 1 sampai 10 sendiri. `Super + 2` menuju ke workspace kedua dari monitor tempat kamu berada, dan bilah atas setiap monitor menampilkan workspace-nya sendiri dan workspace yang sedang ditampilkannya. `Super + Tab` bergilir melewati workspace di monitor tempat kamu berada. `Super + Shift + Ctrl + Arrows` memindahkan jendela tempat kamu berada ke monitor ke arah tersebut, ke workspace yang sedang ditampilkannya, dan `Super + Shift + Alt + Arrows` memindahkan workspace tempat kamu berada ke monitor ke arah tersebut, di mana ia mengambil nomor yang sama jika nomor itu kosong. Sebuah monitor tetap menyimpan workspace-nya saat kamu mencabutnya: workspace itu bergabung dengan workspace layar lain, diberi nomor setelah nomor yang sudah dimilikinya, dan kembali dengan nomor lamanya saat monitor itu kembali.

Jika kamu menahan `Super` dan menggunakan mouse untuk mengklik sebuah jendela, kamu akan bisa mengatur ulang letaknya. Jika kamu menahan `Super` dan menggunakan tombol kanan pada mouse, kamu bisa mengubah ukuran jendela dengan bebas.

Kamu menutup jendela dengan `Super + W` atau `Super + Q` (dan menutup semua jendela dengan `Ctrl + Alt + Delete`).

Kamu juga bisa masuk ke layar penuh dengan `Super + F` atau bahkan hanya selebar layar penuh (dengan tetap mempertahankan bilah atas) dengan `Super + Alt + F` atau layar penuh di dalam sebuah jendela dengan `Super + Ctrl + F` (bagus untuk YouTube!).

### Layout dwindle vs scrolling

Layout default Omarchy disebut dwindle. Layout ini membuat semua jendela yang kamu buka di satu workspace tetap terlihat setiap saat, sekalipun ia harus mengecilkannya.

 ![navigation-dwindle-layout](images/navigation-dwindle-layout.webp)

Namun kamu juga bisa memilih untuk mengubah sebuah workspace menjadi layout scrolling, di mana jendela berbaris bersebelahan, melampaui tepi layar yang terlihat. Atau kamu bisa membuatnya floating, di mana jendela saling tumpang tindih dengan bebas dan kamu menempatkannya sendiri.

Menekan `Super + L` membuat satu workspace menjadi floating, menekannya lagi membuatnya menjadi scrolling, dan tekanan ketiga mengembalikannya ke dwindle. `Super + Alt + L` melewatinya ke arah sebaliknya. Jendela yang memang floating — jendela yang kamu keluarkan dengan `Super + T`, atau aplikasi yang selalu terbuka dalam keadaan floating — tetap floating saat workspace kembali ke tiling. Bilah atas menandai workspace tempat kamu berada dengan layout-nya: persegi untuk dwindle, segitiga untuk floating, dan lingkaran untuk scrolling. Mengklik tanda itu juga menggilir layout-nya, begitu juga tombol display pada laptop yang memilikinya.

 ![navigation-scrolling-layout](images/navigation-scrolling-layout.webp)

Pilihan ini berlaku per workspace, dan tetap dipertahankan. Jadi kamu bisa mempertahankan workspace 1 pada dwindle untuk browsing dan workspace 2 pada scrolling untuk kode, dan keduanya akan kembali seperti itu setelah restart.

Jika kamu ingin menggunakan layout scrolling sebagai default, kamu bisa mengaturnya di `~/.config/hypr/looknfeel.lua`:

```lua
hl.config({
  general = {
    layout = "scrolling",
  },
})
```

### Workspace floating

Workspace floating bekerja seperti desktop tradisional: jendela saling tumpang tindih, dan kamu memindahkan serta mengatur ukurannya sendiri. Setiap jendela mendapatkan titlebar dengan warna tema kamu, dengan tombol untuk meminimalkan, memaksimalkan, men-tile, dan menutup. `Super + M` juga meminimalkan jendela yang sedang difokuskan. Jendela yang diminimalkan menunggu di dock; klik aplikasinya untuk membawanya kembali. Klik sebuah jendela untuk membawanya ke depan. Ubah ukurannya dari tepi atau sudut mana pun. Klik dua kali titlebar untuk memaksimalkan jendela sambil tetap mempertahankan bilah atas agar tetap terlihat, dan klik dua kali lagi untuk mendapatkan ukuran lamanya kembali. Chrome dan browser berbasis Chromium lainnya, Disks dan Document Viewer melewatkan titlebar dan menggunakan header mereka sendiri sebagai gantinya; `Super + Alt + F` memaksimalkannya, dan `Super + M` meminimalkannya.

Setiap workspace memiliki dock, dengan aplikasi yang kamu sematkan, semua yang sedang berjalan, dan kisi semua aplikasi di balik tombol aplikasi, yang juga dibuka oleh `Super + Alt + Space` dan _Aplikasi_ di menu Omarchy. Klik kanan sebuah aplikasi di kisi, atau tekan `Delete`, untuk menghapus instalasinya. Klik sebuah aplikasi untuk membukanya, atau untuk membawa jendelanya ke depan; klik lagi untuk bergilir melewati jendela-jendelanya. Files hanya membawa kembali jendela dari workspace tempat kamu berada dan jika tidak ada akan membuka jendela baru, dan Terminal dan Agent selalu memulai jendela lain, meskipun jendela yang diminimalkan akan kembali terlebih dahulu. Klik tengah membuka jendela baru. Seret ikon di sepanjang dock untuk memindahkannya; menyeret aplikasi yang sedang berjalan ke antara aplikasi lain akan mempertahankannya di sana. Klik kanan untuk mempertahankan aplikasi di dock, mengeluarkannya, atau menutupnya. Dock tetap muncul selagi workspace kosong, dan setelah workspace memiliki jendela, dock bersembunyi sampai penunjuk mencapai tepinya. Jendela layar penuh menyembunyikannya sepenuhnya. Seret tombol aplikasi ke tepi layar lain untuk memindahkan dock ke sana. Klik kanan tombol itu untuk _Posisi_, untuk memilih tepi, _Layout_, untuk mengatur layout default sebagaimana dilakukan _Tampilan > Layout Workspace_, dan _Visibilitas_, untuk membuat dock selalu aktif, membuat aplikasi pertama menyembunyikannya, atau membuatnya selalu tersembunyi. `omarchy dock visibility always` mengatur itu dari terminal. Ikon-ikon itu berdiri di rak kaca yang memburamkan apa pun di belakangnya; _Latar > Transparan_ di menu yang sama membiarkannya polos saja sebagai gantinya, sebagaimana dilakukan _Tampilan > Dock > Latar Dock > Dock Transparan_ dan `omarchy dock background none`. Posisi itu juga ada di bawah _Tampilan > Dock > Posisi Dock_, dan `omarchy dock position left` mengaturnya dari terminal. Aplikasi yang kamu pertahankan di dock memudar selagi tidak berjalan. Untuk mematikan dock, gunakan _Tampilan > Dock > Visibilitas Dock > Nonaktifkan Dock_ atau `omarchy dock visibility off`.

Workspace baru, dan workspace mana pun yang belum kamu beri layout sendiri dengan `Super + L`, menggunakan layout default. Mengubah default akan mengatur ulang setiap workspace tanpa jendela ke layout itu, sedangkan workspace yang memiliki jendela tetap mempertahankan layout yang dimilikinya. Jendela yang diminimalkan ke dock tetap dihitung sebagai jendela di workspace yang ditinggalkannya. Pilih layout itu di bawah _Tampilan > Layout Workspace_: Tiling, Floating, atau Scrolling. `omarchy hyprland workspace layout default scrolling` mengaturnya dari terminal.

### Mengelompokkan jendela

Jendela bisa dikelompokkan menggunakan `Super + G`. Setelah kamu berada di dalam sebuah grup, setiap jendela yang kamu mulai selagi grup itu aktif akan menjadi bagian dari grup tersebut. Kamu bisa berpindah di antara jendela-jendela yang dikelompokkan ini menggunakan `Super + Ctrl + Arrow Left/Right` atau `Super + Alt + 1/2/3/4` untuk langsung menuju jendela yang dikelompokkan secara berurutan.

Kamu bisa memindahkan jendela keluar dari pengelompokan dengan `Super + Alt + G` atau membongkar seluruh grup dengan menekan `Super + G` lagi. Terakhir, kamu bisa memindahkan jendela di luar grup ke dalamnya dengan `Super + Alt + Arrows`.

### Mengeluarkan jendela

Kamu bisa mengeluarkan jendela dari alokasi workspace-nya dengan `Super + O`. Itu akan menyematkannya sebagai jendela floating yang mengikutimu ke workspace mana pun yang kamu tuju. Bagus untuk pemutar video dan sejenisnya.

 ![navigation-popped-window](images/navigation-popped-window.webp)

### Workspace scratchpad

Ada workspace scratchpad khusus berukuran penuh yang menutupi workspace apa pun yang sedang kamu gunakan. Kamu mengakses apa yang ada di dalamnya menggunakan `Super + S`, dan kamu menempatkan jendela di sana menggunakan `Super + Alt + S`.

Ini bekerja dengan baik untuk kontrol atau terminal yang ingin kamu ajak berinteraksi dengan cepat tanpa meninggalkan workspace saat ini.

### Konsol Quake

Terakhir, ada konsol Quake setengah tinggi yang muncul turun menutupi workspace apa pun yang sedang kamu gunakan. Aktif/nonaktifkan dengan `Super + tombol di atas Tab` (grave pada layout US), dan tempatkan jendela di sana menggunakan `Super + Shift + tombol di atas Tab`.

Saat pertama kali dibuka, konsol ini memulai agent default kamu, atau memintamu memilih salah satu jika kamu belum memilihnya. Selagi konsol hanya berisi satu jendela, ia muncul turun sebagai panel di tengah, bukan membentang selebar layar. Taruh aplikasi kedua di dalamnya dan ia kembali ke lebar penuh, sehingga keduanya punya ruang untuk duduk bersebelahan.

Untuk memindahkan jendela dari scratchpad atau konsol, kirim langsung ke workspace lain dengan sesuatu seperti `Super + Shift + 1`.

### Butuh waktu untuk terbiasa!

Butuh sedikit waktu untuk terbiasa menavigasi desktop kamu seperti ini, tapi setelah kamu terbiasa, akan sulit untuk kembali ke pengalaman desktop tradisional yang digerakkan mouse!
