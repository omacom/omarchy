# Membuat Tema Anda Sendiri

Tema adalah sebuah folder di `~/.config/omarchy/themes`. Jantungnya adalah satu file berisi warna, `colors.toml`, yang diubah Omarchy menjadi konfigurasi yang cocok untuk setiap aplikasi yang diberi tema olehnya. Selama tema Anda ada di dalam folder itu, tema tersebut akan masuk ke menu pemilihan tema.

Ada tiga cara untuk membuatnya:

- **Dengan agen.** Pilih _Vibe Studios > Theme_ di panel agen, buka Theme Studio dari peluncur aplikasi, atau jalankan `omarchy studio theme`, lalu gambarkan tampilan, suasana, atau sebuah tempat. Theme Studio menggambar tema itu sebagai desktop selagi agen Anda mengerjakannya. Klik desktop untuk melihat menu dan panel, dan klik lagi untuk melihat wallpaper saja, ubah warna atau wallpaper apa pun sendiri, lalu tekan _Apply theme_ jika Anda sudah menyukainya. Centang _A full theme_ untuk mendapatkan tema dengan semua yang bisa dimiliki sebuah tema: terang dan gelap, sudut jendela, celah dan bingkai, animasi, terminal tembus pandang, menu, kursor, dan logo. _In this theme_ menunjukkan apa yang dimiliki sebuah tema dan menambahkan apa yang belum dimilikinya, sehingga tema sederhana bisa berkembang nanti.
- **Secara manual.** Salin salah satu tema yang sudah ada sebagai dasar (lihat di `/usr/share/omarchy/themes`), lalu ubah sesuka hati Anda.
- **Dengan Aether.** Aplikasi Aether yang disertakan memungkinkan Anda membuat tema baru menggunakan GUI yang menyenangkan untuk bermain dengan warna dan mencari latar belakang. Mulai dari grid aplikasi dengan `Super + Alt + Space`.

### Apa yang diberi tema oleh colors.toml

File utama yang harus Anda ubah adalah `colors.toml`. File ini mendefinisikan kumpulan warna yang digunakan untuk menghasilkan konfigurasi bagi:

- Seluruh shell Omarchy (bar atas, menu, notifikasi, OSD, dan layar kunci) dan Hyprland
- Terminal (Foot/Alacritty/Ghostty/Kitty) dan btop
- Chrome dan browser Chromium lainnya
- Neovim, Helix, VSCode, dan Obsidian
- Aplikasi Qt, ikon aplikasi, metode input, dan pemilih berbagi layar
- Lampu latar keyboard
- Beberapa alat AI (Claude, Pi, Hermes, T3 Code, Herdr)

### Mode terang

Jika Anda membuat tema mode terang, tetapkan `mode = "light"` di bagian atas `colors.toml` Anda. Setelah itu, tema akan otomatis dipasangkan dengan mode terang untuk semua aplikasi. (Menaruh file kosong bernama `light.mode` di akar tema Anda juga bisa.)

### Layar boot dan login

Layar yang meminta kata sandi drive saat boot, dan layar login, menggambar logo Omarchy dalam warna `accent` tema Anda pada `background`-nya, dengan kolom kata sandi dalam `foreground`-nya dan `red` untuk kata sandi yang salah. Tidak ada hal ekstra yang perlu dikirim untuk keduanya, tetapi sebuah tema bisa: `splash/unlock.png` mengambil tempat logo, dan `splash/shutdown.png` mengambil tempat ikon layar shutdown. Gambar kecil hingga 320 kali 200 piksel diperlakukan sebagai pixel art dan diperbesar dalam langkah utuh; gambar yang lebih besar dirender dengan mulus pada resolusi penuh (hingga 1920 kali 1200 untuk unlock dan 960 kali 540 untuk shutdown). Agar gambar bergerak, tambahkan frame berikutnya di sampingnya sebagai `unlock-2.png`, `unlock-3.png` dan seterusnya (atau `shutdown-2.png`), hingga 16 frame dengan ukuran yang sama: gambar unlock diputar selagi drive dibuka kuncinya, dan gambar shutdown diputar sampai mesin mati. File `unlock.png` atau `preview-unlock.png` di samping `colors.toml` tidak digunakan. Di Mac Apple Silicon, layar kata sandi drive tetap menggunakan tampilan default Omarchy apa pun temanya.

### Suara startup

Sebuah tema dapat menyapa Anda dengan suara saat Anda masuk. Tambahkan `startup.mp3`, `startup.ogg` atau `startup.wav` berdurasi sekitar dua detik ke akar tema Anda; apa pun yang melebihi dua setengah detik akan dipotong. Suara startup nonaktif sampai Anda mengaktifkannya di _Appearance > Sounds > Startup_, yang juga memutar suara tema saat ini agar Anda bisa mendengarnya. Untuk mendengarnya lagi, jalankan `omarchy theme startup sound play`.

### Ikon, kursor, screensaver, dan font

Sebuah tema dapat melampaui warna dan membawa miliknya sendiri untuk masing-masing hal ini. Semuanya tampil selagi tema Anda aktif, dan apa yang sebelumnya dipilih orang akan kembali pada tema berikutnya:

- `icons/` menampung ikon aplikasi, ditata seperti [satu set ikon](39-themes.md). Untuk menggunakan set yang sudah dimiliki Omarchy, sebutkan namanya di `theme.toml` sebagai gantinya: `name = "Cutout"` di bawah `[icons]`.
- `cursors/` menampung kursor mouse, ditata seperti satu set kursor.
- `screensaver/` menampung `screensaver.mp4` yang berputar, atau shader `screensaver.frag` untuk digambar oleh kartu grafis.
- `fonts/` menampung font untuk bar, menu, dan notifikasi. `family`, nama font, dan `file`, filenya di dalam folder, memilih satu font: di bawah `[font]` dalam `shell.toml` untuk tema dengan `colors.toml`, atau di bawah `[shell.font]` untuk tema dengan `theme.toml`, yang menampung seluruh tema dan mengambil tempat `colors.toml`. Terminal tetap menggunakan font yang dipilih orang, kecuali `theme.toml` memiliki `font` di bawah `[terminal]`.

