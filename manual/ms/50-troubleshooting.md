# Penyelesaian Masalah

Bab ini untuk apabila ada sesuatu yang rosak. Cari simptom anda di bawah. Untuk soalan "bagaimana saya...", lihat [Soalan Lazim](51-faq.md).

Jika masalah anda tiada di sini, jalankan `omarchy debug` dalam terminal. Pilih _Upload log_ dan kongsi pautan tersebut dalam #omarchy-help di [Discord](https://omarchy.org/discord). Jika anda luar talian, pilih _Save in current directory_ dan kongsi log itu apabila anda kembali dalam talian.

## Pemasangan dan permulaan

### Pemacu USB tidak dapat dibut

Matikan **Secure Boot** dalam tetapan UEFI anda (skrin persediaan firmware, juga dipanggil BIOS) sebelum membut pemacu USB itu, tetapi biarkan **TPM 2.0** hidup. Pemasang tidak dapat dimulakan dengan Secure Boot hidup. Anda [menyediakan Secure Boot](49-security.md#secure-boot) semula sebaik sahaja Omarchy dipasang. Lihat [Memasang Omarchy](02-getting-started.md).

### Saya tidak dapat menaip kata laluan cakera semasa permulaan

Anda mungkin menggunakan papan kekunci Bluetooth. Kata laluan cakera tidak dapat dimasukkan daripadanya semasa permulaan, sama seperti anda tidak dapat menggunakan papan kekunci Bluetooth untuk memasuki BIOS pada PC. Gunakan papan kekunci dengan kabel atau dongle 2.4GHz. Lihat [Memasang Omarchy](02-getting-started.md).

### Windows hilang daripada menu but

Jalankan `omarchy boot backend` untuk melihat pemuat but yang anda gunakan. Dengan `systemd-boot`, tahan `Space` semasa komputer dimulakan untuk menunjukkan menu, dan jika Windows tidak disenaraikan, pilih Windows Boot Manager daripada menu but komputer anda sendiri sebaliknya. Dengan `limine`, jalankan `limine-scan` untuk menambah Windows. Lihat [but dwi](04-dual-boot-install.md#choosing-your-os-at-boot).

### Windows meminta kunci pemulihan BitLocker

Itu berlaku apabila Windows dengan BitLocker dimulakan daripada menu but Omarchy. Mulakannya daripada menu but komputer anda sendiri sebaliknya. Lihat [but dwi](04-dual-boot-install.md#turning-bitlocker-back-on).

### Persediaan Secure Boot gagal atau melaporkan ralat

Lihat [jadual penyelesaian masalah Secure Boot](49-security.md#troubleshooting).

## Kemas kini

### Kemas kini telah merosakkan sistem saya

Kembali ke snapshot yang diambil sejurus sebelum kemas kini: lihat [snapshot sistem](48-system-snapshots.md). Jika itu tidak membaikinya, jalankan `omarchy debug`, pilih _Upload log_, dan kongsi pautan tersebut dalam #omarchy-help di [Discord](https://omarchy.org/discord). Sebagai jalan terakhir, `omarchy reinstall` memulihkan setiap pakej dan konfigurasi lalai, dan menimpa perubahan konfigurasi anda sendiri. Lihat [menetapkan semula kepada lalai](44-dotfiles.md#resetting-to-the-defaults).

## Log masuk

### Kata laluan saya ditolak semasa log masuk atau sudo

Anda mungkin telah menaipnya dengan salah sepuluh kali dan telah dikunci keluar. Penguncian itu akan hilang dengan sendirinya selepas dua minit.

Jika anda mempunyai akaun pentadbir lain, tekan `Ctrl + Alt + F2` untuk log masuk ke akaun itu pada konsol teks dan jalankan `sudo faillock --reset --user <your-username>`. Jika tidak, tunggu penguncian itu hilang sebelum mencuba lagi.

### Kata laluan saya diterima, tetapi saya kembali ke skrin log masuk

Fail persekitaran sesi yang rosak boleh menghalang desktop daripada dimulakan walaupun kata laluan anda betul. Ini amat berbaloi untuk diperiksa selepas menyunting `~/.config/uwsm/env.d/`.

Tekan `Ctrl + Alt + F2`, log masuk dengan nama pengguna dan kata laluan biasa anda, dan periksa jurnal pengguna bagi but semasa:

```bash
journalctl --user -b -t uwsm_env-preloader --no-pager
```

Cari ralat yang menamakan salah satu fail persekitaran anda, seperti `bad substitution`, sejurus sebelum mesej bahawa tanda output env tidak ditemui. Alihkan fail itu keluar daripada `env.d` sebelum cuba log masuk semula. Sebagai contoh, jika ralat menamakan `99-custom`:

```bash
mkdir -p ~/.config/uwsm/disabled
mv -i ~/.config/uwsm/env.d/99-custom ~/.config/uwsm/disabled/
```

UWSM, pengurus sesi yang memulakan desktop, melangkau fail yang mempunyai ralat sintaks, tetapi ralat fatal yang hanya muncul semasa fail itu berjalan, seperti `bad substitution`, masih boleh menghalang desktop daripada dimulakan. Pengembalian semula snapshot sistem tidak membaiki fail-fail ini, kerana `/home` tidak dikembalikan.

Sebaik sahaja anda boleh log masuk, baiki salinan yang disimpan sebelum mengalihkannya kembali. `sh -n` mengesan ralat sintaks tanpa menjalankan fail itu, tetapi tidak dapat mengesan setiap ralat yang berlaku apabila ia disumberkan. Biarkan terminal yang berfungsi kekal terbuka semasa menguji perubahan.

### Desktop tidak mahu dimulakan, atau mesin mempunyai terlalu sedikit memori untuknya

Tiny ialah Omarchy dengan segala-galanya kecuali pengurus tetingkap dibuang. Anda mendapat Hyprland dengan kekunci pintas anda dan tetingkap sebenar, bar status kecil dengan ruang kerja, jam, dan bateri, serta pelancar kecil pada `Super + Space` yang membuka aplikasi dan membut semula atau mematikan komputer. Bar atas, panel, pemberitahuan, dan animasi kekal dimatikan.

Anda memerlukannya dalam dua keadaan: sebagai jalan untuk masuk semula apabila desktop penuh tidak mahu muncul, atau untuk menjalankan mesin dengan memori yang sangat sedikit (komputer riba 2 GB, Raspberry Pi) atau mesin yang sepatutnya memberikan semua memorinya kepada satu tugas, seperti model tempatan.

Untuk masuk bagi satu but, apabila desktop rosak:

1. Tampilkan menu but semasa komputer dimulakan. Pada systemd-boot, tahan `Space`. Pada Limine, tekan sebarang kekunci sebaik sahaja ia muncul. (`omarchy boot backend` telah memberitahu anda yang mana satu anda gunakan, semasa semuanya masih berfungsi; jika anda tidak tahu, cuba kedua-duanya.)
2. Pada systemd-boot, pilih _Tiny Omarchy_. Pada Limine, tekan `e` pada entri Omarchy dan tambah `omarchy.tiny` ke hujung baris arahan kernel.
3. Log masuk, buka terminal, dan baiki apa yang rosak. But seterusnya akan kembali kepada desktop penuh.

Untuk kekal dalam Tiny sehingga anda menyatakan sebaliknya:

1. Buka menu System (`Super + Escape`), tahan `Ctrl`, dan _Reboot_ bertukar menjadi _Reboot into Tiny_. Atau jalankan `omarchy system tiny on`.
2. Untuk kembali, jalankan `omarchy system tiny off`, yang membut semula ke desktop penuh.

`omarchy system tiny status` memberitahu anda mod yang mana anda sedang gunakan dan mod yang mana akan digunakan pada but seterusnya.

Beberapa perkara berfungsi secara berbeza dalam Tiny, kerana bahagian yang biasanya melakukannya tidak berjalan:

- Mengunci dengan `Super + Ctrl + L`, menutup penutup, atau menggantung akan melog keluar anda ke skrin log masuk. Tiada apa-apa yang terkunci apabila mesin dibiarkan melahu.
- Tiada pemberitahuan.
- Wi-Fi dan Bluetooth disediakan dari terminal: `nmtui` untuk Wi-Fi, dan `omarchy bluetooth start` untuk menghidupkan Bluetooth sebelum anda menggunakan `omarchy bluetooth`.
- Apa-apa sahaja yang biasanya akan memaparkan gesaan kata laluan memerlukan `sudo` dalam terminal sebaliknya.
- Tema ditukar dengan `omarchy theme set`.

## Papan kekunci dan paparan

### Semua kekunci pintas Super saya berhenti berfungsi

Pada sesetengah komputer riba ASUS ROG dan TUF, `Fn + Super` ialah kombinasi kekunci yang mudah terlepas pandang yang menogol kunci kekunci Windows firmware (dimaksudkan untuk permainan supaya anda tidak terkeluar daripada permainan secara tidak sengaja). Tiada apa-apa pada skrin yang memberitahu anda perkara itu telah berlaku. Semasa kunci itu hidup, Super tidak mengeluarkan apa-apa langsung, jadi setiap kekunci pintas Omarchy yang menggunakan Super hanya berhenti berfungsi, dan ia kelihatan seperti Hyprland telah rosak.

Tekan `Fn + Super` sekali sebelum anda menyelongkar `~/.config/hypr/`, dan jika itu tidak mengembalikan Super, tekannya sekali lagi supaya anda tidak membiarkan kunci itu hidup. Ini bukan Fn-lock, yang hanya mengubah fungsi baris kekunci F.

### Sesetengah aplikasi kelihatan sangat besar pada paparan saya

Aplikasi GTK dan X11 pada mulanya dilukis untuk paparan 2x. Jika anda menggunakan paparan 1x, pilih 1x untuknya dalam panel paparan (`Super + Ctrl + D`), kemudian mulakan semula mana-mana aplikasi yang terlalu besar. Lihat [monitor](34-monitors.md#when-some-apps-come-out-oversized).

Untuk Spotify, anda boleh menggunakan `Ctrl + Minus` untuk mengecilkan UI (dan `Ctrl + Plus` untuk membesarkannya).

## Perkakasan

### Adakah semua perkakasan saya berfungsi?

Jalankan `omarchy rollcall` dalam terminal. Ia memeriksa perkara yang cenderung hilang pada perkakasan baharu atau luar biasa, dan menyatakan lulus, gagal, atau langkau untuk setiap satu, bersama sebabnya:

| Pemeriksaan | Lulus apabila |
| --- | --- |
| `wifi` | Penyesuai Wi-Fi mempunyai pemacu dan NetworkManager boleh menggunakannya |
| `bluetooth` | Pengawal Bluetooth mempunyai pemacu dan dihidupkan |
| `audio-output` | Pembesar suara atau fon kepala mencapai sistem bunyi |
| `audio-input` | Mikrofon terbina dalam juga mencapai sistem bunyi (komputer riba) |
| `panel` | Skrin terbina dalam disambungkan (komputer riba) |
| `backlight` | Kecerahan skrin terbina dalam boleh ditetapkan (komputer riba) |
| `touchpad` | Pad sentuh terbina dalam dikesan (komputer riba) |
| `graphics` | Desktop dilukis oleh GPU, bukan CPU |
| `battery` | Caj dan kesihatan bateri boleh dibaca |
| `services` | Tiada perkhidmatan sistem yang gagal |

Perkakasan yang tiada pada mesin anda akan dilangkau, begitu juga radio yang anda matikan sendiri. Perkakasan yang ada tetapi tanpa pemacu yang berfungsi ialah kegagalan.

Namakan pemeriksaan untuk menjalankan hanya sesetengahnya, seperti `omarchy rollcall wifi bluetooth`. Ia tidak mengubah apa-apa dan tidak memerlukan kata laluan.

Laporan itu tidak menyertakan apa-apa yang peribadi, seperti nama rangkaian, nombor siri, dan nama pengguna anda, jadi anda boleh menampalnya terus ke dalam [isu GitHub](https://github.com/omacom/omarchy/issues) atau #omarchy-help di Discord.

### Wi-Fi, Bluetooth, audio, atau pad sentuh tiba-tiba berhenti berfungsi

Sebelum anda membut semula, cuba mulakan semula bahagian yang bermasalah itu secara berasingan. _Update > Hardware_ dalam menu Omarchy (`Super + Space`) mempunyai Wi-Fi, Bluetooth, Audio, dan Trackpad, dan memuat semula salah satu daripadanya menyelesaikan kebanyakan situasi "ia berfungsi lima minit yang lalu": set kepala Bluetooth yang tidak mahu menyambung semula, pad sentuh yang mati selepas penggantungan, bunyi yang hilang apabila anda mencabut monitor.

### Pembesar suara luaran saya tidak berbunyi

Mungkin kerana ia tidak ditetapkan sebagai output utama. Klik ikon pembesar suara di sebelah kanan bar atas, dan ia akan membuka panel kelantangan di mana anda boleh memilih peranti output (dan mencampurkan kelantangan mengikut aplikasi juga).

### Pembesar suara komputer riba saya berbunyi pelik

Pada sesetengah komputer riba, Omarchy secara automatik menggunakan penalaan pembesar suara yang membetulkan tindak balas frekuensi pembesar suara terbina dalam. `omarchy audio tuning status` memberitahu anda sama ada satu penalaan aktif pada mesin anda, dan `omarchy audio tuning off` mematikannya jika anda lebih suka mendengar pembesar suara itu secara mentah.

### Penggantungan atau hibernasi tidak berfungsi dengan pasti

Tidak semua perkakasan tidur dengan baik. Anda boleh menyembunyikan penggantungan dengan `omarchy toggle suspend` dan membuang hibernasi dengan `omarchy hibernation remove`. Lihat [kuasa, tidur dan hibernasi](37-system-sleep.md).

### Kamera pada Intel Mac saya tidak muncul

Firmwarenya dimuat turun sebaik sahaja Mac itu berada dalam talian. Lihat [kamera FaceTime HD](05-mac-support.md#the-facetime-hd-camera).

## Aplikasi

### Gesaan kebenaran 1Password untuk ejen SSH atau CLI tidak muncul

Terdapat dua sebab yang mungkin:

1. Pecutan perkakasan dimatikan. Agar gesaan kelulusan yang lengkap itu muncul, _Settings > Advanced > Use Hardware Acceleration_ mesti dihidupkan dalam 1Password. Ini memerlukan but semula untuk mula berfungsi.
2. Anda belum melancarkan 1Password sejak membut komputer. Mulakannya, dan gesaan itu akan muncul.

![Tetapan Advanced 1Password dengan Use Hardware Acceleration ditandakan](images/troubleshooting-1password.webp)
