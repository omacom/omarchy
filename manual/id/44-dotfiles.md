# File Konfigurasi (Dotfiles)

Hampir semua hal tentang Omarchy diatur dalam file teks biasa, dan mengubah pengaturanmu berarti mengedit salah satunya. Di Linux file-file ini disebut dotfiles, karena mereka berada di folder tersembunyi yang namanya diawali dengan titik. Ada dua tempat yang perlu diketahui:

- `~/.config` menyimpan file-filemu, untuk perubahanmu. Pembaruan tidak mengganggunya, kecuali pada kesempatan langka ketika pembaruan harus memulihkan konfigurasi ke aslinya, dan saat itu versimu disimpan di sebelahnya sebagai file `.bak.<timestamp>`.
- `/usr/share/omarchy` menyimpan default bawaan Omarchy sendiri. Jangan edit ini: file-file ini milik paket Omarchy, jadi perubahanmu hanya akan ditimpa pada pembaruan berikutnya. Untuk mengubah nilai default, timpa nilainya di `~/.config` sebagai gantinya.

Cara masuk paling mudah adalah menu Omarchy (`Super + Space`): _Setup > Keyboard > Keybindings_, _Setup > Hardware > Input_, dan _Setup > Config > [file]_ membuka konfigurasi kunci di editormu (Plain pada instalasi baru, Neovim pada mesin yang dipasang sebelum 4.6; ubah di bawah _Setup > Defaults > Editor_). Ketika kamu mengedit file dengan cara ini, apa pun yang perlu dimulai ulang akan dimulai ulang untukmu ketika kamu menutup editor.

### File-file utama

