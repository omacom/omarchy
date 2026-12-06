# File Konfigurasi (Dotfiles)

Hampir semua hal tentang Omarchy diatur dalam file teks biasa, dan mengubah pengaturan Anda berarti mengedit salah satunya. Di Linux file-file ini disebut dotfiles, karena mereka berada di folder tersembunyi yang namanya diawali dengan titik. Ada dua tempat yang perlu diketahui:

- `~/.config` menyimpan file-file Anda, untuk perubahan Anda. Update membiarkannya saja, kecuali pada kesempatan langka ketika sebuah update harus mengembalikan sebuah config ke aslinya, dan dalam hal itu versi Anda disimpan di sebelahnya sebagai file `.bak.<timestamp>`.
- `/usr/share/omarchy` menyimpan default bawaan Omarchy sendiri. Jangan edit file-file ini: mereka adalah milik paket Omarchy, jadi perubahan Anda akan langsung ditimpa pada update berikutnya. Untuk mengubah sebuah default, timpa nilainya di `~/.config` sebagai gantinya.

Cara masuk termudah adalah menu Omarchy (`Super + Space`): _Setup > Keyboard > Keybindings_, _Setup > Input_, dan _Setup > Config > [file]_ membuka config-config kunci di editor Anda (Plain pada instalasi baru, Neovim pada mesin yang diinstal sebelum 4.6; ubah di bawah _Setup > Defaults > Editor_). Ketika Anda mengedit file dengan cara ini, apa pun yang perlu dimulai ulang akan dimulai ulang untuk Anda ketika Anda menutup editor.

### File-file kunci

