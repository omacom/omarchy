# Membuat Tema Anda Sendiri

Tema adalah sebuah folder di `~/.config/omarchy/themes`. Jantungnya adalah satu file warna, `colors.toml`, yang diubah Omarchy menjadi konfigurasi yang cocok untuk setiap aplikasi yang ditemainya. Selama tema Anda berada di dalam folder itu, tema tersebut akan disertakan dalam menu pemilihan tema.

Ada tiga cara untuk membuatnya:

- **Dengan agent.** Pilih _Vibe Studios > Theme_ di panel agent, buka Theme Studio dari peluncur aplikasi, atau jalankan `omarchy studio theme`, dan jelaskan sebuah tampilan, suasana, atau tempat. Theme Studio menggambar tema tersebut sebagai desktop sementara agent Anda mengerjakannya. Klik desktop untuk melihat menu dan panel, dan klik lagi untuk hanya melihat wallpaper, ubah warna atau wallpaper apa pun sendiri, dan tekan _Apply theme_ saat Anda menyukainya. Centang _A full theme_ untuk mendapatkan tema dengan semua yang bisa dimiliki sebuah tema: terang dan gelap, sudut jendela, celah dan bingkai, animasi, terminal tembus pandang, menu, kursor, dan logo. _In this theme_ menunjukkan apa yang dimiliki sebuah tema dan menambahkan apa yang belum dimilikinya, jadi tema yang sederhana bisa berkembang nanti.
- **Secara manual.** Salin salah satu tema yang sudah ada sebagai dasar (lihat di `/usr/share/omarchy/themes`), lalu ubah sesuka hati Anda.
- **Dengan Aether.** Aplikasi Aether yang disertakan memungkinkan Anda membuat tema baru menggunakan GUI yang menyenangkan untuk bermain-main dengan warna dan mencari latar belakang. Mulailah dari grid aplikasi dengan `Super + Alt + Space`.

### Apa yang ditemai oleh colors.toml

File utama yang harus Anda ubah adalah `colors.toml`. File ini mendefinisikan set warna yang digunakan untuk menghasilkan konfigurasi untuk:

- Seluruh shell Omarchy (bilah atas, menu, notifikasi, OSD, dan layar kunci) dan Hyprland
- Terminal (Foot/Alacritty/Ghostty/Kitty) dan btop
- Chrome dan browser Chromium lainnya
- Neovim, Helix, VSCode, dan Obsidian
- Aplikasi Qt, ikon aplikasi, metode input, dan pemilih berbagi layar
- Lampu latar keyboard
- Beberapa alat AI (Claude, Pi, Hermes, T3 Code, Herdr)

### Mode terang

Jika Anda membuat tema mode terang, atur `mode = "light"` di bagian atas `colors.toml` Anda. Kemudian tema itu akan secara otomatis dipasangkan dengan mode terang untuk semua aplikasi. (Menaruh file kosong bernama `light.mode` di root tema Anda juga bisa.)

### Layar boot dan login

Layar yang meminta kata sandi drive saat boot, dan layar login, menggambar logo Omarchy dalam warna `accent` tema Anda pada `background`-nya, dengan bidang kata sandi dalam `foreground`-nya dan `red` untuk kata sandi yang salah. Tidak ada hal tambahan yang perlu disertakan untuk mereka, tetapi sebuah tema bisa: `splash/unlock.png` menggantikan posisi logo, dan `splash/shutdown.png` menggantikan ikon layar shutdown. Gambar kecil hingga 320 kali 200 piksel diperlakukan sebagai pixel art dan diperbesar dalam langkah-langkah utuh; gambar yang lebih besar dirender dengan mulus pada resolusi penuh (hingga 1920 kali 1200 untuk unlock dan 960 kali 540 untuk shutdown). Untuk membuat salah satunya bergerak, tambahkan frame-frame berikutnya di sampingnya sebagai `unlock-2.png`, `unlock-3.png` dan seterusnya (atau `shutdown-2.png`), hingga 16 frame dengan ukuran yang sama: gambar unlock diputar selama drive dibuka kuncinya, dan gambar shutdown hingga mesin mati. `unlock.png` atau `preview-unlock.png` di samping `colors.toml` tidak digunakan. Di Mac Apple Silicon, layar kata sandi drive tetap menggunakan tampilan bawaan Omarchy apa pun temanya.

