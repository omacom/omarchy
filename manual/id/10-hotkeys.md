# Tombol Pintas

Ini adalah referensi untuk setiap tombol pintas yang disiapkan Omarchy. Anda tidak perlu menghafalnya: `Super + K` menampilkan semua tombol pintas utama di layar (`Super + Alt + K` untuk yang Tmux dan `Super + Ctrl + K` untuk yang Herdr). Jika Anda baru memulai, baca [jendela & ruang kerja](08-navigation.md) terlebih dahulu.

Super adalah tombol Windows di keyboard PC dan Command di keyboard Mac.

## Cara tombol pintas ditata

Setiap tombol pintas berada di sebuah bidang, ditentukan oleh modifier-nya, dan setiap bidang punya satu tugas. Itulah yang membuat tombol pintas tidak saling tercampur, dan itu berarti Anda biasanya bisa menebak di mana sesuatu berada.

| Bidang | Apa yang ada di sana | Contoh |
| --- | --- | --- |
| `Super + key` | Sistem: jendela, ruang kerja, tata letak, dan menu inti | `Super + Space` menu Omarchy, `Super + W` tutup jendela, `Super + F` layar penuh |
| `Super + Shift + key` | Aplikasi | `Super + Shift + B` browser, `Super + Shift + E` email, `Super + Shift + N` editor |
| `Super + Ctrl + key` | Panel dan menu sistem | `Super + Ctrl + A` audio, `Super + Ctrl + N` jaringan, `Super + Ctrl + C` menu tangkapan |
| `Super + Ctrl + Alt + key` | Tindakan cepat dan pemberitahuan | `Super + Ctrl + Alt + T` tampilkan waktu, `Super + Ctrl + Alt + B` baterai, `Super + Ctrl + Alt + C` tangkapan layar |

Menambahkan `Alt` ke tombol pintas memberi Anda varian dari hal yang sama, tidak pernah sesuatu yang tidak terkait:

- `Super + Shift + B` membuka browser; `Super + Shift + Alt + B` membuka jendela pribadi
- `Super + Shift + E` membuka email; `Super + Shift + Alt + E` memulai email baru
- `Super + F` masuk layar penuh; `Super + Alt + F` masuk lebar penuh
- `Super + Ctrl + C` membuka menu tangkapan; `Super + Ctrl + Alt + C` melewati menu dan mengambil tangkapan layar

Saat menambahkan tombol pintas:

1. Pilih bidang dari apa yang dilakukannya, lalu pilih tombolnya.
2. Jangan pindahkan tombol pintas yang sudah ada untuk memberi ruang. Temukan tombol bebas di bidang yang tepat.
3. Hanya gunakan `Alt` untuk varian dari tombol pintas tanpa itu.

Beberapa tombol pintas melanggar aturan ini karena memang praktis. `Shift` dengan panah atau `Tab` memindahkan atau membalikkan alih-alih membuka aplikasi, dan `Print`, tombol media, `Alt + Tab`, dan `Ctrl + Alt + Del` bekerja seperti di tempat lain pada umumnya. Itu pengecualian, bukan pola untuk ditiru.

Jika bawaan tidak cocok untuk Anda (misalnya Anda ingin `Super + Shift + S` untuk tangkapan layar seperti di Windows), ikat ulang di bawah _Setup > Keyboard > Keybindings_ di menu Omarchy.

## Navigasi

Lihat [jendela & ruang kerja](08-navigation.md) untuk penjelasan tentang ini.

### Menu dan bantuan

| Tombol Pintas | Fungsi |
| --- | --- |
| `Super + Space` | Menu Omarchy (aplikasi dan segala hal lainnya) |
| `Super + Alt + Space` | Kisi aplikasi |
| `Super + D` | Mulai atau berhenti berbicara dengan Omi (ucapkan "stop" untuk mengakhiri) |
| `Super + Escape` | Menu sistem (tangguhkan, mulai ulang, dll) |
| `Super + Ctrl + L` | Kunci komputer |
| `Super + K` | Tampilkan semua tombol pintas |
| `Super + Alt + K` | Tampilkan tombol pintas tmux |
| `Super + Ctrl + K` | Tampilkan tombol pintas herdr |
| `Super + I` | Ganti bahasa input (dengan lebih dari satu tata letak atau metode input) |
| `Super + Shift + I` | Ganti bahasa input kembali |

