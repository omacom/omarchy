# Pintasan Keyboard

Ini adalah referensi untuk setiap pintasan keyboard yang disiapkan Omarchy. Kamu tidak perlu menghafalnya: `Super + K` menampilkan semua pintasan keyboard utama di layar (`Super + Alt + K` untuk yang Tmux dan `Super + Ctrl + K` untuk yang Herdr). Jika kamu baru memulai, baca [jendela & ruang kerja](08-navigation.md) terlebih dahulu.

Super adalah tombol Windows di keyboard PC dan Command di keyboard Mac.

## Cara pintasan keyboard ditata

Setiap pintasan keyboard berada di sebuah bidang, yang ditentukan oleh pengubahnya, dan setiap bidang memiliki satu tugas. Itulah yang membuat pintasan keyboard tidak tercampur, dan itu berarti kamu biasanya dapat menebak di mana sesuatu berada.

| Bidang | Apa saja di sana | Contoh |
| --- | --- | --- |
| `Super + key` | Sistem: jendela, ruang kerja, tata letak, dan menu inti | `Super + Space` menu Omarchy, `Super + W` tutup jendela, `Super + F` layar penuh |
| `Super + Shift + key` | Aplikasi | `Super + Shift + B` browser, `Super + Shift + E` email, `Super + Shift + N` editor |
| `Super + Ctrl + key` | Panel dan menu sistem | `Super + Ctrl + A` audio, `Super + Ctrl + N` jaringan, `Super + Ctrl + C` menu tangkapan |
| `Super + Ctrl + Alt + key` | Tindakan cepat dan pemberitahuan | `Super + Ctrl + Alt + T` tampilkan waktu, `Super + Ctrl + Alt + B` baterai, `Super + Ctrl + Alt + C` tangkapan layar |

Menambahkan `Alt` ke pintasan keyboard memberikan varian dari hal yang sama, tidak pernah sesuatu yang tidak terkait:

- `Super + Shift + B` membuka browser; `Super + Shift + Alt + B` membuka jendela pribadi
- `Super + Shift + E` membuka email; `Super + Shift + Alt + E` memulai email baru
- `Super + F` masuk layar penuh; `Super + Alt + F` masuk lebar penuh
- `Super + Ctrl + C` membuka menu tangkapan; `Super + Ctrl + Alt + C` melewati menu dan mengambil tangkapan layar

Saat menambahkan pintasan keyboard:

1. Pilih bidang berdasarkan fungsinya, lalu pilih tombolnya.
2. Jangan pindahkan pintasan keyboard yang sudah ada untuk memberi ruang. Cari tombol kosong di bidang yang tepat.
3. Hanya gunakan `Alt` untuk varian dari pintasan keyboard tanpa `Alt`.

Beberapa pintasan keyboard melanggar aturan ini karena memang praktis. `Shift` dengan panah atau `Tab` memindahkan atau membalikkan alih-alih membuka aplikasi, dan `Print`, tombol media, `Alt + Tab`, dan `Ctrl + Alt + Del` berfungsi seperti di tempat lain. Itu adalah pengecualian, bukan pola untuk ditiru.

Jika bawaan tidak cocok untukmu (misalnya kamu ingin `Super + Shift + S` untuk tangkapan layar seperti di Windows), ikat ulang di bawah _Setup > Keyboard > Keybindings_ di menu Omarchy.

## Navigasi

Lihat [jendela & ruang kerja](08-navigation.md) untuk panduan tentang ini.

### Menu dan bantuan

| Pintasan | Fungsi |
| --- | --- |
| `Super + Space` | Menu Omarchy (aplikasi dan segala hal lainnya) |
| `Super + Alt + Space` | Kisi aplikasi |
| `Super + Escape` | Menu sistem (suspensi, mulai ulang, dll) |
| `Super + Ctrl + L` | Kunci komputer |
| `Super + K` | Tampilkan semua pintasan keyboard |
| `Super + Alt + K` | Tampilkan pintasan keyboard tmux |
| `Super + Ctrl + K` | Tampilkan pintasan keyboard herdr |
| `Super + I` | Ganti bahasa input (dengan lebih dari satu tata letak atau metode input) |
| `Super + Shift + I` | Ganti bahasa input kembali |

