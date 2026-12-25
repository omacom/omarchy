# Browser

Omarchy disertai dengan [Google Chrome](https://www.google.com/chrome/) sebagai browser default. `Super + Shift + Return` (atau `Super + Shift + B`) membukanya, dan `Super + Shift + Alt + B` membuka jendela privat. Browser ini diberi tema agar cocok dengan seluruh sistem kamu, dan di dalam browser inilah setiap [aplikasi web](19-web-apps.md) berjalan.

![Google Chrome dalam tema Omarchy yang menampilkan omarchy.org](images/browsers-chrome.webp)

Chrome langsung membuka jendela browser: tidak ada layar sambutan atau perintah masuk, statistik penggunaan dan laporan kerusakan tidak dikirim ke Google, dan perintah privasi iklan dimatikan. Kamu tetap bisa masuk ke akun Google kamu dari tombol profil kapan pun kamu ingin sinkronisasi.

Kalau Chrome bukan selera kamu, kamu tidak terpaksa memakainya. Di bawah _Install > Browser_ pada menu Omarchy kamu akan menemukan [Chromium](https://www.chromium.org/) (versi open-source polos yang menjadi asal pembuatan Chrome), Edge, Brave, Brave Origin, Firefox, [Zen](https://zen-browser.app/), dan [Ladybird](https://ladybird.org/) (Edge hanya pada mesin x86). Pilih salah satu dan Omarchy akan memasangnya, menyiapkannya dengan pengaturan default yang masuk akal, dan menerapkan tema kamu saat ini ke browser tersebut.

## Menjadikan salah satunya sebagai default

Memasang browser tidak otomatis menjadikannya default. Untuk beralih, buka _Setup > Defaults > Browser_ dan pilih salah satu. Browser default saat ini ditandai dengan tanda centang, dan memilih browser yang belum kamu miliki akan memasangnya terlebih dahulu.

Dari terminal, perintahnya:

```bash
omarchy default browser firefox
```

Jalankan tanpa argumen dan perintah itu akan memberitahu kamu browser default saat ini. Ini mengatur default untuk seluruh sistem, jadi bukan hanya hotkey Omarchy yang mengikuti. Apa pun yang membuka tautan, dari aplikasi chat hingga perintah terminal, akan membuka browser yang kamu pilih.

## Copy URL dan Download Video

Browser keluarga Chromium (Chromium itu sendiri, Chrome, Edge, Brave, dan Brave Origin) dilengkapi tiga ekstensi Omarchy: dua yang menjangkau keluar dari browser dan masuk ke seluruh sistem kamu, dan satu yang merapikan WhatsApp.

**Copy URL** menaruh alamat tab saat ini ke clipboard kamu dengan `Alt + Shift + L`. Itu lebih cepat daripada mengklik bilah alamat dan menyalin, dan karena melalui clipboard sistem bukan clipboard browser, kamu mendapatkan notifikasi Omarchy yang mengonfirmasinya dan URL tersebut langsung tersedia di [riwayat clipboard](11-unified-clipboard-history.md) dan setiap aplikasi lain. Ada juga tombol toolbar, kalau kamu lebih suka mengklik.

**Download Video** mengambil video yang sedang diputar pada halaman yang sedang kamu lihat dengan `Alt + Shift + D`. Ekstensi ini menyerahkan URL tersebut ke [yt-dlp](https://github.com/yt-dlp/yt-dlp), jadi ini berfungsi pada jauh lebih banyak situs daripada sekadar YouTube, dan hasil unduhannya masuk ke `~/Videos`. Sebuah notifikasi mengikuti unduhan tersebut dengan nama dan ukurannya, dan memutar video itu saat kamu mengkliknya di akhir. Jika unduhan gagal, notifikasi itu menjelaskan alasannya dan menawarkan untuk mencoba lagi. Atur `OMARCHY_YTDLP_DIR` jika kamu lebih suka file-file tersebut ditempatkan di tempat lain. Lihat [FAQ](51-faq.md) untuk mengetahui tempat menaruh variabel lingkungan.

Kedua ekstensi berbicara dengan Omarchy melalui helper kecil yang dipasang untuk kamu bersama browser tersebut. Itulah bagian yang memungkinkan video dari halaman web berakhir di direktori home kamu dan URL berakhir di riwayat clipboard kamu, sesuatu yang tidak bisa dilakukan ekstensi biasa sendiri.

**WhatsApp Slim** membuat WhatsApp Web mengikuti tema sistem kamu dan menciutkan daftar chat-nya saat jendelanya sempit.

Ini hanya untuk keluarga Chromium. Firefox dan Zen tidak mendapatkannya.

## Firefox dan Zen

Firefox dan Zen adalah keluarga yang berbeda, jadi mereka mendapatkan perlakuan yang berbeda: Omarchy menyiapkannya dengan pengaturan default yang masuk akal dan mengalihkannya ke mode Wayland native (Wayland adalah sistem tampilan yang digunakan Omarchy), yang kamu inginkan untuk penskalaan fraksional dan pengguliran trackpad yang mulus.

Mereka tidak mendapatkan ekstensi Chromium di atas, dan mereka tidak diberi tema oleh Omarchy, jadi bagian-bagian pengalaman tersebut harus kamu siapkan sendiri.

## Ladybird

Ladybird adalah browser yang ditulis dari awal, dengan mesinnya sendiri, bukan mesin Chromium atau Firefox. Browser ini masih dalam tahap alpha, jadi harap maklum kalau ada situs yang belum berfungsi, dan Omarchy memasangnya apa adanya: tanpa ekstensi, tanpa tema, tanpa kebijakan. Browser ini juga tidak memiliki jendela privat, jadi `Super + Shift + Alt + B` membukanya dengan profil sementara yang dihapus saat kamu menutupnya. [Aplikasi web](19-web-apps.md) terus berjalan di Chrome atau Chromium.

## Menghapusnya lagi

Browser mana pun ini, termasuk Chrome, dapat dihapus lagi di bawah _Remove > Browser_. Tautan kemudian akan membuka Chrome atau Chromium jika yang satunya masih terpasang.