| File                  | Purpose              |
| ----------------------- | --------------------- |
| `~/.config/hypr/hyprland.lua` | Config Hyprland utama. Memuat default Omarchy ditambah file override Anda di bawah ini. [Pelajari lebih lanjut tentang config Hyprland](https://wiki.hypr.land/Configuring/).  |
| `~/.config/hypr/bindings.lua` | Hotkey Anda sendiri dan override terhadap default. |
| `~/.config/hypr/monitors.lua` | Pengaturan monitor yang tidak dicakup oleh panel monitor, seperti rotasi, mode tambahan, atau membiarkan monitor mati. |
| `~/.config/hypr/input.lua` | Mengontrol tata letak keyboard, mouse, dan pengaturan trackpad Anda. |
| `~/.config/hypr/looknfeel.lua` | Mengontrol celah, batas, animasi, dan tampilan lainnya. |
| `~/.config/hypr/autostart.lua` | Mengontrol proses tambahan yang dimulai bersama sesi. |
| `~/.config/omarchy/shell.json` | Mengontrol shell Omarchy: posisi bar, tata letak, dan widget, ditambah screensaver, penguncian, dan waktu idle. |
| `~/.config/foot/foot.ini` | Mengontrol terminal Anda (foot adalah defaultnya). |
| `~/.XCompose` | Mendefinisikan emoji akses cepat dan pelengkapan otomatis nama/email Anda. Pastikan untuk menjalankan `omarchy restart xcompose` setelah membuat perubahan. |

Jika pada akhirnya Anda membuat banyak perubahan untuk menyesuaikan pengaturan Anda sendiri, ada baiknya mencadangkan semua dotfiles ini. [Stow adalah cara yang bagus untuk melakukannya](https://www.youtube.com/watch?v=NoFiYOqnC4o).

### Mengembalikan ke default

Jika Anda mengacaukan konfigurasi Anda, ada tiga tingkat pembatalan, dari ringan sampai drastis:

| What | How | What it does |
| --- | --- | --- |
| Satu config | _Update > Config_ di menu Omarchy | Mengembalikan config yang Anda pilih ke default Omarchy |
| Semua config | `omarchy reinstall configs` | Mengembalikan setiap config ke default |
| Config dan paket | `omarchy reinstall` | Menginstal ulang semua paket Omarchy default, menempatkan Anda di saluran stable (edge di Apple Silicon), menurunkan paket apa pun yang terlalu baru, dan mengembalikan semua file konfigurasi |

Ketiganya menimpa perubahan Anda sendiri pada config yang mereka kembalikan, jadi salin dulu apa pun yang ingin Anda simpan.

Jika masalahnya berasal dari update bukan dari edit Anda sendiri, [kembali ke snapshot](48-system-snapshots.md) sebagai gantinya.

### Mengubah hotkey

Anda dapat mengubah hampir setiap default dari `~/.config`, seperti hotkey default. Edit `~/.config/hypr/bindings.lua` untuk, katakanlah, mengganti [Obsidian](https://obsidian.md/) dengan [Joplin](https://joplinapp.org/) (instal dengan `omarchy pkg add joplin-bin`):

```lua
o.rebind("SUPER + SHIFT + O", "Joplin", "joplin-desktop")
```

`o.rebind` menghapus binding yang ada sebelum menambahkan penggantinya. Ia menerima argumen yang sama seperti `o.bind`, termasuk helper peluncuran dan opsi binding. Gunakan `o.bind` untuk menambahkan binding, atau `hl.unbind` untuk menghapusnya tanpa menggantinya.

### Menjalankan aplikasi Anda sendiri bersama sesi

Jika Anda ingin sesuatu berjalan setiap kali Anda masuk, seperti daemon sinkronisasi, aplikasi chat, atau skrip Anda sendiri, masukkan ke `~/.config/hypr/autostart.lua`:

```lua
o.launch_on_start("my-service")
```

Itu menjalankan perintah sebagai bagian dari sesi, jadi perintah tersebut dibersihkan dengan benar ketika Anda keluar lagi.

### Menambahkan export, fungsi, dan alias shell Anda sendiri

Omarchy disertai banyak alias ergonomis dan fungsi yang membantu, tetapi sangat umum ingin menambahkan milik Anda sendiri. Tambahkan alias, fungsi, dan export di `~/.bashrc`. File ini tidak akan ditimpa pada update. Jika Anda ingin mengubah default Omarchy mana pun, Anda juga dapat melakukannya dengan aman di sini.

### Mengatur variabel lingkungan untuk desktop

Variabel yang harus dilihat oleh seluruh desktop, bukan hanya terminal Anda, ditempatkan di file-file di bawah `~/.config/uwsm/env.d/` (UWSM adalah manajer sesi yang memulai desktop). File-file ini dijalankan sebelum desktop Anda dimulai, jadi kesalahan shell di salah satunya dapat mengirim Anda kembali ke layar login. Biarkan terminal yang berfungsi tetap terbuka saat mengeditnya. Untuk menonaktifkan sebuah override, pindahkan keluar dari `env.d`. Lihat [pemulihan login](50-troubleshooting.md#my-password-is-accepted-but-i-return-to-the-login-screen) jika sebuah perubahan membuat Anda tidak bisa masuk.

### Menambahkan entri menu Anda sendiri

Menu Omarchy (`Super + Space`) dapat diperluas dengan baris Anda sendiri dengan mengedit `~/.config/omarchy/extensions/omarchy-menu.jsonc`. Entri dikunci oleh id bertitik, dan id itulah yang menempatkannya di pohon, jadi `personal` muncul di menu root dan `personal.notes` muncul di dalamnya:

```jsonc
"personal": {"icon":"","label":"Personal"},
"personal.notes": {"icon":"󰎞","label":"Notes","action":"omarchy-launch-editor ~/notes"},
```

Menggunakan kembali id yang ada dan Anda menimpa baris itu alih-alih menambahkan yang baru. File ini disertai semua field yang tersedia yang didokumentasikan sebagai komentar.

### Menjalankan skrip pada peristiwa sistem

Omarchy memicu hook pada beberapa momen, dan Anda dapat menggantungkan skrip Anda sendiri padanya. Mereka berada di `~/.config/omarchy/hooks/<event>.d/`, satu direktori per peristiwa, dan setiap file di sana yang tidak berakhiran `.sample` berjalan dengan bash, sebagai pengguna Anda, ketika peristiwa itu terjadi:

| Event | When it runs |
| ----- | ------------ |
| `post-boot` | Tepat setelah desktop dimulai |
| `post-update` | Menjelang akhir `omarchy update`, setelah paket, migrasi, dan mulai ulang layanan, sebelum alat mise diperbarui |
| `pre-refresh-pacman` | Setelah `omarchy refresh pacman` menyinkronkan ulang konfigurasi paket, sebelum ia memperbarui paket; pergantian saluran menjalankannya selama langkah refresh yang sama itu |
| `theme-set` | Setelah perubahan tema (nama tema di `$1`) |
| `font-set` | Setelah perubahan font (nama font di `$1`) |
| `battery-low` | Ketika baterai lemah (persentase di `$1`) |

Setiap direktori tersebut sudah menyimpan file `.sample` yang menunjukkan bentuk sebuah hook. Lepaskan `.sample` dari nama untuk menggunakannya. Untuk menginstal skrip yang telah Anda tulis di tempat lain, gunakan `omarchy hook install post-boot ~/my-hook`, yang menyalinnya masuk dan membuatnya dapat dieksekusi.

Dua catatan untuk hook paket:

- `pre-refresh-pacman` adalah tempat repositori kustom atau baris `IgnorePkg` seharusnya berada, karena ia berjalan sebelum transaksi paket.
- Hook yang menggunakan `sudo` tidak akan meminta kata sandi Anda lagi: `post-update` berjalan selagi otorisasi sudo `omarchy update` masih segar, dan `pre-refresh-pacman` berjalan tepat setelah `omarchy refresh pacman` menggunakan sudo itu sendiri.

### Mengutak-atik Omarchy itu sendiri

Dengar, ini komputer Anda. Anda dapat melakukan apa pun yang Anda inginkan dengannya. Tetapi jika Anda bersikeras mengubah file internal Omarchy, jangan edit `/usr/share/omarchy`. Beralihlah ke saluran dev melalui _Update > Channel > Dev_ sebagai gantinya. Itu menautkan Omarchy ke checkout git dari kode sumber di `~/omarchy`, yang bebas Anda ubah sesuka hati. Tidak ada siapa pun di sini yang akan menyuruh-nyuruh Anda!
