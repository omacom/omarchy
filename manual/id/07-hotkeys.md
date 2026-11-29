# Tombol Pintas

Anda dapat melihat semua binding keyboard utama dengan `Super + K` (binding Tmux dengan `Super + Alt + K` dan binding Herdr dengan `Super + Ctrl + K`).

## Cara tombol pintas ditata

Setiap tombol pintas berada pada suatu bidang, yang ditentukan oleh modifier-nya, dan setiap bidang memiliki satu tugas. Itulah yang membuat tombol pintas tidak kabur menjadi satu, dan itu berarti Anda biasanya dapat menebak di mana sesuatu berada.

| Bidang | Yang ada di sana | Contoh |
| --- | --- | --- |
| `Super + key` | Sistem: jendela, workspace, tata letak, dan menu inti | `Super + Space` menu Omarchy, `Super + W` tutup jendela, `Super + F` layar penuh |
| `Super + Shift + key` | Aplikasi | `Super + Shift + B` browser, `Super + Shift + E` email, `Super + Shift + N` editor |
| `Super + Ctrl + key` | Panel dan menu sistem | `Super + Ctrl + A` audio, `Super + Ctrl + N` jaringan, `Super + Ctrl + C` menu tangkapan |
| `Super + Ctrl + Alt + key` | Tindakan cepat dan pemberitahuan | `Super + Ctrl + Alt + T` tampilkan waktu, `Super + Ctrl + Alt + B` baterai, `Super + Ctrl + Alt + C` tangkapan layar |

Menambahkan `Alt` ke suatu tombol pintas memberi Anda varian dari hal yang sama, tidak pernah sesuatu yang tidak terkait:

- `Super + Shift + B` membuka browser; `Super + Shift + Alt + B` membuka jendela pribadi
- `Super + Shift + E` membuka email; `Super + Shift + Alt + E` memulai email baru
- `Super + F` masuk layar penuh; `Super + Alt + F` masuk lebar penuh
- `Super + Ctrl + C` membuka menu tangkapan; `Super + Ctrl + Alt + C` melewati menu dan mengambil tangkapan layar

Saat menambahkan tombol pintas:

1. Pilih bidang berdasarkan fungsinya, lalu pilih tombolnya.
2. Jangan memindahkan tombol pintas yang sudah ada untuk memberi ruang. Temukan tombol yang bebas pada bidang yang tepat.
3. Hanya gunakan `Alt` untuk varian dari tombol pintas tanpa `Alt` tersebut.

Beberapa tombol pintas melanggar aturan ini karena praktis. `Shift` dengan panah atau `Tab` memindahkan atau membalikkan arah, bukan membuka aplikasi, dan `Print`, tombol media, `Alt + Tab`, dan `Ctrl + Alt + Del` bekerja sebagaimana mestinya di tempat lain. Semuanya adalah pengecualian, bukan pola untuk ditiru.

Jika default tidak cocok untuk Anda (misalnya Anda ingin `Super + Shift + S` untuk tangkapan layar seperti di Windows), ikat ulang tombol tersebut di `~/.config/hypr/bindings.lua`.

## Navigasi

