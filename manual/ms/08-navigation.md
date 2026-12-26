# Tetingkap & Ruang Kerja

Omarchy ialah desktop berjubin: tetingkap menyusun dirinya untuk memenuhi skrin dan bukannya bertindih, dan anda bergerak antaranya, dan antara ruang kerja (desktop maya), dari papan kekunci. Segala-galanya dalam Omarchy berlaku melalui papan kekunci. _SEMUANYA!_

Apabila sistem mula-mula dimulakan, anda mendapat ruang kerja kosong dengan bar atas dan dok, dan anda boleh mengklik aplikasi dalam dok atau logo Omarchy dalam bar atas. Tetapi cara pantas ialah menekan `Super + Space` untuk mendedahkan menu Omarchy, dan dari sini anda boleh melakukan hampir segala-galanya.

![Ruang kerja kosong dengan bar atas di atas dan dok aplikasi yang disemat di bawah](images/navigation-dock.webp)

Tetapi menu Omarchy pun tidak dimaksudkan sebagai cara utama untuk mengendalikan sistem pada kebanyakan masa. Anda boleh jadi lebih pantas daripada itu! Semua aplikasi paling penting diikat terus kepada kekunci pintas individu. Anda memulakan terminal dengan `Super + Return` dan pelayar dengan `Super + Shift + Return`. Cuba lakukan satu demi satu, dan anda akan melihat keajaiban penjubinan Hyprland beraksi:

![Pelayar dan terminal dijubinkan bersebelahan](images/navigation-browser-terminal.webp)

Anda kemudian boleh menekan `Super + J` untuk menyusunnya di atas satu sama lain dan bukannya bersebelahan:

![Pelayar disusun di atas terminal](images/navigation-stacked.webp)

Tekan `Super + J` sekali lagi untuk mengembalikannya ke kedudukan bersebelahan. Kemudian cuba `Super + Shift + Arrow Right` semasa berada dalam pelayar untuk menukar tetingkap.

Sekarang cuba `Super + Shift + T` untuk memulakan Activity Monitor. Itu akan muncul sebagai tetingkap terapung, dengan bar tajuk untuk menyeretnya dan butang untuk meminimumkan, memaksimumkan, menjubinkan, dan menutupnya. Setiap tetingkap terapung mendapatnya, di mana-mana pun ia berada. Anda boleh menjubinkannya menggunakan butang jubinnya atau `Super + T` (dan menekan itu sekali lagi untuk menjadikannya terapung semula, kerana tetingkap berjubin tiada bar tajuk). Sekarang tekan `Super + Shift + F` untuk membuka pengurus fail. Anda akan mendapat persediaan empat penjuru yang kemas:

![Empat tetingkap berjubin: pelayar, terminal, activity monitor, dan pengurus fail](images/navigation-fourway-tiling.webp)

### Berpindah ke sana ke mari

Inilah kekunci pintas yang akan anda gunakan sepanjang hari. Senarai penuh ada dalam [kekunci pintas](10-hotkeys.md), dan `Super + K` menunjukkannya pada skrin.

| Kekunci pintas | Fungsi |
| --- | --- |
| `Super + Arrow` | Alihkan fokus ke tetingkap dalam arah itu. Kursor bergerak ke tengahnya, dan di pinggir skrin, fokus diteruskan ke monitor di sebelah itu |
| `Super + Shift + Arrow` | Tukar tetingkap dengan tetingkap dalam arah itu |
| `Super + 2` | Pergi ke ruang kerja kedua |
| `Super + Shift + 2` | Alihkan tetingkap berfokus ke ruang kerja kedua (`Super + Shift + 1` mengalihkannya kembali) |
| `Super + Shift + Alt + 2` | Alihkan tetingkap berfokus ke ruang kerja kedua tanpa beralih kepadanya |
| `Super + W` atau `Super + Q` | Tutup tetingkap |
| `Ctrl + Alt + Delete` | Tutup semua tetingkap |
| `Super + F` | Skrin penuh |
| `Super + Alt + F` | Lebar penuh, mengekalkan bar atas |
| `Super + Ctrl + F` | Skrin penuh dalam tetingkap (bagus untuk YouTube!) |

