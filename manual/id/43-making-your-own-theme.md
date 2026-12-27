# Membuat Tema Anda Sendiri

Tema adalah folder di `~/.config/omarchy/themes`. Jantungnya adalah satu file berisi warna, `colors.toml`, yang diubah Omarchy menjadi konfigurasi yang cocok untuk setiap aplikasi yang ditemainya. Selama tema Anda berada di dalam folder itu, tema tersebut akan disertakan dalam menu pemilihan tema.

Ada tiga cara untuk membuatnya:

- **Dengan agen.** Pilih _Vibe Studios > Theme_ di panel agen, buka Theme Studio dari peluncur aplikasi, atau jalankan `omarchy studio theme`, lalu jelaskan tampilan, suasana, atau tempat. Theme Studio menggambar tema itu sebagai desktop sementara agen Anda mengerjakannya. Klik desktop untuk melihat wallpaper tanpa jendela, ubah sendiri warna atau wallpaper apa pun, dan tekan _Apply theme_ jika Anda menyukainya.
- **Secara manual.** Salin salah satu tema yang sudah ada sebagai dasar (lihat di `/usr/share/omarchy/themes`), lalu ubah sesuka hati Anda.
- **Dengan Aether.** Aplikasi Aether yang disertakan memungkinkan Anda membuat tema baru menggunakan GUI yang indah untuk bermain-main dengan warna dan mencari latar belakang. Mulai dari grid aplikasi dengan `Super + Alt + Space`.

### Apa yang ditemai colors.toml

File utama yang harus Anda ubah adalah `colors.toml`. File ini menentukan rangkaian warna yang digunakan untuk membuat konfigurasi untuk:

- Seluruh shell Omarchy (bilah atas, menu, notifikasi, OSD, dan layar kunci) dan Hyprland
- Terminal (Foot/Alacritty/Ghostty/Kitty) dan btop
- Chrome dan browser Chromium lainnya
- Neovim, Helix, VSCode, dan Obsidian
- Aplikasi Qt, ikon aplikasi, metode input, dan pemilih berbagi layar
- Lampu latar keyboard
- Beberapa alat AI (Claude, Pi, Hermes, T3 Code, Herdr)

### Mode terang

Jika Anda membuat tema mode terang, atur `mode = "light"` di bagian atas `colors.toml` Anda. Maka tema itu akan otomatis dipasangkan dengan mode terang untuk semua aplikasi. (Meletakkan file kosong bernama `light.mode` di root tema Anda juga bisa.)

### Layar boot dan login

Layar yang meminta kata sandi drive saat boot, dan layar login, menggambar logo Omarchy dalam warna `accent` tema Anda di atas `background`-nya, dengan bidang kata sandi dalam `foreground`-nya dan `red` untuk kata sandi yang salah. Tidak ada yang perlu disertakan tambahan untuk keduanya, dan `unlock.png` atau `preview-unlock.png` milik tema tidak digunakan. Di Mac Apple Silicon, layar kata sandi drive tetap mempertahankan tampilan default Omarchy apa pun temanya.

### Memberi tema pada aplikasi yang tidak dicakup Omarchy

Jika Anda menggunakan aplikasi yang tidak ada dalam daftar di atas, Anda bisa mengajari Omarchy untuk memberi tema pada aplikasi itu sendiri dengan template. Letakkan file di `~/.config/omarchy/themed/` yang dinamai sesuai konfigurasi yang dihasilkannya ditambah ekstensi `.tpl`, lalu tulis konfigurasinya dengan `{{ background }}`, `{{ foreground }}`, `{{ accent }}`, `{{ red }}`, `{{ color0 }}` hingga `{{ color15 }}`, dan sisa paletnya sebagai placeholder. Setiap kali Anda berganti tema, file itu dibuat ulang dengan warna tema tersebut.