### Jendela dan fokus

| Pintasan | Fungsi |
| --- | --- |
| `Super + W` or `Super + Q` | Tutup jendela |
| `Ctrl + Alt + Del` | Tutup semua jendela |
| `Super + M` | Perkecil jendela ke dock |
| `Super + T` | Alihkan jendela antara mode ubin/mengambang |
| `Super + J` | Alihkan posisi jendela (horizontal/vertikal) |
| `Super + O` | Alihkan jendela yang mencuat ke mode sticky'n'floating |
| `Super + F` | Masuk layar penuh |
| `Super + Alt + F` | Masuk lebar penuh |
| `Super + Ctrl + F` | Masuk layar penuh di dalam jendela |
| `Super + Arrow` | Pindahkan fokus ke jendela searah panah, menyeberang ke monitor di sisi tersebut di tepi layar |
| `Super + Shift + Arrow` | Tukar jendela dengan jendela lain searah panah, termasuk yang ada di monitor di sisi tersebut |
| `Super + Left Mouse` | Seret jendela |
| `Super + Right Mouse` | Ubah ukuran jendela |
| `Alt + Tab` | Berpindah maju antarjendela di ruang kerja aktif |
| `Alt + Shift + Tab` | Berpindah mundur antarjendela di ruang kerja aktif |

### Tata Letak

| Pintasan | Fungsi |
| --- | --- |
| `Super + L` | Berpindah antar tata letak dwindle, floating, dan scrolling |
| `Super + Alt + L` | Berpindah antar tata letak dalam urutan terbalik |

### Ruang Kerja

| Pintasan | Fungsi |
| --- | --- |
| `Super + 1…9/0` | Lompat ke ruang kerja tertentu (0 adalah 10) di monitor yang terfokus |
| `Super + Tab` | Lompat ke ruang kerja berikutnya di monitor yang terfokus |
| `Super + Shift + Tab` | Lompat ke ruang kerja sebelumnya di monitor yang terfokus |
| `Super + Ctrl + Tab` | Lompat ke ruang kerja terdahulu di monitor yang terfokus |
| `Super + Shift + 1…9/0` | Pindahkan jendela ke ruang kerja di monitor yang terfokus |
| `Super + Shift + Alt + 1…9/0` | Pindahkan jendela ke ruang kerja di monitor yang terfokus tanpa mengikutinya |
| `Super + Scroll Wheel` | Gulir melalui ruang kerja di monitor yang terfokus |
| `Super + S` | Alihkan scratchpad penuh |
| `Super + Alt + S` | Pindahkan jendela ke scratchpad penuh |
| `Super + the key above Tab` (grave on US layouts) | Alihkan konsol Quake |
| `Super + Shift + the key above Tab` (grave on US layouts) | Pindahkan jendela ke konsol Quake |

Di touchpad, usapan tiga dan empat jari mengganti ruang kerja, memindahkan jendela, dan membuka menu serta konsol Quake; lihat [keyboard, mouse, dan trackpad](35-keyboard-mouse-trackpad.md) untuk gesturnya.

### Monitor dan zoom

| Pintasan | Fungsi |
| --- | --- |
| `Super + Shift + Ctrl + Arrows` | Pindahkan jendela ke monitor ke arah tersebut |
| `Super + Shift + Alt + Arrows` | Pindahkan ruang kerja ke monitor ke arah tersebut |
| `Ctrl + Alt + Tab`| Berpindah fokus maju antarmonitor |
| `Ctrl + Alt + Shift + Tab`| Berpindah fokus mundur antarmonitor |
| `Super + /` | Maju selangkah melalui opsi penskalaan monitor |
| `Super + Alt + /` | Mundur selangkah melalui opsi penskalaan monitor |
| `Super + Ctrl + Z` | Perbesar tampilan layar (ulangi untuk zoom lebih besar) |
| `Super + Ctrl + Alt + Z` | Perkecil tampilan layar sepenuhnya |

