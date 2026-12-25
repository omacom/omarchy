# Membuat Tema Anda Sendiri

Tema ialah sebuah folder dalam `~/.config/omarchy/themes`. Jantungnya ialah satu fail warna, `colors.toml`, yang Omarchy tukarkan menjadi konfigurasi sepadan untuk setiap aplikasi yang ditemakannya. Selagi tema anda berada di dalam folder itu, ia akan disertakan dalam menu pemilihan tema.

Ada tiga cara untuk membuat satu tema:

- **Dengan ejen.** Pilih _Buat sesuatu yang menarik > Tema_ dalam panel ejen, buka Theme Studio dari pelancar aplikasi, atau jalankan `omarchy studio theme`, dan terangkan rupa, suasana, atau tempat yang anda inginkan. Theme Studio melukis tema tersebut sebagai desktop semasa ejen anda mengerjakannya. Klik desktop untuk melihat kertas dinding tanpa tetingkap, tukar mana-mana warna atau kertas dinding sendiri, dan tekan _Gunakan tema_ apabila anda menyukainya.
- **Secara manual.** Salin salah satu tema sedia ada sebagai asas (lihat dalam `/usr/share/omarchy/themes`), kemudian ubah suai mengikut citarasa anda.
- **Dengan Aether.** Aplikasi Aether yang disertakan membolehkan anda membuat tema baharu menggunakan GUI yang menarik untuk bermain dengan warna dan mencari latar belakang. Mulakannya dari grid aplikasi dengan `Super + Alt + Space`.

### Perkara yang ditemakan oleh `colors.toml`

Fail utama yang perlu anda ubah suai ialah `colors.toml`. Fail ini mentakrifkan set warna yang digunakan untuk menjana konfigurasi bagi:

- Keseluruhan shell Omarchy (bar atas, menu, pemberitahuan, OSD, dan skrin kunci) dan Hyprland
- Terminal (Foot/Alacritty/Ghostty/Kitty) dan btop
- Chrome dan pelayar Chromium lain
- Neovim, Helix, VSCode, dan Obsidian
- Aplikasi Qt, ikon aplikasi, kaedah input, dan pemilih perkongsian skrin
- Lampu latar papan kekunci
- Beberapa alat AI (Claude, Pi, Hermes, T3 Code, Herdr)

### Mod cerah

Jika anda membuat tema mod cerah, tetapkan `mode = "light"` di bahagian atas `colors.toml` anda. Kemudian tema itu akan dipadankan secara automatik dengan mod cerah untuk semua aplikasi. (Meletakkan fail kosong bernama `light.mode` di akar tema anda juga berkesan.)

### Skrin but dan log masuk

Skrin yang meminta kata laluan pemacu semasa but, dan skrin log masuk, melukis logo Omarchy dalam warna `accent` tema anda pada `background`-nya, dengan medan kata laluan dalam `foreground`-nya dan `red` untuk kata laluan yang salah. Tiada apa-apa tambahan yang perlu disertakan untuknya, dan `unlock.png` atau `preview-unlock.png` bagi sesebuah tema tidak digunakan. Pada Mac Apple Silicon, skrin kata laluan pemacu mengekalkan rupa lalai Omarchy walau apa pun temanya.

### Menemakan aplikasi yang tidak diliputi oleh Omarchy

Jika anda menggunakan aplikasi yang tidak ada dalam senarai di atas, anda boleh mengajar Omarchy untuk menemakannya sendiri dengan templat. Letakkan fail dalam `~/.config/omarchy/themed/` yang dinamakan sempena konfigurasi yang dijananya serta sambungan `.tpl`, dan tulis konfigurasi tersebut dengan `{{ background }}`, `{{ foreground }}`, `{{ accent }}`, `{{ red }}`, `{{ color0 }}` hingga `{{ color15 }}`, dan selebihnya palet sebagai pemegang tempat. Setiap kali anda menukar tema, fail itu akan dijana semula dengan warna tema tersebut.

