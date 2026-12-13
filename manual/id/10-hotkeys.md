# Pintasan Keyboard

Ini adalah referensi untuk setiap pintasan keyboard yang disiapkan Omarchy. Kamu tidak perlu menghafalnya: `Super + K` menampilkan semua pintasan keyboard utama di layar (`Super + Alt + K` untuk yang Tmux dan `Super + Ctrl + K` untuk yang Herdr). Jika kamu baru mulai, baca [jendela & workspace](08-navigation.md) terlebih dahulu.

Super adalah tombol Windows di keyboard PC dan Command di keyboard Mac.

## Cara pintasan keyboard ditata

Setiap pintasan keyboard berada di satu bidang, ditentukan oleh modifier-nya, dan setiap bidang punya satu tugas. Itulah yang membuat pintasan keyboard tidak tercampur aduk, dan itu berarti kamu biasanya bisa menebak di mana sesuatu berada.

| Bidang | Apa yang ada di sana | Contoh |
| --- | --- | --- |
| `Super + key` | Sistem: jendela, workspace, tata letak, dan menu inti | `Super + Space` menu Omarchy, `Super + W` tutup jendela, `Super + F` layar penuh |
| `Super + Shift + key` | Aplikasi | `Super + Shift + B` browser, `Super + Shift + E` email, `Super + Shift + N` editor |
| `Super + Ctrl + key` | Panel dan menu sistem | `Super + Ctrl + A` audio, `Super + Ctrl + N` jaringan, `Super + Ctrl + C` menu tangkapan |
| `Super + Ctrl + Alt + key` | Tindakan cepat dan pemberitahuan | `Super + Ctrl + Alt + T` tampilkan waktu, `Super + Ctrl + Alt + B` baterai, `Super + Ctrl + Alt + C` tangkapan layar |

Menambahkan `Alt` ke pintasan keyboard memberimu varian dari hal yang sama, tidak pernah sesuatu yang tidak terkait:

- `Super + Shift + B` membuka browser; `Super + Shift + Alt + B` membuka jendela privat
- `Super + Shift + E` membuka email; `Super + Shift + Alt + E` memulai email baru
- `Super + F` menjadi layar penuh; `Super + Alt + F` menjadi lebar penuh
- `Super + Ctrl + C` membuka menu tangkapan; `Super + Ctrl + Alt + C` melewati menu dan mengambil tangkapan layar

Saat menambahkan pintasan keyboard:

1. Pilih bidang berdasarkan fungsinya, lalu pilih tombolnya.
2. Jangan pindahkan pintasan keyboard yang sudah ada untuk memberi ruang. Temukan tombol kosong di bidang yang tepat.
3. Hanya gunakan `Alt` untuk varian dari pintasan keyboard tanpa `Alt` tersebut.

Beberapa pintasan keyboard melanggar aturan ini karena memang praktis. `Shift` dengan panah atau `Tab` memindahkan atau membalikkan arah alih-alih membuka aplikasi, dan `Print`, tombol media, `Alt + Tab`, dan `Ctrl + Alt + Del` bekerja seperti di tempat lain. Itu pengecualian, bukan pola untuk ditiru.

Jika bawaan tidak cocok untukmu (misalnya kamu ingin `Super + Shift + S` untuk tangkapan layar seperti di Windows), ubah ikatannya di _Setup > Keyboard > Keybindings_ dalam menu Omarchy.

## Menavigasi

Lihat [jendela & workspace](08-navigation.md) untuk panduan langkah demi langkah tentang ini.

### Menu dan bantuan

| Pintasan Keyboard | Fungsi |
| --- | --- |
| `Super + Space` | Menu Omarchy (aplikasi dan segala hal lainnya) |
| `Super + Alt + Space` | Grid aplikasi |
| `Super + D` | Mulai atau hentikan dialog agent (ucapkan "stop" untuk mengakhiri) |
| `Super + Escape` | Menu sistem (suspend, restart, dll) |
| `Super + Ctrl + L` | Kunci komputer |
| `Super + K` | Tampilkan semua pintasan keyboard |
| `Super + Alt + K` | Tampilkan pintasan keyboard tmux |
| `Super + Ctrl + K` | Tampilkan pintasan keyboard herdr |
| `Super + I` | Ganti bahasa input (dengan lebih dari satu tata letak atau metode input) |
| `Super + Shift + I` | Ganti kembali bahasa input |