### Mengubah ukuran jendela

| Pintasan | Fungsi |
| --- | --- |
| `Super + Minus` | Lebarkan jendela ke kiri |
| `Super + Equal` | Kecilkan jendela ke kiri |
| `Super + Shift + Minus` | Kecilkan jendela ke atas |
| `Super + Shift + Equal` | Lebarkan jendela ke bawah |
| `Super + Alt + Minus/Equal` | Pengubahan ukuran yang sama dalam langkah lebih kecil |
| `Super + Ctrl + Minus/Equal` | Pengubahan ukuran yang sama dalam langkah lebih besar |
| `Super + Alt + Home` | Simpan lebar jendela |
| `Super + Home` | Pulihkan lebar jendela yang disimpan |

Pengubahan ukuran menggunakan dua tombol di sebelah kanan 0, apa pun yang dicetak keyboard-mu pada tombol tersebut: `-` dan `=` di keyboard US, `+` dan `´` di Denmark dan Swedia, `+` dan `\` di Norwegia, `ß` dan `´` di Jerman, `'` dan `¡` di Spanyol, dan `-` dan `^` di Jepang (JIS). `Super + K` mencantumkannya seperti yang dicetak keyboard-mu. Di JIS, `Super + ^` adalah `Super + Equal`, sedangkan `Super + Shift + -` (yang mengetik `=`) adalah `Super + Shift + Minus`. Penskalaan monitor dan pengelola kata sandi menggunakan `/`; pada tata letak yang hanya mengetik `/` dengan Shift, seperti kebanyakan tata letak Eropa, keduanya menggunakan tombol di sebelah kiri Shift kanan sebagai gantinya (`-` di Denmark dan Jerman).

### Grup jendela

| Pintasan | Fungsi |
| --- | --- |
| `Super + G` | Alihkan pengelompokan jendela |
| `Super + Alt + G` | Keluarkan jendela dari grup |
| `Super + Alt + Tab` | Berpindah antarjendela dalam grup |
| `Super + Alt + Shift + Tab` | Berpindah mundur antarjendela dalam grup |
| `Super + Alt + Scroll Wheel` | Berpindah antarjendela dalam grup |
| `Super + Alt + 1/2/3/4/5` | Lompat ke jendela tertentu dalam grup |
| `Super + Alt + Arrow` | Pindahkan jendela ke dalam grup searah panah, termasuk yang ada di monitor di sisi tersebut |
| `Super + Ctrl + Left/Right` | Berpindah antarjendela di dalam grup tiling |

## Kontrol sistem

| Pintasan                  | Fungsi              |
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
| `Super + Ctrl + C` | Menu tangkapan (tangkapan layar, perekaman, pemilih warna) |
| `Super + Ctrl + O` | Menu alih |
| `Super + Ctrl + H` | Menu perangkat keras |
| `Super + Ctrl + E` | Pemilih emoji |
| `Super + Ctrl + .` | Transkode media |
| `Super + Shift + Ctrl + A` | Jalankan agen bawaanmu |
| `Power` key | Menu sistem |
| `Super + Shift + Copilot` key | Menu Omarchy |

## Penyesuaian

| Pintasan                  | Fungsi              |
| ----------------------- | --------------------- |
| `Shift + Brightness Up` | Kecerahan layar maksimum |
| `Shift + Brightness Down` | Kecerahan layar minimum |
| `Alt + Brightness Up/Down` | Perubahan kecerahan presisi 1% |
| `Alt + Volume Up/Down` | Perubahan volume presisi 1% |
| `Keyboard Brightness Up/Down` | Lampu latar keyboard lebih terang/redup |
| `Keyboard Backlight` | Berpindah antar tingkat lampu latar keyboard |
| `Ctrl + Brightness Up/Down` | Lampu latar keyboard lebih terang/redup, pada keyboard tanpa tombol khusus tersebut |
| `Mic Mute` | Bisukan mikrofon |
| `Shift + Mute` | Ganti keluaran audio |
| `Touchpad Toggle` | Nyalakan atau matikan touchpad |
| `Display` key | Berpindah antar tata letak ruang kerja |
| `Alt + Play` | Trek berikutnya |
| `Alt + Shift + Play` | Trek sebelumnya |

