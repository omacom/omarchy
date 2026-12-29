# Terminal

[Foot](https://codeberg.org/dnkl/foot) adalah terminal default untuk Omarchy. Cepat, ringan, dan kompatibel bahkan dengan komputer lama. Namun, terminal ini tidak mendukung tab atau split bawaan.

Jika kamu menggunakan Tmux, kamu mungkin tidak keberatan, tetapi jika tidak, kami juga mendukung penuh _Alacritty_, _Ghostty_, dan _Kitty_ sebagai pilihan. Pilih yang kamu sukai di bawah _Install > Terminal_ di menu Omarchy.

Kamu membuka terminal baru menggunakan `Super + Return`. (Binding ini akan otomatis mengarah ke Terminal mana pun yang telah kamu instal melalui _Install > Terminal_, dan kamu bisa beralih di antara terminal yang terinstal di bawah _Setup > Defaults > Terminal_.)

## Tmux

Tmux menyediakan antarmuka yang konsisten dan dapat diprogram untuk pane, window (alias tab), dan sesi yang dapat dilanjutkan, terlepas dari terminal yang kamu gunakan. Ini bahkan berfungsi di host jarak jauh, jadi saat kamu melakukan SSH ke sebuah server, kamu bisa menggunakan pendekatan yang sama.

`Super + Alt + Return` membuka Tmux di terminal baru. Pertama kali, ini memulai sesi bernama Work; karena Tmux adalah proses yang persisten, menutup terminal tersebut tidak mengakhirinya, dan hotkey yang sama akan langsung membawamu kembali ke dalamnya. Tekan `Ctrl + Space` (disebut prefix key) lalu `s` untuk melihat semua sesi aktifmu.

Omarchy dilengkapi dengan konfigurasi Tmux yang dioptimalkan secara ergonomis, yang memiliki banyak keybinding untuk dipelajari, jadi simpan [contekan ini agar selalu mudah dijangkau](07-hotkeys.md#tmux).

## Fungsi layout Tmux

Karena Tmux dapat diprogram, kita bisa menggunakan fungsi untuk membuat layout. Omarchy dilengkapi dengan empat fungsi berbeda untuk layout developer yang umum.

`tdl [agent]` memulai antarmuka mirip IDE dengan pembagian tiga arah, dengan editormu di sebelah kiri, agent AI pilihanmu di sebelah kanan (seperti `c` untuk opencode atau `cx` untuk Claude atau `codex` untuk OpenAI), lalu sebuah terminal di bagian bawah. Editor tersebut adalah apa pun yang ditunjuk oleh `$EDITOR`, jadi pilih Neovim (atau editor terminal lain) di bawah _Setup > Defaults > Editor_ terlebih dahulu; Plain, default pada instalasi baru, membuka di jendelanya sendiri, bukan di dalam pane.

Jadi `tdl c` akan memulai ini (atau cukup `ic`):

 ![tmux-tdl](images/tmux-tdl.webp)

Kamu juga bisa memulai agent kedua dengan `tdl c cx` (opencode + claude) (atau cukup `icx`):

 ![tmux-tdl2](images/tmux-tdl2.webp)

Ada juga `tds`, yang memulai persegi empat arah dengan Neovim di kiri atas, pengawas diff langsung di kanan atas, sebuah terminal di kiri bawah, dan opencode di kanan bawah. Ini membutuhkan Hunk dari _Install > CLI_ dan OpenCode dari _Install > AI > CLI_.

Kamu juga bisa memulai konfigurasi layout ini untuk setiap subdirektori di direktori saat ini menggunakan `tdlm [agent]`, lalu bernavigasi menggunakan `alt + 1/2/3/4/5/...`:

 ![tmux-tdlm](images/tmux-tdlm.webp)

Terakhir, kamu bisa memulai segerombolan agent menggunakan `tsl [panes] [command]`. Jadi `tsl 4 c` akan memberimu grid empat arah berisi agent opencode:

 ![tmux-tsl](images/tmux-tsl.webp)
