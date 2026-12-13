# Penyelesaian Masalah

Bab ini untuk apabila ada sesuatu yang rosak. Cari gejala anda di bawah. Untuk soalan "bagaimana saya...", lihat [Soalan Lazim](51-faq.md).

Jika masalah anda tiada di sini, jalankan `omarchy debug` dalam terminal. Pilih _Upload log_ dan kongsi pautan dalam #omarchy-help di [Discord](https://omarchy.org/discord). Jika anda luar talian, pilih _Save in current directory_ dan kongsi log apabila anda kembali dalam talian.

## Pemasangan dan permulaan

### Pemacu USB tidak mahu but

Matikan **Secure Boot** dalam tetapan UEFI anda (skrin persediaan firmware, juga dipanggil BIOS) sebelum but pemacu tersebut, tetapi biarkan **TPM 2.0** hidup. Pemasang tidak boleh bermula dengan Secure Boot hidup. Anda [sediakan Secure Boot](49-security.md#secure-boot) semula setelah Omarchy dipasang. Lihat [Memasang Omarchy](02-getting-started.md).

### Saya tidak boleh menaip kata laluan cakera semasa permulaan

Anda mungkin menggunakan papan kekunci Bluetooth. Kata laluan cakera tidak boleh dimasukkan daripadanya semasa permulaan, sama seperti anda tidak boleh menggunakan papan kekunci Bluetooth untuk memasuki BIOS pada PC. Gunakan papan kekunci dengan kabel atau dongle 2.4GHz. Lihat [Memasang Omarchy](02-getting-started.md).

### Windows hilang daripada menu but

Jalankan `omarchy boot backend` untuk melihat bootloader yang anda miliki. Dengan `systemd-boot`, tahan `Space` semasa komputer bermula untuk menunjukkan menu, dan jika Windows tidak tersenarai, pilih Windows Boot Manager daripada menu but komputer anda sendiri sebaliknya. Dengan `limine`, jalankan `limine-scan` untuk menambah Windows. Lihat [but dwi](04-dual-boot-install.md#choosing-your-os-at-boot).

### Windows meminta kunci pemulihan BitLocker

Itu berlaku apabila Windows dengan BitLocker dimulakan daripada menu but Omarchy. Mulakannya daripada menu but komputer anda sendiri sebaliknya. Lihat [but dwi](04-dual-boot-install.md#turning-bitlocker-back-on).

### Persediaan Secure Boot gagal atau melaporkan ralat

Lihat [jadual penyelesaian masalah Secure Boot](49-security.md#troubleshooting).

## Kemas Kini

### Kemas kini merosakkan sistem saya

Kembali kepada snapshot yang diambil sejurus sebelum kemas kini: lihat [snapshot sistem](48-system-snapshots.md). Jika itu tidak membetulkannya, jalankan `omarchy debug`, pilih _Upload log_, dan kongsi pautan dalam #omarchy-help di [Discord](https://omarchy.org/discord). Sebagai pilihan terakhir, `omarchy reinstall` mengembalikan setiap pakej dan konfigurasi lalai, dan menimpa perubahan konfigurasi anda sendiri. Lihat [menetapkan semula kepada lalai](44-dotfiles.md#resetting-to-the-defaults).

## Log Masuk

### Kata laluan saya ditolak semasa log masuk atau sudo

Anda mungkin tersalah taip sepuluh kali dan dikunci keluar. Penguncian itu hilang sendiri selepas dua minit.

Jika anda mempunyai akaun pentadbir lain, tekan `Ctrl + Alt + F2` untuk log masuk kepadanya di konsol teks dan jalankan `sudo faillock --reset --user <your-username>`. Jika tidak, tunggu penguncian hilang sebelum cuba semula.

### Kata laluan saya diterima, tetapi saya kembali ke skrin log masuk

Fail persekitaran sesi yang rosak boleh menghalang desktop daripada bermula walaupun kata laluan anda betul. Ini amat patut diperiksa selepas menyunting `~/.config/uwsm/env.d/`.

Tekan `Ctrl + Alt + F2`, log masuk dengan nama pengguna dan kata laluan biasa anda, dan periksa jurnal pengguna but semasa:

```bash
journalctl -b -t omarchy-session --no-pager
journalctl --user -b -u omarchy-hyprland.service --no-pager
```

Cari ralat yang menamakan salah satu fail persekitaran anda dan alihkan fail itu keluar dari `env.d` sebelum cuba log masuk semula. Contohnya, jika ralat menamakan `99-custom`:

```bash
mkdir -p ~/.config/uwsm/disabled
mv -i ~/.config/uwsm/env.d/99-custom ~/.config/uwsm/disabled/
```

Ralat maut semasa penggantian berjalan boleh menghalang desktop daripada bermula. Pengembalian snapshot sistem meninggalkan fail ini dalam `/home` seperti sedia ada.

Setelah anda boleh log masuk, betulkan salinan yang disimpan sebelum mengalihkannya kembali. `bash -n` menangkap ralat sintaks tanpa menjalankan fail. Biarkan terminal yang berfungsi kekal terbuka semasa menguji perubahan.

### Desktop tidak mahu bermula, atau mesin mempunyai memori yang terlalu sedikit untuknya

Tiny ialah Omarchy dengan semua kecuali pengurus tetingkap dibuang. Anda mendapat Hyprland dengan kekunci pintas dan tetingkap sebenar anda, bar status kecil dengan ruang kerja, jam, dan bateri, dan pelancar kecil pada `Super + Space` yang membuka aplikasi dan but semula atau mematikan. Bar atas, panel, pemberitahuan, dan animasi kekal mati.

Anda mahukannya dalam dua kes: sebagai jalan kembali apabila desktop penuh tidak mahu muncul, atau untuk menjalankan mesin dengan memori yang sangat sedikit (laptop 2 GB, Raspberry Pi) atau mesin yang sepatutnya memberikan semua memorinya kepada satu tugas, seperti model tempatan.

Untuk masuk untuk satu but, apabila desktop rosak:

1. Tampilkan menu but semasa komputer bermula. Pada systemd-boot, tahan `Space`. Pada Limine, tekan sebarang kekunci sebaik sahaja ia muncul. (`omarchy boot backend` memberitahu anda yang mana satu anda miliki, semasa keadaan masih berfungsi; jika anda tidak tahu, cuba kedua-duanya.)
2. Pada systemd-boot, pilih _Tiny Omarchy_. Pada Limine, tekan `e` pada entri Omarchy dan tambah `omarchy.tiny` ke hujung baris arahan kernel.
3. Log masuk, buka terminal, dan betulkan apa yang rosak. But seterusnya ialah desktop penuh semula.

Untuk kekal dalam Tiny sehingga anda menyatakan sebaliknya:

1. Buka menu System (`Super + Escape`), tahan `Ctrl`, dan _Reboot_ bertukar menjadi _Reboot into Tiny_. Atau jalankan `omarchy system tiny on`.
2. Untuk kembali, jalankan `omarchy system tiny off`, yang but semula ke desktop penuh.

`omarchy system tiny status` memberitahu anda anda berada dalam yang mana satu dan yang mana satu but seterusnya.

Beberapa perkara berfungsi secara berbeza dalam Tiny, kerana bahagian yang biasanya melakukannya tidak berjalan:

- Mengunci dengan `Super + Ctrl + L`, menutup penutup, atau menggantung akan mengeluarkan anda ke skrin log masuk. Tiada apa-apa yang mengunci apabila mesin duduk melahu, tetapi pada laptop skrin akan mati selepas sepuluh minit tanpa menaip atau menggerakkan penunjuk (menatal, mengklik atau menyentuh sahaja tidak dikira), dan sebarang kekunci akan menghidupkannya semula. Video dan permainan mengekalkannya hidup.
- Tiada pemberitahuan.
- Wi-Fi dan Bluetooth disediakan dari terminal: `nmtui` untuk Wi-Fi, dan `omarchy bluetooth start` untuk menghidupkan Bluetooth sebelum anda menggunakan `omarchy bluetooth`.
- Apa-apa sahaja yang akan memaparkan gesaan kata laluan memerlukan `sudo` dalam terminal sebaliknya.
- Tema ditukar dengan `omarchy theme set`.

## Papan Kekunci dan paparan

### Semua kekunci pintas Super saya berhenti berfungsi

Pada sesetengah laptop ASUS ROG dan TUF, `Fn + Super` ialah kord yang mudah terlepas pandang yang menogol kunci kekunci Windows firmware (dimaksudkan untuk permainan supaya anda tidak meninggalkan permainan secara tidak sengaja). Tiada apa-apa pada skrin memberitahu anda ia berlaku. Semasa kunci itu hidup, Super tidak mengeluarkan apa-apa langsung, jadi setiap kekunci pintas Omarchy yang menggunakan Super berhenti begitu sahaja, dan ia kelihatan seperti Hyprland yang rosak.

Tekan `Fn + Super` sekali sebelum anda menggali ke dalam `~/.config/hypr/`, dan jika itu tidak mengembalikan Super, tekannya lagi supaya anda tidak meninggalkan kunci itu hidup. Ini bukan Fn-lock, yang hanya mengubah fungsi baris kekunci F.

### Sesetengah aplikasi sangat besar pada paparan saya

Aplikasi GTK dan X11 pada mulanya dilukis untuk paparan 2x. Jika anda menggunakan paparan 1x, pilih 1x untuknya dalam panel paparan (`Super + Ctrl + D`), kemudian mulakan semula mana-mana aplikasi yang bersaiz besar. Lihat [pemantau](34-monitors.md#when-some-apps-come-out-oversized).

Untuk Spotify, anda boleh menggunakan `Ctrl + Minus` untuk mengecilkan UI (dan `Ctrl + Plus` untuk membesarkannya).

## Perkakasan

### Adakah semua perkakasan saya berfungsi?

Jalankan `omarchy rollcall` dalam terminal. Ia memeriksa perkara yang cenderung hilang pada perkakasan baharu atau luar biasa, dan menyatakan lulus, gagal, atau langkau untuk setiap satu, dengan sebabnya:

| Pemeriksaan | Lulus apabila |
| --- | --- |
| `wifi` | Penyesuai Wi-Fi mempunyai pemacu dan NetworkManager boleh menggunakannya |
| `bluetooth` | Pengawal Bluetooth mempunyai pemacu dan berkuasa |
| `audio-output` | Pembesar suara atau fon kepala mencapai sistem bunyi |
| `audio-input` | Mikrofon terbina dalam juga begitu (laptop) |
| `panel` | Skrin terbina dalam disambungkan (laptop) |
| `backlight` | Kecerahan skrin terbina dalam boleh ditetapkan (laptop) |
| `touchpad` | Pad sentuh terbina dalam dikesan (laptop) |
| `graphics` | Desktop dilukis oleh GPU, bukan CPU |
| `battery` | Cas dan kesihatan bateri boleh dibaca |
| `services` | Tiada perkhidmatan sistem yang gagal |

Perkakasan yang mesin anda tidak miliki dilangkau, begitu juga radio yang anda matikan sendiri. Perkakasan yang ada di situ tanpa pemacu yang berfungsi ialah kegagalan.

Namakan pemeriksaan untuk menjalankan hanya sesetengah, seperti `omarchy rollcall wifi bluetooth`. Ia tidak mengubah apa-apa dan tidak memerlukan kata laluan.

Laporan itu meninggalkan apa-apa yang peribadi, seperti nama rangkaian, nombor siri, dan nama pengguna anda, jadi anda boleh menampalnya terus ke dalam [isu GitHub](https://github.com/omacom/omarchy/issues) atau #omarchy-help di Discord.

### Wi-Fi, Bluetooth, audio, atau pad jejak tiba-tiba berhenti berfungsi

Sebelum anda but semula, cuba mulakan semula bahagian yang bermasalah itu sendiri. _Update > Hardware_ dalam menu Omarchy (`Super + Space`) mempunyai Wi-Fi, Bluetooth, Audio, dan Trackpad, dan memuat semula salah satu daripadanya menyelesaikan majoriti situasi "ia berfungsi lima minit lepas": set kepala Bluetooth yang tidak mahu menyambung semula, pad jejak yang mati selepas penggantungan, bunyi yang hilang apabila anda mencabut monitor.

### Pembesar suara luaran saya tidak berbunyi

Mungkin kerana ia tidak ditetapkan sebagai output utama. Klik ikon pembesar suara di sebelah kanan bar atas, dan ia membuka panel kelantangan di mana anda boleh memilih peranti output (dan mencampurkan kelantangan setiap aplikasi juga).

### Pembesar suara laptop saya berbunyi pelik

Pada sesetengah laptop, Omarchy secara automatik menggunakan penalaan pembesar suara yang membetulkan tindak balas frekuensi pembesar suara terbina dalam. `omarchy audio tuning status` memberitahu anda sama ada satu aktif pada mesin anda, dan `omarchy audio tuning off` mematikannya jika anda lebih suka mendengar pembesar suara secara mentah.

### Penggantungan atau hibernasi tidak berfungsi dengan boleh dipercayai

Tidak semua perkakasan tidur dengan baik. Anda boleh menyembunyikan penggantungan dengan `omarchy toggle suspend` dan membuang hibernasi dengan `omarchy hibernation remove`. Lihat [kuasa, tidur dan hibernasi](37-system-sleep.md).

### Kamera pada Mac Intel saya tidak muncul

Firmwarenya dimuat turun setelah Mac berada dalam talian. Lihat [kamera FaceTime HD](05-mac-support.md#the-facetime-hd-camera).

## Aplikasi

### Gesaan kebenaran 1Password untuk ejen SSH atau CLI tidak muncul

Terdapat dua sebab yang mungkin:

1. Pecutan perkakasan mati. Agar gesaan kelulusan yang kaya muncul, _Settings > Advanced > Use Hardware Acceleration_ mesti dihidupkan dalam 1Password. Ini memerlukan but semula untuk mula berfungsi.
2. Anda belum melancarkan 1Password sejak but. Mulakannya, dan gesaan akan muncul.

![Tetapan Advanced 1Password dengan Use Hardware Acceleration ditanda](images/troubleshooting-1password.webp)
