# Pemecahan Masalah

Bab ini untuk saat ada sesuatu yang rusak. Temukan gejalamu di bawah. Untuk pertanyaan “bagaimana cara...”, lihat [FAQ](51-faq.md).

Jika masalahmu tidak ada di sini, jalankan `omarchy debug` di terminal. Pilih _Upload log_ dan bagikan tautannya di #omarchy-help di [Discord](https://omarchy.org/discord). Jika kamu offline, pilih _Save in current directory_ dan bagikan log tersebut saat kamu kembali online.

## Menginstal dan memulai

### Stik USB tidak mau boot

Matikan **Secure Boot** di pengaturan UEFI-mu (layar pengaturan firmware, juga disebut BIOS) sebelum mem-boot stik tersebut, tapi biarkan **TPM 2.0** tetap menyala. Installer tidak dapat dimulai dengan Secure Boot menyala. Kamu [mengatur Secure Boot](49-security.md#secure-boot) lagi setelah Omarchy terinstal. Lihat [Menginstal Omarchy](02-getting-started.md).

### Saya tidak bisa mengetik kata sandi disk saat startup

Kemungkinan kamu menggunakan keyboard Bluetooth. Kata sandi disk tidak dapat dimasukkan dari keyboard Bluetooth saat startup, sama seperti kamu tidak dapat menggunakan keyboard Bluetooth untuk masuk ke BIOS di PC. Gunakan keyboard dengan kabel atau dongle 2.4GHz. Lihat [Menginstal Omarchy](02-getting-started.md).

### Windows hilang dari menu boot

Jalankan `omarchy boot backend` untuk melihat bootloader apa yang kamu miliki. Dengan `systemd-boot`, tahan `Space` saat komputer menyala untuk menampilkan menu, dan jika Windows tidak tercantum, pilih Windows Boot Manager dari menu boot komputermu sendiri sebagai gantinya. Dengan `limine`, jalankan `limine-scan` untuk menambahkan Windows. Lihat [boot ganda](04-dual-boot-install.md#choosing-your-os-at-boot).

### Windows meminta kunci pemulihan BitLocker

Itu terjadi ketika Windows dengan BitLocker dimulai dari menu boot Omarchy. Mulailah dari menu boot komputermu sendiri sebagai gantinya. Lihat [boot ganda](04-dual-boot-install.md#turning-bitlocker-back-on).

### Pengaturan Secure Boot gagal atau melaporkan kesalahan

Lihat [tabel pemecahan masalah Secure Boot](49-security.md#troubleshooting).

## Pembaruan

### Pembaruan merusak sistem saya

Kembali ke snapshot yang diambil tepat sebelum pembaruan: lihat [snapshot sistem](48-system-snapshots.md). Jika itu tidak memperbaikinya, jalankan `omarchy debug`, pilih _Upload log_, dan bagikan tautannya di #omarchy-help di [Discord](https://omarchy.org/discord). Sebagai upaya terakhir, `omarchy reinstall` mengembalikan setiap paket dan konfigurasi default, dan menimpa perubahan konfigurasi milikmu sendiri. Lihat [mengatur ulang ke default](44-dotfiles.md#resetting-to-the-defaults).

## Masuk

### Kata sandi saya ditolak saat login atau sudo

Kemungkinan kamu salah mengetiknya sepuluh kali dan terkunci. Penguncian tersebut hilang dengan sendirinya setelah dua menit.

Jika kamu memiliki akun administrator lain, tekan `Ctrl + Alt + F2` untuk masuk ke akun tersebut di konsol teks dan jalankan `sudo faillock --reset --user <your-username>`. Jika tidak, tunggu sampai penguncian hilang sebelum mencoba lagi.

### Kata sandi saya diterima, tetapi saya kembali ke layar login

File lingkungan sesi yang rusak dapat mencegah desktop dimulai bahkan ketika kata sandimu benar. Hal ini terutama perlu diperiksa setelah mengedit `~/.config/uwsm/env.d/`.

Tekan `Ctrl + Alt + F2`, masuk dengan nama pengguna dan kata sandi normalmu, dan periksa jurnal pengguna dari boot saat ini:

```bash
journalctl -b -t omarchy-session --no-pager
journalctl --user -b -u omarchy-hyprland.service --no-pager
```

Cari kesalahan yang menyebutkan salah satu file lingkunganmu dan pindahkan file tersebut keluar dari `env.d` sebelum mencoba masuk lagi. Misalnya, jika kesalahan menyebutkan `99-custom`:

```bash
mkdir -p ~/.config/uwsm/disabled
mv -i ~/.config/uwsm/env.d/99-custom ~/.config/uwsm/disabled/
```

Kesalahan fatal saat override berjalan dapat mencegah desktop dimulai. Rollback snapshot sistem membiarkan file-file ini di `/home` apa adanya.

Setelah kamu bisa masuk, perbaiki salinan yang tersimpan sebelum memindahkannya kembali. `bash -n` menangkap kesalahan sintaks tanpa menjalankan file tersebut. Biarkan terminal yang berfungsi tetap terbuka saat menguji perubahan.

### Desktop tidak mau dimulai, atau mesin memiliki terlalu sedikit memori untuknya

Tiny adalah Omarchy dengan semua kecuali window manager dihilangkan. Kamu mendapatkan Hyprland dengan hotkey dan jendela aslimu, bilah status kecil dengan workspace, jam, dan baterai, dan peluncur kecil di `Super + Space` yang membuka aplikasi dan me-reboot atau mematikan. Bilah atas, panel, notifikasi, dan animasi tetap mati.

Kamu memerlukannya dalam dua kasus: sebagai jalan masuk kembali ketika desktop penuh tidak mau muncul, atau untuk menjalankan mesin dengan memori sangat sedikit (laptop 2 GB, Raspberry Pi) atau mesin yang harus memberikan semua memorinya untuk satu pekerjaan, seperti model lokal.

Untuk masuk untuk satu kali boot, ketika desktop rusak:

1. Tampilkan menu boot saat komputer menyala. Di systemd-boot, tahan `Space`. Di Limine, tekan tombol apa saja segera setelah menu tersebut muncul. (`omarchy boot backend` memberitahumu mana yang kamu miliki, dulu saat semuanya masih berfungsi; jika kamu tidak tahu, coba keduanya.)
2. Di systemd-boot, pilih _Tiny Omarchy_. Di Limine, tekan `e` pada entri Omarchy dan tambahkan `omarchy.tiny` ke akhir baris perintah kernel.
3. Masuk, buka terminal, dan perbaiki apa yang rusak. Boot berikutnya akan kembali ke desktop penuh.

Untuk tetap di Tiny sampai kamu mengatakan sebaliknya:

1. Buka menu System (`Super + Escape`), tahan `Ctrl`, dan _Reboot_ berubah menjadi _Reboot into Tiny_. Atau jalankan `omarchy system tiny on`.
2. Untuk kembali, jalankan `omarchy system tiny off`, yang me-reboot ke desktop penuh.

`omarchy system tiny status` memberitahumu kamu sedang berada di mana dan mana yang akan digunakan pada boot berikutnya.

Beberapa hal bekerja secara berbeda di Tiny, karena bagian yang biasanya melakukannya tidak berjalan:

- Mengunci dengan `Super + Ctrl + L`, menutup tutup laptop, atau men-suspend akan mengeluarkanmu ke layar login. Tidak ada yang mengunci ketika mesin dibiarkan diam, tetapi di laptop layar mati setelah sepuluh menit tanpa mengetik atau menggerakkan pointer (menggulir, mengklik, atau menyentuh saja tidak dihitung), dan tombol apa saja menyalakannya kembali. Video dan game membuatnya tetap menyala.
- Tidak ada notifikasi.
- Wi-Fi dan Bluetooth diatur dari terminal: `nmtui` untuk Wi-Fi, dan `omarchy bluetooth start` untuk menyalakan Bluetooth sebelum kamu menggunakan `omarchy bluetooth`.
- Apa pun yang biasanya memunculkan prompt kata sandi memerlukan `sudo` di terminal sebagai gantinya.
- Tema diubah dengan `omarchy theme set`.

## Keyboard dan tampilan

### Semua hotkey Super saya berhenti bekerja

Di beberapa laptop ASUS ROG dan TUF, `Fn + Super` adalah kombinasi yang mudah terlewat yang mengalihkan kunci Windows-key firmware (dimaksudkan untuk gaming agar kamu tidak keluar dari game secara tidak sengaja). Tidak ada apa pun di layar yang memberitahumu bahwa itu terjadi. Saat kunci tersebut aktif, Super tidak mengeluarkan apa pun sama sekali, jadi setiap hotkey Omarchy yang menggunakan Super berhenti begitu saja, dan terlihat seperti Hyprland yang rusak.

Tekan `Fn + Super` sekali sebelum kamu mengutak-atik `~/.config/hypr/`, dan jika itu tidak mengembalikan Super, tekan lagi agar kamu tidak membiarkan kunci tersebut aktif. Ini bukan Fn-lock, yang hanya mengubah fungsi baris tombol F.

### Beberapa aplikasi terlalu besar atau terlalu kecil di tampilan saya

Aplikasi GTK dan X11 berbagi satu skala di semua tampilan. Dengan beberapa layar terhubung, aplikasi dapat terlihat kecil di layar yang lebih padat. Jika aplikasi berukuran terlalu besar, periksa override `GDK_SCALE` di `~/.config/hypr/monitors.lua`. Pilih skala untuk tampilanmu di panel tampilan (`Super + Ctrl + D`) dan mulai ulang aplikasi yang terdampak. Lihat [monitor](34-monitors.md#when-some-apps-come-out-oversized).

Untuk Spotify, kamu dapat menggunakan `Ctrl + Minus` untuk mengecilkan UI (dan `Ctrl + Plus` untuk memperbesarnya).

## Perangkat keras

### Apakah semua perangkat keras saya bekerja?

Jalankan `omarchy rollcall` di terminal. Perintah ini memeriksa hal-hal yang cenderung hilang di perangkat keras baru atau tidak biasa, dan menyatakan lulus, gagal, atau lewati untuk masing-masing, beserta alasannya:

| Pemeriksaan | Lulus saat |
| --- | --- |
| `wifi` | Adapter Wi-Fi memiliki driver dan NetworkManager dapat menggunakannya |
| `bluetooth` | Controller Bluetooth memiliki driver dan menyala |
| `audio-output` | Speaker atau headphone menjangkau sistem suara |
| `audio-input` | Mikrofon bawaan juga demikian (laptop) |
| `panel` | Layar bawaan terhubung (laptop) |
| `backlight` | Kecerahan layar bawaan dapat diatur (laptop) |
| `touchpad` | Touchpad bawaan terdeteksi (laptop) |
| `graphics` | Desktop digambar oleh GPU, bukan CPU |
| `battery` | Muatan dan kesehatan baterai dapat dibaca |
| `services` | Tidak ada layanan sistem yang gagal |

Perangkat keras yang tidak dimiliki mesinmu dilewati, begitu juga radio yang kamu matikan sendiri. Perangkat keras yang ada tanpa driver yang berfungsi adalah kegagalan.

Sebutkan pemeriksaan yang akan dijalankan untuk hanya menjalankan beberapa, seperti `omarchy rollcall wifi bluetooth`. Perintah ini tidak mengubah apa pun dan tidak memerlukan kata sandi.

Laporan tersebut tidak menyertakan apa pun yang bersifat pribadi, seperti nama jaringan, nomor seri, dan nama penggunamu, jadi kamu dapat menempelkannya langsung ke [isu GitHub](https://github.com/omacom/omarchy/issues) atau #omarchy-help di Discord.

### Wi-Fi, Bluetooth, audio, atau trackpad tiba-tiba berhenti bekerja

Sebelum kamu reboot, coba mulai ulang bagian yang bermasalah itu sendiri. _Update > Hardware_ di menu Omarchy (`Super + Space`) memiliki Wi-Fi, Bluetooth, Audio, dan Trackpad, dan memuat ulang salah satunya menyelesaikan sebagian besar situasi “tadi lima menit yang lalu masih bisa”: headset Bluetooth yang tidak mau terhubung kembali, trackpad yang mati setelah suspend, suara yang hilang ketika kamu mencabut monitor.

### Speaker eksternal saya tidak mengeluarkan suara

Kemungkinan karena speaker tersebut tidak diatur sebagai output utama. Klik ikon speaker di sisi kanan bilah atas, dan panel volume akan terbuka tempat kamu dapat memilih perangkat output (dan mencampur volume per aplikasi juga).

### Speaker laptop saya terdengar aneh

Di beberapa laptop, Omarchy secara otomatis menerapkan penyetelan speaker yang mengoreksi respons frekuensi speaker bawaan. `omarchy audio tuning status` memberitahumu apakah penyetelan tersebut aktif di mesinmu, dan `omarchy audio tuning off` mematikannya jika kamu lebih suka mendengar speaker apa adanya.

### Suspend atau hibernasi tidak bekerja dengan andal

Tidak semua perangkat keras tidur dengan baik. Kamu dapat menyembunyikan suspend dengan `omarchy toggle suspend` dan menghapus hibernasi dengan `omarchy hibernation remove`. Lihat [daya, tidur dan hibernasi](37-system-sleep.md).

### Kamera di Intel Mac saya tidak muncul

Firmware-nya diunduh setelah Mac online. Lihat [kamera FaceTime HD](05-mac-support.md#the-facetime-hd-camera).

## Aplikasi

### Prompt otorisasi 1Password untuk agen SSH atau CLI tidak muncul

Ada dua kemungkinan alasan:

1. Akselerasi perangkat keras mati. Agar prompt persetujuan yang kaya muncul, _Settings > Advanced > Use Hardware Acceleration_ harus diaktifkan di 1Password. Ini memerlukan reboot untuk mulai bekerja.
2. Kamu belum meluncurkan 1Password sejak boot. Jalankan, dan prompt akan muncul.

![Pengaturan Advanced 1Password dengan Use Hardware Acceleration tercentang](images/troubleshooting-1password.webp)
