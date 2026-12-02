# Navigasi

Semuanya di Omarchy terjadi lewat keyboard — _SEMUANYA!_ Saat sistem pertama kali menyala, Anda benar-benar tidak bisa melakukan apa pun hanya dengan mouse. Namun Anda bisa menekan `Super + Space` untuk memunculkan Menu Omarchy dan dari sini Anda bisa melakukan hampir semuanya.

Namun menu Omarchy bahkan tidak dimaksudkan sebagai cara utama untuk mengoperasikan sistem hampir sepanjang waktu. Kita bisa lebih cepat dari itu! Semua aplikasi yang paling penting terikat langsung ke hotkey individual. Anda memulai terminal dengan `Super + Return` dan browser dengan `Super + Shift + Return`. Coba lakukan satu demi satu, dan Anda akan melihat keajaiban tiling Hyprland beraksi:

 ![navigation-browser-terminal](images/navigation-browser-terminal.webp)

Lalu Anda bisa menekan `Super + J` untuk menumpuknya satu di atas yang lain, bukan bersebelahan:

 ![navigation-stacked](images/navigation-stacked.webp)

Tekan `Super + J` lagi untuk mengembalikannya ke posisi bersebelahan. Lalu coba `Super + Shift + Arrow Right` saat berada di browser untuk menukar jendelanya.

Sekarang coba `Super + Shift + T` untuk memulai monitor Activity. Itu akan muncul sebagai jendela melayang, dengan titlebar untuk menyeretnya serta tombol untuk meminimalkan, memaksimalkan, men-tiling, dan menutupnya. Setiap jendela melayang mendapatkannya, di mana pun jendela itu berada. Anda bisa men-tiling-nya menggunakan tombol tile-nya atau `Super + T` (dan tekan lagi untuk membuatnya melayang lagi, karena jendela yang di-tiling tidak memiliki titlebar). Sekarang tekan `Super + Shift + F` untuk membuka file manager. Anda akan memiliki susunan empat arah yang rapi:

 ![navigation-fourway-tiling](images/navigation-fourway-tiling.webp)

Anda bernavigasi di antara jendela yang ingin Anda aktifkan dengan `Super + Arrow`. Ini akan mengalihkan fokus dan memindahkan kursor ke tengah aplikasi baru. Di tepi layar, ini berlanjut ke monitor di sisi tersebut.

Jika Anda menekan `Super + Shift + 2`, Anda akan memindahkan aplikasi yang sedang terfokus ke workspace kedua. `Super + Shift + 1` memindahkannya kembali. (Dan `Super + Shift + Alt + 2` akan memindahkan aplikasi yang sedang terfokus ke workspace kedua tanpa beralih ke sana).

Dengan lebih dari satu monitor, setiap monitor memiliki workspace 1 sampai 10 sendiri. `Super + 2` menuju ke workspace kedua dari monitor tempat Anda berada, dan bar atas setiap monitor menampilkan workspace-nya sendiri serta workspace yang sedang ditampilkannya. `Super + Tab` berputar melalui workspace di monitor tempat Anda berada. `Super + Shift + Ctrl + Arrows` memindahkan jendela tempat Anda berada ke monitor ke arah tersebut, ke workspace yang sedang ditampilkannya, dan `Super + Shift + Alt + Arrows` memindahkan workspace tempat Anda berada ke monitor ke arah tersebut, di mana workspace itu mengambil nomor yang sama jika nomor tersebut kosong. Sebuah monitor tetap menyimpan workspace-nya saat Anda mencabutnya: workspace-workspace itu bergabung ke layar lain, diberi nomor setelah workspace yang sudah dimilikinya, dan kembali dengan nomor lamanya saat monitor tersebut kembali.

Jika Anda menahan `Super` dan menggunakan mouse untuk mengklik sebuah jendela, Anda akan bisa mengatur ulang letaknya. Jika Anda menahan `Super` dan menggunakan tombol kanan pada mouse, Anda bisa mengubah ukuran jendela dengan bebas.

Anda menutup jendela dengan `Super + W` atau `Super + Q` (dan menutup semua jendela dengan `Ctrl + Alt + Delete`).

Anda juga bisa masuk ke layar penuh dengan `Super + F` atau bahkan hanya selebar layar penuh (dengan bar atas tetap terlihat) dengan `Super + Alt + F` atau layar penuh di dalam sebuah jendela dengan `Super + Ctrl + F` (bagus untuk YouTube!).

### Tata letak dwindle vs scrolling

