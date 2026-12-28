# Pengekstrakan Teks & Imlak

Dua cara untuk mendapatkan teks tanpa menaipnya: ambil teks daripada apa sahaja yang ada pada skrin, atau sebutkannya.

### Pengekstrakan Teks

Tekan `Super + Ctrl + Print Screen` untuk memilih kawasan pada skrin bagi pengekstrakan teks. Tesseract, enjin OCR (pengecaman teks) sumber terbuka, kemudian akan menukar pilihan itu dengan pantas menjadi teks dan meletakkannya pada papan keratan. Kemudian anda hanya perlu tekan `Super + V` untuk menampalnya. Fungsi ini juga ada di bawah _Trigger > Capture_ dalam menu Omarchy, bersama-sama [alatan tangkapan](14-screenshots-recording.md) yang lain.

Ini sangat membantu untuk mengambil alamat daripada pengaki imej atau nombor telefon yang terbenam dalam tajuk utama laman web.

![Pemberitahuan yang mengesahkan bahawa teks daripada pilihan itu telah disalin ke papan keratan](images/text-extraction.webp)

### Imlak

Tahan `Right Alt` dan bercakap, dan teks yang diimlakkan akan muncul dalam kawasan input yang difokuskan apabila anda melepaskannya. Atau tekan `Alt + Space` untuk mula mengimlak dan tekan sekali lagi untuk berhenti.

Empat backend imlak (program yang melakukan transkripsi) disokong, dan kekunci pintas yang sama berfungsi dengan setiap satunya. Pilih satu melalui _Setup > Defaults > Dictation_ dalam menu Omarchy. Apabila anda memilih sesuatu backend, backend itu akan dipasang jika perlu dan dijadikan lalai untuk imlak.

| Backend | Cara ia berfungsi | Tetapan |
| --- | --- | --- |
| [Superwhisper](https://superwhisper.com/) | Lalai pada pemasangan baharu dalam setiap bahasa lain, menggunakan pemprosesan awan tanpa muat turun model luar talian | Tingkap tetapannya sendiri, tempat anda memilih pemprosesan awan atau setempat. Ia sentiasa dikemas kini oleh `omarchy update` |
| [Omarchy](https://github.com/omacom/omarchy-dictation) | Lalai pada pemasangan baharu dalam bahasa Arab, Cina, Belanda, Inggeris, Perancis, Jerman, Yunani, Itali, Jepun, Korea, Poland, Portugis, Sepanyol dan Vietnam, dan ia dapat mengenal pasti dengan sendirinya bahasa mana antara bahasa-bahasa tersebut yang anda tuturkan. Berjalan sepenuhnya pada mesin anda, tanpa akaun atau perkhidmatan latar. Muat turun bersaiz 430MB, ditambah kira-kira 440MB pada Intel Panther Lake, yang mana ia berjalan pada NPU. Turut membuang "um" dan permulaan yang tersilap | Tiada apa-apa yang perlu disediakan. Semasa ia mendengar, muzik dan video dijeda, ikon mikrofon dipaparkan pada bar atas dan cahaya yang mengikut suara anda terpapar di sepanjang bahagian bawah tetingkap |
| [Voxtype](https://voxtype.io/) | Berjalan pada mesin anda. Memuatkan model bahasa Inggeris asas yang bersaiz 150MB | Tukar model dengan `voxtype setup model`, dan tetapan lain dalam `~/.config/voxtype/config.toml` |
| [Hex](https://anoma.ly/hex/) | Berjalan pada mesin anda. Memuat turun model pertuturannya semasa persediaan dan berjalan sebagai perkhidmatan pengguna `hex.service` | Buka tingkapnya daripada ikon dulang pada bar atas atau dengan menjalankan `hex` untuk menukar model dan tetapan lain |

Jalankan `omarchy default dictation` untuk melihat backend mana yang dipilih.

Beberapa perkara yang perlu diketahui tentang kekunci ini:

- `Right Alt` juga memulakan imlak apabila digunakan bersama-sama pengubah suai lain, jadi gunakan `Left Alt` untuk kekunci pintas yang memerlukan Alt.
- Pada susun atur papan kekunci yang mana `Right Alt` ialah AltGr, termasuk apabila susun atur sebegitu ialah susun atur yang anda tukar kepadanya, tahan kekunci itu bersendirian seketika untuk mengimlak. AltGr yang ditekan bersama-sama kekunci lain masih menaip aksaranya.
- Apabila anda memilih Superwhisper, kekunci pintas tahanannya sendiri dilumpuhkan dan togolnya sendiri ditetapkan kepada `Ctrl + Alt + Space`, supaya ia kekal berasingan daripada kekunci rakaman Omarchy. Superwhisper memerlukan sekurang-kurangnya satu kekunci pintas rakamannya sendiri, dan kekunci pintas pembatalannya kekal tersedia. Tiada konfigurasi Superwhisper yang diperlukan dalam `~/.config/hypr/`.
- Jika anda menyediakan imlak sebelum `Alt + Space` menjadi lalai, anda mungkin masih mempunyai `F9` untuk tekan-untuk-cakap atau `Super + Ctrl + X` untuk menogol imlak. Panel ejen juga menggunakan `Super + Ctrl + X`. Untuk membebaskan kekunci tersebut bagi aplikasi dan panel itu, alih keluar sebarang ikatan imlak legasi di bawah _Setup > Keyboard > Keybindings_.

Untuk kekunci pintas dan skrip anda sendiri, gunakan `omarchy dictation start`, `omarchy dictation stop`, dan `omarchy dictation toggle`. Backend yang dipilih mengendalikan rakaman dan transkripsi.

### Menambah backend lain

Backend tambahan boleh disepadukan tanpa mengubah Omarchy:

- Sediakan fail boleh laksana bernama `omarchy-dictation-<backend>` pada `PATH` yang menerima `start`, `stop`, dan `toggle` dan kembali dengan segera, dengan status bukan sifar jika gagal. `stop` mesti berjaya apabila penyedia itu melahu atau tidak tersedia.
- Sediakan `omarchy-install-dictation-<backend>` untuk persediaan; `omarchy default dictation <backend>` melancarkannya. Ia mengkonfigurasi penyedia itu dan memanggil `omarchy-dictation-use <backend>` selepas persediaan berjaya, yang menghentikan backend sebelumnya dan menyimpan pilihan itu.
- Nama backend menggunakan huruf kecil, digit dan tanda sempang.
- Tambah entri menu Defaults melalui sambungan menu Omarchy untuk memanggil pemilih itu.
- Penyepaduan desktop pilihan boleh diletakkan dalam `${XDG_CONFIG_HOME:-$HOME/.config}/<backend>/shortcuts.lua`.
