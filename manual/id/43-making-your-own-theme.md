# Membuat Tema Sendiri

Tema adalah folder di `~/.config/omarchy/themes`. Jantungnya adalah satu file warna, `colors.toml`, yang Omarchy ubah menjadi config yang cocok untuk setiap app yang ditemakan. Selama tema Anda ada di dalam folder itu, tema itu disertakan dalam menu pemilihan tema.

Ada tiga cara untuk membuatnya:

- **Dengan agent.** Pilih _Vibe Studios > Theme_ di panel agents, buka Theme Studio dari app launcher, atau jalankan `omarchy studio theme`, dan jelaskan sebuah tampilan, suasana, atau tempat. Theme Studio menggambar tema sebagai desktop saat agent Anda mengerjakannya. Klik desktop untuk melihat menu dan panel, dan klik lagi untuk melihat hanya wallpaper, ubah sendiri warna atau wallpaper apa pun, dan tekan _Apply theme_ jika Anda menyukainya. Centang _A full theme_ untuk mendapatkan tema dengan segala yang bisa dimiliki sebuah tema: light dan dark, sudut jendela, gaps dan borders, animasi, terminal tembus pandang, menu, cursors, dan logo. _In this theme_ menunjukkan apa yang dimiliki sebuah tema dan menambahkan apa yang belum ada, jadi tema sederhana bisa berkembang nanti.
- **Dengan tangan.** Salin salah satu tema yang ada sebagai dasar (lihat di `/usr/share/omarchy/themes`), lalu utak-atik sampai puas.
- **Dengan Aether.** Aplikasi Aether yang disertakan memungkinkan Anda membuat tema baru menggunakan GUI yang menyenangkan untuk bermain dengan warna dan mencari background. Mulai dari apps grid pada `Super + Alt + Space`.

### Apa yang ditemakan colors.toml

File utama yang harus Anda utak-atik adalah `colors.toml`. File ini menentukan set warna yang digunakan untuk menghasilkan konfigurasi untuk:

- Seluruh shell Omarchy (top bar, menu, notifications, OSD, dan lock screen) dan Hyprland
- Terminal (Foot/Alacritty/Ghostty/Kitty) dan btop
- Chrome dan browser Chromium lainnya
- Neovim, Helix, VSCode, dan Obsidian
- App Qt, ikon app, input method, dan screen-share picker
- Backlight keyboard
- Beberapa tool AI (Claude, Pi, Hermes, T3 Code, Herdr)

### Mode light

Jika Anda membuat tema light mode, atur `mode = "light"` di bagian atas `colors.toml` Anda. Lalu tema itu akan otomatis dipasangkan dengan light mode untuk semua app. (Menaruh file kosong bernama `light.mode` di root tema Anda juga bisa.)

### Layar boot dan login

Layar yang meminta password drive saat boot, dan layar login, menggambar logo Omarchy dalam warna `accent` tema Anda pada `background`-nya, dengan field password dalam `foreground`-nya dan `red` untuk password yang salah. Tidak ada yang ekstra untuk disertakan untuk mereka, tapi sebuah tema bisa: `splash/unlock.png` menggantikan logo, dan `splash/shutdown.png` menggantikan ikon layar shutdown. Gambar mereka sebagai pixel art hingga 320 kali 200 pixels dan 16 warna. Yang lebih besar diperkecil ke ukuran itu. `unlock.png` atau `preview-unlock.png` di samping `colors.toml` tidak digunakan. Pada Mac Apple Silicon, layar password drive tetap menggunakan tampilan default Omarchy apa pun temanya.

### Suara startup

Sebuah tema bisa menyambut Anda dengan suara saat Anda login. Tambahkan `startup.mp3`, `startup.ogg` atau `startup.wav` sekitar dua detik ke root tema Anda; apa pun yang melewati dua setengah detik akan dipotong. Suara startup mati sampai Anda menyalakannya di bawah _Appearance > Sounds > Startup_, yang juga memutar suara tema saat ini agar Anda bisa mendengarnya. Untuk mendengarnya lagi, jalankan `omarchy theme startup sound play`.

### Icons, cursors, screensaver dan fonts

Sebuah tema bisa melampaui warna dan membawa miliknya sendiri untuk masing-masing. Mereka tampil saat tema Anda aktif, dan apa yang telah dipilih orang sendiri akan kembali dengan tema berikutnya:

- `icons/` menyimpan ikon app, disusun seperti [sebuah set ikon](39-themes.md).
- `cursors/` menyimpan mouse cursors, disusun seperti sebuah set cursor.
- `screensaver/` menyimpan `screensaver.mp4` yang berputar terus, atau shader `screensaver.frag` untuk digambar oleh graphics card.
- `fonts/` menyimpan fonts untuk bar, menu dan notifications. `family`, nama font, dan `file`, file-nya di folder, memilih satu: di bawah `[font]` dalam `shell.toml` untuk tema dengan `colors.toml`, atau di bawah `[shell.font]` untuk tema dengan `theme.toml`, yang menyimpan seluruh tema dan menggantikan `colors.toml`. Terminal tetap menggunakan font yang dipilih orang, kecuali `theme.toml` memiliki `font` di bawah `[terminal]`.

