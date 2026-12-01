# Navigasi

Semua hal di Omarchy terjadi lewat keyboard — _SEMUANYA!_ Saat sistem pertama kali menyala, kamu benar-benar tidak bisa melakukan apa pun hanya dengan mouse. Tapi kamu bisa menekan `Super + Space` untuk membuka Menu Omarchy dan dari sini kamu bisa melakukan hampir segala hal.

Tapi menu Omarchy bahkan tidak dimaksudkan sebagai cara utama untuk mengoperasikan sistem sebagian besar waktu. Kita bisa lebih cepat dari itu! Semua aplikasi terpenting terikat langsung ke hotkey masing-masing. Kamu membuka terminal dengan `Super + Return` dan browser dengan `Super + Shift + Return`. Coba lakukan satu demi satu, dan kamu akan melihat keajaiban tiling Hyprland beraksi:

 ![navigation-browser-terminal](images/navigation-browser-terminal.webp)

Lalu kamu bisa menekan `Super + J` untuk menumpuknya satu di atas yang lain, bukan berdampingan:

 ![navigation-stacked](images/navigation-stacked.webp)

Tekan `Super + J` lagi untuk mengembalikannya ke posisi berdampingan. Lalu coba `Super + Shift + Arrow Right` saat berada di browser untuk menukar jendelanya.

Sekarang coba `Super + Shift + T` untuk membuka monitor Activity. Itu akan muncul sebagai jendela melayang, dengan titlebar untuk menyeretnya dan tombol untuk meminimalkan, memaksimalkan, men-tile, dan menutupnya. Setiap jendela melayang mendapatkannya, di mana pun ia berada. Kamu bisa men-tile-nya menggunakan tombol tile-nya atau `Super + T` (dan tekan itu lagi untuk membuatnya melayang lagi, karena jendela yang di-tile tidak punya titlebar). Sekarang tekan `Super + Shift + F` untuk membuka file manager. Kamu akan mendapatkan susunan empat arah yang rapi:

 ![navigation-fourway-tiling](images/navigation-fourway-tiling.webp)

Kamu berpindah di antara jendela yang ingin kamu aktifkan dengan `Super + Arrow`. Ini akan mengalihkan fokus dan memindahkan kursor ke tengah aplikasi baru. Di tepi layar, perpindahan berlanjut ke monitor di sisi itu.

Jika kamu menekan `Super + Shift + 2`, kamu akan memindahkan aplikasi yang sedang fokus ke workspace kedua. `Super + Shift + 1` memindahkannya kembali. (Dan `Super + Shift + Alt + 2` akan memindahkan aplikasi yang sedang fokus ke workspace kedua tanpa berpindah ke sana).

Dengan lebih dari satu monitor, setiap monitor memiliki workspace 1 sampai 10 sendiri. `Super + 2` pergi ke workspace kedua dari monitor tempat kamu berada, dan bar atas setiap monitor menampilkan workspace-nya sendiri dan workspace yang sedang ditampilkannya. `Super + Tab` berputar melalui workspace pada monitor tempat kamu berada. `Super + Shift + Ctrl + Arrows` memindahkan jendela tempat kamu berada ke monitor ke arah itu, ke workspace yang sedang ditampilkannya, dan `Super + Shift + Alt + Arrows` memindahkan workspace tempat kamu berada ke monitor ke arah itu, di mana ia mengambil nomor yang sama jika kosong. Sebuah monitor tetap menyimpan workspace-nya saat kamu mencabutnya: workspace itu bergabung dengan workspace layar lain, diberi nomor setelah workspace yang sudah ada di sana, dan kembali dengan nomor lamanya saat monitor itu kembali.

Jika kamu menahan `Super` dan menggunakan mouse untuk mengklik sebuah jendela, kamu akan bisa mengatur ulang posisinya. Jika kamu menahan `Super` dan menggunakan tombol kanan pada mouse, kamu bisa mengubah ukuran jendela dengan bebas.

Kamu menutup jendela dengan `Super + W` atau `Super + Q` (dan menutup semua jendela dengan `Ctrl + Alt + Delete`).

Kamu juga bisa masuk ke layar penuh dengan `Super + F` atau bahkan hanya selebar penuh (dengan tetap mempertahankan bar atas) dengan `Super + Alt + F` atau layar penuh di dalam sebuah jendela dengan `Super + Ctrl + F` (bagus untuk YouTube!).

