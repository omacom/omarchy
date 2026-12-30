# Penyelesaian Masalah

Bab ini untuk apabila ada sesuatu yang rosak. Cari gejala anda di bawah. Untuk soalan "bagaimana cara saya...", lihat [Soalan Lazim](51-faq.md).

Jika masalah anda tiada di sini, jalankan `omarchy debug` dalam terminal. Pilih _Muat naik log_ dan kongsi pautan tersebut dalam #omarchy-help di [Discord](https://omarchy.org/discord). Jika anda di luar talian, pilih _Simpan dalam direktori semasa_ dan kongsi log tersebut apabila anda kembali dalam talian.

## Pemasangan dan Permulaan

### Cakera USB tidak mahu but

Matikan **Secure Boot** dalam tetapan UEFI anda (skrin persediaan perisian tegar, juga dipanggil BIOS) sebelum membut cakera tersebut, tetapi biarkan **TPM 2.0** hidup. Pemasang tidak boleh bermula dengan Secure Boot hidup. Anda [sediakan Secure Boot](49-security.md#secure-boot) semula sebaik sahaja Omarchy dipasang. Lihat [Memasang Omarchy](02-getting-started.md).

### Saya tidak boleh menaip kata laluan cakera semasa permulaan

Anda mungkin menggunakan papan kekunci Bluetooth. Kata laluan cakera tidak boleh dimasukkan daripada papan kekunci Bluetooth semasa permulaan, sama seperti anda tidak boleh menggunakan papan kekunci Bluetooth untuk memasuki BIOS pada PC. Gunakan papan kekunci dengan kabel atau dongle 2.4GHz. Lihat [Memasang Omarchy](02-getting-started.md).

### Windows hilang daripada menu but

Jalankan `omarchy boot backend` untuk melihat pemuat but yang anda miliki. Dengan `systemd-boot`, tahan `Space` semasa komputer bermula untuk menunjukkan menu, dan jika Windows tidak disenaraikan, pilih Windows Boot Manager daripada menu but komputer anda sendiri sebaliknya. Dengan `limine`, jalankan `limine-scan` untuk menambah Windows. Lihat [dwi but](04-dual-boot-install.md#choosing-your-os-at-boot).

### Windows meminta kunci pemulihan BitLocker

Itu berlaku apabila Windows dengan BitLocker dimulakan daripada menu but Omarchy. Mulakannya daripada menu but komputer anda sendiri sebaliknya. Lihat [dwi but](04-dual-boot-install.md#turning-bitlocker-back-on).

### Persediaan Secure Boot gagal atau melaporkan ralat

Lihat [jadual penyelesaian masalah Secure Boot](49-security.md#troubleshooting).

## Kemas Kini

### Sesuatu kemas kini merosakkan sistem saya

Kembali kepada snapshot yang diambil sejurus sebelum kemas kini: lihat [snapshot sistem](48-system-snapshots.md). Jika itu tidak menyelesaikannya, jalankan `omarchy debug`, pilih _Muat naik log_, dan kongsi pautan tersebut dalam #omarchy-help di [Discord](https://omarchy.org/discord). Sebagai jalan terakhir, `omarchy reinstall` memasang semula setiap pakej dan konfigurasi lalai, dan menimpa perubahan konfigurasi anda sendiri. Lihat [menetapkan semula kepada lalai](44-dotfiles.md#resetting-to-the-defaults).

## Log Masuk

### Kata laluan saya ditolak semasa log masuk atau sudo

Anda mungkin telah menaipnya dengan salah sepuluh kali dan telah dikunci keluar. Kunci keluar itu akan tamat dengan sendirinya selepas dua minit.

Jika anda mempunyai akaun pentadbir lain, tekan `Ctrl + Alt + F2` untuk log masuk kepadanya pada konsol teks dan jalankan `sudo faillock --reset --user <your-username>`. Jika tidak, tunggu kunci keluar itu tamat sebelum mencuba lagi.

### Kata laluan saya diterima, tetapi saya kembali ke skrin log masuk

Fail persekitaran sesi yang rosak boleh menghalang desktop daripada bermula walaupun kata laluan anda betul. Perkara ini amat wajar diperiksa selepas mengedit `~/.config/uwsm/env.d/`.

Tekan `Ctrl + Alt + F2`, log masuk dengan nama pengguna dan kata laluan biasa anda, dan periksa jurnal pengguna bagi but semasa:

```bash
journalctl -b -t omarchy-session --no-pager
journalctl --user -b -u omarchy-hyprland.service --no-pager
```

Cari ralat yang menamakan salah satu fail persekitaran anda dan alihkan fail tersebut keluar daripada `env.d` sebelum mencuba log masuk semula. Sebagai contoh, jika ralat itu menamakan `99-custom`:

```bash
mkdir -p ~/.config/uwsm/disabled
mv -i ~/.config/uwsm/env.d/99-custom ~/.config/uwsm/disabled/
```

Ralat maut semasa sesuatu override berjalan boleh menghalang desktop daripada bermula. Pengembalian semula snapshot sistem membiarkan fail-fail ini dalam `/home` seperti sedia ada.

Sebaik sahaja anda boleh log masuk, baiki salinan yang disimpan sebelum mengalihkannya kembali. `bash -n` menangkap ralat sintaks tanpa menjalankan fail tersebut. Pastikan terminal yang berfungsi terus terbuka semasa menguji perubahan.

### Desktop tidak mahu bermula, atau mesin mempunyai memori yang terlalu sedikit untuknya

Tiny ialah Omarchy dengan segala-galanya kecuali pengurus tetingkap dibuang. Anda mendapat Hyprland dengan kekunci pintas anda dan tetingkap sebenar, bar status kecil dengan ruang kerja, jam, dan bateri, serta pelancar kecil pada `Super + Space` yang membuka aplikasi dan but semula atau mematikan komputer. Bar atas, panel, pemberitahuan, dan animasi kekal dimatikan.

Anda mungkin memerlukannya dalam dua keadaan: sebagai jalan untuk masuk semula apabila desktop penuh tidak mahu bermula, atau untuk menjalankan mesin dengan memori yang sangat sedikit (komputer riba 2 GB, Raspberry Pi) atau mesin yang patut memberikan semua memorinya kepada satu tugas, seperti model tempatan.

Untuk masuk bagi satu but, apabila desktop rosak:

1. Tampilkan menu but semasa komputer bermula. Pada systemd-boot, tahan `Space`. Pada Limine, tekan sebarang kekunci sebaik sahaja ia muncul. (`omarchy boot backend` telah memberitahu anda yang mana satu anda miliki, sewaktu semuanya masih berfungsi; jika anda tidak tahu, cuba kedua-duanya.)
2. Pada systemd-boot, pilih _Tiny Omarchy_. Pada Limine, tekan `e` pada entri Omarchy dan tambah `omarchy.tiny` pada hujung baris arahan kernel.
3. Log masuk, buka terminal, dan baiki apa yang rosak. But seterusnya akan menjadi desktop penuh semula.

Untuk kekal dalam Tiny sehingga anda menyatakan sebaliknya:

1. Buka menu Sistem (`Super + Escape`), tahan `Ctrl`, dan _But Semula_ bertukar menjadi _But Semula ke Tiny_. Atau jalankan `omarchy system tiny on`.
2. Untuk kembali, jalankan `omarchy system tiny off`, yang akan but semula ke desktop penuh.

`omarchy system tiny status` memberitahu anda yang mana satu anda sedang gunakan dan yang mana satu akan digunakan pada but seterusnya.

Beberapa perkara berfungsi secara berbeza dalam Tiny, kerana bahagian yang biasanya melakukannya tidak berjalan:

- Mengunci dengan `Super + Ctrl + L`, menutup penutup, atau menggantung akan log keluar anda ke skrin log masuk. Tiada apa-apa yang mengunci apabila mesin dibiarkan melahu, tetapi pada komputer riba skrin akan dimatikan selepas sepuluh minit tanpa menaip atau menggerakkan penunjuk (menatal, mengklik atau menyentuh sahaja tidak dikira), dan sebarang kekunci akan menghidupkannya semula. Video dan permainan mengekalkannya hidup.
- Tiada pemberitahuan.
- Wi-Fi dan Bluetooth disediakan dari terminal: `nmtui` untuk Wi-Fi, dan `omarchy bluetooth start` untuk menghidupkan Bluetooth sebelum anda menggunakan `omarchy bluetooth`.
- Apa-apa sahaja yang biasanya akan memaparkan gesaan kata laluan memerlukan `sudo` dalam terminal sebaliknya.
- Tema ditukar dengan `omarchy theme set`.

## Papan Kekunci dan Paparan

### Semua kekunci pintas Super saya berhenti berfungsi

Pada sesetengah komputer riba ASUS ROG dan TUF, `Fn + Super` ialah kord yang mudah terlepas pandang yang menogol kunci kekunci Windows perisian tegar (dimaksudkan untuk permainan supaya anda tidak meninggalkan permainan secara tidak sengaja). Tiada apa-apa pada skrin yang memberitahu anda ia telah berlaku. Semasa kunci itu hidup, Super tidak mengeluarkan apa-apa langsung, jadi setiap kekunci pintas Omarchy yang menggunakan Super terus berhenti, dan ia kelihatan seperti Hyprland yang rosak.

Tekan `Fn + Super` sekali sebelum anda mengorek `~/.config/hypr/`, dan jika itu tidak mengembalikan Super, tekannya sekali lagi supaya anda tidak membiarkan kunci itu hidup. Ini bukan Fn-lock, yang hanya mengubah apa yang dilakukan oleh baris kekunci F.

### Sesetengah aplikasi terlalu besar atau terlalu kecil pada paparan saya

Aplikasi GTK dan X11 berkongsi satu skala merentas semua paparan. Dengan beberapa skrin disambungkan, aplikasi boleh kelihatan kecil pada skrin yang lebih padat. Jika aplikasi terlalu besar, periksa override `GDK_SCALE` dalam `~/.config/hypr/monitors.lua`. Pilih skala untuk paparan anda dalam panel paparan (`Super + Ctrl + D`) dan mulakan semula aplikasi yang terjejas. Lihat [monitor](34-monitors.md#when-some-apps-come-out-oversized).

Untuk Spotify, anda boleh menggunakan `Ctrl + Minus` untuk mengecilkan UI (dan `Ctrl + Plus` untuk menjadikannya lebih besar).

## Perkakasan

### Adakah semua perkakasan saya berfungsi?

Jalankan `omarchy rollcall` dalam terminal. Ia memeriksa perkara-perkara yang cenderung hilang pada perkakasan baharu atau luar biasa, dan menyatakan lulus, gagal, atau langkau untuk setiap satu, bersama sebabnya:

| Semakan | Lulus apabila |
| --- | --- |
| `wifi` | Penyesuai Wi-Fi mempunyai pemacu dan NetworkManager boleh menggunakannya |
| `bluetooth` | Pengawal Bluetooth mempunyai pemacu dan dihidupkan |
| `audio-output` | Pembesar suara atau fon kepala dapat dicapai oleh sistem bunyi |
| `audio-input` | Mikrofon terbina dalam juga begitu (komputer riba) |
| `panel` | Skrin terbina dalam disambungkan (komputer riba) |
| `backlight` | Kecerahan skrin terbina dalam boleh ditetapkan (komputer riba) |
| `touchpad` | Pad sentuh terbina dalam dikesan (komputer riba) |
| `graphics` | Desktop dilukis oleh GPU, bukan CPU |
| `battery` | Caj dan kesihatan bateri boleh dibaca |
| `services` | Tiada perkhidmatan sistem yang gagal |

Perkakasan yang mesin anda tidak miliki akan dilangkau, begitu juga radio yang anda matikan sendiri. Perkakasan yang ada tanpa pemacu yang berfungsi ialah kegagalan.

Namakan semakan untuk menjalankan hanya sebahagian, seperti `omarchy rollcall wifi bluetooth`. Ia tidak mengubah apa-apa dan tidak memerlukan kata laluan.

Laporan itu tidak menyertakan apa-apa yang peribadi, seperti nama rangkaian, nombor siri, dan nama pengguna anda, jadi anda boleh menampalnya terus ke dalam [isu GitHub](https://github.com/omacom/omarchy/issues) atau #omarchy-help di Discord.

### Wi-Fi, Bluetooth, audio, atau pad sentuh tiba-tiba berhenti berfungsi

Sebelum anda but semula, cuba mulakan semula bahagian yang bermasalah itu sendiri. _Kemas Kini > Perkakasan_ dalam menu Omarchy (`Super + Space`) mempunyai Wi-Fi, Bluetooth, Audio, dan Pad Sentuh, dan memuat semula salah satu daripadanya menyelesaikan kebanyakan situasi "ia berfungsi lima minit yang lalu": set kepala Bluetooth yang tidak mahu menyambung semula, pad sentuh yang mati selepas digantung, bunyi yang hilang apabila anda mencabut monitor.

### Pembesar suara luaran saya tidak mengeluarkan bunyi

Mungkin kerana ia tidak ditetapkan sebagai output utama. Klik ikon pembesar suara di sebelah kanan bar atas, dan ia akan membuka panel kelantangan di mana anda boleh memilih peranti output (dan mencampurkan kelantangan setiap aplikasi juga).

### Bunyi pembesar suara komputer riba saya kedengaran pelik

Pada sesetengah komputer riba, Omarchy secara automatik menggunakan penalaan pembesar suara yang membetulkan tindak balas frekuensi pembesar suara terbina dalam. `omarchy audio tuning status` memberitahu anda sama ada satu penalaan aktif pada mesin anda, dan `omarchy audio tuning off` mematikannya jika anda lebih suka mendengar pembesar suara dalam keadaan asal.

### Gantung atau hibernasi tidak berfungsi dengan pasti

Tidak semua perkakasan tidur dengan baik. Anda boleh menyembunyikan gantung dengan `omarchy toggle suspend` dan mengalih keluar hibernasi dengan `omarchy hibernation remove`. Lihat [kuasa, tidur dan hibernasi](37-system-sleep.md).

### Kamera pada Intel Mac saya tidak muncul

Perisian tegarnya dimuat turun sebaik sahaja Mac telah berada dalam talian. Lihat [kamera FaceTime HD](05-mac-support.md#the-facetime-hd-camera).

## Aplikasi

### Gesaan kebenaran 1Password untuk ejen SSH atau CLI tidak muncul

Terdapat dua sebab yang mungkin:

1. Pecutan perkakasan dimatikan. Agar gesaan kelulusan yang kaya itu muncul, _Tetapan > Lanjutan > Use Hardware Acceleration_ mesti dihidupkan dalam 1Password. Ini memerlukan but semula untuk mula berfungsi.
2. Anda belum melancarkan 1Password sejak but. Mulakannya, dan gesaan akan muncul.

![Tetapan Lanjutan 1Password dengan Use Hardware Acceleration ditandakan](images/troubleshooting-1password.webp)
