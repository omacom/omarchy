# Membuat Tema Sendiri

Tema adalah sebuah folder di `~/.config/omarchy/themes`. Jantungnya adalah satu berkas warna, `colors.toml`, yang diubah Omarchy menjadi config yang serasi untuk setiap aplikasi yang diberi tema olehnya. Selama tema Anda berada di dalam folder itu, tema tersebut masuk ke menu pemilihan tema.

Ada tiga cara untuk membuat satu tema:

- **Dengan agen.** Pilih _Vibe Studios > Theme_ di panel agen, buka Theme Studio dari peluncur aplikasi, atau jalankan `omarchy studio theme`, lalu jelaskan sebuah tampilan, suasana, atau tempat. Theme Studio menggambar tema itu sebagai desktop saat agen Anda mengerjakannya. Alihkan tampilannya antara jendela, menu dan panel, dan wallpaper saja, ubah sendiri warna atau wallpaper apa pun, lalu tekan _Apply theme_ saat Anda menyukainya. Pilih _Full theme_ untuk mendapatkan tema dengan semua yang bisa dikandung sebuah tema: terang dan gelap, sudut jendela, celah dan border, animasi, terminal tembus pandang, menu, kursor, dan logo. _Add to this theme_ menambahkan apa yang belum dimiliki sebuah tema, jadi tema sederhana bisa berkembang nanti.
- **Dengan tangan.** Salin salah satu tema yang sudah ada sebagai dasar (lihat di `/usr/share/omarchy/themes`), lalu utak-atik sesuka hati Anda.
- **Dengan Aether.** Aplikasi Aether yang disertakan memungkinkan Anda membuat tema baru menggunakan GUI yang indah untuk bermain-main dengan warna dan mencari latar belakang. Mulai dari grid aplikasi dengan `Super + Alt + Space`.

### Apa yang diberi tema oleh colors.toml

Berkas utama yang harus Anda utak-atik adalah `colors.toml`. Berkas itu menentukan set warna yang digunakan untuk menghasilkan konfigurasi bagi:

- Seluruh shell Omarchy (bilah atas, menu, notifikasi, OSD, dan layar kunci) dan Hyprland
- Terminal (Foot/Alacritty/Ghostty/Kitty) dan btop
- Chrome dan browser Chromium lainnya
- Neovim, Helix, VSCode, dan Obsidian
- Aplikasi Qt, ikon aplikasi, metode input, dan pemilih berbagi layar
- Lampu latar keyboard
- Beberapa alat AI (Claude, Pi, Hermes, T3 Code, Herdr)

### Mode terang

Jika Anda membuat tema mode terang, atur `mode = "light"` di bagian atas `colors.toml` Anda. Lalu tema itu akan otomatis dipasangkan dengan mode terang untuk semua aplikasi. (Menaruh berkas kosong bernama `light.mode` di root tema Anda juga berfungsi.)

### Layar boot dan login

Layar yang meminta kata sandi drive saat boot, dan layar login, menggambar logo Omarchy dalam warna `accent` tema Anda di atas `background`-nya, dengan kolom kata sandi dalam `foreground`-nya dan `red` untuk kata sandi yang salah. Tidak ada tambahan apa pun yang perlu dikirim untuk keduanya, tetapi sebuah tema bisa: `splash/unlock.png` menggantikan tempat logo, dan `splash/shutdown.png` menggantikan ikon layar shutdown. Gambar kecil hingga 320 kali 200 piksel diperlakukan sebagai pixel art dan diperbesar dalam langkah utuh; gambar yang lebih besar dirender dengan mulus pada resolusi penuh (hingga 1920 kali 1200 untuk unlock dan 960 kali 540 untuk shutdown). Untuk membuat satu gambar bergerak, tambahkan frame berikutnya di sampingnya sebagai `unlock-2.png`, `unlock-3.png` dan seterusnya (atau `shutdown-2.png`), hingga 16 dengan ukuran yang sama: gambar unlock diputar saat drive terbuka, dan gambar shutdown hingga mesin mati. `unlock.png` atau `preview-unlock.png` di samping `colors.toml` tidak digunakan. Di Mac Apple Silicon, layar kata sandi drive tetap memakai tampilan default Omarchy apa pun temanya.

### Suara startup

Sebuah tema bisa menyambut Anda dengan suara saat Anda login. Tambahkan `startup.mp3`, `startup.ogg` atau `startup.wav` berdurasi sekitar dua detik ke root tema Anda; apa pun yang melewati dua setengah detik akan dipotong. Suara startup mati sampai Anda menyalakannya di _Appearance > Sounds > Startup_, yang juga memutar suara tema saat ini agar Anda bisa mendengarnya. Untuk mendengarnya lagi, jalankan `omarchy theme startup sound play`.

### Ikon, kursor, screensaver, dan font

Sebuah tema bisa melampaui warna dan membawa miliknya sendiri untuk masing-masing hal berikut. Semuanya tampil saat tema Anda aktif, dan apa yang sebelumnya dipilih orang akan kembali bersama tema berikutnya:

- `icons/` menampung ikon aplikasi, ditata seperti [satu set ikon](39-themes.md). Untuk menggunakan set yang sudah dimiliki Omarchy, beri namanya di `theme.toml` sebagai gantinya: `name = "Cutout"` di bawah `[icons]`. Jika keduanya ada, ikon Anda menimpa set itu.
- `cursors/` menampung kursor mouse, ditata seperti satu set kursor.
- `screensaver/` menampung `screensaver.mp4` yang berputar berulang, atau shader `screensaver.frag` untuk digambar oleh kartu grafis.
- `fonts/` menampung font untuk bilah, menu, dan notifikasi. `family`, nama font, dan `file`, berkasnya di dalam folder, memilih satu: di bawah `[font]` di `shell.toml` untuk tema dengan `colors.toml`, atau di bawah `[shell.font]` untuk tema dengan `theme.toml`, yang menampung seluruh tema dan menggantikan tempat `colors.toml`. Terminal tetap memakai font yang dipilih orang, kecuali `theme.toml` memiliki `font` di bawah `[terminal]`.

