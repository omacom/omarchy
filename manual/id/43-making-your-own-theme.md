# Membuat Tema Anda Sendiri

Sebuah tema adalah sebuah folder di `~/.config/omarchy/themes`. Jantungnya adalah satu file warna, `colors.toml`, yang diubah Omarchy menjadi konfigurasi yang cocok untuk setiap aplikasi yang diberinya tema. Selama tema Anda berada di dalam folder itu, tema tersebut akan disertakan dalam menu pemilihan tema.

Ada tiga cara untuk membuatnya:

- **Dengan agen.** Pilih _Vibe Studios > Theme_ di panel agen, buka Theme Studio dari peluncur aplikasi, atau jalankan `omarchy studio theme`, lalu gambarkan tampilan, suasana, atau tempat. Theme Studio menggambar tema itu sebagai desktop sementara agen Anda mengerjakannya. Klik desktop untuk melihat menu dan panel, dan klik lagi untuk melihat wallpaper saja, ubah sendiri warna atau wallpaper apa pun, dan tekan _Apply theme_ saat Anda menyukainya. Centang _A full theme_ untuk mendapatkan tema dengan semua yang bisa dimuat sebuah tema: terang dan gelap, sudut jendela, celah dan bingkai, animasi, terminal transparan, menu, kursor, dan logo. _In this theme_ menunjukkan apa yang dimiliki sebuah tema dan menambahkan apa yang kurang, sehingga tema sederhana bisa berkembang nanti.
- **Dengan tangan.** Salin salah satu tema yang sudah ada sebagai dasar (lihat di `/usr/share/omarchy/themes`), lalu ubah sesuka hati Anda.
- **Dengan Aether.** Aplikasi Aether yang disertakan memungkinkan Anda membuat tema baru menggunakan GUI yang indah untuk bermain-main dengan warna dan mencari latar belakang. Jalankan dari grid aplikasi dengan `Super + Alt + Space`.

### Apa yang ditemakan colors.toml

File utama yang harus Anda ubah adalah `colors.toml`. File itu menentukan set warna yang digunakan untuk menghasilkan konfigurasi bagi:

- Seluruh shell Omarchy (bilah atas, menu, notifikasi, OSD, dan layar kunci) dan Hyprland
- Terminal (Foot/Alacritty/Ghostty/Kitty) dan btop
- Chrome dan browser Chromium lainnya
- Neovim, Helix, VSCode, dan Obsidian
- Aplikasi Qt, ikon aplikasi, metode input, dan pemilih berbagi layar
- Lampu latar keyboard
- Beberapa alat AI (Claude, Pi, Hermes, T3 Code, Herdr)

### Mode terang

Jika Anda membuat tema mode terang, atur `mode = "light"` di bagian atas `colors.toml` Anda. Maka tema itu akan dipasangkan secara otomatis dengan mode terang untuk semua aplikasi. (Menaruh file kosong bernama `light.mode` di root tema Anda juga bisa.)

### Layar boot dan login

Layar yang meminta kata sandi drive saat boot, dan layar login, menggambar logo Omarchy dalam warna `accent` tema Anda pada `background`-nya, dengan kolom kata sandi dalam `foreground`-nya dan `red` untuk kata sandi yang salah. Tidak ada hal ekstra yang perlu disertakan untuk layar-layar itu, tetapi sebuah tema bisa: `splash/unlock.png` menggantikan logo, dan `splash/shutdown.png` ikon layar shutdown. Gambarlah keduanya sebagai pixel art berukuran hingga 320 kali 200 piksel dan 16 warna. Yang lebih besar akan diperkecil ke ukuran tersebut. `unlock.png` atau `preview-unlock.png` di samping `colors.toml` tidak digunakan. Pada Mac Apple Silicon, layar kata sandi drive tetap mempertahankan tampilan default Omarchy apa pun temanya.

### Suara startup

Sebuah tema bisa menyapa Anda dengan suara saat Anda login. Tambahkan `startup.mp3`, `startup.ogg`, atau `startup.wav` berdurasi sekitar dua detik ke root tema Anda; apa pun yang melebihi dua setengah detik akan terpotong. Suara startup nonaktif sampai Anda mengaktifkannya di bawah _Appearance > Sounds > Startup_, yang juga memutar suara tema saat ini agar Anda bisa mendengarnya. Untuk mendengarnya lagi, jalankan `omarchy theme startup sound play`.

### Ikon, kursor, screensaver, dan font

Sebuah tema bisa melampaui warna dan membawa miliknya sendiri untuk masing-masing hal ini. Semua itu tampil saat tema Anda aktif, dan apa yang sebelumnya dipilih orang akan kembali dengan tema berikutnya:

- `icons/` berisi ikon aplikasi, yang disusun seperti [kumpulan ikon](39-themes.md).
- `cursors/` berisi kursor mouse, yang disusun seperti kumpulan kursor.
- `screensaver/` berisi `screensaver.mp4` yang berputar terus, atau shader `screensaver.frag` untuk digambar oleh kartu grafis.
- `fonts/` berisi font untuk bilah, menu, dan notifikasi. `family`, nama font, dan `file`, filenya di dalam folder, memilih satu font: di bawah `[font]` dalam `shell.toml` untuk tema dengan `colors.toml`, atau di bawah `[shell.font]` untuk tema dengan `theme.toml`, yang memuat seluruh tema dan menggantikan `colors.toml`. Terminal tetap mempertahankan font yang dipilih orang.

