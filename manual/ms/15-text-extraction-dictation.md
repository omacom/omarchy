# Pengekstrakan Teks & Imlak

Dua cara untuk mendapatkan teks tanpa menaipnya: keluarkannya daripada apa-apa sahaja pada skrin, atau tuturkannya.

### Pengekstrakan Teks

Tekan `Super + Ctrl + Print Screen` untuk memilih kawasan pada skrin bagi pengekstrakan teks. Tesseract, enjin OCR (pengecaman teks) sumber terbuka, kemudian akan menukar pilihan itu kepada teks dengan pantas dan meletakkannya pada papan keratan. Kemudian anda hanya perlu tekan `Super + V` untuk menampal. Ia juga berada di bawah _Trigger > Capture_ dalam menu Omarchy, bersama-sama [alatan tangkapan](14-screenshots-recording.md) yang lain.

Ini sangat membantu untuk mengambil alamat daripada pengaki imej atau nombor telefon yang terbenam dalam tajuk utama laman web.

![Pemberitahuan yang mengesahkan bahawa teks daripada pilihan telah disalin ke papan keratan](images/text-extraction.webp)

### Imlak

Tahan `Right Alt` dan bercakap, dan teks yang diimlak akan muncul dalam kawasan input yang difokuskan. Atau tekan `Alt + Space` untuk mula mengimlak dan tekan sekali lagi untuk berhenti.

Tiga backend imlak (program yang melakukan transkripsi) disokong, dan kekunci pintas yang sama berfungsi dengan setiap satunya. Pilih satu melalui _Setup > Dictation > Engine_ dalam menu Omarchy. Memilih backend akan memasangnya jika perlu dan menjadikannya lalai untuk imlak.

| Backend | Cara ia berfungsi | Tetapan |
| --- | --- | --- |
| [Superwhisper](https://superwhisper.com/) | Lalai pada pemasangan baharu dalam setiap bahasa lain, di mana menekan `Alt + Space` buat kali pertama akan memasangnya (muat turun 65MB). Menggunakan pemprosesan awan tanpa muat turun model luar talian | Tetingkap tetapannya sendiri, di mana anda memilih pemprosesan awan atau setempat. Ia dikemas kini oleh `omarchy update` |
| [Omarchy](https://github.com/omacom/omarchy-dictation) | Lalai pada pemasangan baharu dalam bahasa Arab, Cina, Belanda, Inggeris, Perancis, Jerman, Yunani, Itali, Jepun, Korea, Poland, Portugis, Sepanyol dan Vietnam, dan ia mengecam sendiri bahasa mana antara bahasa tersebut yang anda tuturkan. Berjalan sepenuhnya pada mesin anda, tanpa akaun atau perkhidmatan latar. Muat turun 430MB, ditambah kira-kira 440MB pada Intel Panther Lake, di mana ia berjalan pada NPU. Turut membuang "um" dan permulaan palsu | Tiada apa yang perlu disediakan. Ia menaip sekali gus apabila anda berhenti, atau semasa anda bercakap dengan _Setup > Dictation > Live_. Nama dalam tetingkap yang anda imlak akan keluar dengan betul, kerana ia membaca tetingkap semasa anda bercakap, tanpa menyimpan atau menghantar apa-apa. Senaraikan nama dan istilah lain yang ia salahkan di bawah _Setup > Dictation > Words_, satu bagi setiap baris. Semasa ia mendengar, muzik dan video dijeda, ikon mikrofon dipaparkan pada bar atas dan cahaya mengikuti suara anda di sepanjang bahagian bawah tetingkap |
| [Hex](https://anoma.ly/hex/) | Berjalan pada mesin anda. Memuat turun model pertuturannya semasa persediaan dan berjalan sebagai perkhidmatan pengguna `hex.service` | Buka tetingkapnya daripada ikon dulang pada bar atas atau dengan menjalankan `hex` untuk menukar model dan tetapan lain |

Jalankan `omarchy default dictation` untuk melihat yang mana satu dipilih.

Beberapa perkara yang perlu diketahui tentang kekunci ini:

- `Right Alt` juga memulakan imlak apabila digunakan bersama pengubah suai lain, jadi gunakan `Left Alt` untuk kekunci pintas yang memerlukan Alt.
- Pada susun atur papan kekunci di mana `Right Alt` ialah AltGr, termasuk apabila susun atur sedemikian ialah salah satu yang anda tukar kepadanya, tahan ia bersendirian seketika untuk mengimlak. AltGr yang ditekan bersama kekunci lain masih menaip aksaranya.
- Memilih Superwhisper melumpuhkan kekunci pintas tahanannya sendiri dan menetapkan togolnya sendiri kepada `Ctrl + Alt + Space`, supaya ia kekal berasingan daripada kekunci rakaman Omarchy. Superwhisper memerlukan sekurang-kurangnya satu kekunci pintas rakaman miliknya sendiri, dan kekunci pintas pembatalannya kekal tersedia. Tiada konfigurasi Superwhisper diperlukan dalam `~/.config/hypr/`.
- Jika anda menyediakan imlak sebelum `Alt + Space` menjadi lalai, anda mungkin masih mempunyai `F9` untuk tekan-untuk-bercakap atau `Super + Ctrl + X` untuk menogol imlak. Panel agen juga menggunakan `Super + Ctrl + X`. Untuk membebaskan kekunci tersebut untuk apl dan panel, alih keluar sebarang ikatan imlak legasi di bawah _Setup > Keyboard > Keybindings_.

Untuk kekunci pintas dan skrip anda sendiri, gunakan `omarchy dictation start`, `omarchy dictation stop`, dan `omarchy dictation toggle`. Backend yang dipilih mengendalikan rakaman dan transkripsi.

### Menambah backend lain

Backend tambahan boleh disepadukan tanpa mengubah Omarchy:

- Sediakan fail boleh laku bernama `omarchy-dictation-<backend>` pada `PATH` yang menerima `start`, `stop`, dan `toggle` dan kembali dengan segera, dengan status bukan sifar jika gagal. `stop` mesti berjaya apabila penyedia melahu atau tidak tersedia.
- Sediakan `omarchy-install-dictation-<backend>` untuk persediaan; `omarchy default dictation <backend>` melancarkannya. Ia mengkonfigurasi penyedia dan memanggil `omarchy-dictation-use <backend>` selepas persediaan berjaya, yang menghentikan backend sebelumnya dan menyimpan pilihan tersebut.
- Nama backend menggunakan huruf kecil, digit, dan tanda sengkang.
- Tambah entri menu di bawah `setup.dictation.engine` melalui sambungan menu Omarchy untuk memanggil pemilih tersebut.
- Penyepaduan desktop pilihan boleh berada dalam `${XDG_CONFIG_HOME:-$HOME/.config}/<backend>/shortcuts.lua`.
