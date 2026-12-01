# Navigasi

Segala sesuatu di Omarchy terjadi lewat keyboard — _SEMUANYA!_ Saat sistem pertama kali menyala, kamu benar-benar tidak bisa melakukan apa pun hanya dengan mouse. Tapi kamu bisa menekan `Super + Space` untuk memunculkan Menu Omarchy dan dari sini kamu bisa melakukan hampir segala hal.

Tapi menu Omarchy bahkan tidak dimaksudkan menjadi cara utama untuk mengoperasikan sistem sebagian besar waktu. Kita bisa lebih cepat dari itu! Semua aplikasi terpenting terikat langsung ke hotkey tersendiri. Kamu memulai terminal dengan `Super + Return` dan browser dengan `Super + Shift + Return`. Coba lakukan satu demi satu, dan kamu akan melihat keajaiban tiling Hyprland beraksi:

 ![navigation-browser-terminal](images/navigation-browser-terminal.webp)

Lalu kamu bisa menekan `Super + J` untuk menumpuknya satu di atas yang lain, bukan bersebelahan:

 ![navigation-stacked](images/navigation-stacked.webp)

Tekan `Super + J` lagi untuk mengembalikannya ke posisi bersebelahan. Lalu coba `Super + Shift + Arrow Right` saat berada di browser untuk menukar jendelanya.

Sekarang coba `Super + Shift + T` untuk memulai monitor Activity. Itu akan muncul sebagai jendela floating, dengan titlebar untuk menyeretnya dan tombol-tombol untuk minimize, maximize, tile, dan menutupnya. Setiap jendela floating mendapatkannya, di mana pun ia berada. Kamu bisa men-tile-nya menggunakan tombol tile-nya atau `Super + T` (dan tekan itu lagi untuk membuatnya floating lagi, karena jendela yang di-tile tidak punya titlebar). Sekarang tekan `Super + Shift + F` untuk membuka file manager. Kamu akan punya pengaturan empat arah yang rapi:

 ![navigation-fourway-tiling](images/navigation-fourway-tiling.webp)

Kamu berpindah di antara jendela yang ingin kamu aktifkan dengan `Super + Arrow`. Ini akan memindahkan fokus dan menggerakkan kursor ke tengah aplikasi baru. Di tepi layar, ini akan berlanjut ke monitor di sisi tersebut.

Jika kamu menekan `Super + Shift + 2`, kamu akan memindahkan aplikasi yang sedang fokus ke workspace kedua. `Super + Shift + 1` memindahkannya kembali. (Dan `Super + Shift + Alt + 2` akan memindahkan aplikasi yang sedang fokus ke workspace kedua tanpa berpindah ke sana).

Dengan lebih dari satu monitor, setiap monitor memiliki workspace 1 sampai 10 sendiri. `Super + 2` pergi ke workspace kedua dari monitor tempat kamu berada, dan bar atas setiap monitor menunjukkan workspace-nya sendiri dan workspace yang sedang ditampilkannya. `Super + Tab` berputar melalui workspace-workspace di monitor tempat kamu berada. `Super + Shift + Ctrl + Arrows` memindahkan jendela tempat kamu berada ke monitor ke arah tersebut, ke workspace yang sedang ditampilkannya, dan `Super + Shift + Alt + Arrows` memindahkan workspace tempat kamu berada ke monitor ke arah tersebut, di mana ia mengambil nomor yang sama jika bebas. Sebuah monitor mempertahankan workspace-nya saat kamu mencabutnya: workspace-workspace itu bergabung dengan workspace layar lain, dinomori setelah workspace yang sudah dimilikinya, dan kembali dengan nomor lamanya saat monitor kembali.

Jika kamu menahan `Super` dan menggunakan mouse untuk mengklik sebuah jendela, kamu akan bisa mengatur ulang tempatnya. Jika kamu menahan `Super` dan menggunakan tombol kanan pada mouse, kamu bisa mengubah ukuran jendela dengan bebas.

Kamu menutup jendela dengan `Super + W` atau `Super + Q` (dan menutup semua jendela dengan `Ctrl + Alt + Delete`).

Kamu juga bisa masuk ke layar penuh dengan `Super + F` atau bahkan hanya selebar layar penuh (dengan tetap mempertahankan bar atas) dengan `Super + Alt + F` atau layar penuh di dalam sebuah jendela dengan `Super + Ctrl + F` (bagus untuk YouTube!).

