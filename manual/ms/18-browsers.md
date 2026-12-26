# Pelayar

Omarchy disertakan dengan [Google Chrome](https://www.google.com/chrome/) sebagai pelayar lalai. `Super + Shift + Return` (atau `Super + Shift + B`) membukanya, dan `Super + Shift + Alt + B` membuka tetingkap peribadi. Ia ditemakan agar sepadan dengan keseluruhan sistem anda, dan di dalamnya semua [aplikasi web](19-web-apps.md) dijalankan.

![Google Chrome dalam tema Omarchy yang memaparkan omarchy.org](images/browsers-chrome.webp)

Chrome dibuka terus ke tetingkap pelayar: tiada skrin alu-aluan atau gesaan log masuk, statistik penggunaan dan laporan ranap tidak dihantar kepada Google, dan gesaan privasi iklan dimatikan. Anda masih boleh log masuk ke akaun Google anda daripada butang profil pada bila-bila masa anda mahukan penyegerakan.

Jika Chrome tidak kena dengan citarasa anda, anda tidak terikat dengannya. Di bawah _Install > Browser_ dalam menu Omarchy anda akan menemui [Chromium](https://www.chromium.org/) (binaan sumber terbuka biasa yang menjadi asas Chrome), Edge, Brave, Brave Origin, Firefox, [Zen](https://zen-browser.app/), dan [Ladybird](https://ladybird.org/) (Edge pada mesin x86 sahaja). Pilih satu dan Omarchy akan memasangnya, menyediakannya dengan tetapan lalai yang munasabah, dan menggunakan tema semasa anda padanya.

## Menjadikan satu sebagai lalai

Memasang pelayar tidak menaikkannya sebagai lalai. Untuk menukar, pergi ke _Setup > Defaults > Browser_ dan pilih satu. Pelayar lalai semasa ditandakan dengan tanda semak, dan memilih pelayar yang belum anda miliki akan memasangnya terlebih dahulu.

Dari terminal, arahannya ialah:

```bash
omarchy default browser firefox
```

Jalankannya tanpa argumen dan ia akan memberitahu anda pelayar lalai semasa. Ini menetapkan lalai untuk keseluruhan sistem, jadi bukan hanya kekunci pintas Omarchy yang mengikutinya. Apa-apa sahaja yang membuka pautan, daripada aplikasi sembang hinggalah arahan terminal, akan pergi ke pelayar yang anda pilih.

## Copy URL dan Download Video

Pelayar keluarga Chromium (Chromium itu sendiri, Chrome, Edge, Brave, dan Brave Origin) disertakan dengan tiga sambungan Omarchy: dua yang mencapai keluar dari pelayar dan masuk ke seluruh sistem anda, dan satu yang mengemas WhatsApp.

**Copy URL** meletakkan alamat tab semasa pada papan klip anda dengan `Alt + Shift + L`. Itu lebih pantas daripada mengklik ke dalam bar alamat dan menyalin, dan kerana ia melalui papan klip sistem dan bukannya papan klip pelayar, anda mendapat pemberitahuan Omarchy yang mengesahkannya dan URL itu segera tersedia dalam [sejarah papan klip](11-unified-clipboard-history.md) dan setiap aplikasi lain. Terdapat juga butang bar alat, jika anda lebih suka mengklik.

**Download Video** mengambil video yang sedang dimainkan pada halaman yang anda lihat dengan `Alt + Shift + D`. Ia menyerahkan URL itu kepada [yt-dlp](https://github.com/yt-dlp/yt-dlp), jadi ia berfungsi pada jauh lebih banyak laman daripada YouTube, dan muat turun itu tiba di `~/Videos`. Pemberitahuan mengikuti muat turun itu dengan nama dan saiznya, dan memainkan video itu apabila anda mengkliknya pada akhirnya. Jika muat turun gagal, ia memberitahu sebabnya dan menawarkan untuk mencuba lagi. Tetapkan `OMARCHY_YTDLP_DIR` jika anda mahu fail-fail itu pergi ke tempat lain. Lihat [FAQ](51-faq.md) untuk mengetahui tempat meletakkan pemboleh ubah persekitaran.

Kedua-dua sambungan itu berkomunikasi dengan Omarchy melalui pembantu kecil yang dipasang untuk anda bersama pelayar itu. Itulah bahagian yang membolehkan video halaman web tiba di direktori utama anda dan URL tiba dalam sejarah papan klip anda, sesuatu yang tidak boleh dilakukan oleh sambungan biasa dengan sendirinya.

**WhatsApp Slim** menjadikan WhatsApp Web mengikuti tema sistem anda dan melipat senarai sembangnya apabila tetingkap sempit.

Ini hanya untuk keluarga Chromium. Firefox dan Zen tidak mendapatnya.

## Firefox dan Zen

Firefox dan Zen ialah keluarga yang berbeza, jadi ia mendapat layanan yang berbeza: Omarchy menyediakannya dengan tetapan lalai yang munasabah dan menukarkannya ke mod Wayland asli (Wayland ialah sistem paparan yang digunakan Omarchy), yang anda mahukan untuk penskalaan pecahan dan penatalan pad sentuh yang lancar.

Ia tidak mendapat sambungan Chromium di atas, dan ia tidak ditemakan oleh Omarchy, jadi bahagian-bahagian pengalaman itu terserah kepada anda untuk menyediakannya.

## Ladybird

Ladybird ialah pelayar yang ditulis dari kosong, dengan enjinnya sendiri dan bukannya enjin Chromium atau Firefox. Ia masih dalam alfa, jadi jangkakan laman yang belum berfungsi, dan Omarchy memasangnya sebagaimana ia datang: tiada sambungan, tiada tema, tiada dasar. Ia juga tiada tetingkap peribadi, jadi `Super + Shift + Alt + B` membukanya dengan profil sementara yang dipadam apabila anda menutupnya. [Aplikasi web](19-web-apps.md) terus berjalan dalam Chrome atau Chromium.

## Mengalih keluar semula

Mana-mana pelayar ini, termasuk Chrome, boleh dialih keluar semula di bawah _Remove > Browser_. Pautan kemudian akan pergi ke Chrome atau Chromium sekiranya yang satu lagi masih dipasang.
