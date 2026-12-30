# Pengekstrakan Teks & Imlak

Dua cara untuk mendapatkan teks tanpa menaipnya: keluarkannya daripada apa sahaja yang ada pada skrin, atau sebutkannya.

### Pengekstrakan Teks

Tekan `Super + Ctrl + Print Screen` untuk memilih kawasan pada skrin bagi pengekstrakan teks. Tesseract, enjin OCR (pengecaman teks) sumber terbuka, kemudiannya akan menukar pilihan itu kepada teks dengan pantas dan meletakkannya pada papan keratan. Kemudian anda hanya perlu tekan `Super + V` untuk menampal. Ia juga terdapat di bawah _Pencetus > Tangkap_ dalam menu Omarchy, bersama-sama dengan [alat tangkapan](14-screenshots-recording.md) yang lain.

Ini sangat membantu untuk mengambil alamat daripada pengaki imej atau nombor telefon yang terbenam dalam tajuk utama laman web.

![Pemberitahuan yang mengesahkan bahawa teks daripada pilihan telah disalin ke papan keratan](images/text-extraction.webp)

### Imlak

Tahan `Right Alt` dan bercakap, dan teks yang diimlak akan muncul dalam kawasan input yang difokuskan. Atau tekan `Alt + Space` untuk mula berimlak dan tekan lagi untuk berhenti.

Empat backend imlak (program yang melakukan transkripsi) disokong, dan kekunci pintas yang sama berfungsi dengan setiap satunya. Pilih satu melalui _Persediaan > Imlak > Enjin_ dalam menu Omarchy. Memilih backend akan memasangnya jika perlu dan menjadikannya sebagai lalai untuk imlak.

| Backend | Cara ia berfungsi | Tetapan |
| --- | --- | --- |
| [Superwhisper](https://superwhisper.com/) | Pilihan lalai pada pemasangan baharu dalam setiap bahasa lain, di mana menekan `Alt + Space` buat kali pertama akan memasangnya (muat turun 65MB). Menggunakan pemprosesan awan tanpa muat turun model luar talian | Tetingkap tetapannya sendiri, di mana anda memilih pemprosesan awan atau setempat. Ia dikemas kini oleh `omarchy update` |
| [Omarchy](https://github.com/omacom/omarchy-dictation) | Pilihan lalai pada pemasangan baharu dalam bahasa Arab, Cina, Belanda, Inggeris, Perancis, Jerman, Yunani, Itali, Jepun, Korea, Poland, Portugis, Sepanyol dan Vietnam, dan ia dapat mengenal pasti sendiri bahasa mana antara bahasa-bahasa tersebut yang anda tuturkan. Berjalan sepenuhnya pada mesin anda, tanpa akaun atau perkhidmatan latar. Muat turun 430MB, ditambah kira-kira 440MB pada Intel Panther Lake, di mana ia berjalan pada NPU. Turut membuang "um" dan permulaan ayat yang tersilap | Tiada apa yang perlu disediakan. Ia menaip kesemuanya sekali gus apabila anda berhenti, atau semasa anda bercakap dengan _Persediaan > Imlak > Langsung_. Nama dalam tetingkap tempat anda berimlak akan keluar dengan betul, kerana ia membaca tetingkap tersebut semasa anda bercakap, tanpa menyimpan atau menghantar apa-apa. Senaraikan nama dan istilah lain yang ia salah dengar di bawah _Persediaan > Imlak > Perkataan_, satu bagi setiap baris. Semasa ia mendengar, muzik dan video akan berhenti seketika, ikon mikrofon dipaparkan di bar atas dan cahaya bercahaya mengikut suara anda di sepanjang bahagian bawah tetingkap |
| [Voxtype](https://voxtype.io/) | Berjalan pada mesin anda. Memuatkan model asas bahasa Inggeris yang mengambil ruang 150MB | Tukar model dengan `voxtype setup model`, dan tetapan lain dalam `~/.config/voxtype/config.toml` |
| [Hex](https://anoma.ly/hex/) | Berjalan pada mesin anda. Memuat turun model pertuturannya semasa persediaan dan berjalan sebagai perkhidmatan pengguna `hex.service` | Buka tetingkapnya daripada ikon dulang di bar atas atau dengan menjalankan `hex` untuk menukar model dan tetapan lain |

Jalankan `omarchy default dictation` untuk melihat yang mana satu dipilih.

Beberapa perkara yang perlu diketahui tentang kekunci tersebut:

- `Right Alt` juga memulakan imlak apabila digunakan bersama-sama dengan pengubah lain, jadi gunakan `Left Alt` untuk kekunci pintas yang memerlukan Alt.
- Pada susun atur papan kekunci di mana `Right Alt` ialah AltGr, termasuk apabila susun atur sedemikian ialah susun atur yang anda tukar kepadanya, tahan kekunci itu bersendirian seketika untuk berimlak. AltGr yang ditekan bersama-sama dengan kekunci lain masih akan menaip aksaranya.
- Memilih Superwhisper akan melumpuhkan kekunci pintas tahannya sendiri dan menetapkan togolnya sendiri kepada `Ctrl + Alt + Space`, menjadikannya berasingan daripada kekunci rakaman Omarchy. Superwhisper memerlukan sekurang-kurangnya satu kekunci pintas rakaman miliknya sendiri, dan kekunci pintas pembatalannya kekal tersedia. Tiada konfigurasi Superwhisper diperlukan dalam `~/.config/hypr/`.
- Jika anda menyediakan imlak sebelum `Alt + Space` menjadi lalai, anda mungkin masih mempunyai `F9` untuk tekan-untuk-bercakap atau `Super + Ctrl + X` untuk menogol imlak. Panel ejen juga menggunakan `Super + Ctrl + X`. Untuk membebaskan kekunci tersebut untuk aplikasi dan panel, alih keluar sebarang ikatan imlak legasi di bawah _Persediaan > Papan Kekunci > Ikatan Kekunci_.

Untuk kekunci pintas dan skrip anda sendiri, gunakan `omarchy dictation start`, `omarchy dictation stop`, dan `omarchy dictation toggle`. Backend yang dipilih akan mengendalikan rakaman dan transkripsi.

### Menambah backend lain

Backend tambahan boleh berintegrasi tanpa mengubah Omarchy:

- Sediakan fail boleh laksana bernama `omarchy-dictation-<backend>` pada `PATH` yang menerima `start`, `stop`, dan `toggle` dan kembali dengan segera, dengan status bukan sifar apabila gagal. `stop` mesti berjaya apabila penyedia melahu atau tidak tersedia.
- Sediakan `omarchy-install-dictation-<backend>` untuk persediaan; `omarchy default dictation <backend>` akan melancarkannya. Ia mengkonfigurasi penyedia dan memanggil `omarchy-dictation-use <backend>` selepas persediaan berjaya, yang akan menghentikan backend sebelumnya dan menyimpan pilihan tersebut.
- Nama backend menggunakan huruf kecil, digit, dan tanda sempang.
- Tambah entri menu di bawah `setup.dictation.engine` melalui sambungan menu Omarchy untuk memanggil pemilih tersebut.
- Integrasi desktop pilihan boleh ditempatkan dalam `${XDG_CONFIG_HOME:-$HOME/.config}/<backend>/shortcuts.lua`.
