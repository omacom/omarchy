# Navigasi

Segala-galanya dalam Omarchy berlaku melalui papan kekunci — _SEGALA-GALANYA!_ Apabila sistem mula-mula dimulakan, anda benar-benar tidak boleh melakukan apa-apa dengan tetikus semata-mata. Tetapi anda boleh menekan `Super + Space` untuk mendedahkan Menu Omarchy dan dari sini anda boleh melakukan hampir segala-galanya.

Tetapi menu Omarchy tidak pun dimaksudkan sebagai cara utama untuk mengendalikan sistem pada kebanyakan masa. Kita boleh menjadi lebih pantas daripada itu! Semua aplikasi yang paling penting terikat terus kepada kekunci pintas individu. Anda memulakan terminal dengan `Super + Return` dan pelayar dengan `Super + Shift + Return`. Cuba lakukan satu demi satu, dan anda akan melihat keajaiban penjubinan Hyprland beraksi:

 ![navigation-browser-terminal](images/navigation-browser-terminal.webp)

Anda kemudian boleh menekan `Super + J` untuk menyusunnya di atas satu sama lain dan bukannya bersebelahan:

 ![navigation-stacked](images/navigation-stacked.webp)

Tekan `Super + J` sekali lagi untuk mengembalikannya ke kedudukan bersebelahan. Kemudian cuba `Super + Shift + Arrow Right` semasa berada dalam pelayar untuk menukar tetingkap.

Sekarang cuba `Super + Shift + T` untuk memulakan monitor Activity. Itu akan muncul sebagai tetingkap terapung, dengan bar tajuk untuk menyeretnya dan butang untuk meminimumkan, memaksimumkan, menjubinkan, dan menutupnya. Setiap tetingkap terapung mendapat satu, di mana sahaja ia berada. Anda boleh menjubinkannya menggunakan butang jubinnya atau `Super + T` (dan tekan itu sekali lagi untuk menjadikannya terapung semula, kerana tetingkap berjubin tidak mempunyai bar tajuk). Sekarang tekan `Super + Shift + F` untuk membuka pengurus fail. Anda akan mempunyai persediaan empat hala yang kemas:

 ![navigation-fourway-tiling](images/navigation-fourway-tiling.webp)

Anda menavigasi antara tetingkap yang anda mahu aktifkan dengan `Super + Arrow`. Ini akan menukar fokus dan mengalihkan kursor ke tengah aplikasi baharu. Di tepi skrin, ia berterusan ke monitor di sebelah itu.

Jika anda menekan `Super + Shift + 2`, anda akan mengalihkan aplikasi berfokus semasa ke ruang kerja kedua. `Super + Shift + 1` mengalihkannya kembali. (Dan `Super + Shift + Alt + 2` akan mengalihkan aplikasi berfokus semasa ke ruang kerja kedua tanpa beralih kepadanya).

Dengan lebih daripada satu monitor, setiap monitor mempunyai ruang kerja 1 hingga 10 tersendiri. `Super + 2` pergi ke ruang kerja kedua bagi monitor yang anda gunakan, dan bar atas setiap monitor menunjukkan ruang kerjanya sendiri dan yang sedang dipaparkannya. `Super + Tab` berkitar melalui ruang kerja pada monitor yang anda gunakan. `Super + Shift + Ctrl + Arrows` mengalihkan tetingkap yang anda gunakan ke monitor dalam arah itu, ke ruang kerja yang sedang dipaparkannya, dan `Super + Shift + Alt + Arrows` mengalihkan ruang kerja yang anda gunakan ke monitor dalam arah itu, di mana ia mengambil nombor yang sama jika kosong. Sesebuah monitor mengekalkan ruang kerjanya apabila anda mencabutnya: ruang kerja itu menyertai ruang kerja skrin lain, dinomborkan selepas ruang kerja yang sudah ada padanya, dan kembali di bawah nombor lamanya apabila monitor itu kembali.

Jika anda menahan `Super` dan menggunakan tetikus untuk mengklik pada tetingkap, anda akan dapat menyusun semula tempat ia berada. Jika anda menahan `Super` dan menggunakan butang kanan pada tetikus, anda boleh mengubah saiz tetingkap dengan bebas.

Anda menutup tetingkap dengan `Super + W` atau `Super + Q` (dan menutup semua tetingkap dengan `Ctrl + Alt + Delete`).

Anda juga boleh pergi ke skrin penuh dengan `Super + F` atau hanya lebar penuh (mengekalkan bar atas) dengan `Super + Alt + F` atau skrin penuh dalam tetingkap dengan `Super + Ctrl + F` (bagus untuk YouTube!).

### Susun atur dwindle lwn penatalan

