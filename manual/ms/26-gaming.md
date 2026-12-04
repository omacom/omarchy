# Permainan

Omarchy bukan sekadar untuk _pRoDUcTiVItY_, ia juga untuk berseronok, dan apa lagi yang lebih menyeronokkan daripada bermain permainan? Omarchy didatangkan dengan satu suite lengkap pilihan permainan — Steam dan RetroArch untuk permainan natif dan retro, Epic Games Launcher, Battle.net, Lutris, dan Heroic untuk gedung bukan Steam, Moonlight untuk penstriman PC, Xbox Cloud Gaming + NVIDIA GeForce NOW untuk awan, selain Minecraft yang tidak lapuk dek zaman.

Terima kasih atas kerja luar biasa Valve pada [lapisan keserasian proton](https://en.wikipedia.org/wiki/Proton_(software)), kini terdapat puluhan ribu permainan moden yang boleh dimainkan di Linux. Oh, dan tahukah anda bahawa [Steam Deck](https://store.steampowered.com/steamdeck/) sebenarnya menjalankan Arch!

Semua pemasang permainan terletak di bawah _Install > Gaming_ dalam menu Omarchy (`Super + Space`). Jika anda ingin membatalkan salah satunya, gunakan _Remove > Gaming_. Epic Games, Minecraft, NVIDIA GeForce NOW, Battle.net, Lutris, dan Heroic hanya ditawarkan pada mesin x86.

Ketika permainan sedang difokuskan, kursor tetikus akan menyingkir: ia bersembunyi selepas beberapa saat tidak bergerak, dan muncul semula apabila anda menggerakkan tetikus. Berguna apabila anda bermain dengan alat kawalan.

## Steam

Pasang [Steam](https://store.steampowered.com/) dengan memilih _Install > Gaming > Steam_ daripada menu Omarchy (`Super + Space`).

Selepas anda memasangnya, anda akan dapat melancarkan Steam dengan `Super + Space`.

Ambil perhatian bahawa Steam boleh mengambil masa 10-20 saat untuk dimulakan, dan ia tidak akan memberikan sebarang maklum balas visual bahawa ia sedang dimuatkan.

 ![gaming-steam](images/gaming-steam.webp)

## Epic Games

Pasang [Epic Games Launcher](https://launcher.epicgames.com/) dengan memilih _Install > Gaming > Epic Games_ daripada menu Omarchy (`Super + Space`). Ini ialah pelancar Linux natif Epic sendiri, masih dalam pratonton, dan ia menyediakan Proton dengan sendirinya pada kali pertama permainan Windows memerlukannya. Permainan yang bergantung pada anti-cheat, seperti Fortnite, belum boleh dijalankan di Linux.

## RetroArch

Pasang [RetroArch](https://www.retroarch.com/) dengan memilih _Install > Gaming > RetroArch_ daripada menu Omarchy (`Super + Space`). Ia didatangkan dengan set lengkap teras libretro, jadi semua sistem klasik diliputi.

RetroArch telah dipratetapkan sepenuhnya dengan shader CRT Royale yang cantik untuk rupa retro yang sempurna itu. Menunya ialah matahari terbenam seni piksel di atas grid neon, dilukis dalam warna tema semasa anda, dengan seni kotak di sebelah setiap permainan sebaik sahaja anda mengimbas ROM anda. Tukar tema dan menu akan mengikutinya pada kali seterusnya anda memulakan RetroArch.

Untuk bermula:

1. Letakkan fail BIOS anda ke dalam `~/Games/bios` dan ROM anda ke dalam `~/Games/roms`.
2. Lancarkan RetroArch dengan `Super + Space` dan menaip `retro`.
3. Imbas direktori `~/Games/roms` dan anda sedia untuk bermain.

Anda juga boleh memberikan permainan kegemaran entri tersendiri dalam pelancar aplikasi dengan _Install > Gaming > RetroArch Game Launcher_, yang membolehkan anda memilih teras dan ROM, dan terus masuk ke permainan daripada `Super + Space`.

 ![gaming-retroarch](images/gaming-retroarch.webp)

## Xbox Cloud Gaming

Pasang aplikasi web Xbox Cloud Gaming dengan memilih _Install > Gaming > Xbox Cloud Gaming_ daripada menu Omarchy (`Super + Space`). Ia "hanya" aplikasi web untuk perkhidmatan itu, tetapi ia pantas dimulakan dan berjalan dengan hebat pada 1080p.

Jika anda sudah mempunyai Xbox Game Pass, ini cara yang mantap untuk bermain Fortnite dan judul lain yang tidak boleh anda jalankan secara natif di Linux.

 ![gaming-xbox-cloud](images/gaming-xbox-cloud.webp)

## NVIDIA GeForce Now

Pasang perkhidmatan permainan awan [NVIDIA GeForce NOW](https://www.nvidia.com/en-us/geforce-now/) dengan memilih _Install > Gaming > NVIDIA GeForce NOW_ daripada menu Omarchy (`Super + Space`). Satu lagi cara hebat untuk bermain judul yang tidak tersedia secara natif di Linux.

 ![gaming-geforce-now](images/gaming-geforce-now.webp)

## Minecraft

Pasang Minecraft dengan memilih _Install > Gaming > Minecraft_ daripada menu Omarchy (`Super + Space`).

Seperti Steam, ambil perhatian bahawa ia mungkin mengambil masa seketika selepas log masuk atau dimulakan sebelum skrin seterusnya muncul, dan anda tidak akan mendapat sebarang maklum balas semasa anda menunggu.

 ![gaming-minecraft](images/gaming-minecraft.webp)

## Xbox Controllers

Pasang sokongan untuk alat kawalan Xbox Bluetooth dengan memilih _Install > Gaming > Xbox Controllers_ daripada menu Omarchy (`Super + Space`). Pasangkan alat kawalan melalui Bluetooth (`Super + Ctrl + B`) dan ia akan berfungsi dalam semua permainan anda. Anda tidak memerlukan ini jika anda hanya menyambungkan alat kawalan anda dengan kabel USB-C.

## Moonlight (Penstriman permainan daripada PC)

Pasang [klien Moonlight](https://github.com/moonlight-stream/moonlight-qt) dengan memilih _Install > Gaming > Moonlight_ daripada menu Omarchy (`Super + Space`), dan anda boleh menstrim permainan daripada PC Windows yang menjalankan [Sunshine](https://app.lizardbyte.dev/Sunshine/).

Jika kedua-dua mesin Omarchy anda dan PC permainan jauh disambungkan dengan kabel, pengalamannya tidak dapat dibezakan daripada bermain secara tempatan. Naikkan resolusi kepada natif, tetapkan kadar segar semula kepada 120Hz, dan maksimumkan kadar bit — ini cara terbaik untuk bermain permainan tembak-menembak kompetitif seperti Fortnite di Linux.

Anda juga boleh menjadikan mesin Omarchy sebagai hos dengan menjalankan `omarchy install service sunshine`, yang memasang Sunshine dan membuka port penstriman Moonlight untuk LAN dan Tailscale anda.

## Battle.net

Pasang [Battle.net](https://eu.shop.battle.net/en-us) dengan memilih _Install > Gaming > Battle.net_ daripada menu Omarchy (`Super + Space`). Ini memberikan anda judul seperti Diablo, Starcraft, dan World of Warcraft sebagai pemasangan kendiri yang berjalan di bawah GE-Proton — tanpa memerlukan Steam, Lutris, atau Heroic.

 ![gaming-starcraft](images/gaming-starcraft.webp)

## Lutris (Permainan Windows)

Pasang [Lutris](https://lutris.net/) dengan memilih _Install > Gaming > Lutris_ daripada menu Omarchy (`Super + Space`). Lutris ialah cara untuk bermain permainan Windows daripada gedung seperti EA dan Ubisoft Connect yang tidak mempunyai pemasang tersendiri di atas.

Pemasangannya agak kurang lancar dan kelihatan seperti tiada apa-apa yang berlaku pada sesetengah masa — bersabar sahaja, ia berfungsi di latar belakang.

## Heroic Launcher

Pasang [Heroic Launcher](https://heroicgameslauncher.com/) dengan memilih _Install > Gaming > Heroic Launcher_ daripada menu Omarchy (`Super + Space`). Heroic ialah pelancar sumber terbuka untuk permainan daripada GOG dan Amazon Prime Gaming, dan ia juga boleh menjalankan pustaka Epic Games anda.

Seperti Lutris, ia boleh terasa perlahan dan kurang lancar semasa memasang permainan. Berikan ia masa.
