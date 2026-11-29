# Navigasi

Semua hal di Omarchy terjadi lewat keyboard — _SEMUANYA!_ Saat sistem pertama kali menyala, kamu benar-benar tidak bisa melakukan apa pun hanya dengan mouse. Tapi kamu bisa menekan `Super + Space` untuk memunculkan Omarchy Menu, dan dari sini kamu bisa melakukan hampir segala hal.

Tapi Omarchy Menu bahkan tidak dimaksudkan menjadi cara utama untuk mengoperasikan sistem di sebagian besar waktu. Kita bisa lebih cepat dari itu! Semua aplikasi terpenting terikat langsung ke hotkey tersendiri. Kamu membuka terminal dengan `Super + Return` dan browser dengan `Super + Shift + Return`. Coba lakukan satu demi satu, dan kamu akan melihat keajaiban tiling Hyprland bekerja:

 ![navigation-browser-terminal](images/navigation-browser-terminal.webp)

Lalu kamu bisa menekan `Super + J` untuk menumpuknya satu di atas yang lain, bukan bersebelahan:

 ![navigation-stacked](images/navigation-stacked.webp)

Tekan `Super + J` lagi untuk mengembalikannya ke posisi bersebelahan. Lalu coba `Super + Shift + Arrow Right` saat berada di browser untuk menukar jendelanya.

Sekarang coba `Super + Shift + T` untuk membuka Activity monitor. Itu akan muncul sebagai jendela melayang, dengan titlebar untuk menyeretnya serta tombol untuk meminimalkan, memaksimalkan, men-tiling, dan menutupnya. Setiap jendela melayang mendapatkan satu, di mana pun posisinya. Kamu bisa men-tiling-nya menggunakan tombol tile-nya atau `Super + T` (dan tekan lagi untuk membuatnya melayang lagi, karena jendela yang di-tiling tidak punya titlebar). Sekarang tekan `Super + Shift + F` untuk membuka file manager. Kamu akan memiliki susunan empat arah yang rapi:

 ![navigation-fourway-tiling](images/navigation-fourway-tiling.webp)

Kamu berpindah di antara jendela yang ingin kamu aktifkan dengan `Super + Arrow`. Ini akan memindahkan fokus dan menggerakkan kursor ke tengah aplikasi baru. Di tepi layar, ini berlanjut ke monitor di sisi tersebut.

Jika kamu menekan `Super + Shift + 2`, kamu akan memindahkan aplikasi yang sedang fokus ke workspace kedua. `Super + Shift + 1` memindahkannya kembali. (Dan `Super + Shift + Alt + 2` akan memindahkan aplikasi yang sedang fokus ke workspace kedua tanpa berpindah ke sana).

Dengan lebih dari satu monitor, setiap monitor memiliki workspace 1 sampai 10 sendiri-sendiri. `Super + 2` menuju ke workspace kedua dari monitor tempat kamu berada, dan bilah atas setiap monitor menampilkan workspace-nya sendiri dan workspace yang sedang ditampilkannya. `Super + Tab` berputar melalui workspace di monitor tempat kamu berada. `Super + Shift + Ctrl + Arrows` memindahkan jendela tempat kamu berada ke monitor di arah tersebut, ke workspace yang sedang ditampilkannya, dan `Super + Shift + Alt + Arrows` memindahkan workspace tempat kamu berada ke monitor di arah tersebut, di mana workspace itu mengambil nomor yang sama jika nomornya bebas. Sebuah monitor mempertahankan workspace-nya saat kamu mencabutnya: workspace-workspace itu bergabung ke layar lain, diberi nomor setelah nomor yang sudah dimilikinya, dan kembali dengan nomor lamanya saat monitor itu kembali.

Jika kamu menahan `Super` dan menggunakan mouse untuk mengklik sebuah jendela, kamu akan bisa mengatur ulang posisinya. Jika kamu menahan `Super` dan menggunakan tombol kanan pada mouse, kamu bisa mengubah ukuran jendela dengan bebas.

Kamu menutup jendela dengan `Super + W` atau `Super + Q` (dan menutup semua jendela dengan `Ctrl + Alt + Delete`).

Kamu juga bisa masuk layar penuh dengan `Super + F` atau bahkan hanya selebar penuh (dengan tetap mempertahankan bilah atas) dengan `Super + Alt + F` atau layar penuh di dalam sebuah jendela dengan `Super + Ctrl + F` (bagus untuk YouTube!).

