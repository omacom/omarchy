# Gaming

Omarchy bukan cuma untuk _pRoDUcTiVItY_, tapi juga untuk bersenang-senang, dan apa yang lebih menyenangkan daripada gaming? Omarchy dilengkapi satu paket lengkap pilihan gaming — Steam dan RetroArch untuk permainan native dan retro, Epic Games Launcher, Battle.net, Lutris, dan Heroic untuk store non-Steam, Moonlight untuk streaming PC, Xbox Cloud Gaming + NVIDIA GeForce NOW untuk cloud, plus Minecraft yang tak lekang oleh waktu.

Berkat kerja luar biasa Valve pada [layer kompatibilitas Proton](https://en.wikipedia.org/wiki/Proton_(software)), sekarang ada puluhan ribu game modern yang bisa dimainkan di Linux. Oh, dan tahukah kamu bahwa [Steam Deck](https://store.steampowered.com/steamdeck/) sebenarnya menjalankan Arch!

Semua installer gaming ada di bawah _Install > Gaming_ di menu Omarchy (`Super + Space`). Jika suatu saat kamu ingin membatalkan salah satunya, gunakan _Remove > Gaming_. Epic Games, Minecraft, NVIDIA GeForce NOW, Battle.net, Lutris, dan Heroic hanya ditawarkan di mesin x86.

Saat sebuah game sedang fokus, kursor mouse akan menyingkir: kursor bersembunyi setelah beberapa detik diam, dan kembali muncul saat kamu menggerakkan mouse. Praktis saat kamu bermain dengan controller.

## Steam

Instal [Steam](https://store.steampowered.com/) dengan memilih _Install > Gaming > Steam_ dari menu Omarchy (`Super + Space`).

Setelah terinstal, kamu bisa meluncurkan Steam dengan `Super + Space`.

Perlu dicatat, Steam bisa membutuhkan 10-20 detik untuk mulai, dan tidak akan memberikan umpan balik visual apa pun bahwa ia sedang memuat.

 ![gaming-steam](images/gaming-steam.webp)

## Epic Games

Instal [Epic Games Launcher](https://launcher.epicgames.com/) dengan memilih _Install > Gaming > Epic Games_ dari menu Omarchy (`Super + Space`). Ini adalah launcher Linux native milik Epic sendiri, masih dalam preview, dan ia menyiapkan Proton sendiri saat pertama kali sebuah game Windows membutuhkannya. Game yang mengandalkan anti-cheat, seperti Fortnite, belum berjalan di Linux.

## RetroArch

Instal [RetroArch](https://www.retroarch.com/) dengan memilih _Install > Gaming > RetroArch_ dari menu Omarchy (`Super + Space`). Ia dilengkapi set lengkap libretro cores, jadi semua sistem klasik tercakup.

RetroArch sudah dikonfigurasi penuh dengan shader CRT Royale yang indah untuk tampilan retro yang sempurna. Menunya adalah matahari terbenam pixel-art di atas grid neon, digambar dalam warna tema kamu saat ini, dengan box art di samping setiap game setelah kamu memindai ROM kamu. Ganti tema dan menunya akan mengikuti saat berikutnya kamu memulai RetroArch.

Untuk memulai:

1. Taruh file BIOS kamu ke `~/Games/bios` dan ROM kamu ke `~/Games/roms`.
2. Luncurkan RetroArch dengan `Super + Space` dan mengetik `retro`.
3. Pindai direktori `~/Games/roms` dan kamu siap bermain.

Kamu juga bisa memberi game favoritmu entri tersendiri di app launcher dengan _Install > Gaming > RetroArch Game Launcher_, yang memungkinkanmu memilih core dan ROM, dan langsung masuk ke game dari `Super + Space`.

 ![gaming-retroarch](images/gaming-retroarch.webp)

## Xbox Cloud Gaming

Instal web app Xbox Cloud Gaming dengan memilih _Install > Gaming > Xbox Cloud Gaming_ dari menu Omarchy (`Super + Space`). Ini "hanya" web app untuk layanan tersebut, tapi cepat dimulai dan berjalan sangat baik di 1080p.

Jika kamu sudah punya Xbox Game Pass, ini cara yang solid untuk memainkan Fortnite dan judul lain yang tidak bisa kamu jalankan secara native di Linux.

 ![gaming-xbox-cloud](images/gaming-xbox-cloud.webp)

## NVIDIA GeForce Now

Instal layanan cloud-gaming [NVIDIA GeForce NOW](https://www.nvidia.com/en-us/geforce-now/) dengan memilih _Install > Gaming > NVIDIA GeForce NOW_ dari menu Omarchy (`Super + Space`). Cara hebat lain untuk memainkan judul yang tidak tersedia secara native di Linux.

 ![gaming-geforce-now](images/gaming-geforce-now.webp)

## Minecraft

Instal Minecraft dengan memilih _Install > Gaming > Minecraft_ dari menu Omarchy (`Super + Space`).

Seperti Steam, perlu dicatat bahwa perlu waktu cukup lama setelah masuk atau memulai sebelum layar berikutnya muncul, dan kamu tidak akan mendapat umpan balik apa pun selama menunggu.

 ![gaming-minecraft](images/gaming-minecraft.webp)

## Controller Xbox

Instal dukungan untuk controller Bluetooth Xbox dengan memilih _Install > Gaming > Xbox Controllers_ dari menu Omarchy (`Super + Space`). Pasangkan controller melalui Bluetooth (`Super + Ctrl + B`) dan controller akan berfungsi di semua game kamu. Kamu tidak memerlukan ini jika kamu hanya menghubungkan controller dengan kabel USB-C.

## Moonlight (Streaming game dari PC)

Instal [klien Moonlight](https://github.com/moonlight-stream/moonlight-qt) dengan memilih _Install > Gaming > Moonlight_ dari menu Omarchy (`Super + Space`), dan kamu bisa melakukan streaming game dari PC Windows yang menjalankan [Sunshine](https://app.lizardbyte.dev/Sunshine/).

Jika mesin Omarchy kamu dan PC gaming jarak jauh sama-sama terhubung dengan kabel, pengalamannya tidak bisa dibedakan dari bermain secara lokal. Naikkan resolusi hingga native, atur refresh ke 120Hz, dan maksimalkan bitrate — ini cara terbaik untuk memainkan shooter kompetitif seperti Fortnite di Linux.

Kamu juga bisa mengubah mesin Omarchy menjadi host dengan menjalankan `omarchy install service sunshine`, yang menginstal Sunshine dan membuka port streaming Moonlight untuk LAN dan Tailscale kamu.

## Battle.net

Instal [Battle.net](https://eu.shop.battle.net/en-us) dengan memilih _Install > Gaming > Battle.net_ dari menu Omarchy (`Super + Space`). Ini memberimu judul seperti Diablo, Starcraft, dan World of Warcraft sebagai instalasi mandiri yang berjalan di bawah GE-Proton — tidak perlu Steam, Lutris, atau Heroic.

 ![gaming-starcraft](images/gaming-starcraft.webp)

## Lutris (Game Windows)

Instal [Lutris](https://lutris.net/) dengan memilih _Install > Gaming > Lutris_ dari menu Omarchy (`Super + Space`). Lutris adalah cara untuk memainkan game Windows dari store seperti EA dan Ubisoft Connect yang tidak punya installer sendiri di atas.

Proses instalasinya agak janky dan kadang terlihat seperti tidak terjadi apa-apa — sabar saja, prosesnya berjalan di latar belakang.

## Heroic Launcher

Instal [Heroic Launcher](https://heroicgameslauncher.com/) dengan memilih _Install > Gaming > Heroic Launcher_ dari menu Omarchy (`Super + Space`). Heroic adalah launcher open-source untuk game dari GOG dan Amazon Prime Gaming, dan ia juga bisa menjalankan library Epic Games kamu.

Seperti Lutris, ia bisa terasa lambat dan janky saat menginstal game. Beri waktu.
