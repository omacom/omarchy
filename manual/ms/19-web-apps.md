# Aplikasi Web

Aplikasi web ialah laman web dalam tetingkap tanpa bingkainya sendiri, dengan entrinya sendiri dalam menu Omarchy dan grid aplikasi dan, jika anda mahu, kekunci pintasnya sendiri. Ia terasa seperti aplikasi, tetapi di sebaliknya ialah pelayar anda. Omarchy disertakan dengan satu set aplikasi sebegini, dan anda boleh menambah sebarang laman.

## Menambah aplikasi anda sendiri

Tambah aplikasi web menggunakan _Pasang > Aplikasi Web_ dalam menu Omarchy (`Super + Space`). Ia akan meminta nama aplikasi, URL aplikasi, dan URL ikon, jika ia tidak dapat mendapatkan ikon daripada laman itu sendiri. Anda boleh mendapatkan ikon PNG yang hebat untuk banyak aplikasi web popular di [Dashboard Icons](https://dashboardicons.com).

Ia kemudian boleh diakses melalui menu Omarchy (`Super + Space`). Untuk memberikannya kekunci pintas, atau menukar salah satu yang sedia ada, pergi ke _Persediaan > Papan Kekunci > Pengikatan Kekunci_.

Jika anda ingin membuang aplikasi web, pergi sahaja ke _Buang > Aplikasi Web_ dalam menu Omarchy.

Dua perkara yang perlu diketahui:

- Sebaik-baiknya log masuk ke semua akaun anda menggunakan pelayar biasa sebelum menggunakan aplikasi web. Tetingkap tanpa bingkai tidak berfungsi dengan baik bersama 1Password, jadi lebih mudah jika anda sudah log masuk.
- Apabila anda berada dalam aplikasi web, anda boleh menyalin URL semasa ke papan keratan menggunakan `Alt + Shift + L`.

## Aplikasi web yang disertakan

| Aplikasi web | Kekunci pintas | Apakah itu |
| --- | --- | --- |
| [HEY](https://www.hey.com/) Email | `Super + Shift + E` (`Super + Shift + Alt + E` untuk e-mel baharu) | Perkhidmatan e-mel yang merupakan alternatif hebat untuk orang yang sudah bosan dengan Gmail, Outlook, atau Apple Mail. Ia dibuat oleh [37signals](https://37signals.com/), tempat Omarchy berasal |
| HEY Calendar | `Super + Shift + C` | Kalendar yang disertakan dengan HEY |
| [Basecamp](https://basecamp.com/) | Menu Omarchy | Perkhidmatan pengurusan projek yang membantu pasukan kecil bergerak lebih pantas, dengan semuanya di satu tempat dan bukannya bercampur-aduk antara Trello, Slack, Asana, Notion, atau apa sahaja. Juga dibuat oleh 37signals |
| [ChatGPT](https://chatgpt.com) | `Super + Shift + A` | Bot sembang AI paling popular di dunia |
| [Grok](https://grok.com) | `Super + Shift + Alt + A` | Bot sembang xAI |
| [WhatsApp](https://www.whatsapp.com/) | `Super + Shift + Alt + G` | Salah satu perkhidmatan pemesejan paling popular di dunia. Ia dibuka dengan sambungan WhatsApp Slim daripada Omarchy, yang menjadikannya mengikut tema anda dan menguncupkan senarai sembang apabila tetingkap sempit |
| Google Messages | `Super + Shift + Ctrl + G` | |
| Google Photos | `Super + Shift + P` | |
| Google Maps | `Super + Shift + S` | |
| Google Contacts | Menu Omarchy | |
| X | `Super + Shift + X` (`Super + Shift + Alt + X` untuk catatan baharu) | Tempat berita mula tersebar |
| [YouTube](https://youtube.com/) | `Super + Shift + Y` | Platform video paling popular di dunia |
| [Netflix](https://www.netflix.com/) | Menu Omarchy | Disertakan pada pemasangan baharu |
| [Zoom](https://zoom.us/) | Menu Omarchy | Sistem sembang video paling popular yang digunakan di AS. Omarchy membalut klien web Zoom, dan pautan mesyuarat Zoom terus dibuka di dalamnya. Mesyuarat selama 40 minit boleh diadakan tanpa akaun berbayar |
| [Discord](https://discord.com/) | Menu Omarchy | Tempat kebanyakan komuniti permainan dan sumber terbuka berkumpul, termasuk [komuniti Omarchy sendiri](https://discord.gg/tXFUdasqhY) |

[Spotify](22-commercial-apps-services.md#spotify) juga merupakan aplikasi web, pada `Super + Shift + M`. Edisi China menukar perkhidmatan yang tidak berfungsi di tanah besar China dengan perkhidmatan tempatan; lihat [melancarkan aplikasi](10-hotkeys.md#launching-apps).

## Aplikasi Microsoft

Pilih _Pasang > Perkhidmatan > Microsoft_ untuk menambah Outlook, Word, Excel, PowerPoint, Teams, dan OneDrive sebagai aplikasi web. Setiap aplikasi mempunyai pelancarnya sendiri dan terus dibuka, menggunakan URL komersial Microsoft 365 dan profil pelayar sedia ada anda. Ia dibuka dalam tetingkap tanpa bingkai yang sama seperti aplikasi web Omarchy yang lain; ia tidak memasang klien Teams for Linux yang berasingan.

Buang himpunan itu dengan _Buang > Perkhidmatan > Microsoft_, atau buang aplikasi individu dengan _Buang > Aplikasi Web_. Anda juga boleh memasang hanya aplikasi yang anda mahu melalui _Pasang > Aplikasi Web_.

### Awan Microsoft lain dan profil kerja

Untuk awan kerajaan atau awan berdaulat, edit URL pada baris `Exec=` dalam pelancar yang berkaitan di bawah `~/.local/share/applications/`, seperti `Microsoft Teams.desktop`, menggunakan URL yang dibekalkan oleh organisasi anda. Tulis sebarang `%` literal pada baris itu sebagai `%%`. Perubahan akan berkuat kuasa pada pelancaran seterusnya. Menjalankan pemasang himpunan itu sekali lagi akan menggantikan pelancarnya dengan URL lalai.

Untuk memastikan log masuk kerja berasingan, tambahkan direktori data pelayar pada baris `Exec=` setiap pelancar:

```ini
Exec=omarchy-launch-webapp "https://teams.cloud.microsoft/" --user-data-dir=/absolute/path/to/work-browser-profile
```

Gantikan direktori contoh itu dengan laluan mutlak pilihan anda dan gunakan laluan yang sama untuk kesemua enam pelancar supaya log masuk kerja dikongsi antara mereka. Aplikasi web ini menggunakan pelayar disokong terpilih Omarchy, dan akan kembali kepada Chrome, kemudian Chromium, apabila pelayar lalai tidak disokong.
