# Navigasi

Semua hal di Omarchy terjadi lewat keyboard — _SEMUA!_ Saat sistem pertama kali menyala, kamu mendapat workspace kosong dengan bar atas dan dock, dan kamu bisa mengklik aplikasi di dock atau logo Omarchy di bar. Tapi cara cepatnya adalah menekan `Super + Space` untuk membuka Menu Omarchy, dan dari sini kamu bisa melakukan hampir semua hal.

Tapi menu Omarchy bahkan tidak dimaksudkan sebagai cara utama untuk mengoperasikan sistem di sebagian besar waktu. Kita bisa lebih cepat dari itu! Semua aplikasi terpenting terikat langsung ke hotkey individual. Kamu membuka terminal dengan `Super + Return` dan browser dengan `Super + Shift + Return`. Coba lakukan satu demi satu, dan kamu akan melihat keajaiban tiling Hyprland bekerja:

 ![navigation-browser-terminal](images/navigation-browser-terminal.webp)

Kamu lalu bisa menekan `Super + J` untuk menumpuknya satu di atas yang lain, bukan berdampingan:

 ![navigation-stacked](images/navigation-stacked.webp)

Tekan `Super + J` lagi untuk mengembalikannya ke posisi berdampingan. Lalu coba `Super + Shift + Arrow Right` saat di browser untuk menukar jendelanya.

Sekarang coba `Super + Shift + T` untuk membuka monitor Activity. Itu akan muncul sebagai jendela mengambang, dengan titlebar untuk menyeretnya dan tombol untuk minimize, maximize, tile, dan menutupnya. Setiap jendela mengambang mendapatkannya, di mana pun letaknya. Kamu bisa membuat jendela itu tiling menggunakan tombol tile-nya atau `Super + T` (dan tekan lagi untuk membuatnya mengambang lagi, karena jendela tiling tidak punya titlebar). Sekarang tekan `Super + Shift + F` untuk membuka file manager. Kamu akan mendapat susunan empat arah yang rapi:

 ![navigation-fourway-tiling](images/navigation-fourway-tiling.webp)

Kamu berpindah di antara jendela yang ingin kamu aktifkan dengan `Super + Arrow`. Ini akan memindahkan fokus dan menggerakkan kursor ke tengah aplikasi baru. Di tepi layar, ia berlanjut ke monitor di sisi tersebut.

Jika kamu menekan `Super + Shift + 2`, kamu akan memindahkan aplikasi yang sedang terfokus ke workspace kedua. `Super + Shift + 1` memindahkannya kembali. (Dan `Super + Shift + Alt + 2` akan memindahkan aplikasi yang sedang terfokus ke workspace kedua tanpa berpindah ke sana).

Dengan lebih dari satu monitor, setiap monitor memiliki workspace 1 sampai 10 sendiri. `Super + 2` menuju workspace kedua dari monitor tempat kamu berada, dan bar atas setiap monitor menampilkan workspace-nya sendiri dan workspace yang sedang ditampilkannya. `Super + Tab` berpindah berurutan melalui workspace di monitor tempat kamu berada. `Super + Shift + Ctrl + Arrows` memindahkan jendela tempat kamu berada ke monitor di arah tersebut, ke workspace yang sedang ditampilkannya, dan `Super + Shift + Alt + Arrows` memindahkan workspace tempat kamu berada ke monitor di arah tersebut, di mana ia mengambil nomor yang sama jika kosong. Sebuah monitor mempertahankan workspace-nya saat kamu mencabutnya: workspace itu bergabung dengan workspace layar lain, diberi nomor setelah yang sudah ada, dan kembali dengan nomor lamanya saat monitor kembali.

Jika kamu menahan `Super` dan menggunakan mouse untuk mengklik jendela, kamu akan bisa mengatur ulang letaknya. Jika kamu menahan `Super` dan menggunakan tombol kanan mouse, kamu bisa mengubah ukuran jendela dengan bebas.

Kamu menutup jendela dengan `Super + W` atau `Super + Q` (dan menutup semua jendela dengan `Ctrl + Alt + Delete`).

Kamu juga bisa masuk layar penuh dengan `Super + F` atau bahkan hanya selebar layar penuh (dengan bar atas tetap tampil) dengan `Super + Alt + F` atau layar penuh di dalam jendela dengan `Super + Ctrl + F` (bagus untuk YouTube!).

### Layout dwindle vs scrolling

