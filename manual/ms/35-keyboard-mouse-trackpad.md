# Papan Kekunci, Tetikus, Pad Sentuh

Susun atur papan kekunci dan bahasa input dipilih daripada menu Omarchy (`Super + Space`), di bawah _Setup > Keyboard_. Semua tetapan yang lebih terperinci, seperti kelajuan ulangan kekunci, kepekaan penunjuk, tatalan semula jadi, dan gerak isyarat pad sentuh, ditetapkan di bawah _Setup > Input_, yang membuka tetapan input anda dalam editor anda. Apa-apa sahaja yang anda tetapkan di sana menggantikan tetapan lalai Omarchy.

## Susun atur papan kekunci

Pilih susun atur yang anda gunakan untuk menaip, seperti English dan French, di bawah _Setup > Keyboard > Keyboard Inputs_. Pilihannya sama seperti yang ditawarkan oleh pemasang. Jika anda mempunyai lebih daripada satu, tekan `Super + I` untuk beralih melaluinya dan `Super + Shift + I` untuk beralih ke belakang, atau gunakan penunjuk papan kekunci yang muncul di sebelah kanan bar atas.

## Menala papan kekunci, tetikus, dan pad sentuh

Hyprland membolehkan anda mengkonfigurasi semua input anda dengan sangat terperinci. Anda boleh menukar ulangan papan kekunci menjadi sepantas supersonik atau membuat pad sentuh menggunakan tatalan semula jadi. Berikut ialah contoh perkara yang perlu diletakkan di bawah _Setup > Input_:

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