### Memberi tema pada aplikasi yang tidak dicakup Omarchy

Jika Anda menggunakan aplikasi yang tidak ada dalam daftar di atas, Anda bisa mengajarkan sendiri kepada Omarchy cara memberi tema pada aplikasi itu dengan sebuah template. Taruh sebuah file di `~/.config/omarchy/themed/` yang dinamai sesuai konfigurasi yang dihasilkannya ditambah ekstensi `.tpl`, dan tulislah konfigurasi itu dengan `{{ background }}`, `{{ foreground }}`, `{{ accent }}`, `{{ red }}`, `{{ color0 }}` hingga `{{ color15 }}`, dan sisa palet sebagai placeholder. Setiap kali Anda beralih tema, file itu dihasilkan ulang dengan warna tema tersebut.

Ada `alacritty.toml.tpl.sample` dengan komentar lengkap di folder itu untuk disalin. File itu mencantumkan setiap variabel yang bisa Anda gunakan, ditambah pengubah `_strip` dan `_rgb` untuk aplikasi yang menginginkan warnanya tanpa `#` atau sebagai RGB desimal. Template Anda mengambil prioritas di atas milik Omarchy, jadi Anda juga bisa menggunakan ini untuk menimpa cara aplikasi bawaan diberi tema.

### Mendistribusikan tema Anda

Untuk membagikan tema Anda, taruh tema itu di server git publik, seperti GitHub. Lalu orang bisa menginstalnya menggunakan _Appearance > Theme > Install_ di menu Omarchy (`Super + Space`) dengan URL tersebut.

Beri nama repo `omarchy-[themename]-theme`, dan tema akan tampil dengan benar hanya sebagai `[themename]` di menu pemilihan tema setelah instalasi. `[themename]` itu menjadi nama direktori tema, jadi ada aturan untuknya:

- Harus diawali dengan huruf, digit, atau garis bawah.
- Sisanya boleh berisi huruf, digit, `.`, `_`, `+`, dan `-`.
- Huruf kapital akan diubah menjadi huruf kecil untuk Anda.
- Apa pun selain itu, seperti spasi, tanda kutip, atau karakter non-Inggris, akan ditolak saat instalasi.

Jadi `omarchy-tokyo-night-theme`, `omarchy-flexoki_light-theme`, dan `omarchy-c++-theme` semuanya dapat diinstal dengan baik.

Anda dapat menambahkan tema Anda ke [halaman tema tambahan](https://omarchy.org/themes/) dengan mengirim pull request ke [repo omarchy-site](https://github.com/omacom-io/omarchy-site).

### Apa yang boleh dimuat oleh tema yang terinstal

Menginstal tema orang lain seharusnya mengubah tampilan desktop Anda, bukan apa yang dijalankannya. Jadi Omarchy memperlakukan kedua jenis tema itu secara berbeda:

- **Tema yang Anda tulis sendiri** di `~/.config/omarchy/themes` bisa berisi apa pun yang Anda suka. Ini mesin Anda dan file Anda, dan Omarchy menerapkan semuanya.
- **Tema yang diinstal dari repo orang lain** dengan `omarchy theme install` mempertahankan semua yang berkaitan dengan warna, dan kehilangan segelintir file yang akan menjalankan kode di mesin Anda.

Apa yang dibuang dari tema yang terinstal, dan mengapa:

| File | Mengapa file itu dibuang |
| --- | --- |
| File `.lua` apa pun | `hyprland.lua` milik sebuah tema adalah Lua yang dijalankan compositor Anda saat login |
| Konfigurasi terminal (`alacritty.toml`, `foot.ini`, `ghostty.conf`, `kitty.conf`) | Konfigurasi terminal menyebutkan program yang dijalankan terminal Anda |
| `vscode.json` | File itu menyebutkan ekstensi VSCode yang akan diinstal |

Kecuali tema itu memiliki `theme.toml`, semua hal lain tetap berfungsi persis seperti yang ditulis penulis tema: `btop.theme`, `chromium.theme`, `helix.toml`, `shell.toml`, latar belakang, pratinjau, dan ikon, kursor, screensaver, serta font apa pun semuanya dipertahankan. Hanya yang dibuang yang dihasilkan ulang dari `colors.toml` di mesin Anda. Jadi jika Anda mendistribusikan tema, jangan bangun tema itu di sekitar file-file tersebut. Taruh tampilan yang sama dalam `theme.toml` sebagai gantinya, dan tampilan itu akan berfungsi untuk semua orang yang menginstalnya.

Omarchy membedakan kedua jenis itu dengan memeriksa apakah tema tersebut memiliki repo git-nya sendiri di dalamnya, yang merupakan hal yang ditinggalkan `omarchy theme install` saat melakukan clone.

## Satu file untuk seluruh tema

Sebuah `theme.toml` bisa memuat semuanya: warna, seberapa transparan terminal, tata letak jendela, celah, sudut, bayangan, animasi, titlebar dan bingkai gambar, bilah, menu dan panel, kursor mouse, dan logo di About. Lalu hanya gambar yang berada di sampingnya, dan file-file lama diabaikan. File itu juga bisa memuat versi terang dan versi gelap dari tema:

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
