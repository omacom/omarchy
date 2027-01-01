# Tetingkap & Ruang Kerja

Omarchy ialah desktop berjubin: tetingkap menyusun dirinya sendiri untuk memenuhi skrin dan bukannya bertindih, dan anda bergerak antara tetingkap, dan antara ruang kerja (desktop maya), dari papan kekunci. Segala-galanya dalam Omarchy berlaku melalui papan kekunci. _SEMUANYA!_

Cara paling pantas untuk mempelajarinya ialah membiarkan Omi menunjukkannya kepada anda: pilih _Learn > Tour with Omi_ dalam menu Omarchy, atau klik pemberitahuan yang anda terima pada pemasangan baharu. Dia membuka beberapa aplikasi, mengalihkannya ke sana sini, dan kemudian menyuruh anda mencuba sendiri pintasan kekunci tersebut. Ia mengambil masa beberapa minit, menghidupkan bunyi anda jika ia disenyapkan, dan berhenti dengan `Super + D`.

Apabila sistem mula-mula dimulakan, anda mendapat ruang kerja kosong dengan bar atas dan dok, dan anda boleh klik aplikasi dalam dok atau logo Omarchy dalam bar atas. Tetapi cara pantas ialah menekan `Super + Space` untuk memaparkan menu Omarchy, dan dari sini anda boleh melakukan hampir segala-galanya.

![Ruang kerja kosong dengan bar atas di atas dan dok aplikasi yang disemat di bawah](images/navigation-dock.webp)

Tetapi menu Omarchy pun tidak dimaksudkan sebagai cara utama untuk mengendalikan sistem pada kebanyakan masa. Anda boleh menjadi lebih pantas daripada itu! Semua aplikasi paling penting diikat terus kepada pintasan kekunci individu. Anda memulakan terminal dengan `Super + Return` dan pelayar dengan `Super + Shift + Return`. Cuba lakukan satu demi satu, dan anda akan melihat keajaiban penjubinan Hyprland beraksi:

![Pelayar dan terminal dijubinkan bersebelahan](images/navigation-browser-terminal.webp)

Anda kemudian boleh menekan `Super + J` untuk menyusunnya bertindih antara satu sama lain dan bukannya bersebelahan:

![Pelayar disusun di atas terminal](images/navigation-stacked.webp)

Tekan `Super + J` sekali lagi untuk mengembalikannya ke kedudukan bersebelahan. Kemudian cuba `Super + Shift + Arrow Right` semasa berada dalam pelayar untuk menukar tetingkap.

Sekarang cuba `Super + Shift + T` untuk memulakan Activity Monitor. Ia akan muncul sebagai tetingkap terapung, dengan bar tajuk untuk menyeretnya dan butang untuk meminimumkan, memaksimumkan, menjubinkan, dan menutupnya. Setiap tetingkap terapung mendapatnya, di mana sahaja ia berada. Anda boleh menjubinkannya menggunakan butang jubinnya atau `Super + T` (dan tekan sekali lagi untuk menjadikannya terapung semula, kerana tetingkap berjubin tidak mempunyai bar tajuk). Sekarang tekan `Super + Shift + F` untuk membuka pengurus fail. Anda akan mempunyai persediaan empat penjuru yang kemas:

![Empat tetingkap berjubin: pelayar, terminal, activity monitor, dan pengurus fail](images/navigation-fourway-tiling.webp)

### Bergerak ke sana sini

Inilah pintasan kekunci yang akan anda gunakan sepanjang hari. Senarai penuh ada dalam [pintasan kekunci](10-hotkeys.md), dan `Super + K` menunjukkannya pada skrin.

| Pintasan kekunci | Fungsi |
| --- | --- |
| `Super + Arrow` | Alihkan fokus ke tetingkap dalam arah tersebut. Kursor bergerak ke tengahnya, dan di tepi skrin, fokus berterusan ke monitor di sebelah tersebut |
| `Super + Shift + Arrow` | Tukar tetingkap dengan tetingkap dalam arah tersebut |
| `Super + 2` | Pergi ke ruang kerja kedua |
| `Super + Shift + 2` | Alihkan tetingkap yang difokuskan ke ruang kerja kedua (`Super + Shift + 1` mengalihkannya kembali) |
| `Super + Shift + Alt + 2` | Alihkan tetingkap yang difokuskan ke ruang kerja kedua tanpa beralih kepadanya |
| `Super + W` atau `Super + Q` | Tutup tetingkap |
| `Ctrl + Alt + Delete` | Tutup semua tetingkap |
| `Super + F` | Skrin penuh |
| `Super + Alt + F` | Lebar penuh, mengekalkan bar atas |
| `Super + Ctrl + F` | Skrin penuh dalam tetingkap (bagus untuk YouTube!) |

