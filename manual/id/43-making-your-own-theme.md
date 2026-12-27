# Membuat Tema Sendiri

Tema adalah folder di `~/.config/omarchy/themes`. Jantungnya adalah satu file warna, `colors.toml`, yang diubah Omarchy menjadi konfigurasi yang cocok untuk setiap aplikasi yang diberi tema. Selama tema Anda berada di dalam folder itu, tema tersebut akan disertakan dalam menu pemilihan tema.

Ada tiga cara untuk membuatnya:

- **Dengan agent.** Pilih _Vibe Studios > Theme_ di panel agent, buka Theme Studio dari peluncur aplikasi, atau jalankan `omarchy studio theme`, dan jelaskan tampilan, suasana, atau tempat. Theme Studio menggambar tema sebagai desktop saat agent Anda mengerjakannya. Klik desktop untuk melihat menu dan panel, dan klik lagi untuk melihat wallpaper saja, ubah warna atau wallpaper apa pun sendiri, dan tekan _Apply theme_ saat Anda menyukainya. Centang _A full theme_ untuk mendapatkan tema dengan semua yang bisa dimiliki sebuah tema: terang dan gelap, sudut jendela, celah dan batas, animasi, terminal tembus pandang, menu, kursor, dan logo. _In this theme_ menunjukkan apa yang dimiliki sebuah tema dan menambahkan apa yang belum dimilikinya, jadi tema sederhana bisa berkembang nanti.
- **Secara manual.** Salin salah satu tema yang ada sebagai dasar (lihat di `/usr/share/omarchy/themes`), lalu ubah sesuka hati Anda.
- **Dengan Aether.** Aplikasi Aether yang disertakan memungkinkan Anda membuat tema baru menggunakan GUI yang menyenangkan untuk bermain dengan warna dan mencari latar belakang. Mulai dari grid aplikasi dengan `Super + Alt + Space`.

### Apa yang diberi tema oleh colors.toml

File utama yang harus Anda ubah adalah `colors.toml`. File ini menentukan set warna yang digunakan untuk menghasilkan konfigurasi untuk:

- Seluruh shell Omarchy (bar atas, menu, notifikasi, OSD, dan layar kunci) dan Hyprland
- Terminal (Foot/Alacritty/Ghostty/Kitty) dan btop
- Chrome dan browser Chromium lainnya
- Neovim, Helix, VSCode, dan Obsidian
- Aplikasi Qt, ikon aplikasi, metode input, dan pemilih berbagi layar
- Lampu latar keyboard
- Beberapa alat AI (Claude, Pi, Hermes, T3 Code, Herdr)

### Mode terang

Jika Anda membuat tema mode terang, atur `mode = "light"` di bagian atas `colors.toml` Anda. Lalu tema itu akan otomatis dipasangkan dengan mode terang untuk semua aplikasi. (Menaruh file kosong bernama `light.mode` di root tema Anda juga bisa.)

### Layar boot dan login

Layar yang meminta kata sandi drive saat boot, dan layar login, menggambar logo Omarchy dengan warna `accent` tema Anda pada `background`-nya, dengan bidang kata sandi dalam `foreground`-nya dan `red` untuk kata sandi yang salah. Tidak ada tambahan yang perlu disertakan untuk mereka, dan `unlock.png` atau `preview-unlock.png` milik tema tidak digunakan. Di Mac Apple Silicon, layar kata sandi drive tetap menggunakan tampilan default Omarchy apa pun temanya.

### Suara startup

Tema bisa menyambut Anda dengan suara saat Anda login. Tambahkan `startup.mp3`, `startup.ogg` atau `startup.wav` berdurasi sekitar dua detik ke root tema Anda; apa pun yang melewati dua setengah detik akan dipotong. Suara startup mati sampai Anda menyalakannya di _Appearance > Sounds > Startup_, yang juga memutar suara tema saat ini agar Anda bisa mendengarnya. Untuk mendengarnya lagi, jalankan `omarchy theme startup sound play`.

### Memberi tema aplikasi yang tidak dicakup Omarchy

Jika Anda menggunakan aplikasi yang tidak ada dalam daftar di atas, Anda bisa mengajari Omarchy untuk memberinya tema sendiri dengan template. Taruh file di `~/.config/omarchy/themed/` yang diberi nama sesuai konfigurasi yang dihasilkannya ditambah ekstensi `.tpl`, dan tulis konfigurasinya dengan `{{ background }}`, `{{ foreground }}`, `{{ accent }}`, `{{ red }}`, `{{ color0 }}` sampai `{{ color15 }}`, dan sisa palet sebagai placeholder. Setiap kali Anda berganti tema, file tersebut dibuat ulang dengan warna tema itu.