### Tata letak dwindle vs scrolling

Tata letak default Omarchy disebut dwindle. Tata letak ini menjaga semua jendela yang kamu buka di satu workspace tetap terlihat setiap saat, bahkan jika harus mengecilkannya.

 ![navigation-dwindle-layout](images/navigation-dwindle-layout.webp)

Tapi kamu juga bisa memilih untuk mengubah sebuah workspace menjadi tata letak scrolling, di mana jendela berjajar bersebelahan, melampaui tepi layar yang terlihat. Atau kamu bisa membuatnya melayang, di mana jendela bebas tumpang tindih dan kamu menempatkannya sendiri.

Menekan `Super + L` mengubah satu workspace menjadi melayang, menekannya lagi mengubahnya menjadi scrolling, dan tekanan ketiga mengembalikannya ke dwindle. `Super + Alt + L` melewatinya ke arah sebaliknya. Jendela yang memang melayang — jendela yang kamu keluarkan dengan `Super + T`, atau aplikasi yang selalu terbuka melayang — tetap melayang saat workspace itu kembali ke tiling. Bilah atas menandai workspace tempat kamu berada dengan tata letaknya: persegi untuk dwindle, segitiga untuk melayang, dan lingkaran untuk scrolling. Mengklik tanda itu juga memutar tata letaknya, begitu pula tombol display pada laptop yang memilikinya.

 ![navigation-scrolling-layout](images/navigation-scrolling-layout.webp)

Pilihan ini berlaku per workspace, dan tetap bertahan. Jadi kamu bisa mempertahankan workspace 1 pada dwindle untuk browsing dan workspace 2 pada scrolling untuk kode, dan keduanya akan kembali seperti itu setelah restart.

Jika kamu ingin menggunakan tata letak scrolling sebagai default, kamu bisa mengaturnya di `~/.config/hypr/looknfeel.lua`:

```lua
hl.config({
  general = {
    layout = "scrolling",
  },
})
```

### Workspace melayang

Workspace melayang bekerja seperti desktop tradisional: jendela tumpang tindih, dan kamu memindahkan serta mengatur ukurannya sendiri. Setiap jendela mendapatkan titlebar dengan warna tema kamu, dengan tombol untuk meminimalkan, memaksimalkan, men-tiling, dan menutup. `Super + M` juga meminimalkan jendela yang sedang fokus. Jendela yang diminimalkan menunggu di dock; klik aplikasinya untuk membawanya kembali. Klik sebuah jendela untuk membawanya ke depan. Ubah ukurannya dari tepi atau sudut mana pun. Klik ganda sebuah titlebar untuk memaksimalkan jendela sambil tetap mempertahankan bilah atas tetap terlihat, dan klik ganda lagi untuk mendapatkan ukuran lamanya kembali. Chrome dan browser berbasis Chromium lainnya, Disks dan Document Viewer melewati titlebar dan menggunakan header mereka sendiri sebagai gantinya; `Super + Alt + F` memaksimalkannya, dan `Super + M` meminimalkannya.

Setiap workspace memiliki dock, dengan aplikasi yang kamu sematkan, semua yang sedang berjalan, dan grid berisi setiap aplikasi di belakang tombol apps, yang juga dibuka oleh `Super + Alt + Space` dan _Apps_ di Omarchy Menu. Klik kanan sebuah aplikasi di grid, atau tekan `Delete`, untuk menghapus instalasinya. Klik sebuah aplikasi untuk membukanya, atau untuk membawa jendelanya ke depan; klik lagi untuk berputar melalui jendela-jendelanya. Files hanya membawa kembali jendela dari workspace tempat kamu berada dan jika tidak ada akan membuka yang baru, dan Terminal dan Agent selalu membuka yang lain, meskipun jendela yang diminimalkan akan kembali lebih dulu. Klik tengah membuka jendela baru. Seret ikon di sepanjang dock untuk memindahkannya; menyeret aplikasi yang sedang berjalan di antara aplikasi lainnya akan mempertahankannya di sana. Klik kanan untuk mempertahankan sebuah aplikasi di dock, mengeluarkannya, atau menutupnya. Dock tetap muncul saat workspace kosong, dan begitu workspace memiliki jendela, dock itu bersembunyi sampai pointer mencapai tepinya. Jendela layar penuh menyembunyikannya sepenuhnya. Seret tombol apps ke arah tepi layar lain untuk memindahkan dock ke sana. Klik kanan tombol itu untuk _Position_, untuk memilih tepi, _Layout_, untuk mengatur tata letak default seperti yang dilakukan _Appearance > Workspace Layout_, dan _Visibility_, untuk menjaga dock selalu menyala, membuat aplikasi pertama menyembunyikannya, atau menjaganya selalu tersembunyi. `omarchy dock visibility always` mengatur itu dari terminal. Posisinya juga ada di bawah _Appearance > Dock > Dock Position_, dan `omarchy dock position left` mengaturnya dari terminal. Aplikasi yang kamu pertahankan di dock memudar saat tidak sedang berjalan. Untuk membatasi dock hanya pada workspace melayang, gunakan _Appearance > Dock > Dock Only on Floating_ atau `omarchy dock tiling off`.

