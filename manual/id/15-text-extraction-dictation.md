# Ekstraksi Teks & Dikte

Dua cara mendapatkan teks tanpa mengetiknya: ambil dari apa pun yang ada di layar, atau ucapkan saja.

### Ekstraksi Teks

Tekan `Super + Ctrl + Print Screen` untuk memilih area di layar untuk ekstraksi teks. Tesseract, mesin OCR (pengenalan teks) sumber terbuka, kemudian akan dengan cepat mengubah pilihan tersebut menjadi teks dan menaruhnya di clipboard. Lalu kamu cukup menekan `Super + V` untuk menempelkannya. Fitur ini juga ada di _Trigger > Capture_ dalam menu Omarchy, bersama [alat tangkapan](14-screenshots-recording.md) lainnya.

Ini sangat membantu untuk mengambil alamat dari footer gambar atau nomor telepon yang tertanam di headline situs web.

![Notifikasi yang mengonfirmasi bahwa teks dari pilihan telah disalin ke clipboard](images/text-extraction.webp)

### Dikte

Tahan `Right Alt` dan bicara, maka teks yang didiktekan akan muncul di area input yang sedang fokus. Atau tekan `Alt + Space` untuk mulai mendikte dan tekan lagi untuk berhenti.

Dua backend dikte (program yang melakukan transkripsi) didukung, dan hotkey yang sama berfungsi untuk keduanya. Pilih salah satu melalui _Setup > Dictation > Engine_ di menu Omarchy. Memilih backend akan menginstalnya jika diperlukan dan menjadikannya default untuk dikte.

| Backend | Cara kerjanya | Pengaturan |
| --- | --- | --- |
| [Superwhisper](https://superwhisper.com/) | Default pada instalasi baru dalam setiap bahasa lainnya, di mana menekan `Alt + Space` untuk pertama kali akan menginstalnya (unduhan 65MB). Menggunakan pemrosesan cloud tanpa unduhan model offline | Jendela pengaturannya sendiri, di mana kamu memilih pemrosesan cloud atau lokal. Selalu diperbarui oleh `omarchy update` |
| [Omarchy](https://github.com/omacom/omarchy-dictation) | Default pada instalasi baru dalam bahasa Arab, Tionghoa, Belanda, Inggris, Prancis, Jerman, Yunani, Italia, Jepang, Korea, Polandia, Portugis, Spanyol, dan Vietnam, dan ia mengenali sendiri bahasa mana di antara bahasa-bahasa tersebut yang kamu ucapkan. Berjalan sepenuhnya di mesimu, tanpa akun atau layanan latar belakang. Unduhan 430MB, ditambah sekitar 440MB pada Intel Panther Lake, di mana ia berjalan pada NPU. Juga menghilangkan "um" dan permulaan ucapan yang keliru | Tidak ada yang perlu disiapkan. Ia mengetik sekaligus saat kamu berhenti, atau seiring kamu berbicara dengan _Setup > Dictation > Live_. Nama-nama di jendela tempat kamu mendikte akan muncul dengan benar, karena ia membaca jendela tersebut saat kamu berbicara, tanpa menyimpan atau mengirim apa pun. Cantumkan nama dan istilah lain yang salah ditangkapnya di _Setup > Dictation > Words_, satu per baris. Saat ia mendengarkan, musik dan video dijeda, ikon mikrofon tampil di bilah atas, dan cahaya mengikuti suaramu di sepanjang bagian bawah jendela |

Jalankan `omarchy default dictation` untuk melihat mana yang dipilih.

Beberapa hal yang perlu diketahui tentang tombol-tombol ini:

- `Right Alt` juga memulai dikte saat digunakan bersama modifier lain, jadi gunakan `Left Alt` untuk hotkey yang membutuhkan Alt.
- Pada tata letak keyboard di mana `Right Alt` adalah AltGr, termasuk saat tata letak seperti itu adalah salah satu yang kamu gunakan setelah beralih, tahan tombol itu sendiri sejenak untuk mendikte. AltGr yang ditekan bersama tombol lain tetap mengetikkan karakternya.
- Memilih Superwhisper menonaktifkan hotkey tahan miliknya sendiri dan mengatur toggle miliknya sendiri ke `Ctrl + Alt + Space`, sehingga tetap terpisah dari tombol perekaman Omarchy. Superwhisper memerlukan setidaknya satu hotkey perekaman miliknya sendiri, dan hotkey pembatalannya tetap tersedia. Tidak diperlukan konfigurasi Superwhisper apa pun di `~/.config/hypr/`.
- Jika kamu menyiapkan dikte sebelum `Alt + Space` menjadi default, kamu mungkin masih memiliki `F9` untuk push-to-talk atau `Super + Ctrl + X` untuk mengaktifkan/menonaktifkan dikte. Panel agen juga menggunakan `Super + Ctrl + X`. Untuk membebaskan tombol-tombol tersebut bagi aplikasi dan panel, hapus binding dikte lama apa pun di _Setup > Keyboard > Keybindings_.

Untuk hotkey dan skripmu sendiri, gunakan `omarchy dictation start`, `omarchy dictation stop`, dan `omarchy dictation toggle`. Backend yang dipilih menangani perekaman dan transkripsi.

### Menambahkan backend lain

Backend tambahan dapat terintegrasi tanpa mengubah Omarchy:

- Sediakan executable bernama `omarchy-dictation-<backend>` di `PATH` yang menerima `start`, `stop`, dan `toggle` dan segera kembali, dengan status bukan nol saat gagal. `stop` harus berhasil saat penyedia sedang idle atau tidak tersedia.
- Sediakan `omarchy-install-dictation-<backend>` untuk penyiapan; `omarchy default dictation <backend>` meluncurkannya. Ia mengonfigurasi penyedia dan memanggil `omarchy-dictation-use <backend>` setelah penyiapan berhasil, yang menghentikan backend sebelumnya dan menyimpan pilihan tersebut.
- Nama backend menggunakan huruf kecil, digit, dan tanda hubung.
- Tambahkan entri menu di bawah `setup.dictation.engine` melalui ekstensi menu Omarchy untuk memanggil pemilih tersebut.
- Integrasi desktop opsional dapat berada di `${XDG_CONFIG_HOME:-$HOME/.config}/<backend>/shortcuts.lua`.