## Meluncurkan aplikasi

| Pintasan                  | Fungsi              |
| ----------------------- | --------------------- |
| `Super + Return`           | Terminal    |
| `Super + Alt + Return` | Terminal Tmux |
| `Super + Ctrl + Return` | Herdr (pengelola agen) |
| `Super + Shift + Return` or `Super + Shift + B`  | Browser    |
| `Super + Shift + Alt + B`           | Browser (pribadi/incognito)    |
| `Super + Shift + F`           | Pengelola file    |
| `Super + Shift + Alt + F`           | Pengelola file di cwd terminal    |
| `Super + Shift + M`           | Musik (Spotify)    |
| `Super + Shift + Alt + M`           | Musik (cliamp)    |
| `Super + Shift + /`           | Pengelola kata sandi (1password)    |
| `Super + Shift + Q` or `Calculator` key  | Kalkulator (Omacalc)    |
| `Super + Shift + D`           | Docker (lazydocker, setelah terpasang)    |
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

Ubah atau tambah pintasan keyboard di bawah _Setup > Keyboard > Keybindings_.

Di edisi Tiongkok, pintasan keyboard untuk layanan yang tidak berfungsi di daratan Tiongkok mengarah ke pengganti lokalnya: `Super + Shift + A` membuka DeepSeek, `Super + Shift + Alt + A` Qwen, `Super + Shift + Y` Bilibili, `Super + Shift + S` Amap, dan `Super + Shift + X` Weibo. Pintasan keyboard Spotify, Signal, HEY, WhatsApp, Google Messages, dan Google Photos dibiarkan tidak terikat di sana.

## Papan klip universal

| Pintasan                  | Fungsi              |
| ----------------------- | --------------------- |
| `Super + A`           | Pilih semua di aplikasi yang mendukung `Ctrl + A`    |
| `Super + C`           | Salin    |
| `Super + X`           | Potong (tidak di terminal)    |
| `Super + V`           | Tempel    |
| `Super + Ctrl + V`           | Pengelola papan klip    |

Ini berfungsi di mana saja, termasuk terminal. Lihat [papan klip](11-unified-clipboard-history.md).

## Tangkapan

| Pintasan              | Fungsi                       |
| ------------------- | ------------------------------ |
| `Print Screen`            | Tangkapan layar                      |
| `Super + Ctrl + Alt + C`            | Tangkapan layar (tangkapan yang sama, untuk keyboard tanpa tombol Print Screen) |
| `Super + Ctrl + C` | Menu tangkapan |
| `Alt + Print Screen`            | Rekaman layar                     |
| `Super + Shift + Ctrl + Alt + C` | Rekaman layar tanpa audio, melewati menu (tekan lagi untuk berhenti) |
| `Super + Print Screen` | Pemilih warna |
| `Super + Ctrl + Print Screen` | Ekstraksi teks ke papan klip |
| `Super + Alt + [` | Perkecil overlay webcam saat merekam |
| `Super + Alt + ]` | Perbesar overlay webcam saat merekam |
| `Alt + Shift + L` | Salin URL saat ini dari webapp atau browser |
| `Alt + Shift + D` | Unduh video di halaman saat ini ke `~/Videos` |
| `Alt + Space` | Mulai/hentikan dikte (memerlukan _Setup > Defaults > Dictation_) |
| `Right Alt` | Tahan untuk mendikte (memerlukan _Setup > Defaults > Dictation_) |

