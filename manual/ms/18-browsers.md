# Pelayar

Omarchy dibekalkan dengan [Google Chrome](https://www.google.com/chrome/) sebagai pelayar lalai. `Super + Shift + Return` (atau `Super + Shift + B`) membukanya, dan `Super + Shift + Alt + B` membuka tetingkap peribadi. Ia bertemakan supaya sepadan dengan keseluruhan sistem anda, dan di dalamnya semua [aplikasi web](19-web-apps.md) dijalankan.

![Google Chrome dalam tema Omarchy memaparkan omarchy.org](images/browsers-chrome.webp)

Chrome terus membuka tetingkap pelayar: tiada skrin selamat datang atau gesaan log masuk, statistik penggunaan dan laporan ranap tidak dihantar kepada Google, dan gesaan privasi iklan dimatikan. Anda masih boleh log masuk ke akaun Google anda daripada butang profil bila-bila masa anda mahukan penyegerakan.

Jika Chrome bukan citarasa anda, anda tidak terikat dengannya. Di bawah _Install > Browser_ dalam menu Omarchy anda akan menemui [Chromium](https://www.chromium.org/) (binaan sumber terbuka biasa yang menjadi asas Chrome), Edge, Brave, Brave Origin, Firefox, [Zen](https://zen-browser.app/), dan [Ladybird](https://ladybird.org/) (Edge hanya pada mesin x86). Pilih satu dan Omarchy akan memasangnya, menyediakannya dengan tetapan lalai yang munasabah, dan menggunakan tema semasa anda padanya.

## Menetapkan satu sebagai lalai

Memasang pelayar tidak menjadikannya lalai. Untuk menukar, pergi ke _Setup > Defaults > Browser_ dan pilih satu. Lalai semasa ditandakan dengan tanda rait, dan memilih pelayar yang belum anda miliki akan memasangnya terlebih dahulu.

Daripada terminal, arahannya ialah:

```bash
omarchy default browser firefox
```

Jalankannya tanpa argumen dan ia akan memberitahu anda lalai semasa. Ini menetapkan lalai untuk seluruh sistem, jadi bukan hotkey Omarchy sahaja yang mengikutinya. Apa-apa sahaja yang membuka pautan, daripada aplikasi sembang hingga arahan terminal, akan pergi ke pelayar yang anda pilih.

## Salin URL dan Muat Turun Video

Pelayar keluarga Chromium (Chromium sendiri, Chrome, Edge, Brave, dan Brave Origin) dibekalkan dengan tiga sambungan Omarchy: dua yang mencapai keluar dari pelayar dan masuk ke seluruh sistem anda, dan satu yang mengemaskan WhatsApp.

**Copy URL** meletakkan alamat tab semasa pada papan klip anda dengan `Alt + Shift + L`. Itu lebih pantas daripada mengklik ke bar alamat dan menyalin, dan kerana ia melalui papan klip sistem dan bukannya papan klip pelayar, anda mendapat pemberitahuan Omarchy yang mengesahkannya dan URL itu serta-merta tersedia dalam [sejarah papan klip](11-unified-clipboard-history.md) dan setiap aplikasi lain. Terdapat juga butang bar alat, jika anda lebih suka mengklik.

**Download Video** mengambil video yang sedang dimainkan pada halaman yang anda lihat dengan `Alt + Shift + D`. Ia menyerahkan URL kepada [yt-dlp](https://github.com/yt-dlp/yt-dlp), jadi ia berfungsi pada jauh lebih banyak daripada YouTube, dan muat turun itu tiba di `~/Videos`. Kemajuan dipaparkan pada paparan atas skrin yang sama yang digunakan oleh kelantangan dan kecerahan, dikemas kini di tempat yang sama dan bukannya menimbunkan pemberitahuan. Tetapkan `OMARCHY_YTDLP_DIR` jika anda lebih suka fail itu pergi ke tempat lain. Lihat [FAQ](51-faq.md) untuk mengetahui tempat meletakkan pemboleh ubah persekitaran.

Kedua-dua sambungan berkomunikasi dengan Omarchy melalui pembantu kecil yang dipasang untuk anda bersama pelayar. Itulah bahagian yang membolehkan video pada halaman web berakhir dalam direktori rumah anda dan URL berakhir dalam sejarah papan klip anda, sesuatu yang sambungan biasa tidak boleh lakukan sendiri.

**WhatsApp Slim** menjadikan WhatsApp Web mengikut tema sistem anda dan meruntuhkan senarai sembangnya apabila tetingkap sempit.

Ini hanya untuk keluarga Chromium. Firefox dan Zen tidak mendapatnya.

## Firefox dan Zen

Firefox dan Zen ialah keluarga yang berbeza, jadi ia mendapat layanan berbeza: Omarchy menyediakannya dengan tetapan lalai yang munasabah dan menukarkannya kepada mod Wayland natif (Wayland ialah sistem paparan yang digunakan Omarchy), yang anda mahukan untuk penskalaan pecahan dan penatalan pad sentuh yang lancar.

Ia tidak mendapat sambungan Chromium di atas, dan ia tidak bertemakan Omarchy, jadi bahagian pengalaman itu terserah kepada anda untuk menyediakannya.

## Ladybird

Ladybird ialah pelayar yang ditulis dari awal, dengan enjinnya sendiri dan bukannya enjin Chromium atau Firefox. Ia masih dalam alfa, jadi jangkakan tapak yang belum berfungsi, dan Omarchy memasangnya sebagaimana ia datang: tiada sambungan, tiada tema, tiada dasar. Ia juga tiada tetingkap peribadi, jadi `Super + Shift + Alt + B` membukanya dengan profil sementara yang dipadam apabila anda menutupnya. [Aplikasi web](19-web-apps.md) terus berjalan dalam Chrome atau Chromium.

## Mengalih keluar semula

Mana-mana pelayar ini, termasuk Chrome, boleh dialih keluar semula di bawah _Remove > Browser_. Pautan kemudian akan pergi ke Chrome atau Chromium jika yang satu lagi masih dipasang.
