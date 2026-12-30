# Ekstraksi Teks & Dikte

Dua cara untuk mendapatkan teks tanpa mengetiknya: ambil dari apa pun yang ada di layar, atau ucapkan saja.

### Ekstraksi Teks

Tekan `Super + Ctrl + Print Screen` untuk memilih area di layar untuk ekstraksi teks. Tesseract, mesin OCR (pengenalan teks) sumber terbuka, lalu akan dengan cepat mengubah pilihan itu menjadi teks dan menaruhnya di clipboard. Lalu kamu cukup menekan `Super + V` untuk menempelkannya. Ini juga ada di bawah _Trigger > Capture_ di menu Omarchy, bersama dengan [alat tangkapan](14-screenshots-recording.md) lainnya.

Ini sangat membantu untuk mengambil alamat dari footer gambar atau nomor telepon yang tertanam di judul situs web.

![Pemberitahuan yang mengonfirmasi bahwa teks dari pilihan telah disalin ke clipboard](images/text-extraction.webp)

### Dikte

Tahan `Right Alt` dan bicaralah, dan teks yang didiktekan akan muncul di area input yang terfokus. Atau tekan `Alt + Space` untuk mulai mendikte dan tekan lagi untuk berhenti.

Empat backend dikte (program yang melakukan transkripsi) didukung, dan hotkey yang sama berfungsi dengan setiap backend. Pilih salah satu melalui _Setup > Dictation > Engine_ di menu Omarchy. Memilih backend akan menginstalnya jika diperlukan dan menjadikannya backend default untuk dikte.

| Backend | Cara kerjanya | Pengaturan |
| --- | --- | --- |
| [Superwhisper](https://superwhisper.com/) | Backend default pada instalasi baru dalam setiap bahasa lainnya, menggunakan pemrosesan cloud tanpa unduhan model offline | Jendela pengaturannya sendiri, tempat kamu memilih pemrosesan cloud atau lokal. Backend ini selalu diperbarui oleh `omarchy update` |
| [Omarchy](https://github.com/omacom/omarchy-dictation) | Backend default pada instalasi baru dalam bahasa Arab, Mandarin, Belanda, Inggris, Prancis, Jerman, Yunani, Italia, Jepang, Korea, Polandia, Portugis, Spanyol, dan Vietnam, dan backend ini bisa mengenali dengan sendirinya bahasa mana dari bahasa-bahasa itu yang kamu ucapkan. Berjalan sepenuhnya di mesinmu, tanpa akun atau layanan latar belakang. Unduhan sebesar 430MB, ditambah sekitar 440MB di Intel Panther Lake, tempat backend ini berjalan di NPU. Juga menghilangkan "um" dan awal bicara yang keliru | Tidak ada yang perlu disiapkan. Backend ini mengetik sekaligus ketika kamu berhenti, atau selagi kamu bicara dengan _Setup > Dictation > Live_. Nama-nama di jendela tempat kamu mendikte akan keluar dengan benar, karena backend ini membaca jendela selagi kamu bicara, tanpa menyimpan atau mengirim apa pun. Daftarkan nama dan istilah lain yang salah dikenali backend ini di bawah _Setup > Dictation > Words_, satu per baris. Selagi backend ini mendengarkan, musik dan video dijeda, ikon mikrofon muncul di bilah atas, dan cahaya mengikuti suaramu di sepanjang bagian bawah jendela |
| [Voxtype](https://voxtype.io/) | Berjalan di mesinmu. Memuat model bahasa Inggris dasar yang ukurannya 150MB | Ubah model dengan `voxtype setup model`, dan pengaturan lainnya di `~/.config/voxtype/config.toml` |
| [Hex](https://anoma.ly/hex/) | Berjalan di mesinmu. Mengunduh model ucapannya selama penyiapan dan berjalan sebagai layanan pengguna `hex.service` | Buka jendelanya dari ikon tray di bilah atas atau dengan menjalankan `hex` untuk mengubah model dan pengaturan lainnya |

Jalankan `omarchy default dictation` untuk melihat backend mana yang terpilih.

Beberapa hal yang perlu diketahui tentang tombol-tombolnya:

- `Right Alt` juga memulai dikte ketika digunakan bersama modifier lain, jadi gunakan `Left Alt` untuk hotkey yang membutuhkan Alt.
- Pada tata letak keyboard di mana `Right Alt` adalah AltGr, termasuk ketika tata letak semacam itu adalah salah satu tata letak yang kamu gunakan setelah beralih, tahan tombol itu sendiri sejenak untuk mendikte. AltGr yang ditekan bersama tombol lain tetap akan mengetikkan karakternya.
- Memilih Superwhisper menonaktifkan hotkey tahan bawaannya sendiri dan mengatur toggle bawaannya ke `Ctrl + Alt + Space`, sehingga tetap terpisah dari tombol perekaman Omarchy. Superwhisper membutuhkan setidaknya satu hotkey perekaman bawaannya sendiri, dan hotkey pembatalannya tetap tersedia. Tidak diperlukan konfigurasi Superwhisper di `~/.config/hypr/`.
- Jika kamu menyiapkan dikte sebelum `Alt + Space` menjadi tombol default, kamu mungkin masih memiliki `F9` untuk push-to-talk atau `Super + Ctrl + X` untuk mengaktifkan/menonaktifkan dikte. Panel agen juga menggunakan `Super + Ctrl + X`. Untuk membebaskan tombol-tombol itu bagi aplikasi dan panel, hapus binding dikte lama apa pun di bawah _Setup > Keyboard > Keybindings_.

Untuk hotkey dan skripmu sendiri, gunakan `omarchy dictation start`, `omarchy dictation stop`, dan `omarchy dictation toggle`. Backend yang terpilih akan menangani perekaman dan transkripsinya.

### Menambahkan backend lain

Backend tambahan dapat terintegrasi tanpa mengubah Omarchy:

- Sediakan executable bernama `omarchy-dictation-<backend>` di `PATH` yang menerima `start`, `stop`, dan `toggle` dan segera kembali, dengan status bukan nol saat gagal. `stop` harus berhasil ketika penyedianya menganggur atau tidak tersedia.
- Sediakan `omarchy-install-dictation-<backend>` untuk penyiapan; `omarchy default dictation <backend>` meluncurkannya. Perintah itu mengonfigurasi penyedia dan memanggil `omarchy-dictation-use <backend>` setelah penyiapan berhasil, yang menghentikan backend sebelumnya dan menyimpan pilihan tersebut.
- Nama backend menggunakan huruf kecil, digit, dan tanda hubung.
- Tambahkan entri menu di bawah `setup.dictation.engine` melalui ekstensi menu Omarchy untuk memanggil pemilih tersebut.
- Integrasi desktop opsional dapat berada di `${XDG_CONFIG_HOME:-$HOME/.config}/<backend>/shortcuts.lua`.