### Layout dwindle vs scrolling

Layout default Omarchy disebut dwindle. Layout ini menjaga semua jendela yang kamu buka pada satu workspace tetap terlihat setiap saat, bahkan jika ia harus mengecilkannya.

 ![navigation-dwindle-layout](images/navigation-dwindle-layout.webp)

Tapi kamu juga bisa memilih untuk mengubah sebuah workspace menjadi layout scrolling di mana jendela berjejer berdampingan, melampaui tepi layar yang terlihat. Atau kamu bisa membuatnya floating, di mana jendela bebas tumpang-tindih dan kamu menempatkannya sendiri.

Menekan `Super + L` membuat satu workspace menjadi floating, menekannya lagi membuatnya menjadi scrolling, dan tekanan ketiga mengembalikannya ke dwindle. `Super + Alt + L` melewatinya ke arah sebaliknya. Jendela yang memang melayang — jendela yang kamu keluarkan dengan `Super + T`, atau aplikasi yang selalu terbuka melayang — tetap melayang saat workspace kembali ke tiling. Bar atas menandai workspace tempat kamu berada dengan layout-nya: persegi untuk dwindle, segitiga untuk floating, dan lingkaran untuk scrolling. Mengklik tanda itu juga mengganti layout secara berputar, dan begitu juga tombol display pada laptop yang memilikinya.

 ![navigation-scrolling-layout](images/navigation-scrolling-layout.webp)

Pilihan ini berlaku per workspace, dan ia menetap. Jadi kamu bisa menjaga workspace 1 pada dwindle untuk browsing dan workspace 2 pada scrolling untuk kode, dan keduanya akan kembali seperti itu setelah restart.

Jika kamu ingin menggunakan layout scrolling sebagai default, kamu bisa mengaturnya di `~/.config/hypr/looknfeel.lua`:

```lua
hl.config({
  general = {
    layout = "scrolling",
  },
})
```

### Workspace melayang

Workspace melayang bekerja seperti desktop tradisional: jendela tumpang-tindih, dan kamu memindahkan serta mengubah ukurannya sendiri. Setiap jendela mendapatkan titlebar dalam warna tema kamu, dengan tombol untuk meminimalkan, memaksimalkan, men-tile, dan menutup. `Super + M` juga meminimalkan jendela yang sedang fokus. Jendela yang diminimalkan menunggu di dock; klik aplikasinya untuk membawanya kembali. Klik sebuah jendela untuk membawanya ke depan. Ubah ukurannya dari tepi atau sudut mana pun. Klik dua kali titlebar untuk memaksimalkan jendela sambil tetap mempertahankan bar atas dalam pandangan, dan klik dua kali lagi untuk mendapatkan ukuran lamanya kembali. Chrome dan browser berbasis Chromium lainnya, Disks dan Document Viewer melewatkan titlebar dan menggunakan header mereka sendiri sebagai gantinya; `Super + Alt + F` memaksimalkan mereka, dan `Super + M` meminimalkan mereka.

Setiap workspace memiliki dock, dengan aplikasi yang kamu sematkan, semua yang sedang berjalan, dan grid semua aplikasi di balik tombol apps, yang juga dibuka oleh `Super + Alt + Space` dan _Apps_ di menu Omarchy. Klik kanan sebuah aplikasi pada grid, atau tekan `Delete`, untuk menghapus instalasinya. Klik sebuah aplikasi untuk membukanya, atau untuk membawa jendelanya ke depan; klik lagi untuk berputar melalui jendela-jendelanya. Files hanya membawa kembali jendela dari workspace tempat kamu berada dan jika tidak, membuka jendela baru, dan Terminal dan Agent selalu memulai jendela lain, meskipun jendela yang diminimalkan akan kembali lebih dulu. Klik tengah membuka jendela baru. Seret ikon di sepanjang dock untuk memindahkannya; menyeret aplikasi yang sedang berjalan masuk di antara aplikasi lainnya akan menahannya di sana. Klik kanan untuk menahan aplikasi di dock, melepaskannya, atau menutupnya. Dock tetap muncul selama workspace kosong, dan begitu workspace memiliki jendela ia bersembunyi sampai pointer mencapai tepinya. Jendela layar penuh menyembunyikannya sepenuhnya. Seret tombol apps ke tepi layar lain untuk memindahkan dock ke sana. Klik kanan tombol itu untuk _Position_, untuk memilih tepi, _Layout_, untuk mengatur layout default seperti yang dilakukan _Appearance > Workspace Layout_, dan _Visibility_, untuk menjaga dock selalu aktif, membuat aplikasi pertama menyembunyikannya, atau menjaganya selalu tersembunyi. `omarchy dock visibility always` mengatur itu dari terminal. Posisi ini juga berada di bawah _Appearance > Dock > Dock Position_, dan `omarchy dock position left` mengaturnya dari terminal. Aplikasi yang kamu tahan di dock akan pudar selama mereka tidak berjalan. Untuk mematikan dock, gunakan _Appearance > Dock > Dock Visibility > Disable Dock_ atau `omarchy dock visibility off`.

