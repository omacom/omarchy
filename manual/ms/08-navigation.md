# Tetingkap & Ruang Kerja

Omarchy ialah desktop berjubin: tetingkap menyusun diri sendiri untuk memenuhi skrin dan bukannya bertindih, dan anda bergerak antara tetingkap, dan antara ruang kerja (desktop maya), dari papan kekunci. Semuanya dalam Omarchy berlaku melalui papan kekunci. _SEMUANYA!_

Apabila sistem mula-mula dimulakan, anda mendapat ruang kerja kosong dengan bar atas dan dok, dan anda boleh klik aplikasi dalam dok atau logo Omarchy dalam bar atas. Tetapi cara pantasnya ialah menekan `Super + Space` untuk memaparkan menu Omarchy, dan dari sini anda boleh melakukan hampir segala-galanya.

![Ruang kerja kosong dengan bar atas di atas dan dok aplikasi yang disemat di bawah](images/navigation-dock.webp)

Tetapi menu Omarchy bahkan tidak dimaksudkan sebagai cara utama untuk mengendalikan sistem pada kebanyakan masa. Anda boleh jadi lebih pantas daripada itu! Semua aplikasi paling penting diikat terus kepada kekunci pintas individu. Anda memulakan terminal dengan `Super + Return` dan pelayar dengan `Super + Shift + Return`. Cuba lakukan satu demi satu, dan anda akan melihat keajaiban jubin Hyprland beraksi:

![Pelayar dan terminal dijubinkan bersebelahan](images/navigation-browser-terminal.webp)

Anda kemudian boleh menekan `Super + J` untuk menyusunnya bertindih antara satu sama lain dan bukannya bersebelahan:

![Pelayar disusun di atas terminal](images/navigation-stacked.webp)

Tekan `Super + J` sekali lagi untuk mengembalikannya ke kedudukan bersebelahan. Kemudian cuba `Super + Shift + Arrow Right` semasa berada dalam pelayar untuk menukar tetingkap.

Sekarang cuba `Super + Shift + T` untuk memulakan Activity Monitor. Itu akan muncul sebagai tetingkap terapung, dengan bar tajuk untuk menyeretnya dan butang untuk meminimumkan, memaksimumkan, menjubinkan, dan menutupnya. Setiap tetingkap terapung mendapat satu, di mana sahaja ia berada. Anda boleh menjubinkannya menggunakan butang jubinnya atau `Super + T` (dan tekan itu sekali lagi untuk menjadikannya terapung semula, kerana tetingkap berjubin tidak mempunyai bar tajuk). Sekarang tekan `Super + Shift + F` untuk membuka pengurus fail. Anda akan mendapat susunan empat hala yang kemas:

![Empat tetingkap berjubin: pelayar, terminal, monitor aktiviti, dan pengurus fail](images/navigation-fourway-tiling.webp)

### Berpindah-pindah

Ini ialah kekunci pintas yang akan anda gunakan sepanjang hari. Senarai penuh ada dalam [kekunci pintas](10-hotkeys.md), dan `Super + K` menunjukkannya pada skrin.

| Kekunci pintas | Fungsi |
| --- | --- |
| `Super + Arrow` | Alihkan fokus ke tetingkap dalam arah itu. Kursor bergerak ke tengahnya, dan di tepi skrin, fokus diteruskan ke monitor di sebelah itu |
| `Super + Shift + Arrow` | Tukar tetingkap dengan tetingkap dalam arah itu |
| `Super + 2` | Pergi ke ruang kerja kedua |
| `Super + Shift + 2` | Alihkan tetingkap berfokus ke ruang kerja kedua (`Super + Shift + 1` mengalihkannya kembali) |
| `Super + Shift + Alt + 2` | Alihkan tetingkap berfokus ke ruang kerja kedua tanpa beralih kepadanya |
| `Super + W` atau `Super + Q` | Tutup tetingkap |
| `Ctrl + Alt + Delete` | Tutup semua tetingkap |
| `Super + F` | Skrin penuh |
| `Super + Alt + F` | Lebar penuh, mengekalkan bar atas |
| `Super + Ctrl + F` | Skrin penuh dalam tetingkap (bagus untuk YouTube!) |