| File                  | Tujuan              |
| ----------------------- | --------------------- |
| `~/.config/hypr/hyprland.lua` | Konfigurasi Hyprland utama. Memuat default Omarchy plus file-file timpaanmu di bawah ini. [Pelajari lebih lanjut tentang konfigurasi Hyprland](https://wiki.hypr.land/Configuring/).  |
| `~/.config/hypr/bindings.lua` | Hotkey milikmu sendiri dan timpaan atas default. |
| `~/.config/hypr/monitors.lua` | Pengaturan monitor yang tidak dicakup panel monitor, seperti rotasi, mode tambahan, atau membiarkan monitor mati. |
| `~/.config/hypr/input.lua` | Mengontrol tata letak keyboard, mouse, dan pengaturan trackpad-mu. |
| `~/.config/hypr/looknfeel.lua` | Mengontrol celah, batas, animasi, dan tampilan lainnya. |
| `~/.config/hypr/autostart.lua` | Mengontrol proses tambahan yang dimulai bersama sesi. |
| `~/.config/omarchy/shell.json` | Mengontrol shell Omarchy: posisi bar, tata letak, dan widget, plus screensaver, kunci, dan waktu idle. |
| `~/.config/foot/foot.ini` | Mengontrol terminalmu (foot adalah default-nya). |
| `~/.XCompose` | Mendefinisikan emoji akses cepat dan pelengkapan otomatis nama/email-mu. Pastikan untuk menjalankan `omarchy restart xcompose` setelah membuat perubahan. |

Jika akhirnya kamu membuat banyak perubahan untuk menyesuaikan pengaturanmu sendiri, ada baiknya mencadangkan semua dotfiles ini. [Stow adalah cara yang bagus untuk melakukan itu](https://www.youtube.com/watch?v=NoFiYOqnC4o).

### Mengatur ulang ke default

Jika kamu mengacaukan konfigurasimu, ada tiga tingkat pembatalan, dari yang ringan sampai yang drastis:

| Apa | Bagaimana | Apa yang dilakukannya |
| --- | --- | --- |
| Satu konfigurasi | _Update > Config_ di menu Omarchy | Mengatur ulang konfigurasi yang kamu pilih ke default Omarchy |
| Semua konfigurasi | `omarchy reinstall configs` | Mengatur ulang setiap konfigurasi ke default |
| Konfigurasi dan paket | `omarchy reinstall` | Menginstal ulang semua paket default Omarchy, menempatkanmu di channel stable (edge di Apple Silicon), menurunkan versi paket apa pun yang terlalu baru, dan mengatur ulang semua file konfigurasi |

Ketiganya menimpa perubahanmu sendiri pada konfigurasi yang mereka atur ulang, jadi salin dulu apa pun yang ingin kamu simpan.

Jika masalahnya berasal dari pembaruan dan bukan dari editanmu sendiri, [kembali ke snapshot](48-system-snapshots.md) sebagai gantinya.

### Mengubah hotkey

Kamu bisa mengubah hampir setiap default dari `~/.config`, seperti hotkey default. Edit `~/.config/hypr/bindings.lua` untuk, misalnya, mengganti [Obsidian](https://obsidian.md/) dengan [Joplin](https://joplinapp.org/) (pasang dengan `omarchy pkg add joplin-bin`):

```lua
o.rebind("SUPER + SHIFT + O", "Joplin", "joplin-desktop")
```

`o.rebind` menghapus ikatan yang ada sebelum menambahkan penggantinya. Ia menerima argumen yang sama seperti `o.bind`, termasuk helper peluncuran dan opsi ikatan. Gunakan `o.bind` untuk menambahkan ikatan, atau `hl.unbind` untuk menghapus satu ikatan tanpa menggantinya.

### Memulai aplikasi milikmu sendiri bersama sesi

Jika kamu ingin sesuatu berjalan setiap kali kamu masuk, seperti daemon sinkronisasi, aplikasi chat, atau skripmu sendiri, letakkan di `~/.config/hypr/autostart.lua`:

```lua
o.launch_on_start("my-service")
```

Itu memulai perintah sebagai bagian dari sesi, jadi ia dibersihkan dengan benar ketika kamu keluar lagi.

### Menambahkan ekspor shell, fungsi, dan alias milikmu sendiri

Omarchy hadir dengan banyak alias ergonomis dan fungsi yang membantu, tetapi sangat umum untuk ingin menambahkan milikmu sendiri. Tambahkan alias, fungsi, dan ekspor di `~/.bashrc`. File ini tidak akan ditimpa pada pembaruan. Jika kamu ingin mengubah salah satu default Omarchy, kamu juga bisa melakukannya dengan aman di sini.

### Mengatur variabel lingkungan untuk desktop

Variabel yang harus dilihat oleh seluruh desktop, termasuk aplikasi grafis, berada di file-file di bawah `~/.config/uwsm/env.d/`. Helper sesi Omarchy membaca file-file Bash ini sebelum memulai Hyprland. Biarkan terminal yang berfungsi tetap terbuka saat mengeditnya. Untuk menonaktifkan timpaan, pindahkan keluar dari `env.d`. Lihat [pemulihan login](50-troubleshooting.md#my-password-is-accepted-but-i-return-to-the-login-screen) jika perubahan mencegah login.

### Menambahkan entri menu milikmu sendiri

Menu Omarchy (`Super + Space`) bisa diperluas dengan baris-baris milikmu sendiri dengan mengedit `~/.config/omarchy/extensions/omarchy-menu.jsonc`. Entri-entri dikunci oleh id bertitik, dan id itulah yang menempatkannya di pohon, jadi `personal` muncul di menu root dan `personal.notes` muncul di dalamnya:

```jsonc
"personal": {"icon":"","label":"Personal"},
"personal.notes": {"icon":"󰎞","label":"Notes","action":"omarchy-launch-editor ~/notes"},
```

Gunakan kembali id yang ada dan kamu akan menimpa baris itu alih-alih menambahkan yang baru. File ini hadir dengan semua field yang tersedia didokumentasikan sebagai komentar.

### Menjalankan skrip pada peristiwa sistem

Omarchy memicu hooks pada beberapa momen, dan kamu bisa menggantungkan skripmu sendiri padanya. Mereka berada di `~/.config/omarchy/hooks/<event>.d/`, satu direktori per peristiwa, dan setiap file di sana yang tidak berakhiran `.sample` berjalan dengan bash, sebagai penggunamu, ketika peristiwa itu terjadi:

| Peristiwa | Kapan ia berjalan |
| ----- | ------------ |
| `post-boot` | Tepat setelah desktop dimulai |
| `post-update` | Mendekati akhir `omarchy update`, setelah paket, migrasi, dan mulai ulang layanan, sebelum tool mise diperbarui |
| `pre-refresh-pacman` | Setelah `omarchy refresh pacman` menyinkronkan ulang konfigurasi paket, sebelum ia memperbarui paket; pergantian channel menjalankannya selama langkah refresh yang sama itu |
| `theme-set` | Setelah perubahan tema (nama tema di `$1`) |
| `font-set` | Setelah perubahan font (nama font di `$1`) |
| `battery-low` | Ketika baterai menjadi rendah (persentase di `$1`) |

Masing-masing direktori itu sudah menyimpan file `.sample` yang menunjukkan bentuk hook. Lepaskan `.sample` dari namanya untuk mulai menggunakannya. Untuk memasang skrip yang kamu tulis di tempat lain, gunakan `omarchy hook install post-boot ~/my-hook`, yang menyalinnya masuk dan membuatnya dapat dieksekusi.

Dua catatan untuk hooks paket:

- `pre-refresh-pacman` adalah tempat repositori kustom atau baris `IgnorePkg` berada, karena ia berjalan sebelum transaksi paket.
- Hook yang menggunakan `sudo` tidak akan meminta kata sandimu lagi: `post-update` berjalan selagi otorisasi sudo `omarchy update` masih segar, dan `pre-refresh-pacman` berjalan tepat setelah `omarchy refresh pacman` menggunakan sudo itu sendiri.

### Mengutak-atik Omarchy itu sendiri

Dengar, ini komputermu. Kamu bisa melakukan apa pun yang kamu mau dengannya. Tapi jika kamu bersikeras mengubah file internal Omarchy, jangan edit `/usr/share/omarchy`. Beralihlah ke channel dev melalui _Update > Channel > Dev_ sebagai gantinya. Itu menautkan Omarchy ke checkout git dari kode sumber di `~/omarchy`, yang bebas kamu ubah sepuas hatimu. Tidak ada siapa pun di sini yang akan menyuruh-nyuruhmu!