### Jendela dan fokus

| Tombol Pintas | Fungsi |
| --- | --- |
| `Super + W` or `Super + Q` | Tutup jendela |
| `Ctrl + Alt + Del` | Tutup semua jendela |
| `Super + M` | Minimalkan jendela ke dock |
| `Super + T` | Alihkan jendela antara tiling/mengambang |
| `Super + J` | Alihkan posisi jendela (horizontal/vertikal) |
| `Super + O` | Alihkan jendela pop ke sticky'n'floating |
| `Super + F` | Masuk layar penuh |
| `Super + Alt + F` | Masuk lebar penuh |
| `Super + Ctrl + F` | Masuk layar penuh di dalam jendela |
| `Super + Arrow` | Pindahkan fokus ke jendela ke arah panah, menyeberang ke monitor di sisi itu di tepi layar |
| `Super + Shift + Arrow` | Tukar jendela dengan jendela lain ke arah panah, termasuk yang ada di monitor di sisi itu |
| `Super + Left Mouse` | Seret jendela |
| `Super + Right Mouse` | Ubah ukuran jendela |
| `Alt + Tab` | Berpindah maju melalui jendela di ruang kerja aktif |
| `Alt + Shift + Tab` | Berpindah mundur melalui jendela di ruang kerja aktif |

### Tata Letak

| Tombol Pintas | Fungsi |
| --- | --- |
| `Super + L` | Berpindah melalui tata letak dwindle, floating, dan scrolling |
| `Super + Alt + L` | Berpindah melalui tata letak secara terbalik |

### Ruang Kerja

| Tombol Pintas | Fungsi |
| --- | --- |
| `Super + 1…9/0` | Lompat ke ruang kerja tertentu (0 adalah 10) di monitor yang terfokus |
| `Super + Tab` | Lompat ke ruang kerja berikutnya di monitor yang terfokus |
| `Super + Shift + Tab` | Lompat ke ruang kerja sebelumnya di monitor yang terfokus |
| `Super + Ctrl + Tab` | Lompat ke ruang kerja terdahulu di monitor yang terfokus |
| `Super + Shift + 1…9/0` | Pindahkan jendela ke ruang kerja di monitor yang terfokus |
| `Super + Shift + Alt + 1…9/0` | Pindahkan jendela ke ruang kerja di monitor yang terfokus tanpa mengikuti |
| `Super + Scroll Wheel` | Gulir melalui ruang kerja di monitor yang terfokus |
| `Super + S` | Alihkan scratchpad penuh |
| `Super + Alt + S` | Pindahkan jendela ke scratchpad penuh |
| `Super + U` | Tampilkan atau sembunyikan ruang kerja agen, tempat agen bekerja tanpa mengganggu Anda |
| `Super + the key above Tab` (grave on US layouts) | Alihkan konsol Quake |
| `Super + Shift + the key above Tab` (grave on US layouts) | Pindahkan jendela ke konsol Quake |

Di touchpad, gesekan tiga dan empat jari mengganti ruang kerja, memindahkan jendela, dan membuka menu dan konsol Quake; lihat [keyboard, mouse, dan trackpad](35-keyboard-mouse-trackpad.md) untuk gesturnya.

### Monitor dan zoom

| Tombol Pintas | Fungsi |
| --- | --- |
| `Super + Shift + Ctrl + Arrows` | Pindahkan jendela ke monitor ke arah itu |
| `Super + Shift + Alt + Arrows` | Pindahkan ruang kerja ke monitor ke arah itu |
| `Ctrl + Alt + Tab`| Berpindah fokus maju melalui monitor |
| `Ctrl + Alt + Shift + Tab`| Berpindah fokus mundur melalui monitor |
| `Super + /` | Maju melalui opsi penskalaan monitor |
| `Super + Alt + /` | Mundur melalui opsi penskalaan monitor |
| `Super + Ctrl + Z` | Perbesar layar (ulangi untuk zoom lebih besar) |
| `Super + Ctrl + Alt + Z` | Perkecil sepenuhnya dari layar |

### Mengubah ukuran jendela