Layout default Omarchy disebut dwindle. Layout ini membuat semua jendela yang kamu buka di satu workspace tetap terlihat setiap saat, bahkan jika harus mengecilkannya.

 ![navigation-dwindle-layout](images/navigation-dwindle-layout.webp)

Tapi kamu juga bisa memilih mengubah workspace menjadi layout scrolling di mana jendela berjajar berdampingan, melampaui tepi layar yang terlihat. Atau kamu bisa membuatnya mengambang, di mana jendela tumpang tindih dengan bebas dan kamu menempatkannya sendiri.

Menekan `Super + L` membuat satu workspace menjadi mengambang, menekannya lagi membuatnya menjadi scrolling, dan tekanan ketiga mengembalikannya ke dwindle. `Super + Alt + L` melewatinya dengan urutan sebaliknya. Jendela yang memang mengambang — yang kamu keluarkan dengan `Super + T`, atau aplikasi yang selalu terbuka mengambang — tetap mengambang saat workspace kembali ke tiling. Bar atas menandai workspace tempat kamu berada dengan layout-nya: persegi untuk dwindle, segitiga untuk mengambang, dan lingkaran untuk scrolling. Mengklik tanda itu juga berpindah berurutan melalui layout, begitu pula tombol display di laptop yang memilikinya.

 ![navigation-scrolling-layout](images/navigation-scrolling-layout.webp)

Pilihannya berlaku per workspace, dan menetap. Jadi kamu bisa mempertahankan workspace 1 dengan dwindle untuk browsing dan workspace 2 dengan scrolling untuk kode, dan keduanya akan kembali seperti itu setelah restart.

Jika kamu ingin menggunakan layout scrolling sebagai default, kamu bisa mengaturnya di `~/.config/hypr/looknfeel.lua`:

```lua
hl.config({
  general = {
    layout = "scrolling",
  },
})
```

### Workspace mengambang

Workspace mengambang bekerja seperti desktop tradisional: jendela tumpang tindih, dan kamu menggerakkan serta mengatur ukurannya sendiri. Setiap jendela mendapat titlebar dengan warna tema kamu, dengan tombol untuk minimize, maximize, tile, dan menutup. `Super + M` juga meminimalkan jendela yang terfokus. Jendela yang diminimalkan menunggu di dock; klik aplikasinya untuk membawanya kembali. Klik jendela untuk membawanya ke depan. Ubah ukurannya dari tepi atau sudut mana pun. Klik dua kali titlebar untuk memaksimalkan jendela sembari tetap menampilkan bar atas, dan lagi untuk mendapatkan ukuran lamanya kembali. Chrome dan browser berbasis Chromium lainnya mendapat titlebar yang sama, karena Omarchy mengaturnya untuk menggunakan title bar sistem. Browser yang kamu kembalikan ke frame-nya sendiri melewati titlebar dan menggunakan header-nya sendiri sebagai gantinya; `Super + Alt + F` memaksimalkannya, dan `Super + M` meminimalkannya.

Setiap workspace memiliki dock, dengan aplikasi yang kamu sematkan, semua yang sedang berjalan, dan grid berisi setiap aplikasi di balik tombol apps, yang juga dibuka oleh `Super + Alt + Space` dan _Apps_ di menu Omarchy. Klik kanan aplikasi di grid, atau tekan `Delete`, untuk menghapus instalasinya. Klik aplikasi untuk membukanya, atau untuk membawa jendelanya ke depan; klik lagi untuk berpindah berurutan melalui jendelanya. Files hanya membawa kembali jendela dari workspace tempat kamu berada dan jika tidak ada akan membuka yang baru, dan Terminal dan Agent selalu memulai yang lain, meski jendela yang diminimalkan kembali lebih dulu. Klik tengah membuka jendela baru. Seret ikon di sepanjang dock untuk memindahkannya; menyeret aplikasi yang berjalan ke antara yang lain akan mempertahankannya di sana. Klik kanan untuk mempertahankan aplikasi di dock, mengeluarkannya, atau menutupnya. Dock tetap tampil selama workspace kosong, dan begitu workspace memiliki jendela, ia bersembunyi hingga pointer mencapai tepinya. Jendela fullscreen menyembunyikannya sepenuhnya. Seret tombol apps ke arah tepi lain layar untuk memindahkan dock ke sana. Klik kanan tombol itu untuk _Position_, untuk memilih tepi, _Layout_, untuk mengatur layout default seperti yang dilakukan _Appearance > Workspace Layout_, dan _Visibility_, untuk membuat dock selalu tampil, membuat aplikasi pertama menyembunyikannya, atau membuatnya selalu tersembunyi. `omarchy dock visibility always` mengatur itu dari terminal. Ikon-ikon tampil tanpa latar di workspace kosong, dan di atas rak kaca yang mengaburkan apa pun di belakangnya begitu workspace memiliki jendela; _Background_ di menu yang sama mempertahankannya selalu _Glassy_ atau _Clear_ sebagai gantinya, seperti yang dilakukan _Appearance > Dock > Dock Background_ dan `omarchy dock background glassy`. Posisinya juga ada di bawah _Appearance > Dock > Dock Position_, dan `omarchy dock position left` mengaturnya dari terminal. Aplikasi yang kamu pertahankan di dock tampil pudar selama tidak berjalan. Untuk mematikan dock, gunakan _Appearance > Dock > Dock Visibility > Disable Dock_ atau `omarchy dock visibility off`.

