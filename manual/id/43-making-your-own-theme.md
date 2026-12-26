# Membuat Tema Sendiri

Tema adalah sebuah folder di `~/.config/omarchy/themes`. Jantungnya adalah satu file warna, `colors.toml`, yang diubah Omarchy menjadi config yang serasi untuk setiap aplikasi yang ia temai. Selama tema Anda berada di dalam folder itu, tema tersebut disertakan dalam menu pemilihan tema.

Ada tiga cara untuk membuatnya:

- **Dengan agent.** Pilih _Vibe Studios > Theme_ di panel agent, buka Theme Studio dari peluncur aplikasi, atau jalankan `omarchy studio theme`, lalu gambarkan sebuah tampilan, suasana, atau tempat. Theme Studio menggambar tema itu sebagai desktop sementara agent Anda mengerjakannya. Klik desktop untuk melihat wallpaper tanpa jendela, ubah sendiri warna atau wallpaper apa pun, dan tekan _Apply theme_ saat Anda menyukainya.
- **Dengan tangan.** Salin salah satu tema yang sudah ada sebagai dasar (lihat di `/usr/share/omarchy/themes`), lalu ubah sepuas hati Anda.
- **Dengan Aether.** Aplikasi Aether yang disertakan memungkinkan Anda membuat tema baru menggunakan GUI yang menyenangkan untuk bermain-main dengan warna dan mencari latar belakang. Jalankan dari grid aplikasi dengan `Super + Alt + Space`.

### Apa saja yang ditemai colors.toml

File utama yang harus Anda ubah adalah `colors.toml`. File ini mendefinisikan kumpulan warna yang digunakan untuk menghasilkan konfigurasi bagi:

- Seluruh shell Omarchy (bar atas, menu, notifikasi, OSD, dan layar kunci) dan Hyprland
- Terminal (Foot/Alacritty/Ghostty/Kitty) dan btop
- Chrome dan browser Chromium lainnya
- Neovim, Helix, VSCode, dan Obsidian
- Aplikasi Qt, ikon aplikasi, metode input, dan pemilih berbagi layar
- Lampu latar keyboard
- Beberapa tool AI (Claude, Pi, Hermes, T3 Code, Herdr)

### Mode terang

Jika Anda membuat tema mode terang, atur `mode = "light"` di bagian atas `colors.toml` Anda. Lalu tema itu akan otomatis dipasangkan dengan mode terang untuk semua aplikasi. (Menaruh file kosong bernama `light.mode` di root tema Anda juga bisa.)

### Layar boot dan login

Layar yang meminta kata sandi drive saat boot, dan layar login, menggambar logo Omarchy dalam warna `accent` tema Anda di atas `background`-nya, dengan kolom kata sandi dalam `foreground`-nya dan `red` untuk kata sandi yang salah. Tidak ada hal tambahan yang perlu disertakan untuk keduanya, dan `unlock.png` atau `preview-unlock.png` sebuah tema tidak digunakan. Di Mac Apple Silicon, layar kata sandi drive tetap memakai tampilan default Omarchy apa pun temanya.

### Menemai aplikasi yang tidak dicakup Omarchy

Jika Anda menggunakan aplikasi yang tidak ada dalam daftar di atas, Anda bisa mengajari Omarchy untuk menemainya sendiri dengan sebuah template. Taruh sebuah file di `~/.config/omarchy/themed/` yang dinamai menurut config yang dihasilkannya ditambah ekstensi `.tpl`, dan tulis config itu dengan `{{ background }}`, `{{ foreground }}`, `{{ accent }}`, `{{ red }}`, `{{ color0 }}` sampai `{{ color15 }}`, dan sisa paletnya sebagai placeholder. Setiap kali Anda berganti tema, file itu dihasilkan ulang dengan warna tema tersebut.

Ada `alacritty.toml.tpl.sample` yang diberi komentar lengkap di folder itu untuk disalin. File itu mencantumkan setiap variabel yang bisa Anda gunakan, ditambah pengubah `_strip` dan `_rgb` untuk aplikasi yang menginginkan warnanya tanpa `#` atau sebagai RGB desimal. Template Anda diprioritaskan di atas milik Omarchy sendiri, jadi Anda juga bisa menggunakannya untuk menimpa cara sebuah aplikasi bawaan ditemai.

### Mendistribusikan tema Anda

Untuk membagikan tema Anda, taruh tema itu di server git publik, seperti GitHub. Lalu orang lain bisa menginstalnya menggunakan _Appearance > Theme > Install_ di menu Omarchy (`Super + Space`) dengan URL tersebut.

Beri nama repo `omarchy-[themename]-theme`, dan tema itu akan tampil dengan benar sebagai `[themename]` saja di menu pemilihan tema setelah instalasi. `[themename]` itu menjadi nama direktori tema, jadi ada aturan untuknya:

- Harus diawali dengan huruf, digit, atau garis bawah.
- Sisanya boleh berisi huruf, digit, `.`, `_`, `+`, dan `-`.
- Huruf kapital diubah menjadi huruf kecil untuk Anda.
- Apa pun selain itu, seperti spasi, tanda kutip, atau karakter non-Inggris, ditolak saat instalasi.

Jadi `omarchy-tokyo-night-theme`, `omarchy-flexoki_light-theme`, dan `omarchy-c++-theme` semuanya terinstal dengan baik.

Anda bisa meminta tema Anda ditambahkan ke [halaman tema ekstra](https://omarchy.org/themes/) dengan mengirim pull request ke [repo omarchy-site](https://github.com/omacom-io/omarchy-site).

### Apa saja yang bisa dimuat tema terinstal

Menginstal tema orang lain seharusnya mengubah tampilan desktop Anda, bukan apa yang dijalankannya. Jadi Omarchy memperlakukan kedua jenis tema itu secara berbeda:

- **Tema yang Anda tulis sendiri** di `~/.config/omarchy/themes` bisa berisi apa pun yang Anda suka. Ini mesin Anda dan file Anda, dan Omarchy menerapkan semuanya.
- **Tema yang diinstal dari repo orang lain** dengan `omarchy theme install` mempertahankan semua yang berupa warna, dan kehilangan segelintir file yang akan menjalankan kode di mesin Anda.

Apa yang dihapus dari tema terinstal, dan alasannya:

| File | Alasan file itu dihapus |
| --- | --- |
| File `.lua` apa pun | `hyprland.lua` sebuah tema adalah Lua yang dijalankan compositor Anda saat login |
| Config terminal (`alacritty.toml`, `foot.ini`, `ghostty.conf`, `kitty.conf`) | Config terminal menyebutkan program yang dijalankan terminal Anda |
| `vscode.json` | File ini menyebutkan ekstensi VSCode yang akan diinstal |

Semua hal lainnya tetap bekerja persis seperti yang ditulis penulis tema: `btop.theme`, `chromium.theme`, `helix.toml`, `shell.toml`, latar belakang dan pratinjaunya semuanya dipertahankan. Hanya yang dihapus saja yang dihasilkan ulang dari `colors.toml` di mesin Anda. Jadi jika Anda mendistribusikan tema, jangan bangun tema itu di sekitar file-file tersebut.

Omarchy membedakan kedua jenis itu dari apakah tema tersebut memiliki repo git sendiri di dalamnya, yang merupakan hal yang ditinggalkan `omarchy theme install` saat ia melakukan clone.