Susun atur lalai Omarchy dipanggil dwindle. Ia memastikan semua tetingkap yang anda buka pada satu ruang kerja kelihatan pada setiap masa, walaupun ia terpaksa mengecilkannya.

 ![navigation-dwindle-layout](images/navigation-dwindle-layout.webp)

Tetapi anda juga boleh memilih untuk menukar ruang kerja kepada susun atur penatalan di mana tetingkap disusun bersebelahan, melampaui tepi paparan yang kelihatan. Atau anda boleh menjadikannya terapung, di mana tetingkap bertindih dengan bebas dan anda meletakkannya sendiri.

Menekan `Super + L` menukar satu ruang kerja kepada terapung, menekannya sekali lagi menukarnya kepada penatalan, dan tekanan ketiga mengembalikannya kepada dwindle. `Super + Alt + L` melaluinya mengikut arah sebaliknya. Tetingkap yang sememangnya terapung — tetingkap yang anda keluarkan dengan `Super + T`, atau aplikasi yang sentiasa dibuka secara terapung — kekal terapung apabila ruang kerja kembali kepada penjubinan. Bar atas menandakan ruang kerja yang anda gunakan dengan susun aturnya: segi empat sama untuk dwindle, segi tiga untuk terapung, dan bulatan untuk penatalan. Mengklik tanda itu juga berkitar melalui susun atur, dan begitu juga kekunci paparan pada komputer riba yang mempunyainya.

 ![navigation-scrolling-layout](images/navigation-scrolling-layout.webp)

Pilihan ini adalah bagi setiap ruang kerja, dan ia kekal. Jadi anda boleh mengekalkan ruang kerja 1 pada dwindle untuk pelayaran dan ruang kerja 2 pada penatalan untuk kod, dan ia akan kembali seperti itu selepas dimulakan semula.

Jika anda ingin menggunakan susun atur penatalan sebagai lalai, anda boleh menetapkannya dalam `~/.config/hypr/looknfeel.lua`:

```lua
hl.config({
  general = {
    layout = "scrolling",
  },
})
```

### Ruang kerja terapung

Ruang kerja terapung berfungsi seperti desktop tradisional: tetingkap bertindih, dan anda mengalih serta mengubah saiznya sendiri. Setiap tetingkap mendapat bar tajuk dalam warna tema anda, dengan butang untuk meminimumkan, memaksimumkan, menjubinkan, dan menutup. `Super + M` meminimumkan tetingkap berfokus juga. Tetingkap yang diminimumkan menunggu dalam dok; klik aplikasinya untuk membawanya kembali. Klik tetingkap untuk membawanya ke hadapan. Ubah saiznya dari mana-mana tepi atau sudut. Klik dua kali bar tajuk untuk memaksimumkan tetingkap sambil mengekalkan bar atas dalam pandangan, dan sekali lagi untuk mendapatkan kembali saiz lamanya. Chrome dan pelayar berasaskan Chromium lain, Disks dan Document Viewer melangkau bar tajuk dan menggunakan pengepala mereka sendiri sebaliknya; `Super + Alt + F` memaksimumkannya, dan `Super + M` meminimumkannya.

Setiap ruang kerja mempunyai dok, dengan aplikasi tersemat anda, segala yang sedang berjalan, dan grid setiap aplikasi di sebalik butang aplikasi, yang `Super + Alt + Space` dan _Apps_ dalam menu Omarchy juga buka. Klik kanan aplikasi pada grid, atau tekan `Delete`, untuk menyahpasangnya. Klik aplikasi untuk membukanya, atau untuk membawa tetingkapnya ke hadapan; klik sekali lagi untuk berkitar melalui tetingkapnya. Files hanya membawa kembali tetingkap dari ruang kerja yang anda gunakan dan sebaliknya membuka tetingkap baharu, dan Terminal dan Agent sentiasa memulakan satu lagi, walaupun tetingkap yang diminimumkan akan kembali dahulu. Klik tengah membuka tetingkap baharu. Seret ikon di sepanjang dok untuk mengalihkannya; menyeret aplikasi yang sedang berjalan ke tengah-tengah aplikasi lain mengekalkan ia di situ. Klik kanan untuk mengekalkan aplikasi dalam dok, mengeluarkannya, atau menutupnya. Dok kekal keluar semasa ruang kerja kosong, dan sebaik sahaja ruang kerja mempunyai tetingkap ia bersembunyi sehingga penunjuk mencapai tepinya. Tetingkap skrin penuh menyembunyikannya sama sekali. Seret butang aplikasi ke arah tepi skrin yang lain untuk mengalihkan dok ke situ. Klik kanan padanya untuk _Position_, untuk memilih tepi, _Layout_, untuk menetapkan susun atur lalai seperti yang dilakukan _Appearance > Workspace Layout_, dan _Visibility_, untuk mengekalkan dok sentiasa hidup, membiarkan aplikasi pertama menyembunyikannya, atau mengekalkannya sentiasa tersembunyi. `omarchy dock visibility always` menetapkan itu dari terminal. Ikon-ikon itu berdiri kosong pada apa sahaja di belakangnya; _Backdrop_ dalam menu yang sama meletakkan rak kabur di bawahnya, seperti yang dilakukan _Appearance > Dock > Dock Backdrop_ dan `omarchy dock backdrop on`. Kedudukan juga berada di bawah _Appearance > Dock > Dock Position_, dan `omarchy dock position left` menetapkannya dari terminal. Aplikasi yang anda kekalkan dalam dok menjadi pudar semasa ia tidak berjalan. Untuk mematikan dok, gunakan _Appearance > Dock > Dock Visibility > Disable Dock_ atau `omarchy dock visibility off`.

