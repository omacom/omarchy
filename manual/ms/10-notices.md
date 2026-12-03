# Notis

Pemberitahuan muncul di penjuru kanan atas paparan yang difokuskan. Anda juga boleh mengakses tarikh dan masa, status bateri, dan cuaca semasa dengan pantas menggunakan notis hotkey.

## Pemberitahuan

Pemberitahuan daripada aplikasi atau laman yang sama disusun bertindan menjadi satu dek, supaya saluran Slack yang bising tidak menolak kegagalan binaan anda keluar dari skrin. Layangkan kursor di atas dek untuk mengembangkannya; tiada yang baharu meluncur masuk di bawah penuding anda semasa anda sedang membaca. Klik kad untuk melompat ke tempat asalnya, klik kanan, klik tengah, atau tekan ✕ untuk menolaknya.

Kad menawarkan apa yang dibawanya: _Salin kod_ untuk kod pengesahan (disimpan di luar [sejarah papan klip](08-unified-clipboard-history.md) dan dipadamkan selepas seminit), serta sebarang butang yang disediakan oleh aplikasi. Pautan dalam teks pemberitahuan akan dibuka apabila diklik.

`Super + ,` menolak pemberitahuan terbaharu, atau membuka apa yang ditunjuknya apabila ia menawarkan pilihan itu, `Super + Alt + ,` hanya menolak yang terakhir, `Super + Shift + ,` menolak kesemuanya, dan `Super + Shift + Alt + ,` membuka sejarah. Untuk menggunakannya tanpa tetikus, tekan `Super + Ctrl + ,`. Pemberitahuan terbaharu dipilih dan butang-butangnya dinomborkan: tekan nombor untuk menggunakan salah satu daripadanya, `Enter` untuk mengklik pemberitahuan, `↑` dan `↓` untuk bergerak antara pemberitahuan, `Delete` untuk menolak satu, dan `Esc` untuk mengembalikan papan kekunci. Ia juga dilepaskan dengan sendirinya selepas beberapa saat melahu.

Menyenyapkan pemberitahuan akan menahannya, kecuali pengesahan Omarchy sendiri, amaran kecemasan, dan kod pengesahan, yang anda minta sebentar tadi. Paparkan semula beberapa yang terakhir pada skrin, sama ada ditahan atau tidak, dengan `Super + Shift + Alt + ,`. Sejarah disimpan selama sehari.

## Notis hotkey

### Tarikh & Masa

`Super + Ctrl + Alt + T`

 ![notice-datetime](images/notice-datetime.webp)

### Cuaca

`Super + Ctrl + Alt + W`

 ![notice-weather](images/notice-weather.webp)

Lokasi dikesan daripada alamat IP anda, yang biasanya cukup dekat, tetapi tidak selalu. Anda boleh menetapkannya dengan `omarchy weather location --set Malibu`, atau menjadi tepat mengenainya dengan menambah koordinat: `omarchy weather location --set Malibu 34.0259,-118.7798`. Jalankan `omarchy weather location` dengan sendirinya untuk melihat di mana ia menyangka anda berada, dan `--clear` untuk kembali kepada pengesanan automatik.

Unit mengikut negara tempat yang dipinkan apabila ada yang disimpan, dan memilih cadangan carian akan menyimpan negaranya untuk anda. Daripada CLI, berikan kod dua huruf: `omarchy weather location --set Melbourne -37.8136,144.9631 --country AU` mengekalkan Melbourne dalam °C pada sesi `en_US` walaupun wttr.in tidak tersedia. Tanpa negara yang disimpan, unit mengikut negara yang dilaporkan oleh wttr.in, kemudian lokal sesi.

### Bateri

`Super + Ctrl + Alt + B`

 ![notice-battery](images/notice-battery.webp)