### Layout dwindle vs scrolling

Layout default Omarchy disebut dwindle. Layout ini menjaga semua jendela yang kamu buka di satu workspace tetap terlihat setiap saat, bahkan jika harus mengecilkannya.

 ![navigation-dwindle-layout](images/navigation-dwindle-layout.webp)

Tapi kamu juga bisa memilih untuk mengubah sebuah workspace menjadi layout scrolling di mana jendela-jendela berbaris bersebelahan, melampaui tepi layar yang terlihat. Atau kamu bisa membuatnya floating, di mana jendela-jendela tumpang tindih dengan bebas dan kamu menempatkannya sendiri.

Menekan `Super + L` mengubah satu workspace menjadi floating, menekannya lagi mengubahnya menjadi scrolling, dan tekanan ketiga mengembalikannya ke dwindle. `Super + Alt + L` melaluinya ke arah sebaliknya. Jendela yang memang floating — jendela yang kamu keluarkan dengan `Super + T`, atau aplikasi yang selalu terbuka secara floating — tetap floating saat workspace kembali ke tiling. Bar atas menandai workspace tempat kamu berada dengan layout-nya: persegi untuk dwindle, segitiga untuk floating, dan lingkaran untuk scrolling. Mengklik tanda itu juga memutar layout-nya, dan begitu juga tombol display pada laptop yang memilikinya.

 ![navigation-scrolling-layout](images/navigation-scrolling-layout.webp)

Pilihan ini berlaku per workspace, dan menetap. Jadi kamu bisa mempertahankan workspace 1 pada dwindle untuk browsing dan workspace 2 pada scrolling untuk kode, dan keduanya akan kembali seperti itu setelah restart.

Jika kamu ingin menggunakan layout scrolling sebagai default, kamu bisa mengaturnya di `~/.config/hypr/looknfeel.lua`:

```lua
hl.config({
  general = {
    layout = "scrolling",
  },
})
```

### Workspace floating

Workspace floating bekerja seperti desktop tradisional: jendela-jendela tumpang tindih, dan kamu memindahkan serta mengatur ukurannya sendiri. Setiap jendela mendapatkan titlebar dengan warna tema kamu, dengan tombol-tombol untuk minimize, maximize, tile, dan menutup. `Super + M` juga meminimalkan jendela yang sedang fokus. Jendela yang diminimalkan menunggu di dock; klik aplikasinya untuk membawanya kembali. Klik sebuah jendela untuk membawanya ke depan. Ubah ukurannya dari tepi atau sudut mana pun. Klik ganda sebuah titlebar untuk memaksimalkan jendela sambil tetap menjaga bar atas tetap terlihat, dan sekali lagi untuk mendapatkan kembali ukuran lamanya. Chrome dan browser berbasis Chromium lainnya, Disks dan Document Viewer melewatkan titlebar dan menggunakan header mereka sendiri sebagai gantinya; `Super + Alt + F` memaksimalkannya, dan `Super + M` meminimalkannya.

Setiap workspace memiliki dock, dengan aplikasi yang kamu sematkan, semua yang sedang berjalan, dan grid berisi setiap aplikasi di balik tombol apps, yang juga dibuka oleh `Super + Alt + Space` dan _Apps_ di menu Omarchy. Klik kanan sebuah aplikasi pada grid, atau tekan `Delete`, untuk menghapus instalasinya. Klik sebuah aplikasi untuk membukanya, atau untuk membawa jendelanya ke depan; klik lagi untuk berputar melalui jendela-jendelanya. Files hanya membawa kembali jendela dari workspace tempat kamu berada dan jika tidak membuka yang baru, dan Terminal dan Agent selalu memulai yang lain, meskipun jendela yang diminimalkan kembali lebih dulu. Klik tengah membuka jendela baru. Seret sebuah ikon di sepanjang dock untuk memindahkannya; menyeret aplikasi yang sedang berjalan masuk di antara yang lain akan mempertahankannya di sana. Klik kanan untuk mempertahankan aplikasi di dock, mengeluarkannya, atau menutupnya. Dock tetap muncul selagi workspace kosong, dan setelah workspace memiliki jendela ia bersembunyi sampai pointer mencapai tepinya. Jendela fullscreen menyembunyikannya sepenuhnya. Seret tombol apps ke arah tepi layar lain untuk memindahkan dock ke sana. Klik kanan tombol itu untuk _Position_, untuk memilih tepi, _Layout_, untuk mengatur layout default seperti yang dilakukan _Appearance > Workspace Layout_, dan _Visibility_, untuk menjaga dock selalu menyala, membuat aplikasi pertama menyembunyikannya, atau menjaganya selalu tersembunyi. `omarchy dock visibility always` mengatur itu dari terminal. Ikon-ikon berdiri begitu saja di atas apa pun yang ada di belakangnya; _Backdrop_ di menu yang sama menaruh rak buram di bawahnya, seperti yang dilakukan _Appearance > Dock > Dock Backdrop_ dan `omarchy dock backdrop on`. Posisi itu juga ada di bawah _Appearance > Dock > Dock Position_, dan `omarchy dock position left` mengaturnya dari terminal. Aplikasi yang kamu pertahankan di dock memudar selagi tidak berjalan. Untuk mematikan dock, gunakan _Appearance > Dock > Dock Visibility > Disable Dock_ atau `omarchy dock visibility off`.

