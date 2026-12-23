# Aplikasi Web

Aplikasi web adalah situs web dalam jendela tanpa bingkainya sendiri, dengan entrinya sendiri di menu Omarchy dan grid aplikasi dan, jika Anda mau, hotkey-nya sendiri. Rasanya seperti aplikasi, tetapi di baliknya adalah browser Anda. Omarchy dilengkapi dengan seperangkat aplikasi web, dan Anda dapat menambahkan situs apa pun.

## Menambahkan milik Anda sendiri

Tambahkan aplikasi web menggunakan _Install > Web App_ di menu Omarchy (`Super + Space`). Ia akan meminta nama aplikasi, URL aplikasi, dan URL ikon, jika tidak dapat mengambil ikon dari situs itu sendiri. Anda bisa mendapatkan ikon PNG yang bagus untuk banyak aplikasi web populer di [Dashboard Icons](https://dashboardicons.com).

Kemudian aplikasi itu dapat diakses melalui menu Omarchy (`Super + Space`). Untuk memberinya hotkey, atau mengubah salah satu hotkey yang sudah ada, buka _Setup > Keyboard > Keybindings_.

Jika Anda ingin menghapus aplikasi web, buka saja _Remove > Web App_ di menu Omarchy.

Dua hal yang perlu diketahui:

- Sebaiknya masuk ke semua akun Anda menggunakan browser biasa sebelum menggunakan aplikasi web. Jendela tanpa bingkai itu tidak bekerja dengan baik dengan 1Password, jadi lebih mudah jika Anda sudah masuk sebelumnya.
- Saat Anda berada di aplikasi web, Anda dapat menyalin URL saat ini ke clipboard menggunakan `Alt + Shift + L`.

## Aplikasi web yang sudah terpasang

| Aplikasi web | Hotkey | Apa itu |
| --- | --- | --- |
| [HEY](https://www.hey.com/) Email | `Super + Shift + E` (`Super + Shift + Alt + E` untuk email baru) | Layanan email yang merupakan alternatif bagus bagi orang-orang yang bosan dengan Gmail, Outlook, atau Apple Mail. Dibuat oleh [37signals](https://37signals.com/), tempat Omarchy berasal |
| HEY Calendar | `Super + Shift + C` | Kalender yang disertakan dengan HEY |
| [Basecamp](https://basecamp.com/) | Menu Omarchy | Layanan manajemen proyek yang membantu tim kecil bergerak lebih cepat, dengan segala sesuatunya di satu tempat alih-alih campuran Trello, Slack, Asana, Notion, atau apa pun. Juga dibuat oleh 37signals |
| [ChatGPT](https://chatgpt.com) | `Super + Shift + A` | Chat bot AI paling populer di dunia |
| [Grok](https://grok.com) | `Super + Shift + Alt + A` | Chat bot dari xAI |
| [WhatsApp](https://www.whatsapp.com/) | `Super + Shift + Alt + G` | Salah satu layanan pesan paling populer di dunia. Ia terbuka dengan ekstensi WhatsApp Slim dari Omarchy, yang membuatnya mengikuti tema Anda dan melipat daftar chat saat jendela sempit |
| Google Messages | `Super + Shift + Ctrl + G` | |
| Google Photos | `Super + Shift + P` | |
| Google Maps | `Super + Shift + S` | |
| Google Contacts | Menu Omarchy | |
| X | `Super + Shift + X` (`Super + Shift + Alt + X` untuk postingan baru) | Tempat berita pertama kali tersiar |
| [YouTube](https://youtube.com/) | `Super + Shift + Y` | Platform video paling populer di dunia |
| [Netflix](https://www.netflix.com/) | Menu Omarchy | Disertakan pada instalasi baru |
| [Zoom](https://zoom.us/) | Menu Omarchy | Sistem video chat paling populer yang digunakan di AS. Omarchy membungkus klien web Zoom, dan tautan rapat Zoom terbuka langsung ke dalamnya. Rapat selama 40 menit dapat diadakan tanpa akun berbayar |
| [Discord](https://discord.com/) | Menu Omarchy | Tempat sebagian besar komunitas gaming dan open source berkumpul, termasuk [komunitas Omarchy sendiri](https://discord.gg/tXFUdasqhY) |

[Spotify](22-commercial-apps-services.md#spotify) juga merupakan aplikasi web, di `Super + Shift + M`. Edisi China mengganti layanan yang tidak berfungsi di daratan China dengan layanan lokal; lihat [meluncurkan aplikasi](10-hotkeys.md#launching-apps).

## Aplikasi Microsoft

Pilih _Install > Service > Microsoft_ untuk menambahkan Outlook, Word, Excel, PowerPoint, Teams, dan OneDrive sebagai aplikasi web. Setiap aplikasi memiliki peluncurnya sendiri dan terbuka langsung, menggunakan URL komersial Microsoft 365 dan profil browser Anda yang sudah ada. Aplikasi-aplikasi itu terbuka dalam jendela tanpa bingkai yang sama seperti aplikasi web Omarchy lainnya; mereka tidak menginstal klien Teams for Linux yang terpisah.

Hapus bundel itu dengan _Remove > Services > Microsoft_, atau hapus aplikasi satu per satu dengan _Remove > Web App_. Anda juga dapat menginstal hanya aplikasi yang Anda inginkan melalui _Install > Web App_.

### Cloud Microsoft lain dan profil kerja

Untuk cloud pemerintah atau cloud berdaulat, edit URL pada baris `Exec=` di peluncur yang relevan di bawah `~/.local/share/applications/`, seperti `Microsoft Teams.desktop`, menggunakan URL yang disediakan oleh organisasi Anda. Tulis setiap `%` literal pada baris itu sebagai `%%`. Perubahan berlaku pada peluncuran berikutnya. Menjalankan lagi installer bundel akan mengganti peluncurnya dengan URL default.

Untuk menjaga proses masuk kerja tetap terpisah, tambahkan direktori data browser ke baris `Exec=` setiap peluncur:

```ini
Exec=omarchy-launch-webapp "https://teams.cloud.microsoft/" --user-data-dir=/absolute/path/to/work-browser-profile
```

Ganti direktori contoh dengan path absolut pilihan Anda dan gunakan path yang sama untuk keenam peluncur agar proses masuk kerja dapat dibagikan di antara mereka. Aplikasi web menggunakan browser terdukung yang dipilih Omarchy, beralih ke Chrome, lalu Chromium, saat browser default tidak didukung.