Ruang kerja baharu, dan mana-mana ruang kerja yang belum anda berikan susun aturnya sendiri dengan `Super + L`, menggunakan susun atur lalai. Menukar lalai menetapkan semula setiap ruang kerja tanpa tetingkap kepadanya, manakala ruang kerja yang mempunyai tetingkap di atasnya mengekalkan susun atur yang dimilikinya. Tetingkap yang diminimumkan ke dok masih dikira sebagai tetingkap pada ruang kerja yang ditinggalkannya. Pilihnya di bawah _Appearance > Workspace Layout_: Tiling, Floating, atau Scrolling. `omarchy hyprland workspace layout default scrolling` menetapkannya dari terminal.

### Pengumpulan tetingkap

Tetingkap boleh dikumpulkan menggunakan `Super + G`. Sebaik sahaja anda berada dalam kumpulan, setiap tetingkap yang anda mulakan semasa itu aktif akan tergolong dalam kumpulan itu. Anda boleh bergerak antara tetingkap berkumpulan ini menggunakan `Super + Ctrl + Arrow Left/Right` atau `Super + Alt + 1/2/3/4` untuk pergi terus ke tetingkap berkumpulan mengikut turutan.

Anda boleh mengalihkan tetingkap keluar daripada pengumpulan dengan `Super + Alt + G` atau membongkar keseluruhan kumpulan dengan menekan `Super + G` sekali lagi. Akhir sekali, anda boleh mengalihkan tetingkap di luar kumpulan ke dalamnya dengan `Super + Alt + Arrows`.

### Mengeluarkan tetingkap

Anda boleh mengeluarkan tetingkap daripada peruntukan ruang kerjanya dengan `Super + O`. Itu akan menyematnya sebagai tetingkap terapung yang mengikuti anda ke mana-mana ruang kerja yang anda pergi. Hebat untuk pemain video dan sebagainya.

 ![navigation-popped-window](images/navigation-popped-window.webp)

### Ruang kerja scratchpad

Terdapat ruang kerja scratchpad bersaiz penuh khas yang menindih mana-mana ruang kerja yang anda gunakan sekarang. Anda mengakses apa yang ada padanya menggunakan `Super + S`, dan anda meletakkan tetingkap di situ menggunakan `Super + Alt + S`.

Ia berfungsi dengan baik untuk kawalan atau terminal yang anda mahu berinteraksi dengannya dengan cepat tanpa meninggalkan ruang kerja semasa.

### Konsol Quake

Akhir sekali, terdapat konsol Quake setengah ketinggian yang jatuh ke bawah menimpa mana-mana ruang kerja yang anda gunakan sekarang. Togolnya dengan `Super + the key above Tab` (grave pada susun atur US), dan letakkan tetingkap di situ menggunakan `Super + Shift + the key above Tab`.

Kali pertama ia dibuka, ia memulakan ejen lalai anda, atau meminta anda memilih satu jika anda belum memilih satu lagi. Semasa konsol memegang satu tetingkap, ia jatuh ke bawah sebagai panel berpusat dan bukannya merentangi skrin. Letakkan aplikasi kedua padanya dan ia kembali ke lebar penuh, supaya kedua-duanya mempunyai ruang untuk duduk bersebelahan.

Untuk mengalihkan tetingkap keluar daripada sama ada scratchpad atau konsol, hantarnya terus ke ruang kerja lain dengan sesuatu seperti `Super + Shift + 1`.

### Ia memerlukan sedikit masa untuk membiasakan diri!

Ia mengambil sedikit masa untuk membiasakan diri menavigasi desktop anda seperti ini, tetapi sebaik sahaja anda melakukannya, ia akan sukar untuk kembali kepada pengalaman desktop tradisional yang dipacu tetikus!
