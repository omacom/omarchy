# Navigasi

Segalanya dalam Omarchy berlaku melalui papan kekunci — _SEGALANYA!_ Apabila sistem mula-mula dimulakan, anda mendapat ruang kerja kosong dengan bar atas dan dok, dan anda boleh mengklik apl dalam dok atau logo Omarchy dalam bar. Tetapi cara pantasnya ialah menekan `Super + Space` untuk memaparkan Menu Omarchy, dan dari sini anda boleh melakukan hampir segala-galanya.

Tetapi menu Omarchy bahkan tidak dimaksudkan sebagai cara utama untuk mengendalikan sistem pada kebanyakan masa. Kita boleh melakukannya dengan lebih pantas daripada itu! Semua aplikasi yang paling penting diikat terus kepada kekunci pintas individu. Anda memulakan terminal dengan `Super + Return` dan pelayar dengan `Super + Shift + Return`. Cuba lakukan satu demi satu, dan anda akan melihat keajaiban penjubinan Hyprland beraksi:

 ![navigation-browser-terminal](images/navigation-browser-terminal.webp)

Anda kemudian boleh menekan `Super + J` untuk menyusunnya bertindih satu sama lain dan bukannya bersebelahan:

 ![navigation-stacked](images/navigation-stacked.webp)

Tekan `Super + J` sekali lagi untuk mengembalikannya ke kedudukan bersebelahan. Kemudian cuba `Super + Shift + Arrow Right` semasa berada dalam pelayar untuk menukar tetingkap.

Sekarang cuba `Super + Shift + T` untuk memulakan monitor Aktiviti. Ia akan muncul sebagai tetingkap terapung, dengan bar tajuk untuk menyeretnya dan butang untuk meminimumkan, memaksimumkan, menjubin, dan menutupnya. Setiap tetingkap terapung mendapatnya, di mana sahaja ia berada. Anda boleh menjubinkannya menggunakan butang jubinnya atau `Super + T` (dan tekan sekali lagi untuk menjadikannya terapung semula, kerana tetingkap berjubin tidak mempunyai bar tajuk). Sekarang tekan `Super + Shift + F` untuk membuka pengurus fail. Anda akan mempunyai susunan empat hala yang kemas:

 ![navigation-fourway-tiling](images/navigation-fourway-tiling.webp)

Anda menavigasi antara tetingkap yang anda mahu jadikan aktif dengan `Super + Arrow`. Ini akan menukar fokus dan mengalihkan kursor ke tengah aplikasi baharu. Di tepi skrin, ia berterusan ke monitor di sebelah itu.

Jika anda menekan `Super + Shift + 2`, anda akan mengalihkan aplikasi berfokus semasa ke ruang kerja kedua. `Super + Shift + 1` mengalihkannya kembali. (Dan `Super + Shift + Alt + 2` akan mengalihkan aplikasi berfokus semasa ke ruang kerja kedua tanpa bertukar kepadanya).

Dengan lebih daripada satu monitor, setiap monitor mempunyai ruang kerja 1 hingga 10 tersendiri. `Super + 2` pergi ke ruang kerja kedua bagi monitor yang anda berada padanya, dan bar atas setiap monitor menunjukkan ruang kerjanya sendiri dan yang sedang dipaparkannya. `Super + Tab` berkitar melalui ruang kerja pada monitor yang anda berada padanya. `Super + Shift + Ctrl + Arrows` mengalihkan tetingkap yang anda berada padanya ke monitor dalam arah itu, ke ruang kerja yang sedang dipaparkannya, dan `Super + Shift + Alt + Arrows` mengalihkan ruang kerja yang anda berada padanya ke monitor dalam arah itu, di mana ia mengambil nombor yang sama jika kosong. Monitor mengekalkan ruang kerjanya apabila anda mencabutnya: ruang kerja itu menyertai ruang kerja skrin lain, dinomborkan selepas yang sudah dimilikinya, dan kembali dengan nombor lamanya apabila monitor itu kembali.

Jika anda menahan `Super` dan menggunakan tetikus untuk mengklik pada tetingkap, anda akan dapat menyusun semula kedudukannya. Jika anda menahan `Super` dan menggunakan butang kanan pada tetikus, anda boleh mengubah saiz tetingkap dengan bebas.

Anda menutup tetingkap dengan `Super + W` atau `Super + Q` (dan menutup semua tetingkap dengan `Ctrl + Alt + Delete`).

Anda juga boleh pergi ke skrin penuh dengan `Super + F` atau bahkan hanya lebar penuh (mengekalkan bar atas) dengan `Super + Alt + F` atau skrin penuh dalam tetingkap dengan `Super + Ctrl + F` (bagus untuk YouTube!).

### Susun atur dwindle lwn scrolling

