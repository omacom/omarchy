# Fungsi Shell

Omarchy dilengkapi dengan satu set fungsi shell: perintah ringkas yang anda taip dalam terminal yang memudahkan tugasan biasa dan membungkus panggilan parameter yang berbelit-belit.

## Pemampatan

- `compress [file/dir]`: Cipta arkib tar.gz daripada fail/dir.
- `decompress [file.tar.gz]`: Kembangkan fail tar.gz.

## Pemacu

- `iso2sd [image.iso]`: Cipta pemacu boleh boot pada kad SD menggunakan fail iso yang dirujuk dan memilih pemacu secara interaktif.
- `format-drive [device] [name]`: Format keseluruhan cakera dengan satu partition exFAT (yang turut berfungsi pada Windows dan macOS). Jalankannya tanpa argumen untuk melihat pemacu yang tersedia. Berhati-hati!

## Susun atur Dev

Susun atur pembangunan berbilang anak tetingkap segera untuk Tmux. Lihat [Fungsi susun atur Tmux](25-terminal.md#tmux-layout-functions) untuk melihat rupa setiap satunya.

- `tdl [ai]`: Cipta Tmux Dev Layout dengan editor anda, ejen AI, dan terminal. Gunakan alias ejen, seperti `tdl c` untuk opencode atau `tdl cx` untuk Claude Code, atau berikan ejen kedua untuk menjalankan kedua-duanya, seperti `tdl c cx`. Tetapkan editor terminal seperti Neovim di bawah _Setup > Defaults > Editor_ untuk mendapatkannya dalam anak tetingkap kiri; Plain dibuka dalam tetingkapnya sendiri.
- `tds`: Cipta Tmux Dev Square dengan Neovim, pemantauan diff (melalui `hunk diff --watch`), terminal, dan opencode. Pasang Hunk daripada _Install > CLI_ dan OpenCode daripada _Install > AI > CLI_ terlebih dahulu.
- `tdlm [ai]`: Cipta tetingkap `tdl` untuk setiap subdirektori dalam direktori semasa.
- `tsl [count] [command]`: Cipta sekumpulan anak tetingkap yang dijubinkan dalam grid, semuanya menjalankan perintah yang sama (hebat untuk ejen AI).

Susun atur yang sama tersedia untuk [Herdr](29-tuis.md#herdr) sebagai `hdl`, `hds`, `hdlm`, dan `hsl`.

## Worktree Git

Worktree ialah checkout kedua bagi repositori yang sama dalam direktorinya sendiri, supaya anda boleh bekerja pada dua branch pada masa yang sama.

- `ga [branch]`: Cipta worktree dan branch baharu di sebelah repositori semasa dan terus masuk ke dalamnya.
- `gd`: Alih keluar worktree semasa dan branchnya (meminta pengesahan terlebih dahulu).

## Pemantau Rsync

- `rsw [source] [destination]`: Mulakan pemantau latar belakang yang melakukan rsync daripada sumber ke destinasi setiap kali ada apa-apa berubah. Destinasi boleh jadi hos jauh, seperti `rsw ~/Work/app nyc-dev:Work/app`.
- `lsw`: Senaraikan semua pemantau aktif.
- `dsw`: Hentikan semua pemantau aktif.

## Pemajuan port SSH

Sesuai untuk melakukan pembangunan web dengan keistimewaan konteks selamat localhost terhadap mesin jauh.

- `fip`: Majukan satu atau lebih port daripada hos jauh ke localhost melalui SSH.
- `dip`: Putuskan satu atau lebih port yang dimajukan.
- `lip`: Senaraikan semua pemajuan port SSH yang aktif.

Katakan anda memulakan pelayan dev pada port `3000` pada mesin yang boleh diakses sebagai `nyc-dev`, kemudian anda boleh menjalankan `fip nyc-dev 3000` untuk memajukan port itu, supaya `localhost:3000` sebenarnya mencapai `nyc-dev:3000`, tetapi tanpa memerlukan sijil SSL untuk mewujudkan konteks selamat yang diperlukan untuk menguji soket web atau yang seumpamanya.

## Penyambungan semula SSH

`ssh` itu sendiri dibungkus dalam fungsi yang membersihkan terminal jika sambungan terputus semasa Tmux, Herdr, atau editor jauh telah mengambil alihnya, dan kemudian menyambung semula secara automatik apabila sesi interaktif terputus (`Ctrl + C` menghentikan gelung cuba semula).
