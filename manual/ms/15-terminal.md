# Terminal

[Foot](https://codeberg.org/dnkl/foot) ialah terminal lalai untuk Omarchy. Ia pantas, ringan dan serasi walaupun dengan komputer lama. Walau bagaimanapun, ia tidak menyokong tab atau belahan natif.

Jika anda menggunakan Tmux, anda mungkin tidak kisah, tetapi jika tidak, kami turut menyokong sepenuhnya _Alacritty_, _Ghostty_ dan _Kitty_ sebagai pilihan. Pilih kegemaran anda di bawah _Install > Terminal_ dalam menu Omarchy.

Anda memulakan terminal baharu menggunakan `Super + Return`. (Ikatan ini akan menghala secara automatik kepada mana-mana Terminal yang telah anda pasang melalui _Install > Terminal_, dan anda boleh bertukar antara terminal yang dipasang di bawah _Setup > Defaults > Terminal_.)

## Tmux

Tmux menyediakan antara muka yang konsisten dan boleh diprogramkan untuk anak tetingkap, tetingkap (aka tab) dan sesi yang boleh disambung semula tanpa mengira terminal anda. Ia malah berfungsi pada hos jauh, jadi apabila anda melakukan SSH ke dalam pelayan, anda boleh menggunakan pendekatan yang sama.

`Super + Alt + Return` membuka Tmux dalam terminal baharu. Kali pertama, ia memulakan sesi bernama Work; kerana Tmux ialah proses yang berterusan, menutup terminal itu tidak menamatkannya, dan kekunci pintas yang sama membawa anda terus kembali ke dalamnya. Tekan `Ctrl + Space` (dipanggil kekunci awalan) kemudian `s` untuk melihat semua sesi aktif anda.

Omarchy disertakan dengan konfigurasi Tmux yang dioptimumkan secara ergonomik, yang mempunyai banyak ikatan kekunci untuk dipelajari, jadi simpan [helaian rujukan ini berdekatan](07-hotkeys.md#tmux).

## Fungsi susun atur Tmux

Oleh kerana Tmux boleh diprogramkan, kita boleh menggunakan fungsi untuk mencipta susun atur. Omarchy disertakan dengan empat fungsi berbeza untuk susun atur pembangun yang biasa.

`tdl [agent]` memulakan antara muka seperti IDE berbahagi tiga hala dengan editor anda di sebelah kiri, ejen AI pilihan anda di sebelah kanan (seperti `c` untuk opencode atau `cx` untuk Claude atau `codex` untuk OpenAI), dan kemudian terminal di bahagian bawah. Editor ialah apa sahaja yang dituju oleh `$EDITOR`, jadi pilih Neovim (atau editor terminal lain) di bawah _Setup > Defaults > Editor_ terlebih dahulu; Plain, lalai pada pemasangan baharu, dibuka dalam tetingkapnya sendiri dan bukannya dalam anak tetingkap.

Jadi `tdl c` akan memulakan ini (atau hanya `ic`):

 ![tmux-tdl](images/tmux-tdl.webp)

Anda juga boleh memulakan ejen kedua dengan `tdl c cx` (opencode + claude) (atau hanya `icx`):

 ![tmux-tdl2](images/tmux-tdl2.webp)

Terdapat juga `tds`, yang memulakan petak empat hala dengan Neovim di kiri atas, pemerhati diff langsung di kanan atas, terminal di kiri bawah dan opencode di kanan bawah. Ia memerlukan Hunk daripada _Install > CLI_ dan OpenCode daripada _Install > AI > CLI_.

Anda juga boleh memulakan konfigurasi susun atur ini untuk setiap subdirektori dalam direktori semasa menggunakan `tdlm [agent]`, kemudian navigasi menggunakan `alt + 1/2/3/4/5/...`:

 ![tmux-tdlm](images/tmux-tdlm.webp)

Akhir sekali, anda boleh memulakan segerombolan ejen menggunakan `tsl [panes] [command]`. Jadi `tsl 4 c` akan memberikan anda grid empat hala ejen opencode:

 ![tmux-tsl](images/tmux-tsl.webp)