### Menemakan app yang tidak dicakup Omarchy

Jika Anda menggunakan app yang tidak ada dalam daftar di atas, Anda bisa mengajari Omarchy untuk menemakannya sendiri dengan template. Taruh file di `~/.config/omarchy/themed/` yang dinamai sesuai config yang dihasilkannya ditambah ekstensi `.tpl`, dan tulis config dengan `{{ background }}`, `{{ foreground }}`, `{{ accent }}`, `{{ red }}`, `{{ color0 }}` hingga `{{ color15 }}`, dan sisa palette sebagai placeholders. Setiap kali Anda berganti tema, file dibuat ulang dengan warna tema itu.

Ada `alacritty.toml.tpl.sample` yang sepenuhnya dikomentari di folder itu untuk disalin. File itu mencantumkan setiap variabel yang bisa Anda gunakan, plus modifier `_strip` dan `_rgb` untuk app yang menginginkan warnanya tanpa `#` atau sebagai RGB desimal. Template Anda mengambil prioritas di atas milik Omarchy sendiri, jadi Anda juga bisa menggunakan ini untuk menimpa cara app bawaan ditemakan.

### Mendistribusikan tema Anda

Untuk membagikan tema Anda, taruh di server git publik, seperti GitHub. Lalu orang bisa menginstalnya menggunakan _Appearance > Theme > Install_ di menu Omarchy (`Super + Space`) dengan URL itu.

Beri nama repo `omarchy-[themename]-theme`, dan tema tampil dengan benar sebagai hanya `[themename]` di menu pemilihan tema setelah instalasi. `[themename]` itu menjadi nama direktori tema, jadi ada aturan untuknya:

- Ia harus diawali dengan huruf, digit, atau underscore.
- Sisanya boleh berisi huruf, digit, `.`, `_`, `+`, dan `-`.
- Huruf kapital diubah menjadi huruf kecil untuk Anda.
- Apa pun lainnya, seperti spasi, tanda kutip, atau karakter non-Inggris, ditolak pada waktu instalasi.

Jadi `omarchy-tokyo-night-theme`, `omarchy-flexoki_light-theme`, dan `omarchy-c++-theme` semuanya bisa diinstal dengan baik.

Anda bisa menambahkan tema Anda ke [halaman tema ekstra](https://omarchy.org/themes/) dengan mengirim pull request ke [repo omarchy-site](https://github.com/omacom-io/omarchy-site).

### Apa yang bisa berisi tema yang terinstal

Menginstal tema orang harus mengubah tampilan desktop Anda, tidak pernah apa yang dijalankannya. Jadi Omarchy memperlakukan kedua jenis tema itu secara berbeda:

- **Tema yang Anda tulis sendiri** di `~/.config/omarchy/themes` bisa berisi apa pun yang Anda suka. Ini mesin Anda dan file Anda, dan Omarchy menerapkan semuanya.
- **Tema yang diinstal dari repo orang lain** dengan `omarchy theme install` mempertahankan segala yang berupa warna, dan kehilangan segelintir file yang akan menjalankan kode di mesin Anda.

Apa yang dibuang dari tema yang terinstal, dan mengapa:

| File | Mengapa dibuang |
| --- | --- |
| File `.lua` apa pun | `hyprland.lua` sebuah tema adalah Lua yang dijalankan compositor Anda saat login |
| Config terminal (`alacritty.toml`, `foot.ini`, `ghostty.conf`, `kitty.conf`) | Config terminal menamai program yang dijalankan terminal Anda |
| `vscode.json` | Ia menamai ekstensi VSCode untuk diinstal |

Kecuali tema memiliki `theme.toml`, segala lainnya tetap bekerja persis seperti yang ditulis penulis tema: `btop.theme`, `chromium.theme`, `helix.toml`, `shell.toml`, background, preview, dan ikon, cursors, screensaver dan fonts apa pun semuanya dipertahankan. Hanya yang dibuang yang dibuat ulang dari `colors.toml` di mesin Anda. Jadi jika Anda mendistribusikan tema, jangan bangun tema di sekitar file-file itu. Taruh tampilan yang sama dalam `theme.toml` sebagai gantinya, dan mereka bekerja untuk semua orang yang menginstalnya.

Omarchy membedakan kedua jenis itu dari apakah tema memiliki repo git sendiri di dalamnya, yang merupakan apa yang ditinggalkan `omarchy theme install` saat melakukan clone.

## Satu file untuk seluruh tema

`theme.toml` bisa menyimpan semuanya: warna, seberapa tembus pandang terminal, layout jendela, gaps, sudut, shadows, animasi, titlebars dan picture frames, bar, menu dan panel, mouse cursors, dan logo di About. Ia juga bisa mengatur bar, dock dan ikon di desktop, dan milik Anda kembali saat Anda berganti ke tema lain. Lalu hanya gambar yang berada di sampingnya, dan file yang lebih lama diabaikan. Ia juga bisa menyimpan versi light dan dark dari tema:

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

Beralih di antara mereka dengan `omarchy theme mode light` dan `omarchy theme mode dark`. [Setiap pengaturan dicantumkan di sini](https://github.com/omacom/omarchy/blob/quattro/docs/theming.md#themetoml).