Ada `alacritty.toml.tpl.sample` yang diberi komentar lengkap di folder itu untuk disalin. File itu mencantumkan setiap variabel yang bisa Anda gunakan, ditambah pengubah `_strip` dan `_rgb` untuk aplikasi yang menginginkan warnanya tanpa `#` atau sebagai RGB desimal. Template Anda lebih diprioritaskan daripada milik Omarchy sendiri, jadi Anda juga bisa menggunakan cara ini untuk menimpa cara aplikasi bawaan diberi tema.

### Mendistribusikan tema Anda

Untuk membagikan tema Anda, letakkan di server git publik, seperti GitHub. Lalu orang bisa menginstalnya menggunakan _Appearance > Theme > Install_ di menu Omarchy (`Super + Space`) dengan URL tersebut.

Namai repo itu `omarchy-[themename]-theme`, dan tema tersebut akan tampil dengan benar hanya sebagai `[themename]` di menu pemilihan tema setelah instalasi. `[themename]` itu menjadi nama direktori tema, jadi ada aturannya:

- Harus diawali dengan huruf, digit, atau garis bawah.
- Sisanya boleh berisi huruf, digit, `.`, `_`, `+`, dan `-`.
- Huruf kapital akan diubah menjadi huruf kecil untuk Anda.
- Apa pun selain itu, seperti spasi, tanda kutip, atau karakter non-Inggris, akan ditolak saat instalasi.

Jadi `omarchy-tokyo-night-theme`, `omarchy-flexoki_light-theme`, dan `omarchy-c++-theme` semuanya bisa diinstal dengan baik.

Anda bisa menambahkan tema Anda ke [halaman tema tambahan](https://omarchy.org/themes/) dengan mengirim pull request ke [repo omarchy-site](https://github.com/omacom-io/omarchy-site).

### Apa yang boleh dimuat tema yang terinstal

Menginstal tema milik orang lain seharusnya mengubah tampilan desktop Anda, bukan apa yang dijalankannya. Jadi Omarchy memperlakukan kedua jenis tema itu secara berbeda:

- **Tema yang Anda tulis sendiri** di `~/.config/omarchy/themes` boleh berisi apa pun yang Anda suka. Ini mesin Anda dan file Anda, dan Omarchy menerapkan semuanya.
- **Tema yang diinstal dari repo orang lain** dengan `omarchy theme install` mempertahankan semua yang bersifat warna, dan membuang segelintir file yang akan menjalankan kode di mesin Anda.

Apa yang dibuang dari tema yang terinstal, dan alasannya:

| File | Alasan file itu dibuang |
| --- | --- |
| File `.lua` apa pun | `hyprland.lua` milik tema adalah Lua yang dijalankan compositor Anda saat login |
| Konfigurasi terminal (`alacritty.toml`, `foot.ini`, `ghostty.conf`, `kitty.conf`) | Konfigurasi terminal menyebutkan program yang dijalankan terminal Anda |
| `vscode.json` | File ini menyebutkan ekstensi VSCode yang harus diinstal |

Kecuali tema itu memiliki `theme.toml`, semua hal lain tetap berfungsi persis seperti yang ditulis penulis tema: `btop.theme`, `chromium.theme`, `helix.toml`, `shell.toml`, latar belakang, dan pratinjau semuanya dipertahankan. Hanya yang dibuang yang dibuat ulang dari `colors.toml` di mesin Anda. Jadi jika Anda mendistribusikan tema, jangan membangunnya berdasarkan file-file tersebut. Letakkan tampilan yang sama di `theme.toml` saja, dan tampilan itu akan berfungsi untuk semua orang yang menginstalnya.

Omarchy membedakan kedua jenis itu berdasarkan apakah tema tersebut memiliki repo git-nya sendiri di dalamnya, yang merupakan sisa yang ditinggalkan `omarchy theme install` saat melakukan clone.

## Satu file untuk seluruh tema

Satu `theme.toml` bisa memuat semuanya: warna, seberapa transparan terminal, tata letak jendela, celah, sudut, bayangan dan animasi, bilah, menu dan panel, kursor mouse, dan logo di About. Lalu hanya gambar yang berada di sampingnya, dan file-file lama diabaikan. File itu juga bisa memuat versi terang dan gelap dari tema:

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
