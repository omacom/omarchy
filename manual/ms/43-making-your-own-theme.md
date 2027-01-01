# Membuat Tema Anda Sendiri

Tema ialah sebuah folder dalam `~/.config/omarchy/themes`. Terasnya ialah satu fail warna, `colors.toml`, yang Omarchy tukarkan kepada konfigurasi yang sepadan untuk setiap aplikasi yang ditemakannya. Selagi tema anda berada di dalam folder itu, tema tersebut akan disertakan dalam menu pemilihan tema.

Ada tiga cara untuk membuatnya:

- **Dengan ejen.** Pilih _Vibe Studios > Theme_ dalam panel ejen, buka Theme Studio daripada pelancar aplikasi, atau jalankan `omarchy studio theme`, dan terangkan rupa, suasana, atau tempat yang anda mahu. Theme Studio melukis tema itu sebagai desktop semasa ejen anda mengerjakannya. Tukarkannya antara tetingkap, menu dan panel, dan hanya kertas dinding, tukar sendiri mana-mana warna atau kertas dinding, dan tekan _Gunakan tema_ apabila anda menyukainya. Pilih _Tema penuh_ untuk mendapatkan tema dengan semua yang boleh dikandung oleh sebuah tema: terang dan gelap, bucu tetingkap, jurang dan sempadan, animasi, terminal lut sinar, menu, kursor, dan logo. _Tambah pada tema ini_ menambah apa yang kurang pada sebuah tema, jadi tema yang ringkas boleh berkembang kemudian.
- **Dengan tangan.** Salin salah satu tema sedia ada sebagai asas (lihat dalam `/usr/share/omarchy/themes`), kemudian ubah suai mengikut selera anda.
- **Dengan Aether.** Aplikasi Aether yang disertakan membolehkan anda mencipta tema baharu menggunakan GUI yang menarik untuk bermain dengan warna dan mencari latar belakang. Mulakannya daripada grid aplikasi dengan `Super + Alt + Space`.

### Apa yang ditemakan oleh colors.toml

Fail utama yang perlu anda ubah suai ialah `colors.toml`. Ia mentakrifkan set warna yang digunakan untuk menjana konfigurasi bagi:

- Seluruh cangkerang Omarchy (bar atas, menu, pemberitahuan, OSD, dan skrin kunci) dan Hyprland
- Terminal (Foot/Alacritty/Ghostty/Kitty) dan btop
- Chrome dan pelayar Chromium yang lain
- Neovim, Helix, VSCode, dan Obsidian
- Aplikasi Qt, ikon aplikasi, kaedah input, dan pemilih perkongsian skrin
- Lampu latar papan kekunci
- Beberapa alat AI (Claude, Pi, Hermes, T3 Code, Herdr)

### Mod terang

Jika anda membuat tema mod terang, tetapkan `mode = "light"` di bahagian atas `colors.toml` anda. Kemudian ia akan dipadankan secara automatik dengan mod terang untuk semua aplikasi. (Meletakkan fail kosong bernama `light.mode` di akar tema anda juga berkesan.)

### Skrin but dan log masuk

Skrin yang meminta kata laluan pemacu semasa but, dan skrin log masuk, melukis logo Omarchy dalam warna `accent` tema anda pada `background`-nya, dengan medan kata laluan dalam `foreground`-nya dan `red` untuk kata laluan yang salah. Tiada apa-apa tambahan yang perlu disertakan untuknya, tetapi sebuah tema boleh berbuat demikian: `splash/unlock.png` menggantikan logo itu, dan `splash/shutdown.png` menggantikan ikon skrin penutupan. Imej kecil sehingga 320 kali 200 piksel dianggap sebagai seni piksel dan dibesarkan dalam langkah bulat; imej yang lebih besar dipaparkan dengan lancar pada resolusi penuh (sehingga 1920 kali 1200 untuk nyahkunci dan 960 kali 540 untuk penutupan). Untuk membuat salah satunya bergerak, tambah bingkai seterusnya di sisinya sebagai `unlock-2.png`, `unlock-3.png` dan seterusnya (atau `shutdown-2.png`), sehingga 16 bingkai yang sama saiz: gambar nyahkunci dimainkan semasa pemacu dinyahkunci, dan gambar penutupan dimainkan sehingga mesin dimatikan. `unlock.png` atau `preview-unlock.png` di sisi `colors.toml` tidak digunakan. Pada Mac Apple Silicon, skrin kata laluan pemacu mengekalkan rupa lalai Omarchy tidak kira apa tema yang digunakan.