### Jendela dan fokus

| Pintasan Keyboard | Fungsi |
| --- | --- |
| `Super + W` or `Super + Q` | Tutup jendela |
| `Ctrl + Alt + Del` | Tutup semua jendela |
| `Super + M` | Perkecil jendela ke dock |
| `Super + T` | Alihkan jendela antara tiling/floating |
| `Super + J` | Alihkan posisi jendela (horizontal/vertikal) |
| `Super + O` | Alihkan jendela yang muncul menjadi sticky'n'floating |
| `Super + F` | Menjadi layar penuh |
| `Super + Alt + F` | Menjadi lebar penuh |
| `Super + Ctrl + F` | Menjadi layar penuh di dalam jendela |
| `Super + Arrow` | Pindahkan fokus ke jendela searah panah, menyeberang ke monitor di sisi tersebut di tepi layar |
| `Super + Shift + Arrow` | Tukar jendela dengan jendela lain searah panah, termasuk yang ada di monitor di sisi tersebut |
| `Super + Left Mouse` | Seret jendela ke mana-mana |
| `Super + Right Mouse` | Ubah ukuran jendela |
| `Alt + Tab` | Berpindah maju melalui jendela di workspace aktif |
| `Alt + Shift + Tab` | Berpindah mundur melalui jendela di workspace aktif |

### Tata Letak

| Pintasan Keyboard | Fungsi |
| --- | --- |
| `Super + L` | Berpindah melalui tata letak dwindle, floating, dan scrolling |
| `Super + Alt + L` | Berpindah melalui tata letak secara terbalik |

### Workspace

| Pintasan Keyboard | Fungsi |
| --- | --- |
| `Super + 1…9/0` | Loncat ke workspace tertentu (0 adalah 10) di monitor yang difokuskan |
| `Super + Tab` | Loncat ke workspace berikutnya di monitor yang difokuskan |
| `Super + Shift + Tab` | Loncat ke workspace sebelumnya di monitor yang difokuskan |
| `Super + Ctrl + Tab` | Loncat ke workspace terdahulu di monitor yang difokuskan |
| `Super + Shift + 1…9/0` | Pindahkan jendela ke workspace di monitor yang difokuskan |
| `Super + Shift + Alt + 1…9/0` | Pindahkan jendela ke workspace di monitor yang difokuskan tanpa mengikutinya |
| `Super + Scroll Wheel` | Gulir melalui workspace di monitor yang difokuskan |
| `Super + S` | Alihkan scratchpad penuh |
| `Super + Alt + S` | Pindahkan jendela ke scratchpad penuh |
| `Super + the key above Tab` (grave di tata letak US) | Alihkan konsol Quake |
| `Super + Shift + the key above Tab` (grave di tata letak US) | Pindahkan jendela ke konsol Quake |

Di touchpad, usapan tiga dan empat jari mengganti workspace, memindahkan jendela, dan membuka menu serta konsol Quake; lihat [keyboard, mouse, dan trackpad](35-keyboard-mouse-trackpad.md) untuk gesturnya.

### Monitor dan zoom

| Pintasan Keyboard | Fungsi |
| --- | --- |
| `Super + Shift + Ctrl + Arrows` | Pindahkan jendela ke monitor di arah tersebut |
| `Super + Shift + Alt + Arrows` | Pindahkan workspace ke monitor di arah tersebut |
| `Ctrl + Alt + Tab`| Berpindah fokus maju melalui monitor |
| `Ctrl + Alt + Shift + Tab`| Berpindah fokus mundur melalui monitor |
| `Super + /` | Maju selangkah melalui opsi penskalaan monitor |
| `Super + Alt + /` | Mundur selangkah melalui opsi penskalaan monitor |
| `Super + Ctrl + Z` | Perbesar tampilan layar (ulangi untuk zoom lebih besar) |
| `Super + Ctrl + Alt + Z` | Perkecil tampilan layar sepenuhnya |

### Mengubah ukuran jendela

