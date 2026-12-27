# Membuat Tema Anda Sendiri

Tema ialah folder dalam `~/.config/omarchy/themes`. Jantungnya ialah satu fail warna, `colors.toml`, yang ditukarkan oleh Omarchy menjadi konfigurasi yang sepadan untuk setiap aplikasi yang ditemakannya. Selagi tema anda berada di dalam folder itu, ia disertakan dalam menu pemilihan tema.

Terdapat tiga cara untuk membuatnya:

- **Dengan ejen.** Pilih _Vibe Studios > Theme_ dalam panel ejen, buka Theme Studio daripada pelancar aplikasi, atau jalankan `omarchy studio theme`, dan huraikan rupa, suasana, atau tempat. Theme Studio melukis tema itu sebagai desktop semasa ejen anda mengerjakannya. Klik desktop untuk melihat menu dan panel, dan klik sekali lagi untuk melihat hanya kertas dinding, tukar sendiri mana-mana warna atau kertas dinding, dan tekan _Apply theme_ apabila anda menyukainya. Tandakan _A full theme_ untuk mendapatkan tema dengan segala yang boleh dimiliki oleh sesebuah tema: cerah dan gelap, sudut tetingkap, jarak dan sempadan, animasi, terminal lut sinar, menu, kursor, dan logo. _In this theme_ menunjukkan apa yang dimiliki oleh sesebuah tema dan menambah apa yang tiada padanya, supaya tema yang ringkas boleh berkembang kemudian.
- **Secara manual.** Salin salah satu tema sedia ada sebagai asas (lihat dalam `/usr/share/omarchy/themes`), kemudian ubah suai mengikut citarasa anda.
- **Dengan Aether.** Aplikasi Aether yang disertakan membolehkan anda mencipta tema baharu menggunakan GUI yang menarik untuk bermain dengan warna dan mencari latar belakang. Lancarkannya daripada grid aplikasi dengan `Super + Alt + Space`.

### Apa yang ditemakan oleh colors.toml

Fail utama yang perlu anda ubah suai ialah `colors.toml`. Ia mentakrifkan set warna yang digunakan untuk menjana konfigurasi bagi:

- Keseluruhan shell Omarchy (bar atas, menu, pemberitahuan, OSD, dan skrin kunci) dan Hyprland
- Terminal (Foot/Alacritty/Ghostty/Kitty) dan btop
- Chrome dan pelayar Chromium yang lain
- Neovim, Helix, VSCode, dan Obsidian
- Aplikasi Qt, ikon aplikasi, kaedah input, dan pemilih perkongsian skrin
- Lampu latar papan kekunci
- Beberapa alat AI (Claude, Pi, Hermes, T3 Code, Herdr)

### Mod cerah

Jika anda membuat tema mod cerah, tetapkan `mode = "light"` di bahagian atas `colors.toml` anda. Kemudian tema itu akan dipadankan secara automatik dengan mod cerah untuk semua aplikasi. (Meletakkan fail kosong bernama `light.mode` dalam akar tema anda juga berkesan.)

### Skrin but dan log masuk

Skrin yang meminta kata laluan pemacu semasa but, dan skrin log masuk, melukis logo Omarchy dalam warna `accent` tema anda pada `background`-nya, dengan medan kata laluan dalam `foreground`-nya dan `red` untuk kata laluan yang salah. Tiada apa-apa tambahan yang perlu disertakan untuknya, tetapi sesebuah tema boleh menyediakannya: `splash/unlock.png` menggantikan tempat logo, dan `splash/shutdown.png` menggantikan ikon skrin penutupan. Lukisnya sebagai seni piksel sehingga 320 kali 200 piksel dan 16 warna. Yang lebih besar akan dikecilkan kepada saiz itu. `unlock.png` atau `preview-unlock.png` di sebelah `colors.toml` tidak digunakan. Pada Mac Apple Silicon, skrin kata laluan pemacu mengekalkan rupa lalai Omarchy walau apa pun temanya.

### Bunyi permulaan

Tema boleh menyambut anda dengan bunyi apabila anda log masuk. Tambahkan `startup.mp3`, `startup.ogg` atau `startup.wav` selama kira-kira dua saat ke akar tema anda; apa-apa yang melebihi dua setengah saat akan dipotong. Bunyi permulaan dimatikan sehingga anda menghidupkannya di bawah _Appearance > Sounds > Startup_, yang turut memainkan bunyi tema semasa supaya anda boleh mendengarnya. Untuk mendengarnya semula, jalankan `omarchy theme startup sound play`.

### Ikon, kursor, penyelamat skrin dan fon

Tema boleh melangkaui warna dan membawa setiap satunya dalam versinya sendiri. Ia ditunjukkan semasa tema anda aktif, dan apa yang telah dipilih sendiri oleh pengguna akan kembali dengan tema seterusnya:

- `icons/` menyimpan ikon aplikasi, disusun seperti [set ikon](39-themes.md).
- `cursors/` menyimpan kursor tetikus, disusun seperti set kursor.
- `screensaver/` menyimpan `screensaver.mp4` yang berulang, atau shader `screensaver.frag` untuk dilukis oleh kad grafik.
- `fonts/` menyimpan fon untuk bar, menu dan pemberitahuan. `family`, nama fon, dan `file`, failnya dalam folder, memilih satu: di bawah `[font]` dalam `shell.toml` untuk tema dengan `colors.toml`, atau di bawah `[shell.font]` untuk tema dengan `theme.toml`, yang menyimpan keseluruhan tema dan menggantikan `colors.toml`. Terminal mengekalkan fon yang dipilih oleh pengguna.

