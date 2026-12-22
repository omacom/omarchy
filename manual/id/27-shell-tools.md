# Alat Shell

Selain alat standar Linux, Omarchy juga dilengkapi dengan sejumlah alat yang ditingkatkan untuk shell, command line tempat kamu mengetik di terminal. Berikut ini yang paling penting.

| Tool | Fungsi |
| --- | --- |
| `ff` (fzf) | Mencari file secara fuzzy |
| `cd` (Zoxide) | Melompat ke direktori yang pernah kamu kunjungi |
| `rg` (ripgrep) | Mencari isi file |
| `ls` (eza) | Menampilkan isi direktori |
| `fd` | Menemukan file berdasarkan nama |
| `bat` | Menampilkan file dengan penyorotan sintaks |
| `tldr` | Contoh singkat untuk perintah apa pun |
| `yt-dlp` | Mengunduh video |
| `try` | Menjaga eksperimen pemrograman tetap tertata |

## fzf

[fzf](https://junegunn.github.io/fzf/) memberimu pencarian file secara fuzzy lewat alias `ff`. Pergi ke direktori mana pun, ketik `ff`, dan kamu akan bisa mencari secara fuzzy hingga menemukan file mana pun di tree tersebut, sambil melihat pratinjau file yang sedang kamu persempit di sisi kanan.

Kamu bisa memakai `Ctrl + R` untuk menggunakan fzf untuk mencari secara fuzzy lewat riwayat perintahmu.

Neovim memiliki pencari file fuzzy yang sama yang sudah terpasang di dalamnya pada `Space Space`.

Manual lengkapnya bisa ditemukan lewat `man fzf`.

## Zoxide

[Zoxide](https://github.com/ajeetdsouza/zoxide) adalah pengganti cd. Ia mengingat direktori yang pernah kamu kunjungi, jadi kamu bisa lebih mudah melompat ke sana lain kali. Misalnya kamu menjalankan `cd ~/.config/omarchy` sekali. Lain kali, kamu cukup menjalankan `cd omarchy` (atau bahkan cukup `cd oma`), dan Zoxide akan membawamu langsung ke sana.

Manual lengkapnya bisa ditemukan lewat `man zoxide`.

## ripgrep

[ripgrep](https://github.com/BurntSushi/ripgrep) mencari isi file dengan menggunakan `rg <pattern> <path>`, seperti `rg Controller app/` untuk menemukan semua penyebutan `Controller` di direktori app.

Alat ini juga digunakan oleh Neovim saat kamu mengetik `Space S G`.

Manual lengkapnya bisa ditemukan lewat `man rg`.

## eza

[eza](https://eza.rocks/) adalah pengganti ls. Ia memberimu daftar isi direktori dengan lebih banyak informasi, warna, dan ikon. Secara default, eza telah diberi alias sebagai ls. Kamu juga bisa memakai `lt` untuk mendapatkan daftar dengan dua tingkat kedalaman bersarang. `lsa` memberimu daftar yang mencakup file tersembunyi. Dan `lta` daftar bersarang dengan file tersembunyi.

Manual lengkapnya bisa ditemukan lewat `man eza`.

## fd

[fd](https://github.com/sharkdp/fd) adalah pengganti `find` yang lebih mudah digunakan. Gunakan `fd person.rb` untuk menemukan file bernama `person.rb` di dalam tree saat ini. `fd person.rb /` akan mencari di seluruh sistem file. `fd person.rb / -H` mencari di seluruh sistem file, termasuk direktori tersembunyi.

Manual lengkapnya bisa ditemukan lewat `man fd`.

## bat

[bat](https://github.com/sharkdp/bat) adalah `cat` dengan penyorotan sintaks, nomor baris, dan paging. Jalankan `bat somefile.rb` dan kamu akan paham kenapa sulit untuk kembali lagi. Ia juga diam-diam bekerja untukmu di tempat lain: dialah yang mewarnai halaman man-mu (manual yang kamu buka dengan `man`), dan yang merender pratinjau di `ff`.

Manual lengkapnya bisa ditemukan lewat `man bat`.

## tldr

[tldr](https://tldr.sh/) adalah penawar untuk halaman man yang dibuka dengan tiga layar sejarah sebelum menunjukkan satu contoh pun kepadamu. `tldr tar` memberimu segelintir cara pemanggilan yang sebenarnya kamu inginkan.

## yt-dlp

[yt-dlp](https://github.com/yt-dlp/yt-dlp) mengunduh video dari YouTube dan ratusan situs lainnya. `yt-dlp <url>` mengambil kualitas terbaik yang tersedia ke direktori saat ini.

Manual lengkapnya bisa ditemukan lewat `man yt-dlp`.

## try

[try](https://github.com/tobi/try) memudahkan pengelolaan eksperimen pemrograman dengan direktori berstempel tanggal. Semua eksperimen tinggal di `~/Work/tries` dan kamu bisa mengaksesnya lewat `try`.

## Direktori bin proyek

Omarchy tidak menambahkan direktori `bin/` milik sebuah proyek ke `PATH` secara otomatis. Jalankan alat lokal proyek yang tepercaya dengan path relatif yang eksplisit, seperti `bin/rails` atau `./bin/dev`.
