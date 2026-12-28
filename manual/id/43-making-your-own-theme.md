# Membuat Tema Anda Sendiri

Sebuah tema adalah folder di `~/.config/omarchy/themes`. Jantungnya adalah satu file warna, `colors.toml`, yang diubah Omarchy menjadi konfigurasi yang cocok untuk setiap aplikasi yang ditemainya. Selama tema Anda berada di dalam folder itu, tema tersebut akan disertakan dalam menu pemilihan tema.

Ada tiga cara untuk membuat satu tema:

- **Dengan agen.** Pilih _Vibe Studios > Theme_ di panel agen, buka Theme Studio dari peluncur aplikasi, atau jalankan `omarchy studio theme`, dan jelaskan tampilan, suasana, atau tempat. Theme Studio menggambar tema itu sebagai desktop sementara agen Anda mengerjakannya. Klik desktop untuk melihat menu dan panel, dan klik lagi untuk hanya melihat wallpaper, ubah sendiri warna atau wallpaper apa pun, dan tekan _Terapkan tema_ saat Anda menyukainya. Centang _Tema lengkap_ untuk mendapatkan tema dengan semua yang bisa dimuat sebuah tema: terang dan gelap, sudut jendela, celah dan batas, animasi, terminal tembus pandang, menu, kursor, dan logo. _Di tema ini_ menunjukkan apa yang dimiliki sebuah tema dan menambahkan apa yang belum dimilikinya, sehingga tema yang sederhana bisa berkembang nanti.
- **Dengan tangan.** Salin salah satu tema yang sudah ada sebagai dasar (lihat di `/usr/share/omarchy/themes`), lalu ubah sesuka hati Anda.
- **Dengan Aether.** Aplikasi Aether yang disertakan memungkinkan Anda membuat tema baru menggunakan GUI yang menyenangkan untuk bermain dengan warna dan mencari latar belakang. Mulai aplikasi itu dari grid aplikasi dengan `Super + Alt + Space`.

### Apa yang ditemai `colors.toml`

File utama yang harus Anda ubah adalah `colors.toml`. File itu menentukan set warna yang digunakan untuk membuat konfigurasi untuk:

- Seluruh shell Omarchy (bar atas, menu, notifikasi, OSD, dan layar kunci) dan Hyprland
- Terminal (Foot/Alacritty/Ghostty/Kitty) dan btop
- Chrome dan browser Chromium lainnya
- Neovim, Helix, VSCode, dan Obsidian
- Aplikasi Qt, ikon aplikasi, metode input, dan pemilih berbagi layar
- Lampu latar keyboard
- Beberapa alat AI (Claude, Pi, Hermes, T3 Code, Herdr)

### Mode terang

Jika Anda membuat tema mode terang, atur `mode = "light"` di bagian atas `colors.toml` Anda. Maka tema itu akan otomatis dipasangkan dengan mode terang untuk semua aplikasi. (Menaruh file kosong bernama `light.mode` di root tema Anda juga bisa.)

### Layar boot dan login

Layar yang meminta kata sandi drive saat boot, dan layar login, menggambar logo Omarchy dalam warna `accent` tema Anda di atas `background`-nya, dengan kolom kata sandi dalam `foreground`-nya dan `red` untuk kata sandi yang salah. Tidak ada tambahan yang perlu disertakan untuk keduanya, tetapi sebuah tema bisa menyertakannya: `splash/unlock.png` menggantikan posisi logo, dan `splash/shutdown.png` menggantikan ikon layar shutdown. Gambarlah keduanya sebagai pixel art hingga 320 kali 200 piksel dan 16 warna. Yang lebih besar akan diperkecil ke ukuran itu. `unlock.png` atau `preview-unlock.png` di samping `colors.toml` tidak digunakan. Di Mac Apple Silicon, layar kata sandi drive tetap memakai tampilan default Omarchy apa pun temanya.

### Suara startup

Sebuah tema bisa menyambut Anda dengan suara saat Anda login. Tambahkan `startup.mp3`, `startup.ogg`, atau `startup.wav` berdurasi kira-kira dua detik ke root tema Anda; apa pun yang melebihi dua setengah detik akan dipotong. Suara startup mati sampai Anda menyalakannya di _Tampilan > Suara > Startup_, yang juga memutar suara tema saat ini agar Anda bisa mendengarnya. Untuk mendengarnya lagi, jalankan `omarchy theme startup sound play`.

### Ikon, kursor, screensaver, dan font

Sebuah tema bisa melampaui warna dan membawa miliknya sendiri untuk masing-masing hal itu. Semuanya tampil selama tema Anda aktif, dan apa yang sebelumnya dipilih sendiri oleh pengguna akan kembali bersama tema berikutnya:

- `icons/` berisi ikon aplikasi, ditata seperti [satu set ikon](39-themes.md).
- `cursors/` berisi kursor mouse, ditata seperti satu set kursor.
- `screensaver/` berisi `screensaver.mp4` yang berputar berulang, atau shader `screensaver.frag` untuk digambar oleh kartu grafis.
- `fonts/` berisi font untuk bar, menu, dan notifikasi. `family`, nama font, dan `file`, filenya di dalam folder, memilih satu font: di bawah `[font]` dalam `shell.toml` untuk tema dengan `colors.toml`, atau di bawah `[shell.font]` untuk tema dengan `theme.toml`, yang memuat seluruh tema dan menggantikan posisi `colors.toml`. Terminal tetap memakai font yang dipilih pengguna, kecuali `theme.toml` memiliki `font` di bawah `[terminal]`.

