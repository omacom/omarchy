# Membuat Tema Anda Sendiri

Tema adalah folder di `~/.config/omarchy/themes`. Jantungnya adalah satu file warna, `colors.toml`, yang diubah Omarchy menjadi config yang serasi untuk setiap app yang diberi tema olehnya. Selama tema Anda berada di dalam folder itu, tema tersebut akan masuk ke menu pemilihan tema.

Ada tiga cara untuk membuat tema:

- **Dengan agent.** Pilih _Vibe Studios > Theme_ di panel agents, buka Theme Studio dari peluncur app, atau jalankan `omarchy studio theme`, lalu jelaskan tampilan, suasana, atau tempat yang Anda inginkan. Theme Studio menggambar tema itu sebagai desktop sementara agent Anda mengerjakannya. Klik desktop untuk melihat menu dan panel, lalu klik lagi untuk melihat wallpaper saja, ubah sendiri warna atau wallpaper apa pun, dan tekan _Terapkan tema_ jika Anda menyukainya. Centang _Tema lengkap_ untuk mendapatkan tema dengan semua yang bisa dimiliki sebuah tema: terang dan gelap, sudut jendela, celah dan border, animasi, terminal tembus pandang, menu, kursor, dan logo. _Dalam tema ini_ menunjukkan apa yang dimiliki sebuah tema dan menambahkan apa yang belum dimilikinya, jadi tema yang sederhana bisa berkembang nanti.
- **Dengan tangan.** Salin salah satu tema yang sudah ada sebagai dasar (lihat di `/usr/share/omarchy/themes`), lalu ubah sesuka hati Anda.
- **Dengan Aether.** Aplikasi Aether yang disertakan memungkinkan Anda membuat tema baru menggunakan GUI yang menyenangkan untuk bermain dengan warna dan mencari latar belakang. Jalankan aplikasi ini dari grid apps dengan `Super + Alt + Space`.

### Apa saja yang diberi tema oleh colors.toml

File utama yang harus Anda ubah adalah `colors.toml`. File ini menentukan set warna yang digunakan untuk menghasilkan konfigurasi untuk:

- Seluruh shell Omarchy (bar atas, menu, notifikasi, OSD, dan layar kunci) dan Hyprland
- Terminal (Foot/Alacritty/Ghostty/Kitty) dan btop
- Chrome dan browser Chromium lainnya
- Neovim, Helix, VSCode, dan Obsidian
- App Qt, ikon app, metode input, dan pemilih berbagi layar
- Lampu latar keyboard
- Beberapa alat AI (Claude, Pi, Hermes, T3 Code, Herdr)

### Mode terang

Jika Anda membuat tema mode terang, atur `mode = "light"` di bagian atas `colors.toml` Anda. Setelah itu, tema ini akan otomatis dipasangkan dengan mode terang untuk semua app. (Menaruh file kosong bernama `light.mode` di root tema Anda juga bisa.)

### Layar boot dan login

Layar yang meminta kata sandi drive saat boot, dan layar login, menggambar logo Omarchy dengan warna `accent` tema Anda di atas `background`-nya, dengan kolom kata sandi dalam warna `foreground`-nya dan `red` untuk kata sandi yang salah. Tidak ada hal tambahan yang perlu disertakan untuk keduanya, dan file `unlock.png` atau `preview-unlock.png` milik tema tidak digunakan. Di Mac Apple Silicon, layar kata sandi drive tetap mempertahankan tampilan default Omarchy apa pun temanya.

### Suara startup

Tema bisa menyambut Anda dengan suara saat Anda login. Tambahkan `startup.mp3`, `startup.ogg`, atau `startup.wav` berdurasi sekitar dua detik ke root tema Anda; bagian apa pun yang melebihi dua setengah detik akan dipotong. Suara startup tidak aktif sampai Anda menyalakannya di _Tampilan > Suara > Startup_, yang juga memutar suara tema saat ini agar Anda bisa mendengarnya. Untuk mendengarnya lagi, jalankan `omarchy theme startup sound play`.

### Ikon, kursor, screensaver, dan font

Tema bisa melampaui warna dan membawa miliknya sendiri untuk masing-masing hal ini. Semuanya tampil selama tema Anda aktif, dan pilihan yang sebelumnya dipilih sendiri oleh pengguna akan kembali bersama tema berikutnya:

- `icons/` berisi ikon app, ditata seperti [satu set ikon](39-themes.md).
- `cursors/` berisi kursor mouse, ditata seperti satu set kursor.
- `screensaver/` berisi `screensaver.mp4` yang berputar terus, atau shader `screensaver.frag` untuk digambar oleh kartu grafis.
- `fonts/` berisi font untuk bar, menu, dan notifikasi. `family`, nama font, dan `file`, file font tersebut di dalam folder, memilih satu font: di bawah `[font]` dalam `shell.toml` untuk tema dengan `colors.toml`, atau di bawah `[shell.font]` untuk tema dengan `theme.toml`, yang memuat seluruh tema dan menggantikan `colors.toml`. Terminal tetap mempertahankan font yang dipilih pengguna.

### Memberi tema pada app yang tidak dicakup Omarchy

