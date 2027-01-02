# Tombol Pintas

Ini adalah referensi untuk setiap tombol pintas yang disiapkan Omarchy. Kamu tidak perlu menghafalnya: `Super + K` menampilkan semua tombol pintas utama di layar (`Super + Alt + K` untuk yang Tmux dan `Super + Ctrl + K` untuk yang Herdr). Kalau kamu baru mulai, baca dulu [jendela & workspace](08-navigation.md).

Super adalah tombol Windows di keyboard PC dan Command di keyboard Mac.

## Bagaimana tombol pintas ditata

Setiap tombol pintas berada di sebuah bidang, yang ditentukan oleh modifier-nya, dan setiap bidang punya satu tugas. Itulah yang membuat tombol pintas tidak tercampur, dan itu berarti kamu biasanya bisa menebak di mana sesuatu berada.

| Bidang | Yang ada di sana | Contoh |
| --- | --- | --- |
| `Super + key` | Sistem: jendela, workspace, layout, dan menu inti | `Super + Space` menu Omarchy, `Super + W` tutup jendela, `Super + F` layar penuh |
| `Super + Shift + key` | Aplikasi | `Super + Shift + B` browser, `Super + Shift + E` email, `Super + Shift + N` editor |
| `Super + Ctrl + key` | Panel dan menu sistem | `Super + Ctrl + A` audio, `Super + Ctrl + N` jaringan, `Super + Ctrl + C` menu tangkapan |
| `Super + Ctrl + Alt + key` | Tindakan cepat dan pemberitahuan | `Super + Ctrl + Alt + T` tampilkan waktu, `Super + Ctrl + Alt + B` baterai, `Super + Ctrl + Alt + C` screenshot |

Menambahkan `Alt` ke sebuah tombol pintas memberimu varian dari hal yang sama, tidak pernah sesuatu yang tidak terkait:

- `Super + Shift + B` membuka browser; `Super + Shift + Alt + B` membuka jendela privat
- `Super + Shift + E` membuka email; `Super + Shift + Alt + E` memulai email baru
- `Super + F` masuk layar penuh; `Super + Alt + F` masuk lebar penuh
- `Super + Ctrl + C` membuka menu tangkapan; `Super + Ctrl + Alt + C` melewati menu dan mengambil screenshot

Saat menambahkan tombol pintas:

1. Pilih bidang dari apa yang dilakukannya, lalu pilih tombolnya.
2. Jangan pindahkan tombol pintas yang sudah ada untuk memberi ruang. Temukan tombol bebas di bidang yang tepat.
3. Hanya gunakan `Alt` untuk varian dari tombol pintas yang tidak menggunakannya.

Beberapa tombol pintas melanggar aturan ini karena memang praktis. `Shift` dengan panah atau `Tab` memindahkan atau membalikkan alih-alih membuka aplikasi, dan `Print`, tombol media, `Alt + Tab`, dan `Ctrl + Alt + Del` bekerja seperti di tempat lain. Itu pengecualian, bukan pola untuk ditiru.

Kalau bawaan tidak cocok untukmu (misalnya kamu ingin `Super + Shift + S` untuk screenshot seperti di Windows), ikat ulang di bawah _Setup > Keyboard > Keybindings_ di menu Omarchy.

## Navigasi

Lihat [jendela & workspace](08-navigation.md) untuk panduan langkah demi langkah tentang ini.

### Menu dan bantuan

| Tombol Pintas | Fungsi |
| --- | --- |
| `Super + Space` | Menu Omarchy (aplikasi dan semua hal lainnya) |
| `Super + Alt + Space` | Grid aplikasi |
| `Super + D` | Mulai atau berhenti berbicara dengan Omi (ucapkan "stop" untuk mengakhiri) |
| `Super + Escape` | Menu sistem (tangguhkan, mulai ulang, dll) |
| `Super + Ctrl + L` | Kunci komputer |
| `Super + K` | Tampilkan semua tombol pintas |
| `Super + Alt + K` | Tampilkan tombol pintas tmux |
| `Super + Ctrl + K` | Tampilkan tombol pintas herdr |
| `Super + I` | Ganti bahasa input (dengan lebih dari satu layout atau metode input) |
| `Super + Shift + I` | Ganti bahasa input kembali |

