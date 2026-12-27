# Tetingkap & Ruang Kerja

Omarchy ialah desktop berjubin: tetingkap menyusun diri untuk memenuhi skrin dan bukannya bertindih, dan anda bergerak antara tetingkap, dan antara ruang kerja (desktop maya), dari papan kekunci. Semuanya dalam Omarchy berlaku melalui papan kekunci. _SEMUANYA!_

Apabila sistem mula-mula dimulakan, anda mendapat ruang kerja kosong dengan bar atas dan dok, dan anda boleh klik aplikasi dalam dok atau logo Omarchy di bar atas. Tetapi cara pantasnya ialah tekan `Super + Space` untuk mendedahkan menu Omarchy, dan dari sini anda boleh melakukan hampir semuanya.

![Ruang kerja kosong dengan bar atas di atas dan dok aplikasi tersemat di bawah](images/navigation-dock.webp)

Tetapi menu Omarchy pun bukan bertujuan menjadi cara utama untuk mengendalikan sistem pada kebanyakan masa. Anda boleh jadi lebih pantas daripada itu! Semua aplikasi paling penting diikat terus kepada kekunci pintas individu. Anda memulakan terminal dengan `Super + Return` dan pelayar dengan `Super + Shift + Return`. Cuba lakukan satu demi satu, dan anda akan melihat keajaiban penjubinan Hyprland beraksi:

![Pelayar dan terminal berjubin bersebelahan](images/navigation-browser-terminal.webp)

Anda kemudian boleh tekan `Super + J` untuk menyusunnya bertindih di atas satu sama lain dan bukannya bersebelahan:

![Pelayar tersusun di atas terminal](images/navigation-stacked.webp)

Tekan `Super + J` sekali lagi untuk mengembalikannya ke kedudukan bersebelahan. Kemudian cuba `Super + Shift + Arrow Right` semasa berada dalam pelayar untuk menukar tetingkap.

Sekarang cuba `Super + Shift + T` untuk memulakan Activity Monitor. Itu akan muncul sebagai tetingkap terapung, dengan bar tajuk untuk menyeretnya dan butang untuk meminimumkan, memaksimumkan, menjubin, dan menutupnya. Setiap tetingkap terapung mendapatnya, di mana-mana sahaja ia berada. Anda boleh menjubinnya menggunakan butang jubinnya atau `Super + T` (dan tekan itu sekali lagi untuk menjadikannya terapung semula, kerana tetingkap berjubin tiada bar tajuk). Sekarang tekan `Super + Shift + F` untuk membuka pengurus fail. Anda akan mendapat susunan empat hala yang kemas:

![Empat tetingkap berjubin: pelayar, terminal, activity monitor, dan pengurus fail](images/navigation-fourway-tiling.webp)

### Bergerak ke sana ke mari

Ini ialah kekunci pintas yang akan anda gunakan sepanjang hari. Senarai penuh ada dalam [kekunci pintas](10-hotkeys.md), dan `Super + K` menunjukkannya pada skrin.

| Kekunci Pintas | Fungsi |
| --- | --- |
| `Super + Arrow` | Alihkan fokus kepada tetingkap ke arah itu. Kursor bergerak ke tengahnya, dan di tepi skrin, fokus diteruskan ke monitor di sebelah itu |
| `Super + Shift + Arrow` | Tukar tetingkap dengan tetingkap ke arah itu |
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

- `Super + 2` pergi ke ruang kerja kedua bagi monitor yang anda gunakan.
- `Super + Tab` berkitar melalui ruang kerja pada monitor yang anda gunakan.
- `Super + Shift + Ctrl + Arrows` mengalihkan tetingkap yang anda gunakan ke monitor ke arah itu, ke ruang kerja yang sedang dipaparkannya.
- `Super + Shift + Alt + Arrows` mengalihkan ruang kerja yang anda gunakan ke monitor ke arah itu, di mana ia mengambil nombor yang sama jika nombor itu kosong.

