# Browser

Omarchy hadir dengan [Google Chrome](https://www.google.com/chrome/) sebagai browser default. `Super + Shift + Return` (atau `Super + Shift + B`) membukanya, dan `Super + Shift + Alt + B` membuka jendela privat. Temanya disesuaikan agar cocok dengan seluruh sistem Anda, dan di dalamnya lah setiap [aplikasi web](19-web-apps.md) berjalan.

![Google Chrome dalam tema Omarchy menampilkan omarchy.org](images/browsers-chrome.webp)

Chrome langsung membuka jendela browser: tidak ada layar sambutan atau prompt masuk, statistik penggunaan dan laporan crash tidak dikirim ke Google, dan prompt privasi iklan dimatikan. Anda tetap bisa masuk ke akun Google Anda dari tombol profil kapan pun Anda ingin sinkronisasi.

Kalau Chrome bukan selera Anda, Anda tidak harus terjebak dengannya. Di bawah _Install > Browser_ di menu Omarchy Anda akan menemukan [Chromium](https://www.chromium.org/) (build open-source polos asal Chrome dibuat), Edge, Brave, Brave Origin, Firefox, [Zen](https://zen-browser.app/), dan [Ladybird](https://ladybird.org/) (Edge hanya di mesin x86). Pilih satu dan Omarchy akan menginstalnya, menyiapkannya dengan default yang masuk akal, dan menerapkan tema Anda saat ini ke browser tersebut.

## Menjadikan salah satunya sebagai default

Menginstal browser tidak otomatis menjadikannya default. Untuk beralih, buka _Setup > Defaults > Browser_ dan pilih satu. Default saat ini ditandai dengan centang, dan memilih browser yang belum Anda miliki akan menginstalnya terlebih dahulu.

Dari terminal perintahnya adalah:

```bash
omarchy default browser firefox
```

Jalankan tanpa argumen dan perintah itu akan memberi tahu default saat ini. Ini mengatur default untuk seluruh sistem, jadi bukan hanya hotkey Omarchy yang mengikutinya. Apa pun yang membuka link, dari aplikasi chat sampai perintah terminal, akan diarahkan ke browser yang Anda pilih.

## Salin URL dan Unduh Video

Browser keluarga Chromium (Chromium itu sendiri, Chrome, Edge, Brave, dan Brave Origin) dilengkapi dengan tiga ekstensi Omarchy: dua yang menjangkau keluar dari browser ke seluruh sistem Anda, dan satu yang merapikan WhatsApp.

**Copy URL** menempatkan alamat tab saat ini ke clipboard Anda dengan `Alt + Shift + L`. Itu lebih cepat daripada mengeklik bilah alamat lalu menyalin, dan karena melalui clipboard sistem bukan clipboard browser, Anda mendapatkan notifikasi Omarchy yang mengonfirmasinya dan URL langsung tersedia di [riwayat clipboard](11-unified-clipboard-history.md) dan setiap aplikasi lain. Ada juga tombol toolbar, kalau Anda lebih suka mengeklik.

**Download Video** mengambil video yang diputar di halaman yang sedang Anda lihat dengan `Alt + Shift + D`. Ekstensi ini menyerahkan URL ke [yt-dlp](https://github.com/yt-dlp/yt-dlp), jadi ini bekerja di jauh lebih banyak situs daripada YouTube, dan hasil unduhan masuk ke `~/Videos`. Kemajuan muncul di on-screen display yang sama yang digunakan volume dan kecerahan, memperbarui di tempat alih-alih menumpuk notifikasi. Atur `OMARCHY_YTDLP_DIR` kalau Anda ingin file ditempatkan di tempat lain. Lihat [FAQ](51-faq.md) untuk mengetahui tempat menaruh variabel environment.

Kedua ekstensi berkomunikasi dengan Omarchy melalui helper kecil yang diinstal untuk Anda bersama browser. Itulah bagian yang memungkinkan video dari halaman web berakhir di direktori home Anda dan URL berakhir di riwayat clipboard Anda, hal yang tidak bisa dilakukan ekstensi normal sendiri.

**WhatsApp Slim** membuat WhatsApp Web mengikuti tema sistem Anda dan melipat daftar chat-nya saat jendela sempit.

Ini hanya untuk keluarga Chromium. Firefox dan Zen tidak mendapatkannya.

## Firefox dan Zen

Firefox dan Zen berasal dari keluarga yang berbeda, jadi mereka mendapatkan perlakuan yang berbeda: Omarchy menyiapkannya dengan default yang masuk akal dan mengalihkannya ke mode Wayland native (Wayland adalah sistem tampilan yang digunakan Omarchy), yang Anda inginkan untuk fractional scaling dan scrolling trackpad yang mulus.

Mereka tidak mendapatkan ekstensi Chromium di atas, dan mereka tidak diberi tema oleh Omarchy, jadi bagian-bagian pengalaman tersebut terserah Anda untuk menyiapkannya.

## Ladybird

Ladybird adalah browser yang ditulis dari nol, dengan engine-nya sendiri bukan engine Chromium atau Firefox. Browser ini masih dalam tahap alpha, jadi bersiaplah menghadapi situs yang belum berfungsi, dan Omarchy menginstalnya apa adanya: tanpa ekstensi, tanpa tema, tanpa kebijakan. Browser ini juga tidak memiliki jendela privat, jadi `Super + Shift + Alt + B` membukanya dengan profil sementara yang dihapus saat Anda menutupnya. [Aplikasi web](19-web-apps.md) tetap berjalan di Chrome atau Chromium.

## Menghapusnya lagi

Browser mana pun ini, termasuk Chrome, bisa dihapus lagi di bawah _Remove > Browser_. Link kemudian akan diarahkan ke Chrome atau Chromium jika yang satunya masih terinstal.
