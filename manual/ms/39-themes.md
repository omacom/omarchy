# Tema

Tema menetapkan warna dan latar belakang seluruh sistem sekaligus. Omarchy hadir dengan tiga puluh tema yang cantik. Anda boleh memilih antaranya melalui _Appearance > Theme > Choose_ dalam menu Omarchy (`Super + Space`) atau terus melompat ke pemilih tema menggunakan `Super + Ctrl + T`.

Setiap tema menggayakan desktop, terminal, Neovim, Activity Monitor (btop), pelayar anda (Chrome, Chromium, Edge atau Brave), dan keseluruhan shell Omarchy: bar atas, menu, pemberitahuan, popup kelantangan dan kecerahan, serta skrin kunci. Untuk Obsidian, anda mesti memilih tema Omarchy secara manual melalui _Appearance > Themes_ di dalam aplikasi itu.

Tema mempunyai satu set imej latar belakang yang boleh anda pilih antaranya menggunakan `Super + Ctrl + W`. Lihat [latar belakang](40-backgrounds.md) untuk menambah latar belakang anda sendiri.

_Vintage Machines_ ialah kad tersendiri berhampiran penghujung. Tekan `Enter` untuk membukanya dan pilih daripada _Omarchy 95_, _Omadore 64_, _Omiga Workbench_, _Omac OS 9_ dan _Omac OS X_, yang menukar keseluruhan desktop menjadi komputer lain, dengan ikon, penunjuk, bar tajuk, bar, penyelamat skrin dan skrin kuncinya sendiri. `Escape` kembali ke belakang.

Kad terakhir, _More themes_, membuka tema yang dibuat oleh komuniti di [themes.omarchy.org](https://themes.omarchy.org). Taip untuk mencari, dan tekan `Enter` untuk memasang tema yang telah anda pilih dan bertukar kepadanya. _Appearance > Theme > Update_ mendapatkan versi terbaharu mereka. Anda juga boleh [membuat tema anda sendiri](43-making-your-own-theme.md).

### Kursor tetikus

Buka _Appearance > Cursors > Choose_ untuk mempratonton set dalam warna semasa anda. **Kite**, yang lalai, mempunyai penunjuk berlipat dan cincin berputar. **Arcade** memadankan tepi berlangkah dan jam pasir piksel dengan ikon Arcade. **Monolith** ialah yang serius: baji tanpa ekor, tepi lurus dan bucu keras di seluruhnya, dan cincin blok untuk menunggu. Ketiga-tiganya mengikut warna anda apabila anda menukar tema. Pilih **Adwaita** untuk kembali kepada kursor standard.

Tema kursor yang anda pasang sendiri, daripada pakej atau ke dalam `~/.local/share/icons`, muncul dalam pemilih yang sama dengan pratontonnya sendiri. Ia mengekalkan warnanya sendiri.

Anda juga boleh menjalankan `omarchy cursors list`, `omarchy cursors current` dan `omarchy cursors set Kite`. Pasang satu set daripada repositori Git di bawah _Appearance > Cursors > Install_ atau dengan `omarchy cursors install <git-url>`. Untuk membuangnya, gunakan _Appearance > Cursors > Remove_ atau `omarchy cursors remove <name>`. Membuang set yang aktif akan mengembalikan Kite.

Penunjuk desktop berubah serta-merta. Jika tetingkap masih menunjukkan penunjuk sebelumnya, keluar dan buka semula aplikasi daripada pelancar. Aplikasi Qt, Electron, XWayland dan Flatpak boleh mengekalkan kursor yang dimuatkan semasa permulaan. Terminal yang sudah anda buka boleh menyampaikan pilihan sebelumnya kepada anak-anaknya.

### Ikon aplikasi

Ikon dalam pelancar aplikasi dan dok dilukis dalam warna tema anda, jadi ia berubah bersamanya. Ia berasal daripada set ikon, yang anda pilih secara berasingan daripada tema di bawah _Appearance > Icons > Choose_, daripada pratonton setiap set, dengan cara yang sama seperti anda memilih tema:

- _Papercraft_ ialah lalai: semua yang datang terpasang, dilukis dalam satu gaya. Aplikasi yang dikenali melalui logonya, seperti Chrome, HEY, atau YouTube, mengekalkan bentuknya dan mengambil warna tema.
- _Arcade_ melukis aplikasi yang sama sebagai seni piksel 8-bit, seperti yang dilakukan oleh konsol permainan lama.
- _Original_ menunjukkan setiap aplikasi dengan ikon yang diberikan oleh pembuatnya.

#### Memasang dan membuat set ikon

Anda boleh memasang set ikon yang dibuat oleh orang lain dengan _Appearance > Icons > Install_ (atau `omarchy icons install <git url>`), dan membuangnya semula di bawah _Appearance > Icons > Remove_. _Appearance > Icons > Update_ mengambil versi terkini set yang telah anda pasang.

Untuk membuat set anda sendiri, letakkan ikon anda dalam `~/.config/omarchy/icons/<name>/`, satu fail bagi setiap aplikasi, dinamakan sempena baris `Icon=` dalam fail `.desktop` aplikasi itu (entri pelancarnya):

- Fail yang berakhir dengan `.svg` ditunjukkan sebagaimana adanya.
- Fail yang berakhir dengan `.svg.tpl` dilukis dalam warna tema: tulis `{{ icon_main }}`, `{{ icon_mark }}`, `{{ icon_paper }}`, `{{ icon_body }}`, `{{ icon_edge }}`, `{{ icon_ink }}`, `{{ icon_shadow }}`, `{{ icon_red }}` atau `{{ icon_orange }}` di tempat warna sepatutnya berada.
- Tambahkan `preview.png` untuk menunjukkan set anda dalam pemilih. Tanpanya, Omarchy melukis pratonton daripada ikon anda.

Set lalai dalam `/usr/share/omarchy/icons/papercraft/` ialah tempat yang baik untuk bermula. Untuk menukar satu ikon daripada set lalai, letakkan versi anda dalam `~/.config/omarchy/icons/papercraft/`.

### But dan log masuk

Skrin yang meminta kata laluan pemacu anda apabila komputer dimulakan, dan skrin log masuk, turut mengikut tema. Setiap kali anda menukar tema, ia mengambil latar belakang, teks, warna aksen dan warna merahnya, serta gambarnya sendiri bagi menggantikan logo Omarchy jika ada, jadi tiada reka bentuk buka kunci berasingan untuk dipilih. Tema juga boleh mempunyai gambar untuk skrin penutupan. Pada Mac Apple Silicon, skrin kata laluan pemacu mengekalkan rupa lalai Omarchy walau apa pun temanya.

![Skrin kata laluan pemacu dalam tiga tema, setiap satu dengan logo Omarchy dan medan kata laluan dalam warna tema itu](images/themes-login.webp)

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

 ![giants](../themes/giants/preview.png)
_Giants_
