# Pengekstrakan Teks & Diktasi

Dua cara untuk mendapatkan teks tanpa menaipnya: tarik keluar daripada apa-apa pada skrin, atau cakapkanya.

### Pengekstrakan Teks

Tekan `Super + Ctrl + Print Screen` untuk memilih kawasan pada skrin bagi pengekstrakan teks. Tesseract, enjin OCR (pengecaman teks) sumber terbuka, kemudiannya akan menukar pilihan itu kepada teks dengan pantas dan meletakkannya pada papan keratan. Kemudian anda hanya tekan `Super + V` untuk menampal. Ia juga berada di bawah _Picu > Tangkap_ dalam menu Omarchy, bersama [alatan tangkapan](14-screenshots-recording.md) yang lain.

Ini sangat membantu untuk mengambil alamat daripada pengaki imej atau nombor telefon yang terbenam dalam tajuk utama laman web.

![Pemberitahuan yang mengesahkan bahawa teks daripada pilihan telah disalin ke papan keratan](images/text-extraction.webp)

### Diktasi

Tahan `Right Alt` dan bercakap, dan teks yang didikte akan muncul dalam kawasan input yang difokuskan. Atau tekan `Alt + Space` untuk mula mendikte dan sekali lagi untuk berhenti.

Empat bahagian belakang diktasi (program yang melakukan transkripsi) disokong, dan kekunci pintas yang sama berfungsi dengan setiap satunya. Pilih satu melalui _Persediaan > Diktasi > Enjin_ dalam menu Omarchy. Memilih bahagian belakang akan memasangnya jika perlu dan menjadikannya lalai untuk diktasi.

| Bahagian Belakang | Cara berfungsi | Tetapan |
| --- | --- | --- |
| [Superwhisper](https://superwhisper.com/) | Lalai pada pemasangan baru dalam setiap bahasa lain, menggunakan pemprosesan awan tanpa muat turun model luar talian | Tetingkap tetapannya sendiri, tempat anda memilih pemprosesan awan atau setempat. Ia kekal dikemas kini oleh `omarchy update` |
| [Omarchy](https://github.com/omacom/omarchy-dictation) | Lalai pada pemasangan baru dalam Bahasa Arab, Bahasa Cina, Bahasa Belanda, Bahasa Inggeris, Bahasa Perancis, Bahasa Jerman, Bahasa Yunani, Bahasa Itali, Bahasa Jepun, Bahasa Korea, Bahasa Poland, Bahasa Portugis, Bahasa Sepanyol dan Bahasa Vietnam, dan ia dapat mendengar sendiri bahasa yang anda tuturkan antara bahasa tersebut. Berjalan sepenuhnya pada mesin anda, tanpa akaun atau perkhidmatan latar. Muat turun 430MB, ditambah kira-kira 440MB pada Intel Panther Lake, tempat ia berjalan pada NPU. Ia juga membuang "um" dan permulaan yang tersilap | Tiada apa yang perlu disediakan. Ia menaip semuanya sekaligus apabila anda berhenti, atau semasa anda bercakap dengan _Persediaan > Diktasi > Langsung_. Nama dalam tetingkap yang anda diktekan akan keluar dengan betul, kerana ia membaca tetingkap semasa anda bercakap, tanpa menyimpan atau menghantar apa-apa. Senaraikan nama dan istilah lain yang ia tersilap dengar di bawah _Persediaan > Diktasi > Perkataan_, satu setiap baris. Semasa ia mendengar, muzik dan video berhenti seketika, ikon mikrofon muncul di bar atas dan cahaya mengikuti suara anda di sepanjang bahagian bawah tetingkap |
| [Voxtype](https://voxtype.io/) | Berjalan pada mesin anda. Memuatkan model asas Bahasa Inggeris yang mengambil 150MB | Tukar model dengan `voxtype setup model`, dan tetapan lain dalam `~/.config/voxtype/config.toml` |
| [Hex](https://anoma.ly/hex/) | Berjalan pada mesin anda. Memuat turun model pertuturannya semasa persediaan dan berjalan sebagai perkhidmatan pengguna `hex.service` | Buka tetingkapnya daripada ikon dulang di bar atas atau dengan menjalankan `hex` untuk menukar model dan tetapan lain |

Jalankan `omarchy default dictation` untuk melihat yang mana satu dipilih.

Beberapa perkara yang perlu diketahui tentang kekunci:

- `Right Alt` juga memulakan diktasi apabila digunakan bersama pengubah lain, jadi gunakan `Left Alt` untuk kekunci pintas yang memerlukan Alt.
- Pada susun atur papan kekunci yang `Right Alt` ialah AltGr, termasuk apabila susun atur sedemikian ialah susun atur yang anda tukar kepadanya, tahan ia sendiri seketika untuk mendikte. AltGr yang ditekan bersama kekunci lain masih menaip aksaranya.
- Memilih Superwhisper melumpuhkan kekunci pintas tahannya sendiri dan menetapkan togolnya sendiri kepada `Ctrl + Alt + Space`, memisahkannya daripada kekunci rakaman Omarchy. Superwhisper memerlukan sekurang-kurangnya satu kekunci pintas rakamannya sendiri, dan kekunci pintas pembatalannya kekal tersedia. Tiada konfigurasi Superwhisper diperlukan dalam `~/.config/hypr/`.
- Jika anda menyediakan diktasi sebelum `Alt + Space` menjadi lalai, anda mungkin masih mempunyai `F9` untuk tekan-untuk-cakap atau `Super + Ctrl + X` untuk menogol diktasi. Panel ejen juga menggunakan `Super + Ctrl + X`. Untuk membebaskan kekunci tersebut untuk aplikasi dan panel, alih keluar sebarang ikatan diktasi lama di bawah _Persediaan > Papan Kekunci > Ikatan Kekunci_.

Untuk kekunci pintas dan skrip anda sendiri, gunakan `omarchy dictation start`, `omarchy dictation stop`, dan `omarchy dictation toggle`. Bahagian belakang yang dipilih mengendalikan rakaman dan transkripsi.

### Menambah bahagian belakang lain

Bahagian belakang tambahan boleh berintegrasi tanpa mengubah Omarchy:

- Sediakan fail boleh laksana bernama `omarchy-dictation-<backend>` pada `PATH` yang menerima `start`, `stop`, dan `toggle` dan kembali dengan segera, dengan status bukan sifar apabila gagal. `stop` mesti berjaya apabila penyedia melahu atau tidak tersedia.
- Sediakan `omarchy-install-dictation-<backend>` untuk persediaan; `omarchy default dictation <backend>` melancarkannya. Ia mengkonfigurasi penyedia dan memanggil `omarchy-dictation-use <backend>` selepas persediaan berjaya, yang menghentikan bahagian belakang sebelumnya dan menyimpan pilihan.
- Nama bahagian belakang menggunakan huruf kecil, digit, dan tanda sengkang.
- Tambah entri menu di bawah `setup.dictation.engine` melalui sambungan menu Omarchy untuk memanggil pemilih tersebut.
- Integrasi desktop pilihan boleh berada dalam `${XDG_CONFIG_HOME:-$HOME/.config}/<backend>/shortcuts.lua`.
