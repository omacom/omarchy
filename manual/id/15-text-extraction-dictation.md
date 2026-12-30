# Ekstraksi Teks & Dikte

Dua cara mendapatkan teks tanpa mengetiknya: ambil dari apa pun yang ada di layar, atau ucapkan.

### Ekstraksi Teks

Tekan `Super + Ctrl + Print Screen` untuk memilih area di layar untuk ekstraksi teks. Tesseract, mesin OCR (pengenalan teks) sumber terbuka, kemudian akan dengan cepat mengubah pilihan itu menjadi teks dan menempatkannya di clipboard. Lalu Anda cukup menekan `Super + V` untuk menempel. Fitur ini juga ada di bawah _Trigger > Capture_ dalam menu Omarchy, bersama [alat tangkapan](14-screenshots-recording.md) lainnya.

Ini sangat membantu untuk mengambil alamat dari footer gambar atau nomor telepon yang tertanam di headline situs web.

![Notifikasi yang mengonfirmasi bahwa teks dari pilihan telah disalin ke clipboard](images/text-extraction.webp)

### Dikte

Tahan `Right Alt` dan bicara, dan teks yang didiktekan muncul di area input yang sedang difokuskan. Atau tekan `Alt + Space` untuk mulai mendikte dan tekan lagi untuk berhenti.

Empat backend dikte (program yang melakukan transkripsi) didukung, dan hotkey yang sama berfungsi dengan semuanya. Pilih salah satu melalui _Setup > Dictation > Engine_ dalam menu Omarchy. Memilih backend akan menginstalnya jika diperlukan dan menjadikannya default untuk dikte.

| Backend | Cara kerjanya | Pengaturan |
| --- | --- | --- |
| [Superwhisper](https://superwhisper.com/) | Default pada instalasi baru dalam setiap bahasa lain, di mana menekan `Alt + Space` untuk pertama kalinya akan menginstalnya (unduhan 65MB). Menggunakan pemrosesan cloud tanpa unduhan model offline | Jendela pengaturannya sendiri, di mana Anda memilih pemrosesan cloud atau lokal. Tetap diperbarui oleh `omarchy update` |
| [Omarchy](https://github.com/omacom/omarchy-dictation) | Default pada instalasi baru dalam bahasa Arab, Cina, Belanda, Inggris, Prancis, Jerman, Yunani, Italia, Jepang, Korea, Polandia, Portugis, Spanyol, dan Vietnam, dan ia bisa mendengar sendiri bahasa mana di antaranya yang Anda ucapkan. Berjalan sepenuhnya di mesin Anda, tanpa akun atau layanan latar belakang. Unduhan 430MB, ditambah sekitar 440MB pada Intel Panther Lake, di mana ia berjalan di NPU. Juga menghilangkan "um" dan awal bicara yang keliru | Tidak ada yang perlu diatur. Ia mengetik sekaligus saat Anda berhenti, atau selagi Anda berbicara dengan _Setup > Dictation > Live_. Nama-nama di jendela tempat Anda mendikte akan keluar dengan benar, karena ia membaca jendela itu selagi Anda berbicara, tanpa menyimpan atau mengirim apa pun. Cantumkan nama dan istilah lain yang salah ditangkapnya di bawah _Setup > Dictation > Words_, satu per baris. Selagi ia mendengarkan, musik dan video berhenti sejenak, ikon mikrofon muncul di bar atas, dan cahaya mengikuti suara Anda di sepanjang bagian bawah jendela |
| [Voxtype](https://voxtype.io/) | Berjalan di mesin Anda. Memuat model bahasa Inggris dasar yang memakan ruang 150MB | Ubah model dengan `voxtype setup model`, dan pengaturan lain di `~/.config/voxtype/config.toml` |
| [Hex](https://anoma.ly/hex/) | Berjalan di mesin Anda. Mengunduh model bicaranya selama penyiapan dan berjalan sebagai layanan pengguna `hex.service` | Buka jendelanya dari ikon tray di bar atas atau dengan menjalankan `hex` untuk mengubah model dan pengaturan lain |

Jalankan `omarchy default dictation` untuk melihat mana yang dipilih.

Beberapa hal yang perlu diketahui tentang tombol-tombol ini:

- `Right Alt` juga memulai dikte saat digunakan bersama modifier lain, jadi gunakan `Left Alt` untuk hotkey yang membutuhkan Alt.
- Pada layout keyboard di mana `Right Alt` adalah AltGr, termasuk ketika layout seperti itu adalah layout yang Anda pindah kepadanya, tahan tombol itu sendirian sejenak untuk mendikte. AltGr yang ditekan bersama tombol lain tetap mengetikkan karakternya.
- Memilih Superwhisper menonaktifkan hotkey tahannya sendiri dan mengatur toggle-nya sendiri ke `Ctrl + Alt + Space`, agar tetap terpisah dari tombol perekaman Omarchy. Superwhisper memerlukan setidaknya satu hotkey perekaman miliknya sendiri, dan hotkey pembatalannya tetap tersedia. Tidak ada konfigurasi Superwhisper yang diperlukan di `~/.config/hypr/`.
- Jika Anda mengatur dikte sebelum `Alt + Space` menjadi default, Anda mungkin masih memiliki `F9` untuk push-to-talk atau `Super + Ctrl + X` untuk mengaktifkan/menonaktifkan dikte. Panel agen juga menggunakan `Super + Ctrl + X`. Untuk membebaskan tombol-tombol itu bagi aplikasi dan panel, hapus semua binding dikte lama di bawah _Setup > Keyboard > Keybindings_.

Untuk hotkey dan skrip Anda sendiri, gunakan `omarchy dictation start`, `omarchy dictation stop`, dan `omarchy dictation toggle`. Backend yang dipilih menangani perekaman dan transkripsi.

### Menambahkan backend lain

Backend tambahan dapat terintegrasi tanpa mengubah Omarchy:

- Sediakan executable bernama `omarchy-dictation-<backend>` di `PATH` yang menerima `start`, `stop`, dan `toggle` serta kembali dengan segera, dengan status nonzero saat gagal. `stop` harus berhasil ketika penyedia sedang idle atau tidak tersedia.
- Sediakan `omarchy-install-dictation-<backend>` untuk penyiapan; `omarchy default dictation <backend>` meluncurkannya. Ia mengonfigurasi penyedia dan memanggil `omarchy-dictation-use <backend>` setelah penyiapan berhasil, yang menghentikan backend sebelumnya dan menyimpan pilihan.
- Nama backend menggunakan huruf kecil, angka, dan tanda hubung.
- Tambahkan entri menu di bawah `setup.dictation.engine` melalui ekstensi menu Omarchy untuk memanggil pemilih tersebut.
- Integrasi desktop opsional dapat berada di `${XDG_CONFIG_HOME:-$HOME/.config}/<backend>/shortcuts.lua`.