Anda boleh [melihat semua pilihan input](https://wiki.hypr.land/Configuring/Basics/Variables/#input) di wiki Hyprland.

### Kekunci compose

CapsLock berfungsi sebagai Caps Lock biasa, dan `Shift + CapsLock` ialah kekunci compose, iaitu kekunci yang memulakan [emoji pantas](10-hotkeys.md#quick-emojis) dan [pelengkapan pantas yang lain](10-hotkeys.md#quick-completions). Jika anda lebih suka kekunci compose berada di tempat lain, gantikan `omarchy:shift_caps_compose` dalam `kb_options`. Sebagai contoh, ini memindahkan kekunci compose ke Right Alt:

```lua
hl.config({
  input = {
    kb_options = "compose:ralt",
  },
})
```

### Menggunakan Alt sebagai Super

Pada sesetengah papan kekunci, kekunci Windows atau Cmd tidak mudah digunakan sebagai Super. Anda boleh menukarkannya dengan Alt menggunakan perubahan ini:

```lua
hl.config({
  input = {
    kb_options = "omarchy:shift_caps_compose,altwin:swap_alt_win",
  },
})
```

### Kekunci fungsi

Baris atas papan kekunci komputer riba menghantar kekunci media (kelantangan, kecerahan dan sebagainya) secara lalai, dan menahan `Fn` memberikan F1-F12. `Fn + Esc` menguncinya sebaliknya sehingga anda menekannya semula.

Kebanyakan papan kekunci mengingati kunci itu sendiri. Komputer riba ASUS dan papan kekunci gaya Apple menyerahkannya kepada Linux, yang memulakannya pada kekunci media pada setiap but. Untuk memulakannya pada F1-F12 sebaliknya, jalankan `omarchy device keyboard toprow fnkeys` (dan `omarchy device keyboard toprow mediakeys` untuk kembali semula). Pada sesetengah komputer riba, ia berkuat kuasa selepas but semula. Mac Apple Silicon mengekalkan tetapannya sendiri.

## Gerak isyarat pad sentuh

Leret pada pad sentuh untuk bergerak di sekitar desktop:

| Gerak isyarat | Tindakan |
| --- | --- |
| Tiga jari ke kiri / kanan | Ruang kerja sebelumnya / berikutnya, termasuk yang kosong |
| Tiga jari ke atas | Togol konsol AI |
| Tiga jari ke bawah | Buka menu Omarchy |
| Empat jari ke kiri / kanan | Alihkan tetingkap aktif ke ruang kerja sebelumnya / berikutnya |
| Empat jari ke bawah | Togol skrin penuh |

Untuk menukar satu gerak isyarat, nyahsetkannya di bawah _Setup > Input_ sebelum menambah [gerak isyarat pad sentuh](https://wiki.hypr.land/Configuring/Advanced-and-Cool/Gestures/) anda sendiri, kerana Hyprland tidak akan menerima dua gerak isyarat pada jari dan arah yang sama:

```lua
hl.gesture({ fingers = 3, direction = "up", action = "unset" })
hl.gesture({ fingers = 3, direction = "up", action = "fullscreen" })
```

Untuk mematikan semua gerak isyarat Omarchy, tetapkan `omarchy_default_gestures = false` berhampiran bahagian atas `~/.config/hypr/hyprland.lua`, sebelum tetapan lalai Omarchy dimuatkan.

Pada komputer riba Dell XPS dengan pad sentuh haptik, anda juga boleh menetapkan kekuatan klik kepada rendah, sederhana, atau tinggi di bawah _Trigger > Hardware > Touchpad Haptics_.

## Menaip dalam bahasa Cina, Jepun, dan Korea

Bahasa-bahasa ini ditaip melalui kaedah input: anda menaip bunyi atau lejang pada papan kekunci biasa, dan kaedah input menukarkannya menjadi aksara. Omarchy menyediakan satu untuk anda dan memberikan setiap bahasa kekunci pintas penukaran yang sama.

### Menyediakannya

Semasa pemasangan, pilih Japanese, Korean, Chinese (Simplified, Pinyin), Taiwan (Zhuyin), atau Hong Kong (Cangjie) apabila pemasang bertanya tentang papan kekunci anda. Omarchy mengkonfigurasi papan kekunci dan kaedah input yang sepadan secara automatik, termasuk semasa persediaan but pertama di luar talian.

| Pilihan pemasang | Kaedah input |
| --- | --- |
| Japanese | Mozc |
| Japanese (US keyboard) | Mozc dengan susun atur papan kekunci US |
| Korean | Hangul dua set standard |
| Chinese (Simplified, Pinyin) | Pinyin |
| Taiwan (Zhuyin) | Chewing, dalam susunan Zhuyin standardnya |
| Hong Kong (Cangjie) | Cangjie, dengan bentuk aksara Hong Kong |

Selepas pemasangan, tambah atau buang kaedah input di bawah _Setup > Keyboard > Input Methods_. Seperti _Keyboard Inputs_, pemilih ini dibuka di dalam menu Omarchy dengan pilihan semasa anda ditanda. Klik atau tekan `Enter` untuk menogol pilihan, dan setiap perubahan berkuat kuasa serta-merta. Menyahtanda kaedah input mengeluarkannya daripada kitaran tanpa menyahpasangnya, dan susun atur papan kekunci kekal tersedia.

Memilih bahasa input tidak menukar bahasa desktop. Sebaliknya, memilih Japanese, Korean, atau Chinese di bawah _Setup > Region > Language_ menambah kaedah inputnya apabila anda belum mempunyainya.

### Bertukar semasa anda menaip

Menaip bermula dalam mod Latin.

| Kekunci | Fungsinya |
| --- | --- |
| `Super + I` | Beralih ke kaedah input atau susun atur papan kekunci berikutnya |
| `Super + Shift + I` | Beralih ke belakang, jadi dengan tiga yang dikonfigurasi anda boleh bergerak antara dua yang bersebelahan |
| Ketik `Shift` bersendirian | Keluar daripada kaedah input seperti Pinyin kepada huruf Latin, dan kembali semula pada ketikan berikutnya, seperti cara Sogou, Microsoft Pinyin, dan macOS berfungsi. `Shift` bersama huruf masih menaip huruf besar. |
| 全角/半角 (papan kekunci Jepun) | Menogol input Jepun |
| 変換 / 無変換 (papan kekunci Jepun) | Menghidupkan / mematikan input Jepun |
| 한/영 (Korean) | Menghidupkan dan mematikan Hangul |
| 한자 (Korean) | Menukar kepada Hanja |

Dengan Korean, 한/영 dan 한자 berfungsi sama ada papan kekunci anda mempunyai kekunci khusus atau menghantar Right Alt dan Right Ctrl untuknya, seperti yang dilakukan oleh banyak komputer riba. Jadi Right Alt dan Right Ctrl bukan pengubah suai biasa di sana, dan imlak ditogol dengan `Alt + Space` sebaliknya.

Penunjuk papan kekunci muncul di sebelah kanan bar atas sebaik sahaja anda mempunyai lebih daripada satu susun atur papan kekunci atau kaedah input. Klik padanya untuk menukar bahasa input; Japanese memaparkan あ untuk hiragana. Jika anda juga mempunyai berbilang susun atur papan kekunci, klik kanan penunjuk untuk mengitar susun atur tersebut.

Untuk memilih antara pilihan aksara Jepun, beralih kepada Japanese, taip perkataan seperti `nihongo`, kemudian tekan `Space` dua kali. Tekan `Enter` untuk menerima pilihan anda.

### Maklumat berguna

- Kekunci Hangul, Zhuyin, dan Cangjie kekal pada kedudukan standardnya walaupun anda menaip huruf Latin dengan Dvorak, Colemak, atau AZERTY. Jika kekunci anda tidak begitu, kerana anda menambah Hangul atau Chewing pada versi Omarchy yang lebih lama, nyahtanda dan pilih semula di bawah _Setup > Keyboard > Input Methods_ untuk memindahkan kekuncinya ke sana. Omarchy membiarkan enjin yang sudah anda gunakan untuk menaip begitu sahaja.
- `Ctrl + Space` kekal tersedia untuk Tmux dan Herdr, dan `Shift + CapsLock` kekal sebagai kekunci compose.
- `Super + I` berfungsi bersama mana-mana kekunci penukaran Fcitx yang sudah anda gunakan, dan kekunci penukaran tersuai anda dikekalkan. Anda boleh mengatasi kekunci pintas ini di bawah _Setup > Keyboard > Keybindings_.
- Quick, Boshiamy, dan Array disertakan dalam pakej yang sama seperti Cangjie dan muncul dalam pemilih _Input Methods_.
- Kaedah input dan kekunci compose kedua-duanya berjalan pada perkhidmatan [Fcitx5](https://fcitx-im.org/) yang sudah berjalan dalam setiap sesi. Untuk susun atur atau kekunci enjin alternatif, pasang alat tetapannya dengan `omarchy pkg add fcitx5-configtool` dan lancarkannya daripada terminal.

### Daripada terminal

`omarchy setup keyboard` dan `omarchy setup input` membuka pemilih yang sama seperti menu. Untuk menambah satu bahasa secara terus, gunakan `omarchy setup input mozc`, `hangul`, `pinyin`, `chewing`, atau `cangjie5`.
