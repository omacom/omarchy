# Navigasi

Segala-galanya dalam Omarchy berlaku melalui papan kekunci — _SEMUANYA!_ Apabila sistem mula-mula dimulakan, anda secara harfiah tidak boleh buat apa-apa dengan tetikus sahaja. Tetapi anda boleh tekan `Super + Space` untuk mendedahkan Menu Omarchy dan dari sini anda boleh buat hampir segala-galanya.

Tetapi menu Omarchy pun tidak dimaksudkan sebagai cara utama untuk mengendalikan sistem pada kebanyakan masa. Kita boleh jadi lebih pantas daripada itu! Semua aplikasi paling penting diikat terus kepada kekunci pintas individu. Anda mulakan terminal dengan `Super + Return` dan pelayar dengan `Super + Shift + Return`. Cuba buat satu demi satu, dan anda akan lihat keajaiban jubin Hyprland beraksi:

 ![navigation-browser-terminal](images/navigation-browser-terminal.webp)

Anda kemudian boleh tekan `Super + J` untuk menyusunnya di atas satu sama lain dan bukannya bersebelahan:

 ![navigation-stacked](images/navigation-stacked.webp)

Tekan `Super + J` lagi untuk mengembalikannya ke kedudukan bersebelahan. Kemudian cuba `Super + Shift + Arrow Right` semasa dalam pelayar untuk menukar tetingkap.

Sekarang cuba `Super + Shift + T` untuk memulakan monitor Aktiviti. Itu akan muncul sebagai tetingkap terapung, dengan bar tajuk untuk menyeretnya dan butang untuk meminimumkan, memaksimumkan, dan menutupnya. Setiap tetingkap terapung mendapatnya, di mana sahaja ia berada. Anda boleh menjubinkannya menggunakan `Super + T` (dan tekan itu lagi untuk menjadikannya terapung lagi). Sekarang tekan `Super + Shift + F` untuk membuka pengurus fail. Anda akan mempunyai persediaan empat penjuru yang kemas:

 ![navigation-fourway-tiling](images/navigation-fourway-tiling.webp)

Anda menavigasi antara tetingkap yang anda mahu aktifkan dengan `Super + Arrow`. Ini akan menukar fokus dan mengalihkan kursor ke tengah aplikasi baharu. Di tepi skrin, ia berterusan ke monitor di sebelah itu.

Jika anda tekan `Super + Shift + 2`, anda akan mengalihkan aplikasi yang difokus semasa ke ruang kerja kedua. `Super + Shift + 1` mengalihkannya kembali. (Dan `Super + Shift + Alt + 2` akan mengalihkan aplikasi yang difokus semasa ke ruang kerja kedua tanpa beralih kepadanya).

Dengan lebih daripada satu monitor, setiap monitor mempunyai ruang kerja 1 hingga 10 tersendiri. `Super + 2` pergi ke ruang kerja kedua monitor yang anda gunakan, dan bar atas setiap monitor menunjukkan ruang kerjanya sendiri dan yang sedang dipaparkan. `Super + Tab` berkitar melalui ruang kerja pada monitor yang anda gunakan. `Super + Shift + Ctrl + Arrows` mengalihkan tetingkap yang anda gunakan ke monitor dalam arah tersebut, ke ruang kerja yang sedang dipaparkan, dan `Super + Shift + Alt + Arrows` mengalihkan ruang kerja yang anda gunakan ke monitor dalam arah tersebut, di mana ia mengambil nombor yang sama jika kosong. Sebuah monitor mengekalkan ruang kerjanya apabila anda mencabutnya: ruang kerja itu bergabung dengan ruang kerja skrin lain, dinomborkan selepas yang sudah ada, dan kembali di bawah nombor lamanya apabila monitor kembali.

Jika anda menahan `Super` dan menggunakan tetikus untuk mengklik pada tetingkap, anda akan dapat menyusun semula di mana ia duduk. Jika anda menahan `Super` dan menggunakan butang kanan pada tetikus, anda boleh mengubah saiz tetingkap dengan bebas.

Anda menutup tetingkap dengan `Super + W` atau `Super + Q` (dan menutup semua tetingkap dengan `Ctrl + Alt + Delete`).

Anda juga boleh pergi skrin penuh dengan `Super + F` atau malah hanya lebar penuh (mengekalkan bar atas) dengan `Super + Alt + F` atau skrin penuh dalam tetingkap dengan `Super + Ctrl + F` (bagus untuk YouTube!).

### Susun atur dwindle lwn. tatalan