### Menemakan aplikasi yang tidak diliputi oleh Omarchy

Jika anda menggunakan aplikasi yang tidak terdapat dalam senarai di atas, anda boleh mengajar Omarchy untuk menemakannya sendiri dengan templat. Letakkan fail dalam `~/.config/omarchy/themed/` yang dinamakan sempena konfigurasi yang dijananya ditambah sambungan `.tpl`, dan tulis konfigurasi itu dengan `{{ background }}`, `{{ foreground }}`, `{{ accent }}`, `{{ red }}`, `{{ color0 }}` hingga `{{ color15 }}`, dan selebihnya palet sebagai pemegang tempat. Setiap kali anda menukar tema, fail itu akan dijana semula dengan warna tema tersebut.

Terdapat `alacritty.toml.tpl.sample` yang diulas sepenuhnya dalam folder itu untuk disalin. Ia menyenaraikan setiap pemboleh ubah yang boleh anda gunakan, serta pengubah suai `_strip` dan `_rgb` untuk aplikasi yang mahukan warnanya tanpa `#` atau sebagai RGB perpuluhan. Templat anda diutamakan berbanding templat Omarchy sendiri, jadi anda juga boleh menggunakannya untuk mengatasi cara aplikasi terbina dalam ditemakan.

### Mengedarkan tema anda

Untuk berkongsi tema anda, letakkannya pada pelayan git awam, seperti GitHub. Kemudian orang boleh memasangnya menggunakan _Appearance > Theme > Install_ dalam menu Omarchy (`Super + Space`) dengan URL tersebut.

Namakan repo `omarchy-[themename]-theme`, dan tema akan ditunjukkan dengan betul sebagai hanya `[themename]` dalam menu pemilihan tema selepas pemasangan. `[themename]` itu menjadi nama direktori tema, jadi terdapat peraturan untuknya:

- Ia mesti bermula dengan huruf, digit, atau garis bawah.
- Selebihnya boleh mengandungi huruf, digit, `.`, `_`, `+`, dan `-`.
- Huruf besar akan ditukar kepada huruf kecil untuk anda.
- Apa-apa selain itu, seperti ruang, tanda petik, atau aksara bukan bahasa Inggeris, akan ditolak semasa pemasangan.

Jadi `omarchy-tokyo-night-theme`, `omarchy-flexoki_light-theme`, dan `omarchy-c++-theme` semuanya boleh dipasang dengan baik.

Anda boleh menambahkan tema anda ke [halaman tema tambahan](https://omarchy.org/themes/) dengan menghantar pull request ke [repo omarchy-site](https://github.com/omacom-io/omarchy-site).

### Apa yang boleh terkandung dalam tema yang dipasang

Memasang tema seseorang sepatutnya mengubah rupa desktop anda, bukannya apa yang dijalankannya. Jadi Omarchy melayan kedua-dua jenis tema itu secara berbeza:

- **Tema yang anda tulis sendiri** dalam `~/.config/omarchy/themes` boleh mengandungi apa sahaja yang anda suka. Ini mesin anda dan fail anda, dan Omarchy menggunakan kesemuanya.
- **Tema yang dipasang daripada repo orang lain** dengan `omarchy theme install` mengekalkan segala-galanya yang berkaitan dengan warna, dan kehilangan segelintir fail yang akan menjalankan kod pada mesin anda.

Apa yang digugurkan daripada tema yang dipasang, dan sebabnya:

| Fail | Sebab ia digugurkan |
| --- | --- |
| Mana-mana fail `.lua` | `hyprland.lua` sesebuah tema ialah Lua yang dijalankan oleh kompositor anda semasa log masuk |
| Konfigurasi terminal (`alacritty.toml`, `foot.ini`, `ghostty.conf`, `kitty.conf`) | Konfigurasi terminal menamakan program yang dimulakan oleh terminal anda |
| `vscode.json` | Ia menamakan sambungan VSCode untuk dipasang |

Melainkan tema mempunyai `theme.toml`, segala yang lain masih berfungsi tepat seperti yang ditulis oleh pengarang tema: `btop.theme`, `chromium.theme`, `helix.toml`, `shell.toml`, latar belakang, pratonton, dan mana-mana ikon, kursor, penyelamat skrin dan fon semuanya dikekalkan. Hanya apa yang digugurkan akan dijana semula daripada `colors.toml` pada mesin anda. Jadi jika anda mengedarkan tema, jangan bina tema itu di sekeliling fail tersebut. Sebaliknya, letakkan rupa yang sama dalam `theme.toml`, dan ia akan berfungsi untuk semua orang yang memasangnya.

Omarchy membezakan kedua-dua jenis itu berdasarkan sama ada tema mempunyai repo gitnya sendiri di dalamnya, iaitu apa yang ditinggalkan oleh `omarchy theme install` apabila ia mengklon.

## Satu fail untuk keseluruhan tema

`theme.toml` boleh menyimpan segala-galanya: warna, tahap lut sinar terminal, susun atur tetingkap, jarak, sudut, bayang dan animasi, bar, menu dan panel, kursor tetikus, dan logo dalam About. Kemudian hanya gambar yang berada di sebelahnya, dan fail yang lebih lama diabaikan. Ia juga boleh menyimpan versi cerah dan versi gelap tema itu:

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

Tukar antara kedua-duanya dengan `omarchy theme mode light` dan `omarchy theme mode dark`. [Setiap tetapan disenaraikan di sini](https://github.com/omacom/omarchy/blob/quattro/docs/theming.md#themetoml).