Workspace baru, dan workspace mana pun yang belum kamu beri tata letaknya sendiri dengan `Super + L`, menggunakan tata letak default. Mengubah default akan mengatur ulang setiap workspace tanpa jendela ke tata letak itu, sementara workspace yang memiliki jendela di dalamnya mempertahankan tata letak yang dimilikinya. Jendela yang diminimalkan ke dock tetap dihitung sebagai jendela di workspace yang ditinggalkannya. Pilih tata letak itu di bawah _Appearance > Workspace Layout_: Tiling, Floating, atau Scrolling. `omarchy hyprland workspace layout default scrolling` mengaturnya dari terminal.

### Mengelompokkan jendela

Jendela bisa dikelompokkan menggunakan `Super + G`. Begitu kamu berada di dalam sebuah grup, setiap jendela yang kamu buka saat grup itu aktif akan menjadi bagian dari grup tersebut. Kamu bisa berpindah di antara jendela-jendela yang dikelompokkan ini menggunakan `Super + Ctrl + Arrow Left/Right` atau `Super + Alt + 1/2/3/4` untuk langsung menuju ke jendela yang dikelompokkan secara berurutan.

Kamu bisa mengeluarkan sebuah jendela dari pengelompokan dengan `Super + Alt + G` atau membongkar seluruh grup dengan menekan `Super + G` lagi. Terakhir, kamu bisa memindahkan jendela di luar grup ke dalamnya dengan `Super + Alt + Arrows`.

### Mengeluarkan jendela

Kamu bisa mengeluarkan sebuah jendela dari alokasi workspace-nya dengan `Super + O`. Itu akan menyematkannya sebagai jendela melayang yang mengikutimu ke workspace mana pun yang kamu tuju. Bagus untuk pemutar video dan semacamnya.

 ![navigation-popped-window](images/navigation-popped-window.webp)

### Workspace scratchpad

Ada workspace scratchpad khusus berukuran penuh yang melapisi workspace apa pun yang sedang kamu gunakan. Kamu mengakses apa yang ada di dalamnya menggunakan `Super + S`, dan kamu menempatkan jendela di sana menggunakan `Super + Alt + S`.

Ini bekerja dengan baik untuk kontrol atau terminal yang ingin kamu ajak berinteraksi dengan cepat tanpa meninggalkan workspace saat ini.

### Konsol Quake

Terakhir, ada konsol Quake setengah tinggi yang turun menutupi workspace apa pun yang sedang kamu gunakan. Aktif/nonaktifkan dengan `Super + the key above Tab` (grave pada layout AS), dan tempatkan jendela di sana menggunakan `Super + Shift + the key above Tab`.

Pertama kali dibuka, konsol ini membuka agent default kamu, atau memintamu memilih satu jika kamu belum memilihnya. Saat konsol menampung satu jendela, konsol itu turun sebagai panel di tengah, bukan membentang selebar layar. Taruh aplikasi kedua di dalamnya dan konsol itu kembali ke lebar penuh, sehingga keduanya punya ruang untuk duduk bersebelahan.

Untuk memindahkan jendela keluar dari scratchpad maupun konsol, kirim langsung ke workspace lain dengan sesuatu seperti `Super + Shift + 1`.

### Butuh waktu untuk terbiasa!

Butuh sedikit waktu untuk terbiasa menavigasi desktop kamu seperti ini, tapi begitu kamu terbiasa, akan sulit untuk kembali ke pengalaman desktop tradisional yang digerakkan mouse!
