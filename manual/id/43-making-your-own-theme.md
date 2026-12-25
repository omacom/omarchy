# Membuat Tema Anda Sendiri

Tema adalah folder di `~/.config/omarchy/themes`. Jantungnya adalah satu file warna, `colors.toml`, yang diubah Omarchy menjadi konfigurasi yang cocok untuk setiap aplikasi yang diberi tema olehnya. Selama tema Anda berada di dalam folder itu, tema tersebut akan disertakan dalam menu pemilihan tema.

Ada tiga cara untuk membuatnya:

- **Dengan agen.** Pilih _Make something cool > Theme_ di panel agen, buka Theme Studio dari peluncur aplikasi, atau jalankan `omarchy studio theme`, dan jelaskan tampilan, suasana, atau tempat. Theme Studio menggambar tema itu sebagai desktop sementara agen Anda mengerjakannya. Klik desktop untuk melihat wallpaper tanpa jendela, ubah warna atau wallpaper apa pun sendiri, dan tekan _Apply theme_ saat Anda menyukainya.
- **Dengan tangan.** Salin salah satu tema yang ada sebagai dasar (lihat di `/usr/share/omarchy/themes`), lalu ubah sesuka hati Anda.
- **Dengan Aether.** Aplikasi Aether yang disertakan memungkinkan Anda membuat tema baru menggunakan GUI yang menyenangkan untuk bermain dengan warna dan mencari latar belakang. Mulai dari kisi aplikasi dengan `Super + Alt + Space`.

### Apa saja yang diatur temanya oleh colors.toml

File utama yang harus Anda ubah adalah `colors.toml`. File ini menentukan rangkaian warna yang digunakan untuk menghasilkan konfigurasi bagi:

- Seluruh shell Omarchy (bilah atas, menu, notifikasi, OSD, dan layar kunci) dan Hyprland
- Terminal (Foot/Alacritty/Ghostty/Kitty) dan btop
- Chrome dan browser Chromium lainnya
- Neovim, Helix, VSCode, dan Obsidian
- Aplikasi Qt, ikon aplikasi, metode input, dan pemilih berbagi layar
- Lampu latar keyboard
- Beberapa alat AI (Claude, Pi, Hermes, T3 Code, Herdr)

### Mode terang

Jika Anda membuat tema mode terang, tetapkan `mode = "light"` di bagian atas `colors.toml` Anda. Kemudian tema itu akan otomatis dipasangkan dengan mode terang untuk semua aplikasi. (Menaruh file kosong bernama `light.mode` di akar tema Anda juga bisa.)

### Layar boot dan login

Layar yang meminta kata sandi drive saat boot, dan layar login, menggambar logo Omarchy dalam warna `accent` tema Anda pada `background`-nya, dengan kolom kata sandi dalam warna `foreground`-nya dan `red` untuk kata sandi yang salah. Tidak ada hal tambahan yang perlu disertakan untuk keduanya, dan file `unlock.png` atau `preview-unlock.png` milik tema tidak digunakan. Di Mac Apple Silicon, layar kata sandi drive tetap menggunakan tampilan default Omarchy apa pun temanya.

### Memberi tema aplikasi yang tidak dicakup Omarchy

Jika Anda menggunakan aplikasi yang tidak ada dalam daftar di atas, Anda dapat mengajari Omarchy untuk memberi tema aplikasi itu sendiri dengan templat. Taruh file di `~/.config/omarchy/themed/` dengan nama sesuai konfigurasi yang dihasilkannya ditambah ekstensi `.tpl`, dan tulis konfigurasinya dengan `{{ background }}`, `{{ foreground }}`, `{{ accent }}`, `{{ red }}`, `{{ color0 }}` sampai `{{ color15 }}`, dan seluruh palet lainnya sebagai placeholder. Setiap kali Anda berganti tema, file itu dibuat ulang dengan warna tema tersebut.

Ada `alacritty.toml.tpl.sample` dengan komentar lengkap di folder itu untuk disalin. File itu mencantumkan setiap variabel yang dapat Anda gunakan, ditambah pengubah `_strip` dan `_rgb` untuk aplikasi yang menginginkan warnanya tanpa `#` atau sebagai RGB desimal. Templat Anda lebih diutamakan daripada templat milik Omarchy sendiri, jadi Anda juga dapat menggunakan ini untuk menimpa cara aplikasi bawaan diberi tema.

### Mendistribusikan tema Anda

Untuk membagikan tema Anda, taruh tema itu di server git publik, seperti GitHub. Kemudian orang-orang dapat menginstalnya menggunakan _Appearance > Theme > Install_ di menu Omarchy (`Super + Space`) dengan URL tersebut.

Namai repo itu `omarchy-[themename]-theme`, dan tema itu akan ditampilkan dengan benar hanya sebagai `[themename]` di menu pemilihan tema setelah instalasi. `[themename]` itu menjadi nama direktori tema, jadi ada aturan untuknya:

- Harus diawali dengan huruf, digit, atau garis bawah.
- Sisanya dapat berisi huruf, digit, `.`, `_`, `+`, dan `-`.
- Huruf kapital akan diubah menjadi huruf kecil untuk Anda.
- Apa pun selain itu, seperti spasi, tanda kutip, atau karakter non-Inggris, akan ditolak pada saat instalasi.

Jadi `omarchy-tokyo-night-theme`, `omarchy-flexoki_light-theme`, dan `omarchy-c++-theme` semuanya terinstal dengan baik.

Anda dapat menambahkan tema Anda ke [halaman tema tambahan](https://omarchy.org/themes/) dengan mengirimkan pull request ke [repo omarchy-site](https://github.com/omacom-io/omarchy-site).

### Apa saja yang boleh dimuat tema terinstal

Menginstal tema milik orang lain seharusnya mengubah tampilan desktop Anda, bukan apa yang dijalankannya. Jadi Omarchy memperlakukan kedua jenis tema itu secara berbeda:

- **Tema yang Anda tulis sendiri** di `~/.config/omarchy/themes` dapat berisi apa pun yang Anda suka. Ini mesin Anda dan file Anda, dan Omarchy menerapkan semuanya.
- **Tema yang diinstal dari repo orang lain** dengan `omarchy theme install` tetap mempertahankan semua yang bersifat warna, dan membuang segelintir file yang akan menjalankan kode di mesin Anda.

Apa saja yang dibuang dari tema terinstal, dan mengapa:

| File | Mengapa file ini dibuang |
| --- | --- |
| File `.lua` apa pun | `hyprland.lua` milik tema adalah Lua yang dijalankan compositor Anda saat login |
| Konfigurasi terminal (`alacritty.toml`, `foot.ini`, `ghostty.conf`, `kitty.conf`) | Konfigurasi terminal menyebutkan nama program yang dijalankan terminal Anda |
| `vscode.json` | File ini menyebutkan nama ekstensi VSCode yang akan diinstal |

Semua hal lainnya tetap bekerja persis seperti yang ditulis penulis tema: `btop.theme`, `chromium.theme`, `helix.toml`, `shell.toml`, latar belakang dan pratinjau semuanya dipertahankan. Hanya yang dibuang saja yang dibuat ulang dari `colors.toml` di mesin Anda. Jadi jika Anda mendistribusikan tema, jangan bangun tema itu di sekitar file-file tersebut.

Omarchy membedakan kedua jenis itu dari ada tidaknya repo git milik tema itu sendiri di dalamnya, yang merupakan hal yang ditinggalkan `omarchy theme install` saat ia melakukan clone.
