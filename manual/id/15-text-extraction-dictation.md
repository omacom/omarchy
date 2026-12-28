# Ekstraksi Teks & Dikte

Dua cara mendapatkan teks tanpa mengetiknya: ambil dari apa pun yang ada di layar, atau ucapkan.

### Ekstraksi Teks

Tekan `Super + Ctrl + Print Screen` untuk memilih wilayah di layar guna ekstraksi teks. Tesseract, engine OCR (pengenalan teks) open source, kemudian akan dengan cepat mengubah pilihan tersebut menjadi teks dan menempatkannya di clipboard. Lalu Anda cukup menekan `Super + V` untuk menempelkannya. Fitur ini juga tersedia di bawah _Trigger > Capture_ pada menu Omarchy, bersama [alat tangkap](14-screenshots-recording.md) lainnya.

Ini sangat membantu untuk mengambil alamat dari footer gambar atau nomor telepon yang tertanam di headline situs web.

![Pemberitahuan yang mengonfirmasi bahwa teks dari pilihan telah disalin ke clipboard](images/text-extraction.webp)

### Dikte

Tahan `Right Alt` dan bicaralah, dan teks yang didiktekan akan muncul di area input yang terfokus saat Anda melepaskannya. Atau tekan `Alt + Space` untuk mulai mendikte dan tekan lagi untuk berhenti.

Empat backend dikte (program yang melakukan transkripsi) didukung, dan hotkey yang sama berfungsi untuk semuanya. Pilih salah satu melalui _Setup > Defaults > Dictation_ pada menu Omarchy. Memilih sebuah backend akan menginstalnya jika diperlukan dan menjadikannya bawaan untuk dikte.

| Backend | Cara kerjanya | Pengaturan |
| --- | --- | --- |
| [Superwhisper](https://superwhisper.com/) | Bawaan pada instalasi baru dalam semua bahasa lainnya, menggunakan pemrosesan cloud tanpa unduhan model offline | Jendela pengaturannya sendiri, tempat Anda memilih pemrosesan cloud atau lokal. Selalu diperbarui oleh `omarchy update` |
| [Omarchy](https://github.com/omacom/omarchy-dictation) | Bawaan pada instalasi baru dalam bahasa Arab, Mandarin, Belanda, Inggris, Prancis, Jerman, Yunani, Italia, Jepang, Korea, Polandia, Portugis, Spanyol, dan Vietnam, dan ia mengenali sendiri bahasa mana di antara bahasa-bahasa itu yang Anda ucapkan. Berjalan sepenuhnya di mesin Anda, tanpa akun atau layanan latar belakang. Unduhan 430MB, ditambah sekitar 440MB pada Intel Panther Lake, tempat ia berjalan pada NPU. Juga menghilangkan "um" dan awal ucapan yang gagal | Tidak ada yang perlu diatur. Saat ia mendengarkan, musik dan video berhenti sementara, ikon mikrofon muncul di bilah atas, dan cahaya mengikuti suara Anda di sepanjang bagian bawah jendela |
| [Voxtype](https://voxtype.io/) | Berjalan di mesin Anda. Memuat model dasar bahasa Inggris yang berukuran 150MB | Ganti model dengan `voxtype setup model`, dan pengaturan lainnya di `~/.config/voxtype/config.toml` |
| [Hex](https://anoma.ly/hex/) | Berjalan di mesin Anda. Mengunduh model ucapannya selama penyiapan dan berjalan sebagai layanan pengguna `hex.service` | Buka jendelanya dari ikon tray di bilah atas atau dengan menjalankan `hex` untuk mengganti model dan pengaturan lainnya |

Jalankan `omarchy default dictation` untuk melihat backend mana yang dipilih.

Beberapa hal yang perlu diketahui tentang tombol-tombol tersebut:

- `Right Alt` juga memulai dikte saat digunakan bersama modifier lain, jadi gunakan `Left Alt` untuk hotkey yang memerlukan Alt.
- Pada tata letak keyboard di mana `Right Alt` adalah AltGr, termasuk saat tata letak tersebut adalah salah satu tata letak yang Anda beralih kepadanya, tahan tombol tersebut sendiri sejenak untuk mendikte. AltGr yang ditekan bersama tombol lain tetap mengetikkan karakternya.
- Memilih Superwhisper akan menonaktifkan hotkey tahannya sendiri dan mengatur toggle miliknya ke `Ctrl + Alt + Space`, sehingga tetap terpisah dari tombol perekaman Omarchy. Superwhisper memerlukan setidaknya satu hotkey perekaman miliknya sendiri, dan hotkey pembatalannya tetap tersedia. Tidak ada konfigurasi Superwhisper yang diperlukan di `~/.config/hypr/`.
- Jika Anda menyiapkan dikte sebelum `Alt + Space` menjadi bawaan, Anda mungkin masih memiliki `F9` untuk push-to-talk atau `Super + Ctrl + X` untuk mengaktifkan/menonaktifkan dikte. Panel agen juga menggunakan `Super + Ctrl + X`. Untuk membebaskan tombol-tombol tersebut bagi aplikasi dan panel, hapus semua binding dikte lama di bawah _Setup > Keyboard > Keybindings_.

Untuk hotkey dan skrip Anda sendiri, gunakan `omarchy dictation start`, `omarchy dictation stop`, dan `omarchy dictation toggle`. Backend yang dipilih menangani perekaman dan transkripsi.

### Menambahkan backend lain

Backend tambahan dapat terintegrasi tanpa mengubah Omarchy:

- Sediakan file yang dapat dieksekusi bernama `omarchy-dictation-<backend>` di `PATH` yang menerima `start`, `stop`, dan `toggle` dan segera kembali, dengan status bukan nol saat gagal. `stop` harus berhasil saat penyedia sedang idle atau tidak tersedia.
- Sediakan `omarchy-install-dictation-<backend>` untuk penyiapan; `omarchy default dictation <backend>` meluncurkannya. Ia mengonfigurasi penyedia dan memanggil `omarchy-dictation-use <backend>` setelah penyiapan berhasil, yang menghentikan backend sebelumnya dan menyimpan pilihan tersebut.
- Nama backend menggunakan huruf kecil, angka, dan tanda hubung.
- Tambahkan entri menu Defaults melalui ekstensi menu Omarchy untuk memanggil pemilih tersebut.
- Integrasi desktop opsional dapat berada di `${XDG_CONFIG_HOME:-$HOME/.config}/<backend>/shortcuts.lua`.