### Suara startup

Sebuah tema dapat menyambut Anda dengan suara saat Anda login. Tambahkan `startup.mp3`, `startup.ogg` atau `startup.wav` berdurasi sekitar dua detik ke root tema Anda; apa pun yang melewati dua setengah detik akan terpotong. Suara startup dalam keadaan mati hingga Anda mengaktifkannya di _Appearance > Sounds > Startup_, yang juga memutar suara tema saat ini agar Anda bisa mendengarnya. Untuk mendengarnya lagi, jalankan `omarchy theme startup sound play`.

### Ikon, kursor, screensaver dan font

Sebuah tema bisa melampaui warna dan membawa miliknya sendiri untuk masing-masing hal tersebut. Mereka tampil selagi tema Anda aktif, dan apa yang telah dipilih sendiri oleh orang-orang akan kembali bersama tema berikutnya:

- `icons/` menyimpan ikon aplikasi, ditata seperti [sebuah set ikon](39-themes.md). Untuk menggunakan set yang sudah dimiliki Omarchy, sebutkan namanya di `theme.toml` sebagai gantinya: `name = "Cutout"` di bawah `[icons]`. Dengan keduanya, ikon Anda menimpa set tersebut.
- `cursors/` menyimpan kursor mouse, ditata seperti sebuah set kursor.
- `screensaver/` menyimpan `screensaver.mp4` yang diputar berulang, atau shader `screensaver.frag` untuk digambar oleh kartu grafis.
- `fonts/` menyimpan font untuk bilah, menu dan notifikasi. `family`, nama font, dan `file`, file font tersebut di dalam folder, memilih satu: di bawah `[font]` dalam `shell.toml` untuk tema dengan `colors.toml`, atau di bawah `[shell.font]` untuk tema dengan `theme.toml`, yang menyimpan seluruh tema dan menggantikan posisi `colors.toml`. Terminal tetap menggunakan font yang dipilih orang-orang, kecuali sebuah `theme.toml` memiliki `font` di bawah `[terminal]`.

### Menemai aplikasi yang tidak dicakup Omarchy

Jika Anda menggunakan aplikasi yang tidak ada dalam daftar di atas, Anda bisa mengajari Omarchy untuk menemainya sendiri dengan sebuah template. Taruh sebuah file di `~/.config/omarchy/themed/` yang dinamai menurut konfigurasi yang dihasilkannya ditambah ekstensi `.tpl`, dan tulis konfigurasinya dengan `{{ background }}`, `{{ foreground }}`, `{{ accent }}`, `{{ red }}`, `{{ color0 }}` hingga `{{ color15 }}`, dan sisa paletnya sebagai placeholder. Setiap kali Anda beralih tema, file tersebut dibuat ulang dengan warna tema itu.

Ada `alacritty.toml.tpl.sample` yang sepenuhnya diberi komentar di folder itu untuk disalin. File itu mencantumkan setiap variabel yang bisa Anda gunakan, ditambah pengubah `_strip` dan `_rgb` untuk aplikasi yang menginginkan warnanya tanpa `#` atau sebagai RGB desimal. Template Anda mengambil prioritas di atas milik Omarchy sendiri, jadi Anda juga bisa menggunakan ini untuk menimpa cara aplikasi bawaan ditemai.

### Mendistribusikan tema Anda

Untuk berbagi tema Anda, taruh tema itu di server git publik, seperti GitHub. Kemudian orang-orang bisa menginstalnya menggunakan _Appearance > Theme > Install_ di menu Omarchy (`Super + Space`) dengan URL tersebut.

