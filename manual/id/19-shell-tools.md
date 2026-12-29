# Alat Shell

Selain alat Linux standar, Omarchy juga menyertakan sejumlah alat shell yang ditingkatkan. Berikut adalah yang paling penting.

## fzf

[fzf](https://junegunn.github.io/fzf/) memberi Anda pencarian file secara fuzzy melalui alias `ff`. Buka direktori mana pun, ketik `ff`, dan Anda akan bisa menemukan file apa pun di pohon direktori itu secara fuzzy, sambil melihat pratinjau file yang sedang Anda persempit di sisi kanan.

Anda dapat menggunakan `Ctrl + R` untuk menggunakan fzf guna mencari riwayat perintah Anda secara fuzzy.

Neovim memiliki pencari file fuzzy sejenis yang terpasang bawaan pada `Space Space`.

Manual lengkapnya dapat ditemukan melalui `man fzf`.

## Zoxide

[Zoxide](https://github.com/ajeetdsouza/zoxide) adalah pengganti cd. Alat ini mengingat direktori yang pernah Anda kunjungi, sehingga Anda dapat melompat ke sana lagi dengan lebih mudah lain kali. Misalnya Anda menjalankan `cd ~/.config/omarchy` sekali. Lain kali, Anda cukup menjalankan `cd omarchy` (atau bahkan cukup `cd oma`), dan Zoxide akan membawa Anda langsung ke sana.

Manual lengkapnya dapat ditemukan melalui `man zoxide`.

## ripgrep

[ripgrep](https://github.com/BurntSushi/ripgrep) mencari isi file dengan menggunakan `rg <pattern> <path>`, seperti `rg Controller app/` untuk menemukan semua penyebutan `Controller` di direktori app.

Alat ini juga digunakan oleh Neovim ketika Anda mengetik `Space S G`.

Manual lengkapnya dapat ditemukan melalui `man rg`.

## eza

[eza](https://eza.rocks/) adalah pengganti ls. Alat ini memberi Anda daftar direktori dengan lebih banyak informasi, warna, dan ikon. Secara default, eza telah dialiaskan sebagai ls. Anda juga dapat menggunakan `lt` untuk mendapatkan daftar bersarang sedalam dua tingkat. `lsa` memberi Anda daftar yang menyertakan file tersembunyi. Dan `lta` daftar bersarang dengan file tersembunyi.

Manual lengkapnya dapat ditemukan melalui `man eza`.

## fd

[fd](https://github.com/sharkdp/fd) adalah pengganti `find` yang lebih mudah digunakan. Gunakan `fd person.rb` untuk menemukan file bernama `person.rb` di dalam pohon direktori saat ini. `fd person.rb /` akan mencari di seluruh sistem file. `fd person.rb / -H` mencari di seluruh sistem file, termasuk direktori tersembunyi.

Manual lengkapnya dapat ditemukan melalui `man fd`.

## bat

[bat](https://github.com/sharkdp/bat) adalah `cat` dengan penyorotan sintaks, nomor baris, dan paging. Jalankan `bat somefile.rb` dan Anda akan melihat mengapa sulit untuk kembali lagi. Alat ini juga diam-diam bekerja untuk Anda di tempat lain: inilah yang mewarnai halaman man Anda, dan yang merender pratinjau di `ff`.

Manual lengkapnya dapat ditemukan melalui `man bat`.

## tldr

[tldr](https://tldr.sh/) adalah penawar untuk halaman man yang dibuka dengan tiga layar berisi sejarah sebelum menunjukkan satu contoh pun kepada Anda. `tldr tar` memberi Anda segelintir cara pemanggilan yang sebenarnya Anda inginkan.

## yt-dlp

[yt-dlp](https://github.com/yt-dlp/yt-dlp) mengunduh video dari YouTube dan ratusan situs lainnya. `yt-dlp <url>` mengambil kualitas terbaik yang tersedia ke direktori saat ini.

Manual lengkapnya dapat ditemukan melalui `man yt-dlp`.

## try

[try](https://github.com/tobi/try) memudahkan pengelolaan eksperimen pemrograman dengan direktori berstempel tanggal. Semua eksperimen berada di `~/Work/tries` dan Anda dapat mengaksesnya melalui `try`.

Omarchy tidak menambahkan direktori `bin/` milik proyek ke `PATH` secara otomatis. Jalankan alat lokal proyek yang tepercaya dengan jalur relatif eksplisit, seperti `bin/rails` atau `./bin/dev`.