### Jendela dan fokus

| Tombol Pintas | Fungsi |
| --- | --- |
| `Super + W` or `Super + Q` | Tutup jendela |
| `Ctrl + Alt + Del` | Tutup semua jendela |
| `Super + M` | Minimalkan jendela ke dock |
| `Super + T` | Alihkan jendela antara tiling/floating |
| `Super + J` | Alihkan posisi jendela (horizontal/vertikal) |
| `Super + O` | Alihkan jendela yang muncul menjadi sticky'n'floating |
| `Super + F` | Masuk layar penuh |
| `Super + Alt + F` | Masuk lebar penuh |
| `Super + Ctrl + F` | Masuk layar penuh di dalam jendela |
| `Super + Arrow` | Pindahkan fokus ke jendela searah panah, menyeberang ke monitor di sisi itu di tepi layar |
| `Super + Shift + Arrow` | Tukar jendela dengan jendela lain searah panah, termasuk yang ada di monitor di sisi itu |
| `Super + Left Mouse` | Seret jendela |
| `Super + Right Mouse` | Ubah ukuran jendela |
| `Alt + Tab` | Berpindah maju melalui jendela di workspace aktif |
| `Alt + Shift + Tab` | Berpindah mundur melalui jendela di workspace aktif |

### Layout

| Tombol Pintas | Fungsi |
| --- | --- |
| `Super + L` | Berpindah melalui layout dwindle, floating, dan scrolling |
| `Super + Alt + L` | Berpindah melalui layout dalam urutan terbalik |

### Workspace

| Tombol Pintas | Fungsi |
| --- | --- |
| `Super + 1…9/0` | Lompat ke workspace tertentu (0 adalah 10) di monitor yang terfokus |
| `Super + Tab` | Lompat ke workspace berikutnya di monitor yang terfokus |
| `Super + Shift + Tab` | Lompat ke workspace sebelumnya di monitor yang terfokus |
| `Super + Ctrl + Tab` | Lompat ke workspace yang digunakan sebelumnya di monitor yang terfokus |
| `Super + Shift + 1…9/0` | Pindahkan jendela ke workspace di monitor yang terfokus |
| `Super + Shift + Alt + 1…9/0` | Pindahkan jendela ke workspace di monitor yang terfokus tanpa mengikutinya |
| `Super + Scroll Wheel` | Gulir melalui workspace di monitor yang terfokus |
| `Super + S` | Alihkan scratchpad penuh |
| `Super + Alt + S` | Pindahkan jendela ke scratchpad penuh |
| `Super + U` | Tampilkan atau sembunyikan workspace agen, tempat agen bekerja tanpa mengganggumu |
| `Super + the key above Tab` (grave di layout US) | Alihkan konsol Quake |
| `Super + Shift + the key above Tab` (grave di layout US) | Pindahkan jendela ke konsol Quake |

Di touchpad, gesekan tiga dan empat jari mengganti workspace, memindahkan jendela, dan membuka menu serta konsol Quake; lihat [keyboard, mouse, dan trackpad](35-keyboard-mouse-trackpad.md) untuk gesturnya.

### Monitor dan zoom

| Tombol Pintas | Fungsi |
| --- | --- |
| `Super + Shift + Ctrl + Arrows` | Pindahkan jendela ke monitor ke arah itu |
| `Super + Shift + Alt + Arrows` | Pindahkan workspace ke monitor ke arah itu |
| `Ctrl + Alt + Tab`| Berpindah fokus maju melalui monitor |
| `Ctrl + Alt + Shift + Tab`| Berpindah fokus mundur melalui monitor |
| `Super + /` | Melangkah maju melalui opsi penskalaan monitor |
| `Super + Alt + /` | Melangkah mundur melalui opsi penskalaan monitor |
| `Super + Ctrl + Z` | Perbesar tampilan layar (ulangi untuk zoom lebih besar) |
| `Super + Ctrl + Alt + Z` | Perkecil tampilan layar sepenuhnya |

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

