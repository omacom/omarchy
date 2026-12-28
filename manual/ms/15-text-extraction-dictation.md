# Pengekstrakan Teks & Pendiktean

Dua cara untuk mendapatkan teks tanpa menaipnya: tarik keluar daripada apa sahaja pada skrin, atau cakapkan sahaja.

### Pengekstrakan Teks

Tekan `Super + Ctrl + Print Screen` untuk memilih kawasan pada skrin bagi pengekstrakan teks. Tesseract, enjin OCR (pengecaman teks) sumber terbuka, kemudiannya akan menukar pilihan itu kepada teks dengan pantas dan meletakkannya pada papan keratan. Kemudian anda hanya perlu tekan `Super + V` untuk menampal. Ia juga terdapat di bawah _Trigger > Capture_ dalam menu Omarchy, bersama-sama [alat tangkapan](14-screenshots-recording.md) yang lain.

Ini sangat membantu untuk mengambil alamat daripada pengaki imej atau nombor telefon yang terbenam dalam tajuk utama laman web.

![Pemberitahuan yang mengesahkan bahawa teks daripada pilihan telah disalin ke papan keratan](images/text-extraction.webp)

### Pendiktean

Tahan `Right Alt` dan bercakap, dan teks yang didikte akan muncul dalam kawasan input yang difokuskan apabila anda melepaskannya. Atau tekan `Alt + Space` untuk mula mendikte dan sekali lagi untuk berhenti.

Empat backend pendiktean (program yang melakukan transkripsi) disokong, dan kekunci pintas yang sama berfungsi dengan setiap satunya. Pilih satu melalui _Setup > Defaults > Dictation_ dalam menu Omarchy. Memilih backend akan memasangnya jika perlu dan menjadikannya lalai untuk pendiktean.

| Backend | Cara ia berfungsi | Tetapan |
| --- | --- | --- |
| [Superwhisper](https://superwhisper.com/) | Lalai pada pemasangan baharu, menggunakan pemprosesan awan tanpa muat turun model luar talian | Tetingkap tetapannya sendiri, tempat anda memilih pemprosesan awan atau setempat. Ia sentiasa dikemas kini oleh `omarchy update` |
| [Omarchy](https://github.com/omacom/omarchy-dictation) | Berjalan sepenuhnya pada mesin anda, tanpa akaun atau perkhidmatan latar. Muat turun 430MB, ditambah kira-kira 440MB pada Intel Panther Lake, tempat ia berjalan pada NPU. Turut membuang "um" dan permulaan yang tersilap | Tiada apa yang perlu disediakan. Semasa ia mendengar, ikon mikrofon dipaparkan di bar atas dan cahaya lembut mengikuti suara anda di sepanjang bahagian bawah tetingkap |
| [Voxtype](https://voxtype.io/) | Berjalan pada mesin anda. Memuatkan model asas bahasa Inggeris yang mengambil ruang 150MB | Tukar model dengan `voxtype setup model`, dan tetapan lain dalam `~/.config/voxtype/config.toml` |
| [Hex](https://anoma.ly/hex/) | Berjalan pada mesin anda. Memuat turun model pertuturannya semasa persediaan dan berjalan sebagai perkhidmatan pengguna `hex.service` | Buka tetingkapnya daripada ikon dulang di bar atas atau dengan menjalankan `hex` untuk menukar model dan tetapan lain |

Jalankan `omarchy default dictation` untuk melihat yang mana satu dipilih.

Beberapa perkara yang perlu diketahui tentang kekunci:

- `Right Alt` turut memulakan pendiktean apabila digunakan bersama pengubah suai lain, jadi gunakan `Left Alt` untuk kekunci pintas yang memerlukan Alt.
- Pada susun atur papan kekunci yang `Right Alt` ialah AltGr, termasuk apabila susun atur sedemikian ialah salah satu susun atur yang anda tukar kepadanya, tahannya bersendirian seketika untuk mendikte. AltGr yang ditekan bersama kekunci lain masih menaip aksaranya.
- Memilih Superwhisper menyahdayakan kekunci pintas tahanannya sendiri dan menetapkan togolnya sendiri kepada `Ctrl + Alt + Space`, memisahkannya daripada kekunci rakaman Omarchy. Superwhisper memerlukan sekurang-kurangnya satu kekunci pintas rakaman miliknya sendiri, dan kekunci pintas pembatalannya kekal tersedia. Tiada konfigurasi Superwhisper diperlukan dalam `~/.config/hypr/`.
- Jika anda menyediakan pendiktean sebelum `Alt + Space` menjadi lalai, anda mungkin masih mempunyai `F9` untuk tekan-untuk-bercakap atau `Super + Ctrl + X` untuk menogol pendiktean. Panel agen juga menggunakan `Super + Ctrl + X`. Untuk membebaskan kekunci tersebut untuk aplikasi dan panel, alih keluar sebarang ikatan pendiktean legasi di bawah _Setup > Keyboard > Keybindings_.

Untuk kekunci pintas dan skrip anda sendiri, gunakan `omarchy dictation start`, `omarchy dictation stop`, dan `omarchy dictation toggle`. Backend yang dipilih mengendalikan rakaman dan transkripsi.

### Menambah backend lain

Backend tambahan boleh berintegrasi tanpa mengubah Omarchy:

- Sediakan fail boleh laku bernama `omarchy-dictation-<backend>` pada `PATH` yang menerima `start`, `stop`, dan `toggle` dan kembali dengan segera, dengan status bukan sifar apabila gagal. `stop` mesti berjaya apabila pembekal melahu atau tidak tersedia.
- Sediakan `omarchy-install-dictation-<backend>` untuk persediaan; `omarchy default dictation <backend>` melancarkannya. Ia mengkonfigurasi pembekal dan memanggil `omarchy-dictation-use <backend>` selepas persediaan berjaya, yang menghentikan backend sebelumnya dan menyimpan pilihan.
- Nama backend menggunakan huruf kecil, digit, dan tanda sempang.
- Tambah entri menu Defaults melalui sambungan menu Omarchy untuk memanggil pemilih tersebut.
- Integrasi desktop pilihan boleh berada dalam `${XDG_CONFIG_HOME:-$HOME/.config}/<backend>/shortcuts.lua`.