### Bunyi permulaan

Sebuah tema boleh menyambut anda dengan bunyi apabila anda log masuk. Tambah `startup.mp3`, `startup.ogg` atau `startup.wav` selama kira-kira dua saat di akar tema anda; apa-apa yang melebihi dua setengah saat akan dipotong. Bunyi permulaan dimatikan sehingga anda menghidupkannya di bawah _Penampilan > Bunyi > Permulaan_, yang juga memainkan bunyi tema semasa supaya anda dapat mendengarnya. Untuk mendengarnya semula, jalankan `omarchy theme startup sound play`.

### Ikon, kursor, penyelamat skrin dan fon

Sebuah tema boleh melangkaui warna dan membawa ikon, kursor, penyelamat skrin dan fonnya sendiri. Semuanya ditunjukkan semasa tema anda aktif, dan apa yang orang telah pilih sendiri akan kembali dengan tema yang seterusnya:

- `icons/` mengandungi ikon aplikasi, disusun seperti [satu set ikon](39-themes.md). Untuk menggunakan set yang sudah dimiliki Omarchy, namakannya dalam `theme.toml` sebaliknya: `name = "Cutout"` di bawah `[icons]`. Jika kedua-duanya ada, ikon anda akan diletakkan di atas set itu.
- `cursors/` mengandungi kursor tetikus, disusun seperti satu set kursor.
- `screensaver/` mengandungi `screensaver.mp4` yang berulang, atau shader `screensaver.frag` untuk dilukis oleh kad grafik.
- `fonts/` mengandungi fon untuk bar, menu dan pemberitahuan. `family`, iaitu nama fon, dan `file`, iaitu failnya dalam folder, memilih satu fon: di bawah `[font]` dalam `shell.toml` bagi tema dengan `colors.toml`, atau di bawah `[shell.font]` bagi tema dengan `theme.toml`, yang mengandungi keseluruhan tema dan menggantikan `colors.toml`. Terminal mengekalkan fon yang orang pilih, melainkan `theme.toml` mempunyai `font` di bawah `[terminal]`.

### Menemakan aplikasi yang tidak diliputi oleh Omarchy

Jika anda menggunakan aplikasi yang tidak terdapat dalam senarai di atas, anda boleh mengajar Omarchy untuk menemakannya sendiri dengan templat. Letakkan fail dalam `~/.config/omarchy/themed/` yang dinamakan sempena konfigurasi yang dijananya ditambah sambungan `.tpl`, dan tulis konfigurasi itu dengan `{{ background }}`, `{{ foreground }}`, `{{ accent }}`, `{{ red }}`, `{{ color0 }}` hingga `{{ color15 }}`, dan selebihnya daripada palet sebagai pemegang tempat. Setiap kali anda menukar tema, fail itu akan dijana semula dengan warna tema tersebut.

Terdapat `alacritty.toml.tpl.sample` yang diulas sepenuhnya dalam folder itu untuk disalin. Ia menyenaraikan setiap pemboleh ubah yang boleh anda gunakan, serta pengubah suai `_strip` dan `_rgb` untuk aplikasi yang mahu warnanya tanpa `#` atau sebagai RGB perpuluhan. Templat anda diutamakan berbanding templat Omarchy sendiri, jadi anda juga boleh menggunakan cara ini untuk mengatasi cara aplikasi terbina dalam ditemakan.

### Mengedarkan tema anda

Untuk berkongsi tema anda, letakkannya pada pelayan git awam, seperti GitHub. Kemudian orang boleh memasangnya menggunakan _Penampilan > Tema > Pasang_ dalam menu Omarchy (`Super + Space`) dengan URL itu.