Jika anda menahan `Super` dan menggunakan tetikus untuk mengklik pada tetingkap, anda akan dapat menyusun semula di mana ia duduk. Jika anda menahan `Super` dan menggunakan butang kanan pada tetikus, anda boleh mengubah saiz tetingkap dengan bebas.

### Lebih daripada satu monitor

Dengan lebih daripada satu monitor, setiap monitor mempunyai ruang kerja 1 hingga 10 sendiri, dan bar atas setiap monitor menunjukkan ruang kerjanya sendiri dan yang sedang dipaparkannya.

- `Super + 2` pergi ke ruang kerja kedua monitor yang anda berada.
- `Super + Tab` berkitar melalui ruang kerja pada monitor yang anda berada.
- `Super + Shift + Ctrl + Arrows` mengalihkan tetingkap yang anda berada ke monitor dalam arah itu, ke ruang kerja yang sedang dipaparkannya.
- `Super + Shift + Alt + Arrows` mengalihkan ruang kerja yang anda berada ke monitor dalam arah itu, di mana ia mengambil nombor yang sama jika ia kosong.

Monitor mengekalkan ruang kerjanya apabila anda mencabutnya: ruang kerja itu menyertai ruang kerja skrin lain, dinomborkan selepas yang sedia ada padanya, dan kembali di bawah nombor lamanya apabila monitor kembali.

### Susun atur dwindle lwn menatal

Susun atur lalai Omarchy dipanggil dwindle. Ia mengekalkan semua tetingkap yang anda buka pada satu ruang kerja kelihatan pada setiap masa, walaupun ia terpaksa mengecilkannya.

![Susun atur dwindle dengan tiga tetingkap berkongsi satu ruang kerja](images/navigation-dwindle-layout.webp)

Tetapi anda juga boleh memilih untuk menukar ruang kerja menjadi susun atur menatal di mana tetingkap disusun bersebelahan, melepasi pinggir paparan yang kelihatan. Atau anda boleh menjadikannya terapung, di mana tetingkap bertindih dengan bebas dan anda meletakkannya sendiri.

![Susun atur menatal dengan dua tetingkap setinggi penuh dan notis bahawa susun atur ruang kerja ditetapkan kepada menatal](images/navigation-scrolling-layout.webp)

Menekan `Super + L` menjadikan satu ruang kerja terapung, menekannya sekali lagi menjadikannya menatal, dan tekanan ketiga mengembalikannya kepada dwindle. `Super + Alt + L` melalui mereka ke arah sebaliknya.

Bar atas menandakan ruang kerja yang anda berada dengan susun aturnya: segi empat sama untuk dwindle, segi tiga untuk terapung, dan bulatan untuk menatal. Mengklik tanda itu juga berkitar susun atur, begitu juga kekunci paparan pada komputer riba yang mempunyainya.

Pilihan adalah mengikut ruang kerja, dan ia kekal. Jadi anda boleh mengekalkan ruang kerja 1 pada dwindle untuk melayari dan ruang kerja 2 pada menatal untuk kod, dan mereka akan kembali seperti itu selepas dimulakan semula.

Tetingkap yang terapung juga (yang anda keluarkan dengan `Super + T`, atau aplikasi yang sentiasa dibuka terapung) kekal terapung apabila ruang kerja kembali kepada penjubinan.

### Susun atur lalai

Ruang kerja baharu, dan mana-mana yang belum anda berikan susun atur sendiri dengan `Super + L`, menggunakan susun atur lalai. Pilihnya di bawah _Penampilan > Susun Atur Ruang Kerja_: Berjubin, Terapung, atau Menatal. `omarchy hyprland workspace layout default scrolling` menetapkannya dari terminal.

Menukar lalai menetapkan semula setiap ruang kerja tanpa tetingkap kepadanya, manakala yang mempunyai tetingkap padanya mengekalkan susun atur yang dimilikinya. Tetingkap yang diminimumkan ke dok masih dikira sebagai tetingkap pada ruang kerja yang ditinggalkannya.

### Ruang kerja terapung

Ruang kerja terapung berfungsi seperti desktop tradisional: tetingkap bertindih, dan anda mengalih dan mengsaizkannya sendiri. Setiap tetingkap mendapat bar tajuk dalam warna tema anda, dengan butang untuk meminimumkan, memaksimumkan, menjubinkan, dan menutup.