Susun atur lalai Omarchy dipanggil dwindle. Ia mengekalkan semua tetingkap yang anda buka pada satu ruang kerja kelihatan pada setiap masa, walaupun ia terpaksa mengecilkannya.

 ![navigation-dwindle-layout](images/navigation-dwindle-layout.webp)

Tetapi anda juga boleh memilih untuk menukar ruang kerja kepada susun atur tatalan di mana tetingkap berbaris bersebelahan, melampaui tepi paparan yang kelihatan. Atau anda boleh menjadikannya terapung, di mana tetingkap bertindih dengan bebas dan anda meletakkannya sendiri.

Menekan `Super + L` menjadikan satu ruang kerja terapung, menekannya lagi menjadikannya menatal, dan tekanan ketiga mengembalikannya ke dwindle. `Super + Alt + L` pergi melalui mereka ke arah berlawanan. Tetingkap yang memang terapung — tetingkap yang anda keluarkan dengan `Super + T`, atau aplikasi yang sentiasa dibuka secara terapung — kekal terapung apabila ruang kerja kembali kepada jubin. Bar atas menandakan ruang kerja yang anda gunakan dengan susun aturnya: segi empat sama untuk dwindle, segi tiga untuk terapung, dan bulatan untuk tatalan. Mengklik tanda itu juga mengitar susun atur, dan begitu juga kekunci paparan pada komputer riba yang mempunyai satu.

 ![navigation-scrolling-layout](images/navigation-scrolling-layout.webp)

Pilihan ini adalah bagi setiap ruang kerja, dan ia kekal. Jadi anda boleh mengekalkan ruang kerja 1 pada dwindle untuk pelayaran dan ruang kerja 2 pada tatalan untuk kod, dan mereka akan kembali seperti itu selepas dimulakan semula.

Jika anda ingin menggunakan susun atur tatalan sebagai lalai, anda boleh menetapkannya dalam `~/.config/hypr/looknfeel.lua`:

```lua
hl.config({
  general = {
    layout = "scrolling",
  },
})
```

### Ruang kerja terapung

Ruang kerja terapung berfungsi seperti desktop tradisional: tetingkap bertindih, dan anda mengalih serta mengubah saiznya sendiri. Setiap tetingkap mendapat bar tajuk dalam warna tema anda, dengan butang untuk meminimumkan, memaksimumkan, dan menutup. `Super + M` juga meminimumkan tetingkap yang difokus. Tetingkap yang diminimumkan menunggu dalam dok; klik aplikasinya untuk membawanya kembali. Klik tetingkap untuk membawanya ke depan. Ubah saiznya dari mana-mana tepi atau sudut. Klik dua kali bar tajuk untuk memaksimumkan tetingkap sambil mengekalkan bar atas kelihatan, dan sekali lagi untuk mendapatkan saiz lamanya kembali. Chrome dan pelayar berasaskan Chromium lain, Disks dan Document Viewer melangkau bar tajuk dan menggunakan pengepala mereka sendiri sebaliknya; `Super + Alt + F` memaksimumkan mereka, dan `Super + M` meminimumkan mereka.

Setiap ruang kerja mempunyai dok, dengan aplikasi yang disematkan, semua yang sedang berjalan, dan grid setiap aplikasi di sebalik butang aplikasi, yang juga dibuka oleh `Super + Alt + Space` dan _Aplikasi_ dalam menu Omarchy. Klik kanan aplikasi pada grid, atau tekan `Delete`, untuk menyahpasangnya. Klik aplikasi untuk membukanya, atau untuk membawa tetingkapnya ke depan; klik lagi untuk berkitar melalui tetingkapnya. Files hanya membawa kembali tetingkap dari ruang kerja yang anda gunakan dan sebaliknya membuka yang baharu, dan Terminal dan Agent sentiasa memulakan satu lagi, walaupun tetingkap yang diminimumkan kembali dahulu. Klik tengah membuka tetingkap baharu. Seret ikon sepanjang dok untuk mengalihkannya; menyeret aplikasi yang berjalan ke antara yang lain mengekalnya di sana. Klik kanan untuk mengekalkan aplikasi dalam dok, mengeluarkannya, atau menamatkannya. Dok kekal kelihatan semasa ruang kerja kosong, dan sebaik sahaja ruang kerja mempunyai tetingkap ia bersembunyi sehingga penunjuk mencapai tepinya. Tetingkap skrin penuh menyembunyikannya sepenuhnya. Seret butang aplikasi ke arah tepi skrin lain untuk mengalihkan dok ke sana. Klik kanan padanya untuk _Kedudukan_, untuk memilih tepi, _Susun Atur_, untuk menetapkan susun atur lalai seperti yang dilakukan oleh _Penampilan > Susun Atur Ruang Kerja_, dan _Keterlihatan_, untuk mengekalkan dok sentiasa hidup, membiarkan aplikasi pertama menyembunyikannya, atau mengekalnya sentiasa tersembunyi. `omarchy dock visibility always` menetapkan itu dari terminal. Kedudukan juga di bawah _Penampilan > Dok > Kedudukan Dok_, dan `omarchy dock position left` menetapkannya dari terminal. Aplikasi yang anda kekalkan dalam dok pudar semasa mereka tidak berjalan. Untuk mengekalkan dok hanya kepada ruang kerja terapung, gunakan _Penampilan > Dok > Dok Hanya pada Terapung_ atau `omarchy dock tiling off`.

