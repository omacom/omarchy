# Ekstraksi Teks & Diktasi

Dua cara mendapatkan teks tanpa mengetiknya: ambil dari apa pun yang ada di layar, atau ucapkan.

### Ekstraksi Teks

Tekan `Super + Ctrl + Print Screen` untuk memilih area di layar untuk ekstraksi teks. Tesseract, mesin OCR (pengenalan teks) open source, kemudian akan dengan cepat mengubah pilihan tersebut menjadi teks dan menempatkannya di clipboard. Lalu kamu cukup menekan `Super + V` untuk menempel. Fitur ini juga ada di bawah _Trigger > Capture_ di menu Omarchy, bersama [alat capture](14-screenshots-recording.md) lainnya.

Ini sangat membantu untuk mengambil alamat dari footer gambar atau nomor telepon yang tertanam di headline website.

![Pemberitahuan yang mengonfirmasi bahwa teks dari pilihan telah disalin ke clipboard](images/text-extraction.webp)

### Diktasi

Tahan `Right Alt` dan bicaralah, dan teks yang didiktekan akan muncul di area input yang sedang difokuskan. Atau tekan `Alt + Space` untuk mulai mendikte dan tekan lagi untuk berhenti.

Empat backend diktasi (program yang melakukan transkripsi) didukung, dan hotkey yang sama bekerja dengan semuanya. Pilih salah satu melalui _Setup > Dictation > Engine_ di menu Omarchy. Memilih sebuah backend akan menginstalnya jika diperlukan dan menjadikannya default untuk diktasi.

| Backend | Cara kerjanya | Pengaturan |
| --- | --- | --- |
| [Superwhisper](https://superwhisper.com/) | Default pada instalasi baru di setiap bahasa lainnya, menggunakan pemrosesan cloud tanpa unduhan model offline | Jendela pengaturannya sendiri, tempat kamu memilih pemrosesan cloud atau lokal. Tetap diperbarui oleh `omarchy update` |
| [Omarchy](https://github.com/omacom/omarchy-dictation) | Default pada instalasi baru dalam bahasa Arab, Cina, Belanda, Inggris, Prancis, Jerman, Yunani, Italia, Jepang, Korea, Polandia, Portugis, Spanyol, dan Vietnam, dan ia mendengar sendiri bahasa mana dari bahasa-bahasa tersebut yang kamu ucapkan. Berjalan sepenuhnya di mesin kamu, tanpa akun atau layanan latar belakang. Unduhan sebesar 430MB, ditambah sekitar 440MB di Intel Panther Lake, tempat ia berjalan di NPU. Juga menghilangkan "um" dan awal yang salah | Tidak ada yang perlu diatur. Ia mengetik semuanya sekaligus saat kamu berhenti, atau saat kamu berbicara dengan _Setup > Dictation > Live_. Cantumkan nama dan istilah yang salah dikenali di bawah _Setup > Dictation > Words_, satu per baris. Saat ia mendengarkan, musik dan video dijeda, ikon mikrofon muncul di bar atas, dan cahaya mengikuti suara kamu di sepanjang bagian bawah jendela |
| [Voxtype](https://voxtype.io/) | Berjalan di mesin kamu. Memuat model bahasa Inggris dasar yang memakan tempat 150MB | Ubah model dengan `voxtype setup model`, dan pengaturan lainnya di `~/.config/voxtype/config.toml` |
| [Hex](https://anoma.ly/hex/) | Berjalan di mesin kamu. Mengunduh model bicaranya selama pengaturan dan berjalan sebagai layanan pengguna `hex.service` | Buka jendelanya dari ikon tray di bar atas atau dengan menjalankan `hex` untuk mengubah model dan pengaturan lainnya |

Jalankan `omarchy default dictation` untuk melihat mana yang dipilih.

Beberapa hal yang perlu diketahui tentang tombol-tombol ini:

- `Right Alt` juga memulai diktasi saat digunakan bersama modifier lain, jadi gunakan `Left Alt` untuk hotkey yang membutuhkan Alt.
- Pada layout keyboard di mana `Right Alt` adalah AltGr, termasuk saat layout seperti itu adalah salah satu layout yang kamu gunakan untuk beralih, tahan tombol tersebut sendiri sejenak untuk mendikte. AltGr yang ditekan bersama tombol lain tetap mengetik karakternya.
- Memilih Superwhisper menonaktifkan hotkey tahan miliknya sendiri dan mengatur toggle miliknya sendiri ke `Ctrl + Alt + Space`, sehingga tetap terpisah dari tombol perekaman Omarchy. Superwhisper memerlukan setidaknya satu hotkey perekaman miliknya sendiri, dan hotkey pembatalannya tetap tersedia. Tidak ada konfigurasi Superwhisper yang diperlukan di `~/.config/hypr/`.
- Jika kamu mengatur diktasi sebelum `Alt + Space` menjadi default, kamu mungkin masih memiliki `F9` untuk push-to-talk atau `Super + Ctrl + X` untuk mengaktifkan/menonaktifkan diktasi. Panel agen juga menggunakan `Super + Ctrl + X`. Untuk membebaskan tombol-tombol tersebut untuk aplikasi dan panel, hapus binding diktasi lama apa pun di bawah _Setup > Keyboard > Keybindings_.

Untuk hotkey dan skrip kamu sendiri, gunakan `omarchy dictation start`, `omarchy dictation stop`, dan `omarchy dictation toggle`. Backend yang dipilih menangani perekaman dan transkripsi.

### Menambahkan backend lain

Backend tambahan dapat terintegrasi tanpa mengubah Omarchy:

- Sediakan executable bernama `omarchy-dictation-<backend>` di `PATH` yang menerima `start`, `stop`, dan `toggle` dan segera kembali, dengan status bukan nol saat gagal. `stop` harus berhasil saat provider dalam keadaan idle atau tidak tersedia.
- Sediakan `omarchy-install-dictation-<backend>` untuk pengaturan; `omarchy default dictation <backend>` meluncurkannya. Ia mengonfigurasi provider dan memanggil `omarchy-dictation-use <backend>` setelah pengaturan berhasil, yang menghentikan backend sebelumnya dan menyimpan pilihan tersebut.
- Nama backend menggunakan huruf kecil, angka, dan tanda hubung.
- Tambahkan entri menu di bawah `setup.dictation.engine` melalui ekstensi menu Omarchy untuk memanggil pemilih tersebut.
- Integrasi desktop opsional dapat ditempatkan di `${XDG_CONFIG_HOME:-$HOME/.config}/<backend>/shortcuts.lua`.
