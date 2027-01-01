# Pengekstrakan Teks & Imlak

Dua cara untuk mendapatkan teks tanpa menaipnya: tarik keluar daripada apa sahaja pada skrin, atau sebutkannya.

### Pengekstrakan Teks

Tekan `Super + Ctrl + Print Screen` untuk memilih kawasan pada skrin bagi pengekstrakan teks. Tesseract, enjin OCR (pengecaman teks) sumber terbuka, kemudian akan menukar pilihan itu dengan cepat menjadi teks dan meletakkannya pada papan keratan. Kemudian anda hanya perlu tekan `Super + V` untuk menampal. Ia juga terdapat di bawah _Trigger > Capture_ dalam menu Omarchy, bersama [alat tangkapan](14-screenshots-recording.md) yang lain.

Ini sangat membantu untuk mengambil alamat daripada footer imej atau nombor telefon yang terbenam dalam tajuk utama laman web.

![Pemberitahuan yang mengesahkan bahawa teks daripada pilihan itu telah disalin ke papan keratan](images/text-extraction.webp)

### Imlak

Tahan `Right Alt` dan bercakap, dan teks yang diimlak akan muncul dalam kawasan input yang difokuskan. Atau tekan `Alt + Space` untuk mula mengimlak dan sekali lagi untuk berhenti.

Dua backend imlak (program yang melakukan transkripsi) disokong, dan kekunci pintas yang sama berfungsi dengan kedua-duanya. Pilih satu melalui _Setup > Dictation > Engine_ dalam menu Omarchy. Memilih backend akan memasangnya jika perlu dan menjadikannya lalai untuk imlak.

| Backend | Cara ia berfungsi | Tetapan |
| --- | --- | --- |
| [Superwhisper](https://superwhisper.com/) | Lalai pada pemasangan baharu dalam setiap bahasa lain, yang mana menekan `Alt + Space` buat kali pertama akan memasangnya (muat turun 65MB). Menggunakan pemprosesan awan tanpa muat turun model luar talian | Tetingkap tetapannya sendiri, yang mana anda memilih pemprosesan awan atau tempatan. Ia dikekalkan terkini oleh `omarchy update` |
| [Omarchy](https://github.com/omacom/omarchy-dictation) | Lalai pada pemasangan baharu dalam bahasa Arab, Cina, Belanda, Inggeris, Perancis, Jerman, Yunani, Itali, Jepun, Korea, Poland, Portugis, Sepanyol dan Vietnam, dan ia mengecam dengan sendiri bahasa mana antara bahasa tersebut yang anda tuturkan. Berjalan sepenuhnya pada mesin anda, tanpa akaun atau perkhidmatan latar. Muat turun 430MB, ditambah kira-kira 440MB pada Intel Panther Lake, yang mana ia berjalan pada NPU. Turut membuang "um" dan permulaan yang tidak menjadi | Tiada apa yang perlu disediakan. Ia menaip sekali gus apabila anda berhenti, atau semasa anda bercakap dengan _Setup > Dictation > Live_. Nama dalam tetingkap yang anda imlak ke dalamnya akan keluar dengan betul, kerana ia membaca tetingkap itu semasa anda bercakap, tanpa menyimpan atau menghantar apa-apa. Senaraikan nama dan istilah lain yang ia silap di bawah _Setup > Dictation > Words_, satu setiap baris. Semasa ia mendengar, muzik dan video dijeda, ikon mikrofon dipaparkan dalam bar atas dan cahaya mengikuti suara anda di sepanjang bahagian bawah tetingkap |

Jalankan `omarchy default dictation` untuk melihat yang mana satu dipilih.

Beberapa perkara yang perlu diketahui tentang kekunci ini:

- `Right Alt` turut memulakan imlak apabila digunakan bersama pengubah suai lain, jadi gunakan `Left Alt` untuk kekunci pintas yang memerlukan Alt.
- Pada susun atur papan kekunci yang mana `Right Alt` ialah AltGr, termasuk apabila susun atur sedemikian ialah susun atur yang anda tukar kepadanya, tahan ia bersendirian seketika untuk mengimlak. AltGr yang ditekan bersama kekunci lain tetap menaip aksaranya.
- Memilih Superwhisper melumpuhkan kekunci pintas tahanannya sendiri dan menetapkan togolnya sendiri kepada `Ctrl + Alt + Space`, menjadikannya berasingan daripada kekunci rakaman Omarchy. Superwhisper memerlukan sekurang-kurangnya satu kekunci pintas rakaman miliknya sendiri, dan kekunci pintas pembatalannya kekal tersedia. Tiada konfigurasi Superwhisper diperlukan dalam `~/.config/hypr/`.
- Jika anda menyediakan imlak sebelum `Alt + Space` menjadi lalai, anda mungkin masih mempunyai `F9` untuk tekan-untuk-cakap atau `Super + Ctrl + X` untuk menogol imlak. Panel agen juga menggunakan `Super + Ctrl + X`. Untuk membebaskan kekunci tersebut untuk aplikasi dan panel itu, buang sebarang ikatan imlak legasi di bawah _Setup > Keyboard > Keybindings_.

Untuk kekunci pintas dan skrip anda sendiri, gunakan `omarchy dictation start`, `omarchy dictation stop`, dan `omarchy dictation toggle`. Backend yang dipilih mengendalikan rakaman dan transkripsi.

### Menambah backend lain

Backend tambahan boleh berintegrasi tanpa mengubah Omarchy:

- Sediakan fail boleh laksana bernama `omarchy-dictation-<backend>` pada `PATH` yang menerima `start`, `stop`, dan `toggle` dan kembali dengan segera, dengan status bukan sifar apabila gagal. `stop` mesti berjaya apabila penyedia melahu atau tidak tersedia.
- Sediakan `omarchy-install-dictation-<backend>` untuk persediaan; `omarchy default dictation <backend>` melancarkannya. Ia mengkonfigurasi penyedia dan memanggil `omarchy-dictation-use <backend>` selepas persediaan berjaya, yang menghentikan backend sebelumnya dan menyimpan pilihan itu.
- Nama backend menggunakan huruf kecil, digit, dan sempang.
- Tambah entri menu di bawah `setup.dictation.engine` melalui sambungan menu Omarchy untuk memanggil pemilih itu.
- Integrasi desktop pilihan boleh berada dalam `${XDG_CONFIG_HOME:-$HOME/.config}/<backend>/shortcuts.lua`.