| Tombol Pintas | Fungsi |
| ----------------------- | --------------------- |
| `Super + Space` | Menu Omarchy (aplikasi dan segala hal lainnya) |
| `Super + Alt + Space` | Grid aplikasi |
| `Super + Escape` | Menu sistem (suspensi, mulai ulang, dll) |
| `Super + Ctrl + L` | Kunci komputer |
| `Super + W` atau `Super + Q` | Tutup jendela |
| `Ctrl + Alt + Del` | Tutup semua jendela |
| `Super + K` | Tampilkan semua tombol pintas |
| `Super + Alt + K` | Tampilkan tombol pintas tmux |
| `Super + Ctrl + K` | Tampilkan tombol pintas herdr |
| `Super + M` | Minimalkan jendela ke dock |
| `Super + T` | Alihkan jendela antara tiling/floating |
| `Super + J` | Alihkan posisi jendela (horizontal/vertikal) |
| `Super + O` | Alihkan jendela yang muncul menjadi sticky'n'floating |
| `Super + L` | Berpindah secara bergiliran melalui tata letak dwindle, floating, dan scrolling |
| `Super + Alt + L` | Berpindah secara bergiliran melalui tata letak dalam arah sebaliknya |
| `Super + P` | Alihkan gaya jendela pseudo (natural v stretch) |
| `Super + F` | Masuk layar penuh |
| `Super + Alt + F` | Masuk lebar penuh |
| `Super + Ctrl + F` | Masuk layar penuh di dalam jendela |
| `Super + 1…9/0` | Lompat ke workspace tertentu (0 adalah 10) di monitor yang terfokus |
| `Super + Tab` | Lompat ke workspace berikutnya di monitor yang terfokus |
| `Super + Shift + Tab` | Lompat ke workspace sebelumnya di monitor yang terfokus |
| `Super + Ctrl + Tab` | Lompat ke workspace terdahulu di monitor yang terfokus |
| `Super + Shift + 1…9/0` | Pindahkan jendela ke workspace di monitor yang terfokus |
| `Super + Shift + Alt + 1…9/0` | Pindahkan jendela ke workspace di monitor yang terfokus tanpa mengikutinya |
| `Super + S` | Alihkan scratchpad penuh |
| `Super + Alt + S` | Pindahkan jendela ke scratchpad penuh |
| `Super + the key above Tab` (grave pada tata letak US) | Alihkan konsol Quake |
| `Super + Shift + the key above Tab` (grave pada tata letak US) | Pindahkan jendela ke konsol Quake |
| `Super + Shift + Ctrl + Arrows` | Pindahkan jendela ke monitor ke arah tersebut |
| `Super + Shift + Alt + Arrows` | Pindahkan workspace ke monitor ke arah tersebut |
| `Super + Arrow` | Pindahkan fokus ke jendela ke arah panah, menyeberang ke monitor di sisi tersebut saat mencapai tepi layar |
| `Super + Shift + Arrow` | Tukar jendela dengan jendela lain ke arah panah, termasuk yang ada di monitor di sisi tersebut |
| `Super + Minus` | Lebarkan jendela ke kiri |
| `Super + Equal` | Kecilkan jendela ke kiri |
| `Super + Shift + Minus` | Kecilkan jendela ke atas |
| `Super + Shift + Equal` | Lebarkan jendela ke bawah |
| `Super + Alt + Minus/Equal` | Pengubahan ukuran yang sama dalam langkah yang lebih kecil |
| `Super + Ctrl + Minus/Equal` | Pengubahan ukuran yang sama dalam langkah yang lebih besar |
| `Super + Alt + Home` | Simpan lebar jendela |
| `Super + Home` | Pulihkan lebar jendela yang disimpan |
| `Super + Left Mouse` | Seret jendela ke mana-mana |
| `Super + Right Mouse` | Ubah ukuran jendela |
| `Super + Scroll Wheel` | Gulir melalui workspace di monitor yang terfokus |
| `Super + G` | Alihkan pengelompokan jendela |
| `Super + Alt + G` | Keluarkan jendela dari pengelompokan |
| `Super + Alt + Tab` | Berpindah secara bergiliran antarjendela dalam pengelompokan |
| `Super + Alt + Shift + Tab` | Berpindah mundur secara bergiliran antarjendela dalam pengelompokan |
| `Super + Alt + Scroll Wheel` | Berpindah secara bergiliran antarjendela dalam pengelompokan |
| `Super + Alt + 1/2/3/4/5` | Lompat ke jendela tertentu dalam pengelompokan |
| `Super + Alt + Arrow` | Pindahkan jendela ke dalam pengelompokan ke arah panah, termasuk yang ada di monitor di sisi tersebut |
| `Super + Ctrl + Left/Right` | Berpindah antarjendela di dalam grup tiling |
| `Super + Ctrl + Z` | Perbesar tampilan layar (ulangi untuk memperbesar lebih jauh) |
| `Super + Ctrl + Alt + Z` | Perkecil tampilan layar sepenuhnya |
| `Super + /` | Maju selangkah melalui opsi penskalaan monitor |
| `Super + Alt + /` | Mundur selangkah melalui opsi penskalaan monitor |
| `Alt + Tab` | Berpindah maju secara bergiliran melalui jendela di workspace aktif |
| `Alt + Shift + Tab` | Berpindah mundur secara bergiliran melalui jendela di workspace aktif |
| `Ctrl + Alt + Tab` | Berpindah fokus maju secara bergiliran melalui monitor |
| `Ctrl + Alt + Shift + Tab` | Berpindah fokus mundur secara bergiliran melalui monitor |
| `Super + I` | Ganti bahasa input (dengan lebih dari satu tata letak atau metode input) |
| `Super + Shift + I` | Ganti kembali bahasa input |

