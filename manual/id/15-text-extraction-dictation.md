# Ekstraksi Teks & Dikte

Dua cara mendapatkan teks tanpa mengetiknya: ambil dari apa pun yang ada di layar, atau ucapkan saja.

### Ekstraksi Teks

Tekan `Super + Ctrl + Print Screen` untuk memilih bagian layar yang teksnya akan diekstrak. Tesseract, mesin OCR (pengenalan teks) sumber terbuka, lalu dengan cepat mengubah pilihan itu menjadi teks dan menaruhnya di clipboard. Setelah itu kamu tinggal menekan `Super + V` untuk menempelkannya. Fitur ini juga ada di bawah _Trigger > Capture_ di menu Omarchy, bersama [alat tangkapan](14-screenshots-recording.md) lainnya.

Ini sangat membantu untuk mengambil alamat dari footer gambar atau nomor telepon yang tertanam di judul situs web.

![Notifikasi yang mengonfirmasi bahwa teks dari pilihan telah disalin ke clipboard](images/text-extraction.webp)

### Dikte

Tahan `Right Alt` dan bicaralah, maka teks hasil dikte akan muncul di area input yang sedang aktif. Atau tekan `Alt + Space` untuk mulai mendikte dan tekan lagi untuk berhenti.

Tiga backend dikte (program yang melakukan transkripsi) didukung, dan hotkey yang sama berfungsi dengan semuanya. Pilih salah satu melalui _Setup > Dictation > Engine_ di menu Omarchy. Memilih sebuah backend akan menginstalnya jika diperlukan dan menjadikannya default untuk dikte.

| Backend | Cara kerjanya | Pengaturan |
| --- | --- | --- |
| [Superwhisper](https://superwhisper.com/) | Default pada instalasi baru dalam setiap bahasa lain, di mana menekan `Alt + Space` untuk pertama kalinya akan menginstalnya (unduhan 65MB). Menggunakan pemrosesan cloud tanpa unduhan model offline | Jendela pengaturannya sendiri, tempat kamu memilih pemrosesan cloud atau lokal. Selalu diperbarui oleh `omarchy update` |
| [Omarchy](https://github.com/omacom/omarchy-dictation) | Default pada instalasi baru dalam bahasa Arab, Tionghoa, Belanda, Inggris, Prancis, Jerman, Yunani, Italia, Jepang, Korea, Polandia, Portugis, Spanyol, dan Vietnam, dan ia mengenali sendiri bahasa mana di antara bahasa-bahasa itu yang kamu ucapkan. Berjalan sepenuhnya di mesinmu, tanpa akun atau layanan latar belakang. Unduhan 430MB, ditambah sekitar 440MB pada Intel Panther Lake, di mana ia berjalan di NPU. Juga menghilangkan "um" dan awal kalimat yang salah | Tidak ada yang perlu diatur. Ia mengetik sekaligus saat kamu berhenti, atau selagi kamu bicara dengan _Setup > Dictation > Live_. Nama-nama di jendela tempat kamu mendikte akan keluar dengan benar, karena ia membaca jendela tersebut selagi kamu bicara, tanpa menyimpan atau mengirim apa pun. Daftarkan nama dan istilah lain yang sering salah didengarnya di bawah _Setup > Dictation > Words_, satu per baris. Selagi ia mendengarkan, musik dan video dijeda, ikon mikrofon muncul di bar atas dan cahaya mengikuti suaramu di sepanjang bagian bawah jendela |
| [Hex](https://anoma.ly/hex/) | Berjalan di mesinmu. Mengunduh model ucapannya selama penyiapan dan berjalan sebagai layanan pengguna `hex.service` | Buka jendelanya dari ikon tray di bar atas atau dengan menjalankan `hex` untuk mengubah model dan pengaturan lainnya |

Jalankan `omarchy default dictation` untuk melihat mana yang dipilih.

Beberapa hal yang perlu diketahui tentang tombol-tombolnya:

- `Right Alt` juga memulai dikte bila digunakan bersama modifier lain, jadi gunakan `Left Alt` untuk hotkey yang membutuhkan Alt.
- Pada tata letak keyboard di mana `Right Alt` adalah AltGr, termasuk bila tata letak semacam itu adalah salah satu yang kamu beralih ke sana, tahan tombol itu sendiri sebentar untuk mendikte. AltGr yang ditekan bersama tombol lain tetap mengetikkan karakternya.
- Memilih Superwhisper menonaktifkan hotkey tahannya sendiri dan menyetel toggle-nya sendiri ke `Ctrl + Alt + Space`, menjaganya tetap terpisah dari tombol perekaman Omarchy. Superwhisper memerlukan setidaknya satu hotkey perekamannya sendiri, dan hotkey pembatalannya tetap tersedia. Tidak diperlukan konfigurasi Superwhisper di `~/.config/hypr/`.
- Jika kamu menyiapkan dikte sebelum `Alt + Space` menjadi default, kamu mungkin masih memiliki `F9` untuk push-to-talk atau `Super + Ctrl + X` untuk mengaktifkan/menonaktifkan dikte. Panel agen juga menggunakan `Super + Ctrl + X`. Untuk membebaskan tombol-tombol itu bagi aplikasi dan panel, hapus binding dikte lama apa pun di bawah _Setup > Keyboard > Keybindings_.

Untuk hotkey dan skripmu sendiri, gunakan `omarchy dictation start`, `omarchy dictation stop`, dan `omarchy dictation toggle`. Backend yang dipilih menangani perekaman dan transkripsinya.

### Menambahkan backend lain

Backend tambahan dapat terintegrasi tanpa mengubah Omarchy:

- Sediakan executable bernama `omarchy-dictation-<backend>` di `PATH` yang menerima `start`, `stop`, dan `toggle` dan segera kembali, dengan status bukan nol bila gagal. `stop` harus berhasil bila penyedianya sedang idle atau tidak tersedia.
- Sediakan `omarchy-install-dictation-<backend>` untuk penyiapan; `omarchy default dictation <backend>` meluncurkannya. Ia mengonfigurasi penyedia dan memanggil `omarchy-dictation-use <backend>` setelah penyiapan berhasil, yang menghentikan backend sebelumnya dan menyimpan pilihannya.
- Nama backend menggunakan huruf kecil, digit, dan tanda hubung.
- Tambahkan entri menu di bawah `setup.dictation.engine` melalui ekstensi menu Omarchy untuk memanggil pemilih itu.
- Integrasi desktop opsional dapat ditempatkan di `${XDG_CONFIG_HOME:-$HOME/.config}/<backend>/shortcuts.lua`.
