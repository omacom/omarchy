# Ekstraksi Teks & Dikte

Dua cara mendapatkan teks tanpa mengetiknya: ambil dari apa pun yang ada di layar, atau ucapkan.

### Ekstraksi Teks

Tekan `Super + Ctrl + Print Screen` untuk memilih area di layar untuk ekstraksi teks. Tesseract, mesin OCR (pengenalan teks) sumber terbuka, kemudian akan dengan cepat mengubah pilihan itu menjadi teks dan menempatkannya di clipboard. Lalu Anda cukup menekan `Super + V` untuk menempelkannya. Ini juga ada di bawah _Trigger > Capture_ di menu Omarchy, bersama [alat tangkapan](14-screenshots-recording.md) lainnya.

Ini sangat membantu untuk mengambil alamat dari footer gambar atau nomor telepon yang tertanam di judul situs web.

![Pemberitahuan yang mengonfirmasi bahwa teks dari pilihan telah disalin ke clipboard](images/text-extraction.webp)

### Dikte

Tahan `Right Alt` dan bicaralah, dan teks yang didiktekan akan muncul di area input yang sedang terfokus saat Anda melepaskannya. Atau tekan `Alt + Space` untuk mulai mendikte dan tekan lagi untuk berhenti.

Tiga backend dikte (program yang melakukan transkripsi) didukung, dan hotkey yang sama berfungsi dengan semuanya. Pilih salah satu melalui _Setup > Defaults > Dictation_ di menu Omarchy. Memilih sebuah backend akan menginstalnya jika diperlukan dan menjadikannya sebagai default untuk dikte.

| Backend | Cara kerjanya | Pengaturan |
| --- | --- | --- |
| [Superwhisper](https://superwhisper.com/) | Default pada instalasi baru, menggunakan pemrosesan cloud tanpa unduhan model offline | Jendela pengaturannya sendiri, tempat Anda memilih pemrosesan cloud atau lokal. Selalu diperbarui oleh `omarchy update` |
| [Voxtype](https://voxtype.io/) | Berjalan di mesin Anda. Memuat model bahasa Inggris dasar yang memakan tempat 150MB | Ubah model dengan `voxtype setup model`, dan pengaturan lainnya di `~/.config/voxtype/config.toml` |
| [Hex](https://anoma.ly/hex/) | Berjalan di mesin Anda. Mengunduh model bicaranya selama penyiapan dan berjalan sebagai layanan pengguna `hex.service` | Buka jendelanya dari ikon tray di bilah atas atau dengan menjalankan `hex` untuk mengubah model dan pengaturan lainnya |

Jalankan `omarchy default dictation` untuk melihat backend mana yang dipilih.

Beberapa hal yang perlu diketahui tentang tombol-tombol ini:

- `Right Alt` juga memulai dikte saat digunakan bersama modifier lain, jadi gunakan `Left Alt` untuk hotkey yang memerlukan Alt.
- Pada tata letak keyboard di mana `Right Alt` adalah AltGr, termasuk saat tata letak seperti itu adalah tata letak yang Anda pindah ke sana, tahan tombol itu sendiri sesaat untuk mendikte. AltGr yang ditekan bersama tombol lain tetap mengetikkan karakternya.
- Memilih Superwhisper menonaktifkan hotkey tahan miliknya sendiri dan mengatur toggle miliknya sendiri ke `Ctrl + Alt + Space`, sehingga tetap terpisah dari tombol perekaman Omarchy. Superwhisper memerlukan setidaknya satu hotkey perekaman miliknya sendiri, dan hotkey pembatalannya tetap tersedia. Tidak ada konfigurasi Superwhisper yang diperlukan di `~/.config/hypr/`.
- Jika Anda menyiapkan dikte sebelum `Alt + Space` menjadi default, Anda mungkin masih memiliki `F9` untuk push-to-talk atau `Super + Ctrl + X` untuk mengaktifkan/menonaktifkan dikte. Panel agen juga menggunakan `Super + Ctrl + X`. Untuk membebaskan tombol-tombol itu untuk aplikasi dan panel, hapus semua binding dikte lama di bawah _Setup > Keyboard > Keybindings_.

Untuk hotkey dan skrip Anda sendiri, gunakan `omarchy dictation start`, `omarchy dictation stop`, dan `omarchy dictation toggle`. Backend yang dipilih menangani perekaman dan transkripsi.

### Menambahkan backend lain

Backend tambahan dapat terintegrasi tanpa mengubah Omarchy:

- Sediakan executable bernama `omarchy-dictation-<backend>` di `PATH` yang menerima `start`, `stop`, dan `toggle` dan segera kembali, dengan status bukan nol saat gagal. `stop` harus berhasil saat penyedia dalam keadaan idle atau tidak tersedia.
- Sediakan `omarchy-install-dictation-<backend>` untuk penyiapan; `omarchy default dictation <backend>` menjalankannya. Ini mengonfigurasi penyedia dan memanggil `omarchy-dictation-use <backend>` setelah penyiapan berhasil, yang menghentikan backend sebelumnya dan menyimpan pilihan.
- Nama backend menggunakan huruf kecil, angka, dan tanda hubung.
- Tambahkan entri menu Defaults melalui ekstensi menu Omarchy untuk memanggil pemilih tersebut.
- Integrasi desktop opsional dapat berada di `${XDG_CONFIG_HOME:-$HOME/.config}/<backend>/shortcuts.lua`.
