# Pengekstrakan Teks & Pendiktean

Dua cara untuk mendapatkan teks tanpa menaipnya: keluarkannya daripada apa sahaja yang ada di skrin, atau sebutkannya.

### Pengekstrakan Teks

Tekan `Super + Ctrl + Print Screen` untuk memilih kawasan pada skrin bagi pengekstrakan teks. Tesseract, enjin OCR (pengecaman teks) sumber terbuka, kemudiannya akan menukar pilihan itu kepada teks dengan cepat dan meletakkannya pada papan keratan. Kemudian anda hanya perlu tekan `Super + V` untuk menampal. Ia juga berada di bawah _Trigger > Capture_ dalam menu Omarchy, bersama-sama [alat tangkapan](14-screenshots-recording.md) yang lain.

Ini sangat membantu untuk mengambil alamat daripada pengaki imej atau nombor telefon yang terbenam dalam tajuk utama laman web.

![Pemberitahuan yang mengesahkan bahawa teks daripada pilihan telah disalin ke papan keratan](images/text-extraction.webp)

### Pendiktean

Tahan `Right Alt` dan bercakap, dan teks yang didikte akan muncul dalam kawasan input yang difokuskan. Atau tekan `Alt + Space` untuk mula mendikte dan tekan sekali lagi untuk berhenti.

Empat backend pendiktean (program yang melakukan transkripsi) disokong, dan kekunci pintas yang sama berfungsi dengan setiap satunya. Pilih satu melalui _Setup > Defaults > Dictation_ dalam menu Omarchy. Memilih backend akan memasangnya jika perlu dan menjadikannya lalai untuk pendiktean.

| Backend | Cara ia berfungsi | Tetapan |
| --- | --- | --- |
| [Superwhisper](https://superwhisper.com/) | Lalai pada pemasangan baharu dalam setiap bahasa lain, menggunakan pemprosesan awan tanpa muat turun model luar talian | Tingkap tetapannya sendiri, tempat anda memilih pemprosesan awan atau setempat. Ia sentiasa dikemas kini oleh `omarchy update` |
| [Omarchy](https://github.com/omacom/omarchy-dictation) | Lalai pada pemasangan baharu dalam bahasa Arab, Cina, Belanda, Inggeris, Perancis, Jerman, Yunani, Itali, Jepun, Korea, Poland, Portugis, Sepanyol dan Vietnam, dan ia dapat mengecam sendiri bahasa mana antara bahasa tersebut yang anda tuturkan. Berjalan sepenuhnya pada mesin anda, tanpa akaun atau perkhidmatan latar. Muat turun bersaiz 430MB, ditambah kira-kira 440MB pada Intel Panther Lake, yang ia berjalan pada NPU. Turut membuang "um" dan permulaan yang tersilap | Tiada apa yang perlu disediakan. Ia menaip semuanya sekali gus apabila anda berhenti, atau semasa anda bercakap dengan `omarchy dictation live on`. Semasa ia mendengar, muzik dan video dijeda, ikon mikrofon dipaparkan pada bar atas dan cahaya yang menyala mengikut suara anda di sepanjang bahagian bawah tingkap |
| [Voxtype](https://voxtype.io/) | Berjalan pada mesin anda. Memuatkan model asas bahasa Inggeris yang bersaiz 150MB | Tukar model dengan `voxtype setup model`, dan tetapan lain dalam `~/.config/voxtype/config.toml` |
| [Hex](https://anoma.ly/hex/) | Berjalan pada mesin anda. Memuat turun model pertuturannya semasa persediaan dan berjalan sebagai perkhidmatan pengguna `hex.service` | Buka tingkapnya daripada ikon dulang pada bar atas atau dengan menjalankan `hex` untuk menukar model dan tetapan lain |

Jalankan `omarchy default dictation` untuk melihat yang mana satu dipilih.

Beberapa perkara yang perlu diketahui tentang kekunci ini:

- `Right Alt` juga memulakan pendiktean apabila digunakan bersama pengubah suai lain, jadi gunakan `Left Alt` untuk kekunci pintas yang memerlukan Alt.
- Pada susun atur papan kekunci yang `Right Alt` ialah AltGr, termasuk apabila susun atur sedemikian ialah susun atur yang anda tukar kepadanya, tahan ia bersendirian seketika untuk mendikte. AltGr yang ditekan bersama kekunci lain masih menaip aksaranya.
- Memilih Superwhisper akan melumpuhkan kekunci pintas tahan miliknya sendiri dan menetapkan togolnya sendiri kepada `Ctrl + Alt + Space`, supaya ia kekal berasingan daripada kekunci rakaman Omarchy. Superwhisper memerlukan sekurang-kurangnya satu kekunci pintas rakaman miliknya sendiri, dan kekunci pintas pembatalannya kekal tersedia. Tiada konfigurasi Superwhisper diperlukan dalam `~/.config/hypr/`.
- Jika anda menyediakan pendiktean sebelum `Alt + Space` menjadi lalai, anda mungkin masih mempunyai `F9` untuk tekan-untuk-bercakap atau `Super + Ctrl + X` untuk menogol pendiktean. Panel ejen juga menggunakan `Super + Ctrl + X`. Untuk membebaskan kekunci tersebut bagi aplikasi dan panel, alih keluar sebarang ikatan pendiktean legasi di bawah _Setup > Keyboard > Keybindings_.

Untuk kekunci pintas dan skrip anda sendiri, gunakan `omarchy dictation start`, `omarchy dictation stop`, dan `omarchy dictation toggle`. Backend yang dipilih mengendalikan rakaman dan transkripsi.

### Menambah backend lain

Backend tambahan boleh disepadukan tanpa mengubah Omarchy:

- Sediakan fail boleh laksana bernama `omarchy-dictation-<backend>` pada `PATH` yang menerima `start`, `stop`, dan `toggle` dan kembali dengan segera, dengan status bukan sifar jika gagal. `stop` mesti berjaya apabila penyedia melahu atau tidak tersedia.
- Sediakan `omarchy-install-dictation-<backend>` untuk persediaan; `omarchy default dictation <backend>` melancarkannya. Ia mengkonfigurasi penyedia dan memanggil `omarchy-dictation-use <backend>` selepas persediaan berjaya, yang menghentikan backend sebelumnya dan menyimpan pilihan tersebut.
- Nama backend menggunakan huruf kecil, digit, dan tanda sempang.
- Tambah entri menu Defaults melalui sambungan menu Omarchy untuk memanggil pemilih tersebut.
- Penyepaduan desktop pilihan boleh diletakkan dalam `${XDG_CONFIG_HOME:-$HOME/.config}/<backend>/shortcuts.lua`.
