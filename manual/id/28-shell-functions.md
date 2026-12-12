# Fungsi Shell

Omarchy dilengkapi dengan serangkaian fungsi shell: perintah singkat yang Anda ketik di terminal untuk menyederhanakan tugas-tugas umum dan membungkus pemanggilan parameter yang rumit.

## Kompresi

- `compress [file/dir]`: Buat arsip tar.gz dari file/dir tersebut.
- `decompress [file.tar.gz]`: Ekstrak file tar.gz.

## Drive

- `iso2sd [image.iso]`: Buat drive yang dapat di-boot pada kartu SD menggunakan file iso yang dirujuk dan memilih drive secara interaktif.
- `format-drive [device] [name]`: Format seluruh disk dengan satu partisi exFAT (yang juga berfungsi di Windows dan macOS). Jalankan tanpa argumen untuk melihat drive yang tersedia. Hati-hati!

## Layout pengembangan

Layout pengembangan multi-panel instan untuk Tmux. Lihat [Fungsi layout Tmux](25-terminal.md#tmux-layout-functions) untuk melihat tampilan masing-masing.

- `tdl [ai]`: Buat Tmux Dev Layout dengan editor Anda, agen AI, dan terminal. Gunakan alias agen, seperti `tdl c` untuk opencode atau `tdl cx` untuk Claude Code, atau berikan agen kedua untuk menjalankan keduanya, seperti `tdl c cx`. Atur editor terminal seperti Neovim di _Setup > Defaults > Editor_ agar muncul di panel kiri; Plain membuka di jendelanya sendiri.
- `tds`: Buat Tmux Dev Square dengan Neovim, pemantauan diff (melalui `hunk diff --watch`), terminal, dan opencode. Instal Hunk dari _Install > CLI_ dan OpenCode dari _Install > AI > CLI_ terlebih dahulu.
- `tdlm [ai]`: Buat jendela `tdl` untuk setiap subdirektori di direktori saat ini.
- `tsl [count] [command]`: Buat sekumpulan panel yang disusun dalam grid, semuanya menjalankan perintah yang sama (cocok untuk agen AI).

Layout yang sama tersedia untuk [Herdr](29-tuis.md#herdr) sebagai `hdl`, `hds`, `hdlm`, dan `hsl`.

## Worktree Git

Worktree adalah checkout kedua dari repositori yang sama di direktorinya sendiri, sehingga Anda dapat mengerjakan dua branch sekaligus.

- `ga [branch]`: Buat worktree dan branch baru di samping repositori saat ini dan langsung masuk ke dalamnya.
- `gd`: Hapus worktree saat ini dan branch-nya (meminta konfirmasi terlebih dahulu).

## Pengawas Rsync

- `rsw [source] [destination]`: Mulai pengawas latar belakang yang melakukan rsync dari sumber ke tujuan setiap kali ada perubahan. Tujuan dapat berupa host jarak jauh, seperti `rsw ~/Work/app nyc-dev:Work/app`.
- `lsw`: Tampilkan semua pengawas yang aktif.
- `dsw`: Hentikan semua pengawas yang aktif.

## Penerusan port SSH

Ideal untuk melakukan pengembangan web dengan hak istimewa secure-context localhost terhadap mesin jarak jauh.

- `fip`: Teruskan satu atau beberapa port dari host jarak jauh ke localhost melalui SSH.
- `dip`: Putuskan satu atau beberapa port yang diteruskan.
- `lip`: Tampilkan semua penerusan port SSH yang aktif.

Misalnya Anda memulai server pengembangan pada port `3000` di mesin yang dapat diakses sebagai `nyc-dev`, maka Anda dapat menjalankan `fip nyc-dev 3000` untuk meneruskan port tersebut, sehingga `localhost:3000` benar-benar mencapai `nyc-dev:3000`, tetapi tanpa perlu sertifikat SSL untuk membuat secure context yang diperlukan untuk menguji web socket atau sejenisnya.

## Koneksi ulang SSH

`ssh` sendiri dibungkus dalam fungsi yang membersihkan terminal jika koneksi terputus saat Tmux, Herdr, atau editor jarak jauh telah menguasainya, lalu secara otomatis menyambung kembali ketika sesi interaktif terputus (`Ctrl + C` menghentikan loop percobaan ulang).
