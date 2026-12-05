# Dotfiles

Omarchy dikonfigurasikan terutamanya melalui dotfiles yang berada dalam `~/.config`. Fail-fail tersebut dianggap sebagai fail anda untuk perubahan anda. Fail-fail yang berada dalam `/usr/share/omarchy` adalah milik Omarchy itu sendiri, dan anda tidak sepatutnya mengusik fail-fail tersebut. Jika anda perlu mengubah apa-apa dalam `/usr/share/omarchy`, anda sebaliknya harus menulis ganti nilai tersebut dalam `~/.config`.

Konfigurasi utama boleh disunting terus daripada menu Omarchy (`Super + Space`), seperti _Setup > Keyboard > Keybindings_, _Setup > Input_, dan _Setup > Config > [file]_. Apabila anda melakukannya dengan cara ini, sebarang proses yang perlu dimulakan semula selepas suntingan konfigurasi akan dimulakan semula secara automatik selepas anda menutup editor (Plain pada pemasangan baharu, Neovim pada mesin yang dipasang sebelum 4.6; tukarkannya melalui _Setup > Defaults > Editor_).

Berikut ialah senarai fail utama dalam `~/.config` dan apa yang dikawalnya:

| File                  | Purpose              |
| ----------------------- | --------------------- |
| `~/.config/hypr/hyprland.lua` | Konfigurasi utama Hyprland. Memuatkan tetapan lalai Omarchy serta fail gantian anda di bawah. [Ketahui lebih lanjut tentang konfigurasi Hyprland](https://wiki.hypr.land/Configuring/).  |
| `~/.config/hypr/bindings.lua` | Ikatan kekunci anda sendiri dan gantian kepada tetapan lalai. |
| `~/.config/hypr/monitors.lua` | Tetapan monitor yang tidak diliputi oleh panel monitor, seperti putaran, mod tambahan, atau memastikan monitor kekal dimatikan. |
| `~/.config/hypr/input.lua` | Mengawal susun atur papan kekunci, tetikus, dan tetapan pad jejak anda. |
| `~/.config/hypr/looknfeel.lua` | Mengawal jurang, sempadan, animasi, dan selebihnya tentang rupa. |
| `~/.config/hypr/autostart.lua` | Mengawal proses tambahan yang dimulakan bersama sesi. |
| `~/.config/omarchy/shell.json` | Mengawal shell Omarchy: kedudukan bar, susun atur, dan widget, serta pemasaan penyelamat skrin, kunci, dan melahu. |
| `~/.config/foot/foot.ini` | Mengawal terminal anda (foot ialah tetapan lalai). |
| `~/.XCompose` | Mentakrifkan emoji capaian pantas dan autolengkap nama/e-mel anda. Pastikan anda menjalankan `omarchy-restart-xcompose` selepas membuat perubahan. |

Jika anda akhirnya membuat banyak perubahan untuk mengubah suai persediaan anda sendiri, adalah idea yang baik untuk membuat sandaran semua dotfiles ini. [Stow ialah cara yang bagus untuk melakukannya](https://www.youtube.com/watch?v=NoFiYOqnC4o).

### Memulakan aplikasi anda sendiri bersama sesi

Jika anda mahu sesuatu dijalankan setiap kali anda log masuk — daemon penyegerakan, aplikasi sembang, skrip anda sendiri — letakkannya dalam `~/.config/hypr/autostart.lua`:

```lua
o.launch_on_start("my-service")
```

Itu memulakan arahan tersebut sebagai sebahagian daripada sesi, jadi ia dibersihkan dengan betul apabila anda log keluar semula.

### Menjalankan skrip pada peristiwa sistem

Omarchy mencetuskan hook pada beberapa ketika, dan anda boleh menggantung skrip anda sendiri padanya. Skrip tersebut berada dalam `~/.config/omarchy/hooks/<event>.d/`, satu direktori bagi setiap peristiwa, dan setiap fail di dalamnya yang tidak berakhir dengan `.sample` dijalankan dengan bash apabila peristiwa itu berlaku:

| Event | When it runs |
| ----- | ------------ |
| `post-boot` | Sejurus selepas desktop bermula |
| `post-update` | Menjelang akhir `omarchy update`, selepas pakej, migrasi, dan permulaan semula perkhidmatan, sebelum alat mise dikemas kini |
| `pre-refresh-pacman` | Selepas `omarchy refresh pacman` menyegerakkan semula konfigurasi pakej, sebelum ia mengemas kini pakej; pertukaran saluran menjalankannya semasa langkah penyegaran yang sama itu |
| `theme-set` | Selepas pertukaran tema (nama tema dalam `$1`) |
| `font-set` | Selepas pertukaran fon (nama fon dalam `$1`) |
| `battery-low` | Apabila bateri menjadi rendah (peratusan dalam `$1`) |

Hook `pre-refresh-pacman` ialah tempat repositori tersuai atau baris `IgnorePkg` sepatutnya diletakkan, kerana ia dijalankan sebelum transaksi pakej. Kedua-duanya dijalankan sebagai pengguna anda. `post-update` dijalankan semasa kebenaran sudo `omarchy update` masih segar, jadi hook yang menggunakan `sudo` tidak akan meminta kata laluan anda lagi; `pre-refresh-pacman` dijalankan sejurus selepas `omarchy refresh pacman` menggunakan sudo itu sendiri.

Setiap direktori tersebut sudah mempunyai fail `.sample` yang menunjukkan bentuk hook — buang `.sample` daripada namanya untuk menggunakannya. Untuk memasang skrip yang telah anda tulis di tempat lain, gunakan `omarchy hook install post-boot ~/my-hook`, yang menyalinnya masuk dan menjadikannya boleh dilaksanakan.

### Menambah entri menu anda sendiri

Menu Omarchy (`Super + Space`) boleh diluaskan dengan baris anda sendiri dengan menyunting `~/.config/omarchy/extensions/omarchy-menu.jsonc`. Entri dikunci oleh id bertitik, dan id itulah yang meletakkannya dalam pokok, jadi `personal` muncul pada menu akar dan `personal.notes` muncul di dalamnya:

```jsonc
"personal": {"icon":"","label":"Personal"},
"personal.notes": {"icon":"󰎞","label":"Notes","action":"omarchy-launch-editor ~/notes"},
```

Guna semula id yang sedia ada dan anda akan menulis ganti baris tersebut dan bukannya menambah baris baharu. Fail ini disertakan dengan semua medan yang tersedia didokumenkan sebagai komen.

### Menambah eksport shell, fungsi, dan alias anda sendiri

Omarchy disertakan dengan banyak alias ergonomik dan fungsi yang membantu, tetapi sangat biasa untuk anda mahu menambah milik anda sendiri. Anda harus menambah alias, fungsi, dan eksport dalam `~/.bashrc`. Fail ini tidak akan ditulis ganti semasa kemas kini. Jika anda mahu menukar mana-mana tetapan lalai Omarchy, anda juga boleh menambahnya dengan selamat di sini.

### Menetapkan pemboleh ubah persekitaran untuk desktop

Eksport sesi desktop terletak dalam `~/.config/uwsm/env.d/`. Fail-fail ini dijalankan sebelum desktop anda bermula, jadi ralat shell boleh menghantar anda kembali ke skrin log masuk. Biarkan terminal yang berfungsi terbuka semasa menyuntingnya. Untuk melumpuhkan gantian, alihkannya keluar daripada `env.d`. Lihat [pemulihan log masuk](45-troubleshooting.md#my-password-is-accepted-but-i-return-to-the-login-screen) jika perubahan menghalang log masuk.

### Mengubah fail dalaman Omarchy

Dengar, ini komputer anda. Anda boleh buat apa sahaja yang anda mahu dengannya, tetapi saya nasihatkan agar tidak membuat perubahan terus pada fail dalam `/usr/share/omarchy`. Fail-fail itu milik pakej pacman Omarchy, jadi perubahan anda hanya akan ditulis ganti pada kemas kini seterusnya. Lebih baik anda menulis ganti sahaja sebarang nilai lalai yang anda tidak suka dalam folder `~/.config/*`.

Anda boleh mengubah hampir semuanya dengan cara itu, seperti ikatan kekunci lalai. Sunting sahaja `~/.config/hypr/bindings.lua` untuk, katakan, menggantikan [Obsidian](https://obsidian.md/) dengan [Joplin](https://joplinapp.org/) (pasang dengan `omarchy-pkg-add joplin-bin`):

```lua
o.rebind("SUPER + SHIFT + O", "Joplin", "joplin-desktop")
```

`o.rebind` membuang ikatan sedia ada sebelum menambah penggantinya. Ia mengambil argumen yang sama seperti `o.bind`, termasuk pembantu pelancaran dan pilihan ikatan. Gunakan `o.bind` untuk menambah ikatan, atau `hl.unbind` untuk membuang satu ikatan tanpa menggantikannya.

Jika anda berkeras mahu menggodam fail dalaman Omarchy, tukar kepada saluran dev melalui _Update > Channel > Dev_. Itu memautkan Omarchy kepada checkout git kod sumber dalam `~/omarchy`, yang bebas anda ubah sepuas hati anda. Tiada siapa di sini yang boleh menyuruh anda buat apa!

### Menetapkan semula sebarang perubahan

Jika anda akhirnya mengucar-ngacirkan konfigurasi, anda sentiasa boleh mengembalikannya kepada tetapan lalai melalui _Update > Config_ dalam menu Omarchy. Atau dengan menjalankan `omarchy reinstall configs` untuk menetapkan semula semuanya.