Pengubahan ukuran menggunakan dua tombol di kanan 0, apa pun yang tercetak di keyboardmu: `-` dan `=` di keyboard US, `+` dan `´` di Denmark dan Swedia, `+` dan `\` di Norwegia, `ß` dan `´` di Jerman, `'` dan `¡` di Spanyol, dan `-` dan `^` di Jepang (JIS). `Super + K` mencantumkannya seperti yang tercetak di keyboardmu. Di JIS, `Super + ^` adalah `Super + Equal`, sementara `Super + Shift + -` (yang mengetik `=`) adalah `Super + Shift + Minus`. Penskalaan monitor dan manajer kata sandi menggunakan `/`; di layout yang hanya mengetik `/` dengan Shift, seperti kebanyakan layout Eropa, mereka menggunakan tombol di kiri Shift kanan sebagai gantinya (`-` di Denmark dan Jerman).

### Grup jendela

| Tombol Pintas | Fungsi |
| --- | --- |
| `Super + G` | Alihkan pengelompokan jendela |
| `Super + Alt + G` | Pindahkan jendela keluar dari pengelompokan |
| `Super + Alt + Tab` | Berpindah antar jendela dalam pengelompokan |
| `Super + Alt + Shift + Tab` | Berpindah mundur antar jendela dalam pengelompokan |
| `Super + Alt + Scroll Wheel` | Berpindah antar jendela dalam pengelompokan |
| `Super + Alt + 1/2/3/4/5` | Lompat ke jendela tertentu dalam pengelompokan |
| `Super + Alt + Arrow` | Pindahkan jendela ke dalam pengelompokan searah panah, termasuk yang ada di monitor di sisi itu |
| `Super + Ctrl + Left/Right` | Berpindah antar jendela di dalam grup tiling |

## Kontrol sistem

| Tombol Pintas                  | Fungsi              |
| ----------------------- | --------------------- |
| `Super + Ctrl + A`           | Panel audio    |
| `Super + Ctrl + B`           | Panel Bluetooth    |
| `Super + Ctrl + N`           | Panel Wifi/jaringan    |
| `Super + Ctrl + D`           | Panel tampilan    |
| `Super + Ctrl + P`           | Panel daya    |
| `Super + Ctrl + X`           | Panel agen    |
| `Super + Ctrl + Alt + D`           | Panel kalender    |
| `Super + Ctrl + Alt + E`           | Panel jam dunia    |
| `Super + Ctrl + 1-9`           | Alihkan panel bar berdasarkan posisi    |
| `Super + Ctrl + S` | Menu berbagi (melalui LocalSend) |
| `Super + Ctrl + C` | Menu tangkapan (screenshot, perekaman, pemilih warna) |
| `Super + Ctrl + O` | Menu pengalihan |
| `Super + Ctrl + H` | Menu perangkat keras |
| `Super + Ctrl + E` | Pemilih emoji |
| `Super + Ctrl + .` | Transkode media |
| `Super + Shift + Ctrl + A` | Mulai agen bawaanmu |
| `Power` key | Menu sistem |
| `Copilot` key | Mulai atau berhenti berbicara dengan Omi |

## Penyesuaian

| Tombol Pintas                  | Fungsi              |
| ----------------------- | --------------------- |
| `Shift + Brightness Up` | Kecerahan layar maksimum |
| `Shift + Brightness Down` | Kecerahan layar minimum |
| `Alt + Brightness Up/Down` | Perubahan kecerahan 1% yang presisi |
| `Alt + Volume Up/Down` | Perubahan volume 1% yang presisi |
| `Keyboard Brightness Up/Down` | Lampu latar keyboard lebih terang/lebih redup |
| `Keyboard Backlight` | Berpindah melalui tingkat lampu latar keyboard |
| `Ctrl + Brightness Up/Down` | Lampu latar keyboard lebih terang/lebih redup, di keyboard tanpa tombol khusus sendiri |
| `Mic Mute` | Bisukan mikrofon |
| `Shift + Mute` | Ganti output audio |
| `Touchpad Toggle` | Nyalakan atau matikan touchpad |
| `Display` key | Berpindah melalui layout workspace |
| `Alt + Play` | Trek berikutnya |
| `Alt + Shift + Play` | Trek sebelumnya |

## Meluncurkan aplikasi