Workspace baru, dan workspace mana pun yang belum kamu beri layout sendiri dengan `Super + L`, menggunakan layout default. Mengubah default akan mengatur ulang setiap workspace tanpa jendela ke layout itu, sementara workspace yang memiliki jendela tetap mempertahankan layout yang dimilikinya. Jendela yang diminimalkan ke dock tetap dihitung sebagai jendela di workspace yang ditinggalkannya. Pilih di bawah _Appearance > Workspace Layout_: Tiling, Floating, atau Scrolling. `omarchy hyprland workspace layout default scrolling` mengaturnya dari terminal.

### Mengelompokkan jendela

Jendela bisa dikelompokkan menggunakan `Super + G`. Begitu kamu berada dalam grup, setiap jendela yang kamu mulai selama grup itu aktif akan termasuk ke dalam grup. Kamu bisa berpindah di antara jendela-jendela yang dikelompokkan ini menggunakan `Super + Ctrl + Arrow Left/Right` atau `Super + Alt + 1/2/3/4` untuk langsung menuju jendela yang dikelompokkan secara berurutan.

Kamu bisa memindahkan jendela keluar dari grup dengan `Super + Alt + G` atau membubarkan seluruh grup dengan menekan `Super + G` lagi. Terakhir, kamu bisa memindahkan jendela di luar grup ke dalamnya dengan `Super + Alt + Arrows`.

### Mengeluarkan jendela

Kamu bisa mengeluarkan jendela dari alokasi workspace-nya dengan `Super + O`. Itu akan menyematkannya sebagai jendela mengambang yang mengikutimu ke workspace mana pun yang kamu tuju. Bagus untuk pemutar video dan semacamnya.

 ![navigation-popped-window](images/navigation-popped-window.webp)

### Workspace scratchpad

Ada workspace scratchpad khusus berukuran penuh yang menimpa workspace apa pun yang sedang kamu gunakan. Kamu mengakses apa yang ada di dalamnya menggunakan `Super + S`, dan kamu menempatkan jendela di sana menggunakan `Super + Alt + S`.

Ini bekerja dengan baik untuk kontrol atau terminal yang ingin kamu gunakan dengan cepat tanpa meninggalkan workspace saat ini.

### Konsol Quake

Terakhir, ada konsol Quake setengah tinggi yang turun ke atas workspace apa pun yang sedang kamu gunakan. Aktif/nonaktifkan dengan `Super + the key above Tab` (grave di layout US), dan tempatkan jendela di sana menggunakan `Super + Shift + the key above Tab`.

Pertama kali dibuka, ia memulai agent default kamu, atau memintamu memilih satu jika kamu belum memilihnya. Selama konsol hanya berisi satu jendela, ia turun sebagai panel di tengah, bukan membentang selebar layar. Tempatkan aplikasi kedua di sana dan ia kembali ke lebar penuh, sehingga keduanya punya ruang untuk duduk berdampingan.

Untuk memindahkan jendela dari scratchpad atau konsol, kirim langsung ke workspace lain dengan sesuatu seperti `Super + Shift + 1`.

### Perlu sedikit membiasakan diri!

Butuh sedikit waktu untuk terbiasa menavigasi desktop seperti ini, tapi begitu terbiasa, akan sulit untuk kembali ke pengalaman desktop tradisional yang digerakkan mouse!