Tata letak default Omarchy disebut dwindle. Tata letak ini membuat semua jendela yang Anda buka di satu workspace tetap terlihat setiap saat, bahkan jika harus memperkecilnya.

 ![navigation-dwindle-layout](images/navigation-dwindle-layout.webp)

Namun Anda juga bisa memilih untuk mengubah sebuah workspace menjadi tata letak scrolling, di mana jendela berjajar bersebelahan, melampaui tepi layar yang terlihat. Atau Anda bisa membuatnya melayang, di mana jendela bebas tumpang-tindih dan Anda menempatkannya sendiri.

Menekan `Super + L` mengubah satu workspace menjadi melayang, menekannya lagi mengubahnya menjadi scrolling, dan tekanan ketiga mengembalikannya ke dwindle. `Super + Alt + L` melewatinya ke arah sebaliknya. Jendela yang memang melayang — jendela yang Anda keluarkan dengan `Super + T`, atau aplikasi yang selalu terbuka melayang — tetap melayang saat workspace kembali ke tiling. Bar atas menandai workspace tempat Anda berada dengan tata letaknya: persegi untuk dwindle, segitiga untuk melayang, dan lingkaran untuk scrolling. Mengklik tanda itu juga mengganti tata letaknya secara bergilir, begitu pula tombol display pada laptop yang memilikinya.

 ![navigation-scrolling-layout](images/navigation-scrolling-layout.webp)

Pilihan ini berlaku per workspace, dan tetap dipertahankan. Jadi Anda bisa mempertahankan workspace 1 pada dwindle untuk browsing dan workspace 2 pada scrolling untuk kode, dan keduanya akan kembali seperti itu setelah restart.

Jika Anda ingin menggunakan tata letak scrolling sebagai default, Anda bisa mengaturnya di `~/.config/hypr/looknfeel.lua`:

```lua
hl.config({
  general = {
    layout = "scrolling",
  },
})
```

### Workspace melayang

Workspace melayang bekerja seperti desktop tradisional: jendela tumpang-tindih, dan Anda memindahkan serta mengubah ukurannya sendiri. Setiap jendela mendapatkan titlebar dengan warna tema Anda, dengan tombol untuk meminimalkan, memaksimalkan, men-tiling, dan menutup. `Super + M` juga meminimalkan jendela yang terfokus. Jendela yang diminimalkan menunggu di dock; klik aplikasinya untuk membawanya kembali. Klik sebuah jendela untuk membawanya ke depan. Ubah ukurannya dari tepi atau sudut mana pun. Klik dua kali sebuah titlebar untuk memaksimalkan jendela sambil tetap menjaga bar atas tetap terlihat, dan klik dua kali lagi untuk mendapatkan kembali ukuran lamanya. Chrome dan browser berbasis Chromium lainnya, Disks dan Document Viewer melewati titlebar dan menggunakan header mereka sendiri sebagai gantinya; `Super + Alt + F` memaksimalkannya, dan `Super + M` meminimalkannya.

Setiap workspace memiliki dock, dengan aplikasi yang Anda sematkan, semua yang sedang berjalan, dan grid berisi setiap aplikasi di balik tombol apps, yang juga dibuka oleh `Super + Alt + Space` dan _Apps_ di menu Omarchy. Klik kanan sebuah aplikasi di grid, atau tekan `Delete`, untuk menghapus instalasinya. Klik sebuah aplikasi untuk membukanya, atau untuk membawa jendelanya ke depan; klik lagi untuk berputar melalui jendela-jendelanya. Files hanya membawa kembali jendela dari workspace tempat Anda berada dan selain itu membuka jendela baru, dan Terminal dan Agent selalu memulai yang lain, meskipun jendela yang diminimalkan akan kembali lebih dulu. Klik tengah membuka jendela baru. Seret sebuah ikon di sepanjang dock untuk memindahkannya; menyeret aplikasi yang sedang berjalan di antara aplikasi lainnya akan mempertahankannya di sana. Klik kanan untuk mempertahankan sebuah aplikasi di dock, mengeluarkannya, atau menutupnya. Dock tetap muncul selama workspace kosong, dan begitu workspace memiliki jendela, dock bersembunyi sampai pointer mencapai tepinya. Jendela layar penuh menyembunyikannya sepenuhnya. Seret tombol apps ke arah tepi layar lain untuk memindahkan dock ke sana. Klik kanan tombol itu untuk _Position_, untuk memilih tepi, _Layout_, untuk mengatur tata letak default sebagaimana dilakukan _Appearance > Workspace Layout_, dan _Visibility_, untuk membuat dock selalu muncul, membuat aplikasi pertama menyembunyikannya, atau membuatnya selalu tersembunyi. `omarchy dock visibility always` mengaturnya dari terminal. Ikon-ikon berdiri tanpa latar pada workspace kosong, dan pada rak kaca yang mengaburkan apa pun di belakangnya begitu workspace memiliki jendela; _Background_ di menu yang sama membuat ikon-ikon selalu _Glassy_ atau _Clear_ sebagai gantinya, sebagaimana dilakukan _Appearance > Dock > Dock Background_ dan `omarchy dock background glassy`. Posisinya juga berada di bawah _Appearance > Dock > Dock Position_, dan `omarchy dock position left` mengaturnya dari terminal. Aplikasi yang Anda pertahankan di dock akan tampak pudar selama tidak berjalan. Untuk mematikan dock, gunakan _Appearance > Dock > Dock Visibility > Disable Dock_ atau `omarchy dock visibility off`.

