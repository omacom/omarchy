# Terminal

Terminal adalah tempat Anda mengetik perintah, dan di Omarchy Anda akan sering menggunakannya. Anda membuka terminal baru menggunakan `Super + Return`.

[Foot](https://codeberg.org/dnkl/foot) adalah terminal default untuk Omarchy. Terminal ini cepat, ringan, dan kompatibel bahkan dengan komputer lama. Namun, terminal ini tidak mendukung tab atau split bawaan.

Jika Anda menggunakan [Tmux](#tmux), Anda mungkin tidak keberatan, tetapi jika tidak, Omarchy sepenuhnya mendukung _Alacritty_, _Ghostty_, dan _Kitty_ juga sebagai pilihan. Pilih preferensi Anda di _Install > Terminal_ pada menu Omarchy. `Super + Return` akan otomatis mengarah ke terminal mana pun yang Anda install dengan cara itu, dan Anda dapat beralih di antara terminal yang terinstall di _Setup > Defaults > Terminal_.

## Tmux

Tmux membagi satu terminal menjadi pane dan window (alias tab), dan tetap menjalankannya dalam sebuah session setelah Anda menutup terminal. Cara kerjanya sama terlepas dari terminal Anda, dan bahkan di host remote, jadi saat Anda melakukan SSH ke sebuah server, Anda dapat menggunakan pendekatan yang sama.

`Super + Alt + Return` membuka Tmux di terminal baru. Pertama kali, ini memulai session bernama Work. Menutup terminal itu tidak mengakhiri session, dan hotkey yang sama akan membawa Anda langsung kembali ke dalamnya.

Sebagian besar hotkey Tmux dimulai dengan prefix key: tekan `Ctrl + Space`, lepaskan, lalu tekan tombol berikutnya. Jadi `Ctrl + Space` lalu `s` menampilkan semua session aktif Anda.

Omarchy dibekali konfigurasi Tmux yang dioptimalkan secara ergonomis, yang memiliki banyak hotkey untuk dipelajari, jadi simpan [cheatsheet-nya agar mudah dijangkau](10-hotkeys.md#tmux) (`Super + Alt + K` menampilkannya di layar).

## Fungsi layout Tmux

Karena Tmux dapat diprogram, satu perintah saja dapat membangun seluruh layout. Omarchy dibekali empat fungsi untuk layout developer yang umum. Jalankan fungsi-fungsi itu di dalam session Tmux. Daftar singkatnya ada di [fungsi shell](28-shell-functions.md#dev-layouts).

`tdl [agent]` memulai antarmuka split tiga arah mirip IDE dengan editor Anda di kiri, [AI agent](32-ai.md) pilihan Anda di kanan (seperti `c` untuk opencode atau `cx` untuk Claude atau `codex` untuk OpenAI), lalu terminal di bagian bawah.

Editornya adalah apa pun yang ditunjuk oleh `$EDITOR`, jadi pilih Neovim (atau editor terminal lainnya) di _Setup > Defaults > Editor_ terlebih dahulu. Plain, default pada install baru, terbuka di window-nya sendiri, bukan di pane.

Jadi `tdl c` akan memulai ini (atau cukup `ic`):

![Layout tdl: editor di kiri, sebuah agent di kanan, dan terminal di sepanjang bagian bawah](images/tmux-tdl.webp)

Anda juga dapat memulai agent kedua dengan `tdl c cx` (opencode + claude) (atau cukup `icx`):

![Layout tdl dengan dua agent bertumpuk di kanan](images/tmux-tdl2.webp)

Ada juga `tds`, yang memulai persegi empat arah dengan Neovim di kiri atas, live diff watcher di kanan atas, terminal di kiri bawah, dan opencode di kanan bawah. Ini membutuhkan Hunk dari _Install > CLI_ dan OpenCode dari _Install > AI > CLI_.

Anda juga dapat memulai konfigurasi layout ini untuk setiap subdirektori di direktori saat ini menggunakan `tdlm [agent]`, lalu bernavigasi menggunakan `Alt + 1/2/3/4/5/...`:

![Layout tdlm dengan satu window tmux per folder proyek](images/tmux-tdlm.webp)

Terakhir, Anda dapat memulai segerombolan agent menggunakan `tsl [panes] [command]`. Jadi `tsl 4 c` akan memberi Anda grid empat arah berisi agent opencode:

![Layout tsl dengan empat agent dalam sebuah grid](images/tmux-tsl.webp)
