# Membuat Tema Anda Sendiri

Sesebuah tema ialah satu folder dalam `~/.config/omarchy/themes`. Terasnya ialah satu fail warna, `colors.toml`, yang Omarchy tukarkan menjadi konfigurasi yang sepadan untuk setiap aplikasi yang ditemakannya. Selagi tema anda berada di dalam folder itu, ia disertakan dalam menu pemilihan tema.

Terdapat tiga cara untuk membuat satu:

- **Dengan ejen.** Pilih _Vibe Studios > Theme_ dalam panel ejen, buka Theme Studio dari pelancar aplikasi, atau jalankan `omarchy studio theme`, dan terangkan rupa, suasana, atau tempat. Theme Studio melukis tema sebagai desktop semasa ejen anda mengerjakannya. Klik desktop untuk melihat menu dan panel, dan klik lagi untuk melihat hanya kertas dinding, tukar mana-mana warna atau kertas dinding sendiri, dan tekan _Apply theme_ apabila anda menyukainya. Tandakan _A full theme_ untuk mendapatkan satu tema dengan segala-galanya yang boleh dimiliki oleh sesebuah tema: terang dan gelap, sudut tetingkap, jurang dan sempadan, animasi, terminal lut sinar, menu, kursor, dan logo. _In this theme_ menunjukkan apa yang ada pada sesebuah tema dan menambah apa yang kurang, jadi tema yang ringkas boleh berkembang kemudian.
- **Secara manual.** Salin salah satu tema sedia ada sebagai asas (lihat dalam `/usr/share/omarchy/themes`), kemudian ubah suai sepuas hati anda.
- **Dengan Aether.** Aplikasi Aether yang disertakan membolehkan anda mencipta tema baharu menggunakan GUI yang menarik untuk bermain dengan warna dan mencari latar belakang. Mulakannya dari grid aplikasi pada `Super + Alt + Space`.

### Apa yang ditemakan oleh colors.toml

Fail utama yang perlu anda ubah suai ialah `colors.toml`. Ia mentakrifkan set warna yang digunakan untuk menjana konfigurasi bagi:

- Seluruh cangkerang Omarchy (bar atas, menu, pemberitahuan, OSD, dan skrin kunci) dan Hyprland
- Terminal (Foot/Alacritty/Ghostty/Kitty) dan btop
- Chrome dan pelayar Chromium lain
- Neovim, Helix, VSCode, dan Obsidian
- Aplikasi Qt, ikon aplikasi, kaedah input, dan pemilih perkongsian skrin
- Lampu latar papan kekunci
- Beberapa alat AI (Claude, Pi, Hermes, T3 Code, Herdr)

### Mod terang

Jika anda membuat tema mod terang, tetapkan `mode = "light"` di bahagian atas `colors.toml` anda. Kemudian ia akan dipasangkan secara automatik dengan mod terang untuk semua aplikasi. (Meletakkan fail kosong bernama `light.mode` di akar tema anda juga berkesan.)

### Skrin but dan log masuk

Skrin yang meminta kata laluan pemacu semasa but, dan skrin log masuk, melukis logo Omarchy dalam warna `accent` tema anda pada `background`-nya, dengan medan kata laluan dalam `foreground`-nya dan `red` untuk kata laluan yang salah. Tiada apa-apa tambahan yang perlu disertakan untuknya, tetapi sesebuah tema boleh: `splash/unlock.png` menggantikan tempat logo, dan `splash/shutdown.png` ikon skrin penutupan. Lukisnya sebagai seni piksel sehingga 320 kali 200 piksel dan 16 warna. Yang lebih besar akan dikecilkan kepada saiz itu. `unlock.png` atau `preview-unlock.png` di sebelah `colors.toml` tidak digunakan. Pada Mac Apple Silicon, skrin kata laluan pemacu mengekalkan rupa lalai Omarchy walau apa pun temanya.

### Bunyi permulaan

Sesebuah tema boleh menyambut anda dengan bunyi apabila anda log masuk. Tambah `startup.mp3`, `startup.ogg` atau `startup.wav` selama kira-kira dua saat ke akar tema anda; apa-apa yang melebihi dua setengah saat akan dipotong. Bunyi permulaan dimatikan sehingga anda menghidupkannya di bawah _Appearance > Sounds > Startup_, yang juga memainkan bunyi tema semasa supaya anda dapat mendengarnya. Untuk mendengarnya semula, jalankan `omarchy theme startup sound play`.

### Ikon, kursor, penyelamat skrin dan fon

Sesebuah tema boleh melangkaui warna dan membawa sendiri bagi setiap satu daripadanya. Ia dipaparkan semasa tema anda aktif, dan apa yang orang telah pilih sendiri akan kembali dengan tema seterusnya:

- `icons/` menyimpan ikon aplikasi, disusun seperti [satu set ikon](39-themes.md).
- `cursors/` menyimpan kursor tetikus, disusun seperti satu set kursor.
- `screensaver/` menyimpan `screensaver.mp4` yang berulang, atau shader `screensaver.frag` untuk dilukis oleh kad grafik.
- `fonts/` menyimpan fon untuk bar, menu dan pemberitahuan. `family`, nama fon, dan `file`, failnya dalam folder, memilih satu: di bawah `[font]` dalam `shell.toml` untuk tema dengan `colors.toml`, atau di bawah `[shell.font]` untuk tema dengan `theme.toml`, yang menyimpan keseluruhan tema dan menggantikan tempat `colors.toml`. Terminal mengekalkan fon yang orang pilih, melainkan `theme.toml` mempunyai `font` di bawah `[terminal]`.