Jika anda menahan `Super` dan menggunakan tetikus untuk klik pada tetingkap, anda akan dapat menyusun semula kedudukannya. Jika anda menahan `Super` dan menggunakan butang kanan pada tetikus, anda boleh mengubah saiz tetingkap dengan bebas.

### Lebih daripada satu monitor

Dengan lebih daripada satu monitor, setiap monitor mempunyai ruang kerja 1 hingga 10 tersendiri, dan bar atas setiap monitor menunjukkan ruang kerjanya sendiri dan ruang kerja yang sedang dipaparkannya.

- `Super + 2` pergi ke ruang kerja kedua monitor yang anda gunakan.
- `Super + Tab` berkitar melalui ruang kerja pada monitor yang anda gunakan.
- `Super + Shift + Ctrl + Arrows` mengalihkan tetingkap yang anda gunakan ke monitor dalam arah tersebut, ke ruang kerja yang sedang dipaparkannya.
- `Super + Shift + Alt + Arrows` mengalihkan ruang kerja yang anda gunakan ke monitor dalam arah tersebut, di mana ia mengambil nombor yang sama jika ia kosong.

Sesuatu monitor mengekalkan ruang kerjanya apabila anda mencabutnya: ruang kerja tersebut menyertai ruang kerja skrin lain, dinomborkan selepas ruang kerja yang sudah ada padanya, dan kembali menggunakan nombor lamanya apabila monitor kembali.

### Susun atur dwindle lwn scrolling

Susun atur lalai Omarchy dipanggil dwindle. Ia mengekalkan semua tetingkap yang anda buka pada satu ruang kerja kelihatan pada setiap masa, walaupun ia terpaksa mengecilkannya.

![Susun atur dwindle dengan tiga tetingkap berkongsi satu ruang kerja](images/navigation-dwindle-layout.webp)

Tetapi anda juga boleh memilih untuk menukar ruang kerja kepada susun atur scrolling di mana tetingkap disusun bersebelahan, melepasi tepi paparan yang kelihatan. Atau anda boleh menjadikannya terapung, di mana tetingkap bertindih dengan bebas dan anda meletakkannya sendiri.

![Susun atur scrolling dengan dua tetingkap ketinggian penuh dan notis bahawa susun atur ruang kerja ditetapkan kepada scrolling](images/navigation-scrolling-layout.webp)

Menekan `Super + L` menukar satu ruang kerja menjadi terapung, menekannya sekali lagi menukarnya menjadi scrolling, dan tekanan ketiga mengembalikannya kepada dwindle. `Super + Alt + L` melaluinya mengikut arah sebaliknya.

Bar atas menandakan ruang kerja yang anda gunakan dengan susun aturnya: segi empat sama untuk dwindle, segi tiga untuk terapung, dan bulatan untuk scrolling. Mengklik tanda tersebut juga berkitar susun atur, begitu juga kekunci paparan pada komputer riba yang mempunyainya.

Pilihan ini adalah bagi setiap ruang kerja, dan ia kekal. Jadi anda boleh mengekalkan ruang kerja 1 pada dwindle untuk pelayaran dan ruang kerja 2 pada scrolling untuk kod, dan ia akan kembali seperti itu selepas dimulakan semula.

Tetingkap yang memang terapung (tetingkap yang anda keluarkan dengan `Super + T`, atau aplikasi yang sentiasa dibuka secara terapung) kekal terapung apabila ruang kerja kembali kepada penjubinan.

### Susun atur lalai

Ruang kerja baharu, dan mana-mana ruang kerja yang belum anda berikan susun aturnya sendiri dengan `Super + L`, menggunakan susun atur lalai. Pilihnya di bawah _Appearance > Workspace Layout_: Tiling, Floating, atau Scrolling. `omarchy hyprland workspace layout default scrolling` menetapkannya dari terminal.

Menukar lalai menetapkan semula setiap ruang kerja tanpa tetingkap kepadanya, manakala ruang kerja yang mempunyai tetingkap padanya mengekalkan susun atur yang dimilikinya. Tetingkap yang diminimumkan ke dok masih dikira sebagai tetingkap pada ruang kerja yang ditinggalkannya.

### Ruang kerja terapung

