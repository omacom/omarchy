# Navigasi

Segala-galanya dalam Omarchy berlaku melalui papan kekunci — _SEGALA-GALANYA!_ Apabila sistem mula-mula dimulakan, anda secara harfiahnya tidak boleh buat apa-apa hanya dengan tetikus. Tetapi anda boleh tekan `Super + Space` untuk memaparkan Menu Omarchy dan dari sini anda boleh buat hampir segala-galanya.

Tetapi menu Omarchy itu pun sebenarnya bukan cara utama untuk mengendalikan sistem pada kebanyakan masa. Kita boleh buat lebih pantas daripada itu! Semua aplikasi terpenting diikat terus kepada kekunci pintas tersendiri. Anda mulakan terminal dengan `Super + Return` dan pelayar dengan `Super + Shift + Return`. Cuba buat satu demi satu, dan anda akan lihat keajaiban penyusunan jubin Hyprland beraksi:

 ![navigation-browser-terminal](images/navigation-browser-terminal.webp)

Kemudian anda boleh tekan `Super + J` untuk menyusunnya bertindan di atas satu sama lain dan bukannya bersebelahan:

 ![navigation-stacked](images/navigation-stacked.webp)

Tekan `Super + J` sekali lagi untuk mengembalikannya ke kedudukan bersebelahan. Kemudian cuba `Super + Shift + Arrow Right` semasa berada dalam pelayar untuk menukar kedudukan tetingkap.

Sekarang cuba `Super + Shift + T` untuk memulakan Activity monitor. Ia akan muncul sebagai tetingkap terapung, dengan bar tajuk untuk menyeretnya dan butang untuk meminimumkan, memaksimumkan, menjubinkannya dan menutupnya. Setiap tetingkap terapung mendapat satu bar tajuk, di mana-mana sahaja ia berada. Anda boleh menjubinkannya menggunakan butang jubinnya atau `Super + T` (dan tekan sekali lagi untuk menjadikannya terapung semula, kerana tetingkap berjubin tidak mempunyai bar tajuk). Sekarang tekan `Super + Shift + F` untuk membuka pengurus fail. Anda akan mendapat susunan empat hala yang kemas:

 ![navigation-fourway-tiling](images/navigation-fourway-tiling.webp)

Anda menavigasi antara tetingkap yang anda mahu aktifkan dengan `Super + Arrow`. Ini akan menukar fokus dan menggerakkan kursor ke tengah aplikasi baharu. Di pinggir skrin, ia berterusan ke monitor di sebelah itu.

Jika anda tekan `Super + Shift + 2`, anda akan menggerakkan aplikasi berfokus semasa ke ruang kerja kedua. `Super + Shift + 1` mengembalikannya. (Dan `Super + Shift + Alt + 2` akan menggerakkan aplikasi berfokus semasa ke ruang kerja kedua tanpa beralih kepadanya).

Dengan lebih daripada satu monitor, setiap monitor mempunyai ruang kerja 1 hingga 10 tersendiri. `Super + 2` pergi ke ruang kerja kedua pada monitor yang anda sedang gunakan, dan bar atas setiap monitor menunjukkan ruang kerjanya sendiri dan yang sedang dipaparkan. `Super + Tab` berkitar melalui ruang kerja pada monitor yang anda sedang gunakan. `Super + Shift + Ctrl + Arrows` menggerakkan tetingkap yang anda sedang gunakan ke monitor dalam arah itu, ke ruang kerja yang sedang dipaparkannya, dan `Super + Shift + Alt + Arrows` menggerakkan ruang kerja yang anda sedang gunakan ke monitor dalam arah itu, di mana ia mengambil nombor yang sama jika nombor itu kosong. Monitor mengekalkan ruang kerjanya apabila anda mencabutnya: ruang kerja itu menyertai ruang kerja skrin lain, dinomborkan selepas ruang kerja yang sudah ada padanya, dan kembali ke nombor asalnya apabila monitor itu kembali.

Jika anda menahan `Super` dan menggunakan tetikus untuk mengklik tetingkap, anda boleh menyusun semula kedudukannya. Jika anda menahan `Super` dan menggunakan butang kanan tetikus, anda boleh mengubah saiz tetingkap dengan bebas.

Anda menutup tetingkap dengan `Super + W` atau `Super + Q` (dan menutup semua tetingkap dengan `Ctrl + Alt + Delete`).

Anda juga boleh pergi ke skrin penuh dengan `Super + F` atau hanya lebar penuh (mengekalkan bar atas) dengan `Super + Alt + F` atau skrin penuh dalam tetingkap dengan `Super + Ctrl + F` (bagus untuk YouTube!).

### Susun atur dwindle vs tatalan

