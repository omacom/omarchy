# Membuat Tema Anda Sendiri

Sebuah tema adalah folder di `~/.config/omarchy/themes`. Jantungnya adalah satu file warna, `colors.toml`, yang diubah Omarchy menjadi config yang cocok untuk setiap app yang diberi tema olehnya. Selama tema Anda berada di dalam folder itu, tema tersebut dimasukkan ke menu pemilihan tema.

Ada tiga cara untuk membuatnya:

- **Dengan agent.** Pilih _Vibe Studios > Theme_ di panel agents, buka Theme Studio dari app launcher, atau jalankan `omarchy studio theme`, dan gambarkan sebuah tampilan, suasana, atau tempat. Theme Studio menggambar tema sebagai desktop saat agent Anda mengerjakannya. Klik desktop untuk melihat menu dan panel, dan klik lagi untuk melihat wallpaper saja, ubah warna atau wallpaper apa pun sendiri, dan tekan _Apply theme_ saat Anda menyukainya. Centang _A full theme_ untuk mendapatkan tema dengan segala yang bisa dimiliki sebuah tema: terang dan gelap, sudut jendela, gap dan border, animasi, terminal tembus pandang, menu, kursor, dan logo. _In this theme_ menunjukkan apa yang dimiliki sebuah tema dan menambahkan apa yang belum dimilikinya, jadi tema yang sederhana bisa berkembang nanti.
- **Dengan tangan.** Salin salah satu tema yang sudah ada sebagai dasar (lihat di `/usr/share/omarchy/themes`), lalu utak-atik sesuka hati Anda.
- **Dengan Aether.** Aplikasi Aether yang disertakan memungkinkan Anda membuat tema baru menggunakan GUI yang menyenangkan untuk bermain dengan warna dan mencari background. Jalankan dari apps grid dengan `Super + Alt + Space`.

### Apa yang diberi tema oleh colors.toml

File utama yang harus Anda utak-atik adalah `colors.toml`. File ini mendefinisikan kumpulan warna yang digunakan untuk menghasilkan konfigurasi untuk:

- Seluruh shell Omarchy (top bar, menu, notifikasi, OSD, dan lock screen) dan Hyprland
- Terminal (Foot/Alacritty/Ghostty/Kitty) dan btop
- Chrome dan browser Chromium lainnya
- Neovim, Helix, VSCode, dan Obsidian
- App Qt, ikon app, input method, dan screen-share picker
- Backlight keyboard
- Beberapa tool AI (Claude, Pi, Hermes, T3 Code, Herdr)

### Mode terang

Jika Anda membuat tema mode terang, atur `mode = "light"` di bagian atas `colors.toml` Anda. Lalu tema itu akan otomatis dipasangkan dengan mode terang untuk semua app. (Menaruh file kosong bernama `light.mode` di root tema Anda juga bisa.)

### Layar boot dan login

Layar yang meminta kata sandi drive saat boot, dan layar login, menggambar logo Omarchy dalam warna `accent` tema Anda pada `background`-nya, dengan kolom kata sandi dalam `foreground`-nya dan `red` untuk kata sandi yang salah. Tidak ada hal ekstra yang perlu dikirim untuk keduanya, tetapi sebuah tema bisa: `splash/unlock.png` menggantikan posisi logo, dan `splash/shutdown.png` menggantikan ikon layar shutdown. Gambar kecil hingga 320 kali 200 piksel diperlakukan sebagai pixel art dan diperbesar dalam langkah utuh; gambar yang lebih besar dirender dengan mulus pada resolusi penuh (hingga 1920 kali 1200 untuk unlock dan 960 kali 540 untuk shutdown). File `unlock.png` atau `preview-unlock.png` di samping `colors.toml` tidak digunakan. Di Mac Apple Silicon, layar kata sandi drive tetap menggunakan tampilan default Omarchy apa pun temanya.

### Suara startup

Sebuah tema bisa menyambut Anda dengan suara saat Anda login. Tambahkan `startup.mp3`, `startup.ogg` atau `startup.wav` berdurasi sekitar dua detik ke root tema Anda; apa pun yang melewati dua setengah detik akan dipotong. Suara startup nonaktif sampai Anda mengaktifkannya di _Appearance > Sounds > Startup_, yang juga memutar suara tema saat ini agar Anda bisa mendengarnya. Untuk mendengarnya lagi, jalankan `omarchy theme startup sound play`.

### Ikon, kursor, screensaver dan font

Sebuah tema bisa melampaui warna dan membawa miliknya sendiri untuk masing-masing hal ini. Semuanya tampil saat tema Anda aktif, dan apa yang telah dipilih sendiri oleh pengguna akan kembali bersama tema berikutnya:

- `icons/` menyimpan ikon app, ditata seperti [kumpulan ikon](39-themes.md).
- `cursors/` menyimpan kursor mouse, ditata seperti kumpulan kursor.
- `screensaver/` menyimpan `screensaver.mp4` yang berputar terus, atau shader `screensaver.frag` untuk digambar oleh graphics card.
- `fonts/` menyimpan font untuk bar, menu dan notifikasi. `family`, nama font, dan `file`, filenya di dalam folder, memilih satu font: di bawah `[font]` dalam `shell.toml` untuk tema dengan `colors.toml`, atau di bawah `[shell.font]` untuk tema dengan `theme.toml`, yang menyimpan seluruh tema dan menggantikan posisi `colors.toml`. Terminal tetap menggunakan font yang dipilih pengguna, kecuali `theme.toml` memiliki `font` di bawah `[terminal]`.