Terdapat `alacritty.toml.tpl.sample` yang dikomen sepenuhnya dalam folder itu untuk disalin. Ia menyenaraikan setiap pemboleh ubah yang boleh anda gunakan, serta pengubah suai `_strip` dan `_rgb` untuk aplikasi yang mahukan warnanya tanpa `#` atau sebagai RGB perpuluhan. Templat anda diutamakan berbanding templat Omarchy sendiri, jadi anda juga boleh menggunakannya untuk mengatasi cara aplikasi terbina dalam ditemakan.

### Mengedarkan tema anda

Untuk berkongsi tema anda, letakkannya pada pelayan git awam, seperti GitHub. Kemudian orang lain boleh memasangnya menggunakan _Penampilan > Tema > Pasang_ dalam menu Omarchy (`Super + Space`) dengan URL tersebut.

Namakan repo itu `omarchy-[themename]-theme`, dan tema itu akan dipaparkan dengan betul sebagai hanya `[themename]` dalam menu pemilihan tema selepas pemasangan. `[themename]` itu menjadi nama direktori tema, jadi ada peraturan untuknya:

- Ia mesti bermula dengan huruf, digit, atau garis bawah.
- Selebihnya boleh mengandungi huruf, digit, `.`, `_`, `+`, dan `-`.
- Huruf besar akan ditukar kepada huruf kecil untuk anda.
- Apa-apa selain itu, seperti ruang, tanda petik, atau aksara bukan bahasa Inggeris, akan ditolak semasa pemasangan.

Jadi `omarchy-tokyo-night-theme`, `omarchy-flexoki_light-theme`, dan `omarchy-c++-theme` semuanya boleh dipasang tanpa masalah.

Anda boleh menambahkan tema anda pada [halaman tema tambahan](https://omarchy.org/themes/) dengan menghantar pull request kepada [repo omarchy-site](https://github.com/omacom-io/omarchy-site).

### Kandungan yang boleh ada dalam tema yang dipasang

Memasang tema orang lain sepatutnya mengubah rupa desktop anda, bukan apa yang dijalankannya. Jadi Omarchy melayan kedua-dua jenis tema itu secara berbeza:

- **Tema yang anda tulis sendiri** dalam `~/.config/omarchy/themes` boleh mengandungi apa sahaja yang anda suka. Ia mesin anda dan fail anda, dan Omarchy menggunakan semuanya.
- **Tema yang dipasang dari repo orang lain** dengan `omarchy theme install` mengekalkan semua yang berkaitan dengan warna, dan kehilangan segelintir fail yang akan menjalankan kod pada mesin anda.

Perkara yang digugurkan daripada tema yang dipasang, dan sebabnya:

| Fail | Sebab ia digugurkan |
| --- | --- |
| Mana-mana fail `.lua` | `hyprland.lua` bagi sesebuah tema ialah Lua yang dijalankan oleh kompositor anda semasa log masuk |
| Konfigurasi terminal (`alacritty.toml`, `foot.ini`, `ghostty.conf`, `kitty.conf`) | Konfigurasi terminal menamakan program yang dimulakan oleh terminal anda |
| `vscode.json` | Ia menamakan sambungan VSCode untuk dipasang |

Semua yang lain masih berfungsi tepat seperti yang ditulis oleh pengarang tema: `btop.theme`, `chromium.theme`, `helix.toml`, `shell.toml`, latar belakang dan pratonton semuanya dikekalkan. Hanya perkara yang digugurkan sahaja dijana semula daripada `colors.toml` pada mesin anda. Jadi jika anda mengedarkan tema, jangan bina tema itu berasaskan fail-fail tersebut.

Omarchy membezakan kedua-dua jenis itu berdasarkan sama ada tema tersebut mempunyai repo git sendiri di dalamnya, iaitu perkara yang ditinggalkan oleh `omarchy theme install` apabila ia mengklon.
