# Pemberitahuan & Notis

Pemberitahuan daripada aplikasi dan daripada Omarchy sendiri muncul di penjuru kanan atas paparan yang difokuskan. Notis ialah pemberitahuan yang anda minta dengan kekunci pintas: tarikh dan masa, status bateri, dan cuaca semasa.

## Pemberitahuan

Pemberitahuan daripada aplikasi atau tapak yang sama bertindan menjadi satu dek, supaya saluran Slack yang bising tidak menolak kegagalan binaan anda keluar daripada skrin. Leret di atas dek untuk mengembangkannya; tiada yang baharu meluncur masuk di bawah penunjuk anda semasa anda sedang membaca. Klik kad untuk melompat ke tempat asalnya. Klik kanan, klik tengah, atau tekan ✕ untuk membuangnya.

Kad menawarkan apa yang dibawanya: _Copy code_ untuk kod pengesahan (disimpan di luar [sejarah papan klip](11-unified-clipboard-history.md) dan dipadamkan selepas seminit), serta sebarang butang yang disediakan oleh aplikasi. Pautan dalam teks pemberitahuan terbuka apabila diklik.

### Kekunci pintas pemberitahuan

| Kekunci pintas | Fungsi |
| --- | --- |
| `Super + ,` | Buang pemberitahuan terbaharu, atau buka apa yang ditunjukkannya apabila ia menawarkan pilihan itu |
| `Super + Alt + ,` | Buang hanya yang terakhir |
| `Super + Shift + ,` | Buang semuanya |
| `Super + Shift + Alt + ,` | Buka sejarah |
| `Super + Ctrl + ,` | Kawal pemberitahuan dengan papan kekunci |
| `Super + Ctrl + Alt + ,` | Senyapkan pemberitahuan, atau berhenti menyenyapkannya |

`Super + Ctrl + ,` membolehkan anda menggunakan pemberitahuan tanpa tetikus. Pemberitahuan terbaharu dipilih dan butang-butangnya dinomborkan: tekan nombor untuk menggunakan satu, `Return` untuk mengklik pemberitahuan, `↑` dan `↓` untuk bergerak antara pemberitahuan, `Delete` untuk membuang satu, dan `Esc` untuk mengembalikan papan kekunci. Ia juga melepaskan sendiri selepas beberapa saat melahu.

### Menyenapkan pemberitahuan

`Super + Ctrl + Alt + ,` menyenyapkan pemberitahuan (jangan ganggu). Tiada apa-apa muncul semasa ia dihidupkan, dan penunjuk loceng berpalang berada di bar atas untuk mengingatkan anda mengapa desktop menjadi senyap. Ia juga berada di bawah _Trigger > Toggle_ dalam menu Omarchy, bersama [togol](16-toggles-idle-screensaver.md) yang lain.

Tiga jenis mesej masih dapat melepasi: pengesahan Omarchy sendiri untuk sesuatu yang baru anda lakukan ("Theme changed", "Screenshot saved"), amaran kritikal yang dihantar daripada baris arahan, dan kod pengesahan. Aplikasi sembang yang menandakan semuanya sebagai kritikal untuk memaksa diri ke hadapan anda tidak layak.

Pemberitahuan ditahan dengan cara yang sama semasa tetingkap berada dalam skrin penuh pada paparan itu, supaya permainan atau video tidak diganggu.

Namun tiada apa-apa yang hilang. Paparkan semula beberapa yang terakhir pada skrin, sama ada ditahan atau tidak, dengan `Super + Shift + Alt + ,`. Sejarah disimpan selama sehari.

## Notis kekunci pintas

### Tarikh & Masa

`Super + Ctrl + Alt + T`

![Notis yang menunjukkan hari, masa, tarikh, dan nombor minggu](images/notice-datetime.webp)

### Cuaca

`Super + Ctrl + Alt + W`

![Notis cuaca dengan suhu semasa, angin, kelembapan, dan ramalan tiga hari](images/notice-weather.webp)

Lokasi dikesan daripada alamat IP anda, yang biasanya cukup dekat, tetapi tidak selalu. Anda boleh menetapkannya dengan `omarchy weather location --set Malibu`, atau menjadi tepat mengenainya dengan menambah koordinat: `omarchy weather location --set Malibu 34.0259,-118.7798`. Jalankan `omarchy weather location` dengan sendirinya untuk melihat di mana ia menyangka anda berada, dan `--clear` untuk kembali kepada pengesanan automatik.

Unit (°C atau °F) mengikut negara tempat yang ditetapkan apabila satu disimpan, dan memilih cadangan carian menyimpan negaranya untuk anda. Daripada terminal, berikan kod negara dua huruf: `omarchy weather location --set Melbourne -37.8136,144.9631 --country AU` mengekalkan Melbourne dalam °C walaupun bahasa sistem anda ialah Bahasa Inggeris AS. Tanpa negara yang disimpan, unit mengikut negara yang dilaporkan oleh perkhidmatan cuaca, kemudian bahasa dan format sistem anda.

### Bateri

`Super + Ctrl + Alt + B`

![Notis yang menunjukkan peratusan bateri, masa untuk penuh, dan penggunaan kuasa](images/notice-battery.webp)