| Tombol Pintas | Fungsi |
| --- | --- |
| `Super + Minus` | Perluas jendela ke kiri |
| `Super + Equal` | Kecilkan jendela ke kiri |
| `Super + Shift + Minus` | Kecilkan jendela ke atas |
| `Super + Shift + Equal` | Perluas jendela ke bawah |
| `Super + Alt + Minus/Equal` | Pengubahan ukuran yang sama dalam langkah lebih kecil |
| `Super + Ctrl + Minus/Equal` | Pengubahan ukuran yang sama dalam langkah lebih besar |
| `Super + Alt + Home` | Simpan lebar jendela |
| `Super + Home` | Pulihkan lebar jendela yang disimpan |

Pengubahan ukuran menggunakan dua tombol di sebelah kanan 0, apa pun yang dicetak keyboard Anda pada tombol itu: `-` dan `=` di keyboard AS, `+` dan `´` di Denmark dan Swedia, `+` dan `\` di Norwegia, `ß` dan `´` di Jerman, `'` dan `¡` di Spanyol, dan `-` dan `^` di Jepang (JIS). `Super + K` mencantumkannya seperti yang dicetak keyboard Anda. Di JIS, `Super + ^` adalah `Super + Equal`, sementara `Super + Shift + -` (yang mengetik `=`) adalah `Super + Shift + Minus`. Penskalaan monitor dan manajer kata sandi menggunakan `/`; di tata letak yang hanya mengetik `/` dengan Shift, seperti kebanyakan tata letak Eropa, mereka menggunakan tombol di sebelah kiri Shift kanan sebagai gantinya (`-` di Denmark dan Jerman).

### Grup jendela

| Tombol Pintas | Fungsi |
| --- | --- |
| `Super + G` | Alihkan pengelompokan jendela |
| `Super + Alt + G` | Pindahkan jendela keluar dari pengelompokan |
| `Super + Alt + Tab` | Berpindah di antara jendela dalam pengelompokan |
| `Super + Alt + Shift + Tab` | Berpindah mundur di antara jendela dalam pengelompokan |
| `Super + Alt + Scroll Wheel` | Berpindah di antara jendela dalam pengelompokan |
| `Super + Alt + 1/2/3/4/5` | Lompat ke jendela tertentu dalam pengelompokan |
| `Super + Alt + Arrow` | Pindahkan jendela ke dalam pengelompokan ke arah panah, termasuk yang ada di monitor di sisi itu |
| `Super + Ctrl + Left/Right` | Berpindah di antara jendela di dalam grup tiling |

## Kontrol sistem

| Tombol Pintas                  | Fungsi              |
| ----------------------- | --------------------- |
| `Super + Ctrl + A`           | Panel audio    |
| `Super + Ctrl + B`           | Panel Bluetooth    |
| `Super + Ctrl + N`           | Panel Wi-Fi/jaringan    |
| `Super + Ctrl + D`           | Panel tampilan    |
| `Super + Ctrl + P`           | Panel daya    |
| `Super + Ctrl + X`           | Panel agen    |
| `Super + Ctrl + Alt + D`           | Panel kalender    |
| `Super + Ctrl + Alt + E`           | Panel jam dunia    |
| `Super + Ctrl + 1-9`           | Alihkan panel bar berdasarkan posisi    |
| `Super + Ctrl + S` | Menu bagikan (via LocalSend) |
| `Super + Ctrl + C` | Menu tangkapan (tangkapan layar, perekaman, pemilih warna) |
| `Super + Ctrl + O` | Menu alih |
| `Super + Ctrl + H` | Menu perangkat keras |
| `Super + Ctrl + E` | Pemilih emoji |
| `Super + Ctrl + .` | Transkode media |
| `Super + Shift + Ctrl + A` | Mulai agen bawaan Anda |
| `Power` key | Menu sistem |
| `Super + Shift + Copilot` key | Menu Omarchy |

## Penyesuaian

| Tombol Pintas                  | Fungsi              |
| ----------------------- | --------------------- |
| `Shift + Brightness Up` | Kecerahan layar maksimum |
| `Shift + Brightness Down` | Kecerahan layar minimum |
| `Alt + Brightness Up/Down` | Perubahan kecerahan 1% yang presisi |
| `Alt + Volume Up/Down` | Perubahan volume 1% yang presisi |
| `Keyboard Brightness Up/Down` | Lampu latar keyboard lebih terang/redup |
| `Keyboard Backlight` | Berpindah melalui tingkat lampu latar keyboard |
| `Ctrl + Brightness Up/Down` | Lampu latar keyboard lebih terang/redup, di keyboard tanpa tombolnya sendiri |
| `Mic Mute` | Bisukan mikrofon |
| `Shift + Mute` | Ganti output audio |
| `Touchpad Toggle` | Nyalakan atau matikan touchpad |
| `Display` key | Berpindah melalui tata letak ruang kerja |
| `Alt + Play` | Trek berikutnya |
| `Alt + Shift + Play` | Trek sebelumnya |