Dengan perekaman layar, pintasan keyboard akan menanyakan audio mana yang kamu inginkan terlebih dahulu, lalu mulai merekam. Tekan lagi untuk berhenti. Lihat [tangkapan layar dan perekaman](14-screenshots-recording.md) untuk detailnya.

Semua opsi tangkapan juga dapat diakses di bawah _Trigger > Capture_ di menu Omarchy (`Super + Space`).

## Notifikasi

| Pintasan                  | Fungsi              |
| ----------------------- | --------------------- |
| `Super + ,` | Tindaklanjuti notifikasi terbaru: buka, atau tekan satu-satunya tombolnya, pilih dari pilihannya, atau abaikan jika tidak ada pilihan  |
| `Super + Shift + ,` | Abaikan semua notifikasi |
| `Super + Ctrl + ,` | Kendalikan notifikasi dengan keyboard  |
| `Super + Alt + ,` | Abaikan notifikasi terbaru  |
| `Super + Shift + Alt + ,` | Buka riwayat notifikasi  |
| `Super + Ctrl + Alt + ,` | Alihkan pembungkaman notifikasi  |

## Gaya

| Pintasan                  | Fungsi              |
| ----------------------- | --------------------- |
| `Super + Ctrl + T` | Pilih tema baru (juga `Super + Ctrl + Shift + Space`) |
| `Super + Ctrl + W` | Pilih latar belakang tema (juga `Super + Ctrl + Space`) |
| `Super + Backspace` | Alihkan transparansi pada jendela |
| `Super + Ctrl + Backspace` | Alihkan aspek persegi jendela tunggal |

Tambahkan gambar latar belakangmu sendiri dengan _Install > Style > Background_ di menu Omarchy.

Semua opsi gaya juga dapat diakses di bawah _Appearance_ di menu Omarchy (`Super + Space`).

## Alihan

| Pintasan                  | Fungsi              |
| ----------------------- | --------------------- |
| `Super + Ctrl + I` | Alihkan penguncian saat idle |
| `Super + Ctrl + Delete` | Alihkan layar laptop nyala/mati |
| `Super + Ctrl + Alt + Delete` | Alihkan pencerminan layar laptop |
| `Super + Shift + Space` | Alihkan bar atas  |
| `Shift + Play` | Beralih ke sumber media berikutnya |
| `Super + Shift + Backspace` | Alihkan celah jendela |
| `Super + Ctrl + Alt + F` | Alihkan desktop layar penuh (bar atas + celah jendela) |

## Pengingat

| Pintasan                  | Fungsi              |
| ----------------------- | --------------------- |
| `Super + Ctrl + R` | Atur pengingat  |
| `Super + Ctrl + Alt + R` | Lihat semua pengingat  |
| `Super + Ctrl + Shift + R` | Hapus semua pengingat  |

## Pemberitahuan

| Pintasan                  | Fungsi              |
| ----------------------- | --------------------- |
| `Super + Ctrl + Alt + T` | Tampilkan waktu sebagai notifikasi  |
| `Super + Ctrl + Alt + B` | Tampilkan baterai sebagai notifikasi  |
| `Super + Ctrl + Alt + W` | Alihkan cuaca sebagai notifikasi  |

## Tmux

