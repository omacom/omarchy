# Navigasi

Segala sesuatu di Omarchy terjadi lewat keyboard — _SEGALANYA!_ Saat sistem pertama kali menyala, Anda benar-benar tidak bisa melakukan apa pun hanya dengan mouse. Tapi Anda bisa menekan `Super + Space` untuk membuka Omarchy Menu dan dari sini Anda bisa melakukan hampir segala sesuatu.

Tapi menu Omarchy bahkan tidak dimaksudkan sebagai cara utama untuk mengoperasikan sistem di sebagian besar waktu. Kita bisa lebih cepat dari itu! Semua aplikasi terpenting terikat langsung ke hotkey tersendiri. Anda memulai terminal dengan `Super + Return` dan browser dengan `Super + Shift + Return`. Coba lakukan satu demi satu, dan Anda akan melihat keajaiban tiling Hyprland beraksi:

 ![navigation-browser-terminal](images/navigation-browser-terminal.webp)

Lalu Anda bisa menekan `Super + J` untuk menumpuknya satu di atas yang lain, bukan berdampingan:

 ![navigation-stacked](images/navigation-stacked.webp)

Tekan `Super + J` lagi untuk mengembalikannya ke posisi berdampingan. Lalu coba `Super + Shift + Arrow Right` saat berada di browser untuk menukar window tersebut.

Sekarang coba `Super + Shift + T` untuk memulai Activity monitor. Itu akan muncul sebagai window floating, dengan titlebar untuk menyeretnya dan tombol untuk meminimalkannya, memaksimalkannya, dan menutupnya. Setiap window floating mendapatkan satu, di mana pun ia berada. Anda bisa men-tiling-nya menggunakan `Super + T` (dan tekan itu lagi untuk membuatnya floating lagi). Sekarang tekan `Super + Shift + F` untuk membuka file manager. Anda akan mendapatkan susunan empat arah yang rapi:

 ![navigation-fourway-tiling](images/navigation-fourway-tiling.webp)

Anda berpindah di antara window yang ingin Anda jadikan aktif dengan `Super + Arrow`. Ini akan mengalihkan fokus dan memindahkan kursor ke tengah aplikasi baru. Di tepi sebuah layar, perpindahan berlanjut ke monitor di sisi tersebut.

Jika Anda menekan `Super + Shift + 2`, Anda akan memindahkan aplikasi yang sedang fokus saat ini ke workspace kedua. `Super + Shift + 1` memindahkannya kembali. (Dan `Super + Shift + Alt + 2` akan memindahkan aplikasi yang sedang fokus saat ini ke workspace kedua tanpa beralih ke sana).

Dengan lebih dari satu monitor, setiap monitor memiliki workspace 1 sampai 10 sendiri. `Super + 2` menuju ke workspace kedua dari monitor tempat Anda berada, dan top bar setiap monitor menampilkan workspace-nya sendiri dan workspace yang sedang ditampilkannya. `Super + Tab` berputar melalui workspace-workspace di monitor tempat Anda berada. `Super + Shift + Ctrl + Arrows` memindahkan window tempat Anda berada ke monitor ke arah tersebut, ke workspace yang sedang ditampilkannya, dan `Super + Shift + Alt + Arrows` memindahkan workspace tempat Anda berada ke monitor ke arah tersebut, di mana workspace itu mengambil nomor yang sama jika kosong. Sebuah monitor mempertahankan workspace-nya saat Anda mencabutnya: workspace-workspace itu bergabung dengan milik layar lain, diberi nomor setelah workspace yang sudah dimilikinya, dan kembali dengan nomor lamanya saat monitor kembali.

Jika Anda menahan `Super` dan menggunakan mouse untuk mengklik sebuah window, Anda akan bisa mengatur ulang letaknya. Jika Anda menahan `Super` dan menggunakan tombol kanan pada mouse, Anda bisa mengubah ukuran window dengan bebas.

Anda menutup sebuah window dengan `Super + W` atau `Super + Q` (dan menutup semua window dengan `Ctrl + Alt + Delete`).

Anda juga bisa masuk ke layar penuh dengan `Super + F` atau bahkan hanya selebar layar penuh (dengan top bar tetap ada) dengan `Super + Alt + F` atau layar penuh di dalam sebuah window dengan `Super + Ctrl + F` (bagus untuk YouTube!).

