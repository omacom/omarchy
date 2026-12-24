# Tema

Tema mengatur warna dan latar belakang seluruh sistem sekaligus. Omarchy dilengkapi dua puluh tiga tema yang indah. Anda dapat memilih di antaranya melalui _Tampilan > Tema_ di menu Omarchy (`Super + Space`) atau langsung membuka pemilih tema menggunakan `Super + Ctrl + T`.

Setiap tema memberi gaya pada desktop, terminal, Neovim, Activity Monitor (btop), browser Anda (Chrome, Chromium, Edge atau Brave), dan seluruh shell Omarchy: bar atas, menu, notifikasi, popup volume dan kecerahan, serta layar kunci. Untuk Obsidian, Anda harus memilih tema Omarchy secara manual melalui _Tampilan > Tema_ di dalam aplikasi tersebut.

Tema memiliki serangkaian gambar latar belakang yang dapat Anda pilih di antaranya menggunakan `Super + Ctrl + W`. Lihat [latar belakang](40-backgrounds.md) untuk menambahkan latar belakang Anda sendiri.

Anda dapat menemukan lebih banyak tema lagi di [halaman tema tambahan](https://omarchy.org/themes/) atau bahkan [membuat tema Anda sendiri](43-making-your-own-theme.md).

### Kursor mouse

Buka _Tampilan > Kursor_ untuk melihat pratinjau set-set tersebut dalam warna Anda saat ini. **Kite**, set default, memiliki penunjuk terlipat dan cincin yang berputar. **Arcade** memadukan tepi berjenjang dan jam pasir piksel dengan ikon Arcade. Keduanya mengikuti warna Anda saat Anda berganti tema. Pilih **Adwaita** untuk kembali ke kursor standar.

Tema kursor yang Anda instal sendiri, dari sebuah paket atau ke `~/.local/share/icons`, muncul di pemilih yang sama dengan pratinjaunya sendiri. Tema-tema tersebut mempertahankan warnanya sendiri.

Anda juga dapat menjalankan `omarchy cursors list`, `omarchy cursors current` dan `omarchy cursors set Kite`. Instal sebuah set dari repositori Git melalui _Instal > Gaya > Kursor_ atau dengan `omarchy cursors install <git-url>`. Untuk menghapusnya, gunakan _Hapus > Kursor_ atau `omarchy cursors remove <name>`. Menghapus set yang aktif akan mengembalikan Kite.

Penunjuk desktop berubah seketika. Jika sebuah jendela masih menampilkan penunjuk sebelumnya, keluar dan buka kembali aplikasi tersebut dari peluncur. Aplikasi Qt, Electron, XWayland dan Flatpak dapat mempertahankan kursor yang dimuat saat startup. Terminal yang sudah Anda buka dapat meneruskan pilihan sebelumnya ke proses turunannya.

### Ikon aplikasi

Ikon di peluncur aplikasi dan dock digambar dalam warna tema Anda, jadi ikon-ikon tersebut berubah mengikuti tema. Ikon-ikon itu berasal dari sebuah set ikon, yang Anda pilih secara terpisah dari tema melalui _Tampilan > Ikon_, dari pratinjau setiap set, dengan cara yang sama seperti Anda memilih tema:

- _Papercraft_ adalah set default: semua yang terinstal, digambar dalam satu gaya. Aplikasi yang dikenal dari logonya, seperti Chrome, HEY, atau YouTube, mempertahankan bentuknya dan mengambil warna tema.
- _Arcade_ menggambar aplikasi yang sama sebagai seni piksel 8-bit, seperti yang akan dilakukan konsol game lama.
- _Original_ menampilkan setiap aplikasi dengan ikon yang diberikan oleh pembuatnya.

#### Menginstal dan membuat set ikon

Anda dapat menginstal set ikon yang telah dibuat orang lain dengan _Instal > Gaya > Ikon_ (atau `omarchy icons install <git url>`), dan menghapusnya lagi melalui _Hapus > Ikon_. _Perbarui > Ikon Ekstra_ mengambil versi terbaru dari set-set yang telah Anda instal.

Untuk membuat set Anda sendiri, letakkan ikon Anda di `~/.config/omarchy/icons/<name>/`, satu file per aplikasi, dinamai sesuai baris `Icon=` pada file `.desktop` aplikasi tersebut (entri peluncurnya):

- File yang berakhiran `.svg` ditampilkan apa adanya.
- File yang berakhiran `.svg.tpl` digambar dalam warna tema: tulis `{{ icon_main }}`, `{{ icon_mark }}`, `{{ icon_paper }}`, `{{ icon_body }}`, `{{ icon_edge }}`, `{{ icon_ink }}`, `{{ icon_shadow }}`, `{{ icon_red }}` atau `{{ icon_orange }}` di tempat warna seharusnya berada.
- Tambahkan `preview.png` untuk menampilkan set Anda di pemilih. Tanpa file tersebut, Omarchy menggambar pratinjau dari ikon Anda.

Set default di `/usr/share/omarchy/icons/papercraft/` adalah tempat yang baik untuk memulai. Untuk mengubah satu ikon dari set default, letakkan versi Anda di `~/.config/omarchy/icons/papercraft/`.

### Boot dan login

Layar yang meminta kata sandi drive Anda saat komputer menyala, dan layar login, juga mengikuti tema. Setiap kali Anda berganti tema, keduanya mengambil latar belakang, teks, aksen, dan warna merah tema tersebut, jadi tidak ada desain buka kunci terpisah yang perlu dipilih. Di Mac Apple Silicon, layar kata sandi drive mempertahankan tampilan default Omarchy apa pun temanya.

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