| Tombol Pintas                  | Fungsi              |
| ----------------------- | --------------------- |
| `Super + Return`           | Terminal    |
| `Super + Alt + Return` | Terminal Tmux |
| `Super + Ctrl + Return` | Herdr (manajer agen) |
| `Super + Shift + Return` or `Super + Shift + B`  | Browser    |
| `Super + Shift + Alt + B`           | Browser (privat/incognito)    |
| `Super + Shift + F`           | Manajer file    |
| `Super + Shift + Alt + F`           | Manajer file di cwd terminal    |
| `Super + Shift + M`           | Musik (Spotify)    |
| `Super + Shift + Alt + M`           | Musik (cliamp)    |
| `Super + Shift + /`           | Manajer kata sandi (1password)    |
| `Super + Shift + Q` or `Calculator` key  | Kalkulator (Omacalc)    |
| `Super + Shift + D`           | Docker (lazydocker, setelah terinstal)    |
| `Super + Shift + T`           | Aktivitas (btop)    |
| `Super + Shift + N`           | Editor (Plain, atau bawaan pilihanmu)  |
| `Super + Shift + C`           | Kalender ([HEY](https://hey.com/))  |
| `Super + Shift + E`           | Email ([HEY](https://hey.com/))  |
| `Super + Shift + Alt + E`           | Email baru ([HEY](https://hey.com/))  |
| `Super + Shift + A`           | AI (ChatGPT)  |
| `Super + Shift + Alt + A`           | AI (Grok)  |
| `Super + Shift + G`           | Aplikasi pesan (Signal)  |
| `Super + Shift + P`           | Google Photos  |
| `Super + Shift + S`           | Google Maps  |
| `Super + Shift + Alt + G`           | Aplikasi pesan (WhatsApp)  |
| `Super + Shift + Ctrl + G`           | Aplikasi pesan (Google)  |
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

Ini bekerja di mana saja, termasuk terminal. Lihat [clipboard](11-unified-clipboard-history.md).

## Tangkapan

| Tombol Pintas              | Fungsi                       |
| ------------------- | ------------------------------ |
| `Print Screen`            | Screenshot                      |
| `Super + Ctrl + Alt + C`            | Screenshot (tangkapan yang sama, untuk keyboard tanpa tombol Print Screen) |
| `Super + Ctrl + C` | Menu tangkapan |
| `Alt + Print Screen`            | Perekaman layar                     |
| `Super + Shift + Ctrl + Alt + C` | Perekaman layar tanpa audio, melewati menu (tekan lagi untuk berhenti) |
| `Super + Print Screen` | Pemilih warna |
| `Super + Ctrl + Print Screen` | Ekstraksi teks ke clipboard |
| `Super + Alt + [` | Buat overlay webcam lebih kecil saat merekam |
| `Super + Alt + ]` | Buat overlay webcam lebih besar saat merekam |
| `Alt + Shift + L` | Salin URL saat ini dari webapp atau browser |
| `Alt + Shift + D` | Unduh video di halaman saat ini ke `~/Videos` |
| `Alt + Space` | Mulai/berhenti dikte (memerlukan _Setup > Dictation > Engine_) |
| `Right Alt` | Tahan untuk mendikte (memerlukan _Setup > Dictation > Engine_) |

Dengan perekaman layar, tombol pintas pertama-tama menanyakan audio mana yang kamu inginkan, lalu mulai merekam. Tekan lagi untuk berhenti. Lihat [screenshot dan perekaman](14-screenshots-recording.md) untuk detailnya.

Semua opsi tangkapan juga dapat diakses di bawah _Trigger > Capture_ di menu Omarchy (`Super + Space`).

## Notifikasi

| Tombol Pintas                  | Fungsi              |
| ----------------------- | --------------------- |
| `Super + ,` | Bertindak pada notifikasi terbaru: buka, atau tekan satu-satunya tombolnya, pilih dari pilihannya, atau abaikan saat tidak ada pilihan  |
| `Super + Shift + ,` | Abaikan semua notifikasi |
| `Super + Ctrl + ,` | Kontrol notifikasi dengan keyboard  |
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

Tambahkan gambar latar belakangmu sendiri dengan _Appearance > Background > Install_ di menu Omarchy.

Semua opsi gaya juga dapat diakses di bawah _Appearance_ di menu Omarchy (`Super + Space`).

## Pengalihan

| Tombol Pintas                  | Fungsi              |
| ----------------------- | --------------------- |
| `Super + Ctrl + I` | Alihkan penguncian saat idle |
| `Super + Ctrl + Delete` | Alihkan tampilan laptop nyala/mati |
| `Super + Ctrl + Alt + Delete` | Alihkan pencerminan tampilan laptop |
| `Super + Shift + Space` | Alihkan bar atas  |
| `Shift + Play` | Ganti ke sumber media berikutnya |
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

Sebagian besar tombol pintas Tmux dimulai dengan tombol prefix: tekan, lepaskan, lalu tekan tombol berikutnya. Prefix-nya adalah `Ctrl + Space` (`Ctrl + B` juga bekerja). Kamu dapat mengubah tombol pintas ini di `~/.config/tmux/tmux.conf`. Lihat [terminal](25-terminal.md#tmux) untuk mengetahui apa itu Tmux.

### Pane

| Tombol Pintas                  | Fungsi              |
| ----------------------- | --------------------- |
| `Prefix + v` | Belah pane di samping (vertikal) |
| `Prefix + h` | Belah pane di bawah (horizontal) |
| `Prefix + x` | Matikan pane |
| `Prefix + z` | Alihkan zoom pane (layar penuh) |
| `Alt + Return` | Belah pane di bawah (tanpa prefix) |
| `Alt + Shift + Return` | Belah pane di samping (tanpa prefix) |
| `Alt + Escape` | Matikan pane (tanpa prefix) |
| `Ctrl + Alt + Arrows` | Berpindah antar pane |
| `Ctrl + Alt + Shift + Arrows` | Ubah ukuran pane |

### Jendela

| Tombol Pintas                  | Fungsi              |
| ----------------------- | --------------------- |
| `Prefix + c` | Jendela baru |
| `Prefix + k` | Matikan jendela |
| `Prefix + r` | Ganti nama jendela |
| `Alt + 1-9` | Pergi ke jendela tertentu |
| `Alt + Arrow Left/Right` | Berpindah antar jendela |
| `Alt + Shift + Arrow Left/Right` | Pindahkan jendela ke kiri/kanan |

### Sesi

| Tombol Pintas                  | Fungsi              |
| ----------------------- | --------------------- |
| `Prefix + C` | Sesi baru |
| `Prefix + K` | Matikan sesi |
| `Prefix + R` | Ganti nama sesi |
| `Prefix + N` | Sesi berikutnya |
| `Prefix + P` | Sesi sebelumnya |
| `Alt + Arrow Up/Down` | Berpindah antar sesi |
| `Prefix + s` | Daftar sesi |
| `Prefix + d` | Lepaskan dari sesi |

### Mode salin (gaya vi)

| Tombol Pintas                  | Fungsi              |
| ----------------------- | --------------------- |
| `Prefix + [` | Masuk mode salin |
| `v` | Mulai pilihan (dalam mode salin) |
| `y` | Salin pilihan (dalam mode salin) |

### Umum

| Tombol Pintas                  | Fungsi              |
| ----------------------- | --------------------- |
| `Prefix + q` | Muat ulang konfigurasi |
| `Prefix + ?` | Tampilkan tombol pintas Tmux |
| `Prefix + :` | Prompt perintah |

### Fungsi layout Tmux

Fungsi-fungsi ini harus dijalankan di dalam sesi Tmux. Lihat [fungsi layout Tmux](25-terminal.md#tmux-layout-functions) untuk melihat seperti apa masing-masing fungsi.

| Perintah | Fungsi |
| ------- | -------- |
| `tdl <ai> [<second_ai>]` | Buat layout dev dengan editor, AI, dan terminal |
| `tdlm <ai> [<second_ai>]` | Buat layout dev per subdirektori |
| `tds` | Buat persegi dev dengan editor, pengamat diff, terminal, dan opencode |
| `tsl <count> <command>` | Buat layout swarm multi-pane |

## Terminal Ghostty

Ghostty adalah salah satu [terminal](25-terminal.md) yang dapat kamu instal menggunakan _Install > Terminal_ di menu Omarchy.

| Tombol Pintas                  | Fungsi              |
| ----------------------- | --------------------- |
| `Ctrl + Shift + E` | Pembelahan baru di bawah |
| `Ctrl + Shift + O` | Pembelahan baru di samping |
| `Ctrl + Alt + Arrows` | Berpindah antar pembelahan |
| `Super + Ctrl + Shift + Arrows` | Ubah ukuran pembelahan sebesar 10 baris |
| `Super + Ctrl + Shift + Alt + Arrows` | Ubah ukuran pembelahan sebesar 100 baris |
| `Ctrl + Shift + T` | Tab baru  |
| `Ctrl + Shift + Arrows` | Berpindah antar tab |
| `Alt + Numbers` | Pergi ke tab tertentu |
| `Shift + Pg Up/Down` | Gulir riwayat |
| `Ctrl + Left mouse` | Buka tautan di browser |

## Manajer File

| Tombol Pintas              | Fungsi                       |
| ------------------- | ------------------------------ |
| `Ctrl + L`            | Pergi ke path                     |
| `Space`               | Pratinjau file (panah untuk navigasi) |
| `Alt + Up`       | Naik ke folder induk        |

## Neovim (dengan lazyvim)

### Navigasi

| Tombol Pintas                   | Fungsi                        |
| ------------------------ | ------------------------------- |
| `Space`                    | Tampilkan opsi perintah            |
| `Space Space`              | Buka file melalui pencarian fuzzy      |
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
| `A`                        | Tambahkan file baru di direktori induk      |
| `Shift + A`                | Tambahkan subdirektori baru di direktori induk    |
| `D`                        | Hapus file/direktori yang disorot     |
| `M`                        | Pindahkan file/direktori yang disorot       |
| `R`                        | Ganti nama file/direktori yang disorot     |
| `?`                        | Tampilkan bantuan untuk semua perintah      |

[Lihat semua tombol pintas Neovim yang dikonfigurasi oleh LazyVim](https://www.lazyvim.org/keymaps).

## Emoji Cepat

Kamu dapat menggunakan `Super + Ctrl + E` untuk menampilkan pemilih emoji lengkap yang mengetik pilihanmu langsung ke aplikasi tempatmu berada, atau kamu dapat menggunakan opsi akses cepat ini. Tekan `Shift + CapsLock`, lepaskan, lalu ketik dua tombol berikut.

| Tombol Pintas       | EM | Petunjuk       |
| ------------ | -- | ---------- |
| `Shift + CapsLock M S` | 😄 | senyum      |
| `Shift + CapsLock M C` | 😂 | menangis        |
| `Shift + CapsLock M L` | 😍 | cinta       |
| `Shift + CapsLock M V` | ✌️ | kemenangan    |
| `Shift + CapsLock M H` | ❤️ | hati      |
| `Shift + CapsLock M Y` | 👍 | ya        |
| `Shift + CapsLock M N` | 👎 | tidak         |
| `Shift + CapsLock M F` | 🖕 | sialan       |
| `Shift + CapsLock M W` | 🤞 | harapan       |
| `Shift + CapsLock M R` | 🤘 | rock       |
| `Shift + CapsLock M K` | 😘 | cium       |
| `Shift + CapsLock M E` | 🙄 | memutar mata    |
| `Shift + CapsLock M I` | 😉 | mengedip       |
| `Shift + CapsLock M P` | 🙏 | berdoa |
| `Shift + CapsLock M D` | 🤤 | ngiler      |
| `Shift + CapsLock M M` | 💰 | uang      |
| `Shift + CapsLock M X` | 🎉 | perayaan |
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
| `Shift + CapsLock Space N` | Namamu (seperti yang dimasukkan saat penyiapan)  |
| `Shift + CapsLock Space E` | Emailmu (seperti yang dimasukkan saat penyiapan)  |

Kamu dapat menambahkan lebih banyak milikmu sendiri dengan mengedit `~/.XCompose`, lalu menjalankan `omarchy restart xcompose` di terminal agar perubahan diterapkan.
