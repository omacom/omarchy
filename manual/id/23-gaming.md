# Gaming

Omarchy bukan cuma untuk _pRoDUcTiVItY_, tapi juga untuk bersenang-senang, dan apa yang lebih menyenangkan daripada gaming? Berkat kerja luar biasa Valve pada [lapisan kompatibilitas Proton](https://en.wikipedia.org/wiki/Proton_(software)), yang membuat game Windows bisa berjalan di Linux, kini ada puluhan ribu game modern yang bisa dimainkan di sini. Oh, dan tahukah kamu bahwa [Steam Deck](https://store.steampowered.com/steamdeck/) sebenarnya menjalankan Arch!

Setiap installer gaming ada di bawah _Install > Gaming_ di menu Omarchy (`Super + Space`), dan _Remove > Gaming_ membatalkan pemasangan apa pun dari mereka. Setelah terpasang, kamu memulai masing-masing dengan mengetik namanya di sana, seperti aplikasi lain.

| Installer | Kegunaannya | Mesin |
| --- | --- | --- |
| [Steam](#steam) | Perpustakaan Steam kamu, dengan game Windows yang berjalan melalui Proton | Semua |
| [Epic Games](#epic-games) | Epic Games Launcher, termasuk Fortnite | hanya x86 |
| [Battle.net](#battlenet) | Diablo, Starcraft, World of Warcraft | hanya x86 |
| [Lutris](#lutris-windows-games) | Game Windows dari toko seperti EA dan Ubisoft Connect | hanya x86 |
| [Heroic Launcher](#heroic-launcher) | GOG, Amazon Prime Gaming, dan perpustakaan Epic kamu | hanya x86 |
| [RetroArch](#retroarch) | Emulasi sistem-sistem klasik | Semua |
| [Minecraft](#minecraft) | Minecraft | hanya x86 |
| [Xbox Cloud Gaming](#xbox-cloud-gaming) | Streaming cloud dari Microsoft | Semua |
| [NVIDIA GeForce NOW](#nvidia-geforce-now) | Streaming cloud dari NVIDIA | hanya x86 |
| [Moonlight](#moonlight-game-streaming-from-a-pc) | Streaming dari PC gaming milikmu sendiri | Semua |
| [Xbox Controllers](#xbox-controllers) | Perbaikan untuk controller nirkabel yang tidak mau pairing | Semua |

Saat sebuah game sedang fokus, kursor mouse minggir: kursor bersembunyi setelah beberapa detik diam, dan muncul kembali saat kamu menggerakkan mouse. Berguna saat kamu bermain dengan controller.

## Steam

Pasang [Steam](https://store.steampowered.com/) dengan _Install > Gaming > Steam_.

Perlu diingat Steam bisa butuh 10-20 detik untuk mulai, dan Steam tidak akan memberikan feedback visual apa pun bahwa ia sedang dimuat.

![Toko Steam berjalan di Omarchy](images/gaming-steam.webp)

## Epic Games

Pasang [Epic Games Launcher](https://launcher.epicgames.com/) dengan _Install > Gaming > Epic Games_.

### Fortnite

Fortnite berjalan di Omarchy dalam beta Linux dari Epic, di PC Intel dan AMD dengan Secure Boot yang sudah disiapkan:

1. Siapkan [Secure Boot](49-security.md#secure-boot).
2. Pasang Epic Games Launcher, masuk, dan pasang Fortnite.
3. Mulai Fortnite dan ikuti prompt Easy Anti-Cheat apa pun.

Turnamen belum tersedia di beta Linux. Lihat [FAQ beta Linux dari Epic](https://onlineservices.epicgames.com/news/eac-linux-v2-brings-fortnite-to-linux-in-beta).

## Battle.net

Pasang [Battle.net](https://eu.shop.battle.net/en-us) dengan _Install > Gaming > Battle.net_. Ini memberikanmu judul-judul seperti Diablo, Starcraft, dan World of Warcraft sebagai pemasangan mandiri yang berjalan di bawah GE-Proton (build komunitas dari Proton), jadi tidak perlu Steam, Lutris, atau Heroic.

![StarCraft berjalan melalui Battle.net](images/gaming-starcraft.webp)

## Lutris (game Windows)

Pasang [Lutris](https://lutris.net/) dengan _Install > Gaming > Lutris_. Lutris adalah cara untuk memainkan game Windows dari toko seperti EA dan Ubisoft Connect yang tidak punya installer sendiri di sini.

Pemasangannya agak janky dan terlihat seperti tidak ada yang terjadi pada beberapa saat. Bersabarlah saja, ia bekerja di latar belakang.

## Heroic Launcher

Pasang [Heroic Launcher](https://heroicgameslauncher.com/) dengan _Install > Gaming > Heroic Launcher_. Heroic adalah launcher open-source untuk game dari GOG dan Amazon Prime Gaming, dan ia juga bisa menjalankan perpustakaan Epic Games kamu.

Seperti Lutris, ia bisa terasa lambat dan janky saat memasang game. Beri ia waktu.

## RetroArch

Pasang [RetroArch](https://www.retroarch.com/) dengan _Install > Gaming > RetroArch_. Ia datang dengan set lengkap libretro cores (emulatornya sendiri), jadi semua sistem klasik tercakup.

RetroArch sudah sepenuhnya dikonfigurasi sebelumnya dengan shader CRT Royale yang indah untuk tampilan retro yang sempurna itu. Menunya adalah matahari terbenam pixel-art di atas grid neon, digambar dalam warna tema kamu saat ini, dengan box art di samping setiap game setelah kamu memindai ROM kamu. Ganti tema dan menunya mengikuti saat berikutnya kamu memulai RetroArch.

Untuk memulainya:

1. Letakkan file BIOS kamu ke `~/Games/bios` dan ROM kamu ke `~/Games/roms`.
2. Luncurkan RetroArch dengan menekan `Super + Space` dan mengetik `retro`.
3. Pindai direktori `~/Games/roms` dan kamu siap bermain.

Kamu juga bisa memberi game favorit entri tersendiri di menu Omarchy dengan _Install > Gaming > RetroArch Game Launcher_, yang membuatmu bisa memilih core dan ROM, dan langsung masuk ke game dari `Super + Space`.

![Game arcade berjalan di RetroArch dengan filter CRT](images/gaming-retroarch.webp)

## Minecraft

Pasang Minecraft dengan _Install > Gaming > Minecraft_.

Seperti Steam, ia bisa butuh waktu setelah masuk atau memulai sampai layar berikutnya muncul, dan kamu tidak akan mendapatkan feedback apa pun selama menunggu.

![Launcher Minecraft](images/gaming-minecraft.webp)

## Xbox Cloud Gaming

Pasang aplikasi web Xbox Cloud Gaming dengan _Install > Gaming > Xbox Cloud Gaming_. Ia "hanya" aplikasi web untuk layanan itu, tapi cepat dimulai dan berjalan hebat di 1080p.

Di tempat layanan ini tersedia, Fortnite streaming secara gratis dengan akun Microsoft, dan paket Game Pass dengan cloud play membuka sisa katalognya.

![Perpustakaan Xbox Cloud Gaming](images/gaming-xbox-cloud.webp)

## NVIDIA GeForce NOW

Pasang layanan cloud-gaming [NVIDIA GeForce NOW](https://www.nvidia.com/en-us/geforce-now/) dengan _Install > Gaming > NVIDIA GeForce NOW_. Cara hebat lain untuk memainkan judul-judul yang tidak tersedia secara native di Linux.

![Perpustakaan game NVIDIA GeForce NOW](images/gaming-geforce-now.webp)

## Moonlight (Streaming game dari PC)

Pasang [klien Moonlight](https://github.com/moonlight-stream/moonlight-qt) dengan _Install > Gaming > Moonlight_, dan kamu bisa streaming game dari PC Windows yang menjalankan [Sunshine](https://app.lizardbyte.dev/Sunshine/).

Jika kedua mesin terhubung dengan kabel, stream terasa lokal. Atur resolusi native, 120Hz, dan bitrate maksimum, dan kamu bisa memainkan game khusus Windows seperti Valorant atau Call of Duty dari desktop Omarchy kamu.

Kamu juga bisa mengubah mesin Omarchy menjadi host dengan menjalankan `omarchy install service sunshine`, yang memasang Sunshine dan membuka port streaming Moonlight untuk LAN dan Tailscale kamu.

## Laptop dengan dua GPU

Beberapa laptop gaming, seperti ASUS ROG Zephyrus G14, punya GPU terintegrasi yang hemat daya dan GPU dedicated untuk game. Di mesin seperti itu, menu Omarchy punya sakelar di bawah _Trigger > Hardware_ (`Super + Ctrl + H`):

- _Switch to iGPU_ hanya menggunakan GPU terintegrasi, dan membiarkan GPU dedicated mati. Yang ini untuk daya tahan baterai.
- _Switch to dGPU_ kembali ke mode hybrid, di mana GPU dedicated tersedia untuk game.

Hanya yang sedang tidak kamu pakai yang ditampilkan. Memilihnya memintamu mengonfirmasi, lalu reboot, karena perubahan hanya berlaku pada awal yang baru. Pertama kali, ia juga memasang tool `supergfxctl` yang melakukan peralihan itu.

Dari terminal, `omarchy device gpu hybrid` melakukan hal yang sama. Di mesin dengan satu GPU, entri itu tidak ada di menu sama sekali.

## Xbox Controllers

Controller Xbox langsung bekerja. Colokkan satu dengan kabel USB, atau pairing lewat Bluetooth (`Super + Ctrl + B`).

Jika controller nirkabel terus berkedip setelah pairing, jalankan _Install > Gaming > Xbox Controllers_ jika ada di sana, lalu lupakan controller itu dan pairing lagi. Perangkat Bluetooth lain mungkin perlu pairing lagi juga.

Jika kamu telah memasang kernel lain atau menahan kernel Omarchy dari update, _Install > Gaming > Xbox Controllers_ menambahkan dukungan Bluetooth yang hanya bekerja dengan [Secure Boot](49-security.md#secure-boot) mati. Untuk beralih ke driver yang ditandatangani, kembali hanya ke kernel Omarchy, biarkan ia update, lalu jalankan `omarchy install gaming xbox-controllers`.