Susun atur lalai Omarchy dipanggil dwindle. Ia memastikan semua tetingkap yang anda buka pada satu ruang kerja sentiasa kelihatan pada setiap masa, walaupun ia terpaksa mengecilkannya.

 ![navigation-dwindle-layout](images/navigation-dwindle-layout.webp)

Tetapi anda juga boleh memilih untuk menjadikan ruang kerja kepada susun atur tatalan di mana tetingkap disusun bersebelahan, melepasi pinggir paparan yang kelihatan. Atau anda boleh menjadikannya terapung, di mana tetingkap bertindih dengan bebas dan anda meletakkannya sendiri.

Menekan `Super + L` menjadikan satu ruang kerja terapung, menekannya sekali lagi menjadikannya tatalan, dan tekanan ketiga mengembalikannya kepada dwindle. `Super + Alt + L` melaluinya mengikut arah sebaliknya. Tetingkap yang sememangnya terapung — tetingkap yang anda keluarkan dengan `Super + T`, atau aplikasi yang sentiasa dibuka secara terapung — kekal terapung apabila ruang kerja kembali kepada penyusunan jubin. Bar atas menandakan ruang kerja yang anda sedang gunakan dengan susun aturnya: segi empat sama untuk dwindle, segi tiga untuk terapung dan bulatan untuk tatalan. Mengklik tanda itu juga berkitar melalui susun atur, begitu juga kekunci paparan pada komputer riba yang mempunyainya.

 ![navigation-scrolling-layout](images/navigation-scrolling-layout.webp)

Pilihan ini adalah mengikut ruang kerja, dan ia kekal. Jadi anda boleh mengekalkan ruang kerja 1 pada dwindle untuk pelayaran dan ruang kerja 2 pada tatalan untuk kod, dan ia akan kembali seperti itu selepas dimulakan semula.

Jika anda ingin menggunakan susun atur tatalan sebagai lalai, anda boleh menetapkannya dalam `~/.config/hypr/looknfeel.lua`:

```lua
hl.config({
  general = {
    layout = "scrolling",
  },
})
```

### Ruang kerja terapung

Ruang kerja terapung berfungsi seperti desktop tradisional: tetingkap bertindih, dan anda menggerakkan serta mengubah saiznya sendiri. Setiap tetingkap mendapat bar tajuk dalam warna tema anda, dengan butang untuk meminimumkan, memaksimumkan, menjubin dan menutup. `Super + M` juga meminimumkan tetingkap berfokus. Tetingkap yang diminimumkan menunggu dalam dok; klik aplikasinya untuk membawanya kembali. Klik tetingkap untuk membawanya ke hadapan. Ubah saiznya dari mana-mana pinggir atau sudut. Klik dua kali bar tajuk untuk memaksimumkan tetingkap sambil mengekalkan bar atas, dan sekali lagi untuk mendapatkan semula saiz lamanya. Chrome dan pelayar berasaskan Chromium lain, Disks dan Document Viewer melangkau bar tajuk dan menggunakan pengepala mereka sendiri; `Super + Alt + F` memaksimumkannya, dan `Super + M` meminimumkannya.

Setiap ruang kerja mempunyai dok, dengan aplikasi tersemat anda, semua yang sedang berjalan dan grid semua aplikasi di belakang butang aplikasi, yang juga dibuka oleh `Super + Alt + Space` dan _Apps_ dalam menu Omarchy. Klik kanan aplikasi pada grid, atau tekan `Delete`, untuk menyahpasangnya. Klik aplikasi untuk membukanya, atau untuk membawa tetingkapnya ke hadapan; klik sekali lagi untuk berkitar melalui tetingkapnya. Files hanya membawa kembali tetingkap dari ruang kerja yang anda sedang gunakan dan jika tidak akan membuka tetingkap baharu, dan Terminal dan Agent sentiasa memulakan tetingkap lain, walaupun tetingkap yang diminimumkan akan kembali dahulu. Klik tengah membuka tetingkap baharu. Seret ikon di sepanjang dok untuk menggerakkannya; menyeret aplikasi yang sedang berjalan ke tengah-tengah aplikasi lain akan mengekalkannya di situ. Klik kanan untuk mengekalkan aplikasi dalam dok, mengeluarkannya atau menutupnya. Dok kekal terdedah semasa ruang kerja kosong, dan sebaik sahaja ruang kerja mempunyai tetingkap, ia bersembunyi sehingga penuding mencapai pinggirnya. Tetingkap skrin penuh menyembunyikannya sepenuhnya. Seret butang aplikasi ke arah pinggir skrin yang lain untuk menggerakkan dok ke sana. Klik kanan butang itu untuk _Position_, bagi memilih pinggir, _Layout_, bagi menetapkan susun atur lalai seperti yang dilakukan oleh _Appearance > Workspace Layout_, dan _Visibility_, bagi mengekalkan dok sentiasa aktif, membiarkan aplikasi pertama menyembunyikannya atau mengekalkannya sentiasa tersembunyi. `omarchy dock visibility always` menetapkannya dari terminal. Ikon-ikon itu berdiri di atas para-para berkaca yang mengaburkan apa sahaja di belakangnya; _Background > Clear_ dalam menu yang sama membiarkannya kosong sebaliknya, seperti yang dilakukan oleh _Appearance > Dock > Dock Background > Clear Dock_ dan `omarchy dock background none`. Kedudukan juga terdapat di bawah _Appearance > Dock > Dock Position_, dan `omarchy dock position left` menetapkannya dari terminal. Aplikasi yang anda kekalkan dalam dok menjadi pudar semasa ia tidak berjalan. Untuk mematikan dok, gunakan _Appearance > Dock > Dock Visibility > Disable Dock_ atau `omarchy dock visibility off`.