Ruang kerja baharu, dan mana-mana yang anda belum beri susun atur sendiri dengan `Super + L`, menggunakan susun atur lalai. Menukar lalai menetapkan semula setiap ruang kerja tanpa tetingkap kepadanya, manakala ruang kerja yang mempunyai tetingkap di atasnya mengekalkan susun atur yang dimilikinya. Tetingkap yang diminimumkan ke dok masih dikira sebagai tetingkap pada ruang kerja yang ditinggalkannya. Pilihnya di bawah _Penampilan > Susun Atur Ruang Kerja_: Jubin, Terapung, atau Tatalan. `omarchy hyprland workspace layout default scrolling` menetapkannya dari terminal.

### Mengumpulkan tetingkap

Tetingkap boleh dikumpulkan menggunakan `Super + G`. Sebaik sahaja anda berada dalam kumpulan, setiap tetingkap yang anda mulakan semasa kumpulan itu aktif akan tergolong dalam kumpulan. Anda boleh bergerak antara tetingkap berkumpulan ini menggunakan `Super + Ctrl + Arrow Left/Right` atau `Super + Alt + 1/2/3/4` untuk pergi terus ke tetingkap berkumpulan mengikut susunan.

Anda boleh mengalihkan tetingkap keluar daripada kumpulan dengan `Super + Alt + G` atau meleraikan seluruh kumpulan dengan menekan `Super + G` lagi. Akhir sekali, anda boleh mengalihkan tetingkap di luar kumpulan ke dalamnya dengan `Super + Alt + Arrows`.

### Mengeluarkan tetingkap

Anda boleh mengeluarkan tetingkap daripada peruntukan ruang kerjanya dengan `Super + O`. Itu akan menyematnya sebagai tetingkap terapung yang mengikuti anda di mana-mana ruang kerja yang anda pergi. Hebat untuk pemain video dan sebagainya.

 ![navigation-popped-window](images/navigation-popped-window.webp)

### Ruang kerja scratchpad

Terdapat ruang kerja scratchpad khas bersaiz penuh yang menindih mana-mana ruang kerja yang anda gunakan sekarang. Anda mengakses apa yang ada di atasnya menggunakan `Super + S`, dan anda meletakkan tetingkap di sana menggunakan `Super + Alt + S`.

Ia berfungsi dengan baik untuk kawalan atau terminal yang anda ingin berinteraksi dengan cepat tanpa meninggalkan ruang kerja semasa.

### Konsol Quake

Akhir sekali, terdapat konsol Quake separuh ketinggian yang menjunam ke bawah menindih mana-mana ruang kerja yang anda gunakan sekarang. Togolnya dengan `Super + the key above Tab` (grave pada susun atur US), dan letakkan tetingkap di sana menggunakan `Super + Shift + the key above Tab`.

Kali pertama ia dibuka, ia memulakan agen lalai anda, atau meminta anda memilih satu jika anda belum memilih satu lagi. Selagi konsol memegang satu tetingkap sahaja, ia menjunam sebagai panel berpusat dan bukannya merentangi skrin. Letakkan aplikasi kedua di atasnya dan ia kembali ke lebar penuh, jadi kedua-duanya mempunyai ruang untuk duduk bersebelahan.

Untuk mengalihkan tetingkap keluar daripada sama ada scratchpad atau konsol, hantar terus ke ruang kerja lain dengan sesuatu seperti `Super + Shift + 1`.

### Ia memerlukan sedikit masa untuk membiasakan diri!

Ia memerlukan sedikit masa untuk membiasakan diri menavigasi desktop anda seperti ini, tetapi sebaik sahaja anda melakukannya, ia akan sukar untuk kembali kepada pengalaman desktop tradisional yang dipacu tetikus!
