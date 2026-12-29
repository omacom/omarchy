# Tema

Sebuah tema mengatur warna dan latar belakang seluruh sistem sekaligus. Omarchy hadir dengan dua puluh delapan tema yang indah. Kamu dapat memilih di antara tema-tema tersebut melalui _Appearance > Theme > Choose_ di menu Omarchy (`Super + Space`) atau langsung membuka pemilih tema menggunakan `Super + Ctrl + T`.

Setiap tema memberi gaya pada desktop, terminal, Neovim, Activity Monitor (btop), browser kamu (Chrome, Chromium, Edge atau Brave), dan seluruh shell Omarchy: bar atas, menu, notifikasi, popup volume dan kecerahan, serta layar kunci. Untuk Obsidian, kamu harus memilih tema Omarchy secara manual melalui _Appearance > Themes_ di dalam aplikasi tersebut.

Tema memiliki serangkaian gambar latar belakang yang dapat kamu pilih menggunakan `Super + Ctrl + W`. Lihat [latar belakang](40-backgrounds.md) untuk menambahkan gambar kamu sendiri.

_Vintage Machines_ adalah kartu tersendiri di dekat bagian akhir. Tekan `Enter` untuk membukanya dan pilih dari _Omarchy 95_, _Omadore 64_, _Omiga Workbench_, _Omac OS 9_ dan _Omac OS X_, yang mengubah seluruh desktop menjadi komputer lain, dengan ikon, penunjuk, bilah judul, bar, screensaver, dan layar kunci mereka sendiri. `Escape` untuk kembali.

Kartu terakhir, _More themes_, membuka tema-tema yang dibuat oleh komunitas di [themes.omarchy.org](https://themes.omarchy.org). Ketik untuk mencari, dan tekan `Enter` untuk menginstal tema yang telah kamu pilih dan beralih ke tema tersebut. _Appearance > Theme > Update_ mendapatkan versi terbarunya. Kamu juga dapat [membuat tema kamu sendiri](43-making-your-own-theme.md).

### Kursor mouse

Buka _Appearance > Cursors > Choose_ untuk mempratinjau set-set tersebut dalam warna kamu saat ini. **Kite**, yang merupakan default, memiliki penunjuk terlipat dan cincin yang berputar. **Arcade** memadukan tepi berjenjang dan jam pasir piksel dengan ikon Arcade. **Monolith** adalah yang sederhana: baji tanpa ekor, tepi lurus dan sudut keras di seluruh bagian, serta cincin balok untuk menunggu. Ketiganya mengikuti warna kamu saat kamu mengganti tema. Pilih **Adwaita** untuk kembali ke kursor standar.

Tema kursor yang kamu instal sendiri, dari sebuah paket atau ke dalam `~/.local/share/icons`, akan muncul di pemilih yang sama dengan pratinjaunya sendiri. Tema-tema tersebut mempertahankan warnanya sendiri.

Kamu juga dapat menjalankan `omarchy cursors list`, `omarchy cursors current` dan `omarchy cursors set Kite`. Instal sebuah set dari repositori Git melalui _Appearance > Cursors > Install_ atau dengan `omarchy cursors install <git-url>`. Untuk menghapusnya, gunakan _Appearance > Cursors > Remove_ atau `omarchy cursors remove <name>`. Menghapus set yang aktif akan mengembalikan Kite.

Penunjuk desktop berubah seketika. Jika sebuah jendela masih menampilkan penunjuk sebelumnya, keluar dan buka kembali aplikasinya dari peluncur. Aplikasi Qt, Electron, XWayland dan Flatpak dapat mempertahankan kursor yang dimuat saat startup. Terminal yang sudah kamu buka dapat meneruskan pilihan sebelumnya ke proses turunannya.

### Ikon aplikasi

Ikon-ikon di peluncur aplikasi dan dock digambar dalam warna tema kamu, jadi ikon-ikon tersebut berubah mengikuti tema. Ikon-ikon tersebut berasal dari sebuah set ikon, yang kamu pilih secara terpisah dari tema melalui _Appearance > Icons > Choose_, dari pratinjau setiap set, dengan cara yang sama seperti kamu memilih tema:

- _Papercraft_ adalah default: semua yang terinstal, digambar dalam satu gaya. Aplikasi yang dikenal dari logonya, seperti Chrome, HEY, atau YouTube, mempertahankan bentuknya dan mengambil warna tema.
- _Arcade_ menggambar aplikasi yang sama sebagai seni piksel 8-bit, seperti yang dilakukan konsol game lama.
- _Original_ menampilkan setiap aplikasi dengan ikon yang diberikan oleh pembuatnya.

#### Menginstal dan membuat set ikon

Kamu dapat menginstal set ikon yang dibuat orang lain dengan _Appearance > Icons > Install_ (atau `omarchy icons install <git url>`), dan menghapusnya kembali melalui _Appearance > Icons > Remove_. _Appearance > Icons > Update_ mengambil versi terbaru dari set-set yang telah kamu instal.

Untuk membuat set kamu sendiri, letakkan ikon-ikon kamu di `~/.config/omarchy/icons/<name>/`, satu file per aplikasi, yang dinamai sesuai baris `Icon=` dari file `.desktop` aplikasi tersebut (entri peluncurnya):

- File yang berakhiran `.svg` ditampilkan apa adanya.
- File yang berakhiran `.svg.tpl` digambar dalam warna tema: tulis `{{ icon_main }}`, `{{ icon_mark }}`, `{{ icon_paper }}`, `{{ icon_body }}`, `{{ icon_edge }}`, `{{ icon_ink }}`, `{{ icon_shadow }}`, `{{ icon_red }}` atau `{{ icon_orange }}` di tempat sebuah warna berada.
- Tambahkan `preview.png` untuk menampilkan set kamu di pemilih. Tanpa file tersebut, Omarchy menggambar pratinjau dari ikon-ikon kamu.

Set default di `/usr/share/omarchy/icons/papercraft/` adalah tempat yang baik untuk memulai. Untuk mengubah satu ikon dari set default, letakkan versi kamu di `~/.config/omarchy/icons/papercraft/`.

### Boot dan login

Layar yang meminta kata sandi drive kamu saat komputer dinyalakan, dan layar login, juga mengikuti tema. Setiap kali kamu mengganti tema, keduanya mengambil warna latar belakang, teks, aksen, dan merah dari tema tersebut, serta gambarnya sendiri sebagai pengganti logo Omarchy jika tema tersebut memilikinya, jadi tidak ada desain buka kunci terpisah yang perlu dipilih. Sebuah tema juga dapat memiliki gambar untuk layar shutdown. Pada Mac Apple Silicon, layar kata sandi drive mempertahankan tampilan default Omarchy apa pun temanya.

![Layar kata sandi drive dalam tiga tema, masing-masing dengan logo Omarchy dan bidang kata sandi dalam warna tema tersebut](images/themes-login.webp)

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