Di touchpad, usapan tiga dan empat jari mengganti workspace, memindahkan jendela, dan membuka menu serta konsol Quake; lihat [keyboard, mouse, dan trackpad](34-keyboard-mouse-trackpad.md) untuk gesturnya.

Pengubahan ukuran menggunakan dua tombol di sebelah kanan 0, apa pun yang tercetak keyboard Anda pada tombol tersebut: `-` dan `=` pada keyboard US, `+` dan `´` pada bahasa Denmark dan Swedia, `+` dan `\` pada bahasa Norwegia, `ß` dan `´` pada bahasa Jerman, `'` dan `¡` pada bahasa Spanyol, dan `-` dan `^` pada bahasa Jepang (JIS). `Super + K` mencantumkannya sebagaimana tercetak pada keyboard Anda. Pada JIS, `Super + ^` adalah `Super + Equal`, sedangkan `Super + Shift + -` (yang mengetik `=`) adalah `Super + Shift + Minus`. Penskalaan monitor dan manajer kata sandi menggunakan `/`; pada tata letak yang hanya mengetik `/` dengan Shift, seperti kebanyakan tata letak Eropa, keduanya menggunakan tombol di sebelah kiri Shift kanan sebagai gantinya (`-` pada bahasa Denmark dan Jerman).

## Kontrol sistem

| Tombol Pintas | Fungsi |
| ----------------------- | --------------------- |
| `Super + Ctrl + A` | Panel audio |
| `Super + Ctrl + B` | Panel Bluetooth |
| `Super + Ctrl + N` | Panel Wifi/jaringan |
| `Super + Ctrl + D` | Panel tampilan |
| `Super + Ctrl + P` | Panel daya |
| `Super + Ctrl + X` | Panel Agents |
| `Super + Ctrl + Alt + D` | Panel kalender |
| `Super + Ctrl + Alt + E` | Panel jam dunia |
| `Super + Ctrl + 1-9` | Alihkan panel bar berdasarkan posisi |
| `Super + Ctrl + S` | Menu berbagi (via LocalSend) |
| `Super + Ctrl + C` | Kontrol tangkapan (tangkapan layar/perekaman/pemilih) |
| `Super + Ctrl + O` | Alihkan menu |
| `Super + Ctrl + H` | Menu perangkat keras |
| `Super + Ctrl + E` | Pemilih emoji |
| `Super + Ctrl + .` | Transkode media |
| `Super + Shift + Ctrl + A` | Mulai agen default Anda |
| `Power` tombol | Menu sistem |
| `Super + Shift + Copilot` tombol | Menu Omarchy |

## Penyesuaian

