# Pemecahan Masalah

Bab ini untuk saat ada sesuatu yang rusak. Temukan gejala Anda di bawah. Untuk pertanyaan "bagaimana cara...", lihat [FAQ](51-faq.md).

Jika masalah Anda tidak ada di sini, jalankan `omarchy debug` di terminal. Pilih _Upload log_ dan bagikan tautannya di #omarchy-help di [Discord](https://omarchy.org/discord). Jika Anda offline, pilih _Save in current directory_ dan bagikan log saat Anda kembali online.

## Pemasangan dan memulai

### Stik USB tidak bisa boot

Matikan **Secure Boot** di pengaturan UEFI Anda (layar pengaturan firmware, juga disebut BIOS) sebelum mem-boot stik, tetapi biarkan **TPM 2.0** tetap menyala. Pemasang tidak bisa mulai dengan Secure Boot menyala. Anda [mengatur Secure Boot](49-security.md#secure-boot) lagi setelah Omarchy terpasang. Lihat [Memasang Omarchy](02-getting-started.md).

### Saya tidak bisa mengetik kata sandi disk saat memulai

Kemungkinan Anda memakai keyboard Bluetooth. Kata sandi disk tidak bisa dimasukkan dari keyboard tersebut saat memulai, sama seperti Anda tidak bisa memakai keyboard Bluetooth untuk masuk BIOS pada PC. Gunakan keyboard dengan kabel atau dongle 2.4GHz. Lihat [Memasang Omarchy](02-getting-started.md).

### Windows hilang dari menu boot

Jalankan `omarchy boot backend` untuk melihat bootloader yang Anda punya. Dengan `systemd-boot`, tahan `Space` saat komputer mulai untuk menampilkan menu, dan jika Windows tidak terdaftar, pilih Windows Boot Manager dari menu boot komputer Anda sendiri sebagai gantinya. Dengan `limine`, jalankan `limine-scan` untuk menambahkan Windows. Lihat [boot ganda](04-dual-boot-install.md#choosing-your-os-at-boot).

### Windows meminta kunci pemulihan BitLocker

Itu terjadi saat Windows dengan BitLocker dimulai dari menu boot Omarchy. Jalankan dari menu boot komputer Anda sendiri sebagai gantinya. Lihat [boot ganda](04-dual-boot-install.md#turning-bitlocker-back-on).

### Pengaturan Secure Boot gagal atau melaporkan kesalahan

Lihat [tabel pemecahan masalah Secure Boot](49-security.md#troubleshooting).

## Pembaruan

### Pembaruan merusak sistem saya

Kembali ke snapshot yang diambil tepat sebelum pembaruan: lihat [snapshot sistem](48-system-snapshots.md). Jika itu tidak memperbaikinya, jalankan `omarchy debug`, pilih _Upload log_, dan bagikan tautannya di #omarchy-help di [Discord](https://omarchy.org/discord). Sebagai usaha terakhir, `omarchy reinstall` mengembalikan setiap paket dan konfigurasi default, dan menimpa perubahan konfigurasi Anda sendiri. Lihat [mengatur ulang ke default](44-dotfiles.md#resetting-to-the-defaults).

## Masuk

### Kata sandi saya ditolak saat masuk atau sudo

Kemungkinan Anda salah mengetiknya sepuluh kali dan terkunci. Penguncian hilang sendiri setelah dua menit.

Jika Anda punya akun administrator lain, tekan `Ctrl + Alt + F2` untuk masuk ke akun itu di konsol teks dan jalankan `sudo faillock --reset --user <your-username>`. Jika tidak, tunggu penguncian hilang sebelum mencoba lagi.

### Kata sandi saya diterima, tetapi saya kembali ke layar masuk

File lingkungan sesi yang rusak dapat mencegah desktop mulai bahkan saat kata sandi Anda benar. Hal ini terutama perlu diperiksa setelah mengedit `~/.config/uwsm/env.d/`.

Tekan `Ctrl + Alt + F2`, masuk dengan nama pengguna dan kata sandi normal Anda, dan periksa jurnal pengguna untuk boot saat ini:

```bash
journalctl -b -t omarchy-session --no-pager
journalctl --user -b -u omarchy-hyprland.service --no-pager
```

Cari kesalahan yang menyebut salah satu file lingkungan Anda dan pindahkan file itu keluar dari `env.d` sebelum mencoba masuk lagi. Misalnya, jika kesalahan menyebut `99-custom`:

```bash
mkdir -p ~/.config/uwsm/disabled
mv -i ~/.config/uwsm/env.d/99-custom ~/.config/uwsm/disabled/
```

Kesalahan fatal saat override berjalan dapat mencegah desktop mulai. Pengembalian snapshot sistem membiarkan file-file ini di `/home` apa adanya.

Setelah Anda bisa masuk, perbaiki salinan yang disimpan sebelum memindahkannya kembali. `bash -n` menangkap kesalahan sintaks tanpa menjalankan file. Biarkan terminal yang berfungsi tetap terbuka saat menguji perubahan.

### Desktop tidak mau mulai, atau mesin tidak punya cukup memori untuk itu

Tiny adalah Omarchy dengan semua hal kecuali window manager dibuang. Anda mendapat Hyprland dengan hotkey dan jendela sungguhan Anda, bilah status kecil dengan workspace, jam, dan baterai, dan peluncur kecil pada `Super + Space` yang membuka aplikasi dan melakukan reboot atau shutdown. Bilah atas, panel, notifikasi, dan animasi tetap mati.

Anda membutuhkannya dalam dua kasus: sebagai jalan masuk kembali saat desktop penuh tidak mau muncul, atau untuk menjalankan mesin dengan memori sangat kecil (laptop 2 GB, Raspberry Pi) atau mesin yang harus memberikan semua memorinya untuk satu pekerjaan, seperti model lokal.

Untuk masuk untuk satu kali boot, saat desktop rusak:

1. Munculkan menu boot saat komputer mulai. Pada systemd-boot, tahan `Space`. Pada Limine, tekan tombol apa saja segera setelah menu itu muncul. (`omarchy boot backend` memberi tahu Anda yang mana yang Anda punya, dulu saat semuanya berfungsi; jika Anda tidak tahu, coba keduanya.)
2. Pada systemd-boot, pilih _Tiny Omarchy_. Pada Limine, tekan `e` pada entri Omarchy dan tambahkan `omarchy.tiny` ke akhir baris perintah kernel.
3. Masuk, buka terminal, dan perbaiki yang rusak. Boot berikutnya adalah desktop penuh lagi.

Untuk tetap di Tiny sampai Anda mengatakan sebaliknya:

1. Buka menu System (`Super + Escape`), tahan `Ctrl`, dan _Reboot_ berubah menjadi _Reboot into Tiny_. Atau jalankan `omarchy system tiny on`.
2. Untuk kembali, jalankan `omarchy system tiny off`, yang melakukan reboot ke desktop penuh.

`omarchy system tiny status` memberi tahu Anda Anda sedang berada di yang mana dan boot berikutnya akan menjadi yang mana.

Beberapa hal bekerja secara berbeda di Tiny, karena bagian yang biasanya melakukannya tidak berjalan:

- Mengunci dengan `Super + Ctrl + L`, menutup tutup, atau menangguhkan akan mengeluarkan Anda ke layar masuk. Tidak ada yang mengunci saat mesin diam, tetapi pada laptop layar mati setelah sepuluh menit tanpa mengetik atau menggerakkan pointer (menggulir, mengeklik atau menyentuh saja tidak dihitung), dan tombol apa saja menyalakannya kembali. Video dan game membuatnya tetap menyala.
- Tidak ada notifikasi.
- Wi-Fi dan Bluetooth diatur dari terminal: `nmtui` untuk Wi-Fi, dan `omarchy bluetooth start` untuk menyalakan Bluetooth sebelum Anda menggunakan `omarchy bluetooth`.
- Apa pun yang akan memunculkan permintaan kata sandi perlu `sudo` di terminal sebagai gantinya.
- Tema diganti dengan `omarchy theme set`.

## Keyboard dan tampilan

### Semua hotkey Super saya berhenti bekerja

Pada beberapa laptop ASUS ROG dan TUF, `Fn + Super` adalah kombinasi tombol yang mudah terlewat yang mengaktifkan atau menonaktifkan kunci tombol Windows firmware (dimaksudkan untuk gaming agar Anda tidak keluar dari game secara tidak sengaja). Tidak ada apa pun di layar yang memberi tahu Anda hal itu terjadi. Saat kunci aktif, Super tidak mengeluarkan apa pun sama sekali, jadi setiap hotkey Omarchy yang menggunakan Super berhenti begitu saja, dan terlihat seperti Hyprland rusak.

Tekan `Fn + Super` sekali sebelum Anda mengutak-atik `~/.config/hypr/`, dan jika itu tidak mengembalikan Super, tekan lagi agar Anda tidak membiarkan kunci tetap aktif. Ini bukan Fn-lock, yang hanya mengubah fungsi baris tombol F.

### Beberapa aplikasi sangat besar di tampilan saya

Aplikasi GTK dan X11 mulai digambar untuk tampilan 2x. Jika Anda memakai tampilan 1x, pilih 1x untuk tampilan itu di panel tampilan (`Super + Ctrl + D`), lalu mulai ulang aplikasi apa pun yang terlalu besar. Lihat [monitor](34-monitors.md#when-some-apps-come-out-oversized).

Untuk Spotify, Anda dapat menggunakan `Ctrl + Minus` untuk mengecilkan UI (dan `Ctrl + Plus` untuk memperbesarnya).

## Perangkat keras

### Apakah semua perangkat keras saya bekerja?

Jalankan `omarchy rollcall` di terminal. Perintah itu memeriksa hal-hal yang cenderung hilang pada perangkat keras baru atau tidak biasa, dan mengatakan lolos, gagal, atau dilewati untuk masing-masing, beserta alasannya:

| Pemeriksaan | Lolos ketika |
| --- | --- |
| `wifi` | Adapter Wi-Fi punya driver dan NetworkManager dapat menggunakannya |
| `bluetooth` | Pengontrol Bluetooth punya driver dan menyala |
| `audio-output` | Speaker atau headphone mencapai sistem suara |
| `audio-input` | Mikrofon bawaan juga mencapai sistem suara (laptop) |
| `panel` | Layar bawaan terhubung (laptop) |
| `backlight` | Kecerahan layar bawaan dapat diatur (laptop) |
| `touchpad` | Touchpad bawaan terdeteksi (laptop) |
| `graphics` | Desktop digambar oleh GPU, bukan CPU |
| `battery` | Muatan dan kesehatan baterai dapat dibaca |
| `services` | Tidak ada layanan sistem yang gagal |

Perangkat keras yang tidak dimiliki mesin Anda dilewati, dan begitu juga radio yang Anda matikan sendiri. Perangkat keras yang ada tanpa driver yang bekerja adalah kegagalan.

Sebutkan pemeriksaan untuk menjalankan hanya beberapa, seperti `omarchy rollcall wifi bluetooth`. Perintah itu tidak mengubah apa pun dan tidak perlu kata sandi.

Laporan itu menghilangkan apa pun yang bersifat pribadi, seperti nama jaringan, nomor seri, dan nama pengguna Anda, jadi Anda dapat menempelkannya langsung ke [issue GitHub](https://github.com/omacom/omarchy/issues) atau #omarchy-help di Discord.

### Wi-Fi, Bluetooth, audio, atau trackpad baru saja berhenti bekerja

Sebelum Anda reboot, coba mulai ulang bagian yang bermasalah itu sendiri. _Update > Hardware_ di menu Omarchy (`Super + Space`) punya Wi-Fi, Bluetooth, Audio, dan Trackpad, dan memuat ulang salah satunya menyelesaikan sebagian besar situasi "tadi lima menit yang lalu bisa": headset Bluetooth yang tidak mau terhubung kembali, trackpad yang mati setelah suspend, suara yang hilang saat Anda mencabut monitor.

### Speaker eksternal saya tidak berbunyi

Kemungkinan karena speaker itu tidak diatur sebagai output utama. Klik ikon speaker di sisi kanan bilah atas, dan panel volume akan terbuka di mana Anda dapat memilih perangkat output (dan mencampur volume per aplikasi juga).

### Speaker laptop saya terdengar tidak beres

Pada beberapa laptop, Omarchy secara otomatis menerapkan penyetelan speaker yang mengoreksi respons frekuensi speaker bawaan. `omarchy audio tuning status` memberi tahu Anda apakah penyetelan aktif di mesin Anda, dan `omarchy audio tuning off` mematikannya jika Anda lebih suka mendengar speaker apa adanya.

### Suspend atau hibernasi tidak bekerja dengan andal

Tidak semua perangkat keras tidur dengan baik. Anda dapat menyembunyikan suspend dengan `omarchy toggle suspend` dan menghapus hibernasi dengan `omarchy hibernation remove`. Lihat [daya, tidur dan hibernasi](37-system-sleep.md).

### Kamera di Mac Intel saya tidak muncul

Firmware-nya diunduh setelah Mac online. Lihat [kamera FaceTime HD](05-mac-support.md#the-facetime-hd-camera).

## Aplikasi

### Prompt otorisasi 1Password untuk SSH agent atau CLI tidak muncul

Ada dua kemungkinan alasan:

1. Akselerasi perangkat keras mati. Agar prompt persetujuan lengkap muncul, _Settings > Advanced > Use Hardware Acceleration_ harus dinyalakan di 1Password. Hal ini perlu reboot untuk mulai bekerja.
2. Anda belum meluncurkan 1Password sejak booting. Jalankan, dan prompt akan muncul.

![Pengaturan Advanced 1Password dengan Use Hardware Acceleration dicentang](images/troubleshooting-1password.webp)