Beri nama repo `omarchy-[themename]-theme`, dan tema itu akan tampil dengan benar hanya sebagai `[themename]` di menu pemilihan tema setelah instalasi. `[themename]` itu menjadi nama direktori tema, jadi ada aturan untuknya:

- Harus diawali dengan huruf, digit, atau garis bawah.
- Sisanya boleh berisi huruf, digit, `.`, `_`, `+`, dan `-`.
- Huruf kapital diubah menjadi huruf kecil untuk Anda.
- Apa pun selain itu, seperti spasi, tanda kutip, atau karakter non-Inggris, ditolak saat instalasi.

Jadi `omarchy-tokyo-night-theme`, `omarchy-flexoki_light-theme`, dan `omarchy-c++-theme` semuanya terinstal dengan baik.

Anda bisa menambahkan tema Anda ke [halaman tema ekstra](https://omarchy.org/themes/) dengan mengirim pull request ke [repo omarchy-site](https://github.com/omacom-io/omarchy-site).

### Apa yang bisa dimuat oleh tema yang terinstal

Menginstal tema milik orang lain seharusnya mengubah tampilan desktop Anda, bukan apa yang dijalankannya. Jadi Omarchy memperlakukan kedua jenis tema ini secara berbeda:

- **Tema yang Anda tulis sendiri** di `~/.config/omarchy/themes` bisa berisi apa pun yang Anda suka. Ini mesin Anda dan file Anda, dan Omarchy menerapkan semuanya.
- **Tema yang diinstal dari repo orang lain** dengan `omarchy theme install` mempertahankan semua yang berupa warna, dan kehilangan segelintir file yang akan menjalankan kode di mesin Anda.

Apa yang dibuang dari tema yang terinstal, dan mengapa:

| File | Mengapa file ini dibuang |
| --- | --- |
| File `.lua` apa pun | `hyprland.lua` sebuah tema adalah Lua yang dijalankan compositor Anda saat login |
| Konfigurasi terminal (`alacritty.toml`, `foot.ini`, `ghostty.conf`, `kitty.conf`) | Konfigurasi terminal menyebutkan program yang dijalankan terminal Anda |
| `vscode.json` | File ini menyebutkan ekstensi VSCode yang akan diinstal |

Kecuali tema tersebut memiliki `theme.toml`, semua hal lain tetap berfungsi persis seperti yang ditulis penulis temanya: `btop.theme`, `chromium.theme`, `helix.toml`, `shell.toml`, latar belakang, pratinjau, dan ikon, kursor, screensaver dan font apa pun semuanya dipertahankan. Hanya yang dibuang yang dibuat ulang dari `colors.toml` di mesin Anda. Jadi jika Anda mendistribusikan sebuah tema, jangan bangun tema Anda berdasarkan file-file tersebut. Taruh tampilan yang sama di `theme.toml` sebagai gantinya, dan tampilan itu akan berfungsi untuk semua orang yang menginstalnya.

Omarchy membedakan kedua jenis ini berdasarkan apakah tema itu memiliki repo git-nya sendiri di dalamnya, yang merupakan apa yang ditinggalkan oleh `omarchy theme install` saat ia mengkloning.

## Satu file untuk seluruh tema

Sebuah `theme.toml` dapat menyimpan semuanya: warna, seberapa tembus pandang terminal, tata letak jendela, celah, sudut, bayangan, animasi, titlebar dan bingkai gambar, bilah, menu dan panel, kursor mouse, dan logo di About. File ini juga dapat mengatur bilah, dock dan ikon di desktop, dan milik Anda akan kembali saat Anda beralih ke tema lain. Kemudian hanya gambar yang berada di sampingnya, dan file-file yang lebih lama diabaikan. File ini juga bisa menyimpan versi terang dan gelap dari tema tersebut:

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
