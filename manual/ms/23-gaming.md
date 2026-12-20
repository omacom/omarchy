# Permainan

Omarchy bukan hanya untuk _pRoDUcTiVItY_, ia juga untuk berseronok, dan apa yang lebih menyeronokkan daripada bermain permainan? Terima kasih kepada kerja luar biasa Valve pada [lapisan keserasian Proton](https://en.wikipedia.org/wiki/Proton_(software)), yang membolehkan permainan Windows berjalan di Linux, kini terdapat puluhan ribu permainan moden yang boleh dimainkan di sini. Oh, dan tahukah anda bahawa [Steam Deck](https://store.steampowered.com/steamdeck/) sebenarnya menjalankan Arch!

Setiap pemasang permainan terletak di bawah _Install > Gaming_ dalam menu Omarchy (`Super + Space`), dan _Remove > Gaming_ membatalkan mana-mana daripadanya. Setelah dipasang, anda memulakan setiap satu dengan menaip namanya di sana, seperti aplikasi lain.

| Pemasang | Kegunaannya | Mesin |
| --- | --- | --- |
| [Steam](#steam) | Pustaka Steam anda, dengan permainan Windows yang berjalan melalui Proton | Semua |
| [Epic Games](#epic-games) | Epic Games Launcher, termasuk Fortnite | x86 sahaja |
| [Battle.net](#battlenet) | Diablo, Starcraft, World of Warcraft | x86 sahaja |
| [Lutris](#lutris-windows-games) | Permainan Windows daripada kedai seperti EA dan Ubisoft Connect | x86 sahaja |
| [Heroic Launcher](#heroic-launcher) | GOG, Amazon Prime Gaming, dan pustaka Epic anda | x86 sahaja |
| [RetroArch](#retroarch) | Emulasi sistem klasik | Semua |
| [Minecraft](#minecraft) | Minecraft | x86 sahaja |
| [Xbox Cloud Gaming](#xbox-cloud-gaming) | Penstriman awan daripada Microsoft | Semua |
| [NVIDIA GeForce NOW](#nvidia-geforce-now) | Penstriman awan daripada NVIDIA | x86 sahaja |
| [Moonlight](#moonlight-game-streaming-from-a-pc) | Penstriman daripada PC permainan anda sendiri | Semua |
| [Gaming Tools](#gaming-tools) | MangoHud, Gamescope, dan GameMode | Semua |
| [Xbox Controllers](#xbox-controllers) | Pembaikan untuk pengawal wayarles yang tidak mahu dipasangkan | Semua |

Semasa permainan menjadi fokus, kursor tetikus menyingkir: ia bersembunyi selepas beberapa saat tidak bergerak, dan muncul semula apabila anda menggerakkan tetikus. Berguna apabila anda bermain dengan alat kawalan.

## Steam

Pasang [Steam](https://store.steampowered.com/) dengan _Install > Gaming > Steam_.

Ambil perhatian bahawa Steam boleh mengambil masa 10-20 saat untuk bermula, dan ia tidak akan memberikan sebarang maklum balas visual bahawa ia sedang dimuatkan.

![Kedai Steam yang berjalan di Omarchy](images/gaming-steam.webp)

## Epic Games

Pasang [Epic Games Launcher](https://launcher.epicgames.com/) dengan _Install > Gaming > Epic Games_.

### Fortnite

Fortnite berjalan di Omarchy dalam beta Linux Epic, pada PC Intel dan AMD dengan Secure Boot disediakan:

1. Sediakan [Secure Boot](49-security.md#secure-boot).
2. Pasang Epic Games Launcher, log masuk, dan pasang Fortnite.
3. Mulakan Fortnite dan ikuti sebarang gesaan Easy Anti-Cheat.

Kejohanan belum tersedia dalam beta Linux lagi. Lihat [Soalan Lazim beta Linux Epic](https://onlineservices.epicgames.com/news/eac-linux-v2-brings-fortnite-to-linux-in-beta).

## Battle.net

Pasang [Battle.net](https://eu.shop.battle.net/en-us) dengan _Install > Gaming > Battle.net_. Ini memberikan anda judul seperti Diablo, Starcraft, dan World of Warcraft sebagai pemasangan kendiri yang berjalan di bawah GE-Proton (binaan komuniti Proton), jadi Steam, Lutris, atau Heroic tidak diperlukan.

![StarCraft yang berjalan melalui Battle.net](images/gaming-starcraft.webp)

## Lutris (permainan Windows)

Pasang [Lutris](https://lutris.net/) dengan _Install > Gaming > Lutris_. Lutris ialah cara untuk bermain permainan Windows daripada kedai seperti EA dan Ubisoft Connect yang tidak mempunyai pemasang sendiri di sini.

Pemasangannya agak janggal dan kadangkala kelihatan seperti tiada apa-apa yang berlaku. Sabar sahaja, ia berfungsi di latar belakang.

## Heroic Launcher

Pasang [Heroic Launcher](https://heroicgameslauncher.com/) dengan _Install > Gaming > Heroic Launcher_. Heroic ialah pelancar sumber terbuka untuk permainan daripada GOG dan Amazon Prime Gaming, dan ia juga boleh menjalankan pustaka Epic Games anda.

Seperti Lutris, ia boleh terasa perlahan dan janggal semasa memasang permainan. Berikan ia masa.

## RetroArch

Pasang [RetroArch](https://www.retroarch.com/) dengan _Install > Gaming > RetroArch_. Ia disertakan dengan set penuh teras libretro (emulator itu sendiri), jadi semua sistem klasik diliputi.

RetroArch telah dipratetapkan sepenuhnya dengan shader CRT Royale yang cantik untuk penampilan retro yang sempurna itu. Menunya ialah matahari terbenam seni piksel di atas grid neon, dilukis dalam warna tema semasa anda, dengan seni kotak di sebelah setiap permainan setelah anda mengimbas ROM anda. Tukar tema dan menu akan mengikutinya pada kali seterusnya anda memulakan RetroArch.

Untuk bermula:

1. Letakkan fail BIOS anda ke dalam `~/Games/bios` dan ROM anda ke dalam `~/Games/roms`.
2. Lancarkan RetroArch dengan menekan `Super + Space` dan menaip `retro`.
3. Imbas direktori `~/Games/roms` dan anda sudah bersedia untuk bermain.

Anda juga boleh memberikan permainan kegemaran entri tersendiri dalam menu Omarchy dengan _Install > Gaming > RetroArch Game Launcher_, yang membolehkan anda memilih teras dan ROM, dan terus masuk ke dalam permainan daripada `Super + Space`.

![Permainan arked yang berjalan dalam RetroArch dengan penapis CRT](images/gaming-retroarch.webp)

## Minecraft

Pasang Minecraft dengan _Install > Gaming > Minecraft_.

Seperti Steam, ia boleh mengambil sedikit masa selepas log masuk atau bermula sebelum skrin seterusnya muncul, dan anda tidak akan mendapat sebarang maklum balas semasa menunggu.

![Pelancar Minecraft](images/gaming-minecraft.webp)

## Xbox Cloud Gaming

Pasang aplikasi web Xbox Cloud Gaming dengan _Install > Gaming > Xbox Cloud Gaming_. Ia "hanya" aplikasi web untuk perkhidmatan itu, tetapi ia cepat dimulakan dan berjalan dengan hebat pada 1080p.

Di tempat perkhidmatan ini tersedia, Fortnite distrim secara percuma dengan akaun Microsoft, dan pelan Game Pass dengan permainan awan membuka selebihnya katalog itu.

![Pustaka Xbox Cloud Gaming](images/gaming-xbox-cloud.webp)

## NVIDIA GeForce NOW

Pasang perkhidmatan permainan awan [NVIDIA GeForce NOW](https://www.nvidia.com/en-us/geforce-now/) dengan _Install > Gaming > NVIDIA GeForce NOW_. Satu lagi cara hebat untuk bermain judul yang tidak tersedia secara asli di Linux.

![Pustaka permainan NVIDIA GeForce NOW](images/gaming-geforce-now.webp)

## Moonlight (Penstriman permainan daripada PC)

Pasang [klien Moonlight](https://github.com/moonlight-stream/moonlight-qt) dengan _Install > Gaming > Moonlight_, dan anda boleh menstrim permainan daripada PC Windows yang menjalankan [Sunshine](https://app.lizardbyte.dev/Sunshine/).

Jika kedua-dua mesin disambungkan dengan wayar, strim terasa seperti tempatan. Tetapkan resolusi asli, 120Hz, dan kadar bit maksimum, dan anda boleh bermain permainan khusus Windows seperti Valorant atau Call of Duty dari desktop Omarchy anda.

Anda juga boleh menjadikan mesin Omarchy sebagai hos dengan menjalankan `omarchy install service sunshine`, yang memasang Sunshine dan membuka port penstriman Moonlight untuk LAN dan Tailscale anda.

## Gaming Tools

Pasang MangoHud, Gamescope, dan GameMode sekaligus dengan _Install > Gaming > Gaming Tools_. Anda menggunakannya daripada pilihan pelancaran permainan dalam Steam atau pelancar lain:

| Pilihan pelancaran | Apa yang dilakukannya |
| --- | --- |
| `MANGOHUD=1 %command%` | Menunjukkan tindanan dengan FPS dan masa bingkai |
| `gamemoderun %command%` | Memberikan permainan keutamaan CPU |
| `gamescope -f -- %command%` | Menjalankan permainan skrin penuh dalam kompositor kecilnya sendiri, terasing daripada desktop |

Log keluar dan masuk semula selepas memasang supaya GameMode boleh menggunakan peningkatan keutamaannya.

## Komputer riba dengan dua GPU

Sesetengah komputer riba permainan, seperti ASUS ROG Zephyrus G14, mempunyai kedua-dua GPU bersepadu yang menjimatkan kuasa dan GPU khusus untuk permainan. Pada komputer tersebut, menu Omarchy mempunyai suis di bawah _Trigger > Hardware_ (`Super + Ctrl + H`):

- _Switch to iGPU_ hanya menggunakan GPU bersepadu, dan memastikan yang khusus dimatikan. Itulah pilihan untuk hayat bateri.
- _Switch to dGPU_ kembali kepada mod hibrid, di mana GPU khusus tersedia untuk permainan.

Hanya yang anda tidak gunakan ditunjukkan. Memilihnya meminta anda mengesahkan, kemudian but semula, kerana perubahan hanya berkuat kuasa pada permulaan baharu. Pada kali pertama, ia juga memasang alat `supergfxctl` yang melakukan penukaran.

Daripada terminal, `omarchy device gpu hybrid` melakukan perkara yang sama. Pada mesin dengan satu GPU, entri itu tiada langsung dalam menu.

## Xbox Controllers

Pengawal Xbox memang terus berfungsi. Pasangkan satu dengan kabel USB, atau pasangkannya melalui Bluetooth (`Super + Ctrl + B`).

Jika pengawal wayarles terus berkelip selepas dipasangkan, jalankan _Install > Gaming > Xbox Controllers_ jika ada di sana, kemudian lupakan pengawal itu dan pasangkannya semula. Peranti Bluetooth lain mungkin perlu dipasangkan semula juga.

Jika anda telah memasang kernel lain atau menahan kernel Omarchy daripada kemas kini, _Install > Gaming > Xbox Controllers_ menambah sokongan Bluetooth yang hanya berfungsi dengan [Secure Boot](49-security.md#secure-boot) dimatikan. Untuk bertukar kepada pemacu bertandatangan, kembali kepada hanya kernel Omarchy, biarkan ia kemas kini, kemudian jalankan `omarchy install gaming xbox-controllers`.