Jika anda menahan `Super` dan menggunakan tetikus untuk klik pada tetingkap, anda akan dapat menyusun semula kedudukannya. Jika anda menahan `Super` dan menggunakan butang kanan pada tetikus, anda boleh mengubah saiz tetingkap dengan bebas.

### Lebih daripada satu monitor

Dengan lebih daripada satu monitor, setiap monitor mempunyai ruang kerja 1 hingga 10 sendiri, dan bar atas setiap monitor menunjukkan ruang kerjanya sendiri dan ruang kerja yang sedang dipaparkannya.

- `Super + 2` pergi ke ruang kerja kedua monitor yang anda gunakan.
- `Super + Tab` berkitar melalui ruang kerja pada monitor yang anda gunakan.
- `Super + Shift + Ctrl + Arrows` mengalihkan tetingkap yang anda gunakan ke monitor dalam arah itu, ke ruang kerja yang sedang dipaparkannya.
- `Super + Shift + Alt + Arrows` mengalihkan ruang kerja yang anda gunakan ke monitor dalam arah itu, di mana ia mengambil nombor yang sama jika kosong.

Monitor mengekalkan ruang kerjanya apabila anda mencabutnya: ruang kerja itu menyertai skrin lain, dinomborkan selepas ruang kerja yang sudah ada padanya, dan kembali kepada nombor lamanya apabila monitor itu kembali.

### Susun atur dwindle lwn menatal

Susun atur lalai Omarchy dipanggil dwindle. Ia mengekalkan semua tetingkap yang anda buka pada satu ruang kerja kelihatan pada setiap masa, walaupun ia perlu mengecilkannya.

![Susun atur dwindle dengan tiga tetingkap berkongsi satu ruang kerja](images/navigation-dwindle-layout.webp)

Tetapi anda juga boleh memilih untuk menjadikan ruang kerja kepada susun atur menatal di mana tetingkap disusun bersebelahan, melampaui tepi paparan yang kelihatan. Atau anda boleh menjadikannya terapung, di mana tetingkap bertindih dengan bebas dan anda meletakkannya sendiri.

![Susun atur menatal dengan dua tetingkap setinggi penuh dan notis bahawa susun atur ruang kerja ditetapkan kepada menatal](images/navigation-scrolling-layout.webp)

Menekan `Super + L` menjadikan satu ruang kerja terapung, menekannya sekali lagi menjadikannya menatal, dan tekanan ketiga mengembalikannya kepada dwindle. `Super + Alt + L` melaluinya dalam arah sebaliknya.

Bar atas menandakan ruang kerja yang anda gunakan dengan susun aturnya: segi empat sama untuk dwindle, segi tiga untuk terapung, dan bulatan untuk menatal. Mengklik tanda itu juga berkitar melalui susun atur, begitu juga kekunci paparan pada komputer riba yang mempunyainya.

Pilihan adalah mengikut ruang kerja, dan ia kekal. Jadi anda boleh mengekalkan ruang kerja 1 pada dwindle untuk melayari dan ruang kerja 2 pada menatal untuk kod, dan ia akan kembali seperti itu selepas dimulakan semula.

Tetingkap yang memang terapung (yang anda keluarkan dengan `Super + T`, atau aplikasi yang sentiasa dibuka secara terapung) kekal terapung apabila ruang kerja kembali kepada berjubin.

### Susun atur lalai

Ruang kerja baharu, dan mana-mana yang belum anda berikan susun atur sendiri dengan `Super + L`, menggunakan susun atur lalai. Pilihnya di bawah _Penampilan > Susun Atur Ruang Kerja_: Berjubin, Terapung, atau Menatal. `omarchy hyprland workspace layout default scrolling` menetapkannya dari terminal.

Menukar lalai menetapkan semula setiap ruang kerja tanpa tetingkap kepadanya, manakala ruang kerja yang mempunyai tetingkap padanya mengekalkan susun atur yang dimilikinya. Tetingkap yang diminimumkan ke dok masih dikira sebagai tetingkap pada ruang kerja yang ditinggalkannya.

### Ruang kerja terapung

Ruang kerja terapung berfungsi seperti desktop tradisional: tetingkap bertindih, dan anda mengalih serta menentukan saiznya sendiri. Setiap tetingkap mendapat bar tajuk dalam warna tema anda, dengan butang untuk meminimumkan, memaksimumkan, menjubinkan, dan menutup.

