# Perkakasan yang Disokong & Mesin Maya

Pada PC dengan pemproses Intel atau AMD, anda memasang Omarchy dengan ISO x86 seperti yang diterangkan dalam [Memasang Omarchy](02-getting-started.md). Bab ini merangkumi semua yang selebihnya: mesin ARM dan Mac yang disokong oleh Omarchy, dan cara mencubanya dalam mesin maya.

## Mesin yang disokong

| Mesin | Cara memasang | Nota |
| --- | --- | --- |
| Mac Apple Silicon (M1, M2, M3, dan MacBook Neo) | Daripada macOS, bersebelahan dengan macOS | Lihat [Omarchy untuk Apple Silicon](05-mac-support.md#omarchy-for-apple-silicon) |
| Mac Intel | ISO x86 | Menggantikan macOS. Lihat [Mac Intel](05-mac-support.md#intel-macs) |
| Komputer riba NVIDIA RTX Spark | ISO ARM | Lihat [di bawah](#nvidia-rtx-spark-laptops) |
| NVIDIA DGX Spark | ISO ARM | Lihat [di bawah](#nvidia-dgx-spark) |
| Komputer riba Snapdragon | ISO Snapdragon | Lihat [di bawah](#snapdragon-laptops) |
| Raspberry Pi 4 Model B | ISO ARM | Bluetooth dan paparan sehingga 1440p |

### Komputer riba NVIDIA RTX Spark

ASUS ProArt P14 dan Dell XPS 16 Creator Edition disokong sepenuhnya. Pasang dengan ISO ARM, seperti dalam [Memasang Omarchy](02-getting-started.md). Kami juga sedang berusaha untuk mendapatkan mesin RTX Spark daripada MSI, Lenovo, dan HP diperakui tidak lama lagi.

Kemas kini perisian tegar komputer riba terlebih dahulu: pada perisian tegar prapelancaran, GPU NVIDIA tidak dapat dimulakan, dan desktop dilukis oleh pemproses sebagai gantinya.

### NVIDIA DGX Spark

DGX Spark menjalankan desktop Omarchy yang penuh, jadi ia boleh menjadi komputer harian anda serta sebuah kotak untuk [model tempatan](32-ai.md#local-models). Pasang dengan ISO ARM. Tangguh dan hibernasi dimatikan pada mesin ini, lihat [kuasa, tidur dan hibernasi](37-system-sleep.md#nvidia-dgx-spark-and-other-gb10-machines).

### Komputer riba Snapdragon

Pasang dengan ISO Snapdragon. Omarchy memasang perisian tegar bunyi, bateri, dan grafik untuk model anda, jadi ia berfungsi walaupun pada mesin yang tidak pernah dipasang Windows padanya.

Pilihan utama ialah **ASUS Zenbook A14** dan **Zenbook A16**, dan **Lenovo Yoga Slim 7x**. Semua model yang telah disahkan:

| Generasi | Model |
| --- | --- |
| Snapdragon X2 | Acer Swift Spin 14 AI; Anduril BlueChip; ASUS Zenbook A14 (UX3407NA) dan Zenbook A16; HP OmniBook Ultra 14 dan OmniBook X 14 (14-kr1); Lenovo ThinkPad T14s Gen 7, Yoga Slim 7x Gen 11 (14Q8Y11), dan IdeaPad Slim 5 (15Q8Y11); Microsoft Surface Laptop 8 (13.8" dan 15") dan Surface Pro 12th Edition |
| Snapdragon X | Acer Aspire 16 AI; ASUS Zenbook A14 (UX3407QA/RA), Zenbook 14 (UX3480QA), Vivobook S 14, S 15, dan S 16, dan ProArt PZ13; Dell XPS 13 9345 (termasuk Googlebook) dan Inspiron 14 5441; HP OmniBook X 14 (14-fe0), OmniBook 5, dan OmniBook 3 (14-hz0 dan 16-bz0); Lenovo Yoga Slim 7x (Gen 9, 14Q8X9), ThinkPad T14s Gen 6, IdeaPad Slim 5x, dan IdeaCentre Mini; Microsoft Surface Laptop 7 (13.8" dan 15"), Surface Pro 11, dan Surface Pro 12-inch; Samsung Galaxy Book4 Edge 14" dan 16" |
| Snapdragon 7c+ | HP OmniBook 3 (16-ct0) |

Lihat [Are We ARM Yet?](https://arewearmyet.com/) untuk maklumat lanjut.

### Raspberry Pi 4

Raspberry Pi 4 Model B menjalankan Omarchy daripada ISO ARM, dengan Bluetooth dan paparan sehingga 1440p.

## Mesin maya

Mesin maya (VM) membolehkan anda mencuba Omarchy di dalam sistem pengendalian yang sudah anda jalankan, tanpa memasang apa-apa pada cakera anda.

| Di mana | Bagaimana |
| --- | --- |
| Mac Apple Silicon | [Try Omarchy](https://github.com/omacom/try-omarchy) menjalankan Omarchy dalam mesin maya pada mana-mana Mac Apple Silicon dengan macOS 15 atau lebih baharu, tanpa apa-apa yang perlu dipartisi atau dipasang di sebelah macOS |
| VirtualBox | [Anda juga boleh menjalankan Omarchy di dalamnya](https://github.com/omacom/omarchy/discussions/176), tetapi prestasinya mungkin tidak begitu baik |
| VMware Workstation pada Windows 11 | [Omarchy juga telah dipasang di dalamnya](https://github.com/omacom/omarchy/discussions/572) |

Sudah menggunakan Omarchy? Omamox menjalankan lebih banyak mesin Omarchy di dalamnya, yang berguna untuk mencuba sesuatu atau memberikan sebuah komputernya sendiri kepada ejen. Pasangnya dengan `omarchy pkg add omamox`, kemudian jalankan `omarchy vm open`.

Anda juga boleh mencuba Omarchy pada PC sebenar tanpa memasangnya: tekan `Space` pada skrin alu-aluan pemasang, seperti yang diterangkan dalam [Memasang Omarchy](02-getting-started.md).

## Sesuatu yang lain!

Jika anda cuba menjalankan Omarchy pada konfigurasi yang tidak diliputi di sini, sertai saluran #omarchy-on-other di [Discord komuniti](https://discord.gg/tXFUdasqhY).