Sesuatu monitor mengekalkan ruang kerjanya apabila anda mencabutnya: ruang kerja itu menyertai ruang kerja skrin lain, dinomborkan selepas ruang kerja yang sudah ada padanya, dan kembali dengan nombor lamanya apabila monitor itu kembali.

### Susun atur dwindle lwn tatalan

Susun atur lalai Omarchy dipanggil dwindle. Ia mengekalkan semua tetingkap yang anda buka pada satu ruang kerja kelihatan pada setiap masa, walaupun ia terpaksa mengecilkannya.

![Susun atur dwindle dengan tiga tetingkap berkongsi satu ruang kerja](images/navigation-dwindle-layout.webp)

Tetapi anda juga boleh memilih untuk menjadikan ruang kerja kepada susun atur tatalan di mana tetingkap disusun bersebelahan, melepasi tepi paparan yang kelihatan. Atau anda boleh menjadikannya terapung, di mana tetingkap bertindih dengan bebas dan anda meletakkannya sendiri.

![Susun atur tatalan dengan dua tetingkap setinggi penuh dan notis bahawa susun atur ruang kerja ditetapkan kepada tatalan](images/navigation-scrolling-layout.webp)

Menekan `Super + L` menjadikan satu ruang kerja terapung, menekannya sekali lagi menjadikannya menatal, dan tekanan ketiga mengembalikannya kepada dwindle. `Super + Alt + L` melalui susun atur itu ke arah sebaliknya.

Bar atas menandakan ruang kerja yang anda gunakan dengan susun aturnya: segi empat sama untuk dwindle, segi tiga untuk terapung, dan bulatan untuk tatalan. Mengklik tanda itu juga berkitar melalui susun atur, begitu juga kekunci paparan pada komputer riba yang mempunyainya.

Pilihan ini mengikut ruang kerja, dan ia kekal. Jadi anda boleh mengekalkan ruang kerja 1 pada dwindle untuk pelayaran dan ruang kerja 2 pada tatalan untuk kod, dan ia akan kembali seperti itu selepas dimulakan semula.

Tetingkap yang terapung juga (tetingkap yang anda keluarkan dengan `Super + T`, atau aplikasi yang sentiasa dibuka terapung) kekal terapung apabila ruang kerja kembali kepada penjubinan.

### Susun atur lalai

Ruang kerja baharu, dan mana-mana ruang kerja yang anda belum berikan susun aturnya sendiri dengan `Super + L`, menggunakan susun atur lalai. Pilihnya di bawah _Appearance > Workspace Layout_: Tiling, Floating, atau Scrolling. `omarchy hyprland workspace layout default scrolling` menetapkannya dari terminal.

Mengubah lalai menetapkan semula setiap ruang kerja tanpa tetingkap kepadanya, manakala ruang kerja yang mempunyai tetingkap mengekalkan susun atur yang dimilikinya. Tetingkap yang diminimumkan ke dok masih dikira sebagai tetingkap pada ruang kerja yang ditinggalkannya.

### Ruang kerja terapung

Ruang kerja terapung berfungsi seperti desktop tradisional: tetingkap bertindih, dan anda mengalih dan mengubah saiznya sendiri. Setiap tetingkap mendapat bar tajuk dalam warna tema anda, dengan butang untuk meminimumkan, memaksimumkan, menjubin, dan menutup.

![Ruang kerja terapung dengan tetingkap bertindih, setiap satu dengan bar tajuk dan butang minimumkan, maksimumkan, jubin, dan tutup](images/navigation-floating-workspace.webp)

- Klik tetingkap untuk membawanya ke hadapan.
- Ubah saiznya dari mana-mana tepi atau sudut.
- Klik dua kali bar tajuk untuk memaksimumkan tetingkap sambil mengekalkan bar atas kelihatan, dan sekali lagi untuk mendapatkan semula saiz lamanya.
- `Super + M` meminimumkan tetingkap berfokus juga. Tetingkap yang diminimumkan menunggu dalam dok; klik aplikasinya untuk membawanya kembali.

