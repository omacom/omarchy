# Gaming

Omarchy bukan hanya untuk _pRoDUcTiVItY_, tapi juga untuk bersenang-senang, dan apa yang lebih menyenangkan daripada gaming? Berkat kerja luar biasa Valve pada [lapisan kompatibilitas Proton](https://en.wikipedia.org/wiki/Proton_(software)), yang memungkinkan game Windows berjalan di Linux, sekarang ada puluhan ribu game modern yang bisa dimainkan di sini. Oh, dan tahukah kamu bahwa [Steam Deck](https://store.steampowered.com/steamdeck/) sebenarnya menjalankan Arch!

Setiap penginstal gaming ada di bawah _Install > Gaming_ di menu Omarchy (`Super + Space`), dan _Remove > Gaming_ membatalkan salah satunya. Setelah terinstal, kamu memulai masing-masing dengan mengetik namanya di sana, seperti aplikasi lainnya.

| Penginstal | Kegunaannya | Mesin |
| --- | --- | --- |
| [Steam](#steam) | Pustaka Steam kamu, dengan game Windows yang berjalan melalui Proton | Semua |
| [Epic Games](#epic-games) | Epic Games Launcher, termasuk Fortnite | Khusus x86 |
| [Battle.net](#battlenet) | Diablo, Starcraft, World of Warcraft | Khusus x86 |
| [Lutris](#lutris-windows-games) | Game Windows dari toko seperti EA dan Ubisoft Connect | Khusus x86 |
| [Heroic Launcher](#heroic-launcher) | GOG, Amazon Prime Gaming, dan pustaka Epic kamu | Khusus x86 |
| [RetroArch](#retroarch) | Emulasi sistem-sistem klasik | Semua |
| [Minecraft](#minecraft) | Minecraft | Khusus x86 |
| [Xbox Cloud Gaming](#xbox-cloud-gaming) | Streaming cloud dari Microsoft | Semua |
| [NVIDIA GeForce NOW](#nvidia-geforce-now) | Streaming cloud dari NVIDIA | Khusus x86 |
| [Moonlight](#moonlight-game-streaming-from-a-pc) | Streaming dari PC gaming kamu sendiri | Semua |
| [Gaming Tools](#gaming-tools) | MangoHud, Gamescope, dan GameMode | Semua |
| [Xbox Controllers](#xbox-controllers) | Perbaikan untuk kontroler nirkabel yang tidak mau dipasangkan | Semua |

Saat sebuah game sedang fokus, kursor mouse menyingkir: kursor bersembunyi setelah beberapa detik diam, dan kembali saat kamu menggerakkan mouse. Berguna saat kamu bermain dengan kontroler.

## Steam

Instal [Steam](https://store.steampowered.com/) dengan _Install > Gaming > Steam_.

Perhatikan bahwa Steam bisa butuh 10-20 detik untuk mulai, dan tidak akan memberikan umpan balik visual apa pun bahwa ia sedang dimuat.

![Toko Steam berjalan di Omarchy](images/gaming-steam.webp)

## Epic Games

Instal [Epic Games Launcher](https://launcher.epicgames.com/) dengan _Install > Gaming > Epic Games_.

### Fortnite

Fortnite berjalan di Omarchy dalam beta Linux dari Epic, pada PC Intel dan AMD dengan Secure Boot yang disiapkan:

1. Siapkan [Secure Boot](49-security.md#secure-boot).
2. Instal Epic Games Launcher, masuk, dan instal Fortnite.
3. Mulai Fortnite dan ikuti petunjuk Easy Anti-Cheat yang muncul.

Turnamen belum tersedia di beta Linux. Lihat [FAQ beta Linux dari Epic](https://onlineservices.epicgames.com/news/eac-linux-v2-brings-fortnite-to-linux-in-beta).

## Battle.net

Instal [Battle.net](https://eu.shop.battle.net/en-us) dengan _Install > Gaming > Battle.net_. Ini memberimu game seperti Diablo, Starcraft, dan World of Warcraft sebagai instalasi mandiri yang berjalan di bawah GE-Proton (build komunitas dari Proton), jadi tidak perlu Steam, Lutris, atau Heroic.

![StarCraft berjalan melalui Battle.net](images/gaming-starcraft.webp)

## Lutris (game Windows)

Instal [Lutris](https://lutris.net/) dengan _Install > Gaming > Lutris_. Lutris adalah cara memainkan game Windows dari toko seperti EA dan Ubisoft Connect yang tidak memiliki penginstalnya sendiri di sini.

Pemasangannya agak berantakan dan terkadang terlihat seperti tidak terjadi apa-apa. Bersabarlah, ia bekerja di latar belakang.

## Heroic Launcher

Instal [Heroic Launcher](https://heroicgameslauncher.com/) dengan _Install > Gaming > Heroic Launcher_. Heroic adalah launcher open-source untuk game dari GOG dan Amazon Prime Gaming, dan juga bisa menjalankan pustaka Epic Games kamu.

Seperti Lutris, ia bisa terasa lambat dan berantakan saat menginstal game. Beri ia waktu.

## RetroArch

Instal [RetroArch](https://www.retroarch.com/) dengan _Install > Gaming > RetroArch_. Ia dilengkapi set lengkap core libretro (emulatornya sendiri), jadi semua sistem klasik tercakup.

RetroArch sudah dikonfigurasi sepenuhnya dengan shader CRT Royale yang indah untuk tampilan retro yang sempurna itu. Menunya adalah matahari terbenam pixel-art di atas grid neon, digambar dalam warna tema kamu saat ini, dengan box art di samping setiap game setelah kamu memindai ROM kamu. Ganti tema dan menunya mengikuti saat berikutnya kamu memulai RetroArch.

Untuk memulai:

1. Taruh file BIOS kamu ke `~/Games/bios` dan ROM kamu ke `~/Games/roms`.
2. Jalankan RetroArch dengan menekan `Super + Space` dan mengetik `retro`.
3. Pindai direktori `~/Games/roms` dan kamu siap bermain.

Kamu juga bisa memberi game favorit entri sendiri di menu Omarchy dengan _Install > Gaming > RetroArch Game Launcher_, yang memungkinkanmu memilih core dan ROM, dan langsung masuk ke game dari `Super + Space`.

![Game arcade berjalan di RetroArch dengan filter CRT](images/gaming-retroarch.webp)

## Minecraft

Instal Minecraft dengan _Install > Gaming > Minecraft_.

Seperti Steam, ia bisa butuh waktu setelah masuk atau memulai sampai layar berikutnya muncul, dan kamu tidak akan mendapat umpan balik apa pun selama menunggu.

![Launcher Minecraft](images/gaming-minecraft.webp)

## Xbox Cloud Gaming

Instal aplikasi web Xbox Cloud Gaming dengan _Install > Gaming > Xbox Cloud Gaming_. Ini "hanya" aplikasi web untuk layanan tersebut, tapi cepat dimulai dan berjalan sangat baik pada 1080p.

Di tempat layanan ini tersedia, Fortnite dapat di-streaming gratis dengan akun Microsoft, dan paket Game Pass dengan cloud play membuka seluruh katalog lainnya.

![Pustaka Xbox Cloud Gaming](images/gaming-xbox-cloud.webp)

## NVIDIA GeForce NOW

Instal layanan cloud-gaming [NVIDIA GeForce NOW](https://www.nvidia.com/en-us/geforce-now/) dengan _Install > Gaming > NVIDIA GeForce NOW_. Cara hebat lainnya untuk memainkan game yang tidak tersedia secara native di Linux.

![Pustaka game NVIDIA GeForce NOW](images/gaming-geforce-now.webp)

## Moonlight (Streaming game dari PC)

Instal [klien Moonlight](https://github.com/moonlight-stream/moonlight-qt) dengan _Install > Gaming > Moonlight_, dan kamu bisa streaming game dari PC Windows yang menjalankan [Sunshine](https://app.lizardbyte.dev/Sunshine/).

Jika kedua mesin terhubung dengan kabel, streaming terasa lokal. Atur resolusi native, 120Hz, dan bitrate maksimum, dan kamu bisa memainkan game khusus Windows seperti Valorant atau Call of Duty dari desktop Omarchy kamu.

Kamu juga bisa mengubah mesin Omarchy menjadi host dengan menjalankan `omarchy install service sunshine`, yang menginstal Sunshine dan membuka port streaming Moonlight untuk LAN dan Tailscale kamu.

## Gaming Tools

Instal MangoHud, Gamescope, dan GameMode sekaligus dengan _Install > Gaming > Gaming Tools_. Kamu menggunakannya dari opsi peluncuran game di Steam atau launcher lain:

| Opsi peluncuran | Fungsinya |
| --- | --- |
| `MANGOHUD=1 %command%` | Menampilkan overlay dengan FPS dan waktu frame |
| `gamemoderun %command%` | Memberi prioritas CPU kepada game |
| `gamescope -f -- %command%` | Menjalankan game layar penuh di compositor kecilnya sendiri, terpisah dari desktop |

Keluar dan masuk kembali setelah menginstal agar GameMode bisa menerapkan peningkatan prioritasnya.

## Laptop dengan dua GPU

Beberapa laptop gaming, seperti ASUS ROG Zephyrus G14, memiliki GPU terintegrasi yang hemat daya dan GPU khusus untuk game. Pada laptop tersebut, menu Omarchy memiliki sakelar di bawah _Trigger > Hardware_ (`Super + Ctrl + H`):

- _Switch to iGPU_ hanya menggunakan GPU terintegrasi, dan membiarkan GPU khusus tetap mati. Ini pilihan untuk daya tahan baterai.
- _Switch to dGPU_ kembali ke mode hybrid, di mana GPU khusus tersedia untuk game.

Hanya mode yang sedang tidak kamu gunakan yang ditampilkan. Memilihnya akan memintamu mengonfirmasi, lalu reboot, karena perubahannya hanya berlaku setelah mulai baru. Pertama kali, ia juga menginstal alat `supergfxctl` yang melakukan peralihan tersebut.

Dari terminal, `omarchy device gpu hybrid` melakukan hal yang sama. Pada mesin dengan satu GPU, entri tersebut tidak ada di menu sama sekali.

## Xbox Controllers

Kontroler Xbox langsung berfungsi. Colokkan dengan kabel USB, atau pasangkan melalui Bluetooth (`Super + Ctrl + B`).

Jika kontroler nirkabel terus berkedip setelah dipasangkan, jalankan _Install > Gaming > Xbox Controllers_ jika ada di sana, lalu lupakan kontroler tersebut dan pasangkan lagi. Perangkat Bluetooth lain mungkin perlu dipasangkan lagi juga.

Jika kamu telah menginstal kernel lain atau menahan kernel Omarchy dari pembaruan, _Install > Gaming > Xbox Controllers_ menambahkan dukungan Bluetooth yang hanya berfungsi dengan [Secure Boot](49-security.md#secure-boot) mati. Untuk beralih ke driver yang ditandatangani, kembali hanya ke kernel Omarchy, biarkan ia diperbarui, lalu jalankan `omarchy install gaming xbox-controllers`.