Susun atur lalai Omarchy dipanggil dwindle. Ia mengekalkan semua tetingkap yang anda buka pada satu ruang kerja kelihatan pada setiap masa, walaupun ia terpaksa mengecilkannya.

 ![navigation-dwindle-layout](images/navigation-dwindle-layout.webp)

Tetapi anda juga boleh memilih untuk menukar ruang kerja kepada susun atur scrolling di mana tetingkap disusun bersebelahan, melangkaui tepi paparan yang kelihatan. Atau anda boleh menjadikannya terapung, di mana tetingkap bertindih dengan bebas dan anda meletakkannya sendiri.

Menekan `Super + L` menjadikan satu ruang kerja terapung, menekannya sekali lagi menjadikannya scrolling, dan tekanan ketiga mengembalikannya kepada dwindle. `Super + Alt + L` melaluinya dalam arah sebaliknya. Tetingkap yang sememangnya terapung — yang anda keluarkan dengan `Super + T`, atau apl yang sentiasa dibuka secara terapung — terus terapung apabila ruang kerja kembali kepada penjubinan. Bar atas menandakan ruang kerja yang anda berada padanya dengan susun aturnya: segi empat sama untuk dwindle, segi tiga untuk terapung, dan bulatan untuk scrolling. Mengklik tanda itu juga berkitar melalui susun atur, dan begitu juga kekunci paparan pada komputer riba yang mempunyainya.

 ![navigation-scrolling-layout](images/navigation-scrolling-layout.webp)

Pilihan ini adalah bagi setiap ruang kerja, dan ia kekal. Jadi anda boleh mengekalkan ruang kerja 1 pada dwindle untuk pelayaran dan ruang kerja 2 pada scrolling untuk kod, dan ia akan kembali seperti itu selepas dimulakan semula.

Jika anda ingin menggunakan susun atur scrolling sebagai lalai, anda boleh menetapkannya dalam `~/.config/hypr/looknfeel.lua`:

```lua
hl.config({
  general = {
    layout = "scrolling",
  },
})
```

### Ruang kerja terapung

Ruang kerja terapung berfungsi seperti desktop tradisional: tetingkap bertindih, dan anda mengalih serta menetapkan saiznya sendiri. Setiap tetingkap mendapat bar tajuk dalam warna tema anda, dengan butang untuk meminimumkan, memaksimumkan, menjubin, dan menutup. `Super + M` turut meminimumkan tetingkap berfokus. Tetingkap yang diminimumkan menunggu dalam dok; klik aplnya untuk membawanya kembali. Klik tetingkap untuk membawanya ke hadapan. Ubah saiznya dari mana-mana tepi atau sudut. Dwiklik bar tajuk untuk memaksimumkan tetingkap sambil mengekalkan bar atas kelihatan, dan sekali lagi untuk mendapatkan semula saiz lamanya. Chrome dan pelayar berasaskan Chromium yang lain mendapat bar tajuk yang sama, kerana Omarchy menetapkannya untuk menggunakan bar tajuk sistem. Pelayar yang telah anda tukar kembali kepada bingkainya sendiri melangkau bar tajuk dan sebaliknya menggunakan pengepalanya sendiri; `Super + Alt + F` memaksimumkannya, dan `Super + M` meminimumkannya.

Setiap ruang kerja mempunyai dok, dengan apl anda yang disemat, semua yang sedang berjalan, dan grid setiap apl di sebalik butang apl, yang turut dibuka oleh `Super + Alt + Space` dan _Apl_ dalam menu Omarchy. Klik kanan apl pada grid, atau tekan `Delete`, untuk menyahpasangnya. Klik apl untuk membukanya, atau untuk membawa tetingkapnya ke hadapan; klik sekali lagi untuk berkitar melalui tetingkapnya. Files hanya membawa kembali tetingkap dari ruang kerja yang anda berada padanya dan sebaliknya membuka yang baharu, dan Terminal serta Agent sentiasa memulakan satu lagi, walaupun tetingkap yang diminimumkan akan kembali terlebih dahulu. Klik tengah membuka tetingkap baharu. Seret ikon di sepanjang dok untuk mengalihkannya; menyeret apl yang sedang berjalan masuk ke antara yang lain akan mengekalkannya di situ. Klik kanan untuk mengekalkan apl dalam dok, mengeluarkannya, atau menamatkannya. Dok kekal terdedah semasa ruang kerja kosong, dan sebaik sahaja ruang kerja mempunyai tetingkap, ia menyorok sehingga penuding mencapai tepinya. Tetingkap skrin penuh menyorokkannya sepenuhnya. Seret butang apl ke arah tepi lain skrin untuk mengalihkan dok ke sana. Klik kanan padanya untuk _Kedudukan_, bagi memilih tepi, _Susun Atur_, bagi menetapkan susun atur lalai sebagaimana dilakukan oleh _Penampilan > Susun Atur Ruang Kerja_, dan _Keterlihatan_, bagi memastikan dok sentiasa hidup, membuatkan apl pertama menyorokkannya, atau mengekalkannya sentiasa tersorok. `omarchy dock visibility always` menetapkannya dari terminal. Ikon-ikon itu berdiri begitu sahaja pada ruang kerja kosong, dan pada para berkaca yang mengaburkan apa sahaja di belakangnya sebaik sahaja ruang kerja mempunyai tetingkap; _Latar Belakang_ dalam menu yang sama sebaliknya mengekalkannya sentiasa _Berkaca_ atau _Jernih_, sebagaimana dilakukan oleh _Penampilan > Dok > Latar Belakang Dok_ dan `omarchy dock background glassy`. Kedudukan juga berada di bawah _Penampilan > Dok > Kedudukan Dok_, dan `omarchy dock position left` menetapkannya dari terminal. Apl yang anda kekalkan dalam dok menjadi pudar semasa ia tidak berjalan. Untuk mematikan dok, gunakan _Penampilan > Dok > Keterlihatan Dok > Lumpuhkan Dok_ atau `omarchy dock visibility off`.