| Pintasan Keyboard | Fungsi |
| --- | --- |
| `Super + Minus` | Perlebar jendela ke kiri |
| `Super + Equal` | Perkecil jendela ke kiri |
| `Super + Shift + Minus` | Perkecil jendela ke atas |
| `Super + Shift + Equal` | Perlebar jendela ke bawah |
| `Super + Alt + Minus/Equal` | Pengubahan ukuran yang sama dalam langkah lebih kecil |
| `Super + Ctrl + Minus/Equal` | Pengubahan ukuran yang sama dalam langkah lebih besar |
| `Super + Alt + Home` | Simpan lebar jendela |
| `Super + Home` | Pulihkan lebar jendela yang disimpan |

Pengubahan ukuran menggunakan dua tombol di kanan 0, apa pun yang tercetak di keyboardmu: `-` dan `=` di keyboard US, `+` dan `´` di Denmark dan Swedia, `+` dan `\` di Norwegia, `ß` dan `´` di Jerman, `'` dan `¡` di Spanyol, dan `-` dan `^` di Jepang (JIS). `Super + K` mencantumkannya seperti yang tercetak di keyboardmu. Di JIS, `Super + ^` adalah `Super + Equal`, sedangkan `Super + Shift + -` (yang mengetik `=`) adalah `Super + Shift + Minus`. Penskalaan monitor dan pengelola kata sandi menggunakan `/`; di tata letak yang hanya mengetik `/` dengan Shift, seperti kebanyakan tata letak Eropa, mereka menggunakan tombol di kiri Shift kanan sebagai gantinya (`-` di Denmark dan Jerman).

### Grup jendela

| Pintasan Keyboard | Fungsi |
| --- | --- |
| `Super + G` | Alihkan pengelompokan jendela |
| `Super + Alt + G` | Keluarkan jendela dari pengelompokan |
| `Super + Alt + Tab` | Berpindah antar jendela dalam pengelompokan |
| `Super + Alt + Shift + Tab` | Berpindah mundur antar jendela dalam pengelompokan |
| `Super + Alt + Scroll Wheel` | Berpindah antar jendela dalam pengelompokan |
| `Super + Alt + 1/2/3/4/5` | Loncat ke jendela tertentu dalam pengelompokan |
| `Super + Alt + Arrow` | Pindahkan jendela ke dalam pengelompokan searah panah, termasuk yang ada di monitor di sisi tersebut |
| `Super + Ctrl + Left/Right` | Berpindah antar jendela di dalam grup tiling |

## Kontrol sistem

| Pintasan Keyboard | Fungsi |
| --- | --- |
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
| `Super + Ctrl + C` | Menu tangkapan (tangkapan layar, perekaman, pemilih warna) |
| `Super + Ctrl + O` | Menu alih |
| `Super + Ctrl + H` | Menu perangkat keras |
| `Super + Ctrl + E` | Pemilih emoji |
| `Super + Ctrl + .` | Transkode media |
| `Super + Shift + Ctrl + A` | Mulai agent bawaanmu |
| `Power` key | Menu sistem |
| `Super + Shift + Copilot` key | Menu Omarchy |

## Penyesuaian

| Pintasan Keyboard | Fungsi |
| --- | --- |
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
| `Display` key | Berpindah melalui tata letak workspace |
| `Alt + Play` | Trek berikutnya |
| `Alt + Shift + Play` | Trek sebelumnya |

## Meluncurkan aplikasi

