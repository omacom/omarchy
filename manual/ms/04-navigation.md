# Navigasi

Segala-galanya dalam Omarchy berlaku melalui papan kekunci — _SEGALA-GALANYA!_ Apabila sistem mula-mula dimulakan, anda benar-benar tidak dapat melakukan apa-apa dengan tetikus sahaja. Tetapi anda boleh tekan `Super + Space` untuk memaparkan Omarchy Menu dan dari sini anda boleh melakukan hampir segala-galanya.

Tetapi menu Omarchy itu pun tidak dimaksudkan sebagai cara utama untuk mengendalikan sistem pada kebanyakan masa. Kita boleh melakukannya dengan lebih pantas daripada itu! Semua aplikasi yang paling penting diikat terus kepada kekunci pintas individu. Anda memulakan terminal dengan `Super + Return` dan pelayar dengan `Super + Shift + Return`. Cuba lakukan satu demi satu, dan anda akan melihat keajaiban penjubinan Hyprland beraksi:

 ![navigation-browser-terminal](images/navigation-browser-terminal.webp)

Anda kemudian boleh tekan `Super + J` untuk menyusunnya bertindih di atas satu sama lain dan bukannya bersebelahan:

 ![navigation-stacked](images/navigation-stacked.webp)

Tekan `Super + J` lagi untuk mengembalikannya ke kedudukan bersebelahan. Kemudian cuba `Super + Shift + Arrow Right` semasa berada dalam pelayar untuk menukar tetingkap.

Sekarang cuba `Super + Shift + T` untuk memulakan monitor Activity. Ia akan muncul sebagai tetingkap terapung, dengan bar tajuk untuk menyeretnya dan butang untuk meminimumkan, memaksimumkan, menjubin, dan menutupnya. Setiap tetingkap terapung mendapat satu, di mana-mana ia berada. Anda boleh menjubinnya menggunakan butang jubinnya atau `Super + T` (dan tekan itu lagi untuk menjadikannya terapung semula, kerana tetingkap berjubin tidak mempunyai bar tajuk). Sekarang tekan `Super + Shift + F` untuk membuka pengurus fail. Anda akan mendapat persediaan empat hala yang kemas:

 ![navigation-fourway-tiling](images/navigation-fourway-tiling.webp)

Anda menavigasi antara tetingkap yang anda mahu aktifkan dengan `Super + Arrow`. Ini akan menukar fokus dan menggerakkan kursor ke tengah aplikasi baharu. Di tepi skrin, ia diteruskan ke monitor di sebelah itu.

Jika anda tekan `Super + Shift + 2`, anda akan mengalihkan aplikasi yang sedang difokuskan ke ruang kerja kedua. `Super + Shift + 1` mengalihkannya kembali. (Dan `Super + Shift + Alt + 2` akan mengalihkan aplikasi yang sedang difokuskan ke ruang kerja kedua tanpa beralih kepadanya).

Dengan lebih daripada satu monitor, setiap monitor mempunyai ruang kerja 1 hingga 10 tersendiri. `Super + 2` pergi ke ruang kerja kedua monitor yang anda berada padanya, dan bar atas setiap monitor menunjukkan ruang kerjanya sendiri dan ruang kerja yang sedang dipaparkannya. `Super + Tab` mengitar melalui ruang kerja pada monitor yang anda berada padanya. `Super + Shift + Ctrl + Arrows` mengalihkan tetingkap yang anda berada padanya ke monitor dalam arah itu, ke ruang kerja yang sedang dipaparkannya, dan `Super + Shift + Alt + Arrows` mengalihkan ruang kerja yang anda berada padanya ke monitor dalam arah itu, di mana ia mengambil nombor yang sama jika ia kosong. Monitor mengekalkan ruang kerjanya apabila anda mencabutnya: ia menyertai ruang kerja skrin lain, dinomborkan selepas ruang kerja yang sudah ada padanya, dan kembali dengan nombor lamanya apabila monitor itu kembali.

Jika anda menahan `Super` dan menggunakan tetikus untuk mengklik pada tetingkap, anda akan dapat menyusun semula kedudukannya. Jika anda menahan `Super` dan menggunakan butang kanan pada tetikus, anda boleh mengubah saiz tetingkap dengan bebas.

Anda menutup tetingkap dengan `Super + W` atau `Super + Q` (dan menutup semua tetingkap dengan `Ctrl + Alt + Delete`).

Anda juga boleh pergi ke skrin penuh dengan `Super + F` atau hanya lebar penuh (mengekalkan bar atas) dengan `Super + Alt + F` atau skrin penuh dalam tetingkap dengan `Super + Ctrl + F` (sesuai untuk YouTube!).

