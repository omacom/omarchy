# Tema

Sebuah tema mengatur warna dan latar belakang seluruh sistem sekaligus. Omarchy dilengkapi dua puluh tiga tema yang indah. Anda bisa memilih di antaranya melalui _Tampilan > Tema > Pilih_ di menu Omarchy (`Super + Space`) atau langsung membuka pemilih tema menggunakan `Super + Ctrl + T`.

Setiap tema memberi gaya pada desktop, terminal, Neovim, Activity Monitor (btop), browser Anda (Chrome, Chromium, Edge atau Brave), dan seluruh shell Omarchy: bilah atas, menu, notifikasi, popup volume dan kecerahan, serta layar kunci. Untuk Obsidian, Anda harus memilih tema Omarchy secara manual melalui _Appearance > Themes_ di dalam aplikasi tersebut.

Tema memiliki serangkaian gambar latar belakang yang bisa Anda pilih menggunakan `Super + Ctrl + W`. Lihat [latar belakang](40-backgrounds.md) untuk menambahkan milik Anda sendiri.

Kartu terakhir, _Tema lainnya_, membuka tema-tema buatan komunitas di [themes.omarchy.org](https://themes.omarchy.org). Ketik untuk mencari, lalu tekan `Enter` untuk memasang tema yang Anda pilih dan beralih ke tema tersebut. _Tampilan > Tema > Perbarui_ mengambil versi terbarunya. Anda juga bisa [membuat tema sendiri](43-making-your-own-theme.md).

### Kursor mouse

Buka _Tampilan > Kursor > Pilih_ untuk melihat pratinjau set dalam warna Anda saat ini. **Kite**, bawaannya, memiliki penunjuk terlipat dan cincin berputar. **Arcade** memadukan tepi berjenjang dan jam pasir piksel dengan ikon Arcade. **Monolith** adalah yang paling kalem: baji tanpa ekor, tepi lurus dan sudut keras di seluruhnya, serta cincin balok untuk menunggu. Ketiganya mengikuti warna Anda saat Anda berganti tema. Pilih **Adwaita** untuk kembali ke kursor standar.

Tema kursor yang Anda pasang sendiri, dari sebuah paket atau ke `~/.local/share/icons`, muncul di pemilih yang sama dengan pratinjaunya sendiri. Tema-tema itu mempertahankan warnanya sendiri.

Anda juga bisa menjalankan `omarchy cursors list`, `omarchy cursors current` dan `omarchy cursors set Kite`. Pasang sebuah set dari repositori Git melalui _Tampilan > Kursor > Pasang_ atau dengan `omarchy cursors install <git-url>`. Untuk menghapusnya, gunakan _Tampilan > Kursor > Hapus_ atau `omarchy cursors remove <name>`. Menghapus set yang aktif akan mengembalikan Kite.

Penunjuk desktop berubah seketika. Jika sebuah jendela masih menampilkan penunjuk sebelumnya, tutup dan buka kembali aplikasinya dari peluncur. Aplikasi Qt, Electron, XWayland dan Flatpak bisa mempertahankan kursor yang dimuatnya saat startup. Terminal yang sudah terbuka bisa meneruskan pilihan sebelumnya ke proses turunannya.

### Ikon aplikasi

Ikon-ikon di peluncur aplikasi dan dock digambar dalam warna tema Anda, jadi ikut berubah bersamanya. Ikon-ikon itu berasal dari set ikon, yang Anda pilih terpisah dari tema melalui _Tampilan > Ikon > Pilih_, dari pratinjau setiap set, dengan cara yang sama seperti Anda memilih tema:

- _Papercraft_ adalah bawaannya: semua yang sudah terpasang, digambar dalam satu gaya. Aplikasi yang dikenal dari logonya, seperti Chrome, HEY, atau YouTube, mempertahankan bentuknya dan mengambil warna tema.
- _Arcade_ menggambar aplikasi yang sama sebagai seni piksel 8-bit, seperti yang dilakukan konsol game lama.
- _Original_ menampilkan setiap aplikasi dengan ikon yang diberikan pembuatnya.

#### Memasang dan membuat set ikon

Anda bisa memasang set ikon buatan orang lain dengan _Tampilan > Ikon > Pasang_ (atau `omarchy icons install <git url>`), dan menghapusnya lagi melalui _Tampilan > Ikon > Hapus_. _Tampilan > Ikon > Perbarui_ mengambil versi terbaru dari set yang telah Anda pasang.

Untuk membuat milik Anda sendiri, letakkan ikon-ikon Anda di `~/.config/omarchy/icons/<name>/`, satu file per aplikasi, dinamai sesuai baris `Icon=` pada file `.desktop` aplikasi tersebut (entri peluncurnya):

- File yang berakhiran `.svg` ditampilkan apa adanya.
- File yang berakhiran `.svg.tpl` digambar dalam warna tema: tulis `{{ icon_main }}`, `{{ icon_mark }}`, `{{ icon_paper }}`, `{{ icon_body }}`, `{{ icon_edge }}`, `{{ icon_ink }}`, `{{ icon_shadow }}`, `{{ icon_red }}` atau `{{ icon_orange }}` di tempat sebuah warna seharusnya berada.
- Tambahkan `preview.png` untuk menampilkan set Anda di pemilih. Tanpa file itu, Omarchy menggambar pratinjau dari ikon-ikon Anda.

Set bawaan di `/usr/share/omarchy/icons/papercraft/` adalah tempat yang bagus untuk memulai. Untuk mengubah satu ikon dari set bawaan, letakkan versi Anda di `~/.config/omarchy/icons/papercraft/`.

### Boot dan login

Layar yang meminta kata sandi drive Anda saat komputer menyala, dan layar login, juga mengikuti tema. Setiap kali Anda berganti tema, keduanya mengambil latar belakang, warna teks, aksen, dan merahnya, serta gambarnya sendiri sebagai pengganti logo Omarchy jika tema memilikinya, jadi tidak ada desain buka kunci terpisah yang perlu dipilih. Sebuah tema juga bisa memiliki gambar untuk layar shutdown. Di Mac Apple Silicon, layar kata sandi drive tetap memakai tampilan bawaan Omarchy apa pun temanya.

![Layar kata sandi drive dalam tiga tema, masing-masing dengan logo Omarchy dan field kata sandi dalam warna tema tersebut](images/themes-login.webp)

### Tema-tema

 ![tokyo-night](../themes/tokyo-night/preview.png)
_Tokyo Night_

 ![catppuccin](../themes/catppuccin/preview.png)
_Catppuccin_

 ![lumon](../themes/lumon/preview.png)
_Lumon_

 ![ethereal](../themes/ethereal/preview.png)
_Ethereal_

 ![everforest](../themes/everforest/preview.png)
_Everforest_

 ![gruvbox](../themes/gruvbox/preview.png)
_Gruvbox_

 ![miasma](../themes/miasma/preview.png)
_Miasma_

 ![hackerman](../themes/hackerman/preview.png)
_Hackerman_

 ![jade-horse](../themes/jade-horse/preview.png)
_Jade Horse_

 ![kanagawa](../themes/kanagawa/preview.png)
_Kanagawa_

 ![nord](../themes/nord/preview.png)
_Nord_

 ![matte-black](../themes/matte-black/preview.png)
_Matte Black_

 ![vantablack](../themes/vantablack/preview.png)
_Vantablack_

 ![ristretto](../themes/ristretto/preview.png)
_Ristretto_

 ![afterglow](../themes/afterglow/preview.png)
_Afterglow_

 ![flexoki-light](../themes/flexoki-light/preview.png)
_Flexoki Light_

 ![rose-pine](../themes/rose-pine/preview.png)
_Rose Pine_

 ![catppuccin-latte](../themes/catppuccin-latte/preview.png)
_Catppuccin Latte_

 ![white](../themes/white/preview.png)
_White_

 ![last-horizon](../themes/last-horizon/preview.png)
_Last Horizon_

 ![lupine](../themes/lupine/preview.png)
_Lupine_

 ![solitude](../themes/solitude/preview.png)
_Solitude_

 ![starship](../themes/starship/preview.png)
_Starship_