Ada `alacritty.toml.tpl.sample` yang diberi komentar lengkap di folder itu untuk disalin. File itu mencantumkan setiap variabel yang bisa Anda gunakan, ditambah pengubah `_strip` dan `_rgb` untuk aplikasi yang menginginkan warnanya tanpa `#` atau sebagai RGB desimal. Template Anda diprioritaskan di atas template milik Omarchy sendiri, jadi Anda juga bisa menggunakan ini untuk menimpa cara aplikasi bawaan diberi tema.

### Mendistribusikan tema Anda

Untuk membagikan tema Anda, taruh di server git publik, seperti GitHub. Lalu orang bisa menginstalnya menggunakan _Appearance > Theme > Install_ di menu Omarchy (`Super + Space`) dengan URL itu.

Beri nama repo `omarchy-[themename]-theme`, dan tema akan tampil dengan benar hanya sebagai `[themename]` di menu pemilihan tema setelah instalasi. `[themename]` itu menjadi nama direktori tema, jadi ada aturan untuknya:

- Harus diawali dengan huruf, digit, atau garis bawah.
- Sisanya boleh berisi huruf, digit, `.`, `_`, `+`, dan `-`.
- Huruf kapital akan diubah menjadi huruf kecil untuk Anda.
- Apa pun selain itu, seperti spasi, tanda kutip, atau karakter non-Inggris, akan ditolak saat instalasi.

Jadi `omarchy-tokyo-night-theme`, `omarchy-flexoki_light-theme`, dan `omarchy-c++-theme` semuanya bisa diinstal dengan baik.

Anda bisa menambahkan tema Anda ke [halaman tema ekstra](https://omarchy.org/themes/) dengan mengirim pull request ke [repo omarchy-site](https://github.com/omacom-io/omarchy-site).

### Apa yang bisa dikandung tema yang diinstal

Menginstal tema orang lain seharusnya mengubah tampilan desktop Anda, bukan apa yang dijalankannya. Jadi Omarchy memperlakukan kedua jenis tema itu secara berbeda:

- **Tema yang Anda tulis sendiri** di `~/.config/omarchy/themes` bisa berisi apa pun yang Anda suka. Ini mesin Anda dan file Anda, dan Omarchy menerapkan semuanya.
- **Tema yang diinstal dari repo orang lain** dengan `omarchy theme install` menyimpan semua yang berupa warna, dan kehilangan segelintir file yang akan menjalankan kode di mesin Anda.

Apa yang dibuang dari tema yang diinstal, dan alasannya:

| File | Alasan dibuang |
| --- | --- |
| File `.lua` apa pun | `hyprland.lua` milik tema adalah Lua yang dijalankan compositor Anda saat login |
| Konfigurasi terminal (`alacritty.toml`, `foot.ini`, `ghostty.conf`, `kitty.conf`) | Konfigurasi terminal menyebutkan program yang dijalankan terminal Anda |
| `vscode.json` | File ini menyebutkan ekstensi VSCode yang akan diinstal |

Kecuali tema memiliki `theme.toml`, semua hal lain tetap bekerja persis seperti yang ditulis penulis tema: `btop.theme`, `chromium.theme`, `helix.toml`, `shell.toml`, latar belakang dan pratinjau semuanya dipertahankan. Hanya yang dibuang yang dibuat ulang dari `colors.toml` di mesin Anda. Jadi jika Anda mendistribusikan tema, jangan bangun tema itu di sekitar file-file tersebut. Taruh tampilan yang sama di `theme.toml` sebagai gantinya, dan itu akan bekerja untuk semua orang yang menginstalnya.

Omarchy membedakan kedua jenis itu dari apakah tema memiliki repo git sendiri di dalamnya, yang merupakan yang ditinggalkan `omarchy theme install` saat melakukan clone.

## Satu file untuk seluruh tema

`theme.toml` bisa menampung semuanya: warna, seberapa tembus pandang terminal, tata letak jendela, celah, sudut, bayangan dan animasi, bar, menu dan panel, kursor mouse, dan logo di About. Lalu hanya gambar yang berada di sampingnya, dan file-file lama diabaikan. File ini juga bisa menampung versi terang dan gelap dari tema:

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
