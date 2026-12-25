# Fail Konfigurasi (Dotfiles)

Hampir semua tentang Omarchy ditetapkan dalam fail teks biasa, dan mengubah tetapan anda bermakna menyunting salah satu daripadanya. Di Linux ini dipanggil dotfiles, kerana ia berada dalam folder tersembunyi yang namanya bermula dengan titik. Ada dua tempat yang perlu anda tahu:

- `~/.config` menyimpan fail anda, untuk perubahan anda. Kemas kini tidak menyentuhnya, kecuali pada kejadian yang jarang berlaku apabila kemas kini perlu memulihkan konfigurasi kepada asalnya, dan pada masa itu versi anda disimpan di sebelahnya sebagai fail `.bak.<timestamp>`.
- `/usr/share/omarchy` menyimpan tetapan lalai Omarchy sendiri. Jangan sunting ini: ia milik pakej Omarchy, jadi perubahan anda hanya akan ditulis ganti pada kemas kini seterusnya. Untuk mengubah tetapan lalai, gantikan nilainya dalam `~/.config` sebaliknya.

Cara paling mudah untuk masuk ialah melalui menu Omarchy (`Super + Space`): _Setup > Keyboard > Keybindings_, _Setup > Hardware > Input_, dan _Setup > Config > [file]_ membuka konfigurasi utama dalam editor anda (Plain pada pemasangan baharu, Neovim pada mesin yang dipasang sebelum 4.6; tukarkannya di bawah _Setup > Defaults > Editor_). Apabila anda menyunting fail dengan cara ini, apa-apa yang perlu dimulakan semula akan dimulakan semula untuk anda apabila anda menutup editor.

### Fail-fail utama

