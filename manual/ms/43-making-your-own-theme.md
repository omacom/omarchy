# Membuat Tema Anda Sendiri

Tema ialah folder dalam `~/.config/omarchy/themes`. Terasnya ialah satu fail warna, `colors.toml`, yang Omarchy tukarkan menjadi konfigurasi yang sepadan untuk setiap aplikasi yang ditemakannya. Selagi tema anda berada di dalam folder itu, tema tersebut akan disertakan dalam menu pemilihan tema.

Ada tiga cara untuk membuatnya:

- **Dengan ejen.** Pilih _Vibe Studios > Theme_ dalam panel ejen, buka Theme Studio daripada pelancar aplikasi, atau jalankan `omarchy studio theme`, dan terangkan rupa, suasana, atau tempat. Theme Studio melukis tema itu sebagai desktop semasa ejen anda mengerjakannya. Klik desktop untuk melihat menu dan panel, dan klik lagi untuk melihat kertas dinding sahaja, tukar mana-mana warna atau kertas dinding sendiri, dan tekan _Apply theme_ apabila anda menyukainya. Tandakan _A full theme_ untuk mendapatkan tema dengan segala-galanya yang boleh dimuatkan dalam tema: terang dan gelap, bucu tetingkap, jurang dan sempadan, animasi, terminal lutsinar, menu, kursor, dan logo. _In this theme_ menunjukkan kandungan sesuatu tema dan menambah apa yang tiadanya, supaya tema yang ringkas boleh berkembang kemudian.
- **Dengan tangan.** Salin salah satu tema sedia ada sebagai asas (lihat dalam `/usr/share/omarchy/themes`), kemudian ubah suai mengikut selera anda.
- **Dengan Aether.** Aplikasi Aether yang disertakan membolehkan anda membuat tema baharu menggunakan GUI yang menarik untuk bermain dengan warna dan mencari latar belakang. Mulakannya daripada grid aplikasi pada `Super + Alt + Space`.

### Perkara yang ditemakan oleh colors.toml

Fail utama yang perlu anda ubah suai ialah `colors.toml`. Fail ini mentakrifkan set warna yang digunakan untuk menjana konfigurasi untuk:

- Keseluruhan cangkerang Omarchy (bar atas, menu, pemberitahuan, OSD, dan skrin kunci) dan Hyprland
- Terminal (Foot/Alacritty/Ghostty/Kitty) dan btop
- Chrome dan pelayar Chromium yang lain
- Neovim, Helix, VSCode, dan Obsidian
- Aplikasi Qt, ikon aplikasi, kaedah input, dan pemilih perkongsian skrin
- Lampu latar papan kekunci
- Beberapa alat AI (Claude, Pi, Hermes, T3 Code, Herdr)

### Mod terang

Jika anda membuat tema mod terang, tetapkan `mode = "light"` di bahagian atas `colors.toml` anda. Kemudian tema itu akan dipadankan secara automatik dengan mod terang untuk semua aplikasi. (Meletakkan fail kosong bernama `light.mode` di akar tema anda juga berkesan.)

### Skrin but dan log masuk

Skrin yang meminta kata laluan pemacu semasa but, dan skrin log masuk, melukis logo Omarchy dalam warna `accent` tema anda pada `background`-nya, dengan medan kata laluan dalam `foreground`-nya dan `red` untuk kata laluan yang salah. Tiada apa-apa tambahan perlu disertakan untuknya, tetapi tema boleh menyediakannya: `splash/unlock.png` mengambil tempat logo, dan `splash/shutdown.png` mengambil tempat ikon skrin penutupan. Imej kecil sehingga 320 kali 200 piksel dianggap sebagai seni piksel dan dibesarkan dalam langkah-langkah bulat; imej yang lebih besar dipaparkan dengan lancar pada resolusi penuh (sehingga 1920 kali 1200 untuk buka kunci dan 960 kali 540 untuk penutupan). Untuk membuat salah satunya bergerak, tambah bingkai-bingkai seterusnya di sebelahnya sebagai `unlock-2.png`, `unlock-3.png` dan seterusnya (atau `shutdown-2.png`), sehingga 16 bingkai yang sama saiznya: gambar buka kunci dimainkan semasa pemacu dibuka kunci, dan gambar penutupan dimainkan sehingga mesin dimatikan. `unlock.png` atau `preview-unlock.png` di sebelah `colors.toml` tidak digunakan. Pada Mac Apple Silicon, skrin kata laluan pemacu mengekalkan rupa lalai Omarchy walau apa sekalipun temanya.