### Memberi tema pada aplikasi yang tidak dicakup Omarchy

Jika Anda menggunakan aplikasi yang tidak ada dalam daftar di atas, Anda dapat mengajari Omarchy cara memberi tema pada aplikasi itu sendiri dengan sebuah template. Taruh file di `~/.config/omarchy/themed/` yang diberi nama sesuai konfigurasi yang dihasilkannya ditambah ekstensi `.tpl`, lalu tulis konfigurasinya dengan `{{ background }}`, `{{ foreground }}`, `{{ accent }}`, `{{ red }}`, `{{ color0 }}` hingga `{{ color15 }}`, dan sisa palet sebagai placeholder. Setiap kali Anda berganti tema, file itu dihasilkan ulang dengan warna tema tersebut.

Ada `alacritty.toml.tpl.sample` dengan komentar lengkap di folder itu untuk disalin. File tersebut mencantumkan setiap variabel yang bisa Anda gunakan, ditambah pengubah `_strip` dan `_rgb` untuk aplikasi yang menginginkan warnanya tanpa `#` atau sebagai RGB desimal. Template Anda diprioritaskan di atas milik Omarchy, jadi Anda juga dapat menggunakan cara ini untuk mengganti cara aplikasi bawaan diberi tema.

### Mendistribusikan tema Anda

Untuk membagikan tema Anda, taruh tema itu di server git publik, seperti GitHub. Setelah itu orang dapat menginstalnya menggunakan _Appearance > Theme > Install_ di menu Omarchy (`Super + Space`) dengan URL tersebut.

Beri nama repo `omarchy-[themename]-theme`, dan tema akan tampil dengan benar hanya sebagai `[themename]` di menu pemilihan tema setelah instalasi. `[themename]` itu menjadi nama direktori tema, jadi ada aturan untuknya:

- Harus diawali huruf, digit, atau garis bawah.
- Sisanya boleh berisi huruf, digit, `.`, `_`, `+`, dan `-`.
- Huruf kapital diubah menjadi huruf kecil untuk Anda.
- Hal lain apa pun, seperti spasi, tanda kutip, atau karakter non-Inggris, akan ditolak saat instalasi.

Jadi `omarchy-tokyo-night-theme`, `omarchy-flexoki_light-theme`, dan `omarchy-c++-theme` semuanya dapat diinstal dengan baik.

Anda dapat menambahkan tema Anda ke [halaman tema ekstra](https://omarchy.org/themes/) dengan mengirim pull request ke [repo omarchy-site](https://github.com/omacom-io/omarchy-site).

### Apa saja yang boleh ada di tema terinstal

Menginstal tema orang lain seharusnya mengubah tampilan desktop Anda, bukan apa yang dijalankannya. Jadi Omarchy memperlakukan kedua jenis tema itu secara berbeda:

- **Tema yang Anda tulis sendiri** di `~/.config/omarchy/themes` dapat berisi apa pun yang Anda suka. Ini mesin Anda dan file Anda, dan Omarchy menerapkan semuanya.
- **Tema yang diinstal dari repo orang lain** dengan `omarchy theme install` giữ semua yang berhubungan dengan warna, dan kehilangan segelintir file yang akan menjalankan kode di mesin Anda.

Apa yang dibuang dari tema terinstal, dan alasannya:

| File | Alasan file dibuang |
| --- | --- |
| File `.lua` apa pun | `hyprland.lua` milik tema adalah Lua yang dijalankan compositor Anda saat login |
| Konfigurasi terminal (`alacritty.toml`, `foot.ini`, `ghostty.conf`, `kitty.conf`) | Konfigurasi terminal menyebutkan program yang dijalankan terminal Anda |
| `vscode.json` | File ini menyebutkan ekstensi VSCode yang akan diinstal |

Kecuali tema memiliki `theme.toml`, semua hal lain tetap berfungsi persis seperti yang ditulis penulis tema: `btop.theme`, `chromium.theme`, `helix.toml`, `shell.toml`, latar belakang, pratinjau, serta ikon, kursor, screensaver, dan font apa pun semuanya tetap ada. Hanya hal yang dibuang yang dihasilkan ulang dari `colors.toml` di mesin Anda. Jadi jika Anda mendistribusikan tema, jangan bangun tema di sekitar file-file itu. Taruh tampilan yang sama di `theme.toml` sebagai gantinya, dan tampilan itu akan berfungsi untuk semua orang yang menginstalnya.

Omarchy membedakan kedua jenis itu dari apakah tema memiliki repo git-nya sendiri di dalamnya, yaitu apa yang ditinggalkan `omarchy theme install` saat melakukan clone.

## Satu file untuk seluruh tema

Sebuah `theme.toml` dapat menampung semuanya: warna, seberapa tembus pandang terminal, tata letak jendela, celah, sudut, bayangan, animasi, titlebar dan bingkai gambar, bar, menu dan panel, kursor mouse, serta logo di About. File itu juga dapat mengatur bar, dock, dan ikon di desktop, dan milik Anda akan kembali saat Anda beralih ke tema lain. Setelah itu hanya gambar yang berada di sampingnya, dan file lama diabaikan. File itu juga dapat menampung versi terang dan gelap dari tema:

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
