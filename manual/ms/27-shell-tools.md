# Alat Shell

Selain alat Linux standard, Omarchy turut dilengkapi dengan pelbagai alat yang dipertingkat untuk shell, iaitu baris arahan tempat anda menaip dalam terminal. Berikut adalah yang utama.

| Alat | Fungsi |
| --- | --- |
| `ff` (fzf) | Cari fail dengan carian kabur |
| `cd` (Zoxide) | Lompat ke direktori yang pernah anda masuki |
| `rg` (ripgrep) | Cari kandungan fail |
| `ls` (eza) | Senaraikan direktori |
| `fd` | Cari fail mengikut nama |
| `bat` | Tunjuk fail dengan penyerlahan sintaks |
| `tldr` | Contoh ringkas untuk sebarang arahan |
| `yt-dlp` | Muat turun video |
| `try` | Pastikan eksperimen pengaturcaraan tersusun |

## fzf

[fzf](https://junegunn.github.io/fzf/) memberikan anda pencarian kabur untuk fail melalui alias `ff`. Pergi ke mana-mana direktori, taip `ff`, dan anda boleh mencari secara kabur mana-mana fail dalam pokok itu, sambil melihat pratonton fail yang sedang anda kecilkan carian padanya di sebelah kanan.

Anda boleh menggunakan `Ctrl + R` untuk menggunakan fzf bagi membuat carian kabur melalui sejarah arahan anda.

Neovim mempunyai pencari fail kabur yang sama jenisnya terbina dalam pada `Space Space`.

Manual penuh boleh didapati melalui `man fzf`.

## Zoxide

[Zoxide](https://github.com/ajeetdsouza/zoxide) adalah pengganti untuk cd. Ia mengingati direktori yang pernah anda masuki, supaya anda boleh melompat ke sana dengan lebih mudah pada kali seterusnya. Contohnya anda buat `cd ~/.config/omarchy` sekali. Kali seterusnya, anda hanya perlu buat `cd omarchy` (atau malah hanya `cd oma`), dan Zoxide akan membawa anda terus ke sana.

Manual penuh boleh didapati melalui `man zoxide`.

## ripgrep

[ripgrep](https://github.com/BurntSushi/ripgrep) mencari kandungan fail dengan menggunakan `rg <pattern> <path>`, seperti `rg Controller app/` untuk mencari semua sebutan `Controller` dalam direktori app.

Alat ini juga digunakan oleh Neovim apabila anda menaip `Space S G`.

Manual penuh boleh didapati melalui `man rg`.

## eza

[eza](https://eza.rocks/) adalah pengganti untuk ls. Ia memberikan anda penyenaraian direktori dengan lebih banyak maklumat, warna, dan ikon. Secara lalai, eza telah dialiaskan sebagai ls. Anda juga boleh menggunakan `lt` untuk mendapatkan penyenaraian dua tahap kedalaman sarang. `lsa` memberikan anda penyenaraian termasuk fail tersembunyi. Manakala `lta` penyenaraian bersarang dengan fail tersembunyi.

Manual penuh boleh didapati melalui `man eza`.

## fd

[fd](https://github.com/sharkdp/fd) adalah pengganti untuk `find` yang lebih mudah digunakan. Gunakan `fd person.rb` untuk mencari fail bernama `person.rb` dalam pokok semasa. `fd person.rb /` akan mencari di seluruh sistem fail. `fd person.rb / -H` mencari di seluruh sistem fail, termasuk direktori tersembunyi.

Manual penuh boleh didapati melalui `man fd`.

## bat

[bat](https://github.com/sharkdp/bat) adalah `cat` dengan penyerlahan sintaks, nombor baris, dan halaman. Jalankan `bat somefile.rb` dan anda akan faham mengapa sukar untuk kembali. Ia juga secara senyap bekerja untuk anda di tempat lain: ia yang mewarnakan halaman man anda (manual yang anda buka dengan `man`), dan yang memaparkan pratonton dalam `ff`.

Manual penuh boleh didapati melalui `man bat`.

## tldr

[tldr](https://tldr.sh/) adalah penawar kepada halaman man yang dibuka dengan tiga skrin sejarah sebelum menunjukkan walau satu contoh kepada anda. `tldr tar` memberikan anda segelintir cara penggunaan yang sebenarnya anda mahukan.

## yt-dlp

[yt-dlp](https://github.com/yt-dlp/yt-dlp) memuat turun video daripada YouTube dan ratusan laman lain. `yt-dlp <url>` mengambil kualiti terbaik yang tersedia ke dalam direktori semasa.

Manual penuh boleh didapati melalui `man yt-dlp`.

## try

[try](https://github.com/tobi/try) memudahkan pengurusan eksperimen pengaturcaraan dengan direktori bercop tarikh. Semua eksperimen berada dalam `~/Work/tries` dan anda boleh mengaksesnya melalui `try`.

## Direktori bin projek

Omarchy tidak menambahkan direktori `bin/` sesebuah projek ke dalam `PATH` secara automatik. Jalankan alat tempatan projek yang dipercayai dengan laluan relatif yang eksplisit, seperti `bin/rails` atau `./bin/dev`.
