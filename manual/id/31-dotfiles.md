# Dotfiles

Omarchy terutama dikonfigurasi lewat apa yang disebut dotfiles yang berada di `~/.config`. Berkas-berkas itu dianggap sebagai berkas milikmu untuk perubahanmu sendiri. Berkas-berkas yang berada di `/usr/share/omarchy` adalah milik Omarchy itu sendiri, dan kamu tidak seharusnya mengutak-atik berkas-berkas tersebut. Jika kamu perlu mengubah apa pun di `/usr/share/omarchy`, kamu seharusnya menimpa nilainya di `~/.config` sebagai gantinya.

Config-config utama dapat diedit langsung dari menu Omarchy (`Super + Space`), seperti _Setup > Keyboard > Keybindings_, _Setup > Input_, dan _Setup > Config > [file]_. Jika kamu melakukannya dengan cara ini, proses apa pun yang perlu dimulai ulang setelah pengeditan config akan otomatis dimulai ulang setelah kamu menutup editor (Plain pada instalasi baru, Neovim pada mesin yang diinstal sebelum 4.6; ubah lewat _Setup > Defaults > Editor_).

Berikut daftar berkas-berkas utama di `~/.config` dan apa yang dikontrol oleh masing-masing berkas tersebut:

| Berkas                  | Fungsi              |
| ----------------------- | --------------------- |
| `~/.config/hypr/hyprland.lua` | Config Hyprland utama. Memuat default Omarchy ditambah berkas-berkas override milikmu di bawah ini. [Pelajari lebih lanjut tentang config Hyprland](https://wiki.hypr.land/Configuring/).  |
| `~/.config/hypr/bindings.lua` | Keybindings milikmu sendiri dan override terhadap default. |
| `~/.config/hypr/monitors.lua` | Pengaturan monitor yang tidak dicakup oleh panel monitor, seperti rotasi, mode tambahan, atau membiarkan monitor tetap mati. |
| `~/.config/hypr/input.lua` | Mengontrol tata letak keyboard, mouse, dan pengaturan trackpad milikmu. |
| `~/.config/hypr/looknfeel.lua` | Mengontrol gap, border, animasi, dan tampilan lainnya. |
| `~/.config/hypr/autostart.lua` | Mengontrol proses tambahan yang dimulai bersama sesi. |
| `~/.config/omarchy/shell.json` | Mengontrol shell Omarchy: posisi bar, tata letak, dan widget, ditambah waktu screensaver, penguncian, dan idle. |
| `~/.config/foot/foot.ini` | Mengontrol terminal milikmu (foot adalah default-nya). |
| `~/.XCompose` | Mendefinisikan emoji akses cepat dan autocomplete nama/email milikmu. Pastikan untuk menjalankan `omarchy-restart-xcompose` setelah membuat perubahan. |

Jika pada akhirnya kamu membuat banyak perubahan untuk menyesuaikan setup milikmu sendiri, ada baiknya mencadangkan semua dotfiles ini. [Stow adalah cara yang bagus untuk melakukannya](https://www.youtube.com/watch?v=NoFiYOqnC4o).

### Memulai aplikasi milikmu sendiri bersama sesi

Jika kamu ingin sesuatu berjalan setiap kali kamu masuk — daemon sinkronisasi, aplikasi chat, skrip milikmu sendiri — letakkan di `~/.config/hypr/autostart.lua`:

```lua
o.launch_on_start("my-service")
```

Itu memulai perintah tersebut sebagai bagian dari sesi, jadi perintah itu dibersihkan dengan benar saat kamu keluar lagi.

### Menjalankan skrip pada peristiwa sistem

Omarchy memicu hook pada beberapa momen, dan kamu dapat menggantungkan skrip milikmu sendiri padanya. Hook-hook itu berada di `~/.config/omarchy/hooks/<event>.d/`, satu direktori per peristiwa, dan setiap berkas di dalamnya yang tidak berakhiran `.sample` akan dijalankan dengan bash saat peristiwa itu terjadi:

| Peristiwa | Kapan dijalankan |
| ----- | ------------ |
| `post-boot` | Tepat setelah desktop dimulai |
| `post-update` | Menjelang akhir `omarchy update`, setelah paket, migrasi, dan restart layanan, sebelum tool mise diperbarui |
| `pre-refresh-pacman` | Setelah `omarchy refresh pacman` menyinkronkan ulang config paket, sebelum ia memperbarui paket; pergantian channel menjalankannya selama langkah refresh yang sama itu |
| `theme-set` | Setelah perubahan tema (nama tema di `$1`) |
| `font-set` | Setelah perubahan font (nama font di `$1`) |
| `battery-low` | Saat baterai mulai lemah (persentase di `$1`) |

Hook `pre-refresh-pacman` adalah tempat seharusnya repositori kustom atau baris `IgnorePkg` diletakkan, karena hook ini berjalan sebelum transaksi paket. Keduanya berjalan sebagai penggunamu. `post-update` berjalan saat otorisasi sudo `omarchy update` masih baru, jadi hook yang menggunakan `sudo` tidak akan meminta kata sandimu lagi; `pre-refresh-pacman` berjalan tepat setelah `omarchy refresh pacman` menggunakan sudo itu sendiri.

Masing-masing direktori tersebut sudah berisi berkas `.sample` yang menunjukkan bentuk sebuah hook — hapus `.sample` dari namanya untuk mulai menggunakannya. Untuk menginstal skrip yang kamu tulis di tempat lain, gunakan `omarchy hook install post-boot ~/my-hook`, yang akan menyalinnya masuk dan membuatnya dapat dieksekusi.

### Menambahkan entri menu milikmu sendiri

Menu Omarchy (`Super + Space`) dapat diperluas dengan baris-baris milikmu sendiri dengan mengedit `~/.config/omarchy/extensions/omarchy-menu.jsonc`. Entri-entri dikunci oleh id bertitik, dan id itulah yang menempatkannya di dalam pohon, jadi `personal` muncul di menu root dan `personal.notes` muncul di dalamnya:

```jsonc
"personal": {"icon":"","label":"Personal"},
"personal.notes": {"icon":"󰎞","label":"Notes","action":"omarchy-launch-editor ~/notes"},
```

Gunakan kembali id yang sudah ada dan kamu akan menimpa baris tersebut alih-alih menambahkan baris baru. Berkas ini disertai semua bidang yang tersedia yang didokumentasikan sebagai komentar.

### Menambahkan shell export, fungsi, dan alias milikmu sendiri

Omarchy disertai sekumpulan alias ergonomis dan fungsi yang membantu, tetapi sangat umum jika kamu ingin menambahkan milikmu sendiri. Kamu harus menambahkan alias, fungsi, dan export di `~/.bashrc`. Berkas ini tidak akan ditimpa saat pembaruan. Jika kamu ingin mengubah default Omarchy apa pun, kamu juga dapat menambahkannya dengan aman di sini.

### Mengatur variabel lingkungan untuk desktop

Export sesi desktop seharusnya berada di `~/.config/uwsm/env.d/`. Berkas-berkas ini berjalan sebelum desktopmu dimulai, jadi kesalahan shell dapat membuatmu kembali ke layar login. Biarkan terminal yang masih berfungsi tetap terbuka saat mengeditnya. Untuk menonaktifkan sebuah override, pindahkan berkas itu keluar dari `env.d`. Lihat [pemulihan login](45-troubleshooting.md#my-password-is-accepted-but-i-return-to-the-login-screen) jika sebuah perubahan membuatmu tidak bisa masuk.

### Mengubah berkas internal Omarchy

Dengar, ini komputermu. Kamu dapat melakukan apa pun yang kamu mau dengannya, tetapi aku menyarankan untuk tidak mengubah berkas-berkas di `/usr/share/omarchy` secara langsung. Berkas-berkas itu milik paket pacman Omarchy, jadi perubahanmu hanya akan ditimpa pada pembaruan berikutnya. Lebih baik kamu menimpa saja nilai default apa pun yang tidak kamu sukai di folder `~/.config/*` sebagai gantinya.

Kamu dapat mengubah hampir semuanya dengan cara itu, seperti keybindings default. Cukup edit `~/.config/hypr/bindings.lua` untuk, misalnya, mengganti [Obsidian](https://obsidian.md/) dengan [Joplin](https://joplinapp.org/) (instal dengan `omarchy-pkg-add joplin-bin`):

```lua
o.rebind("SUPER + SHIFT + O", "Joplin", "joplin-desktop")
```

`o.rebind` menghapus binding yang sudah ada sebelum menambahkan penggantinya. Ia menerima argumen yang sama seperti `o.bind`, termasuk helper peluncuran dan opsi binding. Gunakan `o.bind` untuk menambahkan binding, atau `hl.unbind` untuk menghapus satu binding tanpa menggantinya.

Jika kamu bersikeras mengutak-atik berkas internal Omarchy, beralihlah ke channel dev lewat _Update > Channel > Dev_. Itu akan menautkan Omarchy ke checkout git dari kode sumber di `~/omarchy`, yang bebas kamu ubah sepuas hatimu. Tidak ada siapa pun di sini yang bisa menyuruh-nyuruhmu!

### Mengatur ulang perubahan apa pun

Jika pada akhirnya kamu mengacaukan konfigurasi, kamu selalu dapat mengembalikannya ke default lewat _Update > Config_ di menu Omarchy. Atau dengan menjalankan `omarchy reinstall configs` untuk mengatur ulang semuanya.
