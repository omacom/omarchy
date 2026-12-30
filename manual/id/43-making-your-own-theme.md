# Membuat Tema Sendiri

Sebuah tema adalah sebuah folder di `~/.config/omarchy/themes`. Jantungnya adalah satu berkas warna, `colors.toml`, yang diubah Omarchy menjadi konfigurasi yang cocok untuk setiap aplikasi yang diberi tema olehnya. Selama tema Anda berada di dalam folder itu, tema tersebut akan disertakan dalam menu pemilihan tema.

Ada tiga cara untuk membuatnya:

- **Dengan agen.** Pilih _Vibe Studios > Theme_ di panel agen, buka Theme Studio dari peluncur aplikasi, atau jalankan `omarchy studio theme`, lalu jelaskan tampilan, suasana, atau tempat. Theme Studio menggambar tema tersebut sebagai desktop selagi agen Anda mengerjakannya. Klik desktop untuk melihat menu dan panel, dan klik lagi untuk hanya melihat wallpaper, ubah sendiri warna atau wallpaper apa pun, lalu tekan _Apply theme_ saat Anda menyukainya. Centang _A full theme_ untuk mendapatkan tema dengan semua yang bisa dimiliki sebuah tema: terang dan gelap, sudut jendela, celah dan batas, animasi, terminal tembus pandang, menu, kursor, dan logo. _In this theme_ menunjukkan apa yang dimiliki sebuah tema dan menambahkan apa yang belum dimilikinya, sehingga tema yang sederhana bisa berkembang nanti.
- **Secara manual.** Salin salah satu tema yang sudah ada sebagai dasar (lihat di `/usr/share/omarchy/themes`), lalu ubah sesuka hati Anda.
- **Dengan Aether.** Aplikasi Aether yang disertakan memungkinkan Anda membuat tema baru menggunakan GUI yang indah untuk bermain-main dengan warna dan mencari latar belakang. Jalankan dari kisi aplikasi dengan `Super + Alt + Space`.

### Apa saja yang diatur temanya oleh colors.toml

Berkas utama yang harus Anda ubah adalah `colors.toml`. Berkas ini menentukan set warna yang digunakan untuk menghasilkan konfigurasi untuk:

- Seluruh shell Omarchy (bilah atas, menu, notifikasi, OSD, dan layar kunci) dan Hyprland
- Terminal (Foot/Alacritty/Ghostty/Kitty) dan btop
- Chrome dan peramban Chromium lainnya
- Neovim, Helix, VSCode, dan Obsidian
- Aplikasi Qt, ikon aplikasi, metode masukan, dan pemilih berbagi layar
- Lampu latar kibor
- Beberapa alat AI (Claude, Pi, Hermes, T3 Code, Herdr)

### Mode terang

Jika Anda membuat tema mode terang, atur `mode = "light"` di bagian atas `colors.toml` Anda. Maka tema itu akan otomatis dipasangkan dengan mode terang untuk semua aplikasi. (Menaruh berkas kosong bernama `light.mode` di akar tema Anda juga bisa.)

### Layar boot dan login

Layar yang meminta kata sandi drive saat boot, dan layar login, menggambar logo Omarchy dengan warna `accent` tema Anda pada `background`-nya, dengan bidang kata sandi dalam warna `foreground`-nya dan `red` untuk kata sandi yang salah. Tidak ada hal ekstra yang perlu dikirim untuk keduanya, tetapi sebuah tema bisa: `splash/unlock.png` menggantikan logo, dan `splash/shutdown.png` menggantikan ikon layar shutdown. Gambar kecil hingga 320 kali 200 piksel diperlakukan sebagai pixel art dan diperbesar dalam langkah bulat; gambar yang lebih besar ditampilkan dengan mulus pada resolusi penuh (hingga 1920 kali 1200 untuk unlock dan 960 kali 540 untuk shutdown). Agar gambar itu bergerak, tambahkan frame berikutnya di sampingnya sebagai `unlock-2.png`, `unlock-3.png`, dan seterusnya (atau `shutdown-2.png`), hingga 16 dengan ukuran yang sama: gambar unlock diputar selagi drive dibuka kuncinya, dan gambar shutdown diputar hingga mesin mati. `unlock.png` atau `preview-unlock.png` di samping `colors.toml` tidak digunakan. Di Mac Apple Silicon, layar kata sandi drive tetap menggunakan tampilan bawaan Omarchy apa pun temanya.

### Suara startup

Sebuah tema dapat menyapa Anda dengan suara saat Anda login. Tambahkan `startup.mp3`, `startup.ogg`, atau `startup.wav` sekitar dua detik ke akar tema Anda; apa pun yang melebihi dua setengah detik akan dipotong. Suara startup mati sampai Anda menyalakannya di _Appearance > Sounds > Startup_, yang juga memutar suara tema saat ini agar Anda bisa mendengarnya. Untuk mendengarnya lagi, jalankan `omarchy theme startup sound play`.

### Ikon, kursor, screensaver, dan font

Sebuah tema dapat melampaui warna dan membawa miliknya sendiri untuk masing-masing. Semuanya tampil saat tema Anda aktif, dan apa yang telah dipilih orang sendiri akan kembali bersama tema berikutnya:

- `icons/` menampung ikon aplikasi, ditata seperti [satu set ikon](39-themes.md).
- `cursors/` menampung kursor mouse, ditata seperti satu set kursor.
- `screensaver/` menampung `screensaver.mp4` yang berputar berulang, atau shader `screensaver.frag` untuk digambar oleh kartu grafis.
- `fonts/` menampung font untuk bilah, menu, dan notifikasi. `family`, nama font, dan `file`, berkasnya di dalam folder, memilih satu: di bawah `[font]` dalam `shell.toml` untuk tema dengan `colors.toml`, atau di bawah `[shell.font]` untuk tema dengan `theme.toml`, yang menampung seluruh tema dan menggantikan `colors.toml`. Terminal tetap menggunakan font yang dipilih orang, kecuali `theme.toml` memiliki `font` di bawah `[terminal]`.

