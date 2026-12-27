# Membuat Tema Anda Sendiri

Tema adalah sebuah folder di `~/.config/omarchy/themes`. Jantungnya adalah satu berkas warna, `colors.toml`, yang diubah Omarchy menjadi konfigurasi yang serasi untuk setiap aplikasi yang ditemainya. Selama tema Anda berada di dalam folder itu, tema tersebut akan disertakan dalam menu pemilihan tema.

Ada tiga cara untuk membuat tema:

- **Dengan agen.** Pilih _Vibe Studios > Theme_ di panel agen, buka Theme Studio dari peluncur aplikasi, atau jalankan `omarchy studio theme`, lalu gambarkan sebuah tampilan, suasana, atau tempat. Theme Studio menggambar tema sebagai desktop selagi agen Anda mengerjakannya. Klik desktop untuk melihat wallpaper tanpa jendela, ubah warna atau wallpaper apa pun sendiri, dan tekan _Apply theme_ saat Anda menyukainya.
- **Dengan tangan.** Salin salah satu tema yang sudah ada sebagai dasar (lihat di `/usr/share/omarchy/themes`), lalu utak-atik sesuka hati Anda.
- **Dengan Aether.** Aplikasi Aether yang disertakan memungkinkan Anda membuat tema baru menggunakan GUI yang indah untuk bermain-main dengan warna dan mencari latar belakang. Jalankan dari kisi aplikasi dengan `Super + Alt + Space`.

### Yang ditemai oleh colors.toml

Berkas utama yang harus Anda utak-atik adalah `colors.toml`. Berkas ini menentukan set warna yang digunakan untuk menghasilkan konfigurasi untuk:

- Seluruh shell Omarchy (bilah atas, menu, notifikasi, OSD, dan layar kunci) dan Hyprland
- Terminal (Foot/Alacritty/Ghostty/Kitty) dan btop
- Chrome dan browser Chromium lainnya
- Neovim, Helix, VSCode, dan Obsidian
- Aplikasi Qt, ikon aplikasi, metode masukan, dan pemilih berbagi layar
- Lampu latar keyboard
- Beberapa alat AI (Claude, Pi, Hermes, T3 Code, Herdr)

### Mode terang

Jika Anda membuat tema mode terang, tetapkan `mode = "light"` di bagian atas `colors.toml` Anda. Maka tema itu akan otomatis dipasangkan dengan mode terang untuk semua aplikasi. (Menaruh berkas kosong bernama `light.mode` di akar tema Anda juga bisa.)

### Layar boot dan login

Layar yang meminta kata sandi drive saat boot, dan layar login, menggambar logo Omarchy dalam warna `accent` tema Anda di atas `background`-nya, dengan bidang kata sandi dalam `foreground`-nya dan `red` untuk kata sandi yang salah. Tidak ada tambahan apa pun yang perlu disertakan untuk keduanya, dan `unlock.png` atau `preview-unlock.png` milik sebuah tema tidak digunakan. Di Mac Apple Silicon, layar kata sandi drive tetap mempertahankan tampilan default Omarchy apa pun temanya.

### Suara startup

Sebuah tema dapat menyambut Anda dengan suara saat Anda login. Tambahkan `startup.mp3`, `startup.ogg`, atau `startup.wav` berdurasi sekitar dua detik ke akar tema Anda; apa pun yang melebihi dua setengah detik akan terpotong. Suara startup mati sampai Anda menyalakannya di _Appearance > Sounds > Startup_, yang juga memutar suara tema saat ini agar Anda bisa mendengarnya. Untuk mendengarnya lagi, jalankan `omarchy theme startup sound play`.

### Memberi tema pada aplikasi yang tidak dicakup Omarchy

Jika Anda menggunakan aplikasi yang tidak ada dalam daftar di atas, Anda bisa mengajari Omarchy untuk memberinya tema sendiri dengan templat. Taruh sebuah berkas di `~/.config/omarchy/themed/` yang diberi nama sesuai konfigurasi yang dihasilkannya ditambah ekstensi `.tpl`, dan tulis konfigurasinya dengan `{{ background }}`, `{{ foreground }}`, `{{ accent }}`, `{{ red }}`, `{{ color0 }}` hingga `{{ color15 }}`, dan sisa palet sebagai placeholder. Setiap kali Anda berganti tema, berkas itu dibuat ulang dengan warna tema tersebut.

