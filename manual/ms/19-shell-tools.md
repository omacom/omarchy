# Alat Shell

Selain alat Linux standard, Omarchy juga disertakan dengan sekumpulan alat shell yang dipertingkatkan. Berikut ialah yang paling penting.

## fzf

[fzf](https://junegunn.github.io/fzf/) memberi anda carian fuzzy bagi fail melalui alias `ff`. Pergi ke mana-mana direktori, taip `ff`, dan anda akan dapat mencari secara fuzzy mana-mana fail dalam pokok itu, sambil melihat pratonton fail yang anda sedang saring di sebelah kanan.

Anda boleh menggunakan `Ctrl + R` untuk menggunakan fzf bagi mencari secara fuzzy dalam sejarah arahan anda.

Neovim mempunyai pencari fail fuzzy yang sama jenisnya terbina dalam pada `Space Space`.

Manual penuh boleh didapati melalui `man fzf`.

## Zoxide

[Zoxide](https://github.com/ajeetdsouza/zoxide) ialah pengganti untuk cd. Ia mengingati direktori yang pernah anda masuki, supaya anda boleh melompat ke sana dengan lebih mudah pada kali seterusnya. Katakan anda buat `cd ~/.config/omarchy` sekali. Kali seterusnya, anda hanya perlu buat `cd omarchy` (atau bahkan hanya `cd oma`), dan Zoxide akan membawa anda terus ke sana.

Manual penuh boleh didapati melalui `man zoxide`.

## ripgrep

[ripgrep](https://github.com/BurntSushi/ripgrep) mencari kandungan fail dengan menggunakan `rg <pattern> <path>`, seperti `rg Controller app/` untuk mencari semua sebutan `Controller` dalam direktori app.

Alat ini juga digunakan oleh Neovim apabila anda menaip `Space S G`.

Manual penuh boleh didapati melalui `man rg`.

## eza

[eza](https://eza.rocks/) ialah pengganti untuk ls. Ia memberi anda penyenaraian direktori dengan lebih banyak maklumat, warna, dan ikon. Secara lalai, eza telah dialiaskan sebagai ls. Anda juga boleh menggunakan `lt` untuk mendapatkan penyenaraian dua tahap kedalaman bersarang. `lsa` memberi anda penyenaraian termasuk fail tersembunyi. Dan `lta` penyenaraian bersarang dengan fail tersembunyi.

Manual penuh boleh didapati melalui `man eza`.

## fd

[fd](https://github.com/sharkdp/fd) ialah pengganti untuk `find` yang lebih mudah digunakan. Gunakan `fd person.rb` untuk mencari fail bernama `person.rb` dalam pokok semasa. `fd person.rb /` akan mencari seluruh sistem fail. `fd person.rb / -H` mencari seluruh sistem fail, termasuk direktori tersembunyi.

Manual penuh boleh didapati melalui `man fd`.

## bat

[bat](https://github.com/sharkdp/bat) ialah `cat` dengan penyerlahan sintaks, nombor baris, dan paging. Jalankan `bat somefile.rb` dan anda akan faham mengapa sukar untuk kembali semula. Ia juga secara senyap bekerja untuk anda di tempat lain: ialah yang mewarnakan halaman man anda, dan yang memaparkan pratonton dalam `ff`.

Manual penuh boleh didapati melalui `man bat`.

## tldr

[tldr](https://tldr.sh/) ialah penawar kepada halaman man yang bermula dengan tiga skrin sejarah sebelum menunjukkan walau satu contoh pun. `tldr tar` memberi anda segelintir cara penggunaan yang sebenarnya anda mahukan.

## yt-dlp

[yt-dlp](https://github.com/yt-dlp/yt-dlp) memuat turun video daripada YouTube dan ratusan laman lain. `yt-dlp <url>` mengambil kualiti terbaik yang tersedia ke dalam direktori semasa.

Manual penuh boleh didapati melalui `man yt-dlp`.

## try

[try](https://github.com/tobi/try) memudahkan pengurusan eksperimen pengaturcaraan dengan direktori bercop tarikh. Semua eksperimen berada dalam `~/Work/tries` dan anda boleh mengaksesnya melalui `try`.

Omarchy tidak menambahkan direktori `bin/` sesuatu projek ke dalam `PATH` secara automatik. Jalankan alat setempat projek yang dipercayai dengan laluan relatif yang eksplisit, seperti `bin/rails` atau `./bin/dev`.
