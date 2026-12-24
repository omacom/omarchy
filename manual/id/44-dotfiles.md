# Berkas Konfigurasi (Dotfiles)

Hampir semua hal tentang Omarchy diatur dalam berkas teks biasa, dan mengubah pengaturan Anda berarti mengedit salah satunya. Di Linux, berkas-berkas ini disebut dotfiles, karena berkas-berkas ini tinggal di folder tersembunyi yang namanya dimulai dengan titik. Ada dua tempat yang perlu diketahui:

- `~/.config` menyimpan berkas-berkas Anda, untuk perubahan Anda. Pembaruan tidak akan mengganggunya, kecuali pada kesempatan langka ketika sebuah pembaruan harus mengembalikan sebuah konfigurasi ke aslinya, dan saat itu versi Anda disimpan di sampingnya sebagai berkas `.bak.<timestamp>`.
- `/usr/share/omarchy` menyimpan default bawaan Omarchy sendiri. Jangan edit berkas-berkas ini: berkas-berkas ini milik paket Omarchy, jadi perubahan Anda akan begitu saja ditimpa pada pembaruan berikutnya. Untuk mengubah sebuah default, timpa nilainya di `~/.config` sebagai gantinya.

Cara masuk yang paling mudah adalah menu Omarchy (`Super + Space`): _Setup > Keyboard > Keybindings_, _Setup > Input_, dan _Setup > Config > [file]_ membuka konfigurasi-konfigurasi kunci di editor Anda (Plain pada instalasi baru, Neovim pada mesin yang dipasang sebelum 4.6; ubah di bagian _Setup > Defaults > Editor_). Ketika Anda mengedit sebuah berkas dengan cara ini, apa pun yang perlu dimulai ulang akan dimulai ulang untuk Anda ketika Anda menutup editor.

### Berkas-berkas kunci