### Memberi tema pada aplikasi yang tidak dicakup Omarchy

Jika Anda menggunakan aplikasi yang tidak ada dalam daftar di atas, Anda bisa mengajari Omarchy untuk memberi tema pada aplikasi itu sendiri dengan sebuah templat. Taruh berkas di `~/.config/omarchy/themed/` dengan nama sesuai konfigurasi yang dihasilkannya ditambah ekstensi `.tpl`, dan tulis konfigurasinya dengan `{{ background }}`, `{{ foreground }}`, `{{ accent }}`, `{{ red }}`, `{{ color0 }}` hingga `{{ color15 }}`, dan sisa palet sebagai placeholder. Setiap kali Anda berganti tema, berkas itu dibuat ulang dengan warna tema tersebut.

Ada `alacritty.toml.tpl.sample` yang sepenuhnya diberi komentar di folder itu untuk disalin. Berkas itu mencantumkan setiap variabel yang bisa Anda gunakan, ditambah pengubah `_strip` dan `_rgb` untuk aplikasi yang menginginkan warnanya tanpa `#` atau sebagai RGB desimal. Templat Anda diutamakan di atas templat milik Omarchy sendiri, jadi Anda juga bisa menggunakan ini untuk menimpa cara aplikasi bawaan diberi tema.

### Mendistribusikan tema Anda

Untuk membagikan tema Anda, taruh di server git publik, seperti GitHub. Lalu orang dapat memasangnya menggunakan _Appearance > Theme > Install_ di menu Omarchy (`Super + Space`) dengan URL itu.

Beri nama repo `omarchy-[themename]-theme`, dan tema akan tampil dengan benar hanya sebagai `[themename]` di menu pemilihan tema setelah dipasang. `[themename]` itu menjadi nama direktori tema, jadi ada aturan untuknya:

- Harus diawali dengan huruf, digit, atau garis bawah.
- Sisanya boleh berisi huruf, digit, `.`, `_`, `+`, dan `-`.
- Huruf kapital akan diubah menjadi huruf kecil untuk Anda.
- Apa pun lainnya, seperti spasi, tanda kutip, atau karakter non-Inggris, ditolak saat pemasangan.

Jadi `omarchy-tokyo-night-theme`, `omarchy-flexoki_light-theme`, dan `omarchy-c++-theme` semuanya bisa dipasang dengan baik.

Anda bisa menambahkan tema Anda ke [halaman tema ekstra](https://omarchy.org/themes/) dengan mengirim pull request ke [repo omarchy-site](https://github.com/omacom-io/omarchy-site).

### Apa saja yang bisa dimuat tema yang dipasang

Memasang tema seseorang seharusnya mengubah tampilan desktop Anda, bukan apa yang dijalankannya. Jadi Omarchy memperlakukan kedua jenis tema itu secara berbeda:

- **Tema yang Anda tulis sendiri** di `~/.config/omarchy/themes` bisa berisi apa pun yang Anda suka. Ini mesin Anda dan berkas Anda, dan Omarchy menerapkan semuanya.
- **Tema yang dipasang dari repo orang lain** dengan `omarchy theme install` tetap mempertahankan semua yang berupa warna, dan kehilangan segelintir berkas yang akan menjalankan kode di mesin Anda.

Apa yang dibuang dari tema yang dipasang, dan alasannya:

| Berkas | Alasan berkas ini dibuang |
| --- | --- |
| Berkas `.lua` apa pun | `hyprland.lua` dari sebuah tema adalah Lua yang dijalankan kompositor Anda saat login |
| Konfigurasi terminal (`alacritty.toml`, `foot.ini`, `ghostty.conf`, `kitty.conf`) | Konfigurasi terminal menyebutkan program yang dijalankan terminal Anda |
| `vscode.json` | Berkas ini menyebutkan ekstensi VSCode yang akan dipasang |

Kecuali tema memiliki `theme.toml`, semua hal lain tetap berfungsi persis seperti yang ditulis penulis tema: `btop.theme`, `chromium.theme`, `helix.toml`, `shell.toml`, latar belakang, pratinjau, dan ikon, kursor, screensaver, serta font apa pun semuanya tetap dipertahankan. Hanya yang dibuang yang dibuat ulang dari `colors.toml` di mesin Anda. Jadi jika Anda mendistribusikan tema, jangan membangunnya di sekitar berkas-berkas itu. Taruh tampilan yang sama dalam `theme.toml` sebagai gantinya, dan itu akan berfungsi untuk semua orang yang memasangnya.

Omarchy membedakan kedua jenis itu dari ada atau tidaknya repo git milik tema itu sendiri di dalamnya, yang merupakan yang ditinggalkan `omarchy theme install` saat melakukan clone.

## Satu berkas untuk seluruh tema

`theme.toml` bisa menampung semuanya: warna, seberapa tembus pandang terminal, tata letak jendela, celah, sudut, bayangan, animasi, titlebar dan bingkai gambar, bilah, menu dan panel, kursor mouse, dan logo di About. Berkas ini juga bisa mengatur bilah, dock, dan ikon di desktop, dan milik Anda akan kembali saat Anda beralih ke tema lain. Maka hanya gambar yang berada di sampingnya, dan berkas-berkas lama diabaikan. Berkas ini juga bisa menampung versi terang dan gelap dari tema:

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