Ruang kerja terapung berfungsi seperti desktop tradisional: tetingkap bertindih, dan anda mengalih serta mengubah saiznya sendiri. Setiap tetingkap mendapat bar tajuk dalam warna tema anda, dengan butang untuk meminimumkan, memaksimumkan, menjubinkan, dan menutup.

![Ruang kerja terapung dengan tetingkap bertindih, setiap satu dengan bar tajuk dan butang minimumkan, maksimumkan, jubin, dan tutup](images/navigation-floating-workspace.webp)

- Klik tetingkap untuk membawanya ke hadapan.
- Ubah saiznya dari mana-mana tepi atau sudut.
- Klik dua kali bar tajuk untuk memaksimumkan tetingkap sambil mengekalkan bar atas kelihatan, dan sekali lagi untuk mendapatkan kembali saiz lamanya.
- `Super + M` meminimumkan tetingkap yang difokuskan juga. Tetingkap yang diminimumkan menunggu dalam dok; klik aplikasinya untuk membawanya kembali.

Chrome dan pelayar berasaskan Chromium lain mendapat bar tajuk yang sama, kerana Omarchy menetapkannya untuk menggunakan bar tajuk sistem. Pelayar yang anda tukar kembali kepada bingkainya sendiri melangkau bar tajuk dan sebaliknya menggunakan pengepalanya sendiri; `Super + Alt + F` memaksimumkannya, dan `Super + M` meminimumkannya.

### Dok

Setiap ruang kerja mempunyai dok, dengan aplikasi yang anda sematkan, semua yang sedang berjalan, dan butang aplikasi yang membuka grid setiap aplikasi. `Super + Alt + Space` dan _Apps_ dalam menu Omarchy membuka grid tersebut juga. Dok kekal keluar semasa ruang kerja kosong, dan sebaik sahaja ruang kerja mempunyai tetingkap ia bersembunyi sehingga penunjuk mencapai tepinya. Tetingkap skrin penuh menyembunyikannya sama sekali.

![Dok ditunjukkan di atas dua tetingkap berjubin, pengurus fail dan Neovim](images/navigation-dock-windows.webp)

![Grid aplikasi dengan medan carian dan ikon untuk setiap aplikasi yang dipasang](images/navigation-apps-grid.webp)

| Lakukan ini | Untuk |
| --- | --- |
| Klik aplikasi | Bukanya, atau bawa tetingkapnya ke hadapan. Klik sekali lagi untuk berkitar melalui tetingkapnya |
| Klik tengah aplikasi | Buka tetingkap baharu |
| Klik kanan aplikasi | Kekalkannya dalam dok, keluarkannya, atau tutupnya |
| Seret ikon di sepanjang dok | Alihkannya. Menyeret aplikasi yang sedang berjalan masuk antara aplikasi lain mengekalkannya di situ |
| Seret butang aplikasi ke arah tepi skrin yang lain | Alihkan dok ke situ |
| Klik kanan butang aplikasi | Tetapkan _Position_, _Layout_, _Visibility_, dan _Background_ |
| Klik kanan aplikasi pada grid, atau tekan `Delete` | Nyahpasangnya |

Beberapa aplikasi menjawab klik secara berbeza. Files hanya membawa kembali tetingkap dari ruang kerja yang anda gunakan dan sebaliknya membuka yang baharu. Terminal dan Agent sentiasa memulakan tetingkap lain, walaupun tetingkap yang diminimumkan kembali dahulu. Aplikasi yang anda kekalkan dalam dok menjadi pudar semasa ia tidak berjalan.

Menu butang aplikasi, _Appearance_ dalam menu Omarchy, dan arahan dalam terminal semuanya menukar tetapan yang sama:

| Tetapan | Apa yang dilakukannya | Dalam menu Omarchy | Dari terminal |
| --- | --- | --- | --- |
| _Position_ | Memilih tepi skrin tempat dok berada | _Appearance > Dock > Position_ | `omarchy dock position left` |
| _Layout_ | Menetapkan [susun atur lalai](#the-default-layout) | _Appearance > Workspace Layout_ | `omarchy hyprland workspace layout default scrolling` |
| _Visibility_ | Mengekalkan dok sentiasa hidup, menyuruh aplikasi pertama menyembunyikannya, atau mengekalkannya sentiasa tersembunyi | _Appearance > Dock > Visibility_ | `omarchy dock visibility always` |
| _Background_ | Mengekalkan ikon _Glassy_ atau _Clear_ sentiasa | _Appearance > Dock > Background_ | `omarchy dock background glassy` |

Melainkan anda menetapkan latar belakang, ikon berdiri tanpa latar pada ruang kerja kosong, dan pada para kaca yang mengaburkan apa sahaja di belakangnya sebaik sahaja ruang kerja mempunyai tetingkap.

Untuk mematikan dok, gunakan _Appearance > Dock > Visibility > Disable_ atau `omarchy dock visibility off`. Ia kemudian hanya keluar semasa tetingkap diminimumkan, supaya anda boleh mendapatkan kembali tetingkap tersebut, melainkan bar mempunyai [senarai tetingkap atau bar menu](09-the-top-bar.md#a-taskbar-or-a-menu-bar).

### Ikon desktop

Desktop adalah kosong seperti asalnya. _Appearance > Desktop Icons_ meletakkan ikon di sebelah kiri atau kanan desktop, untuk komputer anda, folder rumah, dokumen, cakera, rangkaian, pelayar, terminal, tetapan dan sampah. Klik dua kali salah satu untuk membukanya.

Untuk mempunyai hanya sebahagian daripadanya, namakan yang anda mahu, mengikut urutan:

```bash
omarchy desktop icons left home documents trash
omarchy desktop icons off
```

### Mengumpulkan tetingkap

Kumpulan ialah beberapa tetingkap yang berkongsi satu jubin, seperti tab. Anda mengumpulkan tetingkap menggunakan `Super + G`. Sebaik sahaja anda berada dalam kumpulan, setiap tetingkap yang anda mulakan semasa kumpulan itu aktif akan tergolong dalam kumpulan tersebut. Anda boleh bergerak antara tetingkap berkumpulan ini menggunakan `Super + Ctrl + Arrow Left/Right` atau `Super + Alt + 1/2/3/4` untuk pergi terus ke tetingkap berkumpulan mengikut urutan.

Anda boleh mengalihkan tetingkap keluar dari kumpulan dengan `Super + Alt + G` atau membuka keseluruhan kumpulan dengan menekan `Super + G` sekali lagi. Akhir sekali, anda boleh mengalihkan tetingkap di luar kumpulan masuk ke dalamnya dengan `Super + Alt + Arrows`.

### Mengeluarkan tetingkap

Anda boleh mengeluarkan tetingkap dari peruntukan ruang kerjanya dengan `Super + O`. Ia akan menyematkannya sebagai tetingkap terapung yang mengikuti anda ke mana-mana ruang kerja yang anda pergi. Bagus untuk pemain video dan seumpamanya.

![Activity monitor dikeluarkan dan terapung di atas dua tetingkap berjubin](images/navigation-popped-window.webp)

### Ruang kerja scratchpad

Terdapat ruang kerja scratchpad bersaiz penuh khas yang menindih mana-mana ruang kerja yang sedang anda gunakan. Anda mengakses apa yang ada padanya menggunakan `Super + S`, dan anda meletakkan tetingkap di situ menggunakan `Super + Alt + S`.

Ia berfungsi dengan baik untuk kawalan atau terminal yang anda mahu berinteraksi dengan pantas tanpa meninggalkan ruang kerja semasa.

### Konsol Quake

Akhir sekali, terdapat konsol Quake separuh ketinggian yang jatuh ke bawah menindih mana-mana ruang kerja yang sedang anda gunakan. Togolnya dengan `Super + the key above Tab` (grave pada susun atur US), dan letakkan tetingkap di situ menggunakan `Super + Shift + the key above Tab`.

Kali pertama ia dibuka, ia memulakan terminal. Jika anda lebih suka mempunyai [agent](32-ai.md) lalai anda di situ, pilihnya di bawah _Setup > Keyboard > Qconsole_. Mesin yang dipasang sebelum tetapan ini wujud kekal pada agent sehingga anda menukarnya.

Semasa konsol memegang satu tetingkap, ia jatuh ke bawah sebagai panel berpusat dan bukannya merentangi skrin. Letakkan aplikasi kedua padanya dan ia kembali kepada lebar penuh, supaya kedua-duanya mempunyai ruang untuk duduk bersebelahan.

Untuk mengalihkan tetingkap keluar dari sama ada scratchpad atau konsol, hantarkannya terus ke ruang kerja lain dengan sesuatu seperti `Super + Shift + 1`.

### Ia memerlukan sedikit masa untuk membiasakan diri!

Ia mengambil sedikit masa untuk membiasakan diri menavigasi desktop anda seperti ini, tetapi sebaik sahaja anda melakukannya, ia akan menjadi sukar untuk kembali kepada pengalaman desktop tradisional yang dipacu tetikus!