### Layout dwindle vs scrolling

Layout default Omarchy disebut dwindle. Layout ini membuat semua window yang Anda buka pada satu workspace tetap terlihat setiap saat, bahkan jika harus mengecilkannya.

 ![navigation-dwindle-layout](images/navigation-dwindle-layout.webp)

Tapi Anda juga bisa memilih untuk mengubah sebuah workspace menjadi layout scrolling di mana window-window berbaris berdampingan, melampaui tepi display yang terlihat. Atau Anda bisa membuatnya floating, di mana window-window tumpang-tindih dengan bebas dan Anda menempatkannya sendiri.

Menekan `Super + L` membuat satu workspace menjadi floating, menekannya lagi membuatnya menjadi scrolling, dan tekanan ketiga mengembalikannya ke dwindle. `Super + Alt + L` melewatinya ke arah sebaliknya. Sebuah window yang memang floating — window yang Anda keluarkan dengan `Super + T`, atau aplikasi yang selalu terbuka dalam keadaan floating — tetap floating saat workspace kembali ke tiling. Top bar menandai workspace tempat Anda berada dengan layout-nya: persegi untuk dwindle, segitiga untuk floating, dan lingkaran untuk scrolling. Mengklik tanda itu juga menggilir layout-nya, begitu pula tombol display pada laptop yang memilikinya.

 ![navigation-scrolling-layout](images/navigation-scrolling-layout.webp)

Pilihan ini berlaku per workspace, dan tetap bertahan. Jadi Anda bisa mempertahankan workspace 1 pada dwindle untuk browsing dan workspace 2 pada scrolling untuk code, dan keduanya akan kembali seperti itu setelah restart.

Jika Anda ingin menggunakan layout scrolling sebagai default, Anda bisa mengaturnya di `~/.config/hypr/looknfeel.lua`:

```lua
hl.config({
  general = {
    layout = "scrolling",
  },
})
```

### Workspace floating

Sebuah workspace floating bekerja seperti desktop tradisional: window-window tumpang-tindih, dan Anda memindahkan serta mengatur ukurannya sendiri. Setiap window mendapatkan titlebar dengan warna tema Anda, dengan tombol untuk meminimalkan, memaksimalkan, dan menutup. `Super + M` juga meminimalkan window yang sedang fokus. Sebuah window yang diminimalkan menunggu di dock; klik aplikasinya untuk membawanya kembali. Klik sebuah window untuk membawanya ke depan. Ubah ukurannya dari tepi atau sudut mana pun. Klik dua kali sebuah titlebar untuk memaksimalkan window sambil tetap menampilkan top bar, dan klik dua kali lagi untuk mendapatkan kembali ukuran lamanya. Chrome dan browser berbasis Chromium lainnya, Disks dan Document Viewer melewatkan titlebar dan menggunakan header mereka sendiri sebagai gantinya; `Super + Alt + F` memaksimalkannya, dan `Super + M` meminimalkannya.

Setiap workspace memiliki dock, dengan aplikasi yang Anda sematkan, semua yang sedang berjalan, dan grid berisi setiap aplikasi di balik tombol apps, yang juga dibuka oleh `Super + Alt + Space` dan _Apps_ di menu Omarchy. Klik kanan sebuah aplikasi pada grid, atau tekan `Delete`, untuk meng-uninstall-nya. Klik sebuah aplikasi untuk membukanya, atau untuk membawa window-nya ke depan; klik lagi untuk berputar melalui window-window-nya. Files hanya membawa kembali sebuah window dari workspace tempat Anda berada dan selain itu membuka yang baru, dan Terminal dan Agent selalu memulai yang lain, meskipun window yang diminimalkan akan kembali lebih dulu. Klik tengah membuka window baru. Seret sebuah ikon di sepanjang dock untuk memindahkannya; menyeret aplikasi yang sedang berjalan masuk di antara aplikasi lainnya akan mempertahankannya di sana. Klik kanan untuk mempertahankan sebuah aplikasi di dock, mengeluarkannya, atau menutupnya. Dock tetap muncul saat sebuah workspace kosong, dan begitu workspace memiliki sebuah window, dock bersembunyi sampai pointer mencapai tepinya. Sebuah window fullscreen menyembunyikannya sepenuhnya. Seret tombol apps ke arah tepi lain layar untuk memindahkan dock ke sana. Klik kanan tombol itu untuk _Position_, guna memilih tepi, _Layout_, guna mengatur layout default sebagaimana dilakukan _Appearance > Workspace Layout_, dan _Visibility_, guna membuat dock selalu aktif, membuat aplikasi pertama menyembunyikannya, atau membuatnya selalu tersembunyi. `omarchy dock visibility always` mengatur itu dari terminal. Posisi itu juga ada di bawah _Appearance > Dock > Dock Position_, dan `omarchy dock position left` mengaturnya dari terminal. Aplikasi yang Anda pertahankan di dock tampak pudar saat tidak sedang berjalan. Untuk membatasi dock hanya pada workspace floating, gunakan _Appearance > Dock > Dock Only on Floating_ atau `omarchy dock tiling off`.

