# Membuat Tema Anda Sendiri

Sebuah tema adalah folder di `~/.config/omarchy/themes`. Jantungnya adalah satu file warna, `colors.toml`, yang diubah Omarchy menjadi konfigurasi yang cocok untuk setiap aplikasi yang diberi tema olehnya. Selama tema Anda berada di dalam folder itu, tema tersebut akan disertakan dalam menu pemilihan tema.

Ada tiga cara untuk membuatnya:

- **Dengan agen.** Pilih _Vibe Studios > Theme_ di panel agen, buka Theme Studio dari peluncur aplikasi, atau jalankan `omarchy studio theme`, dan jelaskan tampilan, suasana, atau tempat. Theme Studio menggambar tema sebagai desktop saat agen Anda mengerjakannya. Klik desktop untuk melihat menu dan panel, dan klik lagi untuk hanya melihat wallpaper, ubah sendiri warna atau wallpaper apa pun, dan tekan _Apply theme_ ketika Anda menyukainya. Centang _A full theme_ untuk mendapatkan satu tema dengan semua yang bisa dimiliki sebuah tema: terang dan gelap, sudut jendela, celah dan batas, animasi, terminal tembus pandang, menu, kursor, dan logo. _In this theme_ menunjukkan apa yang dimiliki sebuah tema dan menambahkan apa yang belum dimilikinya, jadi tema yang sederhana bisa berkembang nanti.
- **Dengan tangan.** Salin salah satu tema yang sudah ada sebagai dasar (lihat di `/usr/share/omarchy/themes`), lalu ubah sesuka hati Anda.
- **Dengan Aether.** Aplikasi Aether yang disertakan memungkinkan Anda membuat tema baru menggunakan GUI yang indah untuk bermain dengan warna dan mencari latar belakang. Luncurkan dari kisi aplikasi dengan `Super + Alt + Space`.

### Apa yang diberi tema oleh colors.toml

File utama yang harus Anda ubah adalah `colors.toml`. File ini mendefinisikan kumpulan warna yang digunakan untuk menghasilkan konfigurasi untuk:

- Seluruh shell Omarchy (bilah atas, menu, notifikasi, OSD, dan layar kunci) dan Hyprland
- Terminal (Foot/Alacritty/Ghostty/Kitty) dan btop
- Chrome dan browser Chromium lainnya
- Neovim, Helix, VSCode, dan Obsidian
- Aplikasi Qt, ikon aplikasi, metode input, dan pemilih berbagi layar
- Lampu latar keyboard
- Beberapa alat AI (Claude, Pi, Hermes, T3 Code, Herdr)

### Mode terang

Jika Anda membuat tema mode terang, atur `mode = "light"` di bagian atas `colors.toml` Anda. Kemudian tema itu akan otomatis dipasangkan dengan mode terang untuk semua aplikasi. (Menaruh file kosong bernama `light.mode` di akar tema Anda juga bisa.)

### Layar boot dan login

Layar yang meminta kata sandi drive saat boot, dan layar login, menggambar logo Omarchy dalam warna `accent` tema Anda di atas `background`-nya, dengan kolom kata sandi dalam `foreground`-nya dan `red` untuk kata sandi yang salah. Tidak ada tambahan yang perlu disertakan untuk keduanya, tetapi sebuah tema dapat menambahkannya: `splash/unlock.png` menggantikan logo, dan `splash/shutdown.png` menggantikan ikon layar shutdown. Gambar keduanya sebagai pixel art hingga 320 kali 200 piksel dan 16 warna. Yang lebih besar akan diperkecil ke ukuran itu. `unlock.png` atau `preview-unlock.png` di samping `colors.toml` tidak digunakan. Di Mac Apple Silicon, layar kata sandi drive tetap menggunakan tampilan bawaan Omarchy apa pun temanya.

### Suara startup

Sebuah tema dapat menyambut Anda dengan suara saat Anda masuk. Tambahkan `startup.mp3`, `startup.ogg`, atau `startup.wav` sekitar dua detik ke akar tema Anda; apa pun yang melewati dua setengah detik akan dipotong. Suara startup nonaktif sampai Anda mengaktifkannya di _Appearance > Sounds > Startup_, yang juga memutar suara tema saat ini agar Anda bisa mendengarnya. Untuk mendengarnya lagi, jalankan `omarchy theme startup sound play`.

### Ikon, kursor, screensaver, dan font

Sebuah tema bisa lebih dari sekadar warna dan membawa miliknya sendiri untuk masing-masing. Semuanya tampil selagi tema Anda aktif, dan apa yang sebelumnya dipilih orang sendiri akan kembali dengan tema berikutnya:

- `icons/` menyimpan ikon aplikasi, disusun seperti [satu set ikon](39-themes.md).
- `cursors/` menyimpan kursor mouse, disusun seperti satu set kursor.
- `screensaver/` menyimpan `screensaver.mp4` yang berputar terus, atau shader `screensaver.frag` untuk digambar oleh kartu grafis.
- `fonts/` menyimpan font untuk bilah, menu, dan notifikasi. `family`, nama font tersebut, dan `file`, file-nya di dalam folder, memilih satu: di bawah `[font]` dalam `shell.toml` untuk tema dengan `colors.toml`, atau di bawah `[shell.font]` untuk tema dengan `theme.toml`, yang memuat seluruh tema dan menggantikan `colors.toml`. Terminal tetap menggunakan font yang dipilih orang sendiri.

