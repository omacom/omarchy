# Tema

Tema menetapkan warna dan latar belakang seluruh sistem sekali gus. Omarchy dilengkapi dengan tiga puluh tema yang cantik. Anda boleh memilih antaranya melalui _Penampilan > Tema > Pilih_ dalam menu Omarchy (`Super + Space`) atau terus ke pemilih tema menggunakan `Super + Ctrl + T`.

Setiap tema menggayakan desktop, terminal, Neovim, Activity Monitor (btop), pelayar anda (Chrome, Chromium, Edge atau Brave), dan seluruh shell Omarchy: bar atas, menu, pemberitahuan, popup kelantangan dan kecerahan, serta skrin kunci. Untuk Obsidian, anda mesti memilih tema Omarchy secara manual melalui _Penampilan > Tema_ di dalam aplikasi tersebut.

Tema mempunyai satu set imej latar belakang yang boleh anda pilih antaranya menggunakan `Super + Ctrl + W`. Lihat [latar belakang](40-backgrounds.md) untuk menambah latar belakang anda sendiri.

_Vintage Machines_ ialah kad tersendiri berhampiran penghujung. Tekan `Enter` untuk membukanya dan pilih daripada _Omarchy 95_, _Omadore 64_, _Omiga Workbench_, _Omac OS 9_ dan _Omac OS X_, yang mengubah seluruh desktop menjadi komputer lain, dengan ikon, penuding, bar tajuk, bar, penyelamat skrin dan skrin kuncinya sendiri. `Escape` membawa anda kembali.

Kad terakhir, _More themes_, membuka tema buatan komuniti di [themes.omarchy.org](https://themes.omarchy.org). Taip untuk mencari, dan tekan `Enter` untuk memasang tema yang telah anda pilih dan beralih kepadanya. _Penampilan > Tema > Kemas Kini_ mendapatkan versi terbaharu mereka. Anda juga boleh [membuat tema anda sendiri](43-making-your-own-theme.md).

### Kursor tetikus

Buka _Penampilan > Kursor > Pilih_ untuk mempratonton set dalam warna semasa anda. **Kite**, yang lalai, mempunyai penuding berlipat dan gegelang berputar. **Arcade** menggabungkan tepi berlangkah dan jam pasir piksel dengan ikon Arcade. **Monolith** yang bersahaja: baji tanpa ekor, tepi lurus dan bucu keras di seluruhnya, serta gegelang blok untuk menunggu. Ketiga-tiganya mengikut warna anda apabila anda menukar tema. Pilih **Adwaita** untuk kembali kepada kursor standard.

Tema kursor yang anda pasang sendiri, daripada pakej atau ke dalam `~/.local/share/icons`, akan muncul dalam pemilih yang sama dengan pratontonnya sendiri. Tema tersebut mengekalkan warnanya sendiri.

Anda juga boleh menjalankan `omarchy cursors list`, `omarchy cursors current` dan `omarchy cursors set Kite`. Pasang satu set daripada repositori Git di bawah _Penampilan > Kursor > Pasang_ atau dengan `omarchy cursors install <git-url>`. Untuk mengalih keluar satu set, gunakan _Penampilan > Kursor > Alih Keluar_ atau `omarchy cursors remove <name>`. Mengalih keluar set yang aktif akan membawa kembali Kite.

Pening desktop berubah serta-merta. Jika tetingkap masih menunjukkan penuding sebelumnya, keluar dan buka semula aplikasi daripada pelancar. Aplikasi Qt, Electron, XWayland dan Flatpak boleh mengekalkan kursor yang dimuatkan semasa permulaan. Terminal yang sudah anda buka boleh meneruskan pilihan sebelumnya kepada proses anaknya.

### Ikon aplikasi

Ikon dalam pelancar aplikasi dan dok dilukis dalam warna tema anda, jadi ikon tersebut berubah bersama tema. Ikon tersebut berasal daripada satu set ikon, yang anda pilih secara berasingan daripada tema di bawah _Penampilan > Ikon > Pilih_, daripada pratonton setiap set, dengan cara yang sama anda memilih tema:

- _Papercraft_ ialah yang lalai: semua yang dipasang, dilukis dalam satu gaya. Aplikasi yang dikenali melalui logonya, seperti Chrome, HEY, atau YouTube, mengekalkan bentuknya dan mengambil warna tema.
- _Arcade_ melukis aplikasi yang sama sebagai seni piksel 8-bit, seperti yang dilakukan oleh konsol permainan lama.
- _Cutout_ melukisnya sebagai cetakan potongan tangan yang berani dengan tepi kertas. Inilah set yang disertakan dengan _Bound_.
- _Original_ menunjukkan setiap aplikasi dengan ikon yang diberikan oleh pembuatnya.

#### Memasang dan membuat set ikon

Anda boleh memasang set ikon buatan orang lain dengan _Penampilan > Ikon > Pasang_ (atau `omarchy icons install <git url>`), dan mengalih keluarnya semula di bawah _Penampilan > Ikon > Alih Keluar_. _Penampilan > Ikon > Kemas Kini_ mengambil versi terkini set yang telah anda pasang.

Untuk membuat set anda sendiri, letakkan ikon anda dalam `~/.config/omarchy/icons/<name>/`, satu fail bagi setiap aplikasi, dinamakan mengikut baris `Icon=` pada fail `.desktop` aplikasi tersebut (entri pelancarnya):

- Fail yang berakhir dengan `.svg` ditunjukkan seperti sedia ada.
- Fail yang berakhir dengan `.svg.tpl` dilukis dalam warna tema: tulis `{{ icon_main }}`, `{{ icon_mark }}`, `{{ icon_paper }}`, `{{ icon_body }}`, `{{ icon_edge }}`, `{{ icon_ink }}`, `{{ icon_shadow }}`, `{{ icon_red }}` atau `{{ icon_orange }}` di tempat warna sepatutnya diletakkan.
- Tambah `preview.png` untuk menunjukkan set anda dalam pemilih. Tanpa fail tersebut, Omarchy akan melukis pratonton daripada ikon anda.

Set lalai dalam `/usr/share/omarchy/icons/papercraft/` ialah tempat yang baik untuk bermula. Untuk menukar satu ikon daripada set lalai, letakkan versi anda dalam `~/.config/omarchy/icons/papercraft/`.

### But dan log masuk

Skrin yang meminta kata laluan pemacu anda apabila komputer dimulakan, dan skrin log masuk, turut mengikut tema. Setiap kali anda menukar tema, skrin tersebut akan mengambil warna latar belakang, teks, aksen dan merahnya, serta gambarnya sendiri menggantikan logo Omarchy jika ada, jadi tiada reka bentuk buka kunci berasingan untuk dipilih. Tema juga boleh mempunyai gambar untuk skrin penutupan. Pada Mac Apple Silicon, skrin kata laluan pemacu mengekalkan rupa lalai Omarchy walau apa pun temanya.

![Skrin kata laluan pemacu dalam tiga tema, setiap satu dengan logo Omarchy dan medan kata laluan dalam warna tema tersebut](images/themes-login.webp)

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