Jika Anda menggunakan app yang tidak ada dalam daftar di atas, Anda bisa mengajari Omarchy untuk memberinya tema sendiri dengan sebuah template. Taruh file di `~/.config/omarchy/themed/` yang diberi nama sesuai config yang dihasilkannya ditambah ekstensi `.tpl`, lalu tulis config tersebut dengan `{{ background }}`, `{{ foreground }}`, `{{ accent }}`, `{{ red }}`, `{{ color0 }}` sampai `{{ color15 }}`, dan sisa palet sebagai placeholder. Setiap kali Anda berganti tema, file itu dibuat ulang dengan warna tema tersebut.

Ada file `alacritty.toml.tpl.sample` dengan komentar lengkap di folder itu yang bisa Anda salin. File itu mencantumkan setiap variabel yang bisa Anda gunakan, ditambah modifier `_strip` dan `_rgb` untuk app yang menginginkan warnanya tanpa `#` atau sebagai RGB desimal. Template Anda diutamakan di atas milik Omarchy sendiri, jadi Anda juga bisa menggunakannya untuk menimpa cara app bawaan diberi tema.

### Mendistribusikan tema Anda

Untuk membagikan tema Anda, taruh tema itu di server git publik, seperti GitHub. Setelah itu, orang bisa menginstalnya menggunakan _Tampilan > Tema > Instal_ di menu Omarchy (`Super + Space`) dengan URL tersebut.

Beri nama repo itu `omarchy-[themename]-theme`, dan tema tersebut akan tampil dengan benar hanya sebagai `[themename]` di menu pemilihan tema setelah instalasi. `[themename]` itu menjadi nama direktori tema, jadi ada aturan untuknya:

- Harus diawali dengan huruf, digit, atau garis bawah.
- Sisanya boleh berisi huruf, digit, `.`, `_`, `+`, dan `-`.
- Huruf kapital akan diubah menjadi huruf kecil untuk Anda.
- Hal lain apa pun, seperti spasi, tanda kutip, atau karakter non-Inggris, akan ditolak pada saat instalasi.

Jadi `omarchy-tokyo-night-theme`, `omarchy-flexoki_light-theme`, dan `omarchy-c++-theme` semuanya bisa diinstal tanpa masalah.

Anda bisa membuat tema Anda ditambahkan ke [halaman tema tambahan](https://omarchy.org/themes/) dengan mengirim pull request ke [repo omarchy-site](https://github.com/omacom-io/omarchy-site).

### Apa saja yang boleh dimuat tema yang diinstal

Menginstal tema milik orang lain seharusnya mengubah tampilan desktop Anda, bukan apa yang dijalankannya. Jadi Omarchy memperlakukan kedua jenis tema itu secara berbeda:

- **Tema yang Anda tulis sendiri** di `~/.config/omarchy/themes` boleh berisi apa pun yang Anda suka. Ini mesin Anda dan file Anda, dan Omarchy menerapkan semuanya.
- **Tema yang diinstal dari repo orang lain** dengan `omarchy theme install` mempertahankan semua yang berupa warna, dan kehilangan segelintir file yang akan menjalankan kode di mesin Anda.

Apa saja yang dibuang dari tema yang diinstal, dan alasannya:

| File | Mengapa file ini dibuang |
| --- | --- |
| File `.lua` apa pun | `hyprland.lua` milik tema adalah Lua yang dijalankan compositor Anda saat login |
| Config terminal (`alacritty.toml`, `foot.ini`, `ghostty.conf`, `kitty.conf`) | Config terminal menyebutkan program yang dijalankan terminal Anda saat mulai |
| `vscode.json` | File ini menyebutkan ekstensi VSCode yang akan diinstal |

Kecuali tema tersebut memiliki `theme.toml`, semua hal lain masih bekerja persis seperti yang ditulis penulis tema: `btop.theme`, `chromium.theme`, `helix.toml`, `shell.toml`, latar belakang, pratinjau, dan ikon, kursor, screensaver, serta font apa pun semuanya dipertahankan. Hanya hal yang dibuang saja yang dibuat ulang dari `colors.toml` di mesin Anda. Jadi jika Anda mendistribusikan sebuah tema, jangan bangun tema itu di sekitar file-file tersebut. Taruh tampilan yang sama di dalam `theme.toml` sebagai gantinya, dan tampilan itu akan bekerja untuk semua orang yang menginstalnya.

Omarchy membedakan kedua jenis itu berdasarkan apakah tema tersebut memiliki repo git-nya sendiri di dalamnya, yang merupakan hal yang ditinggalkan `omarchy theme install` ketika ia melakukan clone.

## Satu file untuk seluruh tema

Satu `theme.toml` bisa memuat semuanya: warna, seberapa tembus pandang terminal, tata letak jendela, celah, sudut, bayangan dan animasi, bar, menu dan panel, kursor mouse, dan logo di About. Setelah itu, hanya gambar yang berada di sampingnya, dan file-file lama diabaikan. File ini juga bisa memuat versi terang dan gelap dari tema:

```toml
[theme]
mode = "dark"

[hyprland]
rounding = 12

[terminal]
opacity = 0.92

[dark.colors]
background = "#1a1b26"
foreground = "#a9b1d6"
accent = "#7aa2f7"
# and the rest of the palette

[light.colors]
background = "#e1e2e7"
foreground = "#3760bf"
accent = "#2e7de9"
# and the rest of the palette
```

Beralih di antara keduanya dengan `omarchy theme mode light` dan `omarchy theme mode dark`. [Setiap pengaturan tercantum di sini](https://github.com/omacom/omarchy/blob/quattro/docs/theming.md#themetoml).
