# Ekstraksi Teks & Dikte

Dua cara mendapatkan teks tanpa mengetiknya: ambil dari apa pun di layar, atau ucapkan.

### Ekstraksi Teks

Tekan `Super + Ctrl + Print Screen` untuk memilih area di layar untuk ekstraksi teks. Tesseract, mesin OCR (pengenalan teks) sumber terbuka, kemudian akan dengan cepat mengubah pilihan tersebut menjadi teks dan menempatkannya di clipboard. Lalu kamu cukup menekan `Super + V` untuk menempel. Fitur ini juga ada di _Trigger > Capture_ di menu Omarchy, bersama [alat tangkapan](14-screenshots-recording.md) lainnya.

Ini sangat membantu untuk mengambil alamat dari footer gambar atau nomor telepon yang tertanam di judul situs web.

![Notifikasi yang mengonfirmasi bahwa teks dari pilihan telah disalin ke clipboard](images/text-extraction.webp)

### Dikte

Tahan `Right Alt` dan bicaralah, dan teks yang didiktekan akan muncul di area input yang sedang terfokus saat kamu melepaskannya. Atau tekan `Alt + Space` untuk mulai mendikte dan tekan lagi untuk berhenti.

Empat backend dikte (program yang melakukan transkripsi) didukung, dan hotkey yang sama bekerja dengan semuanya. Pilih salah satu melalui _Setup > Defaults > Dictation_ di menu Omarchy. Memilih backend akan menginstalnya jika diperlukan dan menjadikannya default untuk dikte.

| Backend | Cara kerjanya | Pengaturan |
| --- | --- | --- |
| [Superwhisper](https://superwhisper.com/) | Default pada instalasi baru, menggunakan pemrosesan cloud tanpa unduhan model offline | Jendela pengaturannya sendiri, tempat kamu memilih pemrosesan cloud atau lokal. Selalu diperbarui oleh `omarchy update` |
| [Omarchy](https://github.com/omacom/omarchy-dictation) | Berjalan sepenuhnya di mesinmu, tanpa akun atau layanan latar belakang. Unduhan 420MB. Juga menghilangkan "um" dan awal yang salah, hanya dalam bahasa Inggris | Tidak ada yang perlu diatur. Ikon mikrofon muncul di bilah atas saat mendengarkan |
| [Voxtype](https://voxtype.io/) | Berjalan di mesinmu. Memuat model bahasa Inggris dasar yang berukuran 150MB | Ubah model dengan `voxtype setup model`, dan pengaturan lain di `~/.config/voxtype/config.toml` |
| [Hex](https://anoma.ly/hex/) | Berjalan di mesinmu. Mengunduh model ucapannya selama penyiapan dan berjalan sebagai layanan pengguna `hex.service` | Buka jendelanya dari ikon tray di bilah atas atau dengan menjalankan `hex` untuk mengubah model dan pengaturan lainnya |

Jalankan `omarchy default dictation` untuk melihat mana yang dipilih.

Beberapa hal yang perlu diketahui tentang tombol-tombol ini:

- `Right Alt` juga memulai dikte saat digunakan bersama modifier lain, jadi gunakan `Left Alt` untuk hotkey yang membutuhkan Alt.
- Pada tata letak keyboard di mana `Right Alt` adalah AltGr, termasuk saat tata letak tersebut adalah salah satu yang kamu alihkan, tahan tombol itu sendiri sejenak untuk mendikte. AltGr yang ditekan bersama tombol lain tetap mengetik karakternya.
- Memilih Superwhisper menonaktifkan hotkey tahan miliknya sendiri dan mengatur toggle miliknya sendiri ke `Ctrl + Alt + Space`, sehingga tetap terpisah dari tombol perekaman Omarchy. Superwhisper memerlukan setidaknya satu hotkey perekaman miliknya sendiri, dan hotkey pembatalannya tetap tersedia. Tidak diperlukan konfigurasi Superwhisper di `~/.config/hypr/`.
- Jika kamu menyiapkan dikte sebelum `Alt + Space` menjadi default, kamu mungkin masih memiliki `F9` untuk push-to-talk atau `Super + Ctrl + X` untuk mengaktifkan/menonaktifkan dikte. Panel agen juga menggunakan `Super + Ctrl + X`. Untuk membebaskan tombol-tombol tersebut untuk aplikasi dan panel, hapus binding dikte lama apa pun di _Setup > Keyboard > Keybindings_.

Untuk hotkey dan skripmu sendiri, gunakan `omarchy dictation start`, `omarchy dictation stop`, dan `omarchy dictation toggle`. Backend yang dipilih menangani perekaman dan transkripsi.

### Menambahkan backend lain

Backend tambahan dapat terintegrasi tanpa mengubah Omarchy:

- Sediakan executable bernama `omarchy-dictation-<backend>` di `PATH` yang menerima `start`, `stop`, dan `toggle` dan segera kembali, dengan status bukan nol saat gagal. `stop` harus berhasil saat penyedia tidak aktif atau tidak tersedia.
- Sediakan `omarchy-install-dictation-<backend>` untuk penyiapan; `omarchy default dictation <backend>` meluncurkannya. Ini mengonfigurasi penyedia dan memanggil `omarchy-dictation-use <backend>` setelah penyiapan berhasil, yang menghentikan backend sebelumnya dan menyimpan pilihan.
- Nama backend menggunakan huruf kecil, angka, dan tanda hubung.
- Tambahkan entri menu Defaults melalui ekstensi menu Omarchy untuk memanggil pemilih tersebut.
- Integrasi desktop opsional dapat berada di `${XDG_CONFIG_HOME:-$HOME/.config}/<backend>/shortcuts.lua`.