### Menemai aplikasi yang tidak dicakup Omarchy

Jika Anda menggunakan aplikasi yang tidak ada dalam daftar di atas, Anda bisa mengajari Omarchy untuk menemainya sendiri dengan template. Taruh file di `~/.config/omarchy/themed/` yang dinamai sesuai konfigurasi yang dihasilkannya ditambah ekstensi `.tpl`, dan tulis konfigurasinya dengan `{{ background }}`, `{{ foreground }}`, `{{ accent }}`, `{{ red }}`, `{{ color0 }}` hingga `{{ color15 }}`, dan sisa palet sebagai placeholder. Setiap kali Anda berganti tema, file itu dibuat ulang dengan warna tema tersebut.

Ada `alacritty.toml.tpl.sample` yang diberi komentar lengkap di folder itu untuk disalin. File itu mencantumkan setiap variabel yang bisa Anda gunakan, ditambah pengubah `_strip` dan `_rgb` untuk aplikasi yang menginginkan warnanya tanpa `#` atau sebagai RGB desimal. Template Anda diprioritaskan di atas milik Omarchy sendiri, jadi Anda juga bisa memakai ini untuk menimpa cara aplikasi bawaan ditemai.

### Mendistribusikan tema Anda

Untuk membagikan tema Anda, taruh tema itu di server git publik, seperti GitHub. Lalu orang lain bisa memasangnya menggunakan _Tampilan > Tema > Pasang_ di menu Omarchy (`Super + Space`) dengan URL tersebut.

Beri nama repo `omarchy-[themename]-theme`, dan tema akan tampil dengan benar hanya sebagai `[themename]` di menu pemilihan tema setelah pemasangan. `[themename]` itu menjadi nama direktori tema, jadi ada aturan untuknya:

- Harus diawali dengan huruf, angka, atau garis bawah.
- Sisanya boleh berisi huruf, angka, `.`, `_`, `+`, dan `-`.
- Huruf kapital akan diubah menjadi huruf kecil untuk Anda.
- Apa pun selain itu, seperti spasi, tanda kutip, atau karakter non-Inggris, akan ditolak saat pemasangan.

Jadi `omarchy-tokyo-night-theme`, `omarchy-flexoki_light-theme`, dan `omarchy-c++-theme` semuanya bisa dipasang tanpa masalah.

Anda bisa membuat tema Anda ditambahkan ke [halaman tema ekstra](https://omarchy.org/themes/) dengan mengirim pull request ke [repo omarchy-site](https://github.com/omacom-io/omarchy-site).

### Apa yang boleh dimuat tema terpasang

Memasang tema milik orang lain seharusnya mengubah tampilan desktop Anda, bukan apa yang dijalankannya. Jadi Omarchy memperlakukan kedua jenis tema itu secara berbeda:

- **Tema yang Anda tulis sendiri** di `~/.config/omarchy/themes` boleh berisi apa pun yang Anda suka. Ini mesin Anda dan file Anda, dan Omarchy menerapkan semuanya.
- **Tema yang dipasang dari repo orang lain** dengan `omarchy theme install` mempertahankan semua hal yang berupa warna, dan membuang segelintir file yang akan menjalankan kode di mesin Anda.

Apa yang dibuang dari tema terpasang, dan alasannya:

| File | Alasan file itu dibuang |
| --- | --- |
| File `.lua` apa pun | `hyprland.lua` milik sebuah tema adalah Lua yang dijalankan compositor Anda saat login |
| Konfigurasi terminal (`alacritty.toml`, `foot.ini`, `ghostty.conf`, `kitty.conf`) | Konfigurasi terminal menamai program yang dimulai terminal Anda |
| `vscode.json` | File itu menamai ekstensi VSCode yang akan dipasang |

Kecuali tema itu memiliki `theme.toml`, semua hal lain tetap bekerja persis seperti yang ditulis penulis tema: `btop.theme`, `chromium.theme`, `helix.toml`, `shell.toml`, latar belakang, pratinjau, dan ikon, kursor, screensaver, serta font apa pun semuanya dipertahankan. Hanya yang dibuang saja yang dibuat ulang dari `colors.toml` di mesin Anda. Jadi jika Anda mendistribusikan sebuah tema, jangan bangun tema itu di sekitar file-file tersebut. Taruh tampilan yang sama di dalam `theme.toml` sebagai gantinya, dan tampilan itu akan bekerja untuk semua orang yang memasangnya.

Omarchy membedakan kedua jenis itu dari apakah tema tersebut memiliki repo git-nya sendiri di dalamnya, yang merupakan hal yang ditinggalkan `omarchy theme install` saat ia melakukan clone.

## Satu file untuk seluruh tema

`theme.toml` bisa memuat semuanya: warna, seberapa tembus pandang terminal, tata letak jendela, celah, sudut, bayangan, animasi, titlebar dan bingkai gambar, bar, menu dan panel, kursor mouse, dan logo di About. Lalu hanya gambar-gambar yang berada di sampingnya, dan file-file lama diabaikan. File itu juga bisa memuat versi terang dan gelap dari tema:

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

Beralih di antara keduanya dengan `omarchy theme mode light` dan `omarchy theme mode dark`. [Setiap pengaturan dicantumkan di sini](https://github.com/omacom/omarchy/blob/quattro/docs/theming.md#themetoml).