### Susun atur dwindle lwn tatal

Susun atur lalai Omarchy dipanggil dwindle. Ia memastikan semua tetingkap yang anda buka pada satu ruang kerja sentiasa kelihatan pada setiap masa, walaupun ia terpaksa mengecilkannya.

 ![navigation-dwindle-layout](images/navigation-dwindle-layout.webp)

Tetapi anda juga boleh memilih untuk menjadikan ruang kerja sebagai susun atur tatal di mana tetingkap disusun bersebelahan, melampaui tepi paparan yang kelihatan. Atau anda boleh menjadikannya terapung, di mana tetingkap bertindih secara bebas dan anda meletakkannya sendiri.

Menekan `Super + L` menjadikan satu ruang kerja terapung, menekannya lagi menjadikannya tatal, dan tekanan ketiga mengembalikannya kepada dwindle. `Super + Alt + L` melaluinya ke arah sebaliknya. Tetingkap yang memang terapung — tetingkap yang anda keluarkan dengan `Super + T`, atau aplikasi yang sentiasa dibuka secara terapung — kekal terapung apabila ruang kerja kembali kepada penjubinan. Bar atas menandakan ruang kerja yang anda berada padanya dengan susun aturnya: segi empat sama untuk dwindle, segi tiga untuk terapung, dan bulatan untuk tatal. Mengklik tanda itu juga mengitar susun atur, begitu juga kekunci paparan pada komputer riba yang mempunyainya.

 ![navigation-scrolling-layout](images/navigation-scrolling-layout.webp)

Pilihan ini adalah mengikut ruang kerja, dan ia kekal. Jadi anda boleh kekalkan ruang kerja 1 pada dwindle untuk pelayaran dan ruang kerja 2 pada tatal untuk kod, dan ia akan kembali seperti itu selepas dimulakan semula.

Jika anda ingin menggunakan susun atur tatal sebagai lalai, anda boleh menetapkannya dalam `~/.config/hypr/looknfeel.lua`:

```lua
hl.config({
  general = {
    layout = "scrolling",
  },
})
```

### Ruang kerja terapung

Ruang kerja terapung berfungsi seperti desktop tradisional: tetingkap bertindih, dan anda mengalih serta mengubah saiznya sendiri. Setiap tetingkap mendapat bar tajuk dalam warna tema anda, dengan butang untuk meminimumkan, memaksimumkan, menjubin, dan menutup. `Super + M` juga meminimumkan tetingkap yang difokuskan. Tetingkap yang diminimumkan menunggu dalam dok; klik aplikasinya untuk membawanya kembali. Klik tetingkap untuk membawanya ke hadapan. Ubah saiznya dari mana-mana tepi atau sudut. Klik dua kali bar tajuk untuk memaksimumkan tetingkap sambil mengekalkan bar atas dalam pandangan, dan sekali lagi untuk mendapatkan semula saiz lamanya. Chrome dan pelayar berasaskan Chromium lain, Disks dan Document Viewer melangkau bar tajuk dan menggunakan pengepala mereka sendiri sebaliknya; `Super + Alt + F` memaksimumkannya, dan `Super + M` meminimumkannya.

Setiap ruang kerja mempunyai dok, dengan aplikasi yang anda sematkan, segala yang sedang berjalan, dan grid setiap aplikasi di sebalik butang aplikasi, yang turut dibuka oleh `Super + Alt + Space` dan _Apps_ dalam menu Omarchy. Klik kanan aplikasi pada grid, atau tekan `Delete`, untuk menyahpasangnya. Klik aplikasi untuk membukanya, atau untuk membawa tetingkapnya ke hadapan; klik lagi untuk mengitar melalui tetingkapnya. Files hanya membawa kembali tetingkap dari ruang kerja yang anda berada padanya dan sebaliknya membuka tetingkap baharu, dan Terminal dan Agent sentiasa memulakan yang lain, walaupun tetingkap yang diminimumkan akan kembali dahulu. Klik tengah membuka tetingkap baharu. Seret ikon di sepanjang dok untuk mengalihkannya; menyeret aplikasi yang sedang berjalan masuk ke antara yang lain akan mengekalkannya di sana. Klik kanan untuk mengekalkan aplikasi dalam dok, mengeluarkannya, atau menutupnya. Dok kekal terdedah semasa ruang kerja kosong, dan sebaik sahaja ruang kerja mempunyai tetingkap ia bersembunyi sehingga penuding mencapai tepinya. Tetingkap skrin penuh menyembunyikannya sepenuhnya. Seret butang aplikasi ke arah tepi skrin yang lain untuk mengalihkan dok ke sana. Klik kanan padanya untuk _Position_, untuk memilih tepi, _Layout_, untuk menetapkan susun atur lalai seperti yang dilakukan oleh _Appearance > Workspace Layout_, dan _Visibility_, untuk mengekalkan dok sentiasa hidup, membiarkan aplikasi pertama menyembunyikannya, atau mengekalkannya sentiasa tersembunyi. `omarchy dock visibility always` menetapkan itu dari terminal. Kedudukan itu juga berada di bawah _Appearance > Dock > Dock Position_, dan `omarchy dock position left` menetapkannya dari terminal. Aplikasi yang anda kekalkan dalam dok menjadi pudar semasa ia tidak berjalan. Untuk mengekalkan dok hanya pada ruang kerja terapung, gunakan _Appearance > Dock > Dock Only on Floating_ atau `omarchy dock tiling off`.