Namakan repo itu `omarchy-[themename]-theme`, dan tema tersebut akan ditunjukkan dengan betul sebagai hanya `[themename]` dalam menu pemilihan tema selepas pemasangan. `[themename]` itu menjadi nama direktori tema, jadi ada peraturan untuknya:

- Ia mesti bermula dengan huruf, digit, atau garis bawah.
- Selebihnya boleh mengandungi huruf, digit, `.`, `_`, `+`, dan `-`.
- Huruf besar akan ditukar kepada huruf kecil untuk anda.
- Apa-apa yang lain, seperti ruang, tanda petik, atau aksara bukan Bahasa Inggeris, akan ditolak semasa pemasangan.

Jadi `omarchy-tokyo-night-theme`, `omarchy-flexoki_light-theme`, dan `omarchy-c++-theme` semuanya boleh dipasang dengan baik.

Anda boleh menambah tema anda pada [halaman tema tambahan](https://omarchy.org/themes/) dengan menghantar pull request kepada [repo omarchy-site](https://github.com/omacom-io/omarchy-site).

### Apa yang boleh terkandung dalam tema yang dipasang

Memasang tema seseorang sepatutnya mengubah rupa desktop anda, bukan apa yang dijalankannya. Jadi Omarchy melayan kedua-dua jenis tema itu secara berbeza:

- **Tema yang anda tulis sendiri** dalam `~/.config/omarchy/themes` boleh mengandungi apa sahaja yang anda suka. Ia mesin anda dan fail anda, dan Omarchy menggunakan kesemuanya.
- **Tema yang dipasang daripada repo orang lain** dengan `omarchy theme install` mengekalkan semua yang berkaitan warna, dan kehilangan segelintir fail yang akan menjalankan kod pada mesin anda.

Apa yang digugurkan daripada tema yang dipasang, dan sebabnya:

| Fail | Sebab ia digugurkan |
| --- | --- |
| Mana-mana fail `.lua` | `hyprland.lua` sebuah tema ialah Lua yang dijalankan oleh kompositor anda semasa log masuk |
| Konfigurasi terminal (`alacritty.toml`, `foot.ini`, `ghostty.conf`, `kitty.conf`) | Konfigurasi terminal menamakan program yang dimulakan oleh terminal anda |
| `vscode.json` | Ia menamakan sambungan VSCode untuk dipasang |

Melainkan tema itu mempunyai `theme.toml`, semua yang lain masih berfungsi tepat seperti yang ditulis oleh pengarang tema: `btop.theme`, `chromium.theme`, `helix.toml`, `shell.toml`, latar belakang, pratonton, dan mana-mana ikon, kursor, penyelamat skrin dan fon semuanya disimpan. Hanya apa yang digugurkan akan dijana semula daripada `colors.toml` pada mesin anda. Jadi jika anda mengedarkan tema, jangan bina tema itu di sekitar fail-fail tersebut. Letakkan rupa yang sama dalam `theme.toml` sebaliknya, dan ia akan berfungsi untuk semua orang yang memasangnya.

Omarchy membezakan kedua-dua jenis itu berdasarkan sama ada tema tersebut mempunyai repo gitnya sendiri di dalamnya, iaitu apa yang ditinggalkan oleh `omarchy theme install` apabila ia mengklon.

## Satu fail untuk keseluruhan tema

`theme.toml` boleh mengandungi semuanya: warna, tahap lut sinar terminal, susun atur tetingkap, jurang, bucu, bayang, animasi, bar tajuk dan bingkai gambar, bar, menu dan panel, kursor tetikus, dan logo dalam Perihal. Ia juga boleh menyusun bar, dock dan ikon pada desktop, dan susunan anda akan kembali apabila anda bertukar kepada tema lain. Kemudian hanya gambar yang berada di sisinya, dan fail yang lebih lama akan diabaikan. Ia juga boleh mengandungi versi terang dan versi gelap tema itu:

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

Bertukar antara keduanya dengan `omarchy theme mode light` dan `omarchy theme mode dark`. [Setiap tetapan disenaraikan di sini](https://github.com/omacom/omarchy/blob/quattro/docs/theming.md#themetoml).
