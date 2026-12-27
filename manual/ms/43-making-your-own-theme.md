# Membuat Tema Anda Sendiri

Tema ialah folder dalam `~/.config/omarchy/themes`. Terasnya ialah satu fail warna, `colors.toml`, yang Omarchy tukarkan menjadi konfigurasi sepadan untuk setiap aplikasi yang ditemakannya. Selagi tema anda berada di dalam folder itu, ia akan dimasukkan dalam menu pemilihan tema.

Ada tiga cara untuk membuat satu:

- **Dengan agen.** Pilih _Vibe Studios > Theme_ dalam panel agen, buka Theme Studio daripada pelancar aplikasi, atau jalankan `omarchy studio theme`, dan terangkan rupa, suasana, atau tempat. Theme Studio melukis tema itu sebagai desktop semasa agen anda mengusahakannya. Klik desktop untuk melihat menu dan panel, dan klik lagi untuk melihat kertas dinding sahaja, tukar mana-mana warna atau kertas dinding sendiri, dan tekan _Apply theme_ apabila anda menyukainya. Tandakan _A full theme_ untuk mendapatkan satu tema dengan segala yang boleh dimiliki oleh sesebuah tema: cerah dan gelap, bucu tetingkap, jurang dan sempadan, animasi, terminal lut sinar, menu, kursor, dan logo. _In this theme_ menunjukkan apa yang ada pada sesebuah tema dan menambah apa yang tiada padanya, jadi tema yang ringkas boleh berkembang kemudian.
- **Dengan tangan.** Salin salah satu tema sedia ada sebagai asas (lihat dalam `/usr/share/omarchy/themes`), kemudian ubah suai sesuka hati anda.
- **Dengan Aether.** Aplikasi Aether yang disertakan membolehkan anda mencipta tema baharu menggunakan GUI yang menarik untuk bermain dengan warna dan mencari latar belakang. Mulakannya daripada grid aplikasi pada `Super + Alt + Space`.

### Apa yang ditemakan oleh colors.toml

Fail utama yang anda perlu ubah suai ialah `colors.toml`. Ia mentakrifkan set warna yang digunakan untuk menjana konfigurasi bagi:

- Keseluruhan shell Omarchy (bar atas, menu, pemberitahuan, OSD, dan skrin kunci) dan Hyprland
- Terminal (Foot/Alacritty/Ghostty/Kitty) dan btop
- Chrome dan pelayar Chromium yang lain
- Neovim, Helix, VSCode, dan Obsidian
- Aplikasi Qt, ikon aplikasi, kaedah input, dan pemilih perkongsian skrin
- Lampu latar papan kekunci
- Beberapa alat AI (Claude, Pi, Hermes, T3 Code, Herdr)

### Mod cerah

Jika anda membuat tema mod cerah, tetapkan `mode = "light"` di bahagian atas `colors.toml` anda. Kemudian ia akan dipasangkan secara automatik dengan mod cerah untuk semua aplikasi. (Meletakkan fail kosong bernama `light.mode` di akar tema anda juga berkesan.)

### Skrin but dan log masuk

Skrin yang meminta kata laluan pemacu semasa but, dan skrin log masuk, melukis logo Omarchy dalam warna `accent` tema anda pada `background`-nya, dengan medan kata laluan dalam `foreground`-nya dan `red` untuk kata laluan yang salah. Tiada apa-apa tambahan yang perlu disertakan untuknya, dan `unlock.png` atau `preview-unlock.png` tema tidak digunakan. Pada Mac Apple Silicon, skrin kata laluan pemacu kekal dengan rupa lalai Omarchy walau apa sekalipun temanya.

### Bunyi permulaan

Tema boleh menyambut anda dengan bunyi apabila anda log masuk. Tambahkan `startup.mp3`, `startup.ogg` atau `startup.wav` kira-kira dua saat ke akar tema anda; apa-apa yang melebihi dua setengah saat akan dipotong. Bunyi permulaan dimatikan sehingga anda menghidupkannya di bawah _Appearance > Sounds > Startup_, yang juga memainkan bunyi tema semasa supaya anda boleh mendengarnya. Untuk mendengarnya lagi, jalankan `omarchy theme startup sound play`.

### Menemakan aplikasi yang tidak diliputi oleh Omarchy

Jika anda menggunakan aplikasi yang tidak ada dalam senarai di atas, anda boleh mengajar Omarchy untuk menemakannya sendiri dengan templat. Letakkan fail dalam `~/.config/omarchy/themed/` yang dinamakan sempena konfigurasi yang dijananya ditambah dengan sambungan `.tpl`, dan tulis konfigurasi itu dengan `{{ background }}`, `{{ foreground }}`, `{{ accent }}`, `{{ red }}`, `{{ color0 }}` hingga `{{ color15 }}`, dan selebihnya daripada palet sebagai pemegang tempat. Setiap kali anda menukar tema, fail itu dijana semula dengan warna tema tersebut.