## Meluncurkan aplikasi

| Tombol Pintas                  | Fungsi              |
| ----------------------- | --------------------- |
| `Super + Return`           | Terminal    |
| `Super + Alt + Return` | Terminal Tmux |
| `Super + Ctrl + Return` | Herdr (manajer agen) |
| `Super + Shift + Return` or `Super + Shift + B`  | Browser    |
| `Super + Shift + Alt + B`           | Browser (pribadi/incognito)    |
| `Super + Shift + F`           | Manajer file    |
| `Super + Shift + Alt + F`           | Manajer file di cwd terminal    |
| `Super + Shift + M`           | Musik (Spotify)    |
| `Super + Shift + Alt + M`           | Musik (cliamp)    |
| `Super + Shift + /`           | Manajer kata sandi (1password)    |
| `Super + Shift + Q` or `Calculator` key  | Kalkulator (Omacalc)    |
| `Super + Shift + D`           | Docker (lazydocker, setelah terpasang)    |
| `Super + Shift + T`           | Aktivitas (btop)    |
| `Super + Shift + N`           | Editor (Plain, atau bawaan pilihan Anda)  |
| `Super + Shift + C`           | Kalender ([HEY](https://hey.com/))  |
| `Super + Shift + E`           | Email ([HEY](https://hey.com/))  |
| `Super + Shift + Alt + E`           | Email baru ([HEY](https://hey.com/))  |
| `Super + Shift + A`           | AI (ChatGPT)  |
| `Super + Shift + Alt + A`           | AI (Grok)  |
| `Super + Shift + G`           | Messenger (Signal)  |
| `Super + Shift + P`           | Google Photos  |
| `Super + Shift + S`           | Google Maps  |
| `Super + Shift + Alt + G`           | Messenger (WhatsApp)  |
| `Super + Shift + Ctrl + G`           | Messenger (Google)  |
| `Super + Shift + O`           | Obsidian  |
| `Super + Shift + W`           | Menulis (Omawrite)  |
| `Super + Shift + X`           | X |
| `Super + Shift + Alt + X`           | X (postingan baru) |
| `Super + Shift + Y`           | YouTube |

Ubah atau tambahkan tombol pintas di bawah _Setup > Keyboard > Keybindings_.

Di edisi China, tombol pintas untuk layanan yang tidak berfungsi di Tiongkok daratan mengarah ke pengganti lokalnya: `Super + Shift + A` membuka DeepSeek, `Super + Shift + Alt + A` Qwen, `Super + Shift + Y` Bilibili, `Super + Shift + S` Amap, dan `Super + Shift + X` Weibo. Tombol pintas Spotify, Signal, HEY, WhatsApp, Google Messages, dan Google Photos dibiarkan tidak terikat di sana.

## Clipboard universal

| Tombol Pintas                  | Fungsi              |
| ----------------------- | --------------------- |
| `Super + A`           | Pilih semua di aplikasi yang mendukung `Ctrl + A`    |
| `Super + C`           | Salin    |
| `Super + X`           | Potong (tidak di terminal)    |
| `Super + V`           | Tempel    |
| `Super + Ctrl + V`           | Manajer clipboard    |

Ini berfungsi di mana saja, termasuk terminal. Lihat [clipboard](11-unified-clipboard-history.md).

## Tangkapan

| Tombol Pintas              | Fungsi                       |
| ------------------- | ------------------------------ |
| `Print Screen`            | Tangkapan layar                      |
| `Super + Ctrl + Alt + C`            | Tangkapan layar (tangkapan yang sama, untuk keyboard tanpa tombol Print Screen) |
| `Super + Ctrl + C` | Menu tangkapan |
| `Alt + Print Screen`            | Rekaman layar                     |
| `Super + Shift + Ctrl + Alt + C` | Rekaman layar tanpa audio, melewati menu (tekan lagi untuk berhenti) |
| `Super + Print Screen` | Pemilih warna |
| `Super + Ctrl + Print Screen` | Ekstraksi teks ke clipboard |
| `Super + Alt + [` | Perkecil overlay webcam saat merekam |
| `Super + Alt + ]` | Perbesar overlay webcam saat merekam |
| `Alt + Shift + L` | Salin URL saat ini dari webapp atau browser |
| `Alt + Shift + D` | Unduh video di halaman saat ini ke `~/Videos` |
| `Alt + Space` | Mulai/berhenti dikte (memerlukan _Setup > Dictation > Engine_) |
| `Right Alt` | Tahan untuk dikte (memerlukan _Setup > Dictation > Engine_) |

Dengan rekaman layar, tombol pintas pertama-tama menanyakan audio mana yang Anda inginkan, lalu mulai merekam. Tekan lagi untuk berhenti. Lihat [tangkapan layar dan perekaman](14-screenshots-recording.md) untuk detailnya.

Semua opsi tangkapan juga bisa diakses di bawah _Trigger > Capture_ di menu Omarchy (`Super + Space`).

## Notifikasi

| Tombol Pintas                  | Fungsi              |
| ----------------------- | --------------------- |
| `Super + ,` | Tindaklanjuti notifikasi terbaru: buka, atau tekan satu-satunya tombolnya, pilih dari pilihannya, atau abaikan jika tidak punya pilihan  |
| `Super + Shift + ,` | Abaikan semua notifikasi |
| `Super + Ctrl + ,` | Kendalikan notifikasi dengan keyboard  |
| `Super + Alt + ,` | Abaikan notifikasi terbaru  |
| `Super + Shift + Alt + ,` | Buka riwayat notifikasi  |
| `Super + Ctrl + Alt + ,` | Alihkan pembungkaman notifikasi  |

## Gaya

| Tombol Pintas                  | Fungsi              |
| ----------------------- | --------------------- |
| `Super + Ctrl + T` | Pilih tema baru (juga `Super + Ctrl + Shift + Space`) |
| `Super + Ctrl + W` | Pilih latar belakang tema (juga `Super + Ctrl + Space`) |
| `Super + Backspace` | Alihkan transparansi pada jendela |
| `Super + Ctrl + Backspace` | Alihkan aspek persegi jendela tunggal |

Tambahkan gambar latar belakang Anda sendiri dengan _Appearance > Background > Install_ di menu Omarchy.

Semua opsi gaya juga bisa diakses di bawah _Appearance_ di menu Omarchy (`Super + Space`).

## Pengalih

| Tombol Pintas                  | Fungsi              |
| ----------------------- | --------------------- |
| `Super + Ctrl + I` | Alihkan penguncian saat idle |
| `Super + Ctrl + Delete` | Alihkan tampilan laptop nyala/mati |
| `Super + Ctrl + Alt + Delete` | Alihkan pencerminan tampilan laptop |
| `Super + Shift + Space` | Alihkan bar atas  |
| `Shift + Play` | Beralih ke sumber media berikutnya |
| `Super + Shift + Backspace` | Alihkan celah jendela |
| `Super + Ctrl + Alt + F` | Alihkan desktop layar penuh (bar atas + celah jendela) |

## Pengingat

| Tombol Pintas                  | Fungsi              |
| ----------------------- | --------------------- |
| `Super + Ctrl + R` | Atur pengingat  |
| `Super + Ctrl + Alt + R` | Lihat semua pengingat  |
| `Super + Ctrl + Shift + R` | Hapus semua pengingat  |

## Pemberitahuan

| Tombol Pintas                  | Fungsi              |
| ----------------------- | --------------------- |
| `Super + Ctrl + Alt + T` | Tampilkan waktu sebagai notifikasi  |
| `Super + Ctrl + Alt + B` | Tampilkan baterai sebagai notifikasi  |
| `Super + Ctrl + Alt + W` | Alihkan cuaca sebagai notifikasi  |

## Tmux

Kebanyakan tombol pintas Tmux dimulai dengan tombol prefix: tekan, lepaskan, lalu tekan tombol berikutnya. Prefix-nya adalah `Ctrl + Space` (`Ctrl + B` juga berfungsi). Anda bisa mengubah tombol pintas ini di `~/.config/tmux/tmux.conf`. Lihat [terminal](25-terminal.md#tmux) untuk mengetahui apa itu Tmux.

### Pane

| Tombol Pintas                  | Fungsi              |
| ----------------------- | --------------------- |
| `Prefix + v` | Bagi pane ke samping (vertikal) |
| `Prefix + h` | Bagi pane ke bawah (horizontal) |
| `Prefix + x` | Matikan pane |
| `Prefix + z` | Alihkan zoom pane (layar penuh) |
| `Alt + Return` | Bagi pane ke bawah (tanpa prefix) |
| `Alt + Shift + Return` | Bagi pane ke samping (tanpa prefix) |
| `Alt + Escape` | Matikan pane (tanpa prefix) |
| `Ctrl + Alt + Arrows` | Berpindah di antara pane |
| `Ctrl + Alt + Shift + Arrows` | Ubah ukuran pane |

### Jendela

| Tombol Pintas                  | Fungsi              |
| ----------------------- | --------------------- |
| `Prefix + c` | Jendela baru |
| `Prefix + k` | Matikan jendela |
| `Prefix + r` | Ganti nama jendela |
| `Alt + 1-9` | Pergi ke jendela tertentu |
| `Alt + Arrow Left/Right` | Berpindah di antara jendela |
| `Alt + Shift + Arrow Left/Right` | Pindahkan jendela ke kiri/kanan |

### Sesi

| Tombol Pintas                  | Fungsi              |
| ----------------------- | --------------------- |
| `Prefix + C` | Sesi baru |
| `Prefix + K` | Matikan sesi |
| `Prefix + R` | Ganti nama sesi |
| `Prefix + N` | Sesi berikutnya |
| `Prefix + P` | Sesi sebelumnya |
| `Alt + Arrow Up/Down` | Berpindah di antara sesi |
| `Prefix + s` | Daftar sesi |
| `Prefix + d` | Lepaskan dari sesi |

### Mode salin (gaya vi)

| Tombol Pintas                  | Fungsi              |
| ----------------------- | --------------------- |
| `Prefix + [` | Masuk mode salin |
| `v` | Mulai seleksi (dalam mode salin) |
| `y` | Salin seleksi (dalam mode salin) |

### Umum

| Tombol Pintas                  | Fungsi              |
| ----------------------- | --------------------- |
| `Prefix + q` | Muat ulang konfigurasi |
| `Prefix + ?` | Tampilkan tombol pintas Tmux |
| `Prefix + :` | Prompt perintah |

### Fungsi tata letak Tmux

Fungsi-fungsi ini harus dijalankan di dalam sesi Tmux. Lihat [Fungsi tata letak Tmux](25-terminal.md#tmux-layout-functions) untuk melihat tampilan masing-masing.

| Perintah | Fungsi |
| ------- | -------- |
| `tdl <ai> [<second_ai>]` | Buat tata letak dev dengan editor, AI, dan terminal |
| `tdlm <ai> [<second_ai>]` | Buat tata letak dev per subdirektori |
| `tds` | Buat persegi dev dengan editor, pemantau diff, terminal, dan opencode |
| `tsl <count> <command>` | Buat tata letak swarm multi-pane |

## Terminal Ghostty

Ghostty adalah salah satu [terminal](25-terminal.md) yang bisa Anda pasang menggunakan _Install > Terminal_ di menu Omarchy.

| Tombol Pintas                  | Fungsi              |
| ----------------------- | --------------------- |
| `Ctrl + Shift + E` | Bagi baru ke bawah |
| `Ctrl + Shift + O` | Bagi baru ke samping |
| `Ctrl + Alt + Arrows` | Berpindah di antara bagian |
| `Super + Ctrl + Shift + Arrows` | Ubah ukuran bagian sebanyak 10 baris |
| `Super + Ctrl + Shift + Alt + Arrows` | Ubah ukuran bagian sebanyak 100 baris |
| `Ctrl + Shift + T` | Tab baru  |
| `Ctrl + Shift + Arrows` | Berpindah di antara tab |
| `Alt + Numbers` | Pergi ke tab tertentu |
| `Shift + Pg Up/Down` | Gulir riwayat |
| `Ctrl + Left mouse` | Buka tautan di browser |

## Manajer File

| Tombol Pintas              | Fungsi                       |
| ------------------- | ------------------------------ |
| `Ctrl + L`            | Pergi ke path                     |
| `Space`               | Pratinjau file (panah untuk navigasi) |
| `Alt + Up`       | Naik ke folder induk        |

## Neovim (w/ lazyvim)

### Navigasi

| Tombol Pintas                   | Fungsi                        |
| ------------------------ | ------------------------------- |
| `Space`                    | Tampilkan opsi perintah            |
| `Space Space`              | Buka file via pencarian fuzzy      |
| `Space E`                  | Alihkan sidebar                  |
| `Space G G`                | Tampilkan kontrol git               |
| `Space S G`                | Cari konten file             |
| `Ctrl + W W`               | Lompat antara sidebar dan editor |
| `Ctrl + Left/right arrow`  | Ubah ukuran sidebar          |
| `Shift + H`                      | Pergi ke tab file kiri             |
| `Shift + L`                      | Pergi ke tab file kanan            |
| `Space B D`                | Tutup tab file                  |

### Saat di sidebar

| Tombol Pintas                   | Fungsi                        |
| ------------------------ | ------------------------------- |
| `A`                        | Tambahkan file baru di dir induk      |
| `Shift + A`                | Tambahkan subdir baru di dir induk    |
| `D`                        | Hapus file/dir yang disorot     |
| `M`                        | Pindahkan file/dir yang disorot       |
| `R`                        | Ganti nama file/dir yang disorot     |
| `?`                        | Tampilkan bantuan untuk semua perintah      |

[Lihat semua tombol pintas Neovim yang dikonfigurasi oleh LazyVim](https://www.lazyvim.org/keymaps).

## Emoji Cepat

Anda bisa menggunakan `Super + Ctrl + E` untuk menampilkan pemilih emoji lengkap yang mengetikkan pilihan Anda langsung ke aplikasi yang sedang Anda gunakan, atau Anda bisa menggunakan opsi akses cepat ini. Tekan `Shift + CapsLock`, lepaskan, lalu ketik dua tombol berikutnya.

| Tombol Pintas       | EM | Petunjuk       |
| ------------ | -- | ---------- |
| `Shift + CapsLock M S` | 😄 | senyum      |
| `Shift + CapsLock M C` | 😂 | tangis        |
| `Shift + CapsLock M L` | 😍 | cinta       |
| `Shift + CapsLock M V` | ✌️ | kemenangan    |
| `Shift + CapsLock M H` | ❤️ | hati      |
| `Shift + CapsLock M Y` | 👍 | ya        |
| `Shift + CapsLock M N` | 👎 | tidak         |
| `Shift + CapsLock M F` | 🖕 | fuck       |
| `Shift + CapsLock M W` | 🤞 | harapan       |
| `Shift + CapsLock M R` | 🤘 | rock       |
| `Shift + CapsLock M K` | 😘 | ciuman       |
| `Shift + CapsLock M E` | 🙄 | putar mata    |
| `Shift + CapsLock M I` | 😉 | kedipan       |
| `Shift + CapsLock M P` | 🙏 | doa |
| `Shift + CapsLock M D` | 🤤 | ngiler      |
| `Shift + CapsLock M M` | 💰 | uang      |
| `Shift + CapsLock M X` | 🎉 | xellebrate |
| `Shift + CapsLock M 1` | 💯 | 100%       |
| `Shift + CapsLock M T` | 🥂 | bersulang      |
| `Shift + CapsLock M O` |👌 | ok |
| `Shift + CapsLock M G` |👋 | salam |
| `Shift + CapsLock M A` |💪 | lengan |
| `Shift + CapsLock M B` |🤯 | meledak |

## Penyelesaian Cepat

| Tombol Pintas       | Penyelesaian       |
| ------------ |  ---------- |
| `Shift + CapsLock Space Space` | — (mdash)   |
| `Shift + CapsLock Space N` | Nama Anda (seperti yang dimasukkan saat penyiapan)  |
| `Shift + CapsLock Space E` | Email Anda (seperti yang dimasukkan saat penyiapan)  |

Anda bisa menambahkan lebih banyak sendiri dengan mengedit `~/.XCompose`, lalu menjalankan `omarchy restart xcompose` di terminal agar perubahan diterapkan.
