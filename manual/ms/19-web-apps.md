# Aplikasi Web

Aplikasi web ialah laman web dalam tetingkap tanpa bingkai tersendiri, dengan entri tersendiri dalam menu Omarchy dan grid aplikasi dan, jika anda mahu, hotkey tersendiri. Ia terasa seperti aplikasi, tetapi di bawahnya ialah pelayar anda. Omarchy disertakan dengan satu set aplikasi web, dan anda boleh menambah sebarang laman.

## Menambah aplikasi anda sendiri

Tambah aplikasi web menggunakan _Install > Web App_ dalam menu Omarchy (`Super + Space`). Ia akan meminta nama aplikasi, URL aplikasi dan URL ikon, jika ia tidak dapat mendapatkan ikon daripada laman itu sendiri. Anda boleh mendapatkan ikon PNG yang hebat untuk banyak aplikasi web popular di [Dashboard Icons](https://dashboardicons.com).

Ia kemudian boleh diakses melalui menu Omarchy (`Super + Space`). Untuk memberikannya hotkey, atau menukar salah satu hotkey yang sedia ada, pergi ke _Setup > Keyboard > Keybindings_.

Jika anda ingin mengalih keluar aplikasi web, hanya pergi ke _Remove > Web App_ dalam menu Omarchy.

Dua perkara yang perlu diketahui:

- Sebaiknya log masuk ke semua akaun anda menggunakan pelayar biasa sebelum menggunakan aplikasi web. Tetingkap tanpa bingkai tidak berfungsi dengan baik dengan 1Password, jadi lebih mudah jika anda sudah log masuk.
- Apabila anda berada dalam aplikasi web, anda boleh menyalin URL semasa ke papan keratan menggunakan `Alt + Shift + L`.

## Aplikasi web yang disertakan terpasang

| Aplikasi web | Hotkey | Apa itu |
| --- | --- | --- |
| E-mel [HEY](https://www.hey.com/) | `Super + Shift + E` (`Super + Shift + Alt + E` untuk e-mel baharu) | Perkhidmatan e-mel yang merupakan alternatif hebat untuk mereka yang bosan dengan Gmail, Outlook atau Apple Mail. Ia dibuat oleh [37signals](https://37signals.com/), tempat Omarchy berasal |
| HEY Calendar | `Super + Shift + C` | Kalendar yang disertakan dengan HEY |
| [Basecamp](https://basecamp.com/) | Menu Omarchy | Perkhidmatan pengurusan projek yang membantu pasukan kecil bergerak lebih pantas, dengan segala-galanya di satu tempat dan bukannya campuran Trello, Slack, Asana, Notion atau apa sahaja. Juga dibuat oleh 37signals |
| [ChatGPT](https://chatgpt.com) | `Super + Shift + A` | Bot sembang AI paling popular di dunia |
| [Grok](https://grok.com) | `Super + Shift + Alt + A` | Bot sembang xAI |
| [WhatsApp](https://www.whatsapp.com/) | `Super + Shift + Alt + G` | Salah satu perkhidmatan pemesejan paling popular di dunia. Ia dibuka dengan sambungan WhatsApp Slim Omarchy, yang menjadikannya mengikut tema anda dan menguncupkan senarai sembang apabila tetingkap sempit |
| Google Maps | `Super + Shift + S` | |
| X | `Super + Shift + X` (`Super + Shift + Alt + X` untuk siaran baharu) | Di sinilah berita mula-mula tersebar |
| [YouTube](https://youtube.com/) | `Super + Shift + Y` | Platform video paling popular di dunia |
| [Netflix](https://www.netflix.com/) | Menu Omarchy | Disertakan pada pemasangan baharu |
| [Zoom](https://zoom.us/) | Menu Omarchy | Sistem sembang video paling popular yang digunakan di AS. Omarchy membalut klien web Zoom, dan pautan mesyuarat Zoom dibuka terus ke dalamnya. Mesyuarat selama 40 minit boleh diadakan tanpa akaun berbayar |
| [Discord](https://discord.com/) | Menu Omarchy | Tempat kebanyakan komuniti permainan dan sumber terbuka berkumpul, termasuk [komuniti Omarchy sendiri](https://discord.gg/tXFUdasqhY) |

[Spotify](22-commercial-apps-services.md#spotify) juga aplikasi web, pada `Super + Shift + M`. Edisi China menukar perkhidmatan yang tidak berfungsi di tanah besar China dengan perkhidmatan tempatan; lihat [melancarkan aplikasi](10-hotkeys.md#launching-apps).

## Aplikasi Google

Pemasangan baharu disertakan dengan pelancar _Google Services_ dalam menu Omarchy. Bukanya dan ia akan digantikan dengan aplikasi web di bawah.

Pilih _Install > Service > Google_ untuk menambah Gmail, Calendar, Contacts, Docs, Drive, Meet, Messages, Photos, Sheets dan Slides sebagai aplikasi web. Alih keluar himpunan itu dengan _Remove > Service > Google_, atau alih keluar aplikasi individu dengan _Remove > Web App_. _Remove > Preinstalls_ mengekalkan himpunan itu.

Dua daripadanya mempunyai hotkey, yang membuka laman tersebut sama ada anda telah memasang himpunan itu atau tidak: `Super + Shift + Ctrl + G` untuk Messages dan `Super + Shift + P` untuk Photos.

## Aplikasi Microsoft

Pilih _Install > Service > Microsoft_ untuk menambah Outlook, Word, Excel, PowerPoint, Teams dan OneDrive sebagai aplikasi web. Setiap aplikasi mempunyai pelancarnya sendiri dan dibuka terus, menggunakan URL komersial Microsoft 365 dan profil pelayar sedia ada anda. Ia dibuka dalam tetingkap tanpa bingkai yang sama seperti aplikasi web Omarchy yang lain; ia tidak memasang klien Teams for Linux yang berasingan.

Alih keluar himpunan itu dengan _Remove > Service > Microsoft_, atau alih keluar aplikasi individu dengan _Remove > Web App_. Anda juga boleh memasang hanya aplikasi yang anda mahu melalui _Install > Web App_.

### Awan Microsoft lain dan profil kerja

Untuk awan kerajaan atau awan berdaulat, edit URL pada baris `Exec=` dalam pelancar berkaitan di bawah `~/.local/share/applications/`, seperti `Microsoft Teams.desktop`, menggunakan URL yang dibekalkan oleh organisasi anda. Tulis sebarang `%` literal dalam baris itu sebagai `%%`. Perubahan berkuat kuasa pada pelancaran seterusnya. Menjalankan pemasang himpunan itu semula akan menggantikan pelancarnya dengan URL lalai.

Untuk memastikan log masuk kerja berasingan, tambahkan direktori data pelayar pada baris `Exec=` setiap pelancar:

```ini
Exec=omarchy-launch-webapp "https://teams.cloud.microsoft/" --user-data-dir=/absolute/path/to/work-browser-profile
```

Gantikan direktori contoh dengan laluan mutlak pilihan anda dan gunakan laluan yang sama untuk keenam-enam pelancar supaya log masuk kerja dikongsi antara mereka. Aplikasi web menggunakan pelayar disokong terpilih Omarchy, dan beralih kepada Chrome, kemudian Chromium, apabila pelayar lalai tidak disokong.