### Bunyi permulaan

Tema boleh menyambut anda dengan bunyi apabila anda log masuk. Tambah `startup.mp3`, `startup.ogg` atau `startup.wav` selama kira-kira dua saat di akar tema anda; apa-apa yang melebihi dua setengah saat akan dipotong. Bunyi permulaan dimatikan sehingga anda menghidupkannya di bawah _Appearance > Sounds > Startup_, yang turut memainkan bunyi tema semasa supaya anda boleh mendengarnya. Untuk mendengarnya semula, jalankan `omarchy theme startup sound play`.

### Ikon, kursor, penyelamat skrin dan fon

Tema boleh melangkaui warna dan membawa item-itemnya sendiri bagi setiap perkara ini. Item tersebut muncul semasa tema anda aktif, dan pilihan yang telah dipilih sendiri oleh pengguna akan kembali dengan tema seterusnya:

- `icons/` mengandungi ikon aplikasi, disusun seperti [set ikon](39-themes.md). Untuk menggunakan set yang sudah dimiliki Omarchy, namakannya dalam `theme.toml` sebaliknya: `name = "Cutout"` di bawah `[icons]`.
- `cursors/` mengandungi kursor tetikus, disusun seperti set kursor.
- `screensaver/` mengandungi `screensaver.mp4` yang berulang, atau shader `screensaver.frag` untuk dilukis oleh kad grafik.
- `fonts/` mengandungi fon untuk bar, menu dan pemberitahuan. `family`, nama fon, dan `file`, failnya dalam folder, memilih satu: di bawah `[font]` dalam `shell.toml` untuk tema yang mempunyai `colors.toml`, atau di bawah `[shell.font]` untuk tema yang mempunyai `theme.toml`, yang mengandungi keseluruhan tema dan mengambil tempat `colors.toml`. Terminal mengekalkan fon yang dipilih oleh pengguna, melainkan `theme.toml` mempunyai `font` di bawah `[terminal]`.

### Menemakan aplikasi yang tidak diliputi oleh Omarchy

Jika anda menggunakan aplikasi yang tiada dalam senarai di atas, anda boleh mengajar Omarchy untuk menemakannya sendiri dengan templat. Letakkan fail dalam `~/.config/omarchy/themed/` yang dinamakan sempena konfigurasi yang dijananya serta sambungan `.tpl`, dan tulis konfigurasi itu dengan `{{ background }}`, `{{ foreground }}`, `{{ accent }}`, `{{ red }}`, `{{ color0 }}` sehingga `{{ color15 }}`, dan seluruh palet selebihnya sebagai ruang letak. Setiap kali anda menukar tema, fail itu dijana semula dengan warna tema tersebut.

Terdapat `alacritty.toml.tpl.sample` yang dikomen sepenuhnya dalam folder itu untuk disalin. Fail itu menyenaraikan setiap pemboleh ubah yang boleh anda gunakan, serta pengubah suai `_strip` dan `_rgb` untuk aplikasi yang mahu warnanya tanpa `#` atau sebagai RGB perpuluhan. Templat anda diutamakan berbanding templat Omarchy sendiri, jadi anda juga boleh menggunakannya untuk mengatasi cara aplikasi terbina dalam ditemakan.

### Mengedarkan tema anda

Untuk berkongsi tema anda, letakkannya pada pelayan git awam, seperti GitHub. Kemudian orang ramai boleh memasangnya menggunakan _Appearance > Theme > Install_ dalam menu Omarchy (`Super + Space`) dengan URL itu.

