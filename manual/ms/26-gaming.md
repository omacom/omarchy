# Permainan

Omarchy bukan hanya untuk _pRoDUcTiVItY_, ia juga untuk berseronok, dan apa yang lebih menyeronokkan daripada bermain permainan? Omarchy disertakan dengan satu set lengkap pilihan permainan — Steam dan RetroArch untuk permainan natif dan retro, Epic Games Launcher, Battle.net, Lutris, dan Heroic untuk kedai bukan Steam, Moonlight untuk penstriman PC, Xbox Cloud Gaming + NVIDIA GeForce NOW untuk awan, serta Minecraft yang sentiasa popular.

Terima kasih kepada kerja luar biasa Valve pada [lapisan keserasian proton](https://en.wikipedia.org/wiki/Proton_(software)), kini terdapat puluhan ribu permainan moden yang boleh dimainkan di Linux. Oh, dan tahukah anda bahawa [Steam Deck](https://store.steampowered.com/steamdeck/) sebenarnya menjalankan Arch!

Semua pemasang permainan terletak di bawah _Install > Gaming_ dalam menu Omarchy (`Super + Space`). Jika anda pernah mahu membatalkan salah satunya, gunakan _Remove > Gaming_. Epic Games, Minecraft, NVIDIA GeForce NOW, Battle.net, Lutris, dan Heroic hanya ditawarkan pada mesin x86.

Ketika permainan menjadi fokus, kursor tetikus tidak mengganggu: ia menyembunyikan diri selepas beberapa saat tidak bergerak, dan muncul semula apabila anda menggerakkan tetikus. Berguna apabila anda bermain dengan alat kawalan.

## Steam

Pasang [Steam](https://store.steampowered.com/) dengan memilih _Install > Gaming > Steam_ daripada menu Omarchy (`Super + Space`).

Selepas anda memasangnya, anda akan dapat melancarkan Steam dengan `Super + Space`.

Ambil perhatian bahawa Steam boleh mengambil masa 10-20 saat untuk dimulakan, dan ia tidak akan memberikan sebarang maklum balas visual bahawa ia sedang dimuatkan.

 ![gaming-steam](images/gaming-steam.webp)

## Epic Games

Pasang [Epic Games Launcher](https://launcher.epicgames.com/) dengan memilih _Install > Gaming > Epic Games_ daripada menu Omarchy (`Super + Space`).

### Fortnite

Fortnite berjalan di Omarchy dalam beta Linux Epic, pada PC Intel dan AMD dengan Secure Boot disediakan:

1. Sediakan [Secure Boot](48-security.md#secure-boot).
2. Pasang Epic Games Launcher, log masuk, dan pasang Fortnite.
3. Mulakan Fortnite dan ikuti sebarang gesaan Easy Anti-Cheat.

Kejohanan belum tersedia dalam beta Linux lagi. Lihat [Soalan Lazim beta Linux Epic](https://onlineservices.epicgames.com/news/eac-linux-v2-brings-fortnite-to-linux-in-beta).

## RetroArch

Pasang [RetroArch](https://www.retroarch.com/) dengan memilih _Install > Gaming > RetroArch_ daripada menu Omarchy (`Super + Space`). Ia disertakan dengan set lengkap teras libretro, jadi semua sistem klasik diliputi.

RetroArch telah dipratetapkan sepenuhnya dengan shader CRT Royale yang cantik untuk penampilan retro yang sempurna itu. Menunya ialah matahari terbenam seni piksel di atas grid neon, dilukis dalam warna tema semasa anda, dengan seni kotak di sebelah setiap permainan setelah anda mengimbas ROM anda. Tukar tema dan menu akan mengikutinya pada kali seterusnya anda memulakan RetroArch.

Untuk bermula:

1. Letakkan fail BIOS anda ke dalam `~/Games/bios` dan ROM anda ke dalam `~/Games/roms`.
2. Lancarkan RetroArch dengan `Super + Space` dan menaip `retro`.
3. Imbas direktori `~/Games/roms` dan anda sedia untuk bermain.

Anda juga boleh memberikan permainan kegemaran entri tersendiri dalam pelancar aplikasi dengan _Install > Gaming > RetroArch Game Launcher_, yang membolehkan anda memilih teras dan ROM, dan terus masuk ke dalam permainan daripada `Super + Space`.

 ![gaming-retroarch](images/gaming-retroarch.webp)

## Xbox Cloud Gaming

Pasang aplikasi web Xbox Cloud Gaming dengan memilih _Install > Gaming > Xbox Cloud Gaming_ daripada menu Omarchy (`Super + Space`). Ia "hanya" aplikasi web untuk perkhidmatan itu, tetapi ia pantas dimulakan dan berjalan dengan hebat pada 1080p.

Di tempat perkhidmatan ini tersedia, Fortnite distrim secara percuma dengan akaun Microsoft, dan pelan Game Pass dengan permainan awan membuka selebihnya katalog.

 ![gaming-xbox-cloud](images/gaming-xbox-cloud.webp)

## NVIDIA GeForce Now

Pasang perkhidmatan permainan awan [NVIDIA GeForce NOW](https://www.nvidia.com/en-us/geforce-now/) dengan memilih _Install > Gaming > NVIDIA GeForce NOW_ daripada menu Omarchy (`Super + Space`). Satu lagi cara hebat untuk bermain judul yang tidak tersedia secara natif di Linux.

 ![gaming-geforce-now](images/gaming-geforce-now.webp)

## Minecraft

Pasang Minecraft dengan memilih _Install > Gaming > Minecraft_ daripada menu Omarchy (`Super + Space`).

Seperti Steam, ambil perhatian bahawa ia boleh mengambil masa seketika selepas log masuk atau dimulakan sebelum skrin seterusnya muncul, dan anda tidak akan mendapat sebarang maklum balas semasa anda menunggu.

 ![gaming-minecraft](images/gaming-minecraft.webp)

## Alat Kawalan Xbox

Alat kawalan Xbox terus berfungsi. Pasangkan satu dengan kabel USB, atau pasangkannya melalui Bluetooth (`Super + Ctrl + B`).

Jika alat kawalan wayarles terus berkelip selepas dipasangkan, jalankan _Install > Gaming > Xbox Controllers_ daripada menu Omarchy (`Super + Space`) jika ia ada di situ, kemudian lupakan alat kawalan itu dan pasangkannya semula. Peranti Bluetooth lain mungkin perlu dipasangkan semula juga.

Jika anda telah memasang kernel lain atau menahan kernel Omarchy daripada kemas kini, _Install > Gaming > Xbox Controllers_ menambah sokongan Bluetooth untuk digunakan dengan Secure Boot dimatikan. Untuk beralih kepada pemacu yang ditandatangani, kembali menggunakan hanya kernel Omarchy, biarkan ia dikemas kini, kemudian jalankan `omarchy install gaming xbox-controllers`.

## Alat Permainan

Pasang MangoHud, Gamescope, dan GameMode sekaligus dengan memilih _Install > Gaming > Gaming Tools_ daripada menu Omarchy (`Super + Space`). Gunakannya daripada pilihan pelancaran permainan dalam Steam atau pelancar lain: `MANGOHUD=1 %command%` menunjukkan tindanan dengan FPS dan masa bingkai, `gamemoderun %command%` memberikan keutamaan CPU kepada permainan, dan `gamescope -f -- %command%` menjalankannya dalam mikro-kompositornya sendiri. Log keluar dan log masuk semula selepas memasang supaya GameMode boleh menggunakan peningkatan keutamaannya.

## Moonlight (Penstriman permainan daripada PC)

Pasang [klien Moonlight](https://github.com/moonlight-stream/moonlight-qt) dengan memilih _Install > Gaming > Moonlight_ daripada menu Omarchy (`Super + Space`), dan anda boleh menstrim permainan daripada PC Windows yang menjalankan [Sunshine](https://app.lizardbyte.dev/Sunshine/).

Jika kedua-dua mesin disambungkan dengan wayar, strim terasa seperti tempatan. Tetapkan resolusi natif, 120Hz, dan kadar bit maksimum, dan anda boleh bermain permainan Windows sahaja seperti Valorant atau Call of Duty daripada desktop Omarchy anda.

Anda juga boleh menjadikan mesin Omarchy sebagai hos dengan menjalankan `omarchy install service sunshine`, yang memasang Sunshine dan membuka port penstriman Moonlight untuk LAN dan Tailscale anda.

## Battle.net

Pasang [Battle.net](https://eu.shop.battle.net/en-us) dengan memilih _Install > Gaming > Battle.net_ daripada menu Omarchy (`Super + Space`). Ini memberikan anda judul seperti Diablo, Starcraft, dan World of Warcraft sebagai pemasangan kendiri yang berjalan di bawah GE-Proton — tiada Steam, Lutris, atau Heroic diperlukan.

 ![gaming-starcraft](images/gaming-starcraft.webp)

## Lutris (Permainan Windows)

Pasang [Lutris](https://lutris.net/) dengan memilih _Install > Gaming > Lutris_ daripada menu Omarchy (`Super + Space`). Lutris ialah cara untuk bermain permainan Windows daripada kedai seperti EA dan Ubisoft Connect yang tidak mempunyai pemasang tersendiri di atas.

Pemasangan agak janggal dan kelihatan seperti tiada apa-apa berlaku pada masa-masa tertentu — hanya bersabar, ia berfungsi di latar belakang.

## Heroic Launcher

Pasang [Heroic Launcher](https://heroicgameslauncher.com/) dengan memilih _Install > Gaming > Heroic Launcher_ daripada menu Omarchy (`Super + Space`). Heroic ialah pelancar sumber terbuka untuk permainan daripada GOG dan Amazon Prime Gaming, dan ia juga boleh menjalankan pustaka Epic Games anda.

Seperti Lutris, ia boleh terasa perlahan dan janggal semasa memasang permainan. Berikan ia masa.
