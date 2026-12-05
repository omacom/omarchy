# Fungsi Shell

Omarchy dilengkapi dengan serangkaian fungsi shell untuk menyederhanakan tugas-tugas umum dan membungkus pemanggilan parameter yang rumit.

## Kompresi

- `compress [file/dir]`: Membuat arsip tar.gz dari file/dir.
- `decompress [file.tar.gz]`: Mengekstrak file tar.gz.

## Drive

- `iso2sd [image.iso]`: Membuat drive yang dapat di-boot pada kartu SD menggunakan file iso yang dirujuk dan memilih drive secara interaktif.
- `format-drive [device] [name]`: Memformat seluruh disk dengan satu partisi exFAT (yang juga berfungsi di Windows dan macOS). Jalankan tanpa argumen untuk melihat drive yang tersedia. Hati-hati!

## Layout pengembangan

Layout pengembangan multi-panel instan untuk tmux:

- `tdl [ai]`: Membuat Tmux Dev Layout dengan editor Anda, agen AI, dan terminal. Gunakan alias agen, seperti `tdl c` untuk opencode atau `tdl cx` untuk Claude Code, atau berikan agen kedua untuk menjalankan keduanya, seperti `tdl c cx`. Tetapkan editor terminal seperti Neovim di _Setup > Defaults > Editor_ untuk menampilkannya di panel kiri; Plain terbuka di jendelanya sendiri.
- `tds`: Membuat Tmux Dev Square dengan Neovim, pemantauan diff (melalui `hunk diff --watch`), terminal, dan opencode. Instal Hunk dari _Install > CLI_ dan OpenCode dari _Install > AI > CLI_ terlebih dahulu.
- `tdlm [ai]`: Membuat jendela `tdl` untuk setiap subdirektori di direktori saat ini.
- `tsl [count] [command]`: Membuat sekumpulan panel yang disusun dalam grid, semuanya menjalankan perintah yang sama (bagus untuk agen AI).

Layout yang sama tersedia untuk Herdr sebagai `hdl`, `hds`, `hdlm`, dan `hsl`.

## Worktree Git

- `ga [branch]`: Membuat worktree dan branch baru di samping repositori saat ini dan langsung masuk ke dalamnya.
- `gd`: Menghapus worktree saat ini dan branch-nya (meminta konfirmasi terlebih dahulu).

## Pengawas Rsync

- `rsw [source] [destination]`: Memulai pengawas latar belakang yang melakukan rsync dari sumber ke tujuan setiap kali ada perubahan. Tujuan dapat berupa host jarak jauh, seperti `rsw ~/Work/app nyc-dev:Work/app`.
- `lsw`: Menampilkan semua pengawas yang aktif.
- `dsw`: Menghentikan semua pengawas yang aktif.

## Penerusan Port SSH

Ideal untuk melakukan pengembangan web dengan hak istimewa secure-context localhost terhadap mesin jarak jauh.

- `fip`: Meneruskan satu atau lebih port dari host jarak jauh ke localhost melalui SSH.
- `dip`: Memutuskan satu atau lebih port yang diteruskan.
- `lip`: Menampilkan semua penerusan port SSH yang aktif.

Misalkan Anda memulai server pengembangan pada port `3000` di mesin yang dapat diakses sebagai `nyc-dev`, maka Anda dapat menjalankan `fip nyc-dev 3000` untuk meneruskan port tersebut, sehingga `localhost:3000` benar-benar mencapai `nyc-dev:3000`, tetapi tanpa memerlukan sertifikat SSL untuk membuat secure context yang diperlukan untuk menguji web socket atau sejenisnya.

## Koneksi Ulang SSH

`ssh` itu sendiri dibungkus dalam fungsi yang membersihkan terminal jika koneksi terputus saat tmux, Herdr, atau editor jarak jauh telah menguasainya, lalu secara otomatis terhubung kembali saat sesi interaktif terputus (Ctrl-C menghentikan loop percobaan ulang).