| Tombol Pintas | Fungsi |
| ----------------------- | --------------------- |
| `Shift + Brightness Up` | Kecerahan layar maksimum |
| `Shift + Brightness Down` | Kecerahan layar minimum |
| `Alt + Brightness Up/Down` | Perubahan kecerahan presisi 1% |
| `Alt + Volume Up/Down` | Perubahan volume presisi 1% |
| `Keyboard Brightness Up/Down` | Lampu latar keyboard lebih terang/lebih redup |
| `Keyboard Backlight` | Berpindah secara bergiliran melalui tingkat lampu latar keyboard |
| `Ctrl + Brightness Up/Down` | Lampu latar keyboard lebih terang/lebih redup, pada keyboard tanpa tombolnya sendiri |
| `Mic Mute` | Bisukan mikrofon |
| `Shift + Mute` | Ganti output audio |
| `Touchpad Toggle` | Nyalakan atau matikan touchpad |
| `Display` tombol | Berpindah secara bergiliran melalui tata letak workspace |
| `Alt + Play` | Trek berikutnya |
| `Alt + Shift + Play` | Trek sebelumnya |

## Meluncurkan aplikasi

| Tombol Pintas | Fungsi |
| ----------------------- | --------------------- |
| `Super + Return` | Terminal |
| `Super + Alt + Return` | Terminal Tmux |
| `Super + Ctrl + Return` | Herdr (manajer agen) |
| `Super + Shift + Return` atau `Super + Shift + B` | Browser |
| `Super + Shift + Alt + B` | Browser (pribadi/incognito) |
| `Super + Shift + F` | Manajer file |
| `Super + Shift + Alt + F` | Manajer file di cwd terminal |
| `Super + Shift + M` | Musik (Spotify) |
| `Super + Shift + Alt + M` | Musik (cliamp) |
| `Super + Shift + /` | Manajer kata sandi (1password) |
| `Super + Shift + Q` atau `Calculator` tombol | Kalkulator (Omacalc) |
| `Super + Shift + D` | Docker (lazydocker, setelah terinstal) |
| `Super + Shift + T` | Aktivitas (btop) |
| `Super + Shift + N` | Editor (Plain, atau default pilihan Anda) |
| `Super + Shift + C` | Kalender ([HEY](https://hey.com/)) |
| `Super + Shift + E` | Email ([HEY](https://hey.com/)) |
| `Super + Shift + Alt + E` | Email baru ([HEY](https://hey.com/)) |
| `Super + Shift + A` | AI (ChatGPT) |
| `Super + Shift + Alt + A` | AI (Grok) |
| `Super + Shift + G` | Aplikasi pesan (Signal) |
| `Super + Shift + P` | Google Photos |
| `Super + Shift + S` | Google Maps |
| `Super + Shift + Alt + G` | Aplikasi pesan (WhatsApp) |
| `Super + Shift + Ctrl + G` | Aplikasi pesan (Google) |
| `Super + Shift + O` | Obsidian |
| `Super + Shift + W` | Menulis (Omawrite) |
| `Super + Shift + X` | X |
| `Super + Shift + Alt + X` | X (postingan baru) |
| `Super + Shift + Y` | YouTube |

Ubah/tambah binding di `~/.config/hypr/bindings.lua`.

## Clipboard universal

| Tombol Pintas | Fungsi |
| ----------------------- | --------------------- |
| `Super + A` | Pilih semua di aplikasi yang mendukung `Ctrl + A` |
| `Super + C` | Salin |
| `Super + X` | Potong (tidak di terminal) |
| `Super + V` | Tempel |
| `Super + Ctrl + V` | Manajer clipboard |

Biasanya di Linux, Anda perlu `Ctrl + Shift + C/V` untuk menyalin dan menempel di terminal dan `Ctrl + C/V` untuk melakukannya di semua tempat lain. Tombol pintas clipboard terpadu Omarchy ini berfungsi di mana-mana.

## Tangkapan

| Tombol Pintas | Fungsi |
| ------------------- | ------------------------------ |
| `Print Screen` | Tangkapan layar |
| `Super + Ctrl + Alt + C` | Tangkapan layar (tangkapan yang sama, untuk keyboard tanpa tombol Print Screen) |
| `Super + Ctrl + C` | Menu tangkapan |
| `Alt + Print Screen` | Rekaman layar |
| `Super + Shift + Ctrl + Alt + C` | Rekaman layar tanpa audio, melewati menu (tekan lagi untuk berhenti) |
| `Super + Print Screen` | Pemilih warna |
| `Super + Ctrl + Print Screen` | Ekstraksi teks ke clipboard |
| `Super + Alt + [` | Perkecil overlay webcam saat merekam |
| `Super + Alt + ]` | Perbesar overlay webcam saat merekam |
| `Alt + Shift + L` | Salin URL saat ini dari webapp atau browser |
| `Alt + Shift + D` | Unduh video di halaman saat ini ke `~/Videos` |
| `Alt + Space` | Mulai/hentikan dikte (memerlukan _Setup > Defaults > Dictation_) |
| `Right Alt` | Tahan untuk mendikte (memerlukan _Setup > Defaults > Dictation_) |

Dengan perekaman layar, tombol pintas pertama-tama menanyakan audio mana yang Anda inginkan, lalu mulai merekam. Tekan lagi untuk berhenti. Lihat [tangkapan layar dan perekaman](12-screenshots-recording.md) untuk detailnya.

Semua opsi tangkapan juga dapat diakses di bawah _Trigger > Capture_ di menu Omarchy (`Super + Space`).

## Notifikasi

| Tombol Pintas | Fungsi |
| ----------------------- | --------------------- |
| `Super + ,` | Bertindak pada notifikasi terbaru: buka notifikasi tersebut atau tekan satu-satunya tombolnya, pilih dari pilihannya, atau tutup notifikasi tersebut jika tidak ada pilihan |
| `Super + Shift + ,` | Tutup semua notifikasi |
| `Super + Ctrl + ,` | Kontrol notifikasi dengan keyboard |
| `Super + Alt + ,` | Tutup notifikasi terbaru |
| `Super + Shift + Alt + ,` | Buka riwayat notifikasi |
| `Super + Ctrl + Alt + ,` | Alihkan pembisuan notifikasi |

## Gaya

| Tombol Pintas | Fungsi |
| ----------------------- | --------------------- |
| `Super + Ctrl + T` | Pilih tema baru (juga `Super + Ctrl + Shift + Space`) |
| `Super + Ctrl + W` | Pilih latar belakang tema (juga `Super + Ctrl + Space`) |
| `Super + Backspace` | Alihkan transparansi pada jendela |
| `Super + Ctrl + Backspace` | Alihkan aspek persegi jendela tunggal |

Gambar latar belakang tambahan berada di `~/.config/omarchy/backgrounds/<theme name>`. Juga tersedia melalui _Install > Style > Background_ di menu Omarchy.

Semua opsi gaya juga dapat diakses di bawah _Appearance_ di menu Omarchy (`Super + Space`).

## Pengalih

| Tombol Pintas | Fungsi |
| ----------------------- | --------------------- |
| `Super + Ctrl + I` | Alihkan penguncian saat idle |
| `Super + Ctrl + Delete` | Alihkan layar laptop hidup/mati |
| `Super + Ctrl + Alt + Delete` | Alihkan pencerminan layar laptop |
| `Super + Shift + Space` | Alihkan bar atas |
| `Shift + Mute` | Beralih ke output audio berikutnya |
| `Shift + Play` | Beralih ke sumber media berikutnya |
| `Super + Shift + Backspace` | Alihkan celah jendela |
| `Super + Ctrl + Alt + F` | Alihkan desktop layar penuh (bar atas + celah jendela) |

## Pengingat

| Tombol Pintas | Fungsi |
| ----------------------- | --------------------- |
| `Super + Ctrl + R` | Atur pengingat |
| `Super + Ctrl + Alt + R` | Lihat semua pengingat |
| `Super + Ctrl + Shift + R` | Hapus semua pengingat |

## Pemberitahuan

| Tombol Pintas | Fungsi |
| ----------------------- | --------------------- |
| `Super + Ctrl + Alt + T` | Tampilkan waktu sebagai notifikasi |
| `Super + Ctrl + Alt + B` | Tampilkan baterai sebagai notifikasi |
| `Super + Ctrl + Alt + W` | Alihkan cuaca sebagai notifikasi |

## Tmux

Tombol prefix adalah `Ctrl + Space` (`Ctrl + B` juga berfungsi). Anda dapat mengubah binding ini di `~/.config/tmux/tmux.conf`.

### Panel

| Tombol Pintas | Fungsi |
| ----------------------- | --------------------- |
| `Prefix + v` | Belah panel di samping (vertikal) |
| `Prefix + h` | Belah panel di bawah (horizontal) |
| `Prefix + x` | Matikan panel |
| `Prefix + z` | Alihkan zoom panel (layar penuh) |
| `Alt + Enter` | Belah panel di bawah (tanpa prefix) |
| `Alt + Shift + Enter` | Belah panel di samping (tanpa prefix) |
| `Alt + Escape` | Matikan panel (tanpa prefix) |
| `Ctrl + Alt + Arrows` | Berpindah antarpanel |
| `Ctrl + Alt + Shift + Arrows` | Ubah ukuran panel |

### Jendela

| Tombol Pintas | Fungsi |
| ----------------------- | --------------------- |
| `Prefix + c` | Jendela baru |
| `Prefix + k` | Matikan jendela |
| `Prefix + r` | Ganti nama jendela |
| `Alt + 1-9` | Pergi ke jendela tertentu |
| `Alt + Arrow Left/Right` | Berpindah antarjendela |
| `Alt + Shift + Arrow Left/Right` | Pindahkan jendela ke kiri/kanan |

### Sesi

| Tombol Pintas | Fungsi |
| ----------------------- | --------------------- |
| `Prefix + C` | Sesi baru |
| `Prefix + K` | Matikan sesi |
| `Prefix + R` | Ganti nama sesi |
| `Prefix + N` | Sesi berikutnya |
| `Prefix + P` | Sesi sebelumnya |
| `Alt + Arrow Up/Down` | Berpindah antarsesi |
| `Prefix + s` | Daftar sesi |
| `Prefix + d` | Lepaskan diri dari sesi |

### Mode salin (gaya vi)

| Tombol Pintas | Fungsi |
| ----------------------- | --------------------- |
| `Prefix + [` | Masuk mode salin |
| `v` | Mulai pemilihan (dalam mode salin) |
| `y` | Salin pilihan (dalam mode salin) |

### Umum

| Tombol Pintas | Fungsi |
| ----------------------- | --------------------- |
| `Prefix + q` | Muat ulang konfigurasi |
| `Prefix + ?` | Tampilkan binding tombol Tmux |
| `Prefix + :` | Prompt perintah |

### Fungsi tata letak Tmux

Fungsi-fungsi ini harus dijalankan di dalam sesi Tmux.

| Perintah | Fungsi |
| ------- | -------- |
| `tdl <ai> [<second_ai>]` | Buat tata letak dev dengan editor, AI, dan terminal |
| `tdlm <ai> [<second_ai>]` | Buat tata letak dev per subdirektori |
| `tsl <count> <command>` | Buat tata letak swarm multi-panel |

## Terminal Ghostty

Terminal Ghostty diinstal menggunakan _Install > Terminal_ melalui menu Omarchy.

| Tombol Pintas | Fungsi |
| ----------------------- | --------------------- |
| `Ctrl + Shift + E` | Belahan baru di bawah |
| `Ctrl + Shift + O` | Belahan baru di samping |
| `Ctrl + Alt + Arrows` | Berpindah antarbelahan |
| `Super + Ctrl + Shift + Arrows` | Ubah ukuran belahan sebanyak 10 baris |
| `Super + Ctrl + Shift + Alt + Arrows` | Ubah ukuran belahan sebanyak 100 baris |
| `Ctrl + Shift + T` | Tab baru |
| `Ctrl + Shift + Arrows` | Berpindah antartab |
| `Alt + Numbers` | Pergi ke tab tertentu |
| `Shift + Pg Up/Down` | Gulir riwayat |
| `Ctrl + Left mouse` | Buka tautan di browser |

## Manajer File

| Tombol Pintas | Fungsi |
| ------------------- | ------------------------------ |
| `Ctrl + L` | Pergi ke path |
| `Space` | Pratinjau file (panah untuk menavigasi) |
| `Alt + Up` | Naik ke folder induk |

## Neovim (w/ lazyvim)

### Navigasi

| Tombol Pintas | Fungsi |
| ------------------------ | ------------------------------- |
| `Space` | Tampilkan opsi perintah |
| `Space Space` | Buka file melalui pencarian fuzzy |
| `Space E` | Alihkan bilah samping |
| `Space G G` | Tampilkan kontrol git |
| `Space S G` | Cari konten file |
| `Ctrl + W W` | Lompat antara bilah samping dan editor |
| `Ctrl + Left/right arrow` | Ubah ukuran bilah samping |
| `Shift + H` | Pergi ke tab file kiri |
| `Shift + L` | Pergi ke tab file kanan |
| `Space B D` | Tutup tab file |

### Saat berada di bilah samping

| Tombol Pintas | Fungsi |
| ------------------------ | ------------------------------- |
| `A` | Tambahkan file baru di direktori induk |
| `Shift + A` | Tambahkan subdirektori baru di direktori induk |
| `D` | Hapus file/direktori yang disorot |
| `M` | Pindahkan file/direktori yang disorot |
| `R` | Ganti nama file/direktori yang disorot |
| `?` | Tampilkan bantuan untuk semua perintah |

[Lihat semua tombol pintas Neovim yang dikonfigurasi oleh LazyVim](https://www.lazyvim.org/keymaps).

## Emoji Cepat

Anda dapat menggunakan `Super + Ctrl + E` untuk menampilkan pemilih emoji lengkap yang akan menempatkan pilihan di clipboard atau Anda dapat menggunakan opsi akses cepat ini.

| Tombol Pintas | EM | Petunjuk |
| ------------ | -- | ---------- |
| `Shift + CapsLock M S` | 😄 | senyum |
| `Shift + CapsLock M C` | 😂 | tangis |
| `Shift + CapsLock M L` | 😍 | cinta |
| `Shift + CapsLock M V` | ✌️ | kemenangan |
| `Shift + CapsLock M H` | ❤️ | hati |
| `Shift + CapsLock M Y` | 👍 | ya |
| `Shift + CapsLock M N` | 👎 | tidak |
| `Shift + CapsLock M F` | 🖕 | fuck |
| `Shift + CapsLock M W` | 🤞 | harapan |
| `Shift + CapsLock M R` | 🤘 | rock |
| `Shift + CapsLock M K` | 😘 | cium |
| `Shift + CapsLock M E` | 🙄 | memutar mata |
| `Shift + CapsLock M I` | 😉 | mengedip |
| `Shift + CapsLock M P` | 🙏 | berdoa |
| `Shift + CapsLock M D` | 🤤 | ngiler |
| `Shift + CapsLock M M` | 💰 | uang |
| `Shift + CapsLock M X` | 🎉 | xellebrate |
| `Shift + CapsLock M 1` | 💯 | 100% |
| `Shift + CapsLock M T` | 🥂 | bersulang |
| `Shift + CapsLock M O` |👌 | ok |
| `Shift + CapsLock M G` |👋 | sapaan |
| `Shift + CapsLock M A` |💪 | lengan |
| `Shift + CapsLock M B` |🤯 | meledak |

## Penyelesaian Cepat

| Tombol Pintas | Penyelesaian |
| ------------ |  ---------- |
| `Shift + CapsLock Space Space` | — (mdash) |
| `Shift + CapsLock Space N` | Nama Anda (sebagaimana dimasukkan saat penyiapan) |
| `Shift + CapsLock Space E` | Email Anda (sebagaimana dimasukkan saat penyiapan) |

Anda dapat menambahkan lebih banyak milik Anda sendiri dengan mengedit `~/.XCompose`, lalu menjalankan `omarchy restart xcompose` di terminal agar perubahan diterapkan.
