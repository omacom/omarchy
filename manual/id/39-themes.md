# Tema

Sebuah tema mengatur warna dan latar belakang seluruh sistem sekaligus. Omarchy dilengkapi dengan dua puluh sembilan tema yang indah. Kamu bisa memilih di antaranya melalui _Appearance > Theme > Choose_ di menu Omarchy (`Super + Space`) atau langsung membuka pemilih tema menggunakan `Super + Ctrl + T`.

Setiap tema memberi gaya pada desktop, terminal, Neovim, Activity Monitor (btop), browser kamu (Chrome, Chromium, Edge atau Brave), dan seluruh shell Omarchy: bar atas, menu, notifikasi, popup volume dan kecerahan, serta layar kunci. Untuk Obsidian, kamu harus memilih tema Omarchy secara manual melalui _Appearance > Themes_ di dalam aplikasinya.

Tema memiliki satu set gambar latar belakang yang bisa kamu pilih menggunakan `Super + Ctrl + W`. Lihat [latar belakang](40-backgrounds.md) untuk menambahkan milikmu sendiri.

_Vintage Machines_ adalah kartunya sendiri di dekat bagian akhir. Tekan `Enter` untuk membukanya dan pilih dari _Omarchy 95_, _Omadore 64_, _Omiga Workbench_, _Omac OS 9_ dan _Omac OS X_, yang mengubah seluruh desktop menjadi komputer lain, dengan ikon, penunjuk, titlebar, bar, screensaver dan layar kuncinya sendiri. `Escape` untuk kembali.

Kartu terakhir, _More themes_, membuka tema-tema buatan komunitas di [themes.omarchy.org](https://themes.omarchy.org). Ketik untuk mencari, dan tekan `Enter` untuk menginstal tema yang sudah kamu pilih dan beralih ke tema tersebut. _Appearance > Theme > Update_ mengambil versi terbarunya. Kamu juga bisa [membuat tema sendiri](43-making-your-own-theme.md).

### Kursor mouse

Buka _Appearance > Cursors > Choose_ untuk mempratinjau set-setnya dalam warnamu saat ini. **Kite**, defaultnya, memiliki penunjuk terlipat dan cincin berputar. **Arcade** memadukan tepi berjenjang dan jam pasir piksel dengan ikon Arcade. **Monolith** adalah yang kalem: baji tanpa ekor, tepi lurus dan sudut keras di seluruhnya, serta cincin balok untuk menunggu. Ketiganya mengikuti warnamu saat kamu mengganti tema. Pilih **Adwaita** untuk kembali ke kursor standar.

Tema kursor yang kamu instal sendiri, dari sebuah paket atau ke `~/.local/share/icons`, muncul di pemilih yang sama dengan pratinjaunya sendiri. Tema-tema itu mempertahankan warnanya sendiri.

Kamu juga bisa menjalankan `omarchy cursors list`, `omarchy cursors current` dan `omarchy cursors set Kite`. Instal sebuah set dari repositori Git melalui _Appearance > Cursors > Install_ atau dengan `omarchy cursors install <git-url>`. Untuk menghapusnya, gunakan _Appearance > Cursors > Remove_ atau `omarchy cursors remove <name>`. Menghapus set yang aktif akan mengembalikan Kite.

Penunjuk desktop berubah seketika. Jika sebuah jendela masih menampilkan penunjuk sebelumnya, keluar dan buka kembali aplikasinya dari peluncur. Aplikasi Qt, Electron, XWayland dan Flatpak bisa mempertahankan kursor yang dimuatnya saat startup. Terminal yang sudah kamu buka bisa meneruskan pilihan sebelumnya ke proses turunannya.

### Ikon aplikasi

Ikon-ikon di peluncur aplikasi dan dock digambar dalam warna tema kamu, jadi ikon-ikon itu ikut berubah bersamanya. Ikon-ikon itu berasal dari sebuah set ikon, yang kamu pilih terpisah dari tema melalui _Appearance > Icons > Choose_, dari pratinjau setiap set, dengan cara yang sama seperti kamu memilih tema:

- _Papercraft_ adalah defaultnya: semua yang terinstal, digambar dalam satu gaya. Aplikasi yang dikenal dari logonya, seperti Chrome, HEY, atau YouTube, mempertahankan bentuknya dan mengambil warna tema.
- _Arcade_ menggambar aplikasi yang sama sebagai seni piksel 8-bit, seperti yang dilakukan konsol game lama.
- _Original_ menampilkan setiap aplikasi dengan ikon yang diberikan pembuatnya.

#### Menginstal dan membuat set ikon

Kamu bisa menginstal set ikon buatan orang lain dengan _Appearance > Icons > Install_ (atau `omarchy icons install <git url>`), dan menghapusnya lagi melalui _Appearance > Icons > Remove_. _Appearance > Icons > Update_ mengambil versi terbaru dari set-set yang sudah kamu instal.

Untuk membuat milikmu sendiri, taruh ikon-ikonmu di `~/.config/omarchy/icons/<name>/`, satu file per aplikasi, dinamai sesuai baris `Icon=` pada file `.desktop` aplikasi tersebut (entri peluncurnya):

- File yang berakhiran `.svg` ditampilkan apa adanya.
- File yang berakhiran `.svg.tpl` digambar dalam warna tema: tulis `{{ icon_main }}`, `{{ icon_mark }}`, `{{ icon_paper }}`, `{{ icon_body }}`, `{{ icon_edge }}`, `{{ icon_ink }}`, `{{ icon_shadow }}`, `{{ icon_red }}` atau `{{ icon_orange }}` di tempat sebuah warna berada.
- Tambahkan `preview.png` untuk menampilkan set kamu di pemilih. Tanpa itu, Omarchy menggambar pratinjau dari ikon-ikonmu.

Set default di `/usr/share/omarchy/icons/papercraft/` adalah tempat yang bagus untuk memulai. Untuk mengubah satu ikon saja dari set default, taruh versimu di `~/.config/omarchy/icons/papercraft/`.

### Boot dan login

Layar yang meminta kata sandi drive kamu saat komputer menyala, dan layar login, juga mengikuti tema. Setiap kali kamu mengganti tema, keduanya mengambil latar belakang, teks, aksen, dan warna merahnya, serta gambarnya sendiri sebagai pengganti logo Omarchy jika ada, jadi tidak ada desain buka kunci terpisah yang perlu dipilih. Sebuah tema juga bisa memiliki gambar untuk layar shutdown. Di Mac Apple Silicon, layar kata sandi drive tetap mempertahankan tampilan default Omarchy apa pun temanya.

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

 ![bound](../themes/bound/preview.png)
_Bound_
