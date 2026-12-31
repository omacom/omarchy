# Membuat Tema Anda Sendiri

Tema ialah folder dalam `~/.config/omarchy/themes`. Jantungnya ialah satu fail warna, `colors.toml`, yang Omarchy tukarkan menjadi konfigurasi sepadan untuk setiap aplikasi yang ditemakannya. Selagi tema anda berada di dalam folder itu, ia termasuk dalam menu pemilihan tema.

Ada tiga cara untuk membuat satu:

- **Dengan ejen.** Pilih _Vibe Studios > Theme_ dalam panel ejen, buka Theme Studio daripada pelancar aplikasi, atau jalankan `omarchy studio theme`, dan terangkan rupa, suasana, atau tempat. Theme Studio melukis tema itu sebagai desktop semasa ejen anda mengerjakannya. Klik desktop untuk melihat menu dan panel, dan klik lagi untuk melihat kertas dinding sahaja, tukar mana-mana warna atau kertas dinding sendiri, dan tekan _Apply theme_ apabila anda menyukainya. Tandakan _A full theme_ untuk mendapatkan tema dengan semua yang boleh dimiliki oleh tema: terang dan gelap, sudut tetingkap, jurang dan sempadan, animasi, terminal lut sinar, menu, kursor, dan logo. _In this theme_ menunjukkan apa yang tema ada dan menambah apa yang kurang, supaya tema ringkas boleh berkembang kemudian.
- **Dengan tangan.** Salin salah satu tema sedia ada sebagai asas (lihat dalam `/usr/share/omarchy/themes`), kemudian ubah suai mengikut citarasa anda.
- **Dengan Aether.** Aplikasi Aether yang disertakan membolehkan anda mencipta tema baharu menggunakan GUI yang cantik untuk bermain dengan warna dan mencari latar belakang. Mulakannya daripada grid aplikasi pada `Super + Alt + Space`.

### Perkara yang ditema oleh `colors.toml`

Fail utama yang anda perlu ubah suai ialah `colors.toml`. Ia mentakrifkan set warna yang digunakan untuk menjana konfigurasi bagi:

- Keseluruhan shell Omarchy (bar atas, menu, pemberitahuan, OSD, dan skrin kunci) dan Hyprland
- Terminal (Foot/Alacritty/Ghostty/Kitty) dan btop
- Chrome dan pelayar Chromium lain
- Neovim, Helix, VSCode, dan Obsidian
- Aplikasi Qt, ikon aplikasi, kaedah input, dan pemilih perkongsian skrin
- Lampu latar papan kekunci
- Beberapa alat AI (Claude, Pi, Hermes, T3 Code, Herdr)

### Mod terang

Jika anda membuat tema mod terang, tetapkan `mode = "light"` di bahagian atas `colors.toml` anda. Kemudian ia akan dipasangkan secara automatik dengan mod terang untuk semua aplikasi. (Meletakkan fail kosong bernama `light.mode` di akar tema anda juga berkesan.)

### Skrin but dan log masuk

Skrin yang meminta kata laluan pemacu semasa but, dan skrin log masuk, melukis logo Omarchy dalam warna `accent` tema anda pada `background`-nya, dengan medan kata laluan dalam `foreground`-nya dan `red` untuk kata laluan yang salah. Tiada apa-apa tambahan perlu disertakan untuknya, tetapi tema boleh: `splash/unlock.png` mengambil tempat logo, dan `splash/shutdown.png` ikon skrin penutupan. Imej kecil sehingga 320 kali 200 piksel dianggap sebagai seni piksel dan dibesarkan dalam langkah bulat; imej yang lebih besar dipaparkan dengan lancar pada resolusi penuh (sehingga 1920 kali 1200 untuk buka kunci dan 960 kali 540 untuk penutupan). Untuk membuat satu bergerak, tambah bingkai seterusnya di sebelahnya sebagai `unlock-2.png`, `unlock-3.png` dan seterusnya (atau `shutdown-2.png`), sehingga 16 dengan saiz yang sama: gambar buka kunci dimainkan semasa pemacu dibuka kunci, dan gambar penutupan sehingga mesin dimatikan. `unlock.png` atau `preview-unlock.png` di sebelah `colors.toml` tidak digunakan. Pada Mac Apple Silicon, skrin kata laluan pemacu mengekalkan rupa lalai Omarchy walau apa pun temanya.