Ruang kerja baharu, dan mana-mana yang belum anda berikan susun aturnya sendiri dengan `Super + L`, menggunakan susun atur lalai. Mengubah lalai menetapkan semula setiap ruang kerja tanpa tetingkap kepadanya, manakala ruang kerja yang mempunyai tetingkap padanya mengekalkan susun atur yang dimilikinya. Tetingkap yang diminimumkan ke dok masih dikira sebagai tetingkap pada ruang kerja yang ditinggalkannya. Pilihnya di bawah _Appearance > Workspace Layout_: Tiling, Floating, atau Scrolling. `omarchy hyprland workspace layout default scrolling` menetapkannya dari terminal.

### Mengumpulkan tetingkap

Tetingkap boleh dikumpulkan menggunakan `Super + G`. Sebaik sahaja anda berada dalam kumpulan, setiap tetingkap yang anda mulakan semasa ia aktif akan menjadi sebahagian daripada kumpulan itu. Anda boleh bergerak antara tetingkap berkumpulan ini menggunakan `Super + Ctrl + Arrow Left/Right` atau `Super + Alt + 1/2/3/4` untuk pergi terus kepada tetingkap berkumpulan mengikut susunan.

Anda boleh mengalihkan tetingkap keluar daripada kumpulan dengan `Super + Alt + G` atau membongkar keseluruhan kumpulan dengan menekan `Super + G` lagi. Akhir sekali, anda boleh mengalihkan tetingkap di luar kumpulan masuk ke dalamnya dengan `Super + Alt + Arrows`.

### Mengeluarkan tetingkap

Anda boleh mengeluarkan tetingkap daripada peruntukan ruang kerjanya dengan `Super + O`. Itu akan menyematnya sebagai tetingkap terapung yang mengikuti anda ke mana-mana ruang kerja yang anda pergi. Sesuai untuk pemain video dan seumpamanya.

 ![navigation-popped-window](images/navigation-popped-window.webp)

### Ruang kerja scratchpad

Terdapat ruang kerja scratchpad khas bersaiz penuh yang menindih apa-apa ruang kerja yang anda berada padanya sekarang. Anda mengakses apa yang ada padanya menggunakan `Super + S`, dan anda meletakkan tetingkap di sana menggunakan `Super + Alt + S`.

Ia sesuai untuk kawalan atau terminal yang anda mahu gunakan dengan cepat tanpa meninggalkan ruang kerja semasa.

### Konsol Quake

Akhir sekali, terdapat konsol Quake setengah ketinggian yang jatuh menindih apa-apa ruang kerja yang anda berada padanya sekarang. Togolnya dengan `Super + the key above Tab` (grave pada susun atur US), dan letakkan tetingkap di sana menggunakan `Super + Shift + the key above Tab`.

Kali pertama ia dibuka, ia memulakan ejen lalai anda, atau meminta anda memilih satu jika anda belum memilihnya lagi. Semasa konsol menempatkan satu tetingkap, ia jatuh sebagai panel berpusat dan bukannya merentangi skrin. Letakkan aplikasi kedua padanya dan ia kembali kepada lebar penuh, supaya kedua-duanya mempunyai ruang untuk berada bersebelahan.

Untuk mengalihkan tetingkap keluar daripada scratchpad atau konsol, hantar ia terus ke ruang kerja lain dengan sesuatu seperti `Super + Shift + 1`.

### Perlu sedikit masa untuk membiasakan diri!

Ia mengambil sedikit masa untuk membiasakan diri menavigasi desktop anda seperti ini, tetapi sebaik sahaja anda biasa, sukar untuk kembali kepada pengalaman desktop tradisional yang dipacu tetikus!