Ruang kerja baharu, dan mana-mana yang belum anda berikan susun aturnya sendiri dengan `Super + L`, menggunakan susun atur lalai. Menukar lalai menetapkan semula setiap ruang kerja tanpa tetingkap kepadanya, manakala yang mempunyai tetingkap di atasnya mengekalkan susun atur yang dimilikinya. Tetingkap yang diminimumkan ke dok masih dikira sebagai tetingkap pada ruang kerja yang ditinggalkannya. Pilihnya di bawah _Penampilan > Susun Atur Ruang Kerja_: Penjubinan, Terapung, atau Scrolling. `omarchy hyprland workspace layout default scrolling` menetapkannya dari terminal.

### Mengumpulkan tetingkap

Tetingkap boleh dikumpulkan menggunakan `Super + G`. Sebaik sahaja anda berada dalam kumpulan, setiap tetingkap yang anda mulakan semasa itu aktif akan tergolong dalam kumpulan itu. Anda boleh bergerak antara tetingkap terkumpul ini menggunakan `Super + Ctrl + Arrow Left/Right` atau `Super + Alt + 1/2/3/4` untuk pergi terus kepada tetingkap terkumpul mengikut urutan.

Anda boleh mengalihkan tetingkap keluar daripada kumpulan dengan `Super + Alt + G` atau meleraikan keseluruhan kumpulan dengan menekan `Super + G` sekali lagi. Akhir sekali, anda boleh mengalihkan tetingkap di luar kumpulan ke dalamnya dengan `Super + Alt + Arrows`.

### Mengeluarkan tetingkap

Anda boleh mengeluarkan tetingkap daripada peruntukan ruang kerjanya dengan `Super + O`. Itu akan menyematnya sebagai tetingkap terapung yang mengikuti anda ke mana-mana ruang kerja yang anda pergi. Hebat untuk pemain video dan yang seumpamanya.

 ![navigation-popped-window](images/navigation-popped-window.webp)

### Ruang kerja scratchpad

Terdapat ruang kerja scratchpad bersaiz penuh khas yang melapisi mana-mana ruang kerja yang anda berada padanya pada masa ini. Anda mengakses apa yang ada padanya menggunakan `Super + S`, dan anda meletakkan tetingkap di sana menggunakan `Super + Alt + S`.

Ia berfungsi dengan baik untuk kawalan atau terminal yang anda mahu berinteraksi dengannya dengan pantas tanpa meninggalkan ruang kerja semasa.

### Konsol Quake

Akhir sekali, terdapat konsol Quake separuh tinggi yang jatuh ke bawah melapisi mana-mana ruang kerja yang anda berada padanya pada masa ini. Togolnya dengan `Super + the key above Tab` (grave pada susun atur US), dan letakkan tetingkap di sana menggunakan `Super + Shift + the key above Tab`.

Kali pertama ia dibuka, ia memulakan ejen lalai anda, atau meminta anda memilih satu jika anda belum memilihnya lagi. Semasa konsol memegang satu tetingkap, ia jatuh ke bawah sebagai panel berpusat dan bukannya merentangi skrin. Letakkan apl kedua padanya dan ia kembali kepada lebar penuh, supaya kedua-duanya mempunyai ruang untuk duduk bersebelahan.

Untuk mengalihkan tetingkap keluar daripada sama ada scratchpad atau konsol, hantarnya terus ke ruang kerja lain dengan sesuatu seperti `Super + Shift + 1`.

### Ia memang mengambil masa untuk membiasakan diri!

Ia mengambil sedikit masa untuk membiasakan diri menavigasi desktop anda seperti ini, tetapi sebaik sahaja anda melakukannya, ia akan menjadi sukar untuk kembali kepada pengalaman desktop tradisional yang dipacu tetikus!
