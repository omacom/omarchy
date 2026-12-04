# Membuat tema kamu sendiri

Kamu bisa menambahkan tema kamu sendiri ke `~/.config/omarchy/themes`. Cukup salin salah satu tema yang sudah ada sebagai dasar (lihat di `/usr/share/omarchy/themes`), lalu ubah sesuka hati. Selama tema kamu berada di dalam folder itu, tema tersebut akan disertakan dalam menu pemilihan tema.

File utama yang harus kamu ubah adalah `colors.toml`. File itu menentukan set warna yang kemudian digunakan untuk menghasilkan konfigurasi untuk terminal (Foot/Alacritty/Ghostty/Kitty), btop, Chrome dan browser Chromium lainnya, Hyprland, Neovim, Helix, VSCode, Obsidian, aplikasi Qt, lampu latar keyboard, metode input, pemilih berbagi layar, ikon aplikasi, beberapa alat AI (Claude, Pi, Hermes, T3 Code, Herdr), dan seluruh shell Omarchy (bar atas, menu, notifikasi, OSD, dan layar kunci).

Kamu juga bisa menggunakan aplikasi Aether yang disertakan untuk membuat tema baru menggunakan antarmuka GUI yang menyenangkan untuk bermain dengan warna dan mencari latar belakang. Cukup jalankan dari grid aplikasi dengan `Super + Alt + Space`.

### Apa saja yang bisa dimuat tema yang terinstal

Tema yang kamu tulis sendiri di `~/.config/omarchy/themes` bisa berisi apa pun yang kamu suka — ini mesinmu dan filemu, dan Omarchy menerapkan semuanya.

Tema yang kamu instal dari repo orang lain dengan `omarchy theme install` mempertahankan semua yang berupa warna, dan membuang segelintir file yang akan menjalankan kode di mesinmu: file `.lua` apa pun, konfigurasi terminal (`alacritty.toml`, `foot.ini`, `ghostty.conf`, `kitty.conf`), dan `vscode.json`. `hyprland.lua` milik sebuah tema adalah Lua yang dijalankan compositor kamu saat login, konfigurasi terminal menyebutkan program yang dijalankan terminal kamu, dan `vscode.json` menyebutkan ekstensi VSCode yang akan diinstal. Menginstal tema seseorang seharusnya mengubah tampilan desktop kamu, bukan apa yang dijalankannya.

Semua hal lain tetap bekerja persis seperti yang ditulis penulis tema — `btop.theme`, `chromium.theme`, `helix.toml`, `shell.toml`, latar belakang dan pratinjau semuanya dipertahankan. Hanya yang dibuang yang dihasilkan ulang dari `colors.toml` di mesinmu.

Omarchy membedakan keduanya dari apakah tema tersebut memiliki repo git-nya sendiri di dalamnya, yang merupakan apa yang ditinggalkan `omarchy theme install` ketika melakukan clone. Jadi tema yang kamu tulis tetap milikmu, dan tema yang kamu ambil dari internet tetap hanya warna.

### Mode terang

Jika kamu membuat tema mode terang, atur `mode = "light"` di bagian atas `colors.toml` kamu. Maka tema itu akan otomatis dipasangkan dengan mode terang untuk semua aplikasi. (Cara lama dengan menaruh file kosong bernama `light.mode` di root tema kamu masih berfungsi juga.)

### Layar boot dan login

Layar yang meminta kata sandi drive saat boot, dan layar login, menggambar logo Omarchy dengan warna `accent` tema kamu pada `background`-nya, dengan bidang kata sandi dalam `foreground`-nya dan `red` untuk kata sandi yang salah. Tidak ada tambahan apa pun yang perlu disertakan untuk keduanya: Omarchy tidak lagi menggunakan `unlock.png` atau `preview-unlock.png` milik tema. Di Mac Apple Silicon, layar kata sandi drive tetap memakai tampilan default Omarchy apa pun temanya.

### Memberi tema pada aplikasi yang tidak dicakup Omarchy

Jika kamu menggunakan aplikasi yang tidak ada dalam daftar itu, kamu bisa mengajari Omarchy untuk memberi tema padanya sendiri dengan sebuah templat. Taruh sebuah file di `~/.config/omarchy/themed/` dengan nama sesuai konfigurasi yang dihasilkannya ditambah ekstensi `.tpl`, dan tulis konfigurasinya dengan `{{ background }}`, `{{ foreground }}`, `{{ accent }}`, `{{ red }}`, `{{ color0 }}` sampai `{{ color15 }}`, dan sisa palet sebagai placeholder. Setiap kali kamu berganti tema, file tersebut dihasilkan ulang dengan warna tema itu.

Ada `alacritty.toml.tpl.sample` yang diberi komentar lengkap di folder itu untuk disalin — file itu mencantumkan setiap variabel yang bisa kamu gunakan, ditambah pengubah `_strip` dan `_rgb` untuk aplikasi yang menginginkan warnanya tanpa `#` atau sebagai RGB desimal. Templat kamu diprioritaskan di atas templat Omarchy sendiri, jadi kamu juga bisa menggunakan ini untuk menimpa cara aplikasi bawaan diberi tema.

### Mendistribusikan tema kamu

Jika kamu ingin mendistribusikan tema kamu agar orang lain bisa menggunakannya, kamu perlu menaruhnya di server git publik, seperti GitHub. Kemudian orang-orang bisa menginstalnya menggunakan _Instal > Gaya > Tema_ dalam menu Omarchy menggunakan URL tersebut. Disarankan agar kamu mengikuti konvensi penamaan `omarchy-[themename]-theme`, karena tema tersebut akan tampil dengan benar hanya sebagai `[themename]` dalam menu pemilihan tema setelah instalasi.

Sisa `[themename]` itu menjadi nama direktori tema, jadi nama itu harus nama yang bisa diserahkan Omarchy dengan aman: nama itu harus diawali dengan huruf, digit, atau garis bawah, dan sisanya boleh berisi huruf, digit, `.`, `_`, `+`, dan `-`. Huruf kapital akan diubah menjadi huruf kecil untukmu, tetapi apa pun selain itu — spasi, tanda kutip, karakter non-Inggris — ditolak pada saat instalasi alih-alih diubah menjadi nama direktori. Jadi `omarchy-tokyo-night-theme`, `omarchy-flexoki_light-theme`, dan `omarchy-c++-theme` semuanya terinstal dengan baik.

Ingat bahwa setelah tema itu diinstal dari sebuah repo, file `.lua`, konfigurasi terminal, atau `vscode.json` apa pun yang disertakannya akan dibuang, jadi jangan bangun tema di sekitar hal-hal itu.

Kamu bisa menambahkan tema kamu ke [halaman tema tambahan](https://omarchy.org/themes/) dengan mengirim pull request ke [repo omarchy-site](https://github.com/omacom-io/omarchy-site).