### Bunyi permulaan

Tema boleh menyambut anda dengan bunyi apabila anda log masuk. Tambah `startup.mp3`, `startup.ogg` atau `startup.wav` selama kira-kira dua saat ke akar tema anda; apa-apa melepasi dua setengah saat akan dipotong. Bunyi permulaan dimatikan sehingga anda menghidupkannya di bawah _Appearance > Sounds > Startup_, yang juga memainkan bunyi tema semasa supaya anda boleh mendengarnya. Untuk mendengarnya lagi, jalankan `omarchy theme startup sound play`.

### Ikon, kursor, penyelamat skrin dan fon

Tema boleh melangkaui warna dan membawa setiap satunya sendiri. Ia ditunjukkan semasa tema anda aktif, dan apa yang orang telah pilih sendiri akan kembali dengan tema seterusnya:

- `icons/` menyimpan ikon aplikasi, disusun seperti [set ikon](39-themes.md). Untuk menggunakan set yang Omarchy sudah ada, namakannya dalam `theme.toml` sebaliknya: `name = "Cutout"` di bawah `[icons]`. Dengan kedua-duanya, ikon anda menimpa set itu.
- `cursors/` menyimpan kursor tetikus, disusun seperti set kursor.
- `screensaver/` menyimpan `screensaver.mp4` yang berulang, atau shader `screensaver.frag` untuk dilukis oleh kad grafik.
- `fonts/` menyimpan fon untuk bar, menu dan pemberitahuan. `family`, nama fon, dan `file`, failnya dalam folder, memilih satu: di bawah `[font]` dalam `shell.toml` untuk tema dengan `colors.toml`, atau di bawah `[shell.font]` untuk tema dengan `theme.toml`, yang menyimpan keseluruhan tema dan mengambil tempat `colors.toml`. Terminal mengekalkan fon yang orang pilih, melainkan `theme.toml` mempunyai `font` di bawah `[terminal]`.

### Mentema aplikasi yang Omarchy tidak liputi

Jika anda menggunakan aplikasi yang tiada dalam senarai di atas, anda boleh mengajar Omarchy untuk mentemakannya sendiri dengan templat. Letakkan fail dalam `~/.config/omarchy/themed/` dinamakan sempena konfigurasi yang dijana ditambah sambungan `.tpl`, dan tulis konfigurasi dengan `{{ background }}`, `{{ foreground }}`, `{{ accent }}`, `{{ red }}`, `{{ color0 }}` hingga `{{ color15 }}`, dan selebihnya palet sebagai pemegang tempat. Setiap kali anda bertukar tema, fail itu dijana semula dengan warna tema itu.

Ada `alacritty.toml.tpl.sample` yang diulas sepenuhnya dalam folder itu untuk disalin daripadanya. Ia menyenaraikan setiap pemboleh ubah yang boleh anda gunakan, serta pengubah suai `_strip` dan `_rgb` untuk aplikasi yang mahu warnanya tanpa `#` atau sebagai RGB perpuluhan. Templat anda diutamakan berbanding Omarchy sendiri, jadi anda juga boleh menggunakan ini untuk mengatasi cara aplikasi terbina dalam ditemakan.

### Mengedarkan tema anda

Untuk berkongsi tema anda, letakkannya pada pelayan git awam, seperti GitHub. Kemudian orang boleh memasangnya menggunakan _Appearance > Theme > Install_ dalam menu Omarchy (`Super + Space`) dengan URL itu.

Namakan repo `omarchy-[themename]-theme`, dan tema ditunjukkan dengan betul sebagai hanya `[themename]` dalam menu pemilihan tema selepas pemasangan. `[themename]` itu menjadi nama direktori tema, jadi ada peraturan untuknya:

- Ia mesti bermula dengan huruf, digit, atau garis bawah.
- Selebihnya boleh mengandungi huruf, digit, `.`, `_`, `+`, dan `-`.
- Huruf besar akan ditukar kepada huruf kecil untuk anda.
- Apa-apa selain itu, seperti ruang, tanda petik, atau aksara bukan bahasa Inggeris, ditolak semasa pemasangan.

Jadi `omarchy-tokyo-night-theme`, `omarchy-flexoki_light-theme`, dan `omarchy-c++-theme` semuanya dipasang dengan baik.

Anda boleh meminta tema anda ditambah ke [halaman tema tambahan](https://omarchy.org/themes/) dengan menghantar pull request kepada [repo omarchy-site](https://github.com/omacom-io/omarchy-site).

### Apa yang tema terpasang boleh kandungi

Memasang tema seseorang sepatutnya mengubah rupa desktop anda, tidak sekali-kali apa yang dijalankannya. Jadi Omarchy melayan dua jenis tema secara berbeza:

- **Tema yang anda tulis sendiri** dalam `~/.config/omarchy/themes` boleh mengandungi apa sahaja yang anda suka. Ia mesin anda dan fail anda, dan Omarchy menggunakan semuanya.
- **Tema yang dipasang daripada repo orang lain** dengan `omarchy theme install` mengekalkan semua yang berwarna, dan kehilangan segelintir fail yang akan menjalankan kod pada mesin anda.

Apa yang digugurkan daripada tema terpasang, dan sebabnya:

| Fail | Sebab ia digugurkan |
| --- | --- |
| Mana-mana fail `.lua` | `hyprland.lua` tema ialah Lua yang compositor anda jalankan semasa log masuk |
| Konfigurasi terminal (`alacritty.toml`, `foot.ini`, `ghostty.conf`, `kitty.conf`) | Konfigurasi terminal menamakan program yang terminal anda mulakan |
| `vscode.json` | Ia menamakan sambungan VSCode untuk dipasang |

Melainkan tema mempunyai `theme.toml`, semua yang lain masih berfungsi tepat seperti yang ditulis oleh pengarang tema: `btop.theme`, `chromium.theme`, `helix.toml`, `shell.toml`, latar belakang, pratonton, dan mana-mana ikon, kursor, penyelamat skrin dan fon semuanya disimpan. Hanya yang digugurkan dijana semula daripada `colors.toml` pada mesin anda. Jadi jika anda mengedarkan tema, jangan bina tema di sekitar fail tersebut. Letakkan rupa yang sama dalam `theme.toml` sebaliknya, dan ia berfungsi untuk semua orang yang memasangnya.

Omarchy membezakan dua jenis itu berdasarkan sama ada tema mempunyai repo git sendiri di dalamnya, iaitu apa yang `omarchy theme install` tinggalkan apabila ia mengklon.

## Satu fail untuk keseluruhan tema

`theme.toml` boleh menyimpan semuanya: warna, sejauh mana terminal lut sinar, susun atur tetingkap, jurang, sudut, bayang, animasi, bar tajuk dan bingkai gambar, bar, menu dan panel, kursor tetikus, dan logo dalam About. Ia juga boleh menyusun bar, dock dan ikon pada desktop, dan milik anda kembali apabila anda bertukar kepada tema lain. Kemudian hanya gambar duduk di sebelahnya, dan fail lama diabaikan. Ia juga boleh menyimpan versi terang dan versi gelap tema:

```toml
[theme]
mode = "dark"

[hyprland]
rounding = 12

[terminal]
opacity = 0.92

[dark.colors]
background = "#1a1b26"
foreground = "#a9b1d6"
accent = "#7aa2f7"
# and the rest of the palette

[light.colors]
background = "#e1e2e7"
foreground = "#3760bf"
accent = "#2e7de9"
# and the rest of the palette
```

Tukar antara keduanya dengan `omarchy theme mode light` dan `omarchy theme mode dark`. [Setiap tetapan disenaraikan di sini](https://github.com/omacom/omarchy/blob/quattro/docs/theming.md#themetoml).