| Fail                  | Tujuan              |
| ----------------------- | --------------------- |
| `~/.config/hypr/hyprland.lua` | Konfigurasi Hyprland utama. Memuatkan tetapan lalai Omarchy serta fail gantian anda di bawah. [Ketahui lebih lanjut tentang konfigurasi Hyprland](https://wiki.hypr.land/Configuring/).  |
| `~/.config/hypr/bindings.lua` | Kekunci pintas anda sendiri dan gantian kepada tetapan lalai. |
| `~/.config/hypr/monitors.lua` | Tetapan monitor yang tidak diliputi oleh panel monitor, seperti putaran, mod tambahan, atau memastikan monitor kekal dimatikan. |
| `~/.config/hypr/input.lua` | Mengawal susun atur papan kekunci, tetikus, dan tetapan pad jejak anda. |
| `~/.config/hypr/looknfeel.lua` | Mengawal jurang, sempadan, animasi, dan selebihnya dari segi penampilan. |
| `~/.config/hypr/autostart.lua` | Mengawal proses tambahan yang dimulakan bersama sesi. |
| `~/.config/omarchy/shell.json` | Mengawal cangkerang Omarchy: kedudukan bar, susun atur, dan widget, serta penyelamat skrin, kunci, dan masa melahu. |
| `~/.config/foot/foot.ini` | Mengawal terminal anda (foot ialah lalai). |
| `~/.XCompose` | Mentakrifkan emoji akses pantas anda dan autolengkap nama/e-mel. Pastikan anda menjalankan `omarchy restart xcompose` selepas membuat perubahan. |

Jika akhirnya anda membuat banyak perubahan untuk menyesuaikan tetapan anda sendiri, adalah idea yang baik untuk menyandarkan semua dotfiles ini. [Stow ialah cara yang hebat untuk melakukannya](https://www.youtube.com/watch?v=NoFiYOqnC4o).

### Menetapkan semula kepada tetapan lalai

Jika anda merosakkan konfigurasi anda, ada tiga tahap buat asal, dari yang ringan hingga yang drastik:

| Apa | Bagaimana | Apa kesannya |
| --- | --- | --- |
| Satu konfigurasi | _Update > Config_ dalam menu Omarchy | Menetapkan semula konfigurasi yang anda pilih kepada lalai Omarchy |
| Semua konfigurasi | `omarchy reinstall configs` | Menetapkan semula setiap konfigurasi kepada lalai |
| Konfigurasi dan pakej | `omarchy reinstall` | Memasang semula semua pakej Omarchy lalai, meletakkan anda pada saluran stable (edge pada Apple Silicon), menurunkan taraf mana-mana pakej yang terlalu baharu, dan menetapkan semula semua fail konfigurasi |

Ketiga-tiganya menulis ganti perubahan anda sendiri pada konfigurasi yang ditetapkannya semula, jadi salin dahulu apa-apa yang anda mahu simpan.

Jika masalah itu berpunca daripada kemas kini dan bukan daripada suntingan anda sendiri, [kembali kepada snapshot](48-system-snapshots.md) sebaliknya.

### Mengubah kekunci pintas

Anda boleh mengubah hampir setiap tetapan lalai dari `~/.config`, seperti kekunci pintas lalai. Sunting `~/.config/hypr/bindings.lua` untuk, katakan, menggantikan [Obsidian](https://obsidian.md/) dengan [Joplin](https://joplinapp.org/) (pasang dengan `omarchy pkg add joplin-bin`):

```lua
o.rebind("SUPER + SHIFT + O", "Joplin", "joplin-desktop")
```

`o.rebind` mengalih keluar ikatan sedia ada sebelum menambah penggantinya. Ia mengambil argumen yang sama seperti `o.bind`, termasuk pembantu pelancaran dan pilihan ikatan. Gunakan `o.bind` untuk menambah ikatan, atau `hl.unbind` untuk mengalih keluar satu ikatan tanpa menggantikannya.

### Memulakan aplikasi anda sendiri bersama sesi

Jika anda mahu sesuatu berjalan setiap kali anda log masuk, seperti daemon penyegerakan, aplikasi sembang, atau skrip anda sendiri, letakkannya dalam `~/.config/hypr/autostart.lua`:

```lua
o.launch_on_start("my-service")
```

Itu memulakan perintah sebagai sebahagian daripada sesi, jadi ia dibersihkan dengan betul apabila anda log keluar semula.

### Menambah eksport, fungsi, dan alias cangkerang anda sendiri

Omarchy disertakan dengan sekumpulan alias ergonomik dan fungsi yang membantu, tetapi sangat biasa untuk mahu menambah milik anda sendiri. Tambah alias, fungsi, dan eksport dalam `~/.bashrc`. Fail ini tidak akan ditulis ganti semasa kemas kini. Jika anda mahu mengubah mana-mana tetapan lalai Omarchy, anda juga boleh melakukannya dengan selamat di sini.

### Menetapkan pemboleh ubah persekitaran untuk desktop

Pemboleh ubah yang patut dilihat oleh keseluruhan desktop, termasuk aplikasi grafik, sepatutnya berada dalam fail di bawah `~/.config/uwsm/env.d/`. Pembantu sesi Omarchy membaca fail Bash ini sebelum memulakan Hyprland. Biarkan terminal yang berfungsi terbuka semasa menyuntingnya. Untuk melumpuhkan gantian, alihkannya keluar dari `env.d`. Lihat [pemulihan log masuk](50-troubleshooting.md#my-password-is-accepted-but-i-return-to-the-login-screen) jika perubahan menghalang anda daripada log masuk.

### Menambah entri menu anda sendiri

Menu Omarchy (`Super + Space`) boleh diperluas dengan baris anda sendiri dengan menyunting `~/.config/omarchy/extensions/omarchy-menu.jsonc`. Entri dikunci dengan id bertitik, dan id itulah yang meletakkannya dalam pokok, jadi `personal` muncul pada menu akar dan `personal.notes` muncul di dalamnya:

```jsonc
"personal": {"icon":"","label":"Personal"},
"personal.notes": {"icon":"󰎞","label":"Notes","action":"omarchy-launch-editor ~/notes"},
```

Gunakan semula id sedia ada dan anda akan menggantikan baris itu dan bukannya menambah baris baharu. Fail ini disertakan dengan semua medan yang tersedia didokumentasikan sebagai komen.

### Menjalankan skrip pada peristiwa sistem

Omarchy mencetuskan hook pada beberapa ketika, dan anda boleh menggantungkan skrip anda sendiri padanya. Ia berada dalam `~/.config/omarchy/hooks/<event>.d/`, satu direktori untuk setiap peristiwa, dan setiap fail di dalamnya yang tidak berakhir dengan `.sample` berjalan dengan bash, sebagai pengguna anda, apabila peristiwa itu berlaku:

| Peristiwa | Bila ia berjalan |
| ----- | ------------ |
| `post-boot` | Sejurus selepas desktop dimulakan |
| `post-update` | Hampir pada penghujung `omarchy update`, selepas pakej, migrasi, dan perkhidmatan dimulakan semula, sebelum alat mise dikemas kini |
| `pre-refresh-pacman` | Selepas `omarchy refresh pacman` menyegerakkan semula konfigurasi pakej, sebelum ia mengemas kini pakej; pertukaran saluran menjalankannya semasa langkah penyegaran yang sama itu |
| `theme-set` | Selepas perubahan tema (nama tema dalam `$1`) |
| `font-set` | Selepas perubahan fon (nama fon dalam `$1`) |
| `battery-low` | Apabila bateri semakin lemah (peratusan dalam `$1`) |

Setiap direktori itu sudah menyimpan fail `.sample` yang menunjukkan bentuk hook. Buang `.sample` daripada namanya untuk menggunakannya. Untuk memasang skrip yang anda tulis di tempat lain, gunakan `omarchy hook install post-boot ~/my-hook`, yang menyalinnya masuk dan menjadikannya boleh dilaksanakan.

Dua catatan untuk hook pakej:

- `pre-refresh-pacman` ialah tempat repositori tersuai atau baris `IgnorePkg` sepatutnya berada, kerana ia berjalan sebelum transaksi pakej.
- Hook yang menggunakan `sudo` tidak akan meminta kata laluan anda lagi: `post-update` berjalan semasa kebenaran sudo `omarchy update` masih baharu, dan `pre-refresh-pacman` berjalan sejurus selepas `omarchy refresh pacman` sendiri menggunakan sudo.

### Menggodam Omarchy itu sendiri

Dengar, ini komputer anda. Anda boleh buat apa sahaja yang anda mahu dengannya. Tetapi jika anda berkeras untuk mengubah fail dalaman Omarchy, jangan sunting `/usr/share/omarchy`. Beralih kepada saluran dev melalui _Update > Channel > Dev_ sebaliknya. Itu memautkan Omarchy kepada checkout git kod sumber dalam `~/omarchy`, yang bebas anda ubah sepuas hati anda. Tak ada sesiapa di sini yang akan memberitahu anda apa yang perlu dibuat!