Workspace baru, dan workspace mana pun yang belum kamu beri layout sendiri dengan `Super + L`, menggunakan layout default. Mengubah default akan mengatur ulang setiap workspace tanpa jendela ke layout itu, sedangkan workspace yang memiliki jendela di dalamnya tetap mempertahankan layout yang dimilikinya. Jendela yang diminimalkan ke dock tetap dihitung sebagai jendela pada workspace yang ditinggalkannya. Pilih layout itu di bawah _Appearance > Workspace Layout_: Tiling, Floating, atau Scrolling. `omarchy hyprland workspace layout default scrolling` mengaturnya dari terminal.

### Mengelompokkan jendela

Jendela bisa dikelompokkan menggunakan `Super + G`. Begitu kamu berada dalam sebuah grup, setiap jendela yang kamu buka selama grup itu aktif akan menjadi milik grup tersebut. Kamu bisa berpindah di antara jendela-jendela yang dikelompokkan ini menggunakan `Super + Ctrl + Arrow Left/Right` atau `Super + Alt + 1/2/3/4` untuk langsung pergi ke jendela yang dikelompokkan berdasarkan urutan.

Kamu bisa memindahkan jendela keluar dari grup dengan `Super + Alt + G` atau membubarkan seluruh grup dengan menekan `Super + G` lagi. Terakhir, kamu bisa memindahkan jendela di luar grup ke dalamnya dengan `Super + Alt + Arrows`.

### Mencuatkan jendela

Kamu bisa mencuatkan jendela keluar dari alokasi workspace-nya dengan `Super + O`. Itu akan menyematkannya sebagai jendela melayang yang mengikutimu ke workspace mana pun kamu pergi. Hebat untuk pemutar video dan sejenisnya.

 ![navigation-popped-window](images/navigation-popped-window.webp)

### Workspace scratchpad

Ada workspace scratchpad khusus berukuran penuh yang menimpa workspace apa pun yang sedang kamu gunakan. Kamu mengakses apa yang ada di dalamnya menggunakan `Super + S`, dan kamu menempatkan jendela di sana menggunakan `Super + Alt + S`.

Ini bekerja dengan baik untuk kontrol atau terminal yang ingin kamu gunakan dengan cepat tanpa meninggalkan workspace saat ini.

### Konsol Quake

Terakhir, ada konsol Quake setengah tinggi yang turun ke bawah menimpa workspace apa pun yang sedang kamu gunakan. Buka-tutup konsol itu dengan `Super + the key above Tab` (grave pada layout US), dan tempatkan jendela di sana menggunakan `Super + Shift + the key above Tab`.

Pertama kali konsol itu terbuka, ia memulai agent default kamu, atau memintamu memilih satu jika kamu belum memilih satu pun. Selama konsol hanya menampung satu jendela, ia turun sebagai panel yang terpusat, bukan membentang selebar layar. Taruh aplikasi kedua di sana dan ia kembali menjadi selebar penuh, sehingga keduanya punya ruang untuk duduk berdampingan.

Untuk memindahkan jendela keluar dari scratchpad atau konsol, kirim langsung ke workspace lain dengan sesuatu seperti `Super + Shift + 1`.

### Memang butuh pembiasaan!

Membutuhkan sedikit waktu untuk terbiasa menavigasi desktop kamu seperti ini, tapi begitu kamu terbiasa, akan sulit untuk kembali ke pengalaman desktop tradisional yang digerakkan mouse!