Ada `alacritty.toml.tpl.sample` yang dikomen penuh dalam folder itu untuk disalin. Ia menyenaraikan setiap pemboleh ubah yang boleh anda gunakan, serta pengubah suai `_strip` dan `_rgb` untuk aplikasi yang mahukan warnanya tanpa `#` atau sebagai RGB perpuluhan. Templat anda diutamakan berbanding templat Omarchy sendiri, jadi anda juga boleh menggunakan cara ini untuk mengatasi cara aplikasi terbina dalam ditemakan.

### Mengedarkan tema anda

Untuk berkongsi tema anda, letakkannya pada pelayan git awam, seperti GitHub. Kemudian orang boleh memasangnya menggunakan _Appearance > Theme > Install_ dalam menu Omarchy (`Super + Space`) dengan URL tersebut.

Namakan repo `omarchy-[themename]-theme`, dan tema itu akan ditunjukkan dengan betul sebagai hanya `[themename]` dalam menu pemilihan tema selepas pemasangan. `[themename]` itu menjadi nama direktori tema, jadi ada peraturan untuknya:

- Ia mesti bermula dengan huruf, digit, atau garis bawah.
- Selebihnya boleh mengandungi huruf, digit, `.`, `_`, `+`, dan `-`.
- Huruf besar ditukar kepada huruf kecil untuk anda.
- Apa-apa selain itu, seperti ruang, tanda petik, atau aksara bukan bahasa Inggeris, akan ditolak semasa pemasangan.

Jadi `omarchy-tokyo-night-theme`, `omarchy-flexoki_light-theme`, dan `omarchy-c++-theme` semuanya boleh dipasang tanpa masalah.

Anda boleh menambah tema anda pada [halaman tema tambahan](https://omarchy.org/themes/) dengan menghantar pull request ke [repo omarchy-site](https://github.com/omacom-io/omarchy-site).

### Apa yang boleh terkandung dalam tema yang dipasang

Memasang tema orang lain sepatutnya mengubah rupa desktop anda, bukan apa yang dilaksanakannya. Jadi Omarchy melayan kedua-dua jenis tema itu secara berbeza:

- **Tema yang anda tulis sendiri** dalam `~/.config/omarchy/themes` boleh mengandungi apa sahaja yang anda suka. Ini mesin anda dan fail anda, dan Omarchy menggunakan kesemuanya.
- **Tema yang dipasang daripada repo orang lain** dengan `omarchy theme install` mengekalkan semua yang berkaitan dengan warna, dan kehilangan segelintir fail yang akan menjalankan kod pada mesin anda.

Apa yang digugurkan daripada tema yang dipasang, dan sebabnya:

| Fail | Sebab ia digugurkan |
| --- | --- |
| Mana-mana fail `.lua` | `hyprland.lua` tema ialah Lua yang dijalankan oleh compositor anda semasa log masuk |
| Konfigurasi terminal (`alacritty.toml`, `foot.ini`, `ghostty.conf`, `kitty.conf`) | Konfigurasi terminal menamakan program yang dimulakan oleh terminal anda |
| `vscode.json` | Ia menamakan sambungan VSCode untuk dipasang |

Melainkan tema itu mempunyai `theme.toml`, semua yang lain masih berfungsi tepat seperti yang ditulis oleh pengarang tema: `btop.theme`, `chromium.theme`, `helix.toml`, `shell.toml`, latar belakang dan pratonton semuanya dikekalkan. Hanya yang digugurkan dijana semula daripada `colors.toml` pada mesin anda. Jadi jika anda mengedarkan tema, jangan bina tema itu berasaskan fail-fail tersebut. Letakkan rupa yang sama dalam `theme.toml` sebaliknya, dan ia akan berfungsi untuk semua orang yang memasangnya.

Omarchy membezakan kedua-dua jenis itu berdasarkan sama ada tema itu mempunyai repo gitnya sendiri di dalamnya, iaitu apa yang ditinggalkan oleh `omarchy theme install` apabila ia mengklon.

## Satu fail untuk keseluruhan tema

`theme.toml` boleh mengandungi semuanya: warna, tahap lut sinar terminal, susun atur tetingkap, jurang, bucu, bayang dan animasi, bar, menu dan panel, kursor tetikus, dan logo dalam About. Kemudian hanya gambar yang berada di sebelahnya, dan fail lama diabaikan. Ia juga boleh mengandungi versi cerah dan gelap tema itu:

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
