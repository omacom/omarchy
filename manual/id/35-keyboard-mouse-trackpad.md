# Keyboard, Mouse, Trackpad

Tata letak keyboard dan bahasa input dipilih dari menu Omarchy (`Super + Space`), di bawah _Setup > Keyboard_. Segala hal yang lebih rinci, seperti kecepatan pengulangan tombol, sensitivitas pointer, pengguliran alami, dan gestur trackpad, diatur di bawah _Setup > Input_, yang membuka pengaturan input Anda di editor Anda. Apa pun yang Anda atur di sana akan menggantikan default Omarchy.

## Tata letak keyboard

Pilih tata letak yang Anda pakai untuk mengetik, misalnya Inggris dan Prancis, di bawah _Setup > Keyboard > Layouts_. Pilihannya sama dengan yang ditawarkan installer. Jika ada lebih dari satu, tekan `Super + I` untuk berpindah di antaranya secara berurutan dan `Super + Shift + I` untuk kembali, atau gunakan indikator keyboard yang muncul di sisi kanan bilah atas.

## Menyetel keyboard, mouse, dan trackpad

Hyprland memungkinkan Anda mengonfigurasi semua input Anda dengan sangat rinci. Anda bisa mengubah pengulangan keyboard menjadi sangat cepat atau membuat trackpad menggunakan pengguliran alami. Berikut contoh apa yang perlu dimasukkan di bawah _Setup > Input_:

```lua
hl.config({
  input = {
    -- Use multiple keyboard layouts and switch between them with Left Alt + Right Alt
    kb_layout = "us,dk",
    kb_options = "omarchy:shift_caps_compose,grp:alts_toggle",

    -- Change speed of keyboard repeat
    repeat_rate = 40,
    repeat_delay = 600,

    -- Increase sensitivity for mouse/trackpad (default: 0)
    sensitivity = 0.35,

    touchpad = {
      -- Use natural (inverse) scrolling
      natural_scroll = true,

      -- Use two-finger clicks for right-click instead of lower-right corner
      clickfinger_behavior = true,

      -- Control the speed of your scrolling
      scroll_factor = 0.3,
    },
  },
})

-- Scroll faster in the terminal
o.window("(Alacritty|kitty|foot)", { scroll_touchpad = 1.5 })
```