### Memberi tema pada aplikasi yang tidak dicakup Omarchy

Jika Anda menggunakan aplikasi yang tidak ada dalam daftar di atas, Anda bisa mengajari Omarchy untuk memberi tema pada aplikasi itu sendiri dengan sebuah template. Taruh berkas di `~/.config/omarchy/themed/` yang dinamai menurut config yang dihasilkannya ditambah ekstensi `.tpl`, lalu tulis config itu dengan `{{ background }}`, `{{ foreground }}`, `{{ accent }}`, `{{ red }}`, `{{ color0 }}` hingga `{{ color15 }}`, dan sisa palet sebagai placeholder. Setiap kali Anda berganti tema, berkas itu dihasilkan ulang dengan warna tema tersebut.

Ada `alacritty.toml.tpl.sample` yang diberi komentar lengkap di folder itu untuk disalin. Berkas itu mencantumkan setiap variabel yang bisa Anda gunakan, ditambah pengubah `_strip` dan `_rgb` untuk aplikasi yang menginginkan warnanya tanpa `#` atau sebagai RGB desimal. Template Anda diutamakan di atas template milik Omarchy sendiri, jadi Anda juga bisa menggunakan ini untuk menimpa cara aplikasi bawaan diberi tema.

### Mendistribusikan tema Anda

Untuk membagikan tema Anda, taruh tema itu di server git publik, seperti GitHub. Lalu orang bisa memasangnya menggunakan _Appearance > Theme > Install_ di menu Omarchy (`Super + Space`) dengan URL itu.

Beri nama repo `omarchy-[themename]-theme`, dan tema akan tampil dengan benar hanya sebagai `[themename]` di menu pemilihan tema setelah pemasangan. `[themename]` itu menjadi nama direktori tema, jadi ada aturannya:

- Harus diawali dengan huruf, digit, atau garis bawah.
- Sisanya boleh berisi huruf, digit, `.`, `_`, `+`, dan `-`.
- Huruf kapital diubah menjadi huruf kecil untuk Anda.
- Apa pun selain itu, seperti spasi, tanda kutip, atau karakter non-Inggris, ditolak saat pemasangan.

Jadi `omarchy-tokyo-night-theme`, `omarchy-flexoki_light-theme`, dan `omarchy-c++-theme` semuanya terpasang dengan baik.

Anda bisa menambahkan tema Anda ke [halaman tema tambahan](https://omarchy.org/themes/) dengan mengirim pull request ke [repo omarchy-site](https://github.com/omacom-io/omarchy-site).

### Apa saja yang boleh dikandung tema yang terpasang

Memasang tema milik orang lain seharusnya mengubah tampilan desktop Anda, bukan apa yang dijalankannya. Jadi Omarchy memperlakukan kedua jenis tema itu secara berbeda:

- **Tema yang Anda tulis sendiri** di `~/.config/omarchy/themes` boleh berisi apa pun yang Anda suka. Ini mesin Anda dan berkas Anda, dan Omarchy menerapkan semuanya.
- **Tema yang dipasang dari repo orang lain** dengan `omarchy theme install` mempertahankan semua yang berupa warna, dan kehilangan segelintir berkas yang akan menjalankan kode di mesin Anda.

Apa yang dibuang dari tema yang terpasang, dan alasannya:

| File | Why it's dropped |
| --- | --- |
| Any `.lua` file | A theme's `hyprland.lua` is Lua your compositor runs at login |
| The terminal configs (`alacritty.toml`, `foot.ini`, `ghostty.conf`, `kitty.conf`) | A terminal config names the program your terminal starts |
| `vscode.json` | It names a VSCode extension to install |

Kecuali tema memiliki `theme.toml`, semua hal lain tetap berfungsi persis seperti yang ditulis penulis tema: `btop.theme`, `chromium.theme`, `helix.toml`, `shell.toml`, latar belakang, pratinjau, dan ikon, kursor, screensaver, serta font apa pun semuanya dipertahankan. Hanya yang dibuang yang dihasilkan ulang dari `colors.toml` di mesin Anda. Jadi jika Anda mendistribusikan sebuah tema, jangan bangun tema itu di sekitar berkas-berkas tersebut. Taruh tampilan yang sama di `theme.toml` sebagai gantinya, dan tampilan itu berfungsi untuk semua orang yang memasangnya.

Omarchy membedakan kedua jenis itu dari ada tidaknya repo git milik tema itu sendiri di dalamnya, yang merupakan apa yang ditinggalkan `omarchy theme install` saat melakukan clone.

## Satu berkas untuk seluruh tema

Sebuah `theme.toml` bisa menampung semuanya: warna, seberapa tembus pandang terminal, tata letak jendela, celah, sudut, bayangan, animasi, titlebar dan bingkai gambar, bilah, menu dan panel, kursor mouse, dan logo di About. Berkas itu juga bisa mengatur bilah, dock, dan ikon di desktop, dan milik Anda kembali saat Anda berganti ke tema lain. Lalu hanya gambar yang berada di sampingnya, dan berkas-berkas lama diabaikan. Berkas itu juga bisa menampung versi terang dan gelap dari tema:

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