![Ruang kerja terapung dengan tetingkap bertindih, setiap satu dengan bar tajuk dan butang minimumkan, maksimumkan, jubinkan, dan tutup](images/navigation-floating-workspace.webp)

- Klik tetingkap untuk membawanya ke hadapan.
- Ubah saiznya dari mana-mana tepi atau sudut.
- Klik dua kali bar tajuk untuk memaksimumkan tetingkap sambil mengekalkan bar atas kelihatan, dan sekali lagi untuk mendapatkan kembali saiz lamanya.
- `Super + M` juga meminimumkan tetingkap berfokus. Tetingkap yang diminimumkan menunggu dalam dok; klik aplikasinya untuk membawanya kembali.

Chrome dan pelayar berasaskan Chromium lain mendapat bar tajuk yang sama, kerana Omarchy menetapkannya untuk menggunakan bar tajuk sistem. Pelayar yang anda tukar kembali kepada bingkainya sendiri melangkau bar tajuk dan menggunakan pengepalanya sendiri sebaliknya; `Super + Alt + F` memaksimumkannya, dan `Super + M` meminimumkannya.

### Dok

Setiap ruang kerja mempunyai dok, dengan aplikasi yang anda semat, semua yang sedang berjalan, dan butang aplikasi yang membuka grid setiap aplikasi. `Super + Alt + Space` dan _Aplikasi_ dalam menu Omarchy juga membuka grid itu. Dok kekal kelihatan semasa ruang kerja kosong, dan sebaik sahaja ruang kerja mempunyai tetingkap ia bersembunyi sehingga penunjuk mencapai tepinya. Tetingkap skrin penuh menyembunyikannya sepenuhnya.

![Dok ditunjukkan di atas dua tetingkap berjubin, pengurus fail dan Neovim](images/navigation-dock-windows.webp)

![Grid aplikasi dengan medan carian dan ikon untuk setiap aplikasi yang dipasang](images/navigation-apps-grid.webp)

| Lakukan ini | Untuk |
| --- | --- |
| Klik aplikasi | Bukanya, atau bawa tetingkapnya ke hadapan. Klik sekali lagi untuk berkitar melalui tetingkapnya |
| Klik tengah aplikasi | Buka tetingkap baharu |
| Klik kanan aplikasi | Kekalkannya dalam dok, keluarkannya, atau tutupnya |
| Seret ikon sepanjang dok | Alihkannya. Menyeret aplikasi yang sedang berjalan masuk antara aplikasi lain mengekalkannya di situ |
| Seret butang aplikasi ke arah tepi skrin yang lain | Alihkan dok ke situ |
| Klik kanan butang aplikasi | Tetapkan _Kedudukan_, _Susun Atur_, _Keterlihatan_, dan _Latar Belakang_ |
| Klik kanan aplikasi pada grid, atau tekan `Delete` | Nyahpasangnya |

Beberapa aplikasi bertindak balas terhadap klik secara berbeza. Files hanya membawa kembali tetingkap dari ruang kerja yang anda gunakan dan sebaliknya membuka tetingkap baharu. Terminal dan Agent sentiasa memulakan tetingkap lain, walaupun tetingkap yang diminimumkan kembali dahulu. Aplikasi yang anda kekalkan dalam dok menjadi pudar semasa ia tidak berjalan.

Menu butang aplikasi, _Penampilan_ dalam menu Omarchy, dan arahan dalam terminal semuanya menukar tetapan yang sama:

| Tetapan | Apa fungsinya | Dalam menu Omarchy | Dari terminal |
| --- | --- | --- | --- |
| _Kedudukan_ | Memilih tepi skrin tempat dok berada | _Penampilan > Dok > Kedudukan_ | `omarchy dock position left` |
| _Susun Atur_ | Menetapkan [susun atur lalai](#the-default-layout) | _Penampilan > Susun Atur Ruang Kerja_ | `omarchy hyprland workspace layout default scrolling` |
| _Keterlihatan_ | Mengekalkan dok sentiasa aktif, menyuruh aplikasi pertama menyembunyikannya, atau mengekalkannya sentiasa tersembunyi | _Penampilan > Dok > Keterlihatan_ | `omarchy dock visibility always` |
| _Latar Belakang_ | Mengekalkan ikon _Glassy_ atau _Clear_ sentiasa | _Penampilan > Dok > Latar Belakang_ | `omarchy dock background glassy` |

Melainkan anda menetapkan latar belakang, ikon berdiri tanpa latar pada ruang kerja kosong, dan pada para berkaca yang mengaburkan apa sahaja di belakangnya sebaik sahaja ruang kerja mempunyai tetingkap.

Untuk mematikan dok, gunakan _Penampilan > Dok > Keterlihatan > Lumpuhkan_ atau `omarchy dock visibility off`.

### Ikon desktop

Desktop kosong seperti asalnya. _Penampilan > Ikon Desktop_ meletakkan ikon di sebelah kiri atau kanan desktop, untuk komputer anda, folder rumah, dokumen, cakera, rangkaian, pelayar, terminal, tetapan dan sampah. Klik dua kali satu ikon untuk membukanya.

Untuk mempunyai hanya sebahagian daripadanya, namakan yang anda mahu, mengikut urutan:

```bash
omarchy desktop icons left home documents trash
omarchy desktop icons off
```

### Mengumpulkan tetingkap

Kumpulan ialah beberapa tetingkap yang berkongsi satu jubin, seperti tab. Anda mengumpulkan tetingkap menggunakan `Super + G`. Sebaik sahaja anda berada dalam kumpulan, setiap tetingkap yang anda mulakan semasa kumpulan itu aktif akan menjadi sebahagian daripada kumpulan. Anda boleh bergerak antara tetingkap berkumpulan ini menggunakan `Super + Ctrl + Arrow Left/Right` atau `Super + Alt + 1/2/3/4` untuk pergi terus kepada tetingkap berkumpulan mengikut urutan.

Anda boleh mengalihkan tetingkap keluar daripada kumpulan dengan `Super + Alt + G` atau membongkar keseluruhan kumpulan dengan menekan `Super + G` sekali lagi. Akhir sekali, anda boleh mengalihkan tetingkap di luar kumpulan masuk ke dalamnya dengan `Super + Alt + Arrows`.

### Mengeluarkan tetingkap

Anda boleh mengeluarkan tetingkap daripada peruntukan ruang kerjanya dengan `Super + O`. Itu akan menyematnya sebagai tetingkap terapung yang mengikuti anda ke mana-mana ruang kerja yang anda pergi. Hebat untuk pemain video dan sebagainya.

![Monitor aktiviti dikeluarkan dan terapung di atas dua tetingkap berjubin](images/navigation-popped-window.webp)

### Ruang kerja scratchpad

Terdapat ruang kerja scratchpad khas bersaiz penuh yang melapisi mana-mana ruang kerja yang anda gunakan sekarang. Anda mengakses apa yang ada padanya menggunakan `Super + S`, dan anda meletakkan tetingkap di situ menggunakan `Super + Alt + S`.

Ia berfungsi dengan baik untuk kawalan atau terminal yang anda mahu gunakan dengan cepat tanpa meninggalkan ruang kerja semasa.

### Konsol Quake

Akhir sekali, terdapat konsol Quake setengah ketinggian yang jatuh ke bawah di atas mana-mana ruang kerja yang anda gunakan sekarang. Togolnya dengan `Super + the key above Tab` (grave pada susun atur US), dan letakkan tetingkap di situ menggunakan `Super + Shift + the key above Tab`.

Kali pertama ia dibuka, ia memulakan terminal. Jika anda lebih suka [ejen](32-ai.md) lalai anda di situ, pilihnya di bawah _Persediaan > Papan Kekunci > Qconsole_. Mesin yang dipasang sebelum tetapan ini wujud kekal pada ejen sehingga anda menukarnya.

Semasa konsol memegang satu tetingkap, ia jatuh sebagai panel berpusat dan bukannya merentangi skrin. Letakkan aplikasi kedua padanya dan ia kembali kepada lebar penuh, supaya kedua-duanya mempunyai ruang untuk duduk bersebelahan.

Untuk mengalihkan tetingkap keluar daripada sama ada scratchpad atau konsol, hantarnya terus ke ruang kerja lain dengan sesuatu seperti `Super + Shift + 1`.

### Ia mengambil masa untuk membiasakan diri!

Ia mengambil sedikit masa untuk membiasakan diri menavigasi desktop anda seperti ini, tetapi sebaik sahaja anda biasa, sukar untuk kembali kepada pengalaman desktop tradisional yang dipacu tetikus!