### Memberi tema pada aplikasi yang tidak dicakup Omarchy

Jika Anda menggunakan aplikasi yang tidak ada dalam daftar di atas, Anda bisa mengajarkan Omarchy untuk memberi tema pada aplikasi itu sendiri dengan sebuah templat. Taruh file di `~/.config/omarchy/themed/` yang diberi nama sesuai konfigurasi yang dihasilkannya ditambah ekstensi `.tpl`, dan tulis konfigurasinya dengan `{{ background }}`, `{{ foreground }}`, `{{ accent }}`, `{{ red }}`, `{{ color0 }}` hingga `{{ color15 }}`, dan sisa palet sebagai placeholder. Setiap kali Anda beralih tema, file tersebut dibuat ulang dengan warna tema itu.

Ada `alacritty.toml.tpl.sample` dengan komentar lengkap di folder itu untuk disalin. File itu mencantumkan setiap variabel yang bisa Anda gunakan, plus pengubah `_strip` dan `_rgb` untuk aplikasi yang ingin warnanya tanpa `#` atau sebagai RGB desimal. Templat Anda diutamakan di atas templat milik Omarchy sendiri, jadi Anda juga bisa menggunakan ini untuk mengganti cara aplikasi bawaan diberi tema.

### Mendistribusikan tema Anda

Untuk membagikan tema Anda, taruh tema itu di server git publik, seperti GitHub. Kemudian orang bisa menginstalnya menggunakan _Appearance > Theme > Install_ di menu Omarchy (`Super + Space`) dengan URL tersebut.

Beri nama repo `omarchy-[themename]-theme`, dan tema akan tampil dengan benar sebagai hanya `[themename]` di menu pemilihan tema setelah instalasi. `[themename]` itu menjadi nama direktori tema, jadi ada aturan untuknya:

- Harus diawali dengan huruf, angka, atau garis bawah.
- Selebihnya boleh berisi huruf, angka, `.`, `_`, `+`, dan `-`.
- Huruf kapital akan diubah menjadi huruf kecil untuk Anda.
- Apa pun selain itu, seperti spasi, tanda kutip, atau karakter non-Inggris, akan ditolak pada waktu instalasi.

Jadi `omarchy-tokyo-night-theme`, `omarchy-flexoki_light-theme`, dan `omarchy-c++-theme` semuanya dapat diinstal dengan baik.

Anda bisa menambahkan tema Anda ke [halaman tema ekstra](https://omarchy.org/themes/) dengan mengirim pull request ke [repo omarchy-site](https://github.com/omacom-io/omarchy-site).

### Apa yang bisa dimuat tema yang terinstal

Menginstal tema orang lain seharusnya mengubah tampilan desktop Anda, tidak pernah mengubah apa yang dijalankannya. Jadi Omarchy memperlakukan kedua jenis tema itu secara berbeda:

- **Tema yang Anda tulis sendiri** di `~/.config/omarchy/themes` bisa berisi apa pun yang Anda suka. Ini mesin Anda dan file Anda, dan Omarchy menerapkan semuanya.
- **Tema yang diinstal dari repo orang lain** dengan `omarchy theme install` mempertahankan semua yang berupa warna, dan kehilangan segelintir file yang akan menjalankan kode di mesin Anda.

Apa yang dibuang dari tema yang terinstal, dan alasannya:

| File | Mengapa file ini dibuang |
| --- | --- |
| File `.lua` apa pun | `hyprland.lua` milik tema adalah Lua yang dijalankan compositor Anda saat login |
| Konfigurasi terminal (`alacritty.toml`, `foot.ini`, `ghostty.conf`, `kitty.conf`) | Konfigurasi terminal menyebutkan program yang dijalankan terminal Anda |
| `vscode.json` | File ini menyebutkan ekstensi VSCode yang akan diinstal |

Kecuali tema tersebut memiliki `theme.toml`, semua hal lain tetap bekerja persis seperti yang ditulis penulis tema: `btop.theme`, `chromium.theme`, `helix.toml`, `shell.toml`, latar belakang, pratinjau, dan ikon, kursor, screensaver, serta font apa pun semuanya dipertahankan. Hanya yang dibuang yang dibuat ulang dari `colors.toml` di mesin Anda. Jadi jika Anda mendistribusikan tema, jangan bangun tema itu di sekitar file-file tersebut. Taruh tampilan yang sama di `theme.toml` sebagai gantinya, dan tampilan itu akan bekerja untuk semua orang yang menginstalnya.

Omarchy membedakan kedua jenis itu dari apakah tema tersebut memiliki repo git-nya sendiri di dalamnya, yang merupakan hal yang ditinggalkan `omarchy theme install` saat ia melakukan clone.

## Satu file untuk seluruh tema

`theme.toml` dapat memuat semuanya: warna, seberapa tembus pandang terminal, tata letak jendela, celah, sudut, bayangan dan animasi, bilah, menu dan panel, kursor mouse, dan logo di About. Kemudian hanya gambar yang berada di sampingnya, dan file-file lama diabaikan. File ini juga bisa memuat versi terang dan gelap dari tema:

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
