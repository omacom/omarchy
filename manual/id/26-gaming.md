# Gaming

Omarchy bukan cuma untuk _pRoDUcTiVItY_, Omarchy juga untuk bersenang-senang, dan apa yang lebih menyenangkan daripada gaming? Omarchy dilengkapi dengan seluruh rangkaian pilihan gaming — Steam dan RetroArch untuk bermain native dan retro, Epic Games Launcher, Battle.net, Lutris, dan Heroic untuk toko non-Steam, Moonlight untuk streaming PC, Xbox Cloud Gaming + NVIDIA GeForce NOW untuk cloud, plus Minecraft yang tak lekang oleh waktu.

Berkat kerja luar biasa Valve pada [lapisan kompatibilitas proton](https://en.wikipedia.org/wiki/Proton_(software)), kini ada puluhan ribu game modern yang dapat dimainkan di Linux. Oh, dan tahukah kamu bahwa [Steam Deck](https://store.steampowered.com/steamdeck/) sebenarnya menjalankan Arch!

Semua installer gaming ada di bawah _Instal > Gaming_ di menu Omarchy (`Super + Space`). Jika kamu sewaktu-waktu ingin membatalkan salah satu darinya, gunakan _Hapus > Gaming_. Epic Games, Minecraft, NVIDIA GeForce NOW, Battle.net, Lutris, dan Heroic hanya ditawarkan pada mesin x86.

Saat sebuah game sedang dalam fokus, kursor mouse akan menyingkir: kursor bersembunyi setelah beberapa detik diam, dan muncul kembali saat kamu menggerakkan mouse. Berguna saat kamu bermain dengan kontroler.

## Steam

Pasang [Steam](https://store.steampowered.com/) dengan memilih _Instal > Gaming > Steam_ dari menu Omarchy (`Super + Space`).

Setelah kamu memasangnya, kamu akan dapat meluncurkan Steam dengan `Super + Space`.

Perlu diingat bahwa Steam bisa memerlukan 10-20 detik untuk memulai, dan Steam tidak akan memberikan umpan balik visual apa pun bahwa ia sedang memuat.

 ![gaming-steam](images/gaming-steam.webp)

## Epic Games

Pasang [Epic Games Launcher](https://launcher.epicgames.com/) dengan memilih _Instal > Gaming > Epic Games_ dari menu Omarchy (`Super + Space`).

### Fortnite

Fortnite berjalan di Omarchy dalam beta Linux dari Epic, pada PC Intel dan AMD dengan Secure Boot yang telah disiapkan:

1. Siapkan [Secure Boot](48-security.md#secure-boot).
2. Pasang Epic Games Launcher, masuk, dan pasang Fortnite.
3. Mulai Fortnite dan ikuti petunjuk Easy Anti-Cheat apa pun yang muncul.

Turnamen belum tersedia dalam beta Linux. Lihat [FAQ beta Linux dari Epic](https://onlineservices.epicgames.com/news/eac-linux-v2-brings-fortnite-to-linux-in-beta).

## RetroArch

Pasang [RetroArch](https://www.retroarch.com/) dengan memilih _Instal > Gaming > RetroArch_ dari menu Omarchy (`Super + Space`). Aplikasi ini dilengkapi dengan set lengkap core libretro, jadi semua sistem klasik tercakup.

RetroArch sudah sepenuhnya dikonfigurasi sebelumnya dengan shader CRT Royale yang indah untuk tampilan retro yang sempurna itu. Menunya adalah matahari terbenam pixel-art di atas grid neon, digambar dalam warna tema kamu saat ini, dengan box art di sebelah setiap game setelah kamu memindai ROM kamu. Ganti tema dan menunya akan mengikutinya saat berikutnya kamu memulai RetroArch.

Untuk memulai:

1. Masukkan file BIOS kamu ke `~/Games/bios` dan ROM kamu ke `~/Games/roms`.
2. Luncurkan RetroArch dengan `Super + Space` dan mengetik `retro`.
3. Pindai direktori `~/Games/roms` dan kamu siap bermain.

Kamu juga dapat memberikan entri sendiri di peluncur aplikasi untuk game favorit dengan _Instal > Gaming > RetroArch Game Launcher_, yang memungkinkan kamu memilih core dan ROM, dan langsung masuk ke dalam game dari `Super + Space`.

 ![gaming-retroarch](images/gaming-retroarch.webp)

## Xbox Cloud Gaming

Pasang aplikasi web Xbox Cloud Gaming dengan memilih _Instal > Gaming > Xbox Cloud Gaming_ dari menu Omarchy (`Super + Space`). Aplikasi ini "hanya" aplikasi web untuk layanan tersebut, tetapi cepat dimulai dan berjalan sangat baik pada 1080p.

Di tempat layanan ini tersedia, Fortnite dapat di-streaming secara gratis dengan akun Microsoft, dan paket Game Pass dengan cloud play membuka seluruh katalog lainnya.

 ![gaming-xbox-cloud](images/gaming-xbox-cloud.webp)

## NVIDIA GeForce Now

Pasang layanan cloud-gaming [NVIDIA GeForce NOW](https://www.nvidia.com/en-us/geforce-now/) dengan memilih _Instal > Gaming > NVIDIA GeForce NOW_ dari menu Omarchy (`Super + Space`). Cara hebat lainnya untuk memainkan judul-judul yang tidak tersedia secara native di Linux.

 ![gaming-geforce-now](images/gaming-geforce-now.webp)

## Minecraft

Pasang Minecraft dengan memilih _Instal > Gaming > Minecraft_ dari menu Omarchy (`Super + Space`).

Seperti Steam, perlu diingat bahwa mungkin diperlukan waktu setelah masuk atau memulai hingga layar berikutnya muncul, dan kamu tidak akan mendapatkan umpan balik apa pun selama menunggu.

 ![gaming-minecraft](images/gaming-minecraft.webp)

## Kontroler Xbox

Kontroler Xbox langsung berfungsi. Colokkan salah satunya dengan kabel USB, atau pasangkan melalui Bluetooth (`Super + Ctrl + B`).

Jika kontroler nirkabel terus berkedip setelah dipasangkan, jalankan _Instal > Gaming > Xbox Controllers_ dari menu Omarchy (`Super + Space`) jika ada di sana, lalu lupakan kontroler tersebut dan pasangkan lagi. Perangkat Bluetooth lain mungkin perlu dipasangkan lagi juga.

Jika kamu telah memasang kernel lain atau menahan kernel Omarchy agar tidak diperbarui, _Instal > Gaming > Xbox Controllers_ menambahkan dukungan Bluetooth untuk digunakan dengan Secure Boot nonaktif. Untuk beralih ke driver yang ditandatangani, kembali hanya menggunakan kernel Omarchy, biarkan kernel tersebut diperbarui, lalu jalankan `omarchy install gaming xbox-controllers`.

## Alat Gaming

Pasang MangoHud, Gamescope, dan GameMode sekaligus dengan memilih _Instal > Gaming > Gaming Tools_ dari menu Omarchy (`Super + Space`). Gunakan ketiganya dari opsi peluncuran game di Steam atau peluncur lain: `MANGOHUD=1 %command%` menampilkan overlay dengan FPS dan waktu frame, `gamemoderun %command%` memberikan prioritas CPU kepada game, dan `gamescope -f -- %command%` menjalankannya di micro-compositor-nya sendiri. Keluar dan masuk kembali setelah memasang agar GameMode dapat menerapkan peningkatan prioritasnya.

## Moonlight (Streaming game dari PC)

Pasang [klien Moonlight](https://github.com/moonlight-stream/moonlight-qt) dengan memilih _Instal > Gaming > Moonlight_ dari menu Omarchy (`Super + Space`), dan kamu dapat melakukan streaming game dari PC Windows yang menjalankan [Sunshine](https://app.lizardbyte.dev/Sunshine/).

Jika kedua mesin terhubung dengan kabel, streaming akan terasa seperti lokal. Atur resolusi native, 120Hz, dan bitrate maksimum, dan kamu dapat memainkan game khusus Windows seperti Valorant atau Call of Duty dari desktop Omarchy kamu.

Kamu juga dapat mengubah mesin Omarchy menjadi host dengan menjalankan `omarchy install service sunshine`, yang memasang Sunshine dan membuka port streaming Moonlight untuk LAN dan Tailscale kamu.

## Battle.net

Pasang [Battle.net](https://eu.shop.battle.net/en-us) dengan memilih _Instal > Gaming > Battle.net_ dari menu Omarchy (`Super + Space`). Ini memberi kamu judul-judul seperti Diablo, Starcraft, dan World of Warcraft sebagai instalasi mandiri yang berjalan di bawah GE-Proton — tanpa perlu Steam, Lutris, atau Heroic.

 ![gaming-starcraft](images/gaming-starcraft.webp)

## Lutris (Game Windows)

Pasang [Lutris](https://lutris.net/) dengan memilih _Instal > Gaming > Lutris_ dari menu Omarchy (`Super + Space`). Lutris adalah cara untuk memainkan game Windows dari toko seperti EA dan Ubisoft Connect yang tidak memiliki installer-nya sendiri di atas.

Pemasangannya agak tersendat dan terkadang terlihat seperti tidak terjadi apa-apa — bersabarlah saja, prosesnya sedang bekerja di latar belakang.

## Heroic Launcher

Pasang [Heroic Launcher](https://heroicgameslauncher.com/) dengan memilih _Instal > Gaming > Heroic Launcher_ dari menu Omarchy (`Super + Space`). Heroic adalah peluncur sumber terbuka untuk game dari GOG dan Amazon Prime Gaming, dan peluncur ini juga dapat menjalankan pustaka Epic Games kamu.

Seperti Lutris, peluncur ini dapat terasa lambat dan tersendat saat memasang game. Beri waktu saja.
