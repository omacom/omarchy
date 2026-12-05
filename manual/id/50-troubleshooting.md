# Pemecahan Masalah

Bab ini untuk saat ada sesuatu yang rusak. Temukan gejala Anda di bawah ini. Untuk pertanyaan "bagaimana cara...", lihat [FAQ](51-faq.md).

Jika masalah Anda tidak ada di sini, jalankan `omarchy debug` di terminal. Pilih _Upload log_ dan bagikan tautannya di #omarchy-help di [Discord](https://omarchy.org/discord). Jika Anda offline, pilih _Save in current directory_ dan bagikan log tersebut saat Anda sudah online lagi.

## Menginstal dan memulai

### Stik USB tidak bisa boot

Matikan **Secure Boot** di pengaturan UEFI Anda (layar setup firmware, juga disebut BIOS) sebelum mem-boot stik tersebut, tetapi biarkan **TPM 2.0** tetap menyala. Installer tidak bisa dimulai saat Secure Boot menyala. Anda [menyiapkan Secure Boot](49-security.md#secure-boot) lagi setelah Omarchy terinstal. Lihat [Menginstal Omarchy](02-getting-started.md).

### Saya tidak bisa mengetik kata sandi disk saat startup

Anda mungkin menggunakan keyboard Bluetooth. Kata sandi disk tidak bisa dimasukkan dari keyboard semacam itu saat startup, sama seperti Anda tidak bisa menggunakan keyboard Bluetooth untuk masuk ke BIOS di PC. Gunakan keyboard dengan kabel atau dongle 2.4GHz. Lihat [Menginstal Omarchy](02-getting-started.md).

### Windows hilang dari menu boot

Jalankan `omarchy boot backend` untuk melihat bootloader apa yang Anda miliki. Dengan `systemd-boot`, tahan `Space` saat komputer mulai untuk menampilkan menu, dan jika Windows tidak terdaftar, pilih Windows Boot Manager dari menu boot komputer Anda sendiri sebagai gantinya. Dengan `limine`, jalankan `limine-scan` untuk menambahkan Windows. Lihat [dual boot](04-dual-boot-install.md#choosing-your-os-at-boot).

### Windows meminta kunci pemulihan BitLocker

Itu terjadi ketika Windows dengan BitLocker dimulai dari menu boot Omarchy. Mulailah dari menu boot komputer Anda sendiri sebagai gantinya. Lihat [dual boot](04-dual-boot-install.md#turning-bitlocker-back-on).

### Penyiapan Secure Boot gagal atau melaporkan error

Lihat [tabel pemecahan masalah Secure Boot](49-security.md#troubleshooting).

## Pembaruan

### Pembaruan merusak sistem saya

Kembalikan ke snapshot yang diambil tepat sebelum pembaruan: lihat [snapshot sistem](48-system-snapshots.md). Jika itu tidak memperbaikinya, jalankan `omarchy debug`, pilih _Upload log_, dan bagikan tautannya di #omarchy-help di [Discord](https://omarchy.org/discord). Sebagai upaya terakhir, `omarchy reinstall` mengembalikan setiap paket dan konfigurasi default, dan menimpa perubahan konfigurasi Anda sendiri. Lihat [mengatur ulang ke default](44-dotfiles.md#resetting-to-the-defaults).

## Masuk

### Kata sandi saya ditolak saat login atau sudo

Anda mungkin salah mengetiknya sepuluh kali dan terkunci. Penguncian tersebut hilang dengan sendirinya setelah dua menit.

Jika Anda memiliki akun administrator lain, tekan `Ctrl + Alt + F2` untuk masuk ke akun tersebut di konsol teks dan jalankan `sudo faillock --reset --user <your-username>`. Jika tidak, tunggu sampai penguncian hilang sebelum mencoba lagi.

### Kata sandi saya diterima, tetapi saya kembali ke layar login

File lingkungan sesi yang rusak dapat mencegah desktop untuk mulai meskipun kata sandi Anda benar. Hal ini sangat patut diperiksa setelah mengedit `~/.config/uwsm/env.d/`.

Tekan `Ctrl + Alt + F2`, masuk dengan nama pengguna dan kata sandi normal Anda, dan periksa jurnal pengguna dari boot saat ini:

```bash
journalctl --user -b -t uwsm_env-preloader --no-pager
```

Cari error yang menyebutkan salah satu file lingkungan Anda, seperti `bad substitution`, tepat sebelum pesan bahwa tanda output env tidak ditemukan. Pindahkan file tersebut keluar dari `env.d` sebelum mencoba masuk lagi. Misalnya, jika error menyebutkan `99-custom`:

```bash
mkdir -p ~/.config/uwsm/disabled
mv -i ~/.config/uwsm/env.d/99-custom ~/.config/uwsm/disabled/
```

UWSM, manajer sesi yang memulai desktop, melewati file dengan error sintaks, tetapi error fatal yang hanya muncul saat file dijalankan, seperti `bad substitution`, tetap dapat mencegah desktop untuk mulai. Rollback snapshot sistem tidak memperbaiki file-file ini, karena `/home` tidak di-rollback.

Setelah Anda bisa masuk, perbaiki salinan yang tersimpan sebelum memindahkannya kembali. `sh -n` menangkap error sintaks tanpa menjalankan file, tetapi tidak dapat menangkap setiap error yang terjadi saat file tersebut di-source. Biarkan terminal yang berfungsi tetap terbuka saat menguji perubahan.

### Desktop tidak mau mulai, atau mesin memiliki terlalu sedikit memori untuk itu

Tiny adalah Omarchy dengan segala sesuatu kecuali window manager dihilangkan. Anda mendapatkan Hyprland dengan hotkey dan jendela nyata Anda, status bar kecil dengan workspace, jam, dan baterai, serta launcher kecil pada `Super + Space` yang membuka aplikasi dan melakukan reboot atau shutdown. Top bar, panel, notifikasi, dan animasi tetap mati.

Anda menginginkannya dalam dua kasus: sebagai jalan masuk kembali ketika desktop penuh tidak mau muncul, atau untuk menjalankan mesin dengan memori yang sangat sedikit (laptop 2 GB, Raspberry Pi) atau mesin yang harus memberikan semua memorinya untuk satu pekerjaan, seperti model lokal.

Untuk masuk untuk satu kali boot, ketika desktop rusak:

1. Tampilkan menu boot saat komputer mulai. Pada systemd-boot, tahan `Space`. Pada Limine, tekan tombol apa pun segera setelah ia muncul. (`omarchy boot backend` memberi tahu Anda yang mana yang Anda miliki, dulu ketika semuanya masih berfungsi; jika Anda tidak tahu, coba keduanya.)
2. Pada systemd-boot, pilih _Tiny Omarchy_. Pada Limine, tekan `e` pada entri Omarchy dan tambahkan `omarchy.tiny` di akhir baris perintah kernel.
3. Masuk, buka terminal, dan perbaiki yang rusak. Boot berikutnya adalah desktop penuh lagi.

Untuk tetap berada di Tiny sampai Anda mengatakan sebaliknya:

1. Buka menu System (`Super + Escape`), tahan `Ctrl`, dan _Reboot_ berubah menjadi _Reboot into Tiny_. Atau jalankan `omarchy system tiny on`.
2. Untuk kembali, jalankan `omarchy system tiny off`, yang melakukan reboot ke desktop penuh.

`omarchy system tiny status` memberi tahu Anda Anda sedang berada di yang mana dan yang mana yang akan digunakan pada boot berikutnya.

Beberapa hal bekerja secara berbeda di Tiny, karena bagian-bagian yang biasanya melakukannya tidak berjalan:

- Mengunci dengan `Super + Ctrl + L`, menutup lid, atau melakukan suspend akan mengeluarkan Anda ke layar login. Tidak ada yang mengunci saat mesin dibiarkan idle.
- Tidak ada notifikasi.
- Wi-Fi dan Bluetooth disiapkan dari terminal: `nmtui` untuk Wi-Fi, dan `omarchy bluetooth start` untuk menyalakan Bluetooth sebelum Anda menggunakan `omarchy bluetooth`.
- Apa pun yang biasanya memunculkan prompt kata sandi memerlukan `sudo` di terminal sebagai gantinya.
- Tema diubah dengan `omarchy theme set`.

## Keyboard dan layar

### Semua hotkey Super saya berhenti berfungsi

Pada beberapa laptop ASUS ROG dan TUF, `Fn + Super` adalah chord yang mudah terlewatkan yang mengaktifkan/menonaktifkan kunci tombol Windows firmware (dimaksudkan untuk gaming agar Anda tidak keluar dari game secara tidak sengaja). Tidak ada apa pun di layar yang memberi tahu Anda bahwa itu terjadi. Saat kunci tersebut aktif, Super tidak mengeluarkan apa pun sama sekali, jadi setiap hotkey Omarchy yang menggunakan Super langsung berhenti, dan terlihat seperti Hyprland yang rusak.

Tekan `Fn + Super` sekali sebelum Anda mengutak-atik `~/.config/hypr/`, dan jika itu tidak mengembalikan Super, tekan lagi agar Anda tidak membiarkan kunci tersebut aktif. Ini bukan Fn-lock, yang hanya mengubah fungsi baris tombol F.

### Beberapa aplikasi sangat besar di layar saya

Aplikasi GTK dan X11 pada awalnya digambar untuk layar 2x. Jika Anda menggunakan layar 1x, pilih 1x untuknya di panel layar (`Super + Ctrl + D`), lalu mulai ulang aplikasi apa pun yang ukurannya terlalu besar. Lihat [monitor](34-monitors.md#when-some-apps-come-out-oversized).

Untuk Spotify, Anda dapat menggunakan `Ctrl + Minus` untuk mengecilkan UI (dan `Ctrl + Plus` untuk memperbesarnya).

## Perangkat keras

### Apakah semua perangkat keras saya berfungsi?

Jalankan `omarchy rollcall` di terminal. Ia memeriksa hal-hal yang cenderung hilang pada perangkat keras baru atau tidak biasa, dan menyatakan lulus, gagal, atau lewati untuk masing-masing, beserta alasannya:

| Pemeriksaan | Lulus ketika |
| --- | --- |
| `wifi` | Adapter Wi-Fi memiliki driver dan NetworkManager dapat menggunakannya |
| `bluetooth` | Controller Bluetooth memiliki driver dan menyala |
| `audio-output` | Speaker atau headphone terhubung ke sistem suara |
| `audio-input` | Mikrofon bawaan juga demikian (laptop) |
| `panel` | Layar bawaan terhubung (laptop) |
| `backlight` | Kecerahan layar bawaan dapat diatur (laptop) |
| `touchpad` | Touchpad bawaan terdeteksi (laptop) |
| `graphics` | Desktop digambar oleh GPU, bukan CPU |
| `battery` | Daya dan kesehatan baterai dapat dibaca |
| `services` | Tidak ada layanan sistem yang gagal |

Perangkat keras yang tidak dimiliki mesin Anda dilewati, begitu juga radio yang Anda matikan sendiri. Perangkat keras yang ada tanpa driver yang berfungsi adalah kegagalan.

Sebutkan pemeriksaan untuk menjalankan hanya beberapa, seperti `omarchy rollcall wifi bluetooth`. Ia tidak mengubah apa pun dan tidak memerlukan kata sandi.

Laporan tersebut menghilangkan apa pun yang bersifat pribadi, seperti nama jaringan, nomor seri, dan nama pengguna Anda, jadi Anda dapat menempelkannya langsung ke [issue GitHub](https://github.com/omacom/omarchy/issues) atau #omarchy-help di Discord.

### Wi-Fi, Bluetooth, audio, atau trackpad baru saja berhenti berfungsi

Sebelum Anda melakukan reboot, coba mulai ulang bagian yang bermasalah itu sendiri. _Update > Hardware_ di menu Omarchy (`Super + Space`) memiliki Wi-Fi, Bluetooth, Audio, dan Trackpad, dan memuat ulang salah satunya menyelesaikan sebagian besar situasi "tadi lima menit yang lalu berfungsi": headset Bluetooth yang tidak mau terhubung kembali, trackpad yang mati setelah suspend, suara yang hilang saat Anda mencabut monitor.

### Speaker eksternal saya tidak berbunyi

Mungkin karena speaker tersebut tidak diatur sebagai output utama. Klik ikon speaker di sisi kanan top bar, dan ia membuka panel volume tempat Anda dapat memilih perangkat output (dan mencampur volume per aplikasi juga).

### Suara speaker laptop saya terdengar aneh

Pada beberapa laptop, Omarchy secara otomatis menerapkan penyetelan speaker yang mengoreksi respons frekuensi speaker bawaan. `omarchy audio tuning status` memberi tahu Anda apakah penyetelan tersebut aktif di mesin Anda, dan `omarchy audio tuning off` mematikannya jika Anda lebih suka mendengar speaker apa adanya.

### Suspend atau hibernasi tidak berfungsi dengan andal

Tidak semua perangkat keras tidur dengan baik. Anda dapat menyembunyikan suspend dengan `omarchy toggle suspend` dan menghapus hibernasi dengan `omarchy hibernation remove`. Lihat [daya, tidur dan hibernasi](37-system-sleep.md).

### Kamera di Mac Intel saya tidak muncul

Firmware-nya diunduh setelah Mac tersebut online. Lihat [kamera FaceTime HD](05-mac-support.md#the-facetime-hd-camera).

## Aplikasi

### Prompt otorisasi 1Password untuk agen SSH atau CLI tidak muncul

Ada dua kemungkinan alasan:

1. Akselerasi perangkat keras mati. Agar prompt persetujuan yang kaya dapat muncul, _Settings > Advanced > Use Hardware Acceleration_ harus diaktifkan di 1Password. Ini memerlukan reboot agar mulai berfungsi.
2. Anda belum meluncurkan 1Password sejak boot. Jalankan, dan prompt akan muncul.

![Pengaturan Advanced 1Password dengan Use Hardware Acceleration dicentang](images/troubleshooting-1password.webp)
