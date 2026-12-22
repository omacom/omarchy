# Terminal

Terminal ialah tempat anda menaip arahan, dan dalam Omarchy anda akan banyak menggunakannya. Anda memulakan terminal baharu menggunakan `Super + Return`.

[Foot](https://codeberg.org/dnkl/foot) ialah terminal lalai untuk Omarchy. Ia pantas, ringan, dan serasi walaupun dengan komputer lama. Namun, ia tidak menyokong tab atau belahan natif.

Jika anda menggunakan [Tmux](#tmux), anda mungkin tidak kisah, tetapi jika tidak, Omarchy menyokong sepenuhnya _Alacritty_, _Ghostty_, dan _Kitty_ sebagai pilihan juga. Pilih kegemaran anda di bawah _Install > Terminal_ dalam menu Omarchy. `Super + Return` akan secara automatik menghala ke mana-mana terminal yang telah anda pasang dengan cara itu, dan anda boleh bertukar antara terminal yang terpasang di bawah _Setup > Defaults > Terminal_.

## Tmux

Tmux membelah satu terminal kepada pane dan tetingkap (juga dikenali sebagai tab), dan memastikannya terus berjalan dalam satu sesi selepas anda menutup terminal. Ia berfungsi sama tanpa mengira terminal anda, dan walaupun pada hos jauh, jadi apabila anda SSH ke dalam pelayan, anda boleh menggunakan pendekatan yang sama.

`Super + Alt + Return` membuka Tmux dalam terminal baharu. Kali pertama, ia memulakan sesi bernama Work. Menutup terminal itu tidak menamatkan sesi, dan kekunci pintas yang sama membawa anda terus kembali ke dalamnya.

Kebanyakan kekunci pintas Tmux bermula dengan kekunci awalan: tekan `Ctrl + Space`, lepaskan, kemudian tekan kekunci seterusnya. Jadi `Ctrl + Space` kemudian `s` menunjukkan semua sesi aktif anda.

Omarchy disertakan dengan konfigurasi Tmux yang dioptimumkan secara ergonomik, yang mempunyai banyak kekunci pintas untuk dipelajari, jadi sediakan [helaian rujukan pantas](10-hotkeys.md#tmux) (`Super + Alt + K` memaparkannya pada skrin).

## Fungsi susun atur Tmux

Kerana Tmux boleh diprogramkan, satu arahan tunggal boleh membina keseluruhan susun atur. Omarchy disertakan dengan empat fungsi untuk susun atur pembangun yang biasa. Jalankannya di dalam sesi Tmux. Senarai ringkasnya ada dalam [fungsi shell](28-shell-functions.md#dev-layouts).

`tdl [agent]` memulakan antara muka seperti IDE belahan tiga hala dengan editor anda di sebelah kiri, [ejen AI](32-ai.md) pilihan anda di sebelah kanan (seperti `c` untuk opencode atau `cx` untuk Claude atau `codex` untuk OpenAI), dan kemudian terminal di bahagian bawah.

Editor ialah apa sahaja yang ditunjuk oleh `$EDITOR`, jadi pilih Neovim (atau editor terminal lain) di bawah _Setup > Defaults > Editor_ terlebih dahulu. Plain, lalai pada pemasangan baharu, dibuka dalam tetingkapnya sendiri dan bukannya dalam pane.

Jadi `tdl c` akan memulakan ini (atau hanya `ic`):

![Susun atur tdl: editor di sebelah kiri, ejen di sebelah kanan, dan terminal di sepanjang bahagian bawah](images/tmux-tdl.webp)

Anda juga boleh memulakan ejen kedua dengan `tdl c cx` (opencode + claude) (atau hanya `icx`):

![Susun atur tdl dengan dua ejen disusun di sebelah kanan](images/tmux-tdl2.webp)

Terdapat juga `tds`, yang memulakan belahan empat hala berbentuk segi empat sama dengan Neovim di kiri atas, pemantau diff langsung di kanan atas, terminal di kiri bawah, dan opencode di kanan bawah. Ia memerlukan Hunk daripada _Install > CLI_ dan OpenCode daripada _Install > AI > CLI_.

Anda juga boleh memulakan konfigurasi susun atur ini untuk setiap subdirektori dalam direktori semasa menggunakan `tdlm [agent]`, kemudian menavigasi menggunakan `Alt + 1/2/3/4/5/...`:

![Susun atur tdlm dengan satu tetingkap tmux bagi setiap folder projek](images/tmux-tdlm.webp)

Akhir sekali, anda boleh memulakan sekumpulan ejen menggunakan `tsl [panes] [command]`. Jadi `tsl 4 c` akan memberikan anda grid empat hala ejen opencode:

![Susun atur tsl dengan empat ejen dalam grid](images/tmux-tsl.webp)
