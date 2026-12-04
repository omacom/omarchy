# Gaming

Omarchy bukan hanya untuk _pRoDUcTiVItY_, ini juga untuk bersenang-senang, dan apa yang lebih menyenangkan daripada gaming? Omarchy hadir dengan rangkaian lengkap pilihan gaming — Steam dan RetroArch untuk bermain native dan retro, Epic Games Launcher, Battle.net, Lutris, dan Heroic untuk toko non-Steam, Moonlight untuk streaming PC, Xbox Cloud Gaming + NVIDIA GeForce NOW untuk cloud, plus Minecraft yang tak lekang oleh waktu.

Berkat kerja luar biasa Valve pada [lapisan kompatibilitas proton](https://en.wikipedia.org/wiki/Proton_(software)), sekarang ada puluhan ribu game modern yang bisa dimainkan di Linux. Oh, dan tahukah kamu bahwa [Steam Deck](https://store.steampowered.com/steamdeck/) sebenarnya menjalankan Arch!

Semua installer gaming ada di bawah _Install > Gaming_ di menu Omarchy (`Super + Space`). Jika kamu ingin membatalkan salah satunya, gunakan _Remove > Gaming_. Epic Games, Minecraft, NVIDIA GeForce NOW, Battle.net, Lutris, dan Heroic hanya ditawarkan pada mesin x86.

Saat sebuah game sedang fokus, kursor mouse akan menyingkir: kursor bersembunyi setelah beberapa detik diam, dan muncul kembali saat kamu menggerakkan mouse. Praktis saat kamu bermain dengan controller.

## Steam

Instal [Steam](https://store.steampowered.com/) dengan memilih _Install > Gaming > Steam_ dari menu Omarchy (`Super + Space`).

Setelah menginstalnya, kamu akan bisa meluncurkan Steam dengan `Super + Space`.

Perlu dicatat bahwa Steam bisa butuh 10-20 detik untuk memulai, dan tidak akan memberikan umpan balik visual apa pun bahwa ia sedang dimuat.

 ![gaming-steam](images/gaming-steam.webp)

## Epic Games

Instal [Epic Games Launcher](https://launcher.epicgames.com/) dengan memilih _Install > Gaming > Epic Games_ dari menu Omarchy (`Super + Space`).

### Fortnite

Fortnite berjalan di Omarchy dalam beta Linux dari Epic, pada PC Intel dan AMD dengan Secure Boot yang sudah disiapkan:

1. Siapkan [Secure Boot](48-security.md#secure-boot).
2. Instal Epic Games Launcher, masuk, dan instal Fortnite.
3. Mulai Fortnite dan ikuti setiap petunjuk Easy Anti-Cheat.

Turnamen belum tersedia di beta Linux. Lihat [FAQ beta Linux Epic](https://onlineservices.epicgames.com/news/eac-linux-v2-brings-fortnite-to-linux-in-beta).

## RetroArch

Instal [RetroArch](https://www.retroarch.com/) dengan memilih _Install > Gaming > RetroArch_ dari menu Omarchy (`Super + Space`). Ini dilengkapi dengan set lengkap core libretro, jadi semua sistem klasik tercakup.

RetroArch sudah sepenuhnya dikonfigurasi sebelumnya dengan shader CRT Royale yang indah untuk tampilan retro yang sempurna itu. Menunya berupa matahari terbenam pixel-art di atas grid neon, digambar dalam warna tema kamu saat ini, dengan box art di samping setiap game setelah kamu memindai ROM kamu. Ganti tema dan menunya akan mengikuti saat berikutnya kamu memulai RetroArch.

Untuk memulainya:

1. Letakkan file BIOS kamu ke `~/Games/bios` dan ROM kamu ke `~/Games/roms`.
2. Luncurkan RetroArch dengan `Super + Space` dan mengetik `retro`.
3. Pindai direktori `~/Games/roms` dan kamu siap bermain.

Kamu juga bisa memberikan entri sendiri di app launcher untuk game favorit dengan _Install > Gaming > RetroArch Game Launcher_, yang memungkinkan kamu memilih core dan ROM, dan langsung masuk ke game dari `Super + Space`.

 ![gaming-retroarch](images/gaming-retroarch.webp)

## Xbox Cloud Gaming

Instal aplikasi web Xbox Cloud Gaming dengan memilih _Install > Gaming > Xbox Cloud Gaming_ dari menu Omarchy (`Super + Space`). Ini "hanya" aplikasi web untuk layanan tersebut, tetapi cepat dimulai dan berjalan sangat baik pada 1080p.

Di tempat layanan ini tersedia, Fortnite bisa dimainkan via streaming secara gratis dengan akun Microsoft, dan paket Game Pass dengan cloud play membuka seluruh katalog lainnya.

 ![gaming-xbox-cloud](images/gaming-xbox-cloud.webp)

## NVIDIA GeForce Now

Instal layanan cloud-gaming [NVIDIA GeForce NOW](https://www.nvidia.com/en-us/geforce-now/) dengan memilih _Install > Gaming > NVIDIA GeForce NOW_ dari menu Omarchy (`Super + Space`). Cara hebat lainnya untuk memainkan judul yang tidak tersedia secara native di Linux.

 ![gaming-geforce-now](images/gaming-geforce-now.webp)

## Minecraft

Instal Minecraft dengan memilih _Install > Gaming > Minecraft_ dari menu Omarchy (`Super + Space`).

Seperti Steam, perlu dicatat bahwa bisa butuh waktu setelah masuk atau memulai sebelum layar berikutnya muncul, dan kamu tidak akan mendapatkan umpan balik apa pun selama menunggu.

 ![gaming-minecraft](images/gaming-minecraft.webp)

## Pengontrol Xbox

Pengontrol Xbox langsung berfungsi. Colokkan satu dengan kabel USB, atau pasangkan melalui Bluetooth (`Super + Ctrl + B`).

Jika pengontrol nirkabel terus berkedip setelah dipasangkan, jalankan _Install > Gaming > Xbox Controllers_ dari menu Omarchy (`Super + Space`) jika ada di sana, lalu lupakan pengontrol tersebut dan pasangkan lagi. Perangkat Bluetooth lain mungkin perlu dipasangkan lagi juga.

Jika kamu telah menginstal kernel lain atau menahan kernel Omarchy dari pembaruan, _Install > Gaming > Xbox Controllers_ menambahkan dukungan Bluetooth untuk digunakan dengan Secure Boot mati. Untuk beralih ke driver yang ditandatangani, kembali hanya ke kernel Omarchy, biarkan kernel diperbarui, lalu jalankan `omarchy install gaming xbox-controllers`.

## Moonlight (Streaming game dari PC)

Instal [klien Moonlight](https://github.com/moonlight-stream/moonlight-qt) dengan memilih _Install > Gaming > Moonlight_ dari menu Omarchy (`Super + Space`), dan kamu bisa melakukan streaming game dari PC Windows yang menjalankan [Sunshine](https://app.lizardbyte.dev/Sunshine/).

Jika kedua mesin terhubung dengan kabel, streaming terasa seperti lokal. Atur resolusi native, 120Hz, dan bitrate maksimum, dan kamu bisa memainkan game khusus Windows seperti Valorant atau Call of Duty dari desktop Omarchy kamu.

Kamu juga bisa mengubah mesin Omarchy menjadi host dengan menjalankan `omarchy install service sunshine`, yang menginstal Sunshine dan membuka port streaming Moonlight untuk LAN dan Tailscale kamu.

## Battle.net

Instal [Battle.net](https://eu.shop.battle.net/en-us) dengan memilih _Install > Gaming > Battle.net_ dari menu Omarchy (`Super + Space`). Ini memberi kamu judul-judul seperti Diablo, Starcraft, dan World of Warcraft sebagai instalasi mandiri yang berjalan di bawah GE-Proton — tidak perlu Steam, Lutris, atau Heroic.

 ![gaming-starcraft](images/gaming-starcraft.webp)

## Lutris (Game Windows)

Instal [Lutris](https://lutris.net/) dengan memilih _Install > Gaming > Lutris_ dari menu Omarchy (`Super + Space`). Lutris adalah cara untuk memainkan game Windows dari toko seperti EA dan Ubisoft Connect yang tidak memiliki installer sendiri di atas.

Instalasi agak tidak mulus dan terkadang terlihat seperti tidak ada yang terjadi — bersabarlah saja, ini bekerja di latar belakang.

## Heroic Launcher

Instal [Heroic Launcher](https://heroicgameslauncher.com/) dengan memilih _Install > Gaming > Heroic Launcher_ dari menu Omarchy (`Super + Space`). Heroic adalah launcher sumber terbuka untuk game dari GOG dan Amazon Prime Gaming, dan juga bisa menjalankan pustaka Epic Games kamu.

Seperti Lutris, ini bisa terasa lambat dan tidak mulus saat menginstal game. Beri waktu.