Ruang kerja baharu, dan mana-mana ruang kerja yang belum anda berikan susun atur tersendiri dengan `Super + L`, menggunakan susun atur lalai. Menukar lalai menetapkan semula setiap ruang kerja tanpa tetingkap kepadanya, manakala ruang kerja yang mempunyai tetingkap mengekalkan susun atur yang dimilikinya. Tetingkap yang diminimumkan ke dok masih dikira sebagai tetingkap pada ruang kerja yang ditinggalkannya. Pilihnya di bawah _Appearance > Workspace Layout_: Tiling, Floating atau Scrolling. `omarchy hyprland workspace layout default scrolling` menetapkannya dari terminal.

### Mengumpulkan tetingkap

Tetingkap boleh dikumpulkan menggunakan `Super + G`. Sebaik sahaja anda berada dalam kumpulan, setiap tetingkap yang anda mulakan semasa kumpulan itu aktif akan tergolong dalam kumpulan itu. Anda boleh bergerak antara tetingkap berkumpulan ini menggunakan `Super + Ctrl + Arrow Left/Right` atau `Super + Alt + 1/2/3/4` untuk pergi terus ke tetingkap berkumpulan mengikut susunan.

Anda boleh menggerakkan tetingkap keluar daripada kumpulan dengan `Super + Alt + G` atau membubarkan keseluruhan kumpulan dengan menekan `Super + G` sekali lagi. Akhir sekali, anda boleh menggerakkan tetingkap di luar kumpulan ke dalamnya dengan `Super + Alt + Arrows`.

### Mengeluarkan tetingkap

Anda boleh mengeluarkan tetingkap daripada peruntukan ruang kerjanya dengan `Super + O`. Itu akan menyematnya sebagai tetingkap terapung yang mengikuti anda ke mana-mana ruang kerja yang anda pergi. Hebat untuk pemain video dan seumpamanya.

 ![navigation-popped-window](images/navigation-popped-window.webp)

### Ruang kerja scratchpad

Terdapat ruang kerja scratchpad khas bersaiz penuh yang menindih mana-mana ruang kerja yang anda sedang gunakan. Anda mengakses apa yang ada padanya menggunakan `Super + S`, dan anda meletakkan tetingkap di sana menggunakan `Super + Alt + S`.

Ia berfungsi dengan baik untuk kawalan atau terminal yang anda mahu gunakan dengan cepat tanpa meninggalkan ruang kerja semasa.

### Konsol Quake

Akhir sekali, terdapat konsol Quake separuh ketinggian yang jatuh ke bawah menindih mana-mana ruang kerja yang anda sedang gunakan. Togolnya dengan `Super + the key above Tab` (grave pada susun atur US), dan letakkan tetingkap di sana menggunakan `Super + Shift + the key above Tab`.

Kali pertama ia dibuka, ia memulakan ejen lalai anda, atau meminta anda memilih satu jika anda belum memilihnya lagi. Semasa konsol mengandungi satu tetingkap, ia jatuh sebagai panel berpusat dan bukannya merentangi skrin. Letakkan aplikasi kedua padanya dan ia kembali kepada lebar penuh, supaya kedua-duanya mempunyai ruang untuk duduk bersebelahan.

Untuk menggerakkan tetingkap keluar daripada scratchpad atau konsol, hantarnya terus ke ruang kerja lain dengan sesuatu seperti `Super + Shift + 1`.

### Memang ambil masa untuk biasa!

Ia mengambil sedikit masa untuk membiasakan diri menavigasi desktop anda seperti ini, tetapi sebaik sahaja anda biasa, sukar untuk kembali kepada pengalaman desktop tradisional yang dipacu tetikus!