### Memberi tema pada app yang tidak dicakup Omarchy

Jika Anda menggunakan app yang tidak ada dalam daftar di atas, Anda bisa mengajari Omarchy untuk memberi tema pada app itu sendiri dengan sebuah template. Taruh file di `~/.config/omarchy/themed/` yang diberi nama sesuai config yang dihasilkannya ditambah ekstensi `.tpl`, dan tulis config tersebut dengan `{{ background }}`, `{{ foreground }}`, `{{ accent }}`, `{{ red }}`, `{{ color0 }}` hingga `{{ color15 }}`, dan sisa palet lainnya sebagai placeholder. Setiap kali Anda berganti tema, file itu dihasilkan ulang dengan warna tema tersebut.

Ada `alacritty.toml.tpl.sample` dengan komentar lengkap di folder itu untuk disalin. File itu mencantumkan setiap variabel yang bisa Anda gunakan, ditambah modifier `_strip` dan `_rgb` untuk app yang menginginkan warnanya tanpa `#` atau sebagai RGB desimal. Template Anda diprioritaskan di atas milik Omarchy sendiri, jadi Anda juga bisa menggunakan ini untuk menimpa cara app bawaan diberi tema.

### Mendistribusikan tema Anda

Untuk membagikan tema Anda, taruh tema itu di git server publik, seperti GitHub. Lalu orang bisa menginstalnya menggunakan _Appearance > Theme > Install_ di menu Omarchy (`Super + Space`) dengan URL tersebut.

Beri nama repo `omarchy-[themename]-theme`, dan tema akan tampil dengan benar hanya sebagai `[themename]` di menu pemilihan tema setelah instalasi. `[themename]` itu menjadi nama direktori tema, jadi ada aturan untuknya:

- Harus diawali dengan huruf, digit, atau underscore.
- Sisanya boleh berisi huruf, digit, `.`, `_`, `+`, dan `-`.
- Huruf kapital akan diubah menjadi huruf kecil untuk Anda.
- Apa pun selain itu, seperti spasi, tanda kutip, atau karakter non-Inggris, akan ditolak saat instalasi.

Jadi `omarchy-tokyo-night-theme`, `omarchy-flexoki_light-theme`, dan `omarchy-c++-theme` semuanya bisa diinstal dengan baik.

Anda bisa membuat tema Anda ditambahkan ke [halaman tema ekstra](https://omarchy.org/themes/) dengan mengirim pull request ke [repo omarchy-site](https://github.com/omacom-io/omarchy-site).

### Apa yang boleh dimuat tema yang terinstal

Menginstal tema milik orang lain seharusnya mengubah tampilan desktop Anda, bukan apa yang dijalankannya. Jadi Omarchy memperlakukan kedua jenis tema itu secara berbeda:

- **Tema yang Anda tulis sendiri** di `~/.config/omarchy/themes` boleh berisi apa pun yang Anda suka. Ini mesin Anda dan file Anda, dan Omarchy menerapkan semuanya.
- **Tema yang diinstal dari repo milik orang lain** dengan `omarchy theme install` mempertahankan semua yang bersifat warna, dan kehilangan segelintir file yang akan menjalankan kode di mesin Anda.

Apa yang dibuang dari tema yang terinstal, dan alasannya:

| File | Mengapa file ini dibuang |
| --- | --- |
| File `.lua` apa pun | `hyprland.lua` milik sebuah tema adalah Lua yang dijalankan compositor Anda saat login |
| Config terminal (`alacritty.toml`, `foot.ini`, `ghostty.conf`, `kitty.conf`) | Config terminal menyebutkan program yang dijalankan terminal Anda |
| `vscode.json` | File ini menyebutkan ekstensi VSCode yang harus diinstal |

Kecuali tema tersebut memiliki `theme.toml`, semua hal lain tetap bekerja persis seperti yang ditulis penulis tema: `btop.theme`, `chromium.theme`, `helix.toml`, `shell.toml`, background, preview, dan ikon, kursor, screensaver dan font apa pun semuanya dipertahankan. Hanya apa yang dibuang yang dihasilkan ulang dari `colors.toml` di mesin Anda. Jadi jika Anda mendistribusikan sebuah tema, jangan bangun tema itu di sekitar file-file tersebut. Taruh tampilan yang sama di `theme.toml` sebagai gantinya, dan tampilan itu akan bekerja untuk semua orang yang menginstalnya.

Omarchy membedakan kedua jenis itu dari apakah tema tersebut memiliki git repo-nya sendiri di dalamnya, yang merupakan apa yang ditinggalkan `omarchy theme install` saat melakukan clone.

## Satu file untuk seluruh tema

Sebuah `theme.toml` bisa memuat semuanya: warna, seberapa tembus pandang terminal, tata letak jendela, gap, sudut, bayangan, animasi, titlebar dan bingkai gambar, bar, menu dan panel, kursor mouse, dan logo di About. File itu juga bisa mengatur bar, dock dan ikon di desktop, dan milik Anda akan kembali saat Anda beralih ke tema lain. Lalu hanya gambar yang berada di sampingnya, dan file-file lama diabaikan. File itu juga bisa memuat versi terang dan gelap dari tema:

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