Workspace baru, dan workspace mana pun yang belum kamu beri layout sendiri dengan `Super + L`, menggunakan layout default. Mengubah default akan mengatur ulang setiap workspace tanpa jendela ke layout itu, sedangkan workspace yang memiliki jendela di atasnya mempertahankan layout yang dimilikinya. Jendela yang diminimalkan ke dock masih dihitung sebagai jendela pada workspace yang ditinggalkannya. Pilih itu di bawah _Appearance > Workspace Layout_: Tiling, Floating, atau Scrolling. `omarchy hyprland workspace layout default scrolling` mengaturnya dari terminal.

### Mengelompokkan jendela

Jendela bisa dikelompokkan menggunakan `Super + G`. Setelah kamu berada dalam sebuah grup, setiap jendela yang kamu mulai selagi grup itu aktif akan termasuk dalam grup tersebut. Kamu bisa berpindah di antara jendela-jendela yang dikelompokkan ini menggunakan `Super + Ctrl + Arrow Left/Right` atau `Super + Alt + 1/2/3/4` untuk pergi langsung ke jendela-jendela yang dikelompokkan sesuai urutan.

Kamu bisa memindahkan jendela keluar dari pengelompokan dengan `Super + Alt + G` atau membongkar seluruh grup dengan menekan `Super + G` lagi. Terakhir, kamu bisa memindahkan jendela di luar grup ke dalamnya dengan `Super + Alt + Arrows`.

### Mengeluarkan jendela

Kamu bisa mengeluarkan jendela dari alokasi workspace-nya dengan `Super + O`. Itu akan menyematkannya sebagai jendela floating yang mengikutimu ke workspace mana pun yang kamu tuju. Bagus untuk pemutar video dan sejenisnya.

 ![navigation-popped-window](images/navigation-popped-window.webp)

### Workspace scratchpad

Ada workspace scratchpad khusus berukuran penuh yang melapisi workspace apa pun yang sedang kamu gunakan. Kamu mengakses apa yang ada di dalamnya menggunakan `Super + S`, dan kamu menempatkan jendela di sana menggunakan `Super + Alt + S`.

Ini bekerja dengan baik untuk kontrol atau terminal yang ingin kamu gunakan dengan cepat tanpa meninggalkan workspace saat ini.

### Konsol Quake

Terakhir, ada konsol Quake setengah tinggi yang turun ke bawah melapisi workspace apa pun yang sedang kamu gunakan. Aktif/nonaktifkan dengan `Super + the key above Tab` (grave pada layout US), dan tempatkan jendela di sana menggunakan `Super + Shift + the key above Tab`.

Pertama kali dibuka, ia memulai agent default kamu, atau memintamu memilih satu jika kamu belum memilihnya. Selagi konsol menampung satu jendela, ia turun sebagai panel di tengah, bukan membentang di layar. Taruh aplikasi kedua di dalamnya dan ia kembali ke lebar penuh, jadi keduanya punya ruang untuk duduk bersebelahan.

Untuk memindahkan jendela keluar dari scratchpad atau konsol, kirim langsung ke workspace lain dengan sesuatu seperti `Super + Shift + 1`.

### Butuh waktu untuk membiasakan diri!

Butuh sedikit waktu untuk membiasakan diri menavigasi desktop kamu seperti ini, tapi begitu kamu terbiasa, akan sulit untuk kembali ke pengalaman desktop tradisional yang digerakkan mouse!