| Berkas                  | Kegunaan              |
| ----------------------- | --------------------- |
| `~/.config/hypr/hyprland.lua` | Konfigurasi utama Hyprland. Memuat default Omarchy plus berkas-berkas override Anda di bawah ini. [Pelajari lebih lanjut tentang konfigurasi Hyprland](https://wiki.hypr.land/Configuring/).  |
| `~/.config/hypr/bindings.lua` | Hotkey Anda sendiri dan override terhadap default. |
| `~/.config/hypr/monitors.lua` | Pengaturan monitor yang tidak dicakup oleh panel monitor, seperti rotasi, mode tambahan, atau membiarkan sebuah monitor tetap mati. |
| `~/.config/hypr/input.lua` | Mengatur tata letak keyboard, mouse, dan pengaturan trackpad Anda. |
| `~/.config/hypr/looknfeel.lua` | Mengatur celah, bingkai, animasi, dan tampilan selebihnya. |
| `~/.config/hypr/autostart.lua` | Mengatur proses tambahan yang dimulai bersama sesi. |
| `~/.config/omarchy/shell.json` | Mengatur shell Omarchy: posisi bar, tata letak, dan widget, plus waktu screensaver, penguncian, dan idle. |
| `~/.config/foot/foot.ini` | Mengatur terminal Anda (foot adalah defaultnya). |
| `~/.XCompose` | Menentukan emoji akses cepat dan pelengkapan otomatis nama/email Anda. Pastikan untuk menjalankan `omarchy restart xcompose` setelah membuat perubahan. |

Jika Anda akhirnya membuat banyak perubahan untuk menyesuaikan pengaturan Anda sendiri, sebaiknya cadangkan semua dotfiles ini. [Stow adalah cara yang bagus untuk melakukannya](https://www.youtube.com/watch?v=NoFiYOqnC4o).

### Mengembalikan ke default

Jika Anda mengacaukan konfigurasi Anda, ada tiga tingkat pembatalan, dari yang ringan sampai yang drastis:

| Apa | Cara | Apa yang dilakukannya |
| --- | --- | --- |
| Satu konfigurasi | _Update > Config_ di menu Omarchy | Mengembalikan konfigurasi yang Anda pilih ke default Omarchy |
| Semua konfigurasi | `omarchy reinstall configs` | Mengembalikan setiap konfigurasi ke default |
| Konfigurasi dan paket | `omarchy reinstall` | Menginstal ulang semua paket default Omarchy, menempatkan Anda di channel stable (edge di Apple Silicon), menurunkan versi paket apa pun yang terlalu baru, dan mengembalikan semua berkas konfigurasi |

Ketiganya menimpa perubahan Anda sendiri pada konfigurasi yang dikembalikannya, jadi salin dulu apa pun yang ingin Anda simpan.

Jika masalahnya berasal dari sebuah pembaruan dan bukan dari editan Anda sendiri, [kembali ke sebuah snapshot](48-system-snapshots.md) sebagai gantinya.

### Mengubah sebuah hotkey

Anda dapat mengubah hampir setiap default dari `~/.config`, seperti hotkey default. Edit `~/.config/hypr/bindings.lua` untuk, misalnya, mengganti [Obsidian](https://obsidian.md/) dengan [Joplin](https://joplinapp.org/) (instal dengan `omarchy pkg add joplin-bin`):

```lua
o.rebind("SUPER + SHIFT + O", "Joplin", "joplin-desktop")
```

`o.rebind` menghapus binding yang ada sebelum menambahkan penggantinya. Fungsi ini menerima argumen yang sama seperti `o.bind`, termasuk helper peluncuran dan opsi binding. Gunakan `o.bind` untuk menambahkan sebuah binding, atau `hl.unbind` untuk menghapusnya tanpa menggantinya.

### Menjalankan aplikasi Anda sendiri bersama sesi

Jika Anda ingin sesuatu berjalan setiap kali Anda masuk, seperti daemon sinkronisasi, aplikasi obrolan, atau skrip Anda sendiri, taruh di `~/.config/hypr/autostart.lua`:

```lua
o.launch_on_start("my-service")
```

Itu memulai perintah tersebut sebagai bagian dari sesi, jadi perintah itu dibersihkan dengan benar ketika Anda keluar lagi.

### Menambahkan export, fungsi, dan alias shell Anda sendiri

Omarchy disertai dengan banyak alias yang ergonomis dan fungsi yang membantu, tetapi sangat umum untuk ingin menambahkan milik Anda sendiri. Tambahkan alias, fungsi, dan export di `~/.bashrc`. Berkas ini tidak akan ditimpa pada pembaruan. Jika Anda ingin mengubah default Omarchy mana pun, Anda juga dapat melakukannya dengan aman di sini.

### Mengatur variabel lingkungan untuk desktop

Variabel yang harus dilihat oleh seluruh desktop, termasuk aplikasi grafis, tempatnya adalah di berkas-berkas di bawah `~/.config/uwsm/env.d/`. Helper sesi Omarchy membaca berkas-berkas Bash ini sebelum memulai Hyprland. Biarkan sebuah terminal yang berfungsi tetap terbuka saat mengeditnya. Untuk menonaktifkan sebuah override, pindahkan keluar dari `env.d`. Lihat [pemulihan login](50-troubleshooting.md#my-password-is-accepted-but-i-return-to-the-login-screen) jika sebuah perubahan menghalangi proses masuk.

### Menambahkan entri menu Anda sendiri

Menu Omarchy (`Super + Space`) dapat diperluas dengan baris Anda sendiri dengan mengedit `~/.config/omarchy/extensions/omarchy-menu.jsonc`. Entri-entri dikunci oleh sebuah id bertitik, dan id itulah yang menempatkannya di dalam pohon, jadi `personal` muncul di menu akar dan `personal.notes` muncul di dalamnya:

```jsonc
"personal": {"icon":"","label":"Personal"},
"personal.notes": {"icon":"󰎞","label":"Notes","action":"omarchy-launch-editor ~/notes"},
```

Gunakan kembali sebuah id yang sudah ada dan Anda akan menimpa baris itu alih-alih menambahkan yang baru. Berkas ini disertai dengan semua field yang tersedia yang didokumentasikan sebagai komentar.

### Menjalankan skrip pada peristiwa sistem

Omarchy memicu hook pada beberapa momen, dan Anda dapat menggantungkan skrip Anda sendiri padanya. Skrip-skrip itu tinggal di `~/.config/omarchy/hooks/<event>.d/`, satu direktori per peristiwa, dan setiap berkas di sana yang tidak berakhiran `.sample` berjalan dengan bash, sebagai pengguna Anda, ketika peristiwa itu terjadi:

| Peristiwa | Kapan dijalankan |
| ----- | ------------ |
| `post-boot` | Tepat setelah desktop dimulai |
| `post-update` | Menjelang akhir `omarchy update`, setelah paket, migrasi, dan restart layanan, sebelum alat mise diperbarui |
| `pre-refresh-pacman` | Setelah `omarchy refresh pacman` menyinkronkan ulang konfigurasi paket, sebelum memperbarui paket; pergantian channel menjalankannya selama langkah refresh yang sama itu |
| `theme-set` | Setelah perubahan tema (nama tema di `$1`) |
| `font-set` | Setelah perubahan font (nama font di `$1`) |
| `battery-low` | Ketika baterai lemah (persentase di `$1`) |

Masing-masing direktori itu sudah menyimpan sebuah berkas `.sample` yang menunjukkan bentuk sebuah hook. Lepas `.sample` dari namanya untuk membuatnya bekerja. Untuk menginstal sebuah skrip yang telah Anda tulis di tempat lain, gunakan `omarchy hook install post-boot ~/my-hook`, yang menyalinnya masuk dan membuatnya dapat dieksekusi.

Dua catatan untuk hook paket:

- `pre-refresh-pacman` adalah tempat repositori kustom atau baris `IgnorePkg` seharusnya berada, karena ia berjalan sebelum transaksi paket.
- Sebuah hook yang menggunakan `sudo` tidak akan meminta kata sandi Anda lagi: `post-update` berjalan saat otorisasi sudo `omarchy update` masih segar, dan `pre-refresh-pacman` berjalan tepat setelah `omarchy refresh pacman` menggunakan sudo itu sendiri.

### Mengutak-atik Omarchy itu sendiri

Dengar, ini komputer Anda. Anda dapat melakukan apa pun yang Anda inginkan dengannya. Tetapi jika Anda bersikeras mengubah berkas internal Omarchy, jangan edit `/usr/share/omarchy`. Beralihlah ke channel dev melalui _Update > Channel > Dev_ sebagai gantinya. Itu menautkan Omarchy ke sebuah checkout git dari kode sumber di `~/omarchy`, yang bebas Anda ubah sepuas hati. Tidak ada siapa pun di sini yang bisa menyuruh-nyuruh Anda!
