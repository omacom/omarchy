# Omarchy di...

### Mac Apple Silicon

Omarchy untuk Apple Silicon berjalan di Mac M1, M2 dan M3 serta MacBook Neo, dan terinstal di samping macOS. Lihat [Omarchy untuk Apple Silicon](44-mac-support.md#omarchy-for-apple-silicon) di bab dukungan Mac.

### Coba Omarchy di Mac

[Coba Omarchy](https://github.com/omacom/try-omarchy) menjalankan Omarchy di mesin virtual di Mac Apple Silicon mana pun dengan macOS 15 atau yang lebih baru, tanpa perlu mempartisi atau menginstal apa pun di samping macOS.

### Laptop NVIDIA RTX Spark

ASUS ProArt P14 dan Dell XPS 16 Creator Edition didukung sepenuhnya. Instal dengan ISO ARM, seperti di [Memulai](02-getting-started.md). Perbarui firmware laptop terlebih dahulu: pada firmware pra-rilis, GPU NVIDIA tidak bisa menyala, dan desktop digambar oleh prosesor sebagai gantinya.

### NVIDIA DGX Spark

DGX Spark menjalankan desktop Omarchy secara penuh, jadi bisa jadi komputer harianmu sekaligus mesin untuk [model lokal](17-ai.md#local-models). Instal dengan ISO ARM.

### Laptop Snapdragon

Instal dengan ISO Snapdragon. ASUS Zenbook A14 dan Zenbook A16 adalah yang paling didukung, dengan Lenovo Yoga Slim 7x tepat di belakangnya. Ini juga berfungsi: ASUS Zenbook 14, Vivobook S 15 dan S 16, dan ProArt PZ13; Lenovo IdeaPad Slim 5x dan IdeaCentre Mini; Microsoft Surface Laptop 7, Surface Laptop 8, dan Surface Pro 11; HP OmniBook X 14 dan OmniBook 3; Acer Aspire 16 AI; Samsung Galaxy Book4 Edge 14; dan Anduril BlueChip. Lihat [Are We ARM Yet?](https://arewearmyet.com/) untuk selengkapnya.

Omarchy menginstal firmware suara, baterai, dan grafis untuk modelmu, jadi tetap berfungsi bahkan di mesin yang belum pernah terinstal Windows.

### Raspberry Pi 4

Raspberry Pi 4 Model B menjalankan Omarchy dari ISO ARM, dengan Bluetooth dan layar hingga 1440p.

### VirtualBox

VirtualBox adalah runner VM yang populer. [Kamu juga bisa menjalankan Omarchy di dalamnya](https://github.com/omacom/omarchy/discussions/176). Tapi performanya mungkin tidak akan bagus.

### VMware Workstation di Windows 11

Runner VM populer lainnya untuk Windows. [Omarchy juga sudah pernah dipasang di dalamnya](https://github.com/omacom/omarchy/discussions/572).

### Steam Deck

Steam Deck berjalan di Arch, yang artinya kamu bisa menjalankan Omarchy di Steam Deck-mu. Altynbek Orumbayev punya [skrip setup lengkap dan penjelasan cara melakukannya](https://github.com/aorumbayev/deckarchy). Keren banget, kan!

### NixOS

Omarchy sebenarnya adalah Arch + Hyprland, tapi Henry Sipp telah [mem-porting inti setup-nya ke NixOS](https://github.com/henrysipp/omarchy-nix). Jadi kalau kamu sudah kena nix-pilled, ini titik awal yang bagus. Mungkin saja tetap up-to-date dengan perubahan Omarchy terbaru, mungkin juga tidak, tapi tetap cukup keren!

### Sesuatu yang lain!

Kalau kamu mencoba menjalankan Omarchy di konfigurasi yang bukan default, kamu harus bergabung ke channel #omarchy-on-other di [Discord komunitas kami](https://discord.gg/tXFUdasqhY).
