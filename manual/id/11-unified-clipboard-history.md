# Papan Klip

Omarchy memberi Anda satu set tombol pintas papan klip yang berfungsi (hampir) di mana-mana, termasuk di terminal, ditambah riwayat papan klip yang menyimpan teks maupun gambar.

| Tombol Pintas | Fungsi |
| ------- | ----------- |
| `Super + A` | Pilih semua |
| `Super + C` | Salin |
| `Super + X` | Potong |
| `Super + V` | Tempel |
| `Super + Ctrl + V` | Riwayat papan klip |

Biasanya di Linux, Anda perlu `Ctrl + Shift + C/V` untuk copy-paste di terminal dan `Ctrl + C/V` untuk melakukannya di semua tempat lain. Itu sulit dibiasakan bagi siapa pun yang tidak lahir dan besar di Linux! Begitu pula peralihan dari Super ke Ctrl, jika Anda berasal dari Mac. Tombol pintas terpadu ini mengatasi kedua masalah tersebut.

Gunakan `Super + A`, lalu `Super + C` untuk menyalin semua yang ada di kolom teks yang sedang fokus atau aplikasi lain yang mendukung `Ctrl + A`. Di terminal, `Ctrl + A` berpindah ke awal baris perintah alih-alih memilih teksnya.

_Perlu dicatat bahwa sebagian besar [agen coding](32-ai.md) akan menggunakan `Ctrl + V` untuk menempel gambar, tetapi `Super + V` untuk menempel teks._

### Riwayat papan klip

`Super + Ctrl + V` membuka riwayat papan klip, yang disediakan oleh shell Omarchy dan berfungsi untuk teks maupun gambar.

| Tombol | Fungsi |
| --- | --- |
| `Return` | Tempel entri langsung ke aplikasi yang tadi Anda gunakan |
| `Shift + Return` | Hanya salin ke papan klip |
| `Alt + Return` | Buka |
| `Delete` | Hapus dari riwayat |
| `Shift + Delete` | Hapus seluruh riwayat |

![Riwayat papan klip yang menampilkan salinan terbaru dengan pratinjau entri yang dipilih](images/clipboard-history.webp)

Anda juga dapat mencari di riwayat hanya dengan mulai mengetik:

![Riwayat papan klip yang dipersempit menjadi satu entri dengan mengetik "reminder"](images/clipboard-history-search.webp)
