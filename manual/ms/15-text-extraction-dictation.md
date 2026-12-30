# Pengekstrakan Teks & Dikte

Dua cara untuk mendapatkan teks tanpa menaipnya: tarik keluar daripada apa sahaja pada skrin, atau sebutkannya.

### Pengekstrakan Teks

Tekan `Super + Ctrl + Print Screen` untuk memilih kawasan pada skrin bagi pengekstrakan teks. Tesseract, enjin OCR (pengecaman teks) sumber terbuka, kemudiannya akan menukar pilihan itu kepada teks dengan pantas dan meletakkannya pada papan klip. Kemudian anda hanya perlu tekan `Super + V` untuk menampal. Ia juga berada di bawah _Trigger > Capture_ dalam menu Omarchy, bersama-sama dengan [alat tangkapan](14-screenshots-recording.md) yang lain.

Ini sangat membantu untuk mengambil alamat daripada pengaki imej atau nombor telefon yang terbenam dalam tajuk utama laman web.

![Pemberitahuan yang mengesahkan bahawa teks daripada pilihan telah disalin ke papan klip](images/text-extraction.webp)

### Dikte

Tahan `Right Alt` dan bercakap, dan teks yang didiktekan akan muncul dalam kawasan input yang difokuskan. Atau tekan `Alt + Space` untuk mula mendikte dan tekan sekali lagi untuk berhenti.

Empat backend dikte (program yang melakukan transkripsi) disokong, dan kekunci pintas yang sama berfungsi dengan setiap satunya. Pilih satu melalui _Setup > Dictation > Engine_ dalam menu Omarchy. Memilih backend akan memasangnya jika perlu dan menjadikannya pilihan lalai untuk dikte.

| Backend | Cara ia berfungsi | Tetapan |
| --- | --- | --- |
| [Superwhisper](https://superwhisper.com/) | Pilihan lalai pada pemasangan baharu dalam setiap bahasa lain, menggunakan pemprosesan awan tanpa muat turun model luar talian | Tetingkap tetapannya sendiri, tempat anda memilih pemprosesan awan atau setempat. Ia dikekalkan terkini oleh `omarchy update` |
| [Omarchy](https://github.com/omacom/omarchy-dictation) | Pilihan lalai pada pemasangan baharu dalam bahasa Arab, Cina, Belanda, Inggeris, Perancis, Jerman, Yunani, Itali, Jepun, Korea, Poland, Portugis, Sepanyol dan Vietnam, dan ia dapat mengenal pasti dengan sendiri bahasa mana antara bahasa-bahasa itu yang anda tuturkan. Berjalan sepenuhnya pada mesin anda, tanpa akaun atau perkhidmatan latar. Muat turun bersaiz 430MB, ditambah kira-kira 440MB pada Intel Panther Lake, tempat ia berjalan pada NPU. Turut membuang "um" dan permulaan palsu | Tiada apa yang perlu disediakan. Ia menaip sekali gus apabila anda berhenti, atau semasa anda bercakap dengan _Setup > Dictation > Live_. Senaraikan nama dan istilah yang ia salah dengar di bawah _Setup > Dictation > Words_, satu bagi setiap baris. Semasa ia mendengar, muzik dan video berhenti seketika, ikon mikrofon muncul pada bar atas dan cahaya mengikuti suara anda di sepanjang bahagian bawah tetingkap |
| [Voxtype](https://voxtype.io/) | Berjalan pada mesin anda. Memuatkan model asas bahasa Inggeris yang bersaiz 150MB | Tukar model dengan `voxtype setup model`, dan tetapan lain dalam `~/.config/voxtype/config.toml` |
| [Hex](https://anoma.ly/hex/) | Berjalan pada mesin anda. Memuat turun model pertuturannya semasa persediaan dan berjalan sebagai perkhidmatan pengguna `hex.service` | Buka tetingkapnya daripada ikon dulang pada bar atas atau dengan menjalankan `hex` untuk menukar model dan tetapan lain |

Jalankan `omarchy default dictation` untuk melihat backend mana yang dipilih.

Beberapa perkara yang perlu diketahui tentang kekunci tersebut:

- `Right Alt` juga memulakan dikte apabila digunakan bersama-sama dengan pengubah lain, jadi gunakan `Left Alt` untuk kekunci pintas yang memerlukan Alt.
- Pada susun atur papan kekunci yang `Right Alt` ialah AltGr, termasuk apabila susun atur sebegitu ialah susun atur yang anda tukar kepadanya, tahan ia bersendirian seketika untuk mendikte. AltGr yang ditekan bersama-sama dengan kekunci lain masih menaip aksaranya.
- Memilih Superwhisper melumpuhkan kekunci pintas tahan miliknya sendiri dan menetapkan togol miliknya sendiri kepada `Ctrl + Alt + Space`, memisahkannya daripada kekunci rakaman Omarchy. Superwhisper memerlukan sekurang-kurangnya satu kekunci pintas rakaman miliknya sendiri, dan kekunci pintas pembatalannya kekal tersedia. Tiada konfigurasi Superwhisper diperlukan dalam `~/.config/hypr/`.
- Jika anda menyediakan dikte sebelum `Alt + Space` menjadi pilihan lalai, anda mungkin masih mempunyai `F9` untuk push-to-talk atau `Super + Ctrl + X` untuk menogol dikte. Panel ejen juga menggunakan `Super + Ctrl + X`. Untuk membebaskan kekunci tersebut bagi aplikasi dan panel, buang sebarang ikatan dikte legasi di bawah _Setup > Keyboard > Keybindings_.

Untuk kekunci pintas dan skrip anda sendiri, gunakan `omarchy dictation start`, `omarchy dictation stop`, dan `omarchy dictation toggle`. Backend yang dipilih mengendalikan rakaman dan transkripsi.

### Menambah backend lain

Backend tambahan boleh berintegrasi tanpa mengubah Omarchy:

- Sediakan fail boleh laksana bernama `omarchy-dictation-<backend>` pada `PATH` yang menerima `start`, `stop`, dan `toggle` serta kembali dengan segera, dengan status bukan sifar jika gagal. `stop` mesti berjaya apabila pembekal melahu atau tidak tersedia.
- Sediakan `omarchy-install-dictation-<backend>` untuk persediaan; `omarchy default dictation <backend>` melancarkannya. Ia mengkonfigurasi pembekal dan memanggil `omarchy-dictation-use <backend>` selepas persediaan berjaya, yang menghentikan backend sebelumnya dan menyimpan pilihan tersebut.
- Nama backend menggunakan huruf kecil, digit, dan tanda sempang.
- Tambah entri menu di bawah `setup.dictation.engine` melalui sambungan menu Omarchy untuk memanggil pemilih tersebut.
- Integrasi desktop pilihan boleh berada dalam `${XDG_CONFIG_HOME:-$HOME/.config}/<backend>/shortcuts.lua`.