Ada `alacritty.toml.tpl.sample` yang diberi komentar lengkap di folder itu untuk disalin. Berkas itu mencantumkan setiap variabel yang bisa Anda gunakan, ditambah pengubah `_strip` dan `_rgb` untuk aplikasi yang menginginkan warnanya tanpa `#` atau sebagai RGB desimal. Templat Anda diprioritaskan di atas templat bawaan Omarchy, jadi Anda juga bisa menggunakannya untuk menimpa cara sebuah aplikasi bawaan diberi tema.

### Mendistribusikan tema Anda

Untuk membagikan tema Anda, taruh tema itu di server git publik, seperti GitHub. Lalu orang-orang bisa memasangnya menggunakan _Appearance > Theme > Install_ di menu Omarchy (`Super + Space`) dengan URL tersebut.

Beri nama repo `omarchy-[themename]-theme`, dan tema itu akan tampil dengan benar hanya sebagai `[themename]` di menu pemilihan tema setelah pemasangan. `[themename]` itu menjadi nama direktori tema, jadi ada aturannya:

- Harus diawali dengan huruf, digit, atau garis bawah.
- Sisanya boleh berisi huruf, digit, `.`, `_`, `+`, dan `-`.
- Huruf kapital akan diubah menjadi huruf kecil untuk Anda.
- Apa pun selain itu, seperti spasi, tanda kutip, atau karakter non-Inggris, akan ditolak saat pemasangan.

Jadi `omarchy-tokyo-night-theme`, `omarchy-flexoki_light-theme`, dan `omarchy-c++-theme` semuanya bisa dipasang tanpa masalah.

Anda bisa menambahkan tema Anda ke [halaman tema tambahan](https://omarchy.org/themes/) dengan mengirim pull request ke [repo omarchy-site](https://github.com/omacom-io/omarchy-site).

### Apa saja yang boleh dimuat tema yang terpasang

Memasang tema milik orang lain seharusnya mengubah tampilan desktop Anda, bukan apa yang dijalankannya. Jadi Omarchy memperlakukan kedua jenis tema itu secara berbeda:

- **Tema yang Anda tulis sendiri** di `~/.config/omarchy/themes` boleh berisi apa pun yang Anda suka. Ini mesin Anda dan berkas Anda, dan Omarchy menerapkan semuanya.
- **Tema yang dipasang dari repo milik orang lain** dengan `omarchy theme install` mempertahankan semua yang berupa warna, dan membuang segelintir berkas yang akan menjalankan kode di mesin Anda.

Apa saja yang dibuang dari tema yang terpasang, dan alasannya:

| Berkas | Alasan dibuang |
| --- | --- |
| Berkas `.lua` apa pun | `hyprland.lua` milik sebuah tema adalah Lua yang dijalankan compositor Anda saat login |
| Konfigurasi terminal (`alacritty.toml`, `foot.ini`, `ghostty.conf`, `kitty.conf`) | Konfigurasi terminal menyebutkan program yang dijalankan terminal Anda |
| `vscode.json` | Berkas ini menyebutkan ekstensi VSCode yang akan dipasang |

Kecuali tema itu memiliki `theme.toml`, semua hal lain tetap bekerja persis seperti yang ditulis penulis tema: `btop.theme`, `chromium.theme`, `helix.toml`, `shell.toml`, latar belakang, dan pratinjau semuanya dipertahankan. Hanya yang dibuang saja yang dibuat ulang dari `colors.toml` di mesin Anda. Jadi jika Anda mendistribusikan sebuah tema, jangan bangun tema itu di sekitar berkas-berkas tersebut. Taruh tampilan yang sama di `theme.toml` sebagai gantinya, dan tampilan itu akan bekerja untuk semua orang yang memasangnya.

Omarchy membedakan kedua jenis itu berdasarkan apakah tema tersebut memiliki repo git-nya sendiri di dalamnya, yang merupakan hal yang ditinggalkan `omarchy theme install` saat melakukan clone.

## Satu berkas untuk seluruh tema

Sebuah `theme.toml` bisa memuat semuanya: warna, seberapa tembus pandang terminal, tata letak jendela, celah, sudut, bayangan dan animasi, bilah, menu dan panel, kursor mouse, dan logo di About. Lalu hanya gambar-gambar yang berada di sampingnya, dan berkas-berkas lama diabaikan. Berkas ini juga bisa memuat versi terang dan gelap dari tema:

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