Chrome dan pelayar berasaskan Chromium lain mendapat bar tajuk yang sama, kerana Omarchy menetapkannya untuk menggunakan bar tajuk sistem. Pelayar yang anda tukar kembali kepada bingkainya sendiri melangkau bar tajuk dan menggunakan pengepalanya sendiri; `Super + Alt + F` memaksimumkannya, dan `Super + M` meminimumkannya.

### Dok

Setiap ruang kerja mempunyai dok, dengan aplikasi tersemat anda, semua yang sedang berjalan, dan butang apps yang membuka grid setiap aplikasi. `Super + Alt + Space` dan _Apps_ dalam menu Omarchy juga membuka grid itu. Dok kekal keluar semasa ruang kerja kosong, dan apabila ruang kerja mempunyai tetingkap ia bersembunyi sehingga penunjuk mencapai tepinya. Tetingkap skrin penuh menyembunyikannya sama sekali.

![Dok dipaparkan di atas dua tetingkap berjubin, pengurus fail dan Neovim](images/navigation-dock-windows.webp)

![Grid apps dengan medan carian dan ikon untuk setiap aplikasi yang dipasang](images/navigation-apps-grid.webp)

| Buat ini | Untuk |
| --- | --- |
| Klik aplikasi | Bukanya, atau bawa tetingkapnya ke hadapan. Klik sekali lagi untuk berkitar melalui tetingkapnya |
| Klik tengah aplikasi | Buka tetingkap baharu |
| Klik kanan aplikasi | Kekalkannya dalam dok, keluarkannya, atau tutupnya |
| Seret ikon sepanjang dok | Alihkannya. Menyeret aplikasi yang sedang berjalan masuk antara aplikasi lain mengekalkannya di situ |
| Seret butang apps ke arah tepi skrin yang lain | Alihkan dok ke situ |
| Klik kanan butang apps | Tetapkan _Position_, _Layout_, _Visibility_, dan _Background_ |
| Klik kanan aplikasi pada grid, atau tekan `Delete` | Nyahpasangnya |

Beberapa aplikasi menjawab klik secara berbeza. Files hanya membawa kembali tetingkap dari ruang kerja yang anda gunakan dan selain itu membuka tetingkap baharu. Terminal dan Agent sentiasa memulakan tetingkap lain, walaupun tetingkap yang diminimumkan kembali dahulu. Aplikasi yang anda kekalkan dalam dok menjadi pudar semasa ia tidak berjalan.

Menu butang apps, _Appearance_ dalam menu Omarchy, dan perintah dalam terminal semuanya mengubah tetapan yang sama:

| Tetapan | Apa yang dilakukannya | Dalam menu Omarchy | Dari terminal |
| --- | --- | --- | --- |
| _Position_ | Memilih tepi skrin tempat dok berada | _Appearance > Dock > Position_ | `omarchy dock position left` |
| _Layout_ | Menetapkan [susun atur lalai](#the-default-layout) | _Appearance > Workspace Layout_ | `omarchy hyprland workspace layout default scrolling` |
| _Visibility_ | Mengekalkan dok sentiasa hidup, meminta aplikasi pertama menyembunyikannya, atau mengekalkannya sentiasa tersembunyi | _Appearance > Dock > Visibility_ | `omarchy dock visibility always` |
| _Background_ | Mengekalkan ikon _Glassy_ atau _Clear_ sentiasa | _Appearance > Dock > Background_ | `omarchy dock background glassy` |

Melainkan anda menetapkan latar belakang, ikon berdiri telanjang pada ruang kerja kosong, dan pada rak kaca yang mengaburkan apa sahaja di belakangnya apabila ruang kerja mempunyai tetingkap.

Untuk mematikan dok, gunakan _Appearance > Dock > Visibility > Disable_ atau `omarchy dock visibility off`. Ia kemudian hanya keluar semasa tetingkap diminimumkan, supaya anda boleh mendapatkan kembali tetingkap itu, melainkan bar mempunyai [senarai tetingkap atau bar menu](09-the-top-bar.md#a-taskbar-or-a-menu-bar).

### Ikon desktop

Desktop kosong sebagaimana asalnya. _Appearance > Desktop Icons_ meletakkan ikon di sebelah kiri atau kanan desktop, untuk komputer anda, folder rumah, dokumen, cakera, rangkaian, pelayar, terminal, tetapan dan tong sampah. Klik dua kali satu ikon untuk membukanya.

Untuk mempunyai hanya sebahagian daripadanya, namakan yang anda mahu, mengikut urutan:

```bash
omarchy desktop icons left home documents trash
omarchy desktop icons off
```

### Mengumpulkan tetingkap

Kumpulan ialah beberapa tetingkap yang berkongsi satu jubin, seperti tab. Anda mengumpulkan tetingkap menggunakan `Super + G`. Apabila anda berada dalam kumpulan, setiap tetingkap yang anda mulakan semasa kumpulan itu aktif akan tergolong dalam kumpulan itu. Anda boleh bergerak antara tetingkap berkumpulan ini menggunakan `Super + Ctrl + Arrow Left/Right` atau `Super + Alt + 1/2/3/4` untuk pergi terus kepada tetingkap berkumpulan mengikut urutan.

Anda boleh mengalihkan tetingkap keluar dari kumpulan dengan `Super + Alt + G` atau membuka keseluruhan kumpulan dengan menekan `Super + G` sekali lagi. Akhir sekali, anda boleh mengalihkan tetingkap di luar kumpulan masuk ke dalamnya dengan `Super + Alt + Arrows`.

### Mengeluarkan tetingkap

Anda boleh mengeluarkan tetingkap dari peruntukan ruang kerjanya dengan `Super + O`. Itu akan menyematnya sebagai tetingkap terapung yang mengikuti anda ke mana-mana ruang kerja yang anda pergi. Bagus untuk pemain video dan seumpamanya.

![Activity monitor dikeluarkan dan terapung di atas dua tetingkap berjubin](images/navigation-popped-window.webp)

### Ruang kerja scratchpad

Terdapat ruang kerja scratchpad khas bersaiz penuh yang menindih mana-mana ruang kerja yang sedang anda gunakan. Anda mengakses apa yang ada padanya menggunakan `Super + S`, dan anda meletakkan tetingkap di situ menggunakan `Super + Alt + S`.

Ia berfungsi dengan baik untuk kawalan atau terminal yang anda mahu berinteraksi dengan cepat tanpa meninggalkan ruang kerja semasa.

### Konsol Quake

Akhir sekali, terdapat konsol Quake separuh tinggi yang jatuh ke bawah di atas mana-mana ruang kerja yang sedang anda gunakan. Togolnya dengan `Super + the key above Tab` (grave pada susun atur US), dan letakkan tetingkap di situ menggunakan `Super + Shift + the key above Tab`.

Kali pertama ia dibuka, ia memulakan terminal. Jika anda lebih suka mempunyai [agent](32-ai.md) lalai anda di situ, pilihnya di bawah _Setup > Keyboard > Qconsole_. Mesin yang dipasang sebelum tetapan ini wujud kekal pada agent sehingga anda mengubahnya.

Semasa konsol memegang satu tetingkap, ia jatuh ke bawah sebagai panel berpusat dan bukannya merentangi skrin. Letakkan aplikasi kedua padanya dan ia kembali kepada lebar penuh, supaya kedua-duanya mempunyai ruang untuk duduk bersebelahan.

Untuk mengalihkan tetingkap keluar dari scratchpad atau konsol, hantarnya terus ke ruang kerja lain dengan sesuatu seperti `Super + Shift + 1`.

### Ia memerlukan sedikit masa untuk membiasakan diri!

Ia memerlukan sedikit masa untuk membiasakan diri menavigasi desktop anda seperti ini, tetapi apabila anda sudah biasa, sukar untuk kembali kepada pengalaman desktop tradisional yang dipacu tetikus!
