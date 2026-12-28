# Tema

Sebuah tema mengatur warna dan latar belakang seluruh sistem sekaligus. Omarchy hadir dengan dua puluh tiga tema yang indah. Kamu bisa memilih di antaranya melalui _Tampilan > Tema > Pilih_ di menu Omarchy (`Super + Space`) atau langsung membuka pemilih tema menggunakan `Super + Ctrl + T`.

Setiap tema memberi gaya pada desktop, terminal, Neovim, Activity Monitor (btop), browser kamu (Chrome, Chromium, Edge atau Brave), dan seluruh shell Omarchy: bar atas, menu, notifikasi, popup volume dan kecerahan, serta layar kunci. Untuk Obsidian, kamu harus memilih tema Omarchy secara manual melalui _Tampilan > Tema_ di dalam aplikasi tersebut.

Tema memiliki sekumpulan gambar latar belakang yang bisa kamu pilih menggunakan `Super + Ctrl + W`. Lihat [latar belakang](40-backgrounds.md) untuk menambahkan gambarmu sendiri.

Kamu bisa menemukan lebih banyak tema lagi di [halaman tema tambahan](https://omarchy.org/themes/) atau bahkan [membuat temamu sendiri](43-making-your-own-theme.md).

### Kursor mouse

Buka _Tampilan > Kursor > Pilih_ untuk mempratinjau set-set tersebut dalam warnamu saat ini. **Kite**, bawaannya, memiliki pointer terlipat dan cincin yang berputar. **Arcade** memadukan tepi berjenjang dan jam pasir piksel dengan ikon Arcade. **Monolith** adalah yang kalem: baji tanpa ekor, tepi lurus dan sudut keras di seluruhnya, serta cincin balok untuk menunggu. Ketiganya mengikuti warnamu saat kamu mengganti tema. Pilih **Adwaita** untuk kembali ke kursor standar.

Tema kursor yang kamu pasang sendiri, dari sebuah paket atau ke `~/.local/share/icons`, muncul di pemilih yang sama dengan pratinjaunya sendiri. Tema-tema itu mempertahankan warnanya sendiri.

Kamu juga bisa menjalankan `omarchy cursors list`, `omarchy cursors current` dan `omarchy cursors set Kite`. Pasang sebuah set dari repositori Git melalui _Tampilan > Kursor > Pasang_ atau dengan `omarchy cursors install <git-url>`. Untuk menghapusnya, gunakan _Tampilan > Kursor > Hapus_ atau `omarchy cursors remove <name>`. Menghapus set yang aktif akan mengembalikan Kite.

Pointer desktop berubah seketika. Jika sebuah jendela masih menampilkan pointer sebelumnya, tutup dan buka lagi aplikasi tersebut dari peluncur. Aplikasi Qt, Electron, XWayland dan Flatpak dapat mempertahankan kursor yang mereka muat saat startup. Terminal yang sudah kamu buka dapat meneruskan pilihan sebelumnya ke proses turunannya.

### Ikon aplikasi

Ikon-ikon di peluncur aplikasi dan dock digambar dengan warna tema kamu, jadi ikut berubah bersamanya. Ikon-ikon itu berasal dari sebuah set ikon, yang kamu pilih secara terpisah dari tema melalui _Tampilan > Ikon > Pilih_, dari pratinjau setiap set, dengan cara yang sama seperti kamu memilih tema:

- _Papercraft_ adalah bawaannya: semua yang terpasang, digambar dalam satu gaya. Aplikasi yang dikenal dari logonya, seperti Chrome, HEY, atau YouTube, mempertahankan bentuknya dan mengambil warna tema.
- _Arcade_ menggambar aplikasi yang sama sebagai seni piksel 8-bit, seperti yang dilakukan konsol game lama.
- _Original_ menampilkan setiap aplikasi dengan ikon yang diberikan pembuatnya.

#### Memasang dan membuat set ikon

Kamu bisa memasang set ikon buatan orang lain dengan _Tampilan > Ikon > Pasang_ (atau `omarchy icons install <git url>`), dan menghapusnya lagi melalui _Tampilan > Ikon > Hapus_. _Tampilan > Ikon > Perbarui_ mengambil versi terbaru dari set-set yang sudah kamu pasang.

Untuk membuat set sendiri, taruh ikon-ikonmu di `~/.config/omarchy/icons/<name>/`, satu file per aplikasi, diberi nama sesuai baris `Icon=` pada file `.desktop` aplikasi tersebut (entri peluncurnya):

- File yang berakhiran `.svg` ditampilkan apa adanya.
- File yang berakhiran `.svg.tpl` digambar dengan warna tema: tulis `{{ icon_main }}`, `{{ icon_mark }}`, `{{ icon_paper }}`, `{{ icon_body }}`, `{{ icon_edge }}`, `{{ icon_ink }}`, `{{ icon_shadow }}`, `{{ icon_red }}` atau `{{ icon_orange }}` di tempat sebuah warna seharusnya berada.
- Tambahkan `preview.png` untuk menampilkan set kamu di pemilih. Tanpa itu, Omarchy menggambar pratinjau dari ikon-ikonmu.

Set bawaan di `/usr/share/omarchy/icons/papercraft/` adalah tempat yang bagus untuk memulai. Untuk mengubah satu ikon saja dari set bawaan, taruh versimu di `~/.config/omarchy/icons/papercraft/`.

### Boot dan login

Layar yang meminta kata sandi drive kamu saat komputer menyala, dan layar login, juga mengikuti tema. Setiap kali kamu mengganti tema, keduanya mengambil latar belakang, teks, aksen, dan warna merahnya, serta gambarnya sendiri sebagai pengganti logo Omarchy jika tema itu punya, jadi tidak ada desain buka kunci terpisah yang perlu dipilih. Sebuah tema juga bisa punya gambar untuk layar shutdown. Di Mac Apple Silicon, layar kata sandi drive tetap memakai tampilan bawaan Omarchy apa pun temanya.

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
