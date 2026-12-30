# Pemberitahuan & Notis

Pemberitahuan daripada apl dan daripada Omarchy sendiri muncul di penjuru kanan atas paparan yang difokuskan, melainkan tema anda meletakkannya di tempat lain. Notis ialah pemberitahuan yang anda minta dengan hotkey: tarikh dan masa, status bateri, dan cuaca semasa.

## Pemberitahuan

Pemberitahuan daripada apl atau laman yang sama disusun bertindan menjadi satu dek, jadi saluran Slack yang bising tidak akan menolak kegagalan binaan anda keluar dari skrin. Layangkan kursor di atas dek untuk menyebarkannya; tiada yang baharu akan menyelinap masuk di bawah penuding anda semasa anda sedang membaca. Klik kad untuk melompat ke tempat asalnya. Klik kanan, klik tengah, atau tekan ✕ untuk menyingkirkannya.

Kad menawarkan apa yang dibawanya: _Salin kod_ untuk kod pengesahan (disimpan di luar [sejarah papan klip](11-unified-clipboard-history.md) dan dibersihkan selepas seminit), serta sebarang butang yang disediakan oleh apl. Pautan dalam teks pemberitahuan dibuka apabila diklik.

### Hotkey pemberitahuan

| Hotkey | Fungsi |
| --- | --- |
| `Super + ,` | Singkirkan pemberitahuan terkini, atau buka perkara yang ditunjuknya apabila ia menawarkan pilihan itu |
| `Super + Alt + ,` | Singkirkan yang terakhir sahaja |
| `Super + Shift + ,` | Singkirkan semuanya |
| `Super + Shift + Alt + ,` | Buka sejarah |
| `Super + Ctrl + ,` | Kawal pemberitahuan dengan papan kekunci |
| `Super + Ctrl + Alt + ,` | Senyapkan pemberitahuan, atau berhenti menyenyapkannya |

`Super + Ctrl + ,` membolehkan anda menggunakan pemberitahuan tanpa tetikus. Pemberitahuan terkini dipilih dan butang-butangnya dinomborkan: tekan nombor untuk menggunakan salah satu, `Return` untuk mengklik pemberitahuan, `↑` dan `↓` untuk bergerak antara pemberitahuan, `Delete` untuk menyingkirkan salah satu, dan `Esc` untuk mengembalikan papan kekunci. Ia juga dilepaskan dengan sendirinya selepas beberapa saat tidak digunakan.

### Menyenyapkan pemberitahuan

`Super + Ctrl + Alt + ,` menyenyapkan pemberitahuan (jangan ganggu). Tiada apa-apa yang muncul semasa ia dihidupkan, dan penunjuk loceng yang dipangkah duduk di bar atas untuk mengingatkan anda sebab desktop menjadi senyap. Ia juga berada di bawah _Trigger > Toggle_ dalam menu Omarchy, bersama [togol](16-toggles-idle-screensaver.md) lain.

Tiga jenis mesej masih dapat menembusinya: pengesahan Omarchy sendiri untuk sesuatu yang baru anda lakukan ("Tema ditukar", "Tangkapan skrin disimpan"), amaran kritikal yang dihantar dari baris perintah, dan kod pengesahan. Apl sembang yang menandakan semuanya sebagai kritikal untuk memaksa laluannya di hadapan anda tidak layak.

Pemberitahuan ditahan dengan cara yang sama semasa tetingkap berada dalam skrin penuh pada paparan itu, supaya permainan atau video tidak diganggu.

Namun tiada yang hilang. Letakkan semula beberapa yang terakhir pada skrin, sama ada ditahan atau tidak, dengan `Super + Shift + Alt + ,`. Sejarah disimpan selama sehari.

## Notis hotkey

### Tarikh & Masa

`Super + Ctrl + Alt + T`

![Notis yang menunjukkan hari, masa, tarikh, dan nombor minggu](images/notice-datetime.webp)

### Cuaca

`Super + Ctrl + Alt + W`

![Notis cuaca dengan suhu semasa, angin, kelembapan, dan ramalan tiga hari](images/notice-weather.webp)

Lokasi dikesan daripada alamat IP anda, yang biasanya cukup dekat, tetapi tidak selalu. Anda boleh menentukannya dengan `omarchy weather location --set Malibu`, atau menjadi tepat mengenainya dengan menambah koordinat: `omarchy weather location --set Malibu 34.0259,-118.7798`. Jalankan `omarchy weather location` dengan sendirinya untuk melihat di mana ia menyangka anda berada, dan `--clear` untuk kembali kepada pengesanan automatik.

Unit (°C atau °F) mengikut negara tempat yang dipinkan apabila satu negara disimpan, dan memilih cadangan carian akan menyimpan negaranya untuk anda. Dari terminal, berikan kod negara dua huruf: `omarchy weather location --set Melbourne -37.8136,144.9631 --country AU` mengekalkan Melbourne dalam °C walaupun bahasa sistem anda ialah Bahasa Inggeris AS. Tanpa negara yang disimpan, unit mengikut negara yang dilaporkan oleh perkhidmatan cuaca, kemudian bahasa dan format sistem anda.

### Bateri

`Super + Ctrl + Alt + B`

![Notis yang menunjukkan peratusan bateri, masa hingga penuh, dan penggunaan kuasa](images/notice-battery.webp)
