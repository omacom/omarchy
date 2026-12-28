# Ekstraksi Teks & Dikte

Dua cara mendapatkan teks tanpa mengetiknya: ambil dari apa pun di layar, atau ucapkan.

### Ekstraksi Teks

Tekan `Super + Ctrl + Print Screen` untuk memilih area di layar untuk ekstraksi teks. Tesseract, mesin OCR (pengenalan teks) open source, kemudian akan dengan cepat mengubah pilihan itu menjadi teks dan menempatkannya di clipboard. Lalu Anda cukup menekan `Super + V` untuk menempel. Fitur ini juga ada di bawah _Trigger > Capture_ di menu Omarchy, bersama [alat tangkapan](14-screenshots-recording.md) lainnya.

Ini sangat membantu untuk mengambil alamat dari footer gambar atau nomor telepon yang tertanam di judul situs web.

![Pemberitahuan yang mengonfirmasi bahwa teks dari pilihan telah disalin ke clipboard](images/text-extraction.webp)

### Dikte

Tahan `Right Alt` dan bicaralah, maka teks yang didiktekan akan muncul di area input yang terfokus saat Anda melepaskannya. Atau tekan `Alt + Space` untuk mulai mendikte dan tekan lagi untuk berhenti.

Empat backend dikte (program yang melakukan transkripsi) didukung, dan hotkey yang sama bekerja dengan semuanya. Pilih salah satu melalui _Setup > Defaults > Dictation_ di menu Omarchy. Memilih backend akan menginstalnya jika diperlukan dan menjadikannya default untuk dikte.

| Backend | Cara kerjanya | Pengaturan |
| --- | --- | --- |
| [Superwhisper](https://superwhisper.com/) | Default pada instalasi baru, menggunakan pemrosesan cloud tanpa unduhan model offline | Jendela pengaturannya sendiri, tempat Anda memilih pemrosesan cloud atau lokal. Tetap diperbarui oleh `omarchy update` |
| [Omarchy](https://github.com/omacom/omarchy-dictation) | Berjalan sepenuhnya di mesin Anda, tanpa akun atau layanan latar belakang. Unduhan 430MB, ditambah sekitar 440MB pada Intel Panther Lake, tempat ia berjalan di NPU. Juga menghapus "um" dan awal kalimat yang salah | Tidak ada yang perlu diatur. Saat mendengarkan, musik dan video dijeda, ikon mikrofon muncul di bar atas dan cahaya mengikuti suara Anda di sepanjang bagian bawah jendela |
| [Voxtype](https://voxtype.io/) | Berjalan di mesin Anda. Memuat model bahasa Inggris dasar yang memakan ruang 150MB | Ubah model dengan `voxtype setup model`, dan pengaturan lain di `~/.config/voxtype/config.toml` |
| [Hex](https://anoma.ly/hex/) | Berjalan di mesin Anda. Mengunduh model ucapannya selama penyiapan dan berjalan sebagai layanan pengguna `hex.service` | Buka jendelanya dari ikon tray di bar atas atau dengan menjalankan `hex` untuk mengubah model dan pengaturan lainnya |

Jalankan `omarchy default dictation` untuk melihat backend mana yang dipilih.

Beberapa hal yang perlu diketahui tentang tombol-tombol tersebut:

- `Right Alt` juga memulai dikte saat digunakan bersama modifier lain, jadi gunakan `Left Alt` untuk hotkey yang membutuhkan Alt.
- Pada tata letak keyboard di mana `Right Alt` adalah AltGr, termasuk saat tata letak tersebut merupakan tata letak yang Anda gunakan untuk beralih, tahan tombol itu sendiri sejenak untuk mendikte. AltGr yang ditekan bersama tombol lain tetap mengetikkan karakternya.
- Memilih Superwhisper menonaktifkan hotkey tahannya sendiri dan mengatur toggle-nya sendiri ke `Ctrl + Alt + Space`, menjaganya tetap terpisah dari tombol perekaman Omarchy. Superwhisper membutuhkan setidaknya satu hotkey perekamannya sendiri, dan hotkey pembatalannya tetap tersedia. Tidak diperlukan konfigurasi Superwhisper di `~/.config/hypr/`.
- Jika Anda menyiapkan dikte sebelum `Alt + Space` menjadi default, Anda mungkin masih memiliki `F9` untuk push-to-talk atau `Super + Ctrl + X` untuk mengaktifkan/menonaktifkan dikte. Panel agen juga menggunakan `Super + Ctrl + X`. Untuk membebaskan tombol-tombol tersebut bagi aplikasi dan panel, hapus binding dikte lama apa pun di bawah _Setup > Keyboard > Keybindings_.

Untuk hotkey dan skrip Anda sendiri, gunakan `omarchy dictation start`, `omarchy dictation stop`, dan `omarchy dictation toggle`. Backend yang dipilih menangani perekaman dan transkripsi.

### Menambahkan backend lain

Backend tambahan dapat terintegrasi tanpa mengubah Omarchy:

- Sediakan executable bernama `omarchy-dictation-<backend>` di `PATH` yang menerima `start`, `stop`, dan `toggle` serta segera kembali, dengan status nonnol saat gagal. `stop` harus berhasil saat penyedia idle atau tidak tersedia.
- Sediakan `omarchy-install-dictation-<backend>` untuk penyiapan; `omarchy default dictation <backend>` meluncurkannya. Ini mengonfigurasi penyedia dan memanggil `omarchy-dictation-use <backend>` setelah penyiapan berhasil, yang menghentikan backend sebelumnya dan menyimpan pilihan.
- Nama backend menggunakan huruf kecil, digit, dan tanda hubung.
- Tambahkan entri menu Defaults melalui ekstensi menu Omarchy untuk memanggil pemilih tersebut.
- Integrasi desktop opsional dapat ditempatkan di `${XDG_CONFIG_HOME:-$HOME/.config}/<backend>/shortcuts.lua`.
