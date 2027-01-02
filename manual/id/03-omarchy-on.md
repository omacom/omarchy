# Perangkat Keras yang Didukung & Mesin Virtual

Di PC dengan prosesor Intel atau AMD, Anda menginstal Omarchy dengan ISO x86 seperti dijelaskan di [Menginstal Omarchy](02-getting-started.md). Bab ini mencakup semua hal lainnya: mesin ARM dan Mac yang didukung Omarchy, dan cara mencobanya di mesin virtual.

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

ASUS ProArt P14 dan Dell XPS 16 Creator Edition didukung sepenuhnya. Instal dengan ISO ARM, seperti di [Menginstal Omarchy](02-getting-started.md). Kami juga sedang berupaya agar mesin RTX Spark dari MSI, Lenovo, dan HP segera tersertifikasi.

Perbarui firmware laptop terlebih dahulu: pada firmware prarilis, GPU NVIDIA tidak bisa menyala, dan desktop digambar oleh prosesor sebagai gantinya.

### NVIDIA DGX Spark

DGX Spark menjalankan desktop Omarchy secara penuh, jadi mesin ini bisa menjadi komputer harian Anda sekaligus perangkat untuk [model lokal](32-ai.md#local-models). Instal dengan ISO ARM. Suspend dan hibernasi dimatikan di mesin ini, lihat [daya, tidur, dan hibernasi](37-system-sleep.md#nvidia-dgx-spark-and-other-gb10-machines).

### Laptop Snapdragon

Instal dengan ISO Snapdragon. Omarchy menginstal firmware suara, baterai, dan grafis untuk model Anda, jadi tetap bekerja bahkan pada mesin yang tidak pernah terinstal Windows.

Pilihan unggulannya adalah **ASUS Zenbook A14** dan **Zenbook A16**, serta **Lenovo Yoga Slim 7x**. Semua model yang terverifikasi:

| Generasi | Model |
| --- | --- |
| Snapdragon X2 | Acer Swift Spin 14 AI; Anduril BlueChip; ASUS Zenbook A14 (UX3407NA) dan Zenbook A16; HP OmniBook Ultra 14 dan OmniBook X 14 (14-kr1); Lenovo ThinkPad T14s Gen 7, Yoga Slim 7x Gen 11 (14Q8Y11), dan IdeaPad Slim 5 (15Q8Y11); Microsoft Surface Laptop 8 (13.8" dan 15") dan Surface Pro 12th Edition |
| Snapdragon X | Acer Aspire 16 AI; ASUS Zenbook A14 (UX3407QA/RA), Zenbook 14 (UX3480QA), Vivobook S 14, S 15, dan S 16, dan ProArt PZ13; Dell XPS 13 9345 (termasuk Googlebook) dan Inspiron 14 5441; HP OmniBook X 14 (14-fe0), OmniBook 5, dan OmniBook 3 (14-hz0 dan 16-bz0); Lenovo Yoga Slim 7x (Gen 9, 14Q8X9), ThinkPad T14s Gen 6, IdeaPad Slim 5x, dan IdeaCentre Mini; Microsoft Surface Laptop 7 (13.8" dan 15"), Surface Pro 11, dan Surface Pro 12-inch; Samsung Galaxy Book4 Edge 14" dan 16" |
| Snapdragon 7c+ | HP OmniBook 3 (16-ct0) |

Lihat [Are We ARM Yet?](https://arewearmyet.com/) untuk informasi selengkapnya.

### Raspberry Pi 4

Raspberry Pi 4 Model B menjalankan Omarchy dari ISO ARM, dengan Bluetooth dan layar hingga 1440p.

## Mesin virtual

Mesin virtual (VM) memungkinkan Anda mencoba Omarchy di dalam sistem operasi yang sudah Anda jalankan, tanpa menginstal apa pun ke disk Anda.

| Di mana | Cara |
| --- | --- |
| Mac Apple Silicon | [Try Omarchy](https://github.com/omacom/try-omarchy) menjalankan Omarchy di mesin virtual pada Mac Apple Silicon mana pun dengan macOS 15 atau yang lebih baru, tanpa perlu mempartisi atau menginstal apa pun berdampingan dengan macOS |
| VirtualBox | [Anda juga bisa menjalankan Omarchy di dalamnya](https://github.com/omacom/omarchy/discussions/176), tetapi performanya mungkin tidak akan bagus |
| VMware Workstation di Windows 11 | [Omarchy juga sudah pernah dipasang di dalamnya](https://github.com/omacom/omarchy/discussions/572) |

Sudah menggunakan Omarchy? Omamox menjalankan lebih banyak mesin Omarchy di dalamnya, yang praktis untuk mencoba sesuatu atau memberikan komputer sendiri kepada sebuah agent. Instal dengan `omarchy pkg add omamox`, lalu jalankan `omarchy vm open`.

Anda juga bisa mencoba Omarchy di PC sungguhan tanpa menginstalnya: tekan `Space` di layar sambutan installer, seperti dijelaskan di [Menginstal Omarchy](02-getting-started.md).

## Sesuatu yang lain!

Jika Anda mencoba menjalankan Omarchy pada konfigurasi yang tidak tercakup di sini, bergabunglah ke kanal #omarchy-on-other di [Discord komunitas](https://discord.gg/tXFUdasqhY).
