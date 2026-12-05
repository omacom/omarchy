# Penyelesaian Masalah

Bab ini untuk apabila ada sesuatu yang rosak. Cari gejala anda di bawah. Untuk soalan "bagaimana saya...", lihat [Soalan Lazim](51-faq.md).

Jika masalah anda tiada di sini, jalankan `omarchy debug` dalam terminal. Pilih _Muat naik log_ dan kongsi pautan tersebut dalam #omarchy-help di [Discord](https://omarchy.org/discord). Jika anda di luar talian, pilih _Simpan dalam direktori semasa_ dan kongsi log itu apabila anda kembali dalam talian.

## Pemasangan dan permulaan

### Pemacu USB tidak dapat dibut

Matikan **Secure Boot** dalam tetapan UEFI anda (skrin persediaan firmware, juga dipanggil BIOS) sebelum membun pemacu tersebut, tetapi biarkan **TPM 2.0** dihidupkan. Pemasang tidak dapat dimulakan dengan Secure Boot dihidupkan. Anda [menyediakan Secure Boot](49-security.md#secure-boot) semula sebaik sahaja Omarchy dipasang. Lihat [Memasang Omarchy](02-getting-started.md).

### Saya tidak dapat menaip kata laluan cakera semasa permulaan

Anda mungkin menggunakan papan kekunci Bluetooth. Kata laluan cakera tidak dapat dimasukkan melaluinya semasa permulaan, sama seperti anda tidak dapat menggunakan papan kekunci Bluetooth untuk memasuki BIOS pada PC. Gunakan papan kekunci dengan kabel atau dongle 2.4GHz. Lihat [Memasang Omarchy](02-getting-started.md).

### Windows telah hilang daripada menu but

Jalankan `omarchy boot backend` untuk melihat bootloader yang anda miliki. Dengan `systemd-boot`, tahan `Space` semasa komputer dimulakan untuk menunjukkan menu, dan jika Windows tiada dalam senarai, pilih Windows Boot Manager daripada menu but komputer anda sendiri sebaliknya. Dengan `limine`, jalankan `limine-scan` untuk menambah Windows. Lihat [but dwi](04-dual-boot-install.md#choosing-your-os-at-boot).

### Windows meminta kunci pemulihan BitLocker

Itu berlaku apabila Windows dengan BitLocker dimulakan daripada menu but Omarchy. Mulakannya daripada menu but komputer anda sendiri sebaliknya. Lihat [but dwi](04-dual-boot-install.md#turning-bitlocker-back-on).

### Persediaan Secure Boot gagal atau melaporkan ralat

Lihat [jadual penyelesaian masalah Secure Boot](49-security.md#troubleshooting).

## Kemas Kini

### Kemas kini telah merosakkan sistem saya

Kembali kepada snapshot yang diambil sejurus sebelum kemas kini: lihat [snapshot sistem](48-system-snapshots.md). Jika itu tidak membaikinya, jalankan `omarchy debug`, pilih _Muat naik log_, dan kongsi pautan tersebut dalam #omarchy-help di [Discord](https://omarchy.org/discord). Sebagai jalan terakhir, `omarchy reinstall` memasang semula setiap pakej dan konfigurasi lalai, dan menimpa perubahan konfigurasi anda sendiri. Lihat [menetapkan semula kepada lalai](44-dotfiles.md#resetting-to-the-defaults).

## Log masuk

### Kata laluan saya ditolak semasa log masuk atau sudo

Anda mungkin telah menaipnya dengan salah sepuluh kali dan telah dikunci keluar. Penguncian itu akan hilang dengan sendiri selepas dua minit.

Jika anda mempunyai akaun pentadbir lain, tekan `Ctrl + Alt + F2` untuk log masuk kepadanya pada konsol teks dan jalankan `sudo faillock --reset --user <your-username>`. Jika tidak, tunggu penguncian itu hilang sebelum mencuba lagi.

### Kata laluan saya diterima, tetapi saya kembali ke skrin log masuk

Fail persekitaran sesi yang rosak boleh menghalang desktop daripada dimulakan walaupun kata laluan anda betul. Ini amat wajar diperiksa selepas menyunting `~/.config/uwsm/env.d/`.

Tekan `Ctrl + Alt + F2`, log masuk dengan nama pengguna dan kata laluan biasa anda, dan periksa jurnal pengguna bagi but semasa:

```bash
journalctl --user -b -t uwsm_env-preloader --no-pager
```

Cari ralat yang menamakan salah satu fail persekitaran anda, seperti `bad substitution`, sejurus sebelum mesej bahawa tanda output env tidak ditemui. Alihkan fail itu keluar dari `env.d` sebelum mencuba log masuk semula. Contohnya, jika ralat menamakan `99-custom`:

```bash
mkdir -p ~/.config/uwsm/disabled
mv -i ~/.config/uwsm/env.d/99-custom ~/.config/uwsm/disabled/
```

UWSM, pengurus sesi yang memulakan desktop, melangkau fail yang mempunyai ralat sintaks, tetapi ralat fatal yang hanya muncul semasa fail dijalankan, seperti `bad substitution`, masih boleh menghalang desktop daripada dimulakan. Pengembalian snapshot sistem tidak membaiki fail-fail ini, kerana `/home` tidak dikembalikan.

Sebaik sahaja anda dapat log masuk, baiki salinan yang disimpan sebelum mengalihkannya kembali. `sh -n` menangkap ralat sintaks tanpa menjalankan fail, tetapi tidak dapat menangkap setiap ralat yang berlaku apabila fail itu disumberkan. Pastikan terminal yang berfungsi kekal terbuka semasa menguji perubahan.

### Desktop tidak dapat dimulakan, atau mesin mempunyai memori yang terlalu sedikit untuknya

Tiny ialah Omarchy dengan segala-galanya kecuali pengurus tetingkap dibuang. Anda mendapat Hyprland dengan kekunci pintas anda dan tetingkap sebenar, bar status kecil dengan ruang kerja, jam, dan bateri, serta pelancar kecil pada `Super + Space` yang membuka aplikasi dan membun semula atau mematikan mesin. Bar atas, panel, pemberitahuan, dan animasi kekal dimatikan.

Anda memerlukannya dalam dua keadaan: sebagai jalan untuk masuk semula apabila desktop penuh tidak dapat dimulakan, atau untuk menjalankan mesin dengan memori yang sangat sedikit (komputer riba 2 GB, Raspberry Pi) atau mesin yang sepatutnya memberikan semua memorinya kepada satu tugas, seperti model tempatan.

Untuk masuk untuk satu but, apabila desktop rosak:

1. Paparkan menu but semasa komputer dimulakan. Pada systemd-boot, tahan `Space`. Pada Limine, tekan sebarang kekunci sebaik sahaja ia muncul. (`omarchy boot backend` telah memberitahu anda yang mana satu anda miliki, semasa keadaan masih berfungsi; jika anda tidak tahu, cuba kedua-duanya.)
2. Pada systemd-boot, pilih _Tiny Omarchy_. Pada Limine, tekan `e` pada entri Omarchy dan tambah `omarchy.tiny` pada hujung baris arahan kernel.
3. Log masuk, buka terminal, dan baiki apa yang rosak. But seterusnya ialah desktop penuh semula.

Untuk kekal dalam Tiny sehingga anda menyatakan sebaliknya:

1. Buka menu Sistem (`Super + Escape`), tahan `Ctrl`, dan _But Semula_ bertukar menjadi _But Semula ke Tiny_. Atau jalankan `omarchy system tiny on`.
2. Untuk kembali, jalankan `omarchy system tiny off`, yang membun semula ke desktop penuh.

`omarchy system tiny status` memberitahu anda mod mana yang sedang anda gunakan dan mod mana yang akan digunakan pada but seterusnya.

Beberapa perkara berfungsi secara berbeza dalam Tiny, kerana bahagian yang biasanya melakukannya tidak berjalan:

- Mengunci dengan `Super + Ctrl + L`, menutup penutup, atau menggantung akan melog keluar anda ke skrin log masuk. Tiada apa-apa yang mengunci apabila mesin dibiarkan melahu, tetapi pada komputer riba skrin akan dimatikan selepas sepuluh minit tanpa menaip atau menggerakkan penuding (menatal, mengklik atau menyentuh sahaja tidak dikira), dan sebarang kekunci akan menghidupkannya semula. Video dan permainan mengekalkannya menyala.
- Tiada pemberitahuan.
- Wi-Fi dan Bluetooth disediakan dari terminal: `nmtui` untuk Wi-Fi, dan `omarchy bluetooth start` untuk menghidupkan Bluetooth sebelum anda menggunakan `omarchy bluetooth`.
- Apa-apa sahaja yang biasanya akan memaparkan gesaan kata laluan sebaliknya memerlukan `sudo` dalam terminal.
- Tema ditukar dengan `omarchy theme set`.

## Papan kekunci dan paparan

### Semua kekunci pintas Super saya berhenti berfungsi

Pada sesetengah komputer riba ASUS ROG dan TUF, `Fn + Super` ialah kord yang mudah terlepas pandang yang menogol kunci kekunci Windows firmware (bertujuan untuk permainan supaya anda tidak meninggalkan permainan secara tidak sengaja). Tiada apa-apa pada skrin yang memberitahu anda ia telah berlaku. Semasa kunci itu dihidupkan, Super tidak mengeluarkan apa-apa langsung, jadi setiap kekunci pintas Omarchy yang menggunakan Super berhenti begitu sahaja, dan ia kelihatan seperti Hyprland yang rosak.

Tekan `Fn + Super` sekali sebelum anda menyelidik `~/.config/hypr/`, dan jika itu tidak mengembalikan Super, tekannya sekali lagi supaya anda tidak membiarkan kunci itu terpasang. Ini bukan Fn-lock, yang hanya menukar fungsi baris kekunci F.

### Sesetengah aplikasi kelihatan sangat besar pada paparan saya

Aplikasi GTK dan X11 pada mulanya dilukis untuk paparan 2x. Jika anda menggunakan paparan 1x, pilih 1x untuknya dalam panel paparan (`Super + Ctrl + D`), kemudian mulakan semula mana-mana aplikasi yang bersaiz berlebihan. Lihat [monitor](34-monitors.md#when-some-apps-come-out-oversized).

Untuk Spotify, anda boleh menggunakan `Ctrl + Minus` untuk mengecilkan UI (dan `Ctrl + Plus` untuk membesarkannya).

## Perkakasan

### Adakah semua perkakasan saya berfungsi?

Jalankan `omarchy rollcall` dalam terminal. Ia memeriksa perkara-perkara yang cenderung hilang pada perkakasan baharu atau luar biasa, dan menyatakan lulus, gagal, atau langkau bagi setiap satu, bersama sebabnya:

| Pemeriksaan | Lulus apabila |
| --- | --- |
| `wifi` | Penyesuai Wi-Fi mempunyai pemacu dan NetworkManager boleh menggunakannya |
| `bluetooth` | Pengawal Bluetooth mempunyai pemacu dan dihidupkan |
| `audio-output` | Pembesar suara atau fon kepala mencapai sistem bunyi |
| `audio-input` | Mikrofon terbina dalam juga begitu (komputer riba) |
| `panel` | Skrin terbina dalam disambungkan (komputer riba) |
| `backlight` | Kecerahan skrin terbina dalam boleh ditetapkan (komputer riba) |
| `touchpad` | Pad sentuh terbina dalam dikesan (komputer riba) |
| `graphics` | Desktop dilukis oleh GPU, bukan CPU |
| `battery` | Cas dan kesihatan bateri boleh dibaca |
| `services` | Tiada perkhidmatan sistem yang gagal |

Perkakasan yang mesin anda tiada akan dilangkau, begitu juga radio yang anda matikan sendiri. Perkakasan yang ada tetapi tanpa pemacu yang berfungsi ialah kegagalan.

Namakan pemeriksaan untuk menjalankan hanya sesetengahnya, seperti `omarchy rollcall wifi bluetooth`. Ia tidak mengubah apa-apa dan tidak memerlukan kata laluan.

Laporan itu menyingkirkan apa-apa yang peribadi, seperti nama rangkaian, nombor siri, dan nama pengguna anda, jadi anda boleh menampalnya terus ke dalam [isu GitHub](https://github.com/omacom/omarchy/issues) atau #omarchy-help di Discord.

### Wi-Fi, Bluetooth, audio, atau pad sentuh tiba-tiba berhenti berfungsi

Sebelum anda membun semula, cuba mulakan semula bahagian yang bermasalah itu secara berasingan. _Kemas Kini > Perkakasan_ dalam menu Omarchy (`Super + Space`) mempunyai Wi-Fi, Bluetooth, Audio, dan Pad Sentuh, dan memuat semula salah satu daripadanya menyelesaikan kebanyakan situasi "ia berfungsi lima minit lepas": set kepala Bluetooth yang tidak mahu menyambung semula, pad sentuh yang mati selepas digantung, bunyi yang hilang apabila anda mencabut monitor.

### Pembesar suara luaran saya tidak berbunyi

Mungkin kerana ia tidak ditetapkan sebagai output utama. Klik ikon pembesar suara di sebelah kanan bar atas, dan ia akan membuka panel kelantangan di mana anda boleh memilih peranti output (dan menetapkan kelantangan bagi setiap aplikasi juga).

### Pembesar suara komputer riba saya kedengaran tidak betul

Pada sesetengah komputer riba, Omarchy secara automatik menggunakan penalaan pembesar suara yang membetulkan tindak balas frekuensi pembesar suara terbina dalam. `omarchy audio tuning status` memberitahu anda sama ada satu penalaan aktif pada mesin anda, dan `omarchy audio tuning off` mematikannya jika anda lebih suka mendengar pembesar suara sebagaimana asalnya.

### Gantung atau hibernasi tidak berfungsi dengan baik secara konsisten

Tidak semua perkakasan tidur dengan baik. Anda boleh menyembunyikan fungsi gantung dengan `omarchy toggle suspend` dan membuang hibernasi dengan `omarchy hibernation remove`. Lihat [kuasa, tidur dan hibernasi](37-system-sleep.md).

### Kamera pada Mac Intel saya tidak muncul

Firmware-nya dimuat turun sebaik sahaja Mac telah berada dalam talian. Lihat [kamera FaceTime HD](05-mac-support.md#the-facetime-hd-camera).

## Aplikasi

### Gesaan kebenaran 1Password untuk ejen SSH atau CLI tidak muncul

Terdapat dua sebab yang mungkin:

1. Pecutan perkakasan dimatikan. Agar gesaan kelulusan yang terperinci dipaparkan, _Tetapan > Lanjutan > Gunakan Pecutan Perkakasan_ mesti dihidupkan dalam 1Password. Ini memerlukan but semula untuk mula berfungsi.
2. Anda belum melancarkan 1Password sejak membun. Mulakannya, dan gesaan akan muncul.

![Tetapan Lanjutan 1Password dengan Gunakan Pecutan Perkakasan ditandakan](images/troubleshooting-1password.webp)