| Pintasan Keyboard | Fungsi |
| --- | --- |
| `Super + Return` | Terminal |
| `Super + Alt + Return` | Terminal Tmux |
| `Super + Ctrl + Return` | Herdr (pengelola agent) |
| `Super + Shift + Return` or `Super + Shift + B` | Browser |
| `Super + Shift + Alt + B` | Browser (privat/incognito) |
| `Super + Shift + F` | Pengelola file |
| `Super + Shift + Alt + F` | Pengelola file di cwd terminal |
| `Super + Shift + M` | Musik (Spotify) |
| `Super + Shift + Alt + M` | Musik (cliamp) |
| `Super + Shift + /` | Pengelola kata sandi (1password) |
| `Super + Shift + Q` or `Calculator` key | Kalkulator (Omacalc) |
| `Super + Shift + D` | Docker (lazydocker, setelah terpasang) |
| `Super + Shift + T` | Aktivitas (btop) |
| `Super + Shift + N` | Editor (Plain, atau bawaan pilihanmu) |
| `Super + Shift + C` | Kalender ([HEY](https://hey.com/)) |
| `Super + Shift + E` | Email ([HEY](https://hey.com/)) |
| `Super + Shift + Alt + E` | Email baru ([HEY](https://hey.com/)) |
| `Super + Shift + A` | AI (ChatGPT) |
| `Super + Shift + Alt + A` | AI (Grok) |
| `Super + Shift + G` | Messenger (Signal) |
| `Super + Shift + P` | Google Photos |
| `Super + Shift + S` | Google Maps |
| `Super + Shift + Alt + G` | Messenger (WhatsApp) |
| `Super + Shift + Ctrl + G` | Messenger (Google) |
| `Super + Shift + O` | Obsidian |
| `Super + Shift + W` | Menulis (Omawrite) |
| `Super + Shift + X` | X |
| `Super + Shift + Alt + X` | X (postingan baru) |
| `Super + Shift + Y` | YouTube |

Ubah atau tambah pintasan keyboard di _Setup > Keyboard > Keybindings_.

Di edisi China, pintasan keyboard untuk layanan yang tidak berfungsi di China daratan menuju ke pengganti lokalnya: `Super + Shift + A` membuka DeepSeek, `Super + Shift + Alt + A` Qwen, `Super + Shift + Y` Bilibili, `Super + Shift + S` Amap, dan `Super + Shift + X` Weibo. Pintasan keyboard Spotify, Signal, HEY, WhatsApp, Google Messages, dan Google Photos dibiarkan tidak terikat di sana.

## Clipboard universal

| Pintasan Keyboard | Fungsi |
| --- | --- |
| `Super + A` | Pilih semua di aplikasi yang mendukung `Ctrl + A` |
| `Super + C` | Salin |
| `Super + X` | Potong (tidak di terminal) |
| `Super + V` | Tempel |
| `Super + Ctrl + V` | Pengelola clipboard |

Ini bekerja di mana saja, termasuk terminal. Lihat [clipboard](11-unified-clipboard-history.md).

## Tangkapan

| Pintasan Keyboard | Fungsi |
| --- | --- |
| `Print Screen` | Tangkapan layar |
| `Super + Ctrl + Alt + C` | Tangkapan layar (tangkapan yang sama, untuk keyboard tanpa tombol Print Screen) |
| `Super + Ctrl + C` | Menu tangkapan |
| `Alt + Print Screen` | Perekaman layar |
| `Super + Shift + Ctrl + Alt + C` | Perekaman layar tanpa audio, melewati menu (tekan lagi untuk berhenti) |
| `Super + Print Screen` | Pemilih warna |
| `Super + Ctrl + Print Screen` | Ekstraksi teks ke clipboard |
| `Super + Alt + [` | Buat overlay webcam lebih kecil saat merekam |
| `Super + Alt + ]` | Buat overlay webcam lebih besar saat merekam |
| `Alt + Shift + L` | Salin URL saat ini dari webapp atau browser |
| `Alt + Shift + D` | Unduh video di halaman saat ini ke `~/Videos` |
| `Alt + Space` | Mulai/hentikan dikte (memerlukan _Setup > Defaults > Dictation_) |
| `Right Alt` | Tahan untuk mendikte (memerlukan _Setup > Defaults > Dictation_) |

Dengan perekaman layar, pintasan keyboard pertama-tama menanyakan audio mana yang kamu inginkan, lalu mulai merekam. Tekan lagi untuk berhenti. Lihat [tangkapan layar dan perekaman](14-screenshots-recording.md) untuk detailnya.

Semua opsi tangkapan juga dapat diakses di _Trigger > Capture_ dalam menu Omarchy (`Super + Space`).

## Notifikasi

| Pintasan Keyboard | Fungsi |
| --- | --- |
| `Super + ,` | Bertindak pada notifikasi terbaru: buka notifikasi tersebut atau tekan satu-satunya tombolnya, pilih dari pilihannya, atau tutup notifikasi tersebut ketika tidak ada pilihan |
| `Super + Shift + ,` | Tutup semua notifikasi |
| `Super + Ctrl + ,` | Kendalikan notifikasi dengan keyboard |
| `Super + Alt + ,` | Tutup notifikasi terbaru |
| `Super + Shift + Alt + ,` | Buka riwayat notifikasi |
| `Super + Ctrl + Alt + ,` | Alihkan pembungkaman notifikasi |

## Gaya

| Pintasan Keyboard | Fungsi |
| --- | --- |
| `Super + Ctrl + T` | Pilih tema baru (juga `Super + Ctrl + Shift + Space`) |
| `Super + Ctrl + W` | Pilih latar belakang tema (juga `Super + Ctrl + Space`) |
| `Super + Backspace` | Alihkan transparansi pada jendela |
| `Super + Ctrl + Backspace` | Alihkan aspek persegi jendela tunggal |

Tambahkan gambar latar belakangmu sendiri dengan _Install > Style > Background_ dalam menu Omarchy.

Semua opsi gaya juga dapat diakses di _Appearance_ dalam menu Omarchy (`Super + Space`).

## Pengalih

| Pintasan Keyboard | Fungsi |
| --- | --- |
| `Super + Ctrl + I` | Alihkan penguncian saat idle |
| `Super + Ctrl + Delete` | Alihkan tampilan laptop nyala/mati |
| `Super + Ctrl + Alt + Delete` | Alihkan pencerminan tampilan laptop |
| `Super + Shift + Space` | Alihkan bar atas |
| `Shift + Play` | Beralih ke sumber media berikutnya |
| `Super + Shift + Backspace` | Alihkan celah jendela |
| `Super + Ctrl + Alt + F` | Alihkan desktop layar penuh (bar atas + celah jendela) |

## Pengingat

| Pintasan Keyboard | Fungsi |
| --- | --- |
| `Super + Ctrl + R` | Atur pengingat |
| `Super + Ctrl + Alt + R` | Lihat semua pengingat |
| `Super + Ctrl + Shift + R` | Hapus semua pengingat |

## Pemberitahuan

| Pintasan Keyboard | Fungsi |
| --- | --- |
| `Super + Ctrl + Alt + T` | Tampilkan waktu sebagai notifikasi |
| `Super + Ctrl + Alt + B` | Tampilkan baterai sebagai notifikasi |
| `Super + Ctrl + Alt + W` | Alihkan cuaca sebagai notifikasi |

## Tmux

Sebagian besar pintasan keyboard Tmux dimulai dengan tombol prefix: tekan tombol tersebut, lepaskan, lalu tekan tombol berikutnya. Prefix-nya adalah `Ctrl + Space` (`Ctrl + B` juga berfungsi). Kamu dapat mengubah pintasan keyboard ini di `~/.config/tmux/tmux.conf`. Lihat [terminal](25-terminal.md#tmux) untuk mengetahui apa itu Tmux.

### Pane

| Pintasan Keyboard | Fungsi |
| --- | --- |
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

| Pintasan Keyboard | Fungsi |
| --- | --- |
| `Prefix + c` | Jendela baru |
| `Prefix + k` | Matikan jendela |
| `Prefix + r` | Ganti nama jendela |
| `Alt + 1-9` | Pergi ke jendela tertentu |
| `Alt + Arrow Left/Right` | Berpindah antar jendela |
| `Alt + Shift + Arrow Left/Right` | Pindahkan jendela ke kiri/kanan |

### Sesi

| Pintasan Keyboard | Fungsi |
| --- | --- |
| `Prefix + C` | Sesi baru |
| `Prefix + K` | Matikan sesi |
| `Prefix + R` | Ganti nama sesi |
| `Prefix + N` | Sesi berikutnya |
| `Prefix + P` | Sesi sebelumnya |
| `Alt + Arrow Up/Down` | Berpindah antar sesi |
| `Prefix + s` | Daftar sesi |
| `Prefix + d` | Lepaskan dari sesi |

### Mode salin (gaya vi)

| Pintasan Keyboard | Fungsi |
| --- | --- |
| `Prefix + [` | Masuk mode salin |
| `v` | Mulai seleksi (dalam mode salin) |
| `y` | Salin seleksi (dalam mode salin) |

### Umum

| Pintasan Keyboard | Fungsi |
| --- | --- |
| `Prefix + q` | Muat ulang konfigurasi |
| `Prefix + ?` | Tampilkan pintasan keyboard Tmux |
| `Prefix + :` | Prompt perintah |

### Fungsi tata letak Tmux

Fungsi-fungsi ini harus dijalankan di dalam sesi Tmux. Lihat [Fungsi tata letak Tmux](25-terminal.md#tmux-layout-functions) untuk mengetahui tampilan masing-masing fungsi.

| Perintah | Fungsi |
| --- | --- |
| `tdl <ai> [<second_ai>]` | Buat tata letak dev dengan editor, AI, dan terminal |
| `tdlm <ai> [<second_ai>]` | Buat tata letak dev per subdirektori |
| `tds` | Buat persegi dev dengan editor, pengamat diff, terminal, dan opencode |
| `tsl <count> <command>` | Buat tata letak swarm multi-pane |

## Terminal Ghostty

Ghostty adalah salah satu [terminal](25-terminal.md) yang dapat kamu pasang menggunakan _Install > Terminal_ dalam menu Omarchy.

| Pintasan Keyboard | Fungsi |
| --- | --- |
| `Ctrl + Shift + E` | Belahan baru di bawah |
| `Ctrl + Shift + O` | Belahan baru di samping |
| `Ctrl + Alt + Arrows` | Berpindah antar belahan |
| `Super + Ctrl + Shift + Arrows` | Ubah ukuran belahan sebanyak 10 baris |
| `Super + Ctrl + Shift + Alt + Arrows` | Ubah ukuran belahan sebanyak 100 baris |
| `Ctrl + Shift + T` | Tab baru |
| `Ctrl + Shift + Arrows` | Berpindah antar tab |
| `Alt + Numbers` | Pergi ke tab tertentu |
| `Shift + Pg Up/Down` | Gulir riwayat |
| `Ctrl + Left mouse` | Buka tautan di browser |

## Pengelola File

| Pintasan Keyboard | Fungsi |
| --- | --- |
| `Ctrl + L` | Pergi ke path |
| `Space` | Pratinjau file (panah untuk menavigasi) |
| `Alt + Up` | Naik ke folder induk |

## Neovim (w/ lazyvim)

### Navigasi

| Pintasan Keyboard | Fungsi |
| --- | --- |
| `Space` | Tampilkan opsi perintah |
| `Space Space` | Buka file melalui pencarian fuzzy |
| `Space E` | Alihkan sidebar |
| `Space G G` | Tampilkan kontrol git |
| `Space S G` | Cari isi file |
| `Ctrl + W W` | Loncat antara sidebar dan editor |
| `Ctrl + Left/right arrow` | Ubah ukuran sidebar |
| `Shift + H` | Pergi ke tab file kiri |
| `Shift + L` | Pergi ke tab file kanan |
| `Space B D` | Tutup tab file |

### Saat di sidebar

| Pintasan Keyboard | Fungsi |
| --- | --- |
| `A` | Tambah file baru di direktori induk |
| `Shift + A` | Tambah subdirektori baru di direktori induk |
| `D` | Hapus file/direktori yang disorot |
| `M` | Pindahkan file/direktori yang disorot |
| `R` | Ganti nama file/direktori yang disorot |
| `?` | Tampilkan bantuan untuk semua perintah |

[Lihat semua pintasan keyboard Neovim yang dikonfigurasi oleh LazyVim](https://www.lazyvim.org/keymaps).

## Emoji Cepat

Kamu dapat menggunakan `Super + Ctrl + E` untuk menampilkan pemilih emoji lengkap yang mengetikkan pilihanmu langsung ke aplikasi yang sedang kamu gunakan, atau kamu dapat menggunakan opsi akses cepat ini. Tekan `Shift + CapsLock`, lepaskan, lalu ketik dua tombol berikutnya.

| Pintasan Keyboard | EM | Petunjuk |
| --- | --- | --- |
| `Shift + CapsLock M S` | 😄 | senyum |
| `Shift + CapsLock M C` | 😂 | menangis |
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
| `Shift + CapsLock M G` |👋 | salam |
| `Shift + CapsLock M A` |💪 | lengan |
| `Shift + CapsLock M B` |🤯 | meledak |

## Penyelesaian Cepat

| Pintasan Keyboard | Penyelesaian |
| --- | --- |
| `Shift + CapsLock Space Space` | — (mdash) |
| `Shift + CapsLock Space N` | Namamu (seperti dimasukkan saat penyiapan) |
| `Shift + CapsLock Space E` | Emailmu (seperti dimasukkan saat penyiapan) |

Kamu dapat menambahkan lebih banyak milikmu sendiri dengan mengedit `~/.XCompose`, lalu menjalankan `omarchy restart xcompose` di terminal agar perubahannya diterapkan.
