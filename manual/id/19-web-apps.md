# Aplikasi Web

Aplikasi web adalah situs web dalam jendelanya sendiri yang tanpa bingkai, dengan entrinya sendiri di menu Omarchy dan grid aplikasi dan, jika kamu mau, tombol pintasnya sendiri. Rasanya seperti aplikasi, tapi di baliknya adalah browser kamu. Omarchy dilengkapi dengan seperangkat aplikasi web, dan kamu bisa menambahkan situs apa saja.

## Menambahkan aplikasi web kamu sendiri

Tambahkan aplikasi web menggunakan _Install > Web App_ di menu Omarchy (`Super + Space`). Nanti kamu akan diminta nama aplikasi, URL aplikasi, dan URL ikon, jika ikonnya tidak bisa diambil dari situs itu sendiri. Kamu bisa mendapatkan ikon PNG yang bagus untuk banyak aplikasi web populer di [Dashboard Icons](https://dashboardicons.com).

Setelah itu, aplikasi tersebut bisa diakses melalui menu Omarchy (`Super + Space`). Untuk memberinya tombol pintas, atau mengubah salah satu tombol pintas yang sudah ada, buka _Setup > Keyboard > Keybindings_.

Jika kamu ingin menghapus aplikasi web, cukup buka _Remove > Web App_ di menu Omarchy.

Dua hal yang perlu diketahui:

- Sebaiknya masuk ke semua akun kamu menggunakan browser biasa sebelum menggunakan aplikasi web. Jendela tanpa bingkai tidak bekerja dengan baik dengan 1Password, jadi lebih mudah jika kamu sudah masuk terlebih dahulu.
- Saat kamu berada di aplikasi web, kamu bisa menyalin URL saat ini ke clipboard menggunakan `Alt + Shift + L`.

## Aplikasi web yang sudah terpasang

| Aplikasi web | Tombol pintas | Apa itu |
| --- | --- | --- |
| [HEY](https://www.hey.com/) Email | `Super + Shift + E` (`Super + Shift + Alt + E` untuk email baru) | Layanan email yang merupakan alternatif bagus untuk orang-orang yang lelah dengan Gmail, Outlook, atau Apple Mail. Layanan ini dibuat oleh [37signals](https://37signals.com/), tempat Omarchy berasal |
| HEY Calendar | `Super + Shift + C` | Kalender yang disertakan dengan HEY |
| [Basecamp](https://basecamp.com/) | Menu Omarchy | Layanan manajemen proyek yang membantu tim kecil bergerak lebih cepat, dengan segala sesuatu dalam satu tempat, bukan campuran acak Trello, Slack, Asana, Notion, atau apa pun itu. Juga dibuat oleh 37signals |
| [ChatGPT](https://chatgpt.com) | `Super + Shift + A` | Bot obrolan AI paling populer di dunia |
| [Grok](https://grok.com) | `Super + Shift + Alt + A` | Bot obrolan dari xAI |
| [WhatsApp](https://www.whatsapp.com/) | `Super + Shift + Alt + G` | Salah satu layanan perpesanan paling populer di dunia. Layanan ini terbuka dengan ekstensi WhatsApp Slim dari Omarchy, yang membuatnya mengikuti tema kamu dan menciutkan daftar obrolan ketika jendelanya sempit |
| Google Maps | `Super + Shift + S` | |
| X | `Super + Shift + X` (`Super + Shift + Alt + X` untuk postingan baru) | Tempat berita muncul pertama kali |
| [YouTube](https://youtube.com/) | `Super + Shift + Y` | Platform video paling populer di dunia |
| [Netflix](https://www.netflix.com/) | Menu Omarchy | Disertakan pada instalasi baru |
| [Zoom](https://zoom.us/) | Menu Omarchy | Sistem obrolan video paling populer yang digunakan di AS. Omarchy membungkus klien web Zoom, dan tautan rapat Zoom terbuka langsung ke dalamnya. Rapat selama 40 menit bisa diadakan tanpa akun berbayar |
| [Discord](https://discord.com/) | Menu Omarchy | Tempat berkumpulnya sebagian besar komunitas gaming dan open source, termasuk [komunitas Omarchy sendiri](https://discord.gg/tXFUdasqhY) |

[Spotify](22-commercial-apps-services.md#spotify) juga merupakan aplikasi web, pada `Super + Shift + M`. Edisi China mengganti layanan yang tidak berfungsi di Tiongkok daratan dengan layanan lokal; lihat [meluncurkan aplikasi](10-hotkeys.md#launching-apps).

## Aplikasi Google

Instalasi baru dilengkapi dengan peluncur _Google Services_ di menu Omarchy. Buka peluncur tersebut dan peluncur itu akan digantikan oleh aplikasi web di bawah ini.

Pilih _Install > Service > Google_ untuk menambahkan Gmail, Calendar, Contacts, Docs, Drive, Meet, Messages, Photos, Sheets, dan Slides sebagai aplikasi web. Hapus bundel tersebut dengan _Remove > Service > Google_, atau hapus aplikasi satu per satu dengan _Remove > Web App_. _Remove > Preinstalls_ tetap membiarkan bundel tersebut terpasang.

Dua di antaranya memiliki tombol pintas, yang membuka situs tersebut baik kamu sudah memasang bundelnya maupun belum: `Super + Shift + Ctrl + G` untuk Messages dan `Super + Shift + P` untuk Photos.

## Aplikasi Microsoft

Pilih _Install > Service > Microsoft_ untuk menambahkan Outlook, Word, Excel, PowerPoint, Teams, dan OneDrive sebagai aplikasi web. Setiap aplikasi memiliki peluncurnya sendiri dan terbuka secara langsung, menggunakan URL komersial Microsoft 365 dan profil browser kamu yang sudah ada. Aplikasi-aplikasi tersebut terbuka di jendela tanpa bingkai yang sama seperti aplikasi web Omarchy lainnya; aplikasi-aplikasi tersebut tidak memasang klien Teams for Linux yang terpisah.

Hapus bundel tersebut dengan _Remove > Service > Microsoft_, atau hapus aplikasi satu per satu dengan _Remove > Web App_. Kamu juga bisa memasang hanya aplikasi yang kamu inginkan melalui _Install > Web App_.

### Cloud Microsoft lainnya dan profil kerja

Untuk cloud pemerintah atau cloud berdaulat, edit URL pada baris `Exec=` di peluncur terkait di bawah `~/.local/share/applications/`, seperti `Microsoft Teams.desktop`, menggunakan URL yang disediakan oleh organisasi kamu. Tulis setiap `%` literal pada baris tersebut sebagai `%%`. Perubahan berlaku pada peluncuran berikutnya. Menjalankan ulang pemasang bundel akan mengganti peluncurnya dengan URL default.

Untuk memisahkan login kerja, tambahkan direktori data browser ke baris `Exec=` setiap peluncur:

```ini
Exec=omarchy-launch-webapp "https://teams.cloud.microsoft/" --user-data-dir=/absolute/path/to/work-browser-profile
```

Ganti direktori contoh tersebut dengan path absolut pilihan kamu dan gunakan path yang sama untuk keenam peluncur agar bisa berbagi login kerja di antara mereka. Aplikasi web menggunakan browser yang didukung yang dipilih Omarchy, dan akan beralih ke Chrome, lalu Chromium, bila browser default tidak didukung.