Anda bisa [melihat semua opsi input](https://wiki.hypr.land/Configuring/Basics/Variables/#input) di wiki Hyprland.

### Tombol compose

CapsLock berfungsi sebagai Caps Lock biasa, dan `Shift + CapsLock` adalah tombol compose, tombol yang memulai [emoji cepat](10-hotkeys.md#quick-emojis) dan [pelengkapan lain](10-hotkeys.md#quick-completions). Jika Anda lebih suka tombol compose berada di tempat lain, ganti `omarchy:shift_caps_compose` dalam `kb_options`. Sebagai contoh, ini memindahkan tombol compose ke Right Alt:

```lua
hl.config({
  input = {
    kb_options = "compose:ralt",
  },
})
```

### Menggunakan Alt sebagai Super

Pada beberapa keyboard, menggunakan tombol Windows atau Cmd sebagai Super tidaklah praktis. Anda bisa menukarnya dengan Alt menggunakan perubahan ini:

```lua
hl.config({
  input = {
    kb_options = "omarchy:shift_caps_compose,altwin:swap_alt_win",
  },
})
```

### Tombol fungsi

Baris teratas keyboard laptop mengirim tombol media (volume, kecerahan, dan sebagainya) secara default, dan menahan `Fn` akan menghasilkan F1-F12. `Fn + Esc` menguncinya ke arah sebaliknya sampai Anda menekannya lagi.

Sebagian besar keyboard mengingat kunci itu sendiri. Laptop ASUS dan keyboard bergaya Apple menyerahkannya kepada Linux, yang memulainya pada tombol media setiap kali boot. Agar mereka mulai pada F1-F12 sebagai gantinya, jalankan `omarchy device keyboard toprow fnkeys` (dan `omarchy device keyboard toprow mediakeys` untuk kembali). Pada beberapa laptop, perubahan ini berlaku setelah reboot. Mac dengan Apple Silicon mempertahankan pengaturannya sendiri.

## Gestur trackpad

Geser pada trackpad untuk bergerak di sekitar desktop:

| Gestur | Tindakan |
| --- | --- |
| Tiga jari ke kiri / kanan | Workspace sebelumnya / berikutnya, termasuk yang kosong |
| Tiga jari ke atas | Aktif/nonaktifkan konsol AI |
| Tiga jari ke bawah | Buka menu Omarchy |
| Empat jari ke kiri / kanan | Pindahkan jendela aktif ke workspace sebelumnya / berikutnya |
| Empat jari ke bawah | Aktif/nonaktifkan layar penuh |

Untuk mengubah salah satunya, batalkan pengaturannya di bawah _Setup > Input_ sebelum menambahkan [gestur touchpad](https://wiki.hypr.land/Configuring/Advanced-and-Cool/Gestures/) Anda sendiri, karena Hyprland tidak akan menerima dua gestur pada jumlah jari dan arah yang sama:

```lua
hl.gesture({ fingers = 3, direction = "up", action = "unset" })
hl.gesture({ fingers = 3, direction = "up", action = "fullscreen" })
```

Untuk mematikan semua gestur Omarchy, atur `omarchy_default_gestures = false` di dekat bagian atas `~/.config/hypr/hyprland.lua`, sebelum default Omarchy dimuat.

Pada laptop Dell XPS dengan touchpad haptik, Anda juga bisa mengatur kekuatan klik ke low, mid, atau high di bawah _Trigger > Hardware > Touchpad Haptics_.

## Mengetik dalam bahasa Tionghoa, Jepang, dan Korea

Bahasa-bahasa ini diketik melalui metode input: Anda mengetikkan bunyi atau goresan pada keyboard biasa, dan metode input mengubahnya menjadi karakter. Omarchy menyiapkan satu untuk Anda dan memberikan tombol pintas peralihan yang sama untuk setiap bahasa.

### Menyiapkannya

Saat instalasi, pilih Jepang, Korea, Tionghoa (Sederhana, Pinyin), Taiwan (Zhuyin), atau Hong Kong (Cangjie) ketika installer menanyakan keyboard Anda. Omarchy mengonfigurasi keyboard dan metode input yang cocok secara otomatis, termasuk selama penyiapan boot pertama secara offline.

| Pilihan installer | Metode input |
| --- | --- |
| Jepang | Mozc |
| Jepang (keyboard US) | Mozc dengan tata letak keyboard US |
| Korea | Hangul dua set standar |
| Tionghoa (Sederhana, Pinyin) | Pinyin |
| Taiwan (Zhuyin) | Chewing, dalam susunan Zhuyin standarnya |
| Hong Kong (Cangjie) | Cangjie, dengan bentuk karakter Hong Kong |

Setelah instalasi, tambahkan atau hapus metode input di bawah _Setup > Keyboard > Input Methods_. Seperti _Layouts_, pemilih ini terbuka di dalam menu Omarchy dengan pilihan Anda saat ini tercentang. Klik atau tekan `Enter` untuk mengaktifkan/menonaktifkan pilihan, dan setiap perubahan langsung berlaku. Membatalkan pilihan metode input akan menghapusnya dari siklus tanpa menghapus instalasinya, dan tata letak keyboard tetap tersedia.

Memilih bahasa input tidak mengubah bahasa desktop. Sebaliknya, memilih Jepang, Korea, atau Tionghoa di bawah _Setup > Region > Language_ akan menambahkan metode inputnya ketika Anda belum memilikinya.

### Beralih saat Anda mengetik

Pengetikan dimulai dalam mode Latin.

| Tombol | Fungsinya |
| --- | --- |
| `Super + I` | Berpindah ke metode input atau tata letak keyboard berikutnya |
| `Super + Shift + I` | Berpindah kembali, jadi dengan tiga yang terkonfigurasi Anda bisa bergerak di antara dua yang bersebelahan |
| Ketuk `Shift` saja | Keluar dari metode input seperti Pinyin ke huruf Latin, dan kembali lagi pada ketukan berikutnya, seperti cara kerja Sogou, Microsoft Pinyin, dan macOS. `Shift` ditambah huruf tetap mengetik huruf kapital. |
| 全角/半角 (keyboard Jepang) | Mengaktifkan/menonaktifkan input Jepang |
| 変換 / 無変換 (keyboard Jepang) | Mengaktifkan / menonaktifkan input Jepang |
| 한/영 (Korea) | Mengaktifkan dan menonaktifkan Hangul |
| 한자 (Korea) | Mengonversi ke Hanja |

Dengan Korea, 한/영 dan 한자 berfungsi baik keyboard Anda memiliki tombol khusus maupun mengirim Right Alt dan Right Ctrl untuk tombol tersebut, seperti yang dilakukan banyak laptop. Jadi Right Alt dan Right Ctrl bukan modifier biasa di sana, dan dikte beralih dengan `Alt + Space` sebagai gantinya.

Indikator keyboard muncul di sisi kanan bilah atas setelah Anda memiliki lebih dari satu tata letak keyboard atau metode input. Klik indikator tersebut untuk beralih bahasa input; Jepang menampilkan あ untuk hiragana. Jika Anda juga memiliki beberapa tata letak keyboard, klik kanan indikator untuk berpindah di antaranya secara berurutan.

Untuk memilih di antara pilihan karakter Jepang, beralihlah ke Jepang, ketik kata seperti `nihongo`, lalu tekan `Space` dua kali. Tekan `Enter` untuk menerima pilihan Anda.

### Perlu diketahui

- Tombol Hangul, Zhuyin, dan Cangjie tetap berada pada posisi standarnya bahkan ketika Anda mengetik huruf Latin dengan Dvorak, Colemak, atau AZERTY. Jika tombol Anda tidak demikian, karena Anda menambahkan Hangul atau Chewing pada versi Omarchy yang lebih lama, batalkan pilihan lalu pilih kembali di bawah _Setup > Keyboard > Input Methods_ untuk memindahkan tombolnya ke sana. Omarchy tidak mengubah engine yang sudah Anda pakai untuk mengetik.
- `Ctrl + Space` tetap tersedia untuk Tmux dan Herdr, dan `Shift + CapsLock` tetap menjadi tombol compose.
- `Super + I` berfungsi bersama tombol peralihan Fcitx apa pun yang sudah Anda gunakan, dan tombol peralihan kustom Anda tetap dipertahankan. Anda bisa mengganti hotkey tersebut di bawah _Setup > Keyboard > Keybindings_.
- Quick, Boshiamy, dan Array disertakan dalam paket yang sama dengan Cangjie dan muncul di pemilih _Input Methods_.
- Metode input dan tombol compose keduanya berjalan pada layanan [Fcitx5](https://fcitx-im.org/) yang sudah berjalan di setiap sesi. Untuk tata letak atau tombol engine alternatif, instal alat pengaturannya dengan `omarchy pkg add fcitx5-configtool` dan jalankan dari terminal.

### Dari terminal

`omarchy setup keyboard` dan `omarchy setup input` membuka pemilih yang sama seperti menu. Untuk menambahkan satu bahasa secara langsung, gunakan `omarchy setup input mozc`, `hangul`, `pinyin`, `chewing`, atau `cangjie5`.
