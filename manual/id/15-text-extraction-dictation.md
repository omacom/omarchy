# Ekstraksi Teks & Dikte

Dua cara mendapatkan teks tanpa mengetiknya: mengambilnya dari apa pun di layar, atau mengucapkannya.

### Ekstraksi Teks

Tekan `Super + Ctrl + Print Screen` untuk memilih wilayah di layar untuk ekstraksi teks. Tesseract, mesin OCR (pengenalan teks) sumber terbuka, kemudian akan dengan cepat mengubah pilihan itu menjadi teks dan menempatkannya di clipboard. Lalu Anda cukup menekan `Super + V` untuk menempel. Ini juga ada di bawah _Trigger > Capture_ di menu Omarchy, bersama [alat tangkapan](14-screenshots-recording.md) lainnya.

Ini sangat membantu untuk mengambil alamat dari footer gambar atau nomor telepon yang tertanam di judul situs web.

![Pemberitahuan yang mengonfirmasi bahwa teks dari pilihan telah disalin ke clipboard](images/text-extraction.webp)

### Dikte

Tahan `Right Alt` dan bicaralah, dan teks yang didiktekan akan muncul di area input yang terfokus. Atau tekan `Alt + Space` untuk mulai mendikte dan tekan lagi untuk berhenti.

Empat backend dikte (program yang melakukan transkripsi) didukung, dan hotkey yang sama bekerja dengan semuanya. Pilih salah satu melalui _Setup > Defaults > Dictation_ di menu Omarchy. Memilih backend akan menginstalnya jika diperlukan dan menjadikannya default untuk dikte.

| Backend | Cara kerjanya | Pengaturan |
| --- | --- | --- |
| [Superwhisper](https://superwhisper.com/) | Default pada instalasi baru dalam semua bahasa lainnya, menggunakan pemrosesan cloud tanpa unduhan model offline | Jendela pengaturannya sendiri, tempat Anda memilih pemrosesan cloud atau lokal. Tetap diperbarui oleh `omarchy update` |
| [Omarchy](https://github.com/omacom/omarchy-dictation) | Default pada instalasi baru dalam bahasa Arab, Tionghoa, Belanda, Inggris, Prancis, Jerman, Yunani, Italia, Jepang, Korea, Polandia, Portugis, Spanyol, dan Vietnam, dan ia mendengar sendiri bahasa mana di antaranya yang Anda ucapkan. Berjalan sepenuhnya di mesin Anda, tanpa akun atau layanan latar belakang. Unduhan 430MB, ditambah sekitar 440MB pada Intel Panther Lake, di mana ia berjalan pada NPU. Juga menghilangkan "um" dan awal yang salah | Tidak ada yang perlu diatur. Ia mengetik pada setiap jeda saat Anda berbicara. Saat ia mendengarkan, musik dan video dijeda, ikon mikrofon muncul di bar atas dan cahaya mengikuti suara Anda di sepanjang bagian bawah jendela |
| [Voxtype](https://voxtype.io/) | Berjalan di mesin Anda. Memuat model bahasa Inggris dasar yang memakan 150MB | Ubah model dengan `voxtype setup model`, dan pengaturan lainnya di `~/.config/voxtype/config.toml` |
| [Hex](https://anoma.ly/hex/) | Berjalan di mesin Anda. Mengunduh model ucapannya selama penyiapan dan berjalan sebagai layanan pengguna `hex.service` | Buka jendelanya dari ikon tray di bar atas atau dengan menjalankan `hex` untuk mengubah model dan pengaturan lainnya |

Jalankan `omarchy default dictation` untuk melihat mana yang dipilih.

Beberapa hal yang perlu diketahui tentang tombol-tombolnya:

- `Right Alt` juga memulai dikte saat digunakan bersama modifier lain, jadi gunakan `Left Alt` untuk hotkey yang membutuhkan Alt.
- Pada tata letak keyboard di mana `Right Alt` adalah AltGr, termasuk saat tata letak seperti itu adalah salah satu yang Anda gunakan bergantian, tahan tombol itu sendiri sebentar untuk mendikte. AltGr yang ditekan bersama tombol lain tetap mengetikkan karakternya.
- Memilih Superwhisper menonaktifkan hotkey tahannya sendiri dan mengatur toggle-nya sendiri ke `Ctrl + Alt + Space`, sehingga tetap terpisah dari tombol perekaman Omarchy. Superwhisper memerlukan setidaknya satu hotkey perekaman miliknya sendiri, dan hotkey pembatalannya tetap tersedia. Tidak diperlukan konfigurasi Superwhisper di `~/.config/hypr/`.
- Jika Anda menyiapkan dikte sebelum `Alt + Space` menjadi default, Anda mungkin masih memiliki `F9` untuk push-to-talk atau `Super + Ctrl + X` untuk mengaktifkan/menonaktifkan dikte. Panel agen juga menggunakan `Super + Ctrl + X`. Untuk membebaskan tombol-tombol tersebut untuk aplikasi dan panel, hapus semua binding dikte lama di bawah _Setup > Keyboard > Keybindings_.

Untuk hotkey dan skrip Anda sendiri, gunakan `omarchy dictation start`, `omarchy dictation stop`, dan `omarchy dictation toggle`. Backend yang dipilih menangani perekaman dan transkripsi.

### Menambahkan backend lain

Backend tambahan dapat terintegrasi tanpa mengubah Omarchy:

- Sediakan executable bernama `omarchy-dictation-<backend>` di `PATH` yang menerima `start`, `stop`, dan `toggle` dan segera kembali, dengan status bukan nol saat gagal. `stop` harus berhasil saat penyedia dalam keadaan idle atau tidak tersedia.
- Sediakan `omarchy-install-dictation-<backend>` untuk penyiapan; `omarchy default dictation <backend>` meluncurkannya. Ia mengonfigurasi penyedia dan memanggil `omarchy-dictation-use <backend>` setelah penyiapan berhasil, yang menghentikan backend sebelumnya dan menyimpan pilihan.
- Nama backend menggunakan huruf kecil, digit, dan tanda hubung.
- Tambahkan entri menu Defaults melalui ekstensi menu Omarchy untuk memanggil pemilih tersebut.
- Integrasi desktop opsional dapat ditempatkan di `${XDG_CONFIG_HOME:-$HOME/.config}/<backend>/shortcuts.lua`.