Workspace baru, dan workspace mana pun yang belum Anda beri tata letaknya sendiri dengan `Super + L`, menggunakan tata letak default. Mengubah default akan mengatur ulang setiap workspace tanpa jendela ke tata letak tersebut, sedangkan workspace yang memiliki jendela tetap mempertahankan tata letak yang dimilikinya. Jendela yang diminimalkan ke dock tetap dihitung sebagai jendela pada workspace yang ditinggalkannya. Pilih tata letak itu di bawah _Appearance > Workspace Layout_: Tiling, Floating, atau Scrolling. `omarchy hyprland workspace layout default scrolling` mengaturnya dari terminal.

### Mengelompokkan jendela

Jendela bisa dikelompokkan menggunakan `Super + G`. Begitu Anda berada di dalam sebuah grup, setiap jendela yang Anda mulai selama grup itu aktif akan menjadi bagian dari grup tersebut. Anda bisa berpindah di antara jendela-jendela yang dikelompokkan ini menggunakan `Super + Ctrl + Arrow Left/Right` atau `Super + Alt + 1/2/3/4` untuk langsung menuju ke jendela yang dikelompokkan secara berurutan.

Anda bisa memindahkan sebuah jendela keluar dari pengelompokan dengan `Super + Alt + G` atau membongkar seluruh grup dengan menekan `Super + G` lagi. Terakhir, Anda bisa memindahkan jendela di luar grup ke dalamnya dengan `Super + Alt + Arrows`.

### Mengeluarkan jendela

Anda bisa mengeluarkan sebuah jendela dari alokasi workspace-nya dengan `Super + O`. Itu akan menyematkannya sebagai jendela melayang yang mengikuti Anda ke workspace mana pun yang Anda tuju. Bagus untuk pemutar video dan semacamnya.

 ![navigation-popped-window](images/navigation-popped-window.webp)

### Workspace scratchpad

Ada workspace scratchpad khusus berukuran penuh yang melapisi workspace apa pun yang sedang Anda gunakan. Anda mengakses apa yang ada di dalamnya menggunakan `Super + S`, dan Anda menempatkan jendela di sana menggunakan `Super + Alt + S`.

Ini bekerja dengan baik untuk kontrol atau terminal yang ingin Anda gunakan dengan cepat tanpa meninggalkan workspace saat ini.

### Konsol Quake

Terakhir, ada konsol Quake setengah tinggi yang turun menutupi workspace apa pun yang sedang Anda gunakan. Aktif/nonaktifkan dengan `Super + the key above Tab` (grave pada layout US), dan tempatkan sebuah jendela di sana menggunakan `Super + Shift + the key above Tab`.

Pertama kali dibuka, konsol ini memulai agent default Anda, atau meminta Anda memilih satu jika Anda belum memilihnya. Selama konsol hanya berisi satu jendela, konsol ini turun sebagai panel di tengah, bukan membentang selebar layar. Taruh aplikasi kedua di dalamnya dan konsol ini kembali ke lebar penuh, sehingga keduanya memiliki ruang untuk duduk bersebelahan.

Untuk memindahkan jendela keluar dari scratchpad atau konsol, kirim jendela itu langsung ke workspace lain dengan sesuatu seperti `Super + Shift + 1`.

### Perlu sedikit membiasakan diri!

Butuh sedikit waktu untuk membiasakan diri bernavigasi di desktop Anda seperti ini, tetapi begitu Anda terbiasa, akan sulit untuk kembali ke pengalaman desktop tradisional yang digerakkan mouse!
