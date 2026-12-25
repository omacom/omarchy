# Aplikasi Web

Aplikasi web adalah situs web di jendelanya sendiri tanpa bingkai, dengan entrinya sendiri di menu Omarchy dan grid aplikasi dan, jika mau, hotkey-nya sendiri. Rasanya seperti aplikasi, tetapi di baliknya adalah browser Anda. Omarchy dilengkapi dengan satu set aplikasi web, dan Anda dapat menambahkan situs apa pun.

## Menambahkan aplikasi Anda sendiri

Tambahkan aplikasi web menggunakan _Install > Web App_ di menu Omarchy (`Super + Space`). Aplikasi ini akan menanyakan nama aplikasi, URL aplikasi, dan URL ikon, jika ikon tidak dapat diambil dari situs itu sendiri. Anda bisa mendapatkan ikon PNG yang bagus untuk banyak aplikasi web populer di [Dashboard Icons](https://dashboardicons.com).

Setelah itu aplikasi dapat diakses melalui menu Omarchy (`Super + Space`). Untuk memberikan hotkey kepadanya, atau mengubah salah satu yang sudah ada, buka _Setup > Keyboard > Keybindings_.

Jika ingin menghapus aplikasi web, cukup buka _Remove > Web App_ di menu Omarchy.

Dua hal yang perlu diketahui:

- Sebaiknya masuk ke semua akun Anda menggunakan browser biasa sebelum menggunakan aplikasi web. Jendela tanpa bingkai tidak bekerja dengan baik dengan 1Password, jadi lebih mudah jika Anda sudah masuk sebelumnya.
- Saat Anda berada di aplikasi web, Anda dapat menyalin URL saat ini ke clipboard menggunakan `Alt + Shift + L`.

## Aplikasi web yang sudah terpasang

| Aplikasi web | Hotkey | Apa itu |
| --- | --- | --- |
| [HEY](https://www.hey.com/) Email | `Super + Shift + E` (`Super + Shift + Alt + E` untuk email baru) | Layanan email yang merupakan alternatif bagus bagi orang yang sudah lelah dengan Gmail, Outlook, atau Apple Mail. Layanan ini dibuat oleh [37signals](https://37signals.com/), tempat Omarchy berasal |
| HEY Calendar | `Super + Shift + C` | Kalender yang disertakan dengan HEY |
| [Basecamp](https://basecamp.com/) | menu Omarchy | Layanan manajemen proyek yang membantu tim kecil bergerak lebih cepat, dengan semuanya di satu tempat alih-alih campuran Trello, Slack, Asana, Notion, atau apa pun. Juga dibuat oleh 37signals |
| [ChatGPT](https://chatgpt.com) | `Super + Shift + A` | Bot chat AI paling populer di dunia |
| [Grok](https://grok.com) | `Super + Shift + Alt + A` | Bot chat milik xAI |
| [WhatsApp](https://www.whatsapp.com/) | `Super + Shift + Alt + G` | Salah satu layanan perpesanan paling populer di dunia. Aplikasi ini dibuka dengan ekstensi WhatsApp Slim milik Omarchy, yang membuatnya mengikuti tema Anda dan menciutkan daftar chat saat jendela sempit |
| Google Messages | `Super + Shift + Ctrl + G` | |
| Google Photos | `Super + Shift + P` | |
| Google Maps | `Super + Shift + S` | |
| Google Contacts | menu Omarchy | |
| X | `Super + Shift + X` (`Super + Shift + Alt + X` untuk postingan baru) | Di mana berita pertama kali muncul |
| [YouTube](https://youtube.com/) | `Super + Shift + Y` | Platform video paling populer di dunia |
| [Netflix](https://www.netflix.com/) | menu Omarchy | Disertakan pada instalasi baru |
| [Zoom](https://zoom.us/) | menu Omarchy | Sistem video chat paling populer yang digunakan di AS. Omarchy membungkus klien web Zoom, dan tautan rapat Zoom terbuka langsung ke dalamnya. Rapat 40 menit dapat dilakukan tanpa akun berbayar |
| [Discord](https://discord.com/) | menu Omarchy | Tempat sebagian besar komunitas gaming dan open source berkumpul, termasuk [milik Omarchy sendiri](https://discord.gg/tXFUdasqhY) |

[Spotify](22-commercial-apps-services.md#spotify) juga merupakan aplikasi web, pada `Super + Shift + M`. Edisi China mengganti layanan yang tidak berfungsi di Tiongkok daratan dengan layanan lokal; lihat [meluncurkan aplikasi](10-hotkeys.md#launching-apps).

## Aplikasi Microsoft

Pilih _Install > Service > Microsoft_ untuk menambahkan Outlook, Word, Excel, PowerPoint, Teams, dan OneDrive sebagai aplikasi web. Setiap aplikasi memiliki peluncurnya sendiri dan terbuka langsung, menggunakan URL komersial Microsoft 365 dan profil browser Anda yang sudah ada. Aplikasi-aplikasi tersebut terbuka di jendela tanpa bingkai yang sama seperti aplikasi web Omarchy lainnya; aplikasi tersebut tidak memasang klien Teams for Linux yang terpisah.

Hapus bundel tersebut dengan _Remove > Service > Microsoft_, atau hapus aplikasi satu per satu dengan _Remove > Web App_. Anda juga dapat memasang hanya aplikasi yang Anda inginkan melalui _Install > Web App_.

### Cloud Microsoft lain dan profil kerja

Untuk cloud pemerintah atau sovereign, edit URL pada baris `Exec=` di peluncur yang relevan di bawah `~/.local/share/applications/`, seperti `Microsoft Teams.desktop`, menggunakan URL yang disediakan oleh organisasi Anda. Tulis setiap `%` literal pada baris tersebut sebagai `%%`. Perubahan diterapkan pada peluncuran berikutnya. Menjalankan installer bundel lagi akan mengganti peluncurnya dengan URL default.

Untuk menjaga login kerja tetap terpisah, tambahkan direktori data browser ke baris `Exec=` setiap peluncur:

```ini
Exec=omarchy-launch-webapp "https://teams.cloud.microsoft/" --user-data-dir=/absolute/path/to/work-browser-profile
```

Ganti direktori contoh dengan path absolut pilihan Anda dan gunakan path yang sama untuk keenam peluncur agar login kerja dapat dibagikan di antara mereka. Aplikasi web menggunakan browser yang didukung yang dipilih Omarchy, beralih ke Chrome, lalu Chromium, ketika browser default tidak didukung.