Namakan repo itu `omarchy-[themename]-theme`, dan tema tersebut akan dipaparkan dengan betul sebagai hanya `[themename]` dalam menu pemilihan tema selepas pemasangan. `[themename]` itu menjadi nama direktori tema, jadi ada peraturan untuknya:

- Ia mesti bermula dengan huruf, digit, atau garis bawah.
- Selebihnya boleh mengandungi huruf, digit, `.`, `_`, `+`, dan `-`.
- Huruf besar ditukarkan kepada huruf kecil untuk anda.
- Apa-apa selain itu, seperti ruang, tanda petik, atau aksara bukan Inggeris, akan ditolak semasa pemasangan.

Jadi `omarchy-tokyo-night-theme`, `omarchy-flexoki_light-theme`, dan `omarchy-c++-theme` semuanya dipasang tanpa masalah.

Anda boleh menambahkan tema anda pada [halaman tema tambahan](https://omarchy.org/themes/) dengan menghantar pull request kepada [repo omarchy-site](https://github.com/omacom-io/omarchy-site).

### Kandungan yang boleh ada dalam tema yang dipasang

Memasang tema seseorang sepatutnya mengubah rupa desktop anda, bukan perkara yang dijalankannya. Jadi Omarchy melayan kedua-dua jenis tema itu secara berbeza:

- **Tema yang anda tulis sendiri** dalam `~/.config/omarchy/themes` boleh mengandungi apa sahaja yang anda suka. Ia mesin anda dan fail anda, dan Omarchy menggunakan semuanya.
- **Tema yang dipasang daripada repo orang lain** dengan `omarchy theme install` mengekalkan segala-galanya yang berkaitan dengan warna, dan kehilangan sebilangan kecil fail yang akan menjalankan kod pada mesin anda.

Perkara yang digugurkan daripada tema yang dipasang, dan sebabnya:

| Fail | Sebabnya digugurkan |
| --- | --- |
| Mana-mana fail `.lua` | `hyprland.lua` tema ialah Lua yang dijalankan oleh kompositor anda semasa log masuk |
| Konfigurasi terminal (`alacritty.toml`, `foot.ini`, `ghostty.conf`, `kitty.conf`) | Konfigurasi terminal menamakan program yang dimulakan oleh terminal anda |
| `vscode.json` | Ia menamakan sambungan VSCode untuk dipasang |

Melainkan tema itu mempunyai `theme.toml`, segala-galanya yang lain masih berfungsi tepat seperti yang ditulis oleh pengarang tema: `btop.theme`, `chromium.theme`, `helix.toml`, `shell.toml`, latar belakang, pratonton, dan mana-mana ikon, kursor, penyelamat skrin serta fon semuanya dikekalkan. Hanya perkara yang digugurkan dijana semula daripada `colors.toml` pada mesin anda. Jadi jika anda mengedarkan tema, jangan bina tema itu berasaskan fail-fail tersebut. Letakkan rupa yang sama dalam `theme.toml` sebaliknya, dan rupa itu berkesan untuk semua orang yang memasangnya.

Omarchy membezakan kedua-dua jenis ini berdasarkan sama ada tema itu mempunyai repo gitnya sendiri di dalamnya, iaitu perkara yang ditinggalkan oleh `omarchy theme install` apabila ia mengklon.

## Satu fail untuk keseluruhan tema

`theme.toml` boleh mengandungi segala-galanya: warna, tahap ketelusan terminal, susun atur tetingkap, jurang, bucu, bayang-bayang, animasi, bar tajuk dan bingkai gambar, bar, menu dan panel, kursor tetikus, serta logo dalam About. Ia juga boleh menyusun bar, dok dan ikon pada desktop, dan item anda akan kembali apabila anda bertukar kepada tema lain. Kemudian hanya gambar yang berada di sebelahnya, dan fail-fail lama diabaikan. Ia juga boleh mengandungi versi terang dan gelap tema itu:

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

Bertukar antara kedua-duanya dengan `omarchy theme mode light` dan `omarchy theme mode dark`. [Setiap tetapan disenaraikan di sini](https://github.com/omacom/omarchy/blob/quattro/docs/theming.md#themetoml).