Sebagian besar pintasan keyboard Tmux dimulai dengan tombol prefix: tekan, lepaskan, lalu tekan tombol berikutnya. Prefix-nya adalah `Ctrl + Space` (`Ctrl + B` juga berfungsi). Kamu dapat mengubah pintasan keyboard ini di `~/.config/tmux/tmux.conf`. Lihat [terminal](25-terminal.md#tmux) untuk mengetahui apa itu Tmux.

### Panel

| Pintasan                  | Fungsi              |
| ----------------------- | --------------------- |
| `Prefix + v` | Belah panel di samping (vertikal) |
| `Prefix + h` | Belah panel di bawah (horizontal) |
| `Prefix + x` | Matikan panel |
| `Prefix + z` | Alihkan zoom panel (layar penuh) |
| `Alt + Return` | Belah panel di bawah (tanpa prefix) |
| `Alt + Shift + Return` | Belah panel di samping (tanpa prefix) |
| `Alt + Escape` | Matikan panel (tanpa prefix) |
| `Ctrl + Alt + Arrows` | Berpindah antarpanel |
| `Ctrl + Alt + Shift + Arrows` | Ubah ukuran panel |

### Jendela

| Pintasan                  | Fungsi              |
| ----------------------- | --------------------- |
| `Prefix + c` | Jendela baru |
| `Prefix + k` | Matikan jendela |
| `Prefix + r` | Ganti nama jendela |
| `Alt + 1-9` | Pergi ke jendela tertentu |
| `Alt + Arrow Left/Right` | Berpindah antarjendela |
| `Alt + Shift + Arrow Left/Right` | Pindahkan jendela ke kiri/kanan |

### Sesi

| Pintasan                  | Fungsi              |
| ----------------------- | --------------------- |
| `Prefix + C` | Sesi baru |
| `Prefix + K` | Matikan sesi |
| `Prefix + R` | Ganti nama sesi |
| `Prefix + N` | Sesi berikutnya |
| `Prefix + P` | Sesi sebelumnya |
| `Alt + Arrow Up/Down` | Berpindah antarsesi |
| `Prefix + s` | Daftar sesi |
| `Prefix + d` | Lepaskan dari sesi |

### Mode salin (gaya vi)

| Pintasan                  | Fungsi              |
| ----------------------- | --------------------- |
| `Prefix + [` | Masuk mode salin |
| `v` | Mulai pemilihan (di mode salin) |
| `y` | Salin pilihan (di mode salin) |

### Umum

| Pintasan                  | Fungsi              |
| ----------------------- | --------------------- |
| `Prefix + q` | Muat ulang konfigurasi |
| `Prefix + ?` | Tampilkan pintasan keyboard Tmux |
| `Prefix + :` | Prompt perintah |

### Fungsi tata letak Tmux

Fungsi-fungsi ini harus dijalankan di dalam sesi Tmux. Lihat [Fungsi tata letak Tmux](25-terminal.md#tmux-layout-functions) untuk melihat tampilan masing-masing fungsi.

| Perintah | Fungsi |
| ------- | -------- |
| `tdl <ai> [<second_ai>]` | Buat tata letak dev dengan editor, AI, dan terminal |
| `tdlm <ai> [<second_ai>]` | Buat tata letak dev per subdirektori |
| `tds` | Buat persegi dev dengan editor, pengamat diff, terminal, dan opencode |
| `tsl <count> <command>` | Buat tata letak swarm multi-panel |

## Terminal Ghostty

Ghostty adalah salah satu [terminal](25-terminal.md) yang dapat kamu pasang menggunakan _Install > Terminal_ di menu Omarchy.

| Pintasan                  | Fungsi              |
| ----------------------- | --------------------- |
| `Ctrl + Shift + E` | Belahan baru di bawah |
| `Ctrl + Shift + O` | Belahan baru di samping |
| `Ctrl + Alt + Arrows` | Berpindah antarbelahan |
| `Super + Ctrl + Shift + Arrows` | Ubah ukuran belahan sebanyak 10 baris |
| `Super + Ctrl + Shift + Alt + Arrows` | Ubah ukuran belahan sebanyak 100 baris |
| `Ctrl + Shift + T` | Tab baru  |
| `Ctrl + Shift + Arrows` | Berpindah antartab |
| `Alt + Numbers` | Pergi ke tab tertentu |
| `Shift + Pg Up/Down` | Gulir riwayat |
| `Ctrl + Left mouse` | Buka tautan di browser |

## Pengelola File

| Pintasan              | Fungsi                       |
| ------------------- | ------------------------------ |
| `Ctrl + L`            | Pergi ke path                     |
| `Space`               | Pratinjau file (panah untuk navigasi) |
| `Alt + Up`       | Naik ke folder induk        |

## Neovim (dengan lazyvim)

### Navigasi

| Pintasan                   | Fungsi                        |
| ------------------------ | ------------------------------- |
| `Space`                    | Tampilkan opsi perintah            |
| `Space Space`              | Buka file melalui pencarian fuzzy      |
| `Space E`                  | Alihkan bilah sisi                  |
| `Space G G`                | Tampilkan kontrol git               |
| `Space S G`                | Cari konten file             |
| `Ctrl + W W`               | Lompat antara bilah sisi dan editor |
| `Ctrl + Left/right arrow`  | Ubah ukuran bilah sisi          |
| `Shift + H`                      | Pergi ke tab file kiri             |
| `Shift + L`                      | Pergi ke tab file kanan            |
| `Space B D`                | Tutup tab file                  |

### Saat di bilah sisi

| Pintasan                   | Fungsi                        |
| ------------------------ | ------------------------------- |
| `A`                        | Tambah file baru di direktori induk      |
| `Shift + A`                | Tambah subdir baru di direktori induk    |
| `D`                        | Hapus file/dir yang disorot     |
| `M`                        | Pindahkan file/dir yang disorot       |
| `R`                        | Ganti nama file/dir yang disorot     |
| `?`                        | Tampilkan bantuan untuk semua perintah      |

[Lihat semua pintasan keyboard Neovim yang dikonfigurasi oleh LazyVim](https://www.lazyvim.org/keymaps).

## Emoji Cepat

Kamu dapat menggunakan `Super + Ctrl + E` untuk menampilkan pemilih emoji lengkap yang mengetik pilihanmu langsung ke aplikasi yang sedang kamu gunakan, atau kamu dapat menggunakan opsi akses cepat ini. Tekan `Shift + CapsLock`, lepaskan, lalu ketik dua tombol berikutnya.

| Pintasan       | EM | Petunjuk       |
| ------------ | -- | ---------- |
| `Shift + CapsLock M S` | 😄 | senyum      |
| `Shift + CapsLock M C` | 😂 | menangis        |
| `Shift + CapsLock M L` | 😍 | cinta       |
| `Shift + CapsLock M V` | ✌️ | kemenangan    |
| `Shift + CapsLock M H` | ❤️ | hati      |
| `Shift + CapsLock M Y` | 👍 | ya        |
| `Shift + CapsLock M N` | 👎 | tidak         |
| `Shift + CapsLock M F` | 🖕 | fuck       |
| `Shift + CapsLock M W` | 🤞 | harapan       |
| `Shift + CapsLock M R` | 🤘 | rock       |
| `Shift + CapsLock M K` | 😘 | ciuman       |
| `Shift + CapsLock M E` | 🙄 | memutar mata    |
| `Shift + CapsLock M I` | 😉 | mengedip       |
| `Shift + CapsLock M P` | 🙏 | berdoa |
| `Shift + CapsLock M D` | 🤤 | ngiler      |
| `Shift + CapsLock M M` | 💰 | uang      |
| `Shift + CapsLock M X` | 🎉 | xellebrate |
| `Shift + CapsLock M 1` | 💯 | 100%       |
| `Shift + CapsLock M T` | 🥂 | bersulang      |
| `Shift + CapsLock M O` |👌 | ok |
| `Shift + CapsLock M G` |👋 | sapaan |
| `Shift + CapsLock M A` |💪 | lengan |
| `Shift + CapsLock M B` |🤯 | meledak |

## Penyelesaian Cepat

| Pintasan       | Penyelesaian       |
| ------------ |  ---------- |
| `Shift + CapsLock Space Space` | — (mdash)   |
| `Shift + CapsLock Space N` | Namamu (seperti yang dimasukkan saat penyiapan)  |
| `Shift + CapsLock Space E` | Emailmu (seperti yang dimasukkan saat penyiapan)  |

Kamu dapat menambahkan lebih banyak milikmu sendiri dengan mengedit `~/.XCompose`, lalu menjalankan `omarchy restart xcompose` di terminal agar perubahan diterapkan.