![Ruang kerja terapung dengan tetingkap bertindih, setiap satu dengan bar tajuk dan butang minimumkan, maksimumkan, jubinkan, dan tutup](images/navigation-floating-workspace.webp)

- Klik tetingkap untuk membawanya ke hadapan.
- Ubah saiznya dari mana-mana pinggir atau sudut.
- Klik dua kali bar tajuk untuk memaksimumkan tetingkap sambil mengekalkan bar atas kelihatan, dan sekali lagi untuk mendapatkan saiz lamanya kembali.
- `Super + M` meminimumkan tetingkap berfokus juga. Tetingkap yang diminimumkan menunggu dalam dok; klik aplikasinya untuk membawanya kembali.

Chrome dan pelayar berasaskan Chromium lain mendapat bar tajuk yang sama, kerana Omarchy menetapkannya untuk menggunakan bar tajuk sistem. Pelayar yang anda tukar kembali kepada bingkainya sendiri melangkau bar tajuk dan menggunakan pengepalanya sendiri sebaliknya; `Super + Alt + F` memaksimumkannya, dan `Super + M` meminimumkannya.

### Dok

Setiap ruang kerja mempunyai dok, dengan aplikasi yang anda semat, semua yang sedang berjalan, dan butang aplikasi yang membuka grid setiap aplikasi. `Super + Alt + Space` dan _Aplikasi_ dalam menu Omarchy juga membuka grid itu. Dok kekal keluar semasa ruang kerja kosong, dan sebaik sahaja ruang kerja mempunyai tetingkap ia bersembunyi sehingga penunjuk mencapai pinggirnya. Tetingkap skrin penuh menyembunyikannya sama sekali.

![Dok ditunjukkan di atas dua tetingkap berjubin, pengurus fail dan Neovim](images/navigation-dock-windows.webp)

![Grid aplikasi dengan medan carian dan ikon untuk setiap aplikasi yang dipasang](images/navigation-apps-grid.webp)

| Buat ini | Untuk |
| --- | --- |
| Klik aplikasi | Bukanya, atau bawa tetingkapnya ke hadapan. Klik sekali lagi untuk berkitar melalui tetingkapnya |
| Klik tengah aplikasi | Buka tetingkap baharu |
| Klik kanan aplikasi | Kekalkannya dalam dok, keluarkannya, atau tutupnya |
| Seret ikon di sepanjang dok | Alihkannya. Menyeret aplikasi yang berjalan masuk di antara yang lain mengekalkannya di sana |
| Seret butang aplikasi ke arah pinggir skrin yang lain | Alihkan dok ke sana |
| Klik kanan butang aplikasi | Tetapkan _Kedudukan_, _Susun Atur_, _Keterlihatan_, dan _Latar Belakang_ |
| Klik kanan aplikasi pada grid, atau tekan `Delete` | Nyahpasangnya |

Beberapa aplikasi menjawab klik secara berbeza. Files hanya membawa kembali tetingkap dari ruang kerja yang anda berada dan sebaliknya membuka yang baharu. Terminal dan Agent sentiasa memulakan tetingkap lain, walaupun tetingkap yang diminimumkan kembali dahulu. Aplikasi yang anda kekalkan dalam dok menjadi pudar semasa ia tidak berjalan.

Menu butang aplikasi, _Penampilan_ dalam menu Omarchy, dan arahan dalam terminal semuanya menukar tetapan yang sama:

| Tetapan | Apa fungsinya | Dalam menu Omarchy | Dari terminal |
| --- | --- | --- | --- |
| _Kedudukan_ | Memilih pinggir skrin tempat dok duduk | _Penampilan > Dok > Kedudukan_ | `omarchy dock position left` |
| _Susun Atur_ | Menetapkan [susun atur lalai](#the-default-layout) | _Penampilan > Susun Atur Ruang Kerja_ | `omarchy hyprland workspace layout default scrolling` |
| _Keterlihatan_ | Mengekalkan dok sentiasa hidup, meminta aplikasi pertama menyembunyikannya, atau mengekalkannya sentiasa tersembunyi | _Penampilan > Dok > Keterlihatan_ | `omarchy dock visibility always` |
| _Latar Belakang_ | Mengekalkan ikon _Glassy_ atau _Clear_ sentiasa | _Penampilan > Dok > Latar Belakang_ | `omarchy dock background glassy` |

Melainkan anda menetapkan latar belakang, ikon berdiri kosong pada ruang kerja kosong, dan pada para berkaca yang mengaburkan apa sahaja di belakangnya sebaik sahaja ruang kerja mempunyai tetingkap.

Untuk mematikan dok, gunakan _Penampilan > Dok > Keterlihatan > Nyahaktifkan_ atau `omarchy dock visibility off`.

### Ikon desktop

Desktop kosong seperti asalnya. _Penampilan > Ikon Desktop_ meletakkan ikon di sebelah kiri atau kanan desktop, untuk komputer anda, folder rumah, dokumen, cakera, rangkaian, pelayar, terminal, tetapan dan tong sampah. Klik dua kali satu untuk membukanya.

Untuk mempunyai hanya sebahagian daripadanya, namakan yang anda mahu, mengikut susunan:

```bash
omarchy desktop icons left home documents trash
omarchy desktop icons off
```

### Mengumpulkan tetingkap

Kumpulan ialah beberapa tetingkap yang berkongsi satu jubin, seperti tab. Anda mengumpulkan tetingkap menggunakan `Super + G`. Sebaik sahaja anda berada dalam kumpulan, setiap tetingkap yang anda mulakan semasa itu aktif akan tergolong dalam kumpulan. Anda boleh bergerak antara tetingkap terkumpul ini menggunakan `Super + Ctrl + Arrow Left/Right` atau `Super + Alt + 1/2/3/4` untuk pergi terus kepada tetingkap terkumpul mengikut susunan.

Anda boleh mengalihkan tetingkap keluar daripada pengumpulan dengan `Super + Alt + G` atau membongkar seluruh kumpulan dengan menekan `Super + G` sekali lagi. Akhir sekali, anda boleh mengalihkan tetingkap di luar kumpulan masuk ke dalamnya dengan `Super + Alt + Arrows`.

### Mengeluarkan tetingkap

Anda boleh mengeluarkan tetingkap daripada peruntukan ruang kerjanya dengan `Super + O`. Itu akan menyematnya sebagai tetingkap terapung yang mengikuti anda ke mana-mana ruang kerja yang anda pergi. Bagus untuk pemain video dan seumpamanya.

![Activity monitor dikeluarkan dan terapung di atas dua tetingkap berjubin](images/navigation-popped-window.webp)

### Ruang kerja scratchpad

Terdapat ruang kerja scratchpad khas bersaiz penuh yang menindih mana-mana ruang kerja yang anda sedang berada. Anda mengakses apa yang ada padanya menggunakan `Super + S`, dan anda meletakkan tetingkap di sana menggunakan `Super + Alt + S`.

Ia berfungsi dengan baik untuk kawalan atau terminal yang anda mahu berinteraksi dengan cepat tanpa meninggalkan ruang kerja semasa.

### Konsol Quake

Akhir sekali, terdapat konsol Quake separuh tinggi yang jatuh ke bawah di atas mana-mana ruang kerja yang anda sedang berada. Togolnya dengan `Super + the key above Tab` (grave pada susun atur US), dan letakkan tetingkap di sana menggunakan `Super + Shift + the key above Tab`.

Kali pertama ia dibuka, ia memulakan [ejen](32-ai.md) lalai anda, atau meminta anda memilih satu jika anda belum memilih satu lagi. Semasa konsol memegang satu tetingkap, ia jatuh ke bawah sebagai panel berpusat dan bukannya merentangi skrin. Letakkan aplikasi kedua padanya dan ia kembali kepada lebar penuh, supaya kedua-duanya mempunyai ruang untuk duduk bersebelahan.

Untuk mengalihkan tetingkap keluar sama ada daripada scratchpad atau konsol, hantarnya terus ke ruang kerja lain dengan sesuatu seperti `Super + Shift + 1`.

### Perlu sedikit masa untuk membiasakan diri!

Perlu sedikit masa untuk membiasakan diri menavigasi desktop anda seperti ini, tetapi sebaik sahaja anda melakukannya, sukar untuk kembali kepada pengalaman desktop tradisional yang dipacu tetikus!