### Menemakan aplikasi yang tidak diliputi oleh Omarchy

Jika anda menggunakan aplikasi yang tiada dalam senarai di atas, anda boleh mengajar Omarchy untuk menemakannya sendiri dengan templat. Letakkan fail dalam `~/.config/omarchy/themed/` yang dinamakan sempena konfigurasi yang dijananya ditambah sambungan `.tpl`, dan tulis konfigurasi dengan `{{ background }}`, `{{ foreground }}`, `{{ accent }}`, `{{ red }}`, `{{ color0 }}` hingga `{{ color15 }}`, dan selebihnya palet sebagai pemegang tempat. Setiap kali anda menukar tema, fail itu dijana semula dengan warna tema tersebut.

Terdapat `alacritty.toml.tpl.sample` yang diulas sepenuhnya dalam folder itu untuk disalin daripadanya. Ia menyenaraikan setiap pemboleh ubah yang boleh anda gunakan, ditambah pengubah suai `_strip` dan `_rgb` untuk aplikasi yang mahukan warnanya tanpa `#` atau sebagai RGB perpuluhan. Templat anda diutamakan berbanding templat Omarchy sendiri, jadi anda juga boleh menggunakannya untuk membatalkan cara aplikasi terbina dalam ditemakan.

### Mengedarkan tema anda

Untuk berkongsi tema anda, letakkannya pada pelayan git awam, seperti GitHub. Kemudian orang boleh memasangnya menggunakan _Appearance > Theme > Install_ dalam menu Omarchy (`Super + Space`) dengan URL itu.

Namakan repo `omarchy-[themename]-theme`, dan tema itu dipaparkan dengan betul sebagai hanya `[themename]` dalam menu pemilihan tema selepas pemasangan. `[themename]` itu menjadi nama direktori tema, jadi terdapat peraturan untuknya:

- Ia mesti bermula dengan huruf, digit, atau garis bawah.
- Selebihnya boleh mengandungi huruf, digit, `.`, `_`, `+`, dan `-`.
- Huruf besar ditukarkan kepada huruf kecil untuk anda.
- Apa-apa yang lain, seperti ruang, tanda petik, atau aksara bukan bahasa Inggeris, ditolak pada masa pemasangan.

Jadi `omarchy-tokyo-night-theme`, `omarchy-flexoki_light-theme`, dan `omarchy-c++-theme` semuanya dipasang dengan baik.

Anda boleh meminta tema anda ditambah ke [halaman tema tambahan](https://omarchy.org/themes/) dengan menghantar pull request ke [repo omarchy-site](https://github.com/omacom-io/omarchy-site).

### Apa yang boleh terkandung dalam tema yang dipasang

Memasang tema seseorang sepatutnya mengubah rupa desktop anda, bukan apa yang dijalankannya. Jadi Omarchy melayan kedua-dua jenis tema itu secara berbeza:

- **Tema yang anda tulis sendiri** dalam `~/.config/omarchy/themes` boleh mengandungi apa sahaja yang anda suka. Ia mesin anda dan fail anda, dan Omarchy menggunakan semuanya.
- **Tema yang dipasang dari repo orang lain** dengan `omarchy theme install` mengekalkan semua yang bersifat warna, dan kehilangan segelintir fail yang akan menjalankan kod pada mesin anda.

Apa yang digugurkan daripada tema yang dipasang, dan sebabnya:

| Fail | Mengapa ia digugurkan |
| --- | --- |
| Mana-mana fail `.lua` | `hyprland.lua` sesebuah tema ialah Lua yang kompositor anda jalankan semasa log masuk |
| Konfigurasi terminal (`alacritty.toml`, `foot.ini`, `ghostty.conf`, `kitty.conf`) | Konfigurasi terminal menamakan program yang terminal anda mulakan |
| `vscode.json` | Ia menamakan sambungan VSCode untuk dipasang |

Melainkan tema itu mempunyai `theme.toml`, semua yang lain masih berfungsi tepat seperti yang ditulis oleh pengarang tema: `btop.theme`, `chromium.theme`, `helix.toml`, `shell.toml`, latar belakang, pratonton, dan mana-mana ikon, kursor, penyelamat skrin dan fon semuanya dikekalkan. Hanya apa yang digugurkan dijana semula daripada `colors.toml` pada mesin anda. Jadi jika anda mengedarkan tema, jangan bina tema itu di sekeliling fail tersebut. Sebaliknya letakkan rupa yang sama dalam `theme.toml`, dan ia berfungsi untuk semua orang yang memasangnya.

Omarchy membezakan kedua-dua jenis itu dengan sama ada tema itu mempunyai repo git sendiri di dalamnya, iaitu apa yang `omarchy theme install` tinggalkan apabila ia mengklon.

## Satu fail untuk keseluruhan tema

`theme.toml` boleh menyimpan segala-galanya: warna, sejauh mana terminal lut sinar, susun atur tetingkap, jurang, sudut, bayang, animasi, bar tajuk dan bingkai gambar, bar, menu dan panel, kursor tetikus, dan logo dalam About. Kemudian hanya gambar yang berada di sebelahnya, dan fail yang lebih lama diabaikan. Ia juga boleh menyimpan versi terang dan gelap tema itu:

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

Bertukar antara mereka dengan `omarchy theme mode light` dan `omarchy theme mode dark`. [Setiap tetapan disenaraikan di sini](https://github.com/omacom/omarchy/blob/quattro/docs/theming.md#themetoml).
