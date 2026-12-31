# Perangkat Keras yang Didukung & Mesin Virtual

Di PC dengan prosesor Intel atau AMD, Anda menginstal Omarchy dengan ISO x86 seperti yang dijelaskan di [Menginstal Omarchy](02-getting-started.md). Bab ini mencakup semua yang lain: mesin ARM dan Mac yang didukung Omarchy, cara mencobanya di mesin virtual, dan proyek komunitas yang membawanya melangkah lebih jauh.

## Mesin yang didukung

| Mesin | Cara menginstal | Catatan |
| --- | --- | --- |
| Apple Silicon Macs (M1, M2, M3, dan MacBook Neo) | Dari macOS, berdampingan dengan macOS | Lihat [Omarchy untuk Apple Silicon](05-mac-support.md#omarchy-for-apple-silicon) |
| Intel Macs | ISO x86 | Menggantikan macOS. Lihat [Intel Macs](05-mac-support.md#intel-macs) |
| Laptop NVIDIA RTX Spark | ISO ARM | Lihat [di bawah](#nvidia-rtx-spark-laptops) |
| NVIDIA DGX Spark | ISO ARM | Lihat [di bawah](#nvidia-dgx-spark) |
| Laptop Snapdragon | ISO Snapdragon | Lihat [di bawah](#snapdragon-laptops) |
| Raspberry Pi 4 Model B | ISO ARM | Bluetooth dan layar hingga 1440p |

### NVIDIA RTX Spark laptops

ASUS ProArt P14 dan Dell XPS 16 Creator Edition didukung sepenuhnya. Instal dengan ISO ARM, seperti di [Menginstal Omarchy](02-getting-started.md).

Perbarui firmware laptop terlebih dahulu: pada firmware pra-rilis, GPU NVIDIA tidak dapat menyala, dan desktop digambar oleh prosesor sebagai gantinya.

### NVIDIA DGX Spark

DGX Spark menjalankan desktop Omarchy secara penuh, jadi mesin ini bisa menjadi komputer harian Anda sekaligus kotak untuk [model lokal](32-ai.md#local-models). Instal dengan ISO ARM. Suspend dan hibernation dimatikan di mesin ini, lihat [power, sleep and hibernation](37-system-sleep.md#nvidia-dgx-spark-and-other-gb10-machines).

### Snapdragon laptops

Instal dengan ISO Snapdragon. Omarchy menginstal firmware suara, baterai, dan grafis untuk model Anda, jadi semuanya berfungsi bahkan di mesin yang tidak pernah menjalankan Windows.

Pilihan unggulannya adalah **ASUS Zenbook A14** dan **Zenbook A16**, dengan **Lenovo Yoga Slim 7x** tepat di belakangnya. Semua model yang terverifikasi:

| Generasi | Model |
| --- | --- |
| Snapdragon X2 | Acer Swift Spin 14 AI; Anduril BlueChip; ASUS Zenbook A14 (UX3407NA) dan Zenbook A16; HP OmniBook Ultra 14 dan OmniBook X 14 (14-kr1); Lenovo ThinkPad T14s Gen 7 dan Yoga Slim 7 (14Q8Y11); Microsoft Surface Laptop 8 (13.8" dan 15") dan Surface Pro 12th Edition |
| Snapdragon X | Acer Aspire 16 AI; ASUS Zenbook A14 (UX3407QA/RA), Zenbook 14 (UX3480QA), Vivobook S 14, S 15, dan S 16, dan ProArt PZ13; Dell XPS 13 9345 (termasuk Googlebook) dan Inspiron 14 5441; HP OmniBook X 14 (14-fe0), OmniBook 5, dan OmniBook 3; Lenovo Yoga Slim 7x, ThinkPad T14s Gen 6, IdeaPad Slim 5x, dan IdeaCentre Mini; Microsoft Surface Laptop 7 (13.8" dan 15"), Surface Pro 11, dan Surface Pro 12-inch; Samsung Galaxy Book4 Edge 14" dan 16" |
| Snapdragon 7c+ | HP OmniBook 3 (16-ct0) |

Lihat [Are We ARM Yet?](https://arewearmyet.com/) untuk selengkapnya.

### Raspberry Pi 4

Raspberry Pi 4 Model B menjalankan Omarchy dari ISO ARM, dengan Bluetooth dan layar hingga 1440p.

## Virtual machines

Mesin virtual (VM) memungkinkan Anda mencoba Omarchy di dalam sistem operasi yang sudah Anda jalankan, tanpa menginstal apa pun ke disk Anda.

| Di mana | Cara |
| --- | --- |
| Apple Silicon Mac | [Try Omarchy](https://github.com/omacom/try-omarchy) menjalankan Omarchy di mesin virtual pada Apple Silicon Mac mana pun dengan macOS 15 atau yang lebih baru, tanpa perlu mempartisi atau menginstal apa pun di samping macOS |
| VirtualBox | [Anda juga bisa menjalankan Omarchy di dalamnya](https://github.com/omacom/omarchy/discussions/176), tetapi performanya mungkin tidak akan bagus |
| VMware Workstation di Windows 11 | [Omarchy juga sudah pernah dipasang di dalamnya](https://github.com/omacom/omarchy/discussions/572) |

Anda juga bisa mencoba Omarchy di PC sungguhan tanpa menginstalnya: tekan `Space` di layar selamat datang installer, seperti yang dijelaskan di [Menginstal Omarchy](02-getting-started.md).

## Community projects

Proyek-proyek ini dibuat oleh anggota komunitas, bukan oleh Omarchy sendiri.

### Steam Deck

Steam Deck berjalan di Arch, yang berarti Anda bisa menjalankan Omarchy di Steam Deck Anda. Altynbek Orumbayev punya [skrip setup lengkap dan penjelasan tentang cara melakukannya](https://github.com/aorumbayev/deckarchy). Keren sekali, bukan!

### NixOS

Omarchy sebenarnya adalah Arch + Hyprland, tetapi Henry Sipp telah [memindahkan esensi setup ini ke NixOS](https://github.com/henrysipp/omarchy-nix). Jadi kalau Anda sudah kena pil Nix, ini titik awal yang bagus. Proyek ini bisa saja tetap atau tidak tetap mengikuti perubahan Omarchy terbaru, tetapi tetap cukup keren!

## Something else!

Kalau Anda mencoba menjalankan Omarchy di konfigurasi yang tidak tercakup di sini, bergabunglah dengan kanal #omarchy-on-other di [Discord komunitas](https://discord.gg/tXFUdasqhY).
