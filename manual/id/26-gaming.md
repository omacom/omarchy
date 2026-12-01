# Gaming

Omarchy bukan cuma untuk _pRoDUkTiViTaS_, tapi juga untuk bersenang-senang, dan apa yang lebih menyenangkan daripada gaming? Omarchy hadir dengan rangkaian lengkap pilihan gaming — Steam dan RetroArch untuk bermain secara native dan retro, Epic Games Launcher, Battle.net, Lutris, dan Heroic untuk toko non-Steam, Moonlight untuk streaming PC, Xbox Cloud Gaming + NVIDIA GeForce NOW untuk cloud, plus Minecraft yang selalu abadi.

Berkat kerja luar biasa Valve pada [lapisan kompatibilitas proton](https://en.wikipedia.org/wiki/Proton_(software)), kini ada puluhan ribu game modern yang bisa dimainkan di Linux. Oh, dan tahukah kamu bahwa [Steam Deck](https://store.steampowered.com/steamdeck/) sebenarnya menjalankan Arch!

Semua installer gaming ada di bawah _Pasang > Gaming_ di menu Omarchy (`Super + Space`). Jika kamu ingin membatalkan salah satunya, gunakan _Hapus > Gaming_. Epic Games, Minecraft, NVIDIA GeForce NOW, Battle.net, Lutris, dan Heroic hanya ditawarkan pada mesin x86.

## Steam

Pasang [Steam](https://store.steampowered.com/) dengan memilih _Pasang > Gaming > Steam_ dari menu Omarchy (`Super + Space`).

Setelah kamu memasangnya, kamu bisa meluncurkan Steam dengan `Super + Space`.

Perlu diingat bahwa Steam bisa butuh 10-20 detik untuk mulai, dan tidak akan memberikan umpan balik visual apa pun bahwa ia sedang dimuat.

 ![gaming-steam](images/gaming-steam.webp)

## Epic Games

Pasang [Epic Games Launcher](https://launcher.epicgames.com/) dengan memilih _Pasang > Gaming > Epic Games_ dari menu Omarchy (`Super + Space`). Ini adalah launcher Linux native milik Epic sendiri, masih dalam pratinjau, dan ia menyiapkan Proton dengan sendirinya saat pertama kali game Windows membutuhkannya. Game yang mengandalkan anti-cheat, seperti Fortnite, belum berjalan di Linux.

## RetroArch

Pasang [RetroArch](https://www.retroarch.com/) dengan memilih _Pasang > Gaming > RetroArch_ dari menu Omarchy (`Super + Space`). Ia hadir dengan set lengkap core libretro, jadi semua sistem klasik tercakup.

RetroArch sudah sepenuhnya diprakonfigurasi dengan shader CRT Royale yang indah untuk tampilan retro yang sempurna itu.

Untuk memulai:

1. Letakkan file BIOS kamu ke `~/Games/bios` dan ROM kamu ke `~/Games/roms`.
2. Luncurkan RetroArch dengan `Super + Space` dan mengetik `retro`.
3. Pindai direktori `~/Games/roms` dan kamu siap bermain.

Kamu juga bisa memberikan entri sendiri di peluncur aplikasi untuk game favorit dengan _Pasang > Gaming > RetroArch Game Launcher_, yang memungkinkanmu memilih core dan ROM, dan langsung masuk ke game dari `Super + Space`.

 ![gaming-retroarch](images/gaming-retroarch.webp)

## Xbox Cloud Gaming

Pasang aplikasi web Xbox Cloud Gaming dengan memilih _Pasang > Gaming > Xbox Cloud Gaming_ dari menu Omarchy (`Super + Space`). Ini "hanya" aplikasi web untuk layanan tersebut, tapi cepat dimulai dan berjalan hebat pada 1080p.

Jika kamu sudah punya Xbox Game Pass, ini cara yang solid untuk memainkan Fortnite dan judul lain yang tidak bisa kamu jalankan secara native di Linux.

 ![gaming-xbox-cloud](images/gaming-xbox-cloud.webp)

## NVIDIA GeForce Now

Pasang layanan cloud-gaming [NVIDIA GeForce NOW](https://www.nvidia.com/en-us/geforce-now/) dengan memilih _Pasang > Gaming > NVIDIA GeForce NOW_ dari menu Omarchy (`Super + Space`). Cara hebat lainnya untuk memainkan judul yang tidak tersedia secara native di Linux.

 ![gaming-geforce-now](images/gaming-geforce-now.webp)

## Minecraft

Pasang Minecraft dengan memilih _Pasang > Gaming > Minecraft_ dari menu Omarchy (`Super + Space`).

Seperti Steam, perlu diingat bahwa bisa butuh waktu setelah masuk atau memulai hingga layar berikutnya muncul, dan kamu tidak akan mendapatkan umpan balik apa pun selama menunggu.

 ![gaming-minecraft](images/gaming-minecraft.webp)

## Kontroler Xbox

Pasang dukungan untuk kontroler Bluetooth Xbox dengan memilih _Pasang > Gaming > Xbox Controllers_ dari menu Omarchy (`Super + Space`). Pasangkan kontroler via Bluetooth (`Super + Ctrl + B`) dan kontroler itu akan bekerja di semua game kamu. Kamu tidak memerlukan ini jika kamu hanya menghubungkan kontroler dengan kabel USB-C.

## Moonlight (Streaming game dari PC)

Pasang [klien Moonlight](https://github.com/moonlight-stream/moonlight-qt) dengan memilih _Pasang > Gaming > Moonlight_ dari menu Omarchy (`Super + Space`), dan kamu bisa streaming game dari PC Windows yang menjalankan [Sunshine](https://app.lizardbyte.dev/Sunshine/).

Jika mesin Omarchy kamu dan PC gaming jarak jauh sama-sama terhubung dengan kabel, pengalamannya tidak bisa dibedakan dari bermain secara lokal. Naikkan resolusi ke native, atur refresh ke 120Hz, dan maksimalkan bitrate — ini cara terbaik untuk memainkan shooter kompetitif seperti Fortnite di Linux.

Kamu juga bisa mengubah mesin Omarchy menjadi host dengan menjalankan `omarchy install service sunshine`, yang memasang Sunshine dan membuka port streaming Moonlight untuk LAN dan Tailscale kamu.

## Battle.net

Pasang [Battle.net](https://eu.shop.battle.net/en-us) dengan memilih _Pasang > Gaming > Battle.net_ dari menu Omarchy (`Super + Space`). Ini memberimu judul seperti Diablo, Starcraft, dan World of Warcraft sebagai instalasi mandiri yang berjalan di bawah GE-Proton — tanpa perlu Steam, Lutris, atau Heroic.

 ![gaming-starcraft](images/gaming-starcraft.webp)

## Lutris (Game Windows)

Pasang [Lutris](https://lutris.net/) dengan memilih _Pasang > Gaming > Lutris_ dari menu Omarchy (`Super + Space`). Lutris adalah cara untuk memainkan game Windows dari toko seperti EA dan Ubisoft Connect yang tidak punya installer sendiri di atas.

Pemasangannya agak tersendat dan terlihat seperti tidak terjadi apa-apa pada beberapa saat — bersabarlah, ia bekerja di latar belakang.

## Heroic Launcher

Pasang [Heroic Launcher](https://heroicgameslauncher.com/) dengan memilih _Pasang > Gaming > Heroic Launcher_ dari menu Omarchy (`Super + Space`). Heroic adalah launcher open-source untuk game dari GOG dan Amazon Prime Gaming, dan ia juga bisa menjalankan pustaka Epic Games kamu.

Seperti Lutris, ia bisa terasa lambat dan tersendat saat memasang game. Beri ia waktu.