Workspace baru, dan workspace mana pun yang belum Anda beri layout sendiri dengan `Super + L`, menggunakan layout default. Mengubah default akan mengatur ulang setiap workspace tanpa window ke layout itu, sementara workspace yang memiliki window di dalamnya mempertahankan layout yang dimilikinya. Sebuah window yang diminimalkan ke dock tetap dihitung sebagai window pada workspace yang ditinggalkannya. Pilih layout itu di bawah _Appearance > Workspace Layout_: Tiling, Floating, atau Scrolling. `omarchy hyprland workspace layout default scrolling` mengaturnya dari terminal.

### Mengelompokkan window

Window bisa dikelompokkan menggunakan `Super + G`. Begitu Anda berada dalam sebuah grup, setiap window yang Anda mulai saat grup itu aktif akan menjadi milik grup tersebut. Anda bisa berpindah di antara window-window yang dikelompokkan ini menggunakan `Super + Ctrl + Arrow Left/Right` atau `Super + Alt + 1/2/3/4` untuk langsung menuju ke window yang dikelompokkan secara berurutan.

Anda bisa memindahkan sebuah window keluar dari pengelompokan dengan `Super + Alt + G` atau membongkar seluruh grup dengan menekan `Super + G` lagi. Terakhir, Anda bisa memindahkan window di luar grup ke dalamnya dengan `Super + Alt + Arrows`.

### Mengeluarkan window

Anda bisa mengeluarkan sebuah window dari alokasi workspace-nya dengan `Super + O`. Itu akan menyematkannya sebagai window floating yang mengikuti Anda ke workspace mana pun yang Anda tuju. Bagus untuk video player dan sejenisnya.

 ![navigation-popped-window](images/navigation-popped-window.webp)

### Workspace scratchpad

Ada workspace scratchpad khusus berukuran penuh yang melapisi workspace mana pun tempat Anda berada saat ini. Anda mengakses apa yang ada di dalamnya menggunakan `Super + S`, dan Anda menempatkan window di sana menggunakan `Super + Alt + S`.

Ini bekerja dengan baik untuk kontrol atau terminal yang ingin Anda ajak berinteraksi dengan cepat tanpa meninggalkan workspace saat ini.

### Konsol Quake

Terakhir, ada konsol Quake setengah tinggi yang muncul turun menutupi workspace mana pun tempat Anda berada saat ini. Aktif/nonaktifkan dengan `Super + the key above Tab` (grave pada layout US), dan tempatkan sebuah window di sana menggunakan `Super + Shift + the key above Tab`.

Pertama kali dibuka, konsol ini memulai agent default Anda, atau meminta Anda memilih satu jika Anda belum memilihnya. Saat konsol menampung satu window, konsol ini muncul turun sebagai panel di tengah, bukan membentang selebar layar. Taruh aplikasi kedua di sana dan konsol ini kembali ke lebar penuh, sehingga keduanya punya ruang untuk duduk berdampingan.

Untuk memindahkan sebuah window dari scratchpad atau konsol, kirim langsung ke workspace lain dengan sesuatu seperti `Super + Shift + 1`.

### Perlu sedikit membiasakan diri!

Perlu sedikit waktu untuk membiasakan diri menavigasi desktop Anda seperti ini, tapi begitu Anda terbiasa, akan sulit untuk kembali ke pengalaman desktop tradisional yang digerakkan mouse!
