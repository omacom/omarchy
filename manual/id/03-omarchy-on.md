# Perangkat Keras yang Didukung & Mesin Virtual

Pada PC dengan prosesor Intel atau AMD, kamu menginstal Omarchy dengan ISO x86 seperti dijelaskan di [Menginstal Omarchy](02-getting-started.md). Bab ini membahas semua hal lainnya: mesin ARM dan Mac yang didukung Omarchy, cara mencobanya di mesin virtual, dan proyek komunitas yang membawanya lebih jauh.

## Mesin yang didukung

| Mesin | Cara menginstal | Catatan |
| --- | --- | --- |
| Mac Apple Silicon (M1, M2, M3, dan MacBook Neo) | Dari macOS, berdampingan dengan macOS | Lihat [Omarchy untuk Apple Silicon](05-mac-support.md#omarchy-for-apple-silicon) |
| Mac Intel | ISO x86 | Menggantikan macOS. Lihat [Mac Intel](05-mac-support.md#intel-macs) |
| Laptop NVIDIA RTX Spark | ISO ARM | Lihat [di bawah](#nvidia-rtx-spark-laptops) |
| NVIDIA DGX Spark | ISO ARM | Lihat [di bawah](#nvidia-dgx-spark) |
| Laptop Snapdragon | ISO Snapdragon | Lihat [di bawah](#snapdragon-laptops) |
| Raspberry Pi 4 Model B | ISO ARM | Bluetooth dan layar hingga 1440p |

### Laptop NVIDIA RTX Spark

ASUS ProArt P14 dan Dell XPS 16 Creator Edition didukung sepenuhnya. Instal dengan ISO ARM, seperti di [Menginstal Omarchy](02-getting-started.md).

Perbarui firmware laptop terlebih dahulu: pada firmware pra-rilis, GPU NVIDIA tidak bisa menyala, dan desktop digambar oleh prosesor sebagai gantinya.

### NVIDIA DGX Spark

DGX Spark menjalankan desktop Omarchy secara penuh, jadi bisa menjadi komputer harianmu sekaligus mesin untuk [model lokal](32-ai.md#local-models). Instal dengan ISO ARM. Suspend dan hibernasi dimatikan pada mesin ini, lihat [daya, tidur, dan hibernasi](37-system-sleep.md#nvidia-dgx-spark-and-other-gb10-machines).

### Laptop Snapdragon

Instal dengan ISO Snapdragon. Omarchy menginstal firmware suara, baterai, dan grafis untuk modelmu, jadi tetap bekerja bahkan pada mesin yang tidak pernah terinstal Windows.

| Seberapa baik | Model |
| --- | --- |
| Paling didukung | ASUS Zenbook A14 dan Zenbook A16 |
| Tepat di belakangnya | Lenovo Yoga Slim 7x |
| Juga berfungsi | ASUS Zenbook 14, Vivobook S 15 dan S 16, dan ProArt PZ13; Lenovo IdeaPad Slim 5x dan IdeaCentre Mini; Microsoft Surface Laptop 7, Surface Laptop 8, dan Surface Pro 11; HP OmniBook X 14 dan OmniBook 3; Acer Aspire 16 AI; Samsung Galaxy Book4 Edge 14; Anduril BlueChip |

Lihat [Are We ARM Yet?](https://arewearmyet.com/) untuk informasi lebih lanjut.

### Raspberry Pi 4

Raspberry Pi 4 Model B menjalankan Omarchy dari ISO ARM, dengan Bluetooth dan layar hingga 1440p.

## Mesin virtual

Mesin virtual (VM) memungkinkanmu mencoba Omarchy di dalam sistem operasi yang sudah kamu jalankan, tanpa menginstal apa pun ke disk-mu.

| Di mana | Cara |
| --- | --- |
| Mac Apple Silicon | [Try Omarchy](https://github.com/omacom/try-omarchy) menjalankan Omarchy di mesin virtual pada Mac Apple Silicon mana pun dengan macOS 15 atau yang lebih baru, tanpa perlu mempartisi atau menginstal apa pun di samping macOS |
| VirtualBox | [Kamu juga bisa menjalankan Omarchy di dalamnya](https://github.com/omacom/omarchy/discussions/176), tetapi performanya mungkin tidak akan bagus |
| VMware Workstation di Windows 11 | [Omarchy juga sudah pernah dipasang di dalamnya](https://github.com/omacom/omarchy/discussions/572) |

Kamu juga bisa mencoba Omarchy di PC sungguhan tanpa menginstalnya: tekan `Space` pada layar sambutan installer, seperti dijelaskan di [Menginstal Omarchy](02-getting-started.md).

## Proyek komunitas

Ini dibuat oleh anggota komunitas, bukan oleh Omarchy sendiri.

### Steam Deck

Steam Deck berjalan di Arch, yang berarti kamu bisa menjalankan Omarchy di Steam Deck-mu. Altynbek Orumbayev punya [skrip setup lengkap dan penjelasan cara melakukannya](https://github.com/aorumbayev/deckarchy). Keren banget, kan!

### NixOS

Omarchy sebenarnya adalah Arch + Hyprland, tetapi Henry Sipp telah [mem-porting inti setup-nya ke NixOS](https://github.com/henrysipp/omarchy-nix). Jadi kalau kamu sudah kena nix-pilled, ini titik awal yang bagus. Mungkin saja tetap up-to-date dengan perubahan Omarchy terbaru, mungkin juga tidak, tetapi tetap cukup keren!

## Yang lain!

Kalau kamu mencoba menjalankan Omarchy pada konfigurasi yang tidak dibahas di sini, bergabunglah ke kanal #omarchy-on-other di [Discord komunitas](https://discord.gg/tXFUdasqhY).
